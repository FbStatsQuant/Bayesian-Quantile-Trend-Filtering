# E-21 E1(a), narrowed (HQ-approved 12-02): M1 (Block 1d amplitude move at fixed lambda) against the current kernel on the fixed-lambda
# arms DET and DETo. One fit per call. Derived from e21_pilot_run.R (same data generator, sigma, lambda formulas and sampler settings) with:
#   the line rule on (line_q = 40, line_c = 1.1; lambda fixed, so q is set once at the start from lambda), rough in {none, m1},
#   two chains per arm (chain seed + 1e5 * chain, same data), and the traces saved for split-R-hat (rhat_chains.R field names).
# Usage, from the run snapshot's code/ folder:  Rscript e1_m1_run.R CODE OUT INDEX     (INDEX zero-based, see e1_m1_tasks())
e1_m1_tasks <- function() {
  cells <- data.frame(signal = c("VS", "S", "VS"), n = c(1000L, 1000L, 4000L), stringsAsFactors = FALSE)   # n = 1000 first (indices 0-15)
  g <- expand.grid(chain = 0:1, rough = c("none", "m1"), arm = c("DET", "DETo"), cell = seq_len(nrow(cells)),
                   KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE)
  g$signal <- cells$signal[g$cell]; g$n <- cells$n[g$cell]; g$rep <- 1L
  g$index <- seq_len(nrow(g)) - 1L
  g$id <- sprintf("%s_%s_n%04d_r1_%s%s", g$arm, g$signal, g$n, g$rough, ifelse(g$chain > 0L, sprintf("_ch%d", g$chain), ""))
  g
}
SIGMA0 <- 0.15        # as e21_pilot_run.R: fixed sigma for DET and DETo
C_DET <- 1            # DET: lambda = c n^(r - 1/2); DETo: c = 1/V*
LINE_C <- 1.1         # OWNER_RULES E24 line rule

