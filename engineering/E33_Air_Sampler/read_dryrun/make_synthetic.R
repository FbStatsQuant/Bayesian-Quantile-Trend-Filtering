# E33 read dry-run: SYNTHETIC air_run.R outputs (no sampler, no real outputs). Builds one .rds per manifest row in the list layout that
# air_run.R saves (Main: res = task/prior/line_c/.../timing + sim truth or SPod block means + error + air_summarise() + metrics), with
# PLANTED outcomes per scenario. Numbers mean nothing; they exist to exercise every gate of air_read.R.
# Usage: Rscript --vanilla make_synthetic.R CODE E33_DIR OUT_ROOT SCENARIO   (SCENARIO = main | alt | wave1)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 4L)
code <- args[1]; e33 <- args[2]; root <- args[3]; scen <- args[4]; stopifnot(scen %in% c("main", "alt", "wave1"))
set.seed(switch(scen, main = 1L, alt = 2L, wave1 = 3L))
QGRID <- c(seq(.0025, .05, by = .0025), .5, seq(.95, .9975, by = .0025)); KAPPA <- 1e-4; ell_n <- function(n) KAPPA * n^2.5
ITER <- 30000L; BURN <- 10000L; KEEP <- ITER - BURN
ms <- read.csv(file.path(e33, "pilot_sim_manifest.csv"), stringsAsFactors = FALSE)
mp <- read.csv(file.path(e33, "pilot_spod_manifest.csv"), stringsAsFactors = FALSE)
pub <- read.csv(file.path(code, "engineering", "E18_Air_Refit", "results_a0_n", "spod_curves.csv"))
ar1 <- function(n, phi, sd) { e <- rnorm(n, 0, sd * sqrt(1 - phi^2)); x <- numeric(n); x[1] <- rnorm(1, 0, sd)
  for (i in 2:n) x[i] <- phi * x[i - 1] + e[i]; x }
ess_vec <- function(n, lo, hi) runif(n, lo, hi)

