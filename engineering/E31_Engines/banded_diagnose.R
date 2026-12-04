# Diagnostics for the HS disagreement between the banded and the pinned Onizuka samplers (layer 2, job 3078464). For NOTS;
# NOT YET RUN (written under the PC no-execution rule). Usage (from the run folder):
#   Rscript --vanilla code/E31_Engines/banded_diagnose.R code
# Needs CODE/E31_Engines/{common_cycle.R, BQTF-function_banded.R} and CODE/Extreme_Onizuka/source/BQTF-function.R (pinned).
#
# Part 1, deterministic block check (both priors; HS is the question, Laplace the control). The same fixed theta (a function of the
#   sweep number) replaces the theta draw in all three samplers, so no sampler consumes a normal for theta and the RNG streams align:
#     - pristine pinned file, with `mvrnorm` replaced by a wrapper that returns the fixed theta (the dense solve still runs, unused);
#     - the SAME file text with the in-memory edit used by banded_validate_run.R (the final return(th.pos) also returns sigma^2 and
#       the final state as attributes). It must reproduce the pristine run exactly: this checks that the edit changes nothing;
#     - the banded sampler with theta_hook.
#   Every other block (sigma^2, v, w, nu, tau^2, xi / gamma) is then compared, over 20 sweeps from the same default start.
#   The conditionals are the same code text, so any difference larger than floating-point roundoff (the sparse and the dense D
#   product differ in the last bits) is a bug. Pass: instrumented == pristine exactly; banded vs pinned relative difference <= 1e-8.
# Part 2, numerical conditioning of the pinned dense theta draw on realistic states. A state is harvested from a 1500-sweep banded
#   run at n = 500 (VS, Normal, tau = 0.5). For that state: the weights, kappa(Q), the accuracy of the dense inverse (Q A - I),
#   the negative eigenvalues of the symmetrised A that mvrnorm clips, and the Mahalanobis statistic (theta - mu)'Q(theta - mu)/sigma^2
#   (chi-square with n df) for 2000 draws of each arm about the banded mean. Informative, not a rule: it shows which of the two theta
#   draws is exact when Q is ill-conditioned (the HS weights 1/(w tau^2) reach 1e11).
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 1L)
code <- normalizePath(args[1], mustWork = TRUE)
source(file.path(code, "E31_Engines", "common_cycle.R"))        # simulate_extreme
new_env <- function() {
  env <- new.env(parent = globalenv())
  env$library <- function(package, ...) {
    pkg <- as.character(substitute(package))
    if (pkg == "Bessel" && !requireNamespace(pkg, quietly = TRUE)) return(invisible(NULL))
    suppressPackageStartupMessages(base::library(pkg, character.only = TRUE))
  }
  env
}
pinned_file <- file.path(code, "Extreme_Onizuka", "source", "BQTF-function.R")
sha <- strsplit(system2("sha256sum", shQuote(pinned_file), stdout = TRUE), " ", fixed = TRUE)[[1]][1]
stopifnot(startsWith(sha, "58e073e2"), endsWith(sha, "3553"))
load_pinned <- function(instrumented) {   # the same edit as banded_validate_run.R, plus the final state
  lines <- readLines(pinned_file, warn = FALSE)
  if (instrumented) {
    ret <- which(trimws(lines) == "return(th.pos)"); stopifnot(length(ret) == 2L, all(ret %in% c(155L, 291L)))
    lines[ret] <- sub("return(th.pos)", paste0("return(structure(th.pos, sigma2 = sig.pos, state = ",
      "mget(c('sig2','vv','ww','nu','xi','tau2','gam'), ifnotfound = list(NULL))))"), lines[ret], fixed = TRUE)
  }
  env <- new_env(); eval(parse(text = lines), envir = env); env
}
Bn <- new_env(); sys.source(file.path(code, "E31_Engines", "BQTF-function_banded.R"), envir = Bn)
failures <- character(0)
check <- function(ok, label, detail = "") {
  cat(if (isTRUE(ok)) "PASS " else "FAIL ", label, if (nzchar(detail)) paste0(" | ", detail) else "", "\n", sep = "")
  if (!isTRUE(ok)) failures <<- c(failures, label)
}
rel <- function(a, b) { a <- as.numeric(a); b <- as.numeric(b); if (!length(a) && !length(b)) return(0)
  if (length(a) != length(b)) return(Inf); max(abs(a - b) / pmax(abs(b), 1e-300)) }

