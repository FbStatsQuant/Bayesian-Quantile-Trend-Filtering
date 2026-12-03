# E-T21 P4 lead: powered replacement for test 9's floor-binding row (engineering/E_T21_Audit/P4_TEST9_NOTE.md, AUDIT.md §3.3).
# Tests the shared sampler's P4 lambda kernel p4_lambda_step (independence MH from rtgamma_lower, weight w = exp(-beta n lambda^(-1/r)))
# as loaded from the run snapshot; the sampler file is not edited. No compiled code is needed (load_prox_cpp is not called).
# Usage, on a compute node:  Rscript --vanilla p4_test9_powered.R CODE OUT_RDS
#   CODE = the run snapshot's code/ folder (holds method/individual/Individual_Sampler_PMALA_Augmented.R at 9f2476f).
#
# Target at fixed (m, S): lambda | theta ∝ lambda^(sh - 1) e^(-S lambda) w(lambda) on [ell, Inf), sh = m - v/r, i.e. in eta = log lambda
#   lt(eta) = sh eta - S e^eta - beta n e^(-eta/r),  eta >= log ell.          The proposal law alone is lp(eta) = sh eta - S e^eta.
# The reference CDFs are trapezoid integrals of exp(lt) and exp(lp) on a 400001-point eta grid of +-40 target sd around the modes.
# Rows (n = 1000, order 2, r = 3, m = 997, v = 1):
#   T9-free   floor-free control (test 9's row: beta = log n, kappa = 1e-4, S = m / 1e5)
#   T9-bind   POWERED floor-binding row (beta = log n, kappa = 1e-2, S = (sh - 1)/ell: the proposal's mode is exactly at the floor,
#             relative width ~ m^(-1/2) ~ 3%, log w varies ~1 nat over the target)                 [replaces test 9's weak row]
#   T9-tang   floor binding, proposal mode 5% below the floor (S = 1.05 (sh - 1)/ell): exercises rtgamma_lower's tangent-envelope branch
#   PIL-*     the pilot's settings (beta = 1, kappa = 1e-4): floor binding (S = (sh - 1)/ell), and S at the lambda typical of VS (1e4),
#             S (1.5e4) and an over-smoothed chain (5e5; the P2 S lambda~ at n1000), S = (sh - 1)/lambda_typ
# Per row and seed: the correct kernel and the WRONG kernel (wrong_w = TRUE: unweighted proposal, always accepted), M steps from a start
# inside the target, burn 2000, KS on every 20th draw against the target CDF; batch-means z for E[eta] (50 batches, full chain).
# The WRONG chain is also tested against the proposal CDF (checks rtgamma_lower itself in the row's branch).
# Pre-registered assertions:
#   correct kernel, every row and seed: min draw >= ell, KS p > 1e-3, |z| < 4.5;
#   WRONG vs the proposal law, every row and seed: KS p > 1e-3 (rtgamma_lower is exact);
#   WRONG vs the target, every row whose power index (beta n / r) lambda*^(-1/r) sd_eta >= 0.25 (the WRONG law's standardized shift):
#     KS p < 1e-6 in every seed. Rows below 0.25 are reported only.
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 2L)
code <- normalizePath(args[1], mustWork = TRUE); out <- args[2]
sdir <- file.path(code, "method", "individual"); lines <- readLines(file.path(sdir, "Individual_Sampler_PMALA_Augmented.R"))
main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv()); setwd(old)
stopifnot(exists("p4_lambda_step"), exists("rtgamma_lower"), exists("p4_logw"), exists("p4_floor"))
RNGkind("Mersenne-Twister", "Inversion", "Rejection")
t_start <- proc.time()[["elapsed"]]

