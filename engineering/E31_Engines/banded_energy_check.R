# Energy cross-check and conditional check of the theta draw on one realistic state (n = 500). For NOTS; NOT YET RUN (PC no-execution rule).
# Usage (from the run folder):  Rscript --vanilla code/E31_Engines/banded_energy_check.R code PRIOR BASELINE OUTDIR
#   PRIOR = hs | lap, BASELINE = VS | S, OUTDIR = directory for energy_PRIOR_BASELINE.txt (also printed).
# State: a 1500-sweep run of the banded sampler on simulate_extreme(1, 500, BASELINE, "Normal", 0.5), set.seed(1), the same
# harvest as banded_diagnose.R Part 2 (so `hs VS` reproduces the diagnose job's HS state, kappa(Q) about 1.3e13; the state is not
# stored on disk by that job, it is regenerated here and the printed kappa and weight range identify it).
# Reports, for 2,000 draws of the pinned dense recipe (MASS::mvrnorm(A B, sigma^2 A) with A the symmetrised dense inverse) and
# 2,000 banded draws, all taken about the banded mean mu_b, r = theta - mu_b:
#   - the ENERGY computed WITHOUT the dense quadratic form: sum_i (D r)_i^2 / W_i + sum_i c_i r_i^2 over sigma^2 (HQ P7b cross-check,
#     from the adviser memo); exact draws give mean/n = 1 and var/(2n) = 1 (chi-square, n df);
#   - the same energy with the dense quadratic form r'Qr (the diagnose job's statistic), for comparison;
#   - kappa(Q), max|Q A - I|, the negative eigenvalues of the symmetrised A against the true smallest eigenvalue, and the
#     backward errors of the banded and the dense solve.
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 4L)
code <- normalizePath(args[1], mustWork = TRUE); prior <- args[2]; baseline <- args[3]; outdir <- args[4]
stopifnot(prior %in% c("hs", "lap"), baseline %in% c("VS", "S")); dir.create(outdir, showWarnings = FALSE, recursive = TRUE)
source(file.path(code, "E31_Engines", "common_cycle.R"))        # simulate_extreme
env <- new.env(parent = globalenv())
env$library <- function(package, ...) {
  pkg <- as.character(substitute(package))
  if (pkg == "Bessel" && !requireNamespace(pkg, quietly = TRUE)) return(invisible(NULL))
  suppressPackageStartupMessages(base::library(pkg, character.only = TRUE))
}
sys.source(file.path(code, "E31_Engines", "BQTF-function_banded.R"), envir = env)
dense_D <- function(location, TForder) {   # pinned BQTF-function.R lines 44-71 (TForder 2)
  n <- length(location)
  D1 <- matrix(0, n-1,n)
  for (i in 1:n-1) { for (j in 1:n) { if(i == j){ D1[i,j] <- 1 }; if(i+1 == j){ D1[i,j] <- -1 } } }
  D2 <- D1[1:(n-2),1:(n-1)]%*%diag(TForder/diff(location))%*%D1
  DD <- D1[1:(n-3),1:(n-2)]%*%diag(TForder/diff(location,lag=2))%*%D2
  rbind(t(matrix(c(1,rep(0, n-1), 0,1,rep(0, n-2), 0,0, 1, rep(0, n-3)), n, 3)),DD)
}
n <- 500L; tau <- 0.5; psi <- (1 - 2 * tau) / (tau * (1 - tau)); t2 <- 2 / (tau * (1 - tau))
y <- simulate_extreme(1L, n, baseline, "Normal", tau)$y
Dd <- dense_D(seq_len(n), 2); Dsp <- env$bqtf_banded_D(seq_len(n), 2)
fname <- c(hs = "BQTF.MCMC.HS.multi.banded", lap = "BQTF.MCMC.Lap.multi.banded")[[prior]]
set.seed(1)
r <- env[[fname]](X = seq_len(n), Y = y, TForder = 2, pp = tau, mc = 1500L, sparse = FALSE, sig.init = c(1, 1), aux_shape = 0.5, extras = TRUE)
s <- r$state; vv <- as.numeric(s$vv)
wvec <- if (prior == "hs") s$ww * c(rep(1, 3), rep(s$tau2, n - 3)) else s$ww        # W_i of each row of D (the three anchor rows have tau2 = 1)
cc <- (1 / vv) / t2; Bv <- ((y - psi * vv) / vv) / t2; sig2 <- s$sig2
Qd <- t(Dd) %*% diag(1 / wvec) %*% Dd + diag(cc)                                    # the pinned expression
ev <- eigen(Qd, symmetric = TRUE, only.values = TRUE)$values
Ainv <- solve(Qd); A <- (t(Ainv) + Ainv) / 2
eA <- eigen(A, symmetric = TRUE, only.values = TRUE)$values
fac <- env$bqtf_banded_factor(Dsp, wvec, cc)
mu_b <- as.numeric(as.matrix(Matrix::solve(fac$ch, matrix(Bv, ncol = 1L)))); mu_p <- as.numeric(A %*% Bv)
bw <- function(m) max(abs(Qd %*% m - Bv)) / (max(abs(Qd)) * max(abs(m)) + max(abs(Bv)))
M <- 2000L
set.seed(2)
dr_p <- MASS::mvrnorm(M, mu_p, sig2 * A)
dr_b <- t(vapply(seq_len(M), function(i) env$bqtf_banded_draw(fac, Bv, sig2, draw = "chol"), numeric(n)))
energy_sum <- function(dr) {   # no dense quadratic form: sum_i (D r)_i^2 / W_i + sum_i c_i r_i^2, over sigma^2
  Rm <- t(sweep(dr, 2, mu_b)); Dr <- as.matrix(Dsp %*% Rm)
  (colSums(Dr^2 / wvec) + colSums(cc * Rm^2)) / sig2
}
energy_dense <- function(dr) { Rm <- sweep(dr, 2, mu_b); rowSums((Rm %*% Qd) * Rm) / sig2 }
st <- function(e) c(mean_over_n = mean(e) / n, var_over_2n = var(e) / (2 * n))
fmt <- function(x) format(x, digits = 4)
eb <- energy_sum(dr_b); ep <- energy_sum(dr_p); db <- energy_dense(dr_b); dp <- energy_dense(dr_p)
lines <- c(
  sprintf("state: %s, %s/Normal/tau 0.5, n = 500, banded run of 1500 sweeps (seed 1); 1/w in [%s, %s]%s, cc in [%s, %s], sigma^2 = %s",
          prior, baseline, fmt(min(1 / wvec)), fmt(max(1 / wvec)), if (prior == "hs") sprintf(" (tau^2 = %s)", fmt(s$tau2)) else "", fmt(min(cc)), fmt(max(cc)), fmt(sig2)),
  sprintf("kappa(Q) = %s; dense inverse max|Q A - I| = %s; symmetrised A has %d negative eigenvalue(s), min %s, true smallest eigenvalue %s",
          fmt(max(ev) / min(ev)), fmt(max(abs(Qd %*% A - diag(n)))), sum(eA < 0), fmt(min(eA)), fmt(1 / max(ev))),
  sprintf("scaled residual of Q mu = B: banded %s, dense %s; mean banded vs dense, relative difference %s", fmt(bw(mu_b)), fmt(bw(mu_p)), fmt(max(abs(mu_b - mu_p)) / max(abs(mu_b)))),
  sprintf("ENERGY by sums (no dense quadratic form), mean/n and var/(2n): banded %s %s | pinned %s %s", fmt(st(eb)[[1]]), fmt(st(eb)[[2]]), fmt(st(ep)[[1]]), fmt(st(ep)[[2]])),
  sprintf("ENERGY by the dense quadratic form r'Qr (the diagnose statistic): banded %s %s | pinned %s %s", fmt(st(db)[[1]]), fmt(st(db)[[2]]), fmt(st(dp)[[1]]), fmt(st(dp)[[2]])),
  sprintf("agreement of the two energy computations on the banded draws: max relative difference %s", fmt(max(abs(eb - db) / pmax(abs(db), 1e-300)))),
  sprintf("verdict banded: %s | pinned dense: %s  (exact draws: mean/n within 0.06 of 1 and var/(2n) within 0.12 of 1, by the sums)",
          if (abs(st(eb)[[1]] - 1) <= 0.06 && abs(st(eb)[[2]] - 1) <= 0.12) "EXACT" else "NOT EXACT",
          if (abs(st(ep)[[1]] - 1) <= 0.06 && abs(st(ep)[[2]] - 1) <= 0.12) "exact within error" else "NOT EXACT"))
writeLines(lines, file.path(outdir, sprintf("energy_%s_%s.txt", prior, baseline))); cat(lines, sep = "\n")
cat("BANDED_ENERGY_CHECK_DONE\n")