cat("=== Part 1: deterministic block check (fixed theta replaces the theta draw) ===\n")
make_hook <- function(f) { cnt <- 0L; function(n, mu, Sigma) { cnt <<- cnt + 1L; f(cnt) } }
configs <- list(list(n = 60L, base = "VS", noise = "Normal", tau = 0.3), list(n = 120L, base = "S", noise = "Beta", tau = 0.9))
for (cf in configs) {
  y <- simulate_extreme(1L, cf$n, cf$base, cf$noise, cf$tau)$y
  theta_k <- function(k) y + 0.05 * sin(k + seq_len(cf$n))
  for (prior in c("hs", "lap")) {
    fname <- c(hs = "BQTF.MCMC.HS.multi", lap = "BQTF.MCMC.Lap.multi")[[prior]]; mc <- 20L
    lab <- sprintf("%s n=%d %s %s tau=%.2f", prior, cf$n, cf$base, cf$noise, cf$tau)
    e0 <- load_pinned(FALSE); e0$mvrnorm <- make_hook(theta_k)
    set.seed(7); th0 <- e0[[fname]](X = seq_len(cf$n), Y = y, TForder = 2, pp = cf$tau, mc = mc, sparse = FALSE, sig.init = c(1, 1))
    e1 <- load_pinned(TRUE); e1$mvrnorm <- make_hook(theta_k)
    set.seed(7); th1 <- e1[[fname]](X = seq_len(cf$n), Y = y, TForder = 2, pp = cf$tau, mc = mc, sparse = FALSE, sig.init = c(1, 1))
    st1 <- attr(th1, "state"); sg1 <- attr(th1, "sigma2"); th1s <- structure(th1, sigma2 = NULL, state = NULL)
    check(identical(th0, th1s), paste("in-memory edit changes nothing (theta identical to pristine):", lab))
    eb <- Bn[[paste0(fname, ".banded")]]
    set.seed(7); rb <- eb(X = seq_len(cf$n), Y = y, TForder = 2, pp = cf$tau, mc = mc, sparse = FALSE, sig.init = c(1, 1),
                          aux_shape = 0.5, draw = "chol", extras = TRUE, theta_hook = theta_k)
    diffs <- c(theta = rel(rb$theta, th1s), sigma2_trace = rel(rb$sigma2, sg1))
    for (nm in intersect(names(rb$state), names(st1))) diffs[[paste0("state_", nm)]] <- rel(rb$state[[nm]], st1[[nm]])
    check(all(diffs <= 1e-8), paste("banded == pinned in every non-theta block after", mc, "sweeps:", lab),
          paste(sprintf("%s=%.1e", names(diffs), diffs), collapse = " "))
  }
}