# ---- one chain in air_run.R's saved layout ----
build <- function(task, n, mu, sd_th, thin, lam_med, lam_shift = 0, lam_drift = 0, acc = .50, ess_t30 = c(500, 700), ess_full = c(3000, 4000),
                  total_s = 600, extra = list(), err = NULL) {
  ell <- ell_n(n); lc <- if (is.na(task$line_c)) 1.1 else task$line_c
  res <- list(task = task, prior = task$prior, line_c = lc, prior_args = list(synthetic = TRUE), chain = task$chain, chain_seed = 0L,
    lambda_start = c(1.01, 10)[task$chain + 1L] * ell, ell = ell, n = n, y = rep(NA_real_, n), md5 = c(kernel_md5 = "synthetic"),
    load_seconds = 1, timing = list(eigen_seconds = 1, call_seconds = total_s - 5, r_heap_max_mb_eigen = 10, r_heap_max_mb = 100),
    host = "synthetic", R = R.version.string, blas = "synthetic", la = "synthetic")
  res <- c(res, extra)
  if (!is.null(err) && err == "fit") { res$error <- "synthetic planted fit error"; res$total_seconds <- total_s; res$peak_rss_mb <- 100; return(res) }
  res$timing <- c(res$timing, list(setup_seconds = 1, pilot_seconds = 1, warm_seconds = 10, burn_seconds = total_s * .3, sample_seconds = total_s * .6,
    basis_rebuild_seconds = 1, burn_s_per_sweep = total_s * .3 / (BURN - 200L), sample_s_per_sweep = total_s * .6 / KEEP))
  nt <- KEEP %/% thin
  th <- matrix(rnorm(nt * n, 0, sd_th), nt, n) + rep(mu, each = nt)                         # theta_thin (the only draws air_read uses)
  if (!is.null(err) && err == "post") {                                                     # post-processing failure: fallback layout
    res$error <- "post-processing: synthetic planted summary error"
    res$fallback <- list(theta_t30 = th[seq(3L, nt, by = 3L), , drop = FALSE], lambda = rep(lam_med, ITER), sigma = rep(.02, ITER), SD = rep(1, ITER),
      acc = rep(TRUE, ITER), line_q = 40L, line_lambda_tilde = lam_med, line_sigma_tilde = .02, acc_post = acc)
    res$post_seconds <- 1; res$total_seconds <- total_s; res$peak_rss_mb <- 100; return(res)
  }
  lam <- lam_med * exp(lam_shift + ar1(KEEP, .9, .1)); h <- KEEP %/% 2L; lam[h + seq_len(h)] <- lam[h + seq_len(h)] * exp(lam_drift)
  sg <- .02 * exp(ar1(KEEP, .5, .05)); U <- 10 * exp(ar1(KEEP, .5, .05)); ll <- -1000 + ar1(KEEP, .5, 5)
  e30 <- ess_vec(n, ess_t30[1], ess_t30[2]); ef <- if (task$data == "sim") ess_vec(n, ess_full[1], ess_full[2]) else NULL
  qg <- apply(th, 2L, quantile, probs = QGRID, names = FALSE, type = 7L); qi <- function(p) which.min(abs(QGRID - p))
  tix <- unique(as.integer(round(seq(1, n, length.out = 41)))); esz <- function(v) as.numeric(coda::effectiveSize(v))
  S <- list(est = colMeans(th), median = qg[qi(.5), ], lo = qg[qi(.025), ], hi = qg[qi(.975), ], qgrid = qg, qgrid_probs = QGRID,
    theta_thin = th, thin = thin, theta_idx = tix, theta_trace = th[, tix, drop = FALSE],
    ess_theta_t30 = e30, ess_theta_t30_med = median(e30), ess_theta_t30_p05 = unname(quantile(e30, .05)),
    ess_theta_full = ef, ess_theta_full_med = if (!is.null(ef)) median(ef) else NA_real_, ess_theta_full_p05 = if (!is.null(ef)) unname(quantile(ef, .05)) else NA_real_,
    lambda_post = lam, sigma_post = sg, U_post = U, loglik_post = ll, lambda_burn = rep(lam_med, BURN / 10), sigma_burn = rep(.02, BURN / 10),
    ess_log_lambda = esz(log(lam)), ess_lambda = esz(lam), ess_sigma = esz(sg), ess_U = esz(U), ess_loglik = esz(ll),
    lambda_median = median(lam), lambda_q = quantile(lam, c(.05, .5, .95), names = FALSE), sigma_median = median(sg),
    lambda_median_over_ell = median(lam) / ell, burn_ratio = 1, share_below_1.01ell = mean(lam < 1.01 * ell), share_below_1.5ell = mean(lam < 1.5 * ell),
    min_lambda_over_ell = min(lam) / ell, floor_share = mean(lam < 1.01 * ell),
    line_q = if (lc > 2) 98L else 49L, line_q_burn = 40L, line_lambda_tilde = lam_med, line_sigma_tilde = .02, line_lambda_tilde_over_ell = lam_med / ell,
    acc_post = acc, delta_final = .01, lambda_acc = 1, n_sigma_guard = 0L, n_sigma_guard_postburn = 0L, n_ipm_fallback = 0L,
    n_warm_ipm_unconverged = 0L, sigma0 = .02, lambda_hold_until = 200L, lambda_stalled = FALSE, theta_stalled = FALSE,
    nonfinite = !all(is.finite(c(colMeans(th), lam, sg))))
  res <- c(res, list(error = NA_character_), S)
  if (task$data == "sim") {
    tr <- res$truth; m <- c(MSE = mean((S$est - tr)^2), CL = NA_real_, CAA_1 = NA_real_, coverage = mean(S$lo <= tr & tr <= S$hi))
    res <- c(res, list(metrics = m, band_width = mean(S$hi - S$lo), ess_error_sq_t30 = NA_real_))
  } else {
    one <- function(ts) { cv <- res$center + res$scale * ts; r <- res$block_mean - cv; cut <- quantile(r, c(.9, .95, .99), names = FALSE)
      list(curve = cv, fraction_below = mean(r < 0), thresholds = setNames(cut, c("t90", "t95", "t99")), exceed = lapply(cut, function(hh) which(r > hh))) }
    res$spod <- list(median_curve = one(S$median), mean_curve = one(S$est), y_iqr = IQR(res$block_mean), center = res$center, scale = res$scale)
  }
  res$post_seconds <- 1; res$total_seconds <- total_s; res$peak_rss_mb <- 100; res
}
save1 <- function(res, dir) { dir.create(dir, showWarnings = FALSE, recursive = TRUE); saveRDS(res, file.path(dir, paste0(res$task$task, ".rds")), compress = FALSE) }

