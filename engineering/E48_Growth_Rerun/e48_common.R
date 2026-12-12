# E48 shared helpers: growth data prep, chain seeds, the per-fit summary. Sourced by e48_run.R, the tests and the reader.
E48_TAUS <- c(0.1, 0.3, 0.5, 0.7, 0.9)
E48_N <- c(boy = 4817L, girl = 5190L); E48_G <- c(boy = 220L, girl = 221L)   # paper sec:app:growth
THIN_E48 <- 10L                                                                # saved theta draws: every 10th retained sweep

# Data prep: the logic of applications/Growth/Growth_Joint_PMALA_k2.R load_growth() (read, drop missing heights, slot = round(10 age),
# every slot occupied), written here (that file is frozen). Children are ordered by slot and, within a slot, by exact age (pilot_fit
# runs a running median over the children in this order); g = grid index 1..G of each child.
e48_growth_data <- function(csv, sex) {
  d <- read.csv(csv); stopifnot(all(c("age", "sex", "hgt") %in% names(d)), sex %in% c("boy", "girl"))
  d <- d[d$sex == sex & !is.na(d$hgt), ]
  s <- as.integer(round(10 * d$age))
  sl <- sort(unique(s)); stopifnot(all(diff(sl) == 1L))
  o <- order(s, d$age)
  out <- list(sex = sex, y = d$hgt[o], age = d$age[o], id = d$id[o], x = sl / 10, g = match(s[o], sl), N = nrow(d), G = length(sl))
  stopifnot(out$N == E48_N[[sex]], out$G == E48_G[[sex]], !is.unsorted(out$g), all(tabulate(out$g, out$G) > 0L))
  out
}
e48_chain_seed <- function(sex, tau, chain) {
  tc <- match(round(tau, 2), E48_TAUS); stopifnot(!is.na(tc), chain >= 0L)
  48001L + 1000L * (sex == "girl") + 7L * tc + 100000L * as.integer(chain)
}
e48_esz <- function(v) if (length(v) > 3L && length(unique(v)) > 1L) as.numeric(coda::effectiveSize(v)) else NA_real_
# Summary of one fit. theta draws are on the fitting scale; center/scale map them back to cm (identity for scale "cm").
e48_summarise <- function(run, dat, tau, iter, burn, center = 0, scale = 1) {
  fit <- run$fit; th <- center + scale * fit$theta; keep <- nrow(th); post <- seq.int(burn + 1L, iter); ell <- run$ell
  lam <- fit$lambda[post]; sg <- fit$sigma[post]
  est <- colMeans(th); lo <- apply(th, 2L, quantile, .025, names = FALSE); hi <- apply(th, 2L, quantile, .975, names = FALSE)
  ess_th <- as.numeric(coda::effectiveSize(th[seq.int(THIN_E48, keep, by = THIN_E48), , drop = FALSE]))   # on the saved thinned draws
  bm_se <- function(v, nb = 50L) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[seq_len(b * nb)], b, nb))) / sqrt(nb) }
  list(est = est, lo = lo, hi = hi, est_se = apply(th, 2L, bm_se), theta_thin = th[seq.int(THIN_E48, keep, by = THIN_E48), , drop = FALSE],
    frac_below = mean(dat$y < est[dat$g]), frac_below_slot_tie = mean(dat$y == est[dat$g]),
    lambda_post = lam, sigma_post = sg * scale, SD_post = fit$SD[post] * scale,
    lambda_burn = fit$lambda[seq.int(1L, burn, by = 10L)], sigma_burn = fit$sigma[seq.int(1L, burn, by = 10L)] * scale,
    lambda_median = median(lam), lambda_q = quantile(lam, c(.05, .5, .95), names = FALSE), lambda_median_over_ell = median(lam) / ell,
    floor_share = mean(lam < 1.01 * ell), min_lambda_over_ell = min(lam) / ell,
    sigma_mean = mean(sg) * scale, sigma_se = bm_se(sg) * scale, lambda_mean = mean(lam), lambda_se = bm_se(lam),
    ess_log_lambda = e48_esz(log(lam)), ess_sigma = e48_esz(sg), ess_theta_thin_med = median(ess_th), ess_theta_thin_min = min(ess_th),
    acc_post = fit$acc_post, delta_final = fit$delta_final, line_q = fit$line_q, line_q_burn = fit$line_q_burn,
    line_lambda_tilde = fit$line_lambda_tilde, line_sigma_tilde = fit$line_sigma_tilde * scale,
    n_sigma_guard = fit$n_sigma_guard, n_sigma_guard_postburn = sum(fit$sigma_guard[post]), n_ipm_fallback = fit$n_ipm_fallback,
    sigma0 = fit$sigma0 * scale, prior_rate = fit$prior_rate, floor = fit$p4_floor, seconds = fit$seconds,
    nonfinite = !all(is.finite(c(est, lam, sg))))
}
# Crossings of posterior-mean curves: est is G x J (levels increasing); adjacent pairs, as the paper counts (4 x G comparisons).
e48_crossings <- function(est, x) {
  J <- ncol(est); do.call(rbind, lapply(seq_len(J - 1L), function(j) { v <- est[, j] - est[, j + 1L]
    data.frame(lower = j, upper = j + 1L, n_cross = sum(v > 0), n_compared = length(v), max_violation_cm = max(0, v),
               ages = if (any(v > 0)) paste(sprintf("%.1f", x[v > 0]), collapse = ";") else "") }))
}
# One fit of the grouped sampler (gibbs_grp.R loaded, KAPPA set). scale "cm": heights as measured (the paper's fits); "std": y standardised
# by its mean and SD before the fit and mapped back (the E18/E45 air convention). n_prior "G" (default) or "N" (number of children).
e48_fit_one <- function(dat, tau, chain, iter, burn, line_c = 1.1, n_prior = "G", scale = "cm") {
  stopifnot(scale %in% c("cm", "std"), n_prior %in% c("G", "N"))
  ctr <- if (scale == "std") mean(dat$y) else 0; scl <- if (scale == "std") sd(dat$y) else 1
  np <- if (n_prior == "G") dat$G else dat$N
  run <- grp_fit((dat$y - ctr) / scl, dat$g, tau, chain, iter, burn, e48_chain_seed(dat$sex, tau, chain), line_c, n_prior = np)
  run$center <- ctr; run$scale <- scl; run
}