cat("=== Part 2: conditioning of the pinned dense theta draw on realistic states, n = 500 ===\n")
dense_D <- function(location, TForder) {   # pinned BQTF-function.R lines 44-71 (TForder 2)
  n <- length(location)
  D1 <- matrix(0, n-1,n)
  for (i in 1:n-1) { for (j in 1:n) { if(i == j){ D1[i,j] <- 1 }; if(i+1 == j){ D1[i,j] <- -1 } } }
  D2 <- D1[1:(n-2),1:(n-1)]%*%diag(TForder/diff(location))%*%D1
  DD <- D1[1:(n-3),1:(n-2)]%*%diag(TForder/diff(location,lag=2))%*%D2
  rbind(t(matrix(c(1,rep(0, n-1), 0,1,rep(0, n-2), 0,0, 1, rep(0, n-3)), n, 3)),DD)
}
n <- 500L; tau <- 0.5; psi <- (1 - 2 * tau) / (tau * (1 - tau)); t2 <- 2 / (tau * (1 - tau))
y <- simulate_extreme(1L, n, "VS", "Normal", tau)$y
Dd <- dense_D(seq_len(n), 2); Dsp <- Bn$bqtf_banded_D(seq_len(n), 2)
fmt <- function(x) format(x, digits = 3)
for (prior in c("hs", "lap")) {
  fname <- c(hs = "BQTF.MCMC.HS.multi.banded", lap = "BQTF.MCMC.Lap.multi.banded")[[prior]]
  set.seed(1)
  r <- Bn[[fname]](X = seq_len(n), Y = y, TForder = 2, pp = tau, mc = 1500L, sparse = FALSE, sig.init = c(1, 1), aux_shape = 0.5, extras = TRUE)
  s <- r$state; vv <- as.numeric(s$vv)
  wvec <- if (prior == "hs") s$ww * c(rep(1, 3), rep(s$tau2, n - 3)) else s$ww
  cc <- (1 / vv) / t2; Bv <- ((y - psi * vv) / vv) / t2; sig2 <- s$sig2
  Qd <- t(Dd) %*% diag(1 / wvec) %*% Dd + diag(cc)             # the pinned expression
  ev <- eigen(Qd, symmetric = TRUE, only.values = TRUE)$values
  Ainv <- solve(Qd); A <- (t(Ainv) + Ainv) / 2
  eA <- eigen(A, symmetric = TRUE, only.values = TRUE)$values
  fac <- Bn$bqtf_banded_factor(Dsp, wvec, cc)
  mu_b <- as.numeric(as.matrix(Matrix::solve(fac$ch, matrix(Bv, ncol = 1L)))); mu_p <- as.numeric(A %*% Bv)
  bw <- function(m) max(abs(Qd %*% m - Bv)) / (max(abs(Qd)) * max(abs(m)) + max(abs(Bv)))
  M <- 2000L
  dr_p <- MASS::mvrnorm(M, mu_p, sig2 * A)
  dr_b <- t(vapply(seq_len(M), function(i) Bn$bqtf_banded_draw(fac, Bv, sig2, draw = "chol"), numeric(n)))
  maha <- function(dr) { Rm <- sweep(dr, 2, mu_b); d2 <- rowSums((Rm %*% Qd) * Rm) / sig2; c(mean_over_n = mean(d2) / n, var_over_2n = var(d2) / (2 * n)) }
  rough <- function(dr) mean(rowSums((dr %*% t(Dd))^2))        # E ||D theta||^2
  mp <- maha(dr_p); mb <- maha(dr_b)
  cat(sprintf("--- %s state (sweep 1500): 1/w in [%s, %s] (HS: including tau^2 = %s), cc in [%s, %s], sigma^2 = %s\n", prior, fmt(min(1 / wvec)),
              fmt(max(1 / wvec)), if (prior == "hs") fmt(s$tau2) else "n/a", fmt(min(cc)), fmt(max(cc)), fmt(sig2)))
  cat(sprintf("    kappa(Q) = %s; dense inverse: max|Q A - I| = %s; A has %d negative eigenvalue(s) (min %s) against a true smallest eigenvalue %s\n",
              fmt(max(ev) / min(ev)), fmt(max(abs(Qd %*% A - diag(n)))), sum(eA < 0), fmt(min(eA)), fmt(1 / max(ev))))
  cat(sprintf("    mean: banded vs dense rel diff %s; backward error banded %s, dense %s\n", fmt(max(abs(mu_b - mu_p)) / max(abs(mu_b))), fmt(bw(mu_b)), fmt(bw(mu_p))))
  cat(sprintf("    Mahalanobis about the banded mean (exact draws give mean/n = 1, var/(2n) = 1): banded %s %s | pinned dense %s %s\n",
              fmt(mb[[1]]), fmt(mb[[2]]), fmt(mp[[1]]), fmt(mp[[2]])))
  cat(sprintf("    E||D theta||^2: banded %s, pinned dense %s (ratio pinned/banded %s)\n", fmt(rough(dr_b)), fmt(rough(dr_p)), fmt(rough(dr_p) / rough(dr_b))))
  check(abs(mb[[1]] - 1) <= 0.06 && abs(mb[[2]] - 1) <= 0.12, sprintf("banded theta draws exact on the realistic %s state (Mahalanobis)", prior),
        sprintf("mean/n %.3f var/(2n) %.3f", mb[[1]], mb[[2]]))
  cat(sprintf("    INFO pinned dense draw on the same state: Mahalanobis mean/n %.3f %s\n", mp[[1]], if (abs(mp[[1]] - 1) > 0.06) "<-- NOT exact: numerical error in the dense path" else "(exact within error)"))
}

if (length(failures)) stop(length(failures), " check(s) failed: ", paste(failures, collapse = "; "))
cat("BANDED_DIAGNOSE_SUCCESS\n")
