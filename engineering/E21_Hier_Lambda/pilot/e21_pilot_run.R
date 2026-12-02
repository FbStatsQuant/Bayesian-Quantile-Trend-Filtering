# E-21 first pilot (ENG_THEORY_PLAN v4 §F + v4.2 V-a'; HQ pre-approval 2026-12-02). One fit per call.
# Usage, from the run snapshot's code/ folder:  Rscript e21_pilot_run.R CODE OUT INDEX     (INDEX zero-based, see e21_pilot_tasks())
# Sampler: engineering/E21_Hier_Lambda/sampler (73dd7d4 + P1/P2 + fixed switches), with the cap fix (metric_sqrt, line_q = 40) and
# delta frozen after burn-in (adapt_all = FALSE) in every arm; one adapt_all = TRUE sensitivity cell per arm. Raw lambda (prior scale
# "none"); sigma sampled unless the arm fixes it. Data: the paper's generator (simulate_data of the October interior package), VS and S
# signals, Normal (heteroscedastic Gaussian, sd (1 + u^2) / 4) noise, tau = 0.5, data seeds 1-3; truth = the true 0.5-quantile.
e21_pilot_tasks <- function() {
  g <- expand.grid(rep = 1:3, n = c(250L, 1000L), signal = c("VS", "S"), arm = c("G", "BP", "P2", "DET", "VAp"),
                   KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE)
  g$adapt_all <- FALSE; g$noise <- "Normal"
  sens <- data.frame(rep = 1L, n = 1000L, signal = "VS", arm = c("G", "BP", "P2", "DET", "VAp"), adapt_all = TRUE, noise = "Normal",
                     stringsAsFactors = FALSE)
  # Plan v4.1 F.3 (HQ-approved 12-02): exact ALD noise at tau = .5, sigma* = SIGMA_ALD, arms G and BP, sigma learned; appended so that the
  # indices of the first 65 tasks are unchanged.
  ald <- expand.grid(rep = 1:3, n = c(250L, 1000L), signal = c("VS", "S"), arm = c("G", "BP"), KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE)
  ald$adapt_all <- FALSE; ald$noise <- "ALD"
  # Oracle-tuned DET (Theory 5b2e6d0; HQ-approved 12-02 as an ADDED arm): lambda = n^(r - 1/2) / V, V = n^2 ||D^3 theta*||_1 from the
  # generator's truth at that n (c = 1/V minimises cor:A1's constant; it uses V*). Appended so that the indices of the first 89 tasks are unchanged.
  dto <- expand.grid(rep = 1:3, n = c(250L, 1000L), signal = c("VS", "S"), arm = "DETo", KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE)
  dto$adapt_all <- FALSE; dto$noise <- "Normal"
  g <- rbind(g, sens, ald, dto)
  g$index <- seq_len(nrow(g)) - 1L
  g$id <- sprintf("%s_%s_n%04d_r%d%s%s", g$arm, g$signal, g$n, g$rep, ifelse(g$noise == "ALD", "_ald", ""), ifelse(g$adapt_all, "_adapt", ""))
  g
}
SIGMA_ALD <- 0.118    # F.3: the ALD(0, sigma*, .5) sd 2 sqrt(2) sigma* = 0.334 matches the Gaussian design's mean sd 1/3 (Theory checked 12-02)
SIGMA0 <- 0.15        # fixed sigma for DET and V-a': the design's mean check loss at tau = .5 is about 0.133 (E|eps| / 2 with mean sd 1/3)
KAPPA_FLOOR <- 1e-4   # P2 floor constant: ell_n = kappa n^(r - 1/2), r = 3
C_DET <- 1            # DET: lambda = c n^(r - 1/2)

