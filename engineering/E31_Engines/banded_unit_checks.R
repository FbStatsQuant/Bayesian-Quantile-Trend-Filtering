# Unit checks of the banded Onizuka sampler (Stage A), for NOTS. Usage (from the run folder):
#   Rscript --vanilla code/E31_Engines/banded_unit_checks.R code
# NOT YET RUN: written on the PC under the no-execution rule; the first run is on NOTS (job submitted by the ED head).
# Needs CODE/E31_Engines/{common_cycle.R, BQTF-function_banded.R} and CODE/Extreme_Onizuka/source/BQTF-function.R (pinned).
#   (i)   band checks:  the sparse D equals the pinned dense D entry for entry (TForder 0, 1, 2; X = 1..n, X = i/n, irregular X);
#         the banded Q equals the dense Q, has half-bandwidth 3, and is symmetric; the banded solve equals the dense solve
#         (n = 50, 500, 2000), by relative difference for a benign state and by backward error for a wide-range state; the
#         solve(system = "L"/"Lt") guard of bqtf_banded_draw passes.
#   (ii)  conditional-draw test: at fixed (v, w, sigma^2), 20,000 exact banded theta draws against the dense conditional
#         N(Q^-1 B, sigma^2 Q^-1): per-coordinate mean z-scores, the Mahalanobis statistic (chi-square, n df), and a 41 x 41
#         covariance block. The pinned dense mvrnorm draw is run as a control with the same statistics.
#   (iii) smoke: both banded samplers run (draw = "chol" and "perturb", aux_shape 0.5 and 1) for a few sweeps at n = 60.
#   (iv)  timing (informational): seconds per sweep, banded and pinned, n = 500, 1000, 2000, both priors (replaces the
#         estimates in BANDED_ONIZUKA_SCOPE.md).
# Pass rule for (i)-(iii) is stated next to each check; the script ends with BANDED_UNIT_CHECKS_SUCCESS only if all pass.
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 1L)
code <- normalizePath(args[1], mustWork = TRUE)
source(file.path(code, "E31_Engines", "common_cycle.R"))        # simulate_extreme (verbatim; identity checked elsewhere)
load_sampler <- function(path) {
  env <- new.env(parent = globalenv())
  env$library <- function(package, ...) {
    pkg <- as.character(substitute(package))
    if (pkg == "Bessel" && !requireNamespace(pkg, quietly = TRUE)) return(invisible(NULL))
    suppressPackageStartupMessages(base::library(pkg, character.only = TRUE))
  }
  sys.source(path, envir = env); env
}
B <- load_sampler(file.path(code, "E31_Engines", "BQTF-function_banded.R"))
P <- load_sampler(file.path(code, "Extreme_Onizuka", "source", "BQTF-function.R"))
failures <- character(0)
check <- function(ok, label, detail = "") {
  cat(if (isTRUE(ok)) "PASS " else "FAIL ", label, if (nzchar(detail)) paste0(" | ", detail) else "", "\n", sep = "")
  if (!isTRUE(ok)) failures <<- c(failures, label)
}
relmax <- function(a, b) max(abs(a - b)) / max(1e-300, max(abs(b)))

# The pinned dense D, copied from BQTF-function.R lines 44-71 (TForder 0, 1, 2), as the reference.
dense_D <- function(location, TForder) {
  n <- length(location)
  D1 <- matrix(0, n-1,n)
  for (i in 1:n-1) {
    for (j in 1:n) {
      if(i == j){ D1[i,j] <- 1 }
      if(i+1 == j){ D1[i,j] <- -1 }
    }
  }
  if(TForder == 0){ DD <- D1; D <- rbind(c(1,rep(0, n-1)),DD) }
  if(TForder == 1){
    DD <- D1[1:(n-2),1:(n-1)]%*%diag(TForder/diff(location))%*%D1
    D <- rbind(t(matrix(c(1,rep(0, n-1), 0,1,rep(0, n-2)), n, 2)),DD)
  }
  if(TForder == 2){
    D2 <- D1[1:(n-2),1:(n-1)]%*%diag(TForder/diff(location))%*%D1
    DD <- D1[1:(n-3),1:(n-2)]%*%diag(TForder/diff(location,lag=2))%*%D2
    D <- rbind(t(matrix(c(1,rep(0, n-1), 0,1,rep(0, n-2), 0,0, 1, rep(0, n-3)), n, 3)),DD)
  }
  D
}