# ---- simulation: 70 rows ----
n <- 500L; x <- seq(0, 1, length.out = n); truth0 <- .5 * sin(2 * pi * x) + .3 * cos(5 * pi * x)
plan <- list()
for (i in seq_len(nrow(ms))) {
  tk <- as.list(ms[i, ]); arm <- if (abs(tk$line_c - 1.1) > 1e-9) "P2c22" else tk$prior; key <- sprintf("%s_t%02d_s%d", arm, round(100 * tk$tau), tk$seed)
  truth <- truth0 + qnorm(tk$tau) * .25
  bias <- switch(arm, GN = .05, P2 = c(`1` = .15, `5` = .055, `10` = .05)[[as.character(round(100 * tk$tau))]], P2c22 = .15)  # S2 / S1 / S3
  mu <- truth + bias * sin(7 * pi * x + tk$seed)
  o <- list(mu = mu, lam_med = if (tk$prior == "GN") 87 * ell_n(n) else 3 * ell_n(n), acc = .5, ess_full = c(3000, 4000), total_s = 400, lam_shift = 0, lam_drift = 0, err = NULL)
  if (arm == "GN" && tk$tau == .10 && tk$seed == 3 && tk$chain == 1) o$mu <- mu + .1          # A1 FAIL (theta between-chain offset)
  if (arm == "P2" && tk$tau == .05 && tk$seed == 2 && tk$chain == 1) o$acc <- .30             # A4 FAIL (acceptance)
  if (arm == "P2" && tk$tau == .05 && tk$seed == 5) o$lam_shift <- c(-.0215, .0215)[tk$chain + 1] # A3 PASS-pilot (R-hat ~1.03)
  if (arm == "P2" && tk$tau == .10 && tk$seed == 4 && tk$chain == 0) o$lam_drift <- .25       # S3: lambda drift > 0.10 in one P2 chain
  if (arm == "P2c22") {                                                                       # T34: c = 2.2 cost 1.2x per chain
    o$total_s <- 480
    rat <- if (scen == "alt") c(4, 4, 3, .8, .8)[tk$seed] else 2.0                              # alt: geo 1.98 but > 1 in 3/5 seeds -> no gain
    o$ess_full <- c(3000, 4000) * rat * 1.2
  }
  if (arm == "P2" && tk$tau == .01 && tk$seed == 4) o$ess_t30 <- c(25, 35) else o$ess_t30 <- c(500, 700)   # A2 FAIL (theta ESS)
  if (scen == "wave1" && arm == "P2c22" && tk$seed == 2 && tk$chain == 1) o$err <- "fit"      # wave1: a fit error in the T34 arm
  if (scen == "wave1" && arm == "GN" && tk$tau == .05 && tk$seed == 1 && tk$chain == 0) o$err <- "post"  # wave1: post-processing fallback
  r <- build(tk, n, o$mu, .05, 10L, o$lam_med, o$lam_shift, o$lam_drift, o$acc, o$ess_t30, o$ess_full, o$total_s,
             extra = list(truth = truth, signal = as.numeric(x > .5), data_shas = c(y = "synthetic")), err = o$err)
  save1(r, file.path(root, scen, "out_sim"))
}
# ---- SPod: 4 rows (wave1: chain 0 only) ----
y <- pub$y; n2 <- length(y); ctr <- mean(y); scl <- sd(y); pubc <- pub$q05
for (i in seq_len(nrow(mp))) {
  tk <- as.list(mp[i, ]); if (scen == "wave1" && tk$chain == 1) next
  shift <- if (tk$prior == "P2") (if (scen == "main") 30 else 0) else (if (scen == "alt") 20 else 0)   # main: P2 curve +30 counts -> B fail;
                                                                                                        # alt: P2 = published, GN +20 counts
  off <- if (scen == "alt" && tk$prior == "GN") c(-.2, .2)[tk$chain + 1] else 0                       # alt: GN unconverged (A1)
  mu <- (pubc + shift - ctr) / scl + off
  r <- build(tk, n2, mu, .002, 30L, if (tk$prior == "GN") 1.6 * ell_n(n2) else 1.05 * ell_n(n2), acc = .5, ess_t30 = c(500, 700), total_s = 15000,
             extra = list(block_mean = y, center = ctr, scale = scl, offsets = NULL, imputed = integer(0), block_mean_sha = "synthetic", standardized_sha = "synthetic"))
  save1(r, file.path(root, scen, "out_spod"))
}
cat(scen, ": wrote", length(list.files(file.path(root, scen, "out_sim"))), "sim and", length(list.files(file.path(root, scen, "out_spod"))), "spod .rds\n")
