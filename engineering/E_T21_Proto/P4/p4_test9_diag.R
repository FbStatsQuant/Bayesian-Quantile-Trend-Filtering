# E-T21 P4 lead: diagnostic for the two non-passing checks of the powered test 9 (job 3051491). Not a replacement for the test.
#   (a) rtgamma_lower against the EXACT truncated-Gamma CDF (pgamma, no grid): 4 x 1e5 iid draws in the T9-bind, T9-tang and PIL-bind
#       regimes; the grid CDF the test used is compared with the exact one on the same points; and the test's T9-bind seed-2 WRONG chain
#       (KS p = 3.8e-4 against the grid proposal CDF) is reproduced from its seed and retested against the exact CDF.
#   (b) the T9-free correct chain, seed 1 (KS p = 5e-7, z = +1.49), reproduced from its seed: ESS of eta, longest rejection run, distinct
#       values among the thinned draws, KS at thinning 20 / 100 / 400, and batch-means z at the target's 5/25/50/75/95% quantiles.
#       Seeds 4-8 of the same row add the KS p at thinning 20 and 400, to see how often thinning 20 fails.
# Usage, on a compute node:  Rscript --vanilla p4_test9_diag.R CODE OUT_RDS
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 2L)
code <- normalizePath(args[1], mustWork = TRUE); out <- args[2]
sdir <- file.path(code, "method", "individual"); lines <- readLines(file.path(sdir, "Individual_Sampler_PMALA_Augmented.R"))
main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv()); setwd(old)
stopifnot(requireNamespace("coda", quietly = TRUE))
RNGkind("Mersenne-Twister", "Inversion", "Rejection"); t_start <- proc.time()[["elapsed"]]
n <- 1000; ord <- 2L; r <- ord + 1; m <- n - r; v <- 1; sh <- m - v / r; ell_of <- function(kap) p4_floor(n, ord, kap)
cdf_grid <- function(logf, lo, hi, N = 400001L) {   # as in p4_test9_powered.R
  e <- seq(lo, hi, length.out = N); l <- logf(e); w <- exp(l - max(l)); cw <- c(0, cumsum((w[-1] + w[-N]) / 2)); Z <- cw[N]
  f <- approxfun(e, cw / Z, yleft = 0, yright = 1); function(x) f(log(x)) }
Fexact <- function(S, el) { lS <- pgamma(el, sh, S, lower.tail = FALSE, log.p = TRUE)
  function(x) -expm1(pgamma(pmax(x, el), sh, S, lower.tail = FALSE, log.p = TRUE) - lS) }
bm_z <- function(x, mu, nb = 50L) { b <- floor(length(x) / nb); se <- sd(colMeans(matrix(x[seq_len(b * nb)], b, nb))) / sqrt(nb); (mean(x) - mu) / se }
res <- list()
cat("== (a) rtgamma_lower vs the exact truncated-Gamma CDF (iid draws)\n")
for (rw in list(list(lab = "T9-bind", kap = 1e-2, f = 1), list(lab = "T9-tang", kap = 1e-2, f = 1.05), list(lab = "PIL-bind", kap = 1e-4, f = 1))) {
  el <- ell_of(rw$kap); S <- rw$f * (sh - 1) / el; Fx <- Fexact(S, el)
  sd_t <- 1 / sqrt(sh); Fg <- cdf_grid(function(e) sh * e - S * exp(e), log(el), log(el) + 40 * sd_t + max(0, log((sh - 1) / S) - log(el)))
  for (s in 1:4) {
    set.seed(7000L + s); x <- replicate(1e5, rtgamma_lower(sh, S, el))
    pe <- suppressWarnings(ks.test(x, Fx))$p.value; pg <- suppressWarnings(ks.test(x, Fg))$p.value
    gerr <- max(abs(Fg(x) - Fx(x)))
    cat(sprintf("   %-8s seed %d | 1e5 iid draws | KS exact p = %.3g | KS grid p = %.3g | max |grid - exact| CDF = %.2e | min/ell %.7f\n",
      rw$lab, s, pe, pg, gerr, min(x) / el))
    res[[length(res) + 1L]] <- data.frame(part = "a", row = rw$lab, seed = s, ks_exact = pe, ks_grid = pg, grid_err = gerr)
  }
}
# the test's T9-bind seed-2 WRONG chain: seed 9100 + 100 * 2 + 10 * 2 + 1 (row 2, seed 2, wrong = TRUE)
el <- ell_of(1e-2); S <- (sh - 1) / el; Fx <- Fexact(S, el)
set.seed(9100L + 100L * 2L + 10L * 2L + 1L); lam <- rtgamma_lower(sh, S, el); L <- numeric(2e5)
for (i in seq_len(2e5)) { st <- p4_lambda_step(lam, m, S, n, ord, v, log(n), el, wrong_w = TRUE); lam <- st$lambda; L[i] <- lam }
keep <- L[2001:2e5]; th <- keep[seq(1L, length(keep), by = 20L)]
p20 <- suppressWarnings(ks.test(th, Fx))$p.value; pall <- suppressWarnings(ks.test(keep, Fx))$p.value
cat(sprintf("   reproduced T9-bind seed-2 WRONG chain | KS exact p (thin 20, %d draws) = %.3g | KS exact p (all %d iid draws) = %.3g\n",
  length(th), p20, length(keep), pall))