if (sys.nframe() == 0L) {
  args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 3L)
  code <- normalizePath(args[1], mustWork = TRUE); out <- args[2]; idx <- as.integer(args[3])
  dir.create(out, showWarnings = FALSE, recursive = TRUE)
  tasks <- e21_pilot_tasks(); stopifnot(idx >= 0L, idx < nrow(tasks)); task <- as.list(tasks[idx + 1L, ])
  f_out <- file.path(out, paste0(task$id, ".rds")); if (file.exists(f_out)) quit(status = 0L)
  stopifnot(requireNamespace("coda", quietly = TRUE))
  # sampler preamble (settings + functions) into globalenv, then the C++ kernels
  sdir <- file.path(code, "method", "individual"); lines <- readLines(file.path(sdir, "Individual_Sampler_PMALA_Augmented.R"))
  main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
  old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
  options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); load_prox_cpp(file.path(sdir, "prox_admm_metric.cpp")); setwd(old)
  stopifnot("floor_kappa" %in% names(formals(gibbs_pmala_aug)), "sigma_fixed" %in% names(formals(gibbs_pmala_aug)))
  # data: the paper's generator, extracted from the October interior package (as e14_data.R does)
  defs <- parse(file.path(code, "experiments", "interior_quantiles", "individual_nots_20261003", "source", "Individual_Sampler_PMALA_Augmented.R"), keep.source = FALSE)
  gen <- Filter(function(e) is.call(e) && identical(e[[1L]], quote(`<-`)) && identical(e[[2L]], quote(simulate_data)), as.list(defs))
  stopifnot(length(gen) == 1L); genv <- new.env(parent = globalenv()); eval(gen[[1L]], genv)
  dat <- genv$simulate_data(seed = task$rep, n = task$n, tau = 0.5, baseline_id = task$signal, noise_id = "Normal")
  y <- dat$y; truth <- dat$truth; n <- length(y); r <- 3L
  if (identical(task$noise, "ALD")) {     # F.3: the paper's VS/S baseline plus exact ALD(0, sigma*, tau = .5) noise; its median is 0, so truth = baseline
    RNGkind("Mersenne-Twister", "Inversion", "Rejection"); set.seed(50000L + task$rep)
    y <- dat$baseline + SIGMA_ALD * (rexp(n) / 0.5 - rexp(n) / 0.5); truth <- dat$baseline
  }
  arm <- task$arm
  hyper <- switch(arm, G = "fixed", BP = "gamma_rate", P2 = "p2", DET = "fixed", DETo = "fixed", VAp = "p2")
  sig_fix <- if (arm %in% c("DET", "DETo", "VAp")) SIGMA0 else NULL
  V_true <- n^(r - 1) * sum(abs(diff(truth, differences = r)))                # V = n^2 ||D^3 theta*||_1 (r = 3), the oracle variation
  c_det <- if (arm == "DETo") 1 / V_true else C_DET                            # DETo: oracle-tuned c = 1/V ("uses V*")
  lam_fix <- if (arm %in% c("DET", "DETo")) c_det * n^(r - 0.5) else NULL
  RNGkind("Mersenne-Twister", "Inversion", "Rejection"); chain_seed <- 10001L + task$index; set.seed(chain_seed)
  t0 <- proc.time()[["elapsed"]]
  b0_arm <- if (hyper == "p2") 1 else 1e-3   # Theory 12-02: P2 uses b0 = 1 (rate b_n = n^-3, unit-free); G and BP's start use 1e-3
  fit <- gibbs_pmala_aug(y, 0.5, order = 2L, a0 = 1, b0 = b0_arm, a_sigma = .1, b_sigma = .1,
    gibbs_iter = 30000L, gibbs_burn = 10000L, delta_init = delta_init, lambda_init = lam_fix,
    adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa, delta_bounds = delta_bounds, control = tf_control,
    metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter, mh = mh_correct, adapt = TRUE, init = theta_init, warm = 200L,
    gamma_warm = gamma_warm, prior_scale = "none", cmap = FALSE, kappa = kappa_metric, adapt_all = isTRUE(task$adapt_all), K = K_theta,
    asis = TRUE, tol = admm_tol, asis_q = "fixed", block = 0L, block_mode = block_mode, verbose = FALSE,
    hyper = hyper, h_alpha = 1, h_beta = 1000, metric_sqrt = TRUE, line_q = 40L, floor_kappa = KAPPA_FLOOR,
    sigma_fixed = sig_fix, lambda_fixed = lam_fix)
  secs <- proc.time()[["elapsed"]] - t0
  post <- 10001:30000; thin <- seq.int(1L, 30000L, by = 30L); thin <- thin[thin > 10000L]
  th <- fit$theta; est <- colMeans(th); band <- apply(th, 2L, quantile, probs = c(.025, .975), type = 7L)
  H <- function(v) pmin(abs(v), v^2)                                           # Delta^2_n loss of the theorem
  d2_draws <- rowMeans(H(sweep(th, 2L, truth)))
  # Theory 12-02 inclusion rule: Monte Carlo SE of log loss per cell (a cell enters a slope fit only if this SE <= 1/4 of the
  # between-rep sd of log loss at that n). (i) d2_post_expected: batch-means SE of the mean of the per-draw losses, 50 batches;
  # (ii) d2_postmean (loss of the posterior mean): jackknife over 20 contiguous batches of draws.
  bm <- function(v, nb = 50L) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[seq_len(b * nb)], b, nb))) / sqrt(nb) }
  nbj <- 20L; bl <- floor(nrow(th) / nbj); bmeans <- t(vapply(seq_len(nbj), function(j) colMeans(th[((j - 1L) * bl + 1L):(j * bl), , drop = FALSE]), numeric(ncol(th))))
  jk <- vapply(seq_len(nbj), function(j) mean(H(colMeans(bmeans[-j, , drop = FALSE]) - truth)), 0)
  d2_pm_jk_se <- sqrt((nbj - 1) / nbj * sum((jk - mean(jk))^2))
  ess_full <- coda::effectiveSize(th); ess_thin <- coda::effectiveSize(th[thin - 10000L, , drop = FALSE])
  chk <- apply(th, 1L, function(v) { u <- y - v; sum(u * (0.5 - (u < 0))) }); sg <- fit$sigma[post]
  ll <- -chk / sg - n * log(sg)
  esz <- function(v) if (length(unique(v)) > 1L) as.numeric(coda::effectiveSize(v)) else NA_real_
  res <- list(task = task, chain_seed = chain_seed, hyper = hyper, sigma_fixed = sig_fix, lambda_fixed = lam_fix, c_det = c_det, V_true = V_true,
    floor = fit$p4_floor, prior_rate = fit$prior_rate, adapt_all = fit$adapt_all, metric_sqrt = fit$metric_sqrt, line_q = fit$line_q,
    mse = mean((est - truth)^2), d2_postmean = mean(H(est - truth)), d2_post_expected = mean(d2_draws), d2_ess = esz(d2_draws),
    d2_post_expected_bm_se = bm(d2_draws), d2_postmean_jk_se = d2_pm_jk_se,
    log_d2_postmean_mcse = d2_pm_jk_se / mean(H(est - truth)), log_d2_post_expected_mcse = bm(d2_draws) / mean(d2_draws),
    coverage = mean(truth >= band[1, ] & truth <= band[2, ]), band_width = mean(band[2, ] - band[1, ]),
    lambda_median = median(fit$lambda[post]), lambda_q = quantile(fit$lambda[post], c(.025, .975)), lambda_ess = esz(fit$lambda[post]),
    floor_share = if (is.finite(fit$p4_floor) && fit$p4_floor > 0) mean(fit$lambda[post] < 1.01 * fit$p4_floor) else NA_real_,
    sigma_median = median(sg), sigma_ess = esz(sg), theta_ess_full = summary(ess_full), theta_ess_thin = summary(ess_thin),
    theta_ess_full_p05 = unname(quantile(ess_full, .05)), SD_ess = esz(fit$SD[post]), loglik_ess = esz(ll),
    acc_post = fit$acc_post, delta_final = fit$delta_final, n_sigma_guard = fit$n_sigma_guard, n_ipm_fallback = fit$n_ipm_fallback,
    est = est, lo = band[1, ], hi = band[2, ], truth = truth, seconds = secs, host = Sys.info()[["nodename"]],
    peak_rss_mb = tryCatch(as.numeric(gsub("[^0-9]+", "", grep("VmHWM", readLines("/proc/self/status"), value = TRUE))) / 1024, error = function(e) NA))
  saveRDS(res, paste0(f_out, ".tmp")); file.rename(paste0(f_out, ".tmp"), f_out)
  cat(sprintf("%s | %.0f s | acc %.3f | delta %.3g | mse %.3g | d2 %.3g | cov %.3f | lambda~ %.3g | floor share %s | sigma~ %.3g | theta ESS full med %.0f p05 %.0f | SD ESS %s | loglik ESS %s | lambda ESS %s | adapt_all %s\n",
    task$id, secs, res$acc_post, res$delta_final, res$mse, res$d2_postmean, res$coverage, res$lambda_median,
    format(res$floor_share, digits = 3), res$sigma_median, res$theta_ess_full[["Median"]], res$theta_ess_full_p05,
    format(res$SD_ess, digits = 3), format(res$loglik_ess, digits = 3), format(res$lambda_ess, digits = 3), res$adapt_all))
}
