# E-T21 P4 lead: powered test 9, v2i = v2 with an INDEPENDENT reference weight (register §7 H27, 8255184; advisory, adopted).
# v2 built the reference log-density with the sampler's own p4_logw, so it checked the wiring, not the weight formula. v2i writes the
# P4 weight out by hand from the row constants, log w(lambda) = -beta n lambda^(-1/r), and never calls p4_logw on the reference side;
# the kernel under test (p4_lambda_step) is unchanged. Seeds, rows, statistics and thresholds are v2's, so the chains are v2's chains.
# v2 header follows.
# E-T21 P4 lead: powered test 9, v2 (gate G1(a), ALIGNMENT_REGISTER.md). Same kernel, rows and reference CDFs as p4_test9_powered.R (v1,
# job 3051491, recorded verdict FAILED 2/42, both test-design artefacts, diagnosed in job 3051575 by p4_test9_diag.R). v2 changes only the
# statistics, as the diagnostic proposed, and uses FRESH seeds (base 9500; v1 used 9100) with M = 2e5 in every row:
#   correct kernel: KS on the chain thinned at ceil(2 tau^) (tau^ = kept length / coda ESS of eta), floor 20; batch-means z (50 batches,
#     full kept chain) for E[eta] and for the target's 5/25/50/75/95% quantile indicators. v1 thinned at 20 whatever tau was, which made
#     KS anti-conservative at acceptance 0.27 (tau 32-81, rejection runs up to 2,584).
#   WRONG kernel (wrong_w = TRUE: always accepts, so its draws are iid from rtgamma_lower): KS on ALL kept draws, against the target and
#     against the proposal law (the latter tests rtgamma_lower).
# Tests the shared sampler's p4_lambda_step as loaded from the run snapshot; the sampler file is not edited; no compiled code needed.
# Usage, on a compute node:  Rscript --vanilla p4_test9_v2i.R CODE OUT_RDS
#
# Target at fixed (m, S): lt(eta) = sh eta - S e^eta - beta n e^(-eta/r), eta >= log ell, sh = m - v/r; proposal lp(eta) = sh eta - S e^eta.
# Rows (n = 1000, order 2, r = 3, m = 997, v = 1), as v1:
#   T9-free    floor-free control (beta = log n, kappa = 1e-4, S = m / 1e5)
#   T9-bind    POWERED floor-binding row (beta = log n, kappa = 1e-2, S = (sh - 1)/ell: proposal mode exactly at the floor)
#   T9-tang    floor binding, proposal mode 5% below the floor (S = 1.05 (sh - 1)/ell): rtgamma_lower's tangent-envelope branch
#   PIL-*      the pilot's settings (beta = 1, kappa = 1e-4): floor binding, and S at lambda ~ 1e4 (VS), 1.5e4 (S), 5e5 (over-smoothed)
# Pre-registered assertions (fixed before the run). 21 (row, seed) pairs per kernel; KS thresholds are 1e-4 so that each family of 21
# KS tests has a false-fail rate of about 0.2% (v1 used 1e-3, about 2% per family); z threshold 4.5 (two-sided 7e-6 per statistic):
#   correct kernel, every row and seed: min draw >= ell, KS p > 1e-4 (thinned at 2 tau^), every |z| < 4.5 (mean and 5 quantiles);
#   WRONG vs the proposal law, every row and seed: KS p > 1e-4 (rtgamma_lower exact);
#   WRONG vs the target, every row with power index >= 0.25: KS p < 1e-6 in every seed (rows below 0.25 reported only).
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 2L)
code <- normalizePath(args[1], mustWork = TRUE); out <- args[2]
sdir <- file.path(code, "method", "individual"); lines <- readLines(file.path(sdir, "Individual_Sampler_PMALA_Augmented.R"))
main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv()); setwd(old)
stopifnot(exists("p4_lambda_step"), exists("rtgamma_lower"), requireNamespace("coda", quietly = TRUE))
RNGkind("Mersenne-Twister", "Inversion", "Rejection")
t_start <- proc.time()[["elapsed"]]