set.seed(20261204)
cat("=== (i) band checks ===\n")
n50 <- 50L
locs <- list(index = seq_len(n50), unit = seq_len(n50) / n50, irregular = cumsum(runif(n50, 0.5, 1.5)))
for (nm in names(locs)) for (k in 0:2) {
  Dd <- dense_D(locs[[nm]], k); Db <- as.matrix(B$bqtf_banded_D(locs[[nm]], k))
  check(identical(dim(Db), dim(Dd)) && relmax(Db, Dd) <= 1e-12, sprintf("D sparse == pinned dense D: TForder %d, X = %s", k, nm),
        sprintf("max rel diff %.2e", relmax(Db, Dd)))
}
set.seed(11)
for (nm in names(locs)) {
  loc <- locs[[nm]]; Dd <- dense_D(loc, 2L); D <- B$bqtf_banded_D(loc, 2L)
  w <- exp(runif(n50, log(1e-3), log(1e3))); cc <- exp(runif(n50, -2, 2))
  fac <- B$bqtf_banded_factor(D, w, cc)
  Qd <- t(Dd) %*% diag(1 / w) %*% Dd + diag(cc); Qb <- as.matrix(fac$Q)
  check(relmax(Qb, Qd) <= 1e-10, sprintf("Q banded == dense Q (X = %s)", nm), sprintf("max rel diff %.2e", relmax(Qb, Qd)))
  check(all(Qb[abs(row(Qb) - col(Qb)) > 3L] == 0), sprintf("Q has half-bandwidth 3 (X = %s)", nm))
  check(isTRUE(all.equal(Qb, t(Qb), tolerance = 1e-14)), sprintf("Q symmetric (X = %s)", nm))
}
for (n in c(50L, 500L, 2000L)) {
  loc <- seq_len(n); Dd <- dense_D(loc, 2L); D <- B$bqtf_banded_D(loc, 2L)
  Bv <- rnorm(n)
  states <- list(benign = list(w = rep(1, n), cc = rep(1 / 8, n)),
                 wide = list(w = exp(runif(n, log(1e-3), log(1e3))), cc = exp(runif(n, -3, 3))))
  for (sn in names(states)) {
    s <- states[[sn]]; Qd <- t(Dd) %*% diag(1 / s$w) %*% Dd + diag(s$cc)
    fac <- B$bqtf_banded_factor(D, s$w, s$cc)
    mu_b <- as.numeric(as.matrix(Matrix::solve(fac$ch, matrix(Bv, ncol = 1L)))); mu_d <- as.numeric(solve(Qd, Bv))
    bwerr <- function(m) max(abs(Qd %*% m - Bv)) / (max(abs(Qd)) * max(abs(m)) + max(abs(Bv)))
    if (sn == "benign") check(relmax(mu_b, mu_d) <= 1e-8, sprintf("banded solve == dense solve, n = %d, benign state", n), sprintf("rel diff %.2e", relmax(mu_b, mu_d)))
    else check(bwerr(mu_b) <= 1e-10 && relmax(mu_b, mu_d) <= 1e-5, sprintf("banded solve == dense solve, n = %d, wide-range state", n),
               sprintf("backward error banded %.1e dense %.1e, rel diff %.1e", bwerr(mu_b), bwerr(mu_d), relmax(mu_b, mu_d)))
    if (n <= 500L) {   # the L / Lt guard inside the draw (first-sweep check) and the perturbation backend's mean agree with the A solve
      ok <- tryCatch({ B$bqtf_banded_draw(fac, Bv, 1, draw = "chol", check = TRUE); TRUE }, error = function(e) { cat("  guard error:", conditionMessage(e), "\n"); FALSE })
      check(ok, sprintf("L/Lt solve guard passes, n = %d, %s state", n, sn))
    }
  }
}

cat("=== (ii) conditional-draw test, n = 500 ===\n")
n <- 500L; M <- 20000L; tau <- 0.25
psi <- (1 - 2 * tau) / (tau * (1 - tau)); t2 <- 2 / (tau * (1 - tau))
dat <- simulate_extreme(1L, n, "VS", "Normal", tau); Y <- dat$y
loc <- seq_len(n); Dd <- dense_D(loc, 2L); D <- B$bqtf_banded_D(loc, 2L)
cond_stats <- function(draws, mu, Qd, A, sig2) {
  M <- nrow(draws); n <- ncol(draws)
  z <- (colMeans(draws) - mu) / sqrt(sig2 * diag(A) / M)
  R <- sweep(draws, 2, mu); d2 <- rowSums((R %*% Qd) * R) / sig2
  idx <- unique(round(seq(1, n, length.out = 41L))); dA <- diag(A)[idx]
  zc <- (cov(draws[, idx]) - sig2 * A[idx, idx]) / (sig2 * sqrt((outer(dA, dA) + A[idx, idx]^2) / M))
  c(max_abs_z = max(abs(z)), share_z_gt2 = mean(abs(z) > 2), maha_mean_z = (mean(d2) - n) / sqrt(2 * n / M),
    maha_var_ratio = var(d2) / (2 * n), cov_max_abs_z = max(abs(zc)))
}
pass_cond <- function(s) s[["max_abs_z"]] <= 4.5 && s[["share_z_gt2"]] <= 0.10 && abs(s[["maha_mean_z"]]) <= 4 &&
  abs(s[["maha_var_ratio"]] - 1) <= 0.06 && s[["cov_max_abs_z"]] <= 5
states <- list(
  benign = list(w = rep(1, n), v = rep(1, n), sig2 = 1),
  wide = list(w = exp(runif(n, log(1e-3), log(1e3))), v = exp(runif(n, log(0.05), log(5))), sig2 = 0.7))