n <- 1000; ord <- 2L; r <- ord + 1; m <- n - r; v <- 1; sh <- m - v / r
ell_of <- function(kap) p4_floor(n, ord, kap)
rows <- list(
  list(lab = "T9-free",    beta = log(n), kap = 1e-4, S = m / 1e5,                     M = 2e5),
  list(lab = "T9-bind",    beta = log(n), kap = 1e-2, S = (sh - 1) / ell_of(1e-2),        M = 2e5),
  list(lab = "T9-tang",    beta = log(n), kap = 1e-2, S = 1.05 * (sh - 1) / ell_of(1e-2), M = 5e4),
  list(lab = "PIL-bind",   beta = 1,      kap = 1e-4, S = (sh - 1) / ell_of(1e-4),        M = 5e4),
  list(lab = "PIL-VS",     beta = 1,      kap = 1e-4, S = (sh - 1) / 1e4,                 M = 5e4),
  list(lab = "PIL-S",      beta = 1,      kap = 1e-4, S = (sh - 1) / 1.5e4,               M = 5e4),
  list(lab = "PIL-smooth", beta = 1,      kap = 1e-4, S = (sh - 1) / 5e5,                 M = 5e4))
SEEDS <- 1:3; BURN <- 2000L; THIN <- 20L; NB <- 50L
bm_se <- function(x, nb = NB) { b <- floor(length(x) / nb); sd(colMeans(matrix(x[seq_len(b * nb)], b, nb))) / sqrt(nb) }
cdf_grid <- function(logf, lo, hi, N = 400001L) {   # CDF in lambda (and mean of eta) from a log-density in eta on [lo, hi]
  e <- seq(lo, hi, length.out = N); l <- logf(e); w <- exp(l - max(l))
  cw <- c(0, cumsum((w[-1] + w[-N]) / 2)); Z <- cw[N]
  mu <- sum(((e * w)[-1] + (e * w)[-N]) / 2) / Z
  f <- approxfun(e, cw / Z, yleft = 0, yright = 1)
  list(F = function(x) f(log(x)), mean_eta = mu, mass_hi = w[N], mass_lo = w[1]) }