n <- 1000; ord <- 2L; r <- ord + 1; m <- n - r; v <- 1; sh <- m - v / r
ell_of <- function(kap) kap * n^(r - 0.5)                    # ell_n = kappa n^(r - 1/2), by hand (not p4_floor)
rows <- list(
  list(lab = "T9-free",    beta = log(n), kap = 1e-4, S = m / 1e5),
  list(lab = "T9-bind",    beta = log(n), kap = 1e-2, S = (sh - 1) / ell_of(1e-2)),
  list(lab = "T9-tang",    beta = log(n), kap = 1e-2, S = 1.05 * (sh - 1) / ell_of(1e-2)),
  list(lab = "PIL-bind",   beta = 1,      kap = 1e-4, S = (sh - 1) / ell_of(1e-4)),
  list(lab = "PIL-VS",     beta = 1,      kap = 1e-4, S = (sh - 1) / 1e4),
  list(lab = "PIL-S",      beta = 1,      kap = 1e-4, S = (sh - 1) / 1.5e4),
  list(lab = "PIL-smooth", beta = 1,      kap = 1e-4, S = (sh - 1) / 5e5))
SEEDS <- 1:3; M <- 200000L; BURN <- 2000L; NB <- 50L; QS <- c(.05, .25, .5, .75, .95)
KS_OK <- 1e-4; KS_FAIL <- 1e-6; Z_OK <- 4.5; POWER_MIN <- 0.25
bm_z <- function(x, mu, nb = NB) { b <- floor(length(x) / nb); se <- sd(colMeans(matrix(x[seq_len(b * nb)], b, nb))) / sqrt(nb); (mean(x) - mu) / se }
cdf_grid <- function(logf, lo, hi, N = 400001L) {   # CDF in lambda, mean of eta and eta-quantiles from a log-density in eta on [lo, hi]
  e <- seq(lo, hi, length.out = N); l <- logf(e); w <- exp(l - max(l))
  cw <- c(0, cumsum((w[-1] + w[-N]) / 2)); Z <- cw[N]; cw <- cw / Z
  mu <- sum(((e * w)[-1] + (e * w)[-N]) / 2) / Z
  f <- approxfun(e, cw, yleft = 0, yright = 1); qf <- approxfun(cw, e, ties = mean)
  list(F = function(x) f(log(x)), mean_eta = mu, q_eta = qf(QS), mass_hi = w[N], mass_lo = w[1]) }