if (sys.nframe() == 0L) {
  args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 3L)
  code <- normalizePath(args[1], mustWork = TRUE); out <- args[2]; idx <- as.integer(args[3])
  dir.create(out, showWarnings = FALSE, recursive = TRUE)
  tasks <- e1_m1_tasks(); stopifnot(idx >= 0L, idx < nrow(tasks)); task <- as.list(tasks[idx + 1L, ])
  f_out <- file.path(out, paste0(task$id, ".rds")); if (file.exists(f_out)) quit(status = 0L)
  stopifnot(requireNamespace("coda", quietly = TRUE))
  sdir <- file.path(code, "method", "individual"); lines <- readLines(file.path(sdir, "Individual_Sampler_PMALA_Augmented.R"))
  main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
  old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
  options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); load_prox_cpp(file.path(sdir, "prox_admm_metric.cpp")); setwd(old)
  stopifnot(all(c("rough", "line_c", "lambda_fixed", "sigma_fixed") %in% names(formals(gibbs_pmala_aug))))
  defs <- parse(file.path(code, "experiments", "interior_quantiles", "individual_nots_20261003", "source", "Individual_Sampler_PMALA_Augmented.R"), keep.source = FALSE)
  gen <- Filter(function(e) is.call(e) && identical(e[[1L]], quote(`<-`)) && identical(e[[2L]], quote(simulate_data)), as.list(defs))
  stopifnot(length(gen) == 1L); genv <- new.env(parent = globalenv()); eval(gen[[1L]], genv)
  dat <- genv$simulate_data(seed = task$rep, n = task$n, tau = 0.5, baseline_id = task$signal, noise_id = "Normal")
  y <- dat$y; truth <- dat$truth; n <- length(y); r <- 3L
  V_true <- n^(r - 1) * sum(abs(diff(truth, differences = r)))
  c_det <- if (task$arm == "DETo") 1 / V_true else C_DET
  lam_fix <- c_det * n^(r - 0.5)
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  chain_seed <- 20001L + 10L * task$cell + (task$arm == "DETo") + 100000L * task$chain   # same seed for rough none / m1 (paired)
  set.seed(chain_seed)
  t0 <- proc.time()[["elapsed"]]
  fit <- gibbs_pmala_aug(y, 0.5, order = 2L, a0 = 1, b0 = 1e-3, a_sigma = .1, b_sigma = .1,
    gibbs_iter = 30000L, gibbs_burn = 10000L, delta_init = delta_init, lambda_init = lam_fix,
    adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa, delta_bounds = delta_bounds, control = tf_control,
    metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter, mh = mh_correct, adapt = TRUE, init = theta_init, warm = 200L,
    gamma_warm = gamma_warm, prior_scale = "none", cmap = FALSE, kappa = kappa_metric, adapt_all = FALSE, K = K_theta,
    asis = TRUE, tol = admm_tol, asis_q = "fixed", block = 0L, block_mode = block_mode, verbose = FALSE,
    hyper = "fixed", h_alpha = 1, h_beta = 1000, metric_sqrt = TRUE, line_q = 40L, line_c = LINE_C,
    sigma_fixed = SIGMA0, lambda_fixed = lam_fix, rough = task$rough)
  secs <- proc.time()[["elapsed"]] - t0
  post <- 10001:30000
  th <- fit$theta; est <- colMeans(th); band <- apply(th, 2L, quantile, probs = c(.025, .975), type = 7L)
  ess_full <- coda::effectiveSize(th)
  chk <- apply(th, 1L, function(v) { u <- y - v; sum(u * (0.5 - (u < 0))) }); sg <- fit$sigma[post]
  ll <- -chk / sg - n * log(sg)
  esz <- function(v) if (length(unique(v)) > 1L) as.numeric(coda::effectiveSize(v)) else NA_real_
  res <- list(case = task$id, task = task, chain = task$chain, chain_seed = chain_seed, rough = task$rough, arm = task$arm,
    sigma_fixed = SIGMA0, lambda_fixed = lam_fix, c_det = c_det, V_true = V_true, n = n,
    line_q = fit$line_q, line_q_burn = fit$line_q_burn, line_c = fit$line_c, line_lambda_tilde = fit$line_lambda_tilde,
    line_sigma_tilde = fit$line_sigma_tilde, sigma_median = median(sg),
    mse = mean((est - truth)^2), coverage = mean(truth >= band[1, ] & truth <= band[2, ]),
    lambda_median = median(fit$lambda[post]), ess_lambda_full = esz(fit$lambda[post]),
    ess_theta_full = summary(ess_full), ess_theta_full_p05 = unname(quantile(ess_full, .05)),
    ess_SD_full = esz(fit$SD[post]), ess_loglik_full = esz(ll),
    acc_post = fit$acc_post, delta_final = fit$delta_final, n_sigma_guard = fit$n_sigma_guard,
    est = est, lo = band[1, ], hi = band[2, ], truth = truth,
    lambda_post = fit$lambda[post], SD_post = fit$SD[post], loglik_post = ll, sigma_post = sg,
    seconds = secs, host = Sys.info()[["nodename"]],
    peak_rss_mb = tryCatch(as.numeric(gsub("[^0-9]+", "", grep("VmHWM", readLines("/proc/self/status"), value = TRUE))) / 1024, error = function(e) NA))
  saveRDS(res, paste0(f_out, ".tmp")); file.rename(paste0(f_out, ".tmp"), f_out)
  cat(sprintf("%s | rough %s | lines %d (lambda %.3g, sigma~burn %.3g) | %.0f s | acc %.3f | delta %.3g | mse %.3g | cov %.3f | theta ESS full med %.0f p05 %.0f | ||Dth|| ESS %s | loglik ESS %s\n",
    task$id, task$rough, res$line_q, lam_fix, res$line_sigma_tilde, secs, res$acc_post, res$delta_final, res$mse, res$coverage,
    res$ess_theta_full[["Median"]], res$ess_theta_full_p05, format(res$ess_SD_full, digits = 4), format(res$ess_loglik_full, digits = 4)))
}
