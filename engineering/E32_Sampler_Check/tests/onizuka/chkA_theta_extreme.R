# E32 reviewer check A (read-only on the repo): the banded theta building blocks at clamp-extreme states.
# Usage: Rscript --vanilla chkA_theta_extreme.R REPO
args <- commandArgs(trailingOnly = TRUE); repo <- normalizePath(args[1], mustWork = TRUE)
f <- file.path(repo, "engineering", "E31_Engines", "BQTF-function_banded.R")
env <- new.env(parent = globalenv())
env$library <- function(package, ...) { pkg <- as.character(substitute(package))
  if (!requireNamespace(pkg, quietly = TRUE)) return(invisible(NULL)); suppressPackageStartupMessages(base::library(pkg, character.only = TRUE)) }
env$rgig <- function(...) stop("rgig not available"); env$rinvgamma <- function(...) stop("rinvgamma not available")
sys.source(f, envir = env)
cat("Matrix", as.character(packageVersion("Matrix")), R.version.string, "\n")
set.seed(32)

# 1. Lt semantics, full-matrix identity (n = 50): M = L^-T column by column, M M' == Q^-1
n <- 50L; D <- env$bqtf_banded_D(seq_len(n), 2L)
w <- exp(runif(n, log(1e-3), log(1e3))); cc <- exp(runif(n, -2, 2))
fac <- env$bqtf_banded_factor(D, w, cc)
M <- as.matrix(Matrix::solve(fac$ch, diag(n), system = "Lt"))
Qi <- solve(as.matrix(fac$Q))
cat(sprintf("1. n=50: max|M M' - Q^-1| / max|Q^-1| = %.2e ; M upper-triangular: %s\n", max(abs(M %*% t(M) - Qi)) / max(abs(Qi)), all(M[lower.tri(M)] == 0)))

# 2. First-sweep guard margin at the start state (w = 1, v = 1), index mode, the paper's taus and n
for (nn in c(500L, 1000L, 2000L)) for (tau in c(0.05, 0.25, 0.5, 0.75, 0.95)) {
  Dn <- env$bqtf_banded_D(seq_len(nn), 2L); t2 <- 2 / (tau * (1 - tau))
  fc <- env$bqtf_banded_factor(Dn, rep(1, nn), rep(1 / t2, nn))
  g <- replicate(5, { z <- rnorm(nn); x <- as.numeric(as.matrix(Matrix::solve(fc$ch, matrix(z, ncol = 1), system = "Lt")))
    abs(sum(x * as.numeric(as.matrix(fc$Q %*% x))) - sum(z^2)) / sum(z^2) })
  if (tau %in% c(0.05, 0.5)) cat(sprintf("2. guard gap at start, n=%d tau=%.2f: max %.1e (limit 1e-6)\n", nn, tau, max(g)))
}

# 3. Exactness at clamp-extreme states. Robust energy (positive sums only): e = sum (D x)^2 / W + sum c x^2 for x = L^-T z; exact iff e = z'z.
robust_gap <- function(Dn, wv, cv, fc, reps = 200L) {
  max(replicate(reps, { z <- rnorm(length(wv)); x <- as.numeric(as.matrix(Matrix::solve(fc$ch, matrix(z, ncol = 1), system = "Lt")))
    e <- sum(as.numeric(as.matrix(Dn %*% x))^2 / wv) + sum(cv * x^2); abs(e - sum(z^2)) / sum(z^2) }))
}
mean_resid <- function(Dn, wv, cv, fc, B) {   # gradient of the quadratic by sums: D'(W^-1 D mu) + c mu - B, scaled
  mu <- as.numeric(as.matrix(Matrix::solve(fc$ch, matrix(B, ncol = 1))))
  g <- as.numeric(as.matrix(Matrix::crossprod(Dn, as.numeric(as.matrix(Dn %*% mu)) / wv))) + cv * mu - B
  max(abs(g)) / (max(abs(fc$Q)) * max(abs(mu)) + max(abs(B)))
}
for (nn in c(500L, 2000L)) {
  Dn <- env$bqtf_banded_D(seq_len(nn), 2L); y <- 2 + sin(4 * seq_len(nn) / nn - 2) + rnorm(nn, 0, 0.3)
  mk <- function(tau, v) { t2 <- 2 / (tau * (1 - tau)); psi <- (1 - 2 * tau) / (tau * (1 - tau)); list(cc = (1 / v) / t2, B = ((y - psi * v) / v) / t2) }
  vex <- pmax(rexp(nn, 1 / 0.13), 1e-6)
  wmix <- exp(runif(nn, log(1e-6), log(1e2))); wmix[sample.int(nn, round(0.08 * nn))] <- 1e-6
  states <- list(
    `HS all difference rows at both floors (W = 1e-11), tau 0.5` = c(list(w = c(1, 1, 1, rep(1e-11, nn - 3L))), mk(0.5, vex)),
    `HS tau2 floor, w log-uniform with 8% at floor, tau 0.5` = c(list(w = c(wmix[1:3], wmix[-(1:3)] * 1e-5)), mk(0.5, vex)),
    `HS tau2 floor, w half at 1e-6 half at 1e6, anchors 1e6, tau 0.05` = c(list(w = c(rep(1e6, 3), sample(c(1e-6, 1e6), nn - 3L, TRUE) * 1e-5)), mk(0.05, vex)),
    `HS all floors, v from 1e-6 (floor) to 50, tau 0.05` = c(list(w = c(1e-6, 1e-6, 1e-6, rep(1e-11, nn - 3L))), mk(0.05, exp(runif(nn, log(1e-6), log(50))))),
    `HS tau2 ceiling and w ceiling (W = 1e11), tau 0.95` = c(list(w = c(1, 1, 1, rep(1e11, nn - 3L))), mk(0.95, vex)),
    `Laplace w half at 1e-6 half at 1e6, tau 0.5` = c(list(w = sample(c(1e-6, 1e6), nn, TRUE)), mk(0.5, vex)))
  for (sn in names(states)) {
    s <- states[[sn]]
    fc <- tryCatch(env$bqtf_banded_factor(Dn, s$w, s$cc), error = function(e) conditionMessage(e))
    if (is.character(fc)) { cat(sprintf("3. n=%d %s: CHOLESKY STOPPED: %s\n", nn, sn, fc)); next }
    kap <- if (nn == 500L) { ev <- eigen(as.matrix(fc$Q), symmetric = TRUE, only.values = TRUE)$values; max(ev) / min(ev) } else NA
    # energy of full draws through bqtf_banded_draw (sig2 = 0.136), M = 300, about the banded mean
    sig2 <- 0.136; mu <- as.numeric(as.matrix(Matrix::solve(fc$ch, matrix(s$B, ncol = 1))))
    en <- replicate(300L, { r <- env$bqtf_banded_draw(fc, s$B, sig2, draw = "chol") - mu
      (sum(as.numeric(as.matrix(Dn %*% r))^2 / s$w) + sum(s$cc * r^2)) / sig2 })
    cat(sprintf("3. n=%d %s: kappa %.1e | max rel gap x'Qx vs z'z (200 z, by sums) %.1e | mean residual %.1e | energy mean/n %.4f (4 SE = %.4f), var/2n %.3f\n",
                nn, sn, kap, robust_gap(Dn, s$w, s$cc, fc), mean_resid(Dn, s$w, s$cc, fc, s$B), mean(en) / nn, 4 * sqrt(2 / (nn * 300)), var(en) / (2 * nn)))
  }
}
cat("CHK_A_DONE\n")