tab <- list()
for (ir in seq_along(rows)) {
  rw <- rows[[ir]]; el <- ell_of(rw$kap); be <- rw$beta; S <- rw$S
  lt <- function(e) sh * e - S * exp(e) - be * n * exp(-e / r)    # H27: P4 weight written out, not p4_logw
  lp <- function(e) sh * e - S * exp(e)
  d1 <- function(e) sh - S * exp(e) + (be * n / r) * exp(-e / r)
  e_free <- uniroot(d1, c(log(el) - 5, log(el) + 5), extendInt = "downX", tol = 1e-12)$root
  e_star <- max(e_free, log(el)); sd_t <- 1 / sqrt(S * exp(e_star) + (be * n / r^2) * exp(-e_star / r))
  e_prop <- max(log((sh - 1) / S), log(el))
  lo <- max(log(el), min(e_star, e_prop) - 40 * sd_t); hi <- max(e_star, e_prop) + 40 * sd_t
  Gt <- cdf_grid(lt, lo, hi); Gp <- cdf_grid(lp, lo, hi)
  stopifnot(Gt$mass_hi < 1e-100, Gp$mass_hi < 1e-100, lo == log(el) || (Gt$mass_lo < 1e-100 && Gp$mass_lo < 1e-100))
  slope <- (be * n / r) * exp(-e_star / r); pidx <- slope * sd_t; powered <- pidx >= POWER_MIN
  branch <- if (el > (sh - 1) / S) "tangent" else "inverse-cdf"
  cat(sprintf("== %-10s beta %.3g kappa %.0e ell %.4g S %.4g | target mode %.4g (%s) sd_eta %.3g | power index %.3f%s | proposal branch %s\n",
    rw$lab, be, rw$kap, el, S, exp(e_star), if (e_free < log(el)) "AT FLOOR" else sprintf("%.3g x ell", exp(e_star) / el), sd_t, pidx,
    if (powered) " (powered)" else " (report only)", branch))
  for (sd_ in SEEDS) for (wrong in c(FALSE, TRUE)) {
    set.seed(9500L + 100L * ir + 10L * sd_ + wrong)
    lam <- rtgamma_lower(sh, S, el); L <- numeric(M); A <- logical(M)
    t0 <- proc.time()[["elapsed"]]
    for (i in seq_len(M)) { st <- p4_lambda_step(lam, m, S, n, ord, v, be, el, wrong_w = wrong); lam <- st$lambda; L[i] <- lam; A[i] <- st$accept }
    secs <- proc.time()[["elapsed"]] - t0
    keep <- L[seq.int(BURN + 1L, M)]; eta <- log(keep)
    if (!wrong) {
      tau <- length(eta) / as.numeric(coda::effectiveSize(eta)); thin <- max(20L, as.integer(ceiling(2 * tau)))
      xs <- keep[seq(1L, length(keep), by = thin)]
      zs <- c(mean = bm_z(eta, Gt$mean_eta), vapply(seq_along(QS), function(j) bm_z(as.numeric(eta <= Gt$q_eta[j]), QS[j]), 0))
      ks_t <- suppressWarnings(ks.test(xs, Gt$F))$p.value; ks_p <- NA_real_
    } else {
      tau <- 1; thin <- 1L; xs <- keep; zs <- c(mean = (mean(eta) - Gt$mean_eta) / (sd(eta) / sqrt(length(eta))), rep(NA_real_, length(QS)))
      ks_t <- suppressWarnings(ks.test(xs, Gt$F))$p.value; ks_p <- suppressWarnings(ks.test(xs, Gp$F))$p.value
    }
    tab[[length(tab) + 1L]] <- data.frame(row = rw$lab, seed = sd_, kernel = if (wrong) "WRONG" else "correct", beta = be, kappa = rw$kap,
      ell = el, S = S, M = M, powered = powered, power_index = pidx, branch = branch, acc = mean(A), tau = tau, thin = thin, n_ks = length(xs),
      min_over_ell = min(L) / el, median_over_ell = median(keep) / el, ks_target = ks_t, ks_proposal = ks_p,
      z_mean = zs[[1]], z_q_maxabs = if (wrong) NA_real_ else max(abs(zs[-1])), secs = secs)
    cat(sprintf("   seed %d %-7s | acc %.3f | tau %.1f thin %d (%d draws) | min/ell %.6f | KS vs target p = %.3g | z mean %+.2f%s%s | %.1f s\n",
      sd_, if (wrong) "WRONG" else "correct", mean(A), tau, thin, length(xs), min(L) / el, ks_t, zs[[1]],
      if (wrong) "" else sprintf(" | z quantiles %s", paste(sprintf("%+.2f", zs[-1]), collapse = " ")),
      if (wrong) sprintf(" | KS vs proposal p = %.3g", ks_p) else "", secs))
  }
}
tab <- do.call(rbind, tab)
tc <- tab[tab$kernel == "correct", ]; tW <- tab[tab$kernel == "WRONG", ]
chk_c <- tc$min_over_ell >= 1 & tc$ks_target > KS_OK & abs(tc$z_mean) < Z_OK & tc$z_q_maxabs < Z_OK
chk_p <- tW$ks_proposal > KS_OK & tW$min_over_ell >= 1
chk_w <- tW$ks_target[tW$powered] < KS_FAIL
cat("\n== Summary by row (correct-kernel acceptance = the pilot's lambda-MH acceptance at that S)\n")
for (lab in unique(tab$row)) {
  a <- tc[tc$row == lab, ]; b <- tW[tW$row == lab, ]
  cat(sprintf("   %-10s | correct: acc %.3f, tau %s, KS p %s, max|z| %s | WRONG: KS p vs target %s, vs proposal %s | %s\n", lab, mean(a$acc),
    paste(sprintf("%.0f", a$tau), collapse = "/"), paste(formatC(a$ks_target, digits = 2, format = "g"), collapse = "/"),
    paste(sprintf("%.2f", pmax(abs(a$z_mean), a$z_q_maxabs)), collapse = "/"),
    paste(formatC(b$ks_target, digits = 2, format = "g"), collapse = "/"), paste(formatC(b$ks_proposal, digits = 2, format = "g"), collapse = "/"),
    if (b$powered[1]) "WRONG must fail" else "WRONG reported only"))
}
ok <- all(chk_c) && all(chk_p) && all(chk_w)
cat(sprintf("\n== correct kernel passes: %s (%d/%d) | rtgamma_lower vs proposal law: %s (%d/%d) | WRONG fails in powered rows: %s (%d/%d)\n",
  all(chk_c), sum(chk_c), length(chk_c), all(chk_p), sum(chk_p), length(chk_p), all(chk_w), sum(chk_w), length(chk_w)))
total <- proc.time()[["elapsed"]] - t_start
cat(sprintf("== POWERED TEST 9 v2i (independent reference weight): %s | %.0f s elapsed\n", if (ok) "PASSED" else "FAILED", total))
saveRDS(list(table = tab, rows = rows, ok = ok, chk = list(correct = chk_c, proposal = chk_p, wrong = chk_w), seconds = total,
             host = Sys.info()[["nodename"]]), out)
if (!ok) quit(status = 1L)