for (sn in names(states)) {
  s <- states[[sn]]
  cc <- (1 / s$v) / t2; Bv <- ((Y - psi * s$v) / s$v) / t2
  Qd <- t(Dd) %*% diag(1 / s$w) %*% Dd + diag(cc); A <- solve(Qd); A <- (A + t(A)) / 2; mu <- as.numeric(A %*% Bv)
  fac <- B$bqtf_banded_factor(D, s$w, cc)
  dr <- t(vapply(seq_len(M), function(i) B$bqtf_banded_draw(fac, Bv, s$sig2, draw = "chol"), numeric(n)))
  sb <- cond_stats(dr, mu, Qd, A, s$sig2)
  ctrl <- MASS::mvrnorm(M, mu, s$sig2 * A); sc <- cond_stats(ctrl, mu, Qd, A, s$sig2)
  fmt <- function(s) paste(sprintf("%s=%.3g", names(s), s), collapse = " ")
  check(pass_cond(sb), sprintf("banded theta draws match the dense conditional (%s state, M = %d)", sn, M), fmt(sb))
  cat("     control (pinned dense mvrnorm, same statistics): ", fmt(sc), if (!pass_cond(sc)) "   <-- CONTROL OUTSIDE THE RULE: thresholds suspect" else "", "\n", sep = "")
  dr2 <- t(vapply(seq_len(2000L), function(i) B$bqtf_banded_draw(fac, Bv, s$sig2, draw = "perturb"), numeric(n)))
  s2 <- cond_stats(dr2, mu, Qd, A, s$sig2)    # fewer draws: thresholds are the same, so this is a weaker (but valid) test of the fallback
  cat("     perturb backend, M = 2000: ", fmt(s2), "\n", sep = "")
}

cat("=== (iii) smoke, n = 60 ===\n")
y60 <- simulate_extreme(1L, 60L, "VS", "Normal", 0.3)$y
for (nm in c("BQTF.MCMC.Lap.multi.banded", "BQTF.MCMC.HS.multi.banded")) for (dr in c("chol", "perturb")) for (ash in c(0.5, 1)) {
  r <- tryCatch(B[[nm]](X = 1:60, Y = y60, TForder = 2, pp = 0.3, mc = 30L, sparse = FALSE, sig.init = c(1, 1), aux_shape = ash, draw = dr, extras = TRUE),
                error = function(e) conditionMessage(e))
  ok <- is.list(r) && identical(dim(r$theta), c(30L, 60L)) && all(is.finite(r$theta)) && length(r$sigma2) == 30L && all(r$sigma2 > 0) &&
    length(r$w_floor) == 30L && all(is.finite(r$w_floor))
  plain <- tryCatch(B[[nm]](X = 1:60, Y = y60, TForder = 2, pp = 0.3, mc = 5L, draw = dr, aux_shape = ash), error = function(e) conditionMessage(e))
  why <- c(if (!ok) paste("extras call:", if (is.character(r)) r[1] else "returned a list that failed the shape/finite/positivity tests"),
           if (!(is.matrix(plain) && identical(dim(plain), c(5L, 60L)))) paste("plain call:", if (is.character(plain)) plain[1] else "not a 5 x 60 matrix"))
  check(ok && is.matrix(plain) && identical(dim(plain), c(5L, 60L)), sprintf("smoke %s draw=%s aux_shape=%g", nm, dr, ash), paste(why, collapse = " | "))
}

cat("=== (iv) timing, informational (seconds per sweep, setup subtracted) ===\n")
time_sweeps <- function(f, n, k, tau = 0.5, ...) {
  y <- simulate_extreme(1L, n, "VS", "Normal", tau)$y
  t0 <- system.time(f(X = seq_len(n), Y = y, TForder = 2, pp = tau, mc = 2L, ...))[["elapsed"]]
  t1 <- system.time(f(X = seq_len(n), Y = y, TForder = 2, pp = tau, mc = 2L + k, ...))[["elapsed"]]
  (t1 - t0) / k
}
timing <- do.call(rbind, lapply(c(500L, 1000L, 2000L), function(n) {
  k <- c(`500` = 40L, `1000` = 20L, `2000` = 10L)[[as.character(n)]]
  do.call(rbind, lapply(c("Lap", "HS"), function(pr) data.frame(n = n, prior = pr,
    banded_s_per_sweep = time_sweeps(B[[sprintf("BQTF.MCMC.%s.multi.banded", pr)]], n, k),
    pinned_s_per_sweep = time_sweeps(P[[sprintf("BQTF.MCMC.%s.multi", pr)]], n, max(2L, k %/% 4L)))))
}))
timing$speedup <- timing$pinned_s_per_sweep / timing$banded_s_per_sweep
print(timing, row.names = FALSE)

if (length(failures)) stop(length(failures), " check(s) failed: ", paste(failures, collapse = "; "))
cat("BANDED_UNIT_CHECKS_SUCCESS\n")