res <- list(); tab <- list()
for (ir in seq_along(rows)) {
  rw <- rows[[ir]]; el <- ell_of(rw$kap); be <- rw$beta; S <- rw$S
  lt <- function(e) sh * e - S * exp(e) + p4_logw(exp(e), n, ord, be)
  lp <- function(e) sh * e - S * exp(e)
  d1 <- function(e) sh - S * exp(e) + (be * n / r) * exp(-e / r)              # lt' (strictly decreasing: lt is strictly concave)
  e_free <- uniroot(d1, c(log(el) - 5, log(el) + 5), extendInt = "downX", tol = 1e-12)$root
  e_star <- max(e_free, log(el)); sd_t <- 1 / sqrt(S * exp(e_star) + (be * n / r^2) * exp(-e_star / r))
  e_prop <- max(log((sh - 1) / S), log(el))
  lo <- max(log(el), min(e_star, e_prop) - 40 * sd_t); hi <- max(e_star, e_prop) + 40 * sd_t
  Gt <- cdf_grid(lt, lo, hi); Gp <- cdf_grid(lp, lo, hi)
  stopifnot(Gt$mass_hi < 1e-100, Gp$mass_hi < 1e-100, lo == log(el) || (Gt$mass_lo < 1e-100 && Gp$mass_lo < 1e-100))
  slope <- (be * n / r) * exp(-e_star / r); pidx <- slope * sd_t                 # d log w / d eta at the target mode, times the target sd
  binds <- e_free < log(el); powered <- pidx >= 0.25
  branch <- if (el > (sh - 1) / S) "tangent" else "inverse-cdf"
  cat(sprintf("== %-10s beta %.3g kappa %.0e ell %.4g S %.4g | target mode %.4g (%s) sd_eta %.3g | log w slope %.3g -> power index %.3f%s | proposal branch %s\n",
    rw$lab, be, rw$kap, el, S, exp(e_star), if (binds) "AT FLOOR" else sprintf("%.3g x ell", exp(e_star) / el), sd_t, slope, pidx,
    if (powered) " (powered)" else " (report only)", branch))
  for (sd_ in SEEDS) for (wrong in c(FALSE, TRUE)) {
    set.seed(9100L + 100L * ir + 10L * sd_ + wrong)
    lam <- rtgamma_lower(sh, S, el); M <- as.integer(rw$M); L <- numeric(M); A <- logical(M)
    t0 <- proc.time()[["elapsed"]]
    for (i in seq_len(M)) { st <- p4_lambda_step(lam, m, S, n, ord, v, be, el, wrong_w = wrong); lam <- st$lambda; L[i] <- lam; A[i] <- st$accept }
    secs <- proc.time()[["elapsed"]] - t0
    keep <- L[seq.int(BURN + 1L, M)]; thin <- keep[seq(1L, length(keep), by = THIN)]
    ks_t <- suppressWarnings(ks.test(thin, Gt$F))$p.value
    ks_p <- if (wrong) suppressWarnings(ks.test(thin, Gp$F))$p.value else NA_real_
    eta <- log(keep); z <- (mean(eta) - Gt$mean_eta) / bm_se(eta)
    tab[[length(tab) + 1L]] <- data.frame(row = rw$lab, seed = sd_, kernel = if (wrong) "WRONG" else "correct", beta = be, kappa = rw$kap,
      ell = el, S = S, M = M, powered = powered, power_index = pidx, branch = branch, acc = mean(A), min_over_ell = min(L) / el,
      median_over_ell = median(keep) / el, ks_target = ks_t, z_mean_eta = z, ks_proposal = ks_p, secs = secs)
    cat(sprintf("   seed %d %-7s | acc %.3f | min/ell %.6f | median/ell %.4f | KS vs target p = %.3g | z(E eta) %+.2f%s | %.1f s\n",
      sd_, if (wrong) "WRONG" else "correct", mean(A), min(L) / el, median(keep) / el, ks_t, z,
      if (wrong) sprintf(" | KS vs proposal p = %.3g", ks_p) else "", secs))
  }
}
tab <- do.call(rbind, tab)
chk_c <- with(tab[tab$kernel == "correct", ], min_over_ell >= 1 & ks_target > 1e-3 & abs(z_mean_eta) < 4.5)
chk_p <- with(tab[tab$kernel == "WRONG", ], ks_proposal > 1e-3 & min_over_ell >= 1)
tw <- tab[tab$kernel == "WRONG" & tab$powered, ]; chk_w <- tw$ks_target < 1e-6
cat("\n== Summary by row (acceptance of the correct kernel = the pilot's lambda-MH acceptance at that S)\n")
for (lab in unique(tab$row)) {
  tc <- tab[tab$row == lab & tab$kernel == "correct", ]; tW <- tab[tab$row == lab & tab$kernel == "WRONG", ]
  cat(sprintf("   %-10s | correct: acc %.3f, KS p %s, z %s | WRONG: KS p vs target %s, vs proposal %s | %s\n", lab, mean(tc$acc),
    paste(formatC(tc$ks_target, digits = 2, format = "g"), collapse = "/"), paste(sprintf("%+.2f", tc$z_mean_eta), collapse = "/"),
    paste(formatC(tW$ks_target, digits = 2, format = "g"), collapse = "/"), paste(formatC(tW$ks_proposal, digits = 2, format = "g"), collapse = "/"),
    if (tW$powered[1]) "WRONG must fail" else "WRONG reported only"))
}
ok <- all(chk_c) && all(chk_p) && all(chk_w)
cat(sprintf("\n== correct kernel passes: %s (%d/%d) | rtgamma_lower vs proposal law: %s (%d/%d) | WRONG fails in powered rows: %s (%d/%d)\n",
  all(chk_c), sum(chk_c), length(chk_c), all(chk_p), sum(chk_p), length(chk_p), all(chk_w), sum(chk_w), length(chk_w)))
total <- proc.time()[["elapsed"]] - t_start
cat(sprintf("== POWERED TEST 9: %s | %.0f s elapsed\n", if (ok) "PASSED" else "FAILED", total))
saveRDS(list(table = tab, rows = rows, ok = ok, chk = list(correct = chk_c, proposal = chk_p, wrong = chk_w), seconds = total,
             host = Sys.info()[["nodename"]]), out)
if (!ok) quit(status = 1L)