res[[length(res) + 1L]] <- data.frame(part = "a-repro", row = "T9-bind", seed = 2L, ks_exact = p20, ks_grid = NA, grid_err = pall)

cat("\n== (b) T9-free correct kernel (beta = log n, kappa = 1e-4, S = m / 1e5): dependence check\n")
el <- ell_of(1e-4); S <- m / 1e5; be <- log(n)
lt <- function(e) sh * e - S * exp(e) + p4_logw(exp(e), n, ord, be)
d1 <- function(e) sh - S * exp(e) + (be * n / r) * exp(-e / r)
es <- uniroot(d1, c(log(el), log(el) + 10), extendInt = "downX", tol = 1e-12)$root
sd_t <- 1 / sqrt(S * exp(es) + (be * n / r^2) * exp(-es / r)); Fg <- cdf_grid(lt, es - 40 * sd_t, es + 40 * sd_t)
qs <- c(.05, .25, .5, .75, .95); eg <- seq(es - 40 * sd_t, es + 40 * sd_t, length.out = 400001L); cg <- Fg(exp(eg))
qeta <- vapply(qs, function(p) eg[which.min(abs(cg - p))], 0)
for (s in c(1L, 4:8)) {
  set.seed(9100L + 100L * 1L + 10L * s + 0L); lam <- rtgamma_lower(sh, S, el); L <- numeric(2e5); A <- logical(2e5)
  for (i in seq_len(2e5)) { st <- p4_lambda_step(lam, m, S, n, ord, v, be, el); lam <- st$lambda; L[i] <- lam; A[i] <- st$accept }
  keep <- L[2001:2e5]; eta <- log(keep)
  ess <- as.numeric(coda::effectiveSize(eta)); rl <- rle(!A[2001:2e5]); maxrej <- max(c(0L, rl$lengths[rl$values]))
  kp <- vapply(c(20L, 100L, 400L), function(t) suppressWarnings(ks.test(keep[seq(1L, length(keep), by = t)], Fg))$p.value, 0)
  nd <- length(unique(keep[seq(1L, length(keep), by = 20L)])); nt <- length(seq(1L, length(keep), by = 20L))
  zq <- vapply(seq_along(qs), function(j) bm_z(as.numeric(eta <= qeta[j]), qs[j]), 0)
  cat(sprintf("   seed %d | acc %.3f | ESS(eta) %.0f of %d (tau %.1f) | longest rejection run %d | thinned-20 distinct %d of %d | KS p thin 20 / 100 / 400 = %.2g / %.2g / %.2g | quantile z %s\n",
    s, mean(A), ess, length(keep), length(keep) / ess, maxrej, nd, nt, kp[1], kp[2], kp[3], paste(sprintf("%+.2f", zq), collapse = " ")))
  res[[length(res) + 1L]] <- data.frame(part = "b", row = "T9-free", seed = s, ks_exact = kp[1], ks_grid = kp[3], grid_err = ess)
}
cat(sprintf("\n== diagnostic done | %.0f s elapsed\n", proc.time()[["elapsed"]] - t_start))
saveRDS(do.call(rbind, res), out)
