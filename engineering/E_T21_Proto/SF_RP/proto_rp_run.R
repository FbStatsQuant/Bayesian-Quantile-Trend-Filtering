# E-T21 lead SF-RP (soft floor, ramp-Pareto; Felipe's order via HQ, 12-03): the RP prototype arm. One fit per call.
# Spec: engineering/E_T21_Proto/SF_RP/SF_RP_SPEC.md, which adopts lead SF-G's common spec SF/SF_SPEC.md (fixed sigma_or, cells, seeds,
# dispersed starts, readouts, pass rule) and adds only what is RP-specific. Derived from SF/sf_run.R (runner v2, 19ca7b4); the common
# helpers sf_tasks, ell_n, a_n, sigma_or, START_MULT, sf_arm, LINE_C and N_THETA_TRACE are copied VERBATIM from it (as SF_SPEC says), and
# the result files have the sf_run v2 format plus an "rp" block, so SF/sf_read.R-derived readers pair them with SF-G's G/P2/G5 files.
# Changes from sf_run.R:
#   - one arm, RP = hyper "rp" of the RP-patched sampler (SF_RP/sampler/Individual_Sampler_PMALA_Augmented_rp.R, staged in the run
#     snapshot under the shared file name): g(lambda) ∝ lambda^-1 min{(lambda/rho)^a_n, (lambda/rho)^-alpha} on raw lambda,
#     knee rho = 2 ell_n, a_n = n log(en), alpha = 1 (R2 default, fix X4), floor_kappa = KAPPA = 1e-4;
#   - task list rp_tasks(): sf_tasks()'s Gg rows relabelled RP (same cells, data seeds, chains, chain seeds, starts), re-indexed 0-23;
#   - rough = RP_ROUGH (SF_RP_SPEC §2); M2 is refused by the sampler under "rp";
#   - extra fields: the knee, a_n, alpha, the share of retained lambda below the knee, runner tag "proto_rp_run v1".
# Usage, from the run snapshot's code/ folder:  Rscript proto_rp_run_v1.R CODE OUT INDEX N
#   INDEX zero-based (rp_tasks()); N = 1000 or 4000, the size the Slurm script was sized for (the runner stops if the task's n differs).
#   n = 1000 indices 0-3, 8-11, 16-23; n = 4000 indices 4-7, 12-15. Index 0 = RP VS n1000 ch0 (the smoke).
# ---- common design: copied verbatim from SF/sf_run.R (19ca7b4) ----
sf_tasks <- function() {
  arms <- c("Gg", "G", "P2", "G5")
  # Block A (indices 0-55): data seed 1, n 1000 / 4000, 4 chains; G5 on S only. Indices 0, 1, 2 = Gg, G, P2 VS n1000 ch0 (the smoke).
  a <- expand.grid(arm = arms, chain = 0:3, n = c(1000L, 4000L), signal = c("VS", "S"), KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE)
  a <- a[!(a$arm == "G5" & a$signal == "VS"), ]
  a$seed <- 1L; a$block <- "A"; a$cell <- match(paste(a$signal, a$n), c("VS 1000", "VS 4000", "S 1000", "S 4000"))   # cells 1-4
  # Block B (indices 56-83): data seeds 2 and 3 at n = 1000, chains 0-1 (accuracy across seeds; no pass/fail)
  b <- expand.grid(arm = arms, chain = 0:1, seed = 2:3, signal = c("VS", "S"), KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE)
  b <- b[!(b$arm == "G5" & b$signal == "VS"), ]
  b$n <- 1000L; b$block <- "B"; b$cell <- 4L + match(paste(b$signal, b$seed), c("VS 2", "VS 3", "S 2", "S 3"))       # cells 5-8
  cols <- c("arm", "chain", "n", "signal", "seed", "block", "cell")
  g <- rbind(a[, cols], b[, cols]); rownames(g) <- NULL
  g$index <- seq_len(nrow(g)) - 1L
  g$id <- sprintf("%s_%s_n%04d_s%d_ch%d", g$arm, g$signal, g$n, g$seed, g$chain)
  g
}
ORDER <- 2L                                # k = 2, r = k + 1 = 3
KAPPA <- 1e-4                              # raw-lambda constant (R1 rulings Q5): ell_n = KAPPA n^(r - 1/2); also P2's floor_kappa
ell_n <- function(n) KAPPA * n^(ORDER + 0.5)
a_n <- function(n) n * log(exp(1) * n)     # growing shape n log(en) (merged.tex prop:v5)
# Fixed sigma (SF_SPEC §3): E[(1/n) sum_i rho_.5(eps_i)] for the generator's Normal noise, eps_i ~ N(0, s_i^2), s_i = (1 + (i/n)^2) / 4.
# rho_.5(e) = |e| / 2 and E|eps_i| = s_i sqrt(2 / pi). ORACLE: it uses the design's noise law. Not a product default.
sigma_or <- function(n) { x <- seq_len(n) / n; 0.5 * sqrt(2 / pi) * mean((1 + x^2) / 4) }
START_MULT <- c(0.5, 2, 8, 32)             # chain c starts at lambda = START_MULT[c + 1] * ell_n, every arm (P2: the sampler raises it to 1.01 ell_n)
sf_arm <- function(arm, n) switch(arm,     # prior on raw lambda (prior_scale "none") and the roughness move, per arm
  Gg = list(hyper = "fixed", a0 = a_n(n), b0 = a_n(n) / (2 * ell_n(n)), rough = "m1"),   # Gamma(a_n, a_n / (2 ell_n)), mean 2 ell_n, no floor
  G  = list(hyper = "fixed", a0 = 1, b0 = 1e-3, rough = "none"),                         # the frozen comparator Gamma(1, 1e-3)
  G5 = list(hyper = "fixed", a0 = 1, b0 = 5e-4, rough = "none"),                         # HQ R13 secondary comparator (S only)
  P2 = list(hyper = "p2", a0 = 1, b0 = 1, rough = "none"),                               # Gamma(1, n^-r) floored at ell_n
  stop("unknown arm ", arm))
LINE_C <- 1.1                              # OWNER_RULES E24 line rule
N_THETA_TRACE <- 41L                       # theta traces kept at 41 equally spaced indices

# ---- end of the verbatim copy ----
rp_tasks <- function() {                   # sf_tasks()'s Gg rows, relabelled RP, re-indexed from 0
  g <- sf_tasks(); g <- g[g$arm == "Gg", ]; g$arm <- "RP"; rownames(g) <- NULL
  g$index <- seq_len(nrow(g)) - 1L
  g$id <- sprintf("%s_%s_n%04d_s%d_ch%d", g$arm, g$signal, g$n, g$seed, g$chain)
  g
}
RP_ALPHA <- 1                              # tail index (R2 default, fix X4; D4 test (iv))
RP_ROUGH <- "m1"                           # SF_RP_SPEC §2: the M1 amplitude move (exact at fixed lambda; test 13), as Gg; M2 is refused
RUNNER <- "proto_rp_run v1"

if (sys.nframe() == 0L) {
  args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 4L)
  code <- normalizePath(args[1], mustWork = TRUE); out <- args[2]; idx <- as.integer(args[3]); n_slurm <- as.integer(args[4])
  dir.create(out, showWarnings = FALSE, recursive = TRUE)
  tasks <- rp_tasks(); stopifnot(nrow(tasks) == 24L, idx >= 0L, idx < nrow(tasks)); task <- as.list(tasks[idx + 1L, ])
  if (task$n != n_slurm) stop(sprintf("index %d is an n = %d task, but the Slurm script is sized for n = %d", idx, task$n, n_slurm))
  f_out <- file.path(out, paste0(task$id, ".rds")); if (file.exists(f_out)) quit(status = 0L)
  stopifnot(requireNamespace("coda", quietly = TRUE))
  sdir <- file.path(code, "method", "individual"); f_smp <- file.path(sdir, "Individual_Sampler_PMALA_Augmented.R"); lines <- readLines(f_smp)
  stopifnot(any(grepl('rp <- identical(hyper, "rp")', lines, fixed = TRUE)))   # the RP-patched sampler, not 9f2476f
  main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
  old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
  options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); load_prox_cpp(file.path(sdir, "prox_admm_metric.cpp")); setwd(old)
  fm <- formals(gibbs_pmala_aug)
  stopifnot(all(c("rough", "line_c", "floor_kappa", "sigma_fixed", "rp_alpha", "test_rp_wrong") %in% names(fm)),
            isTRUE(all.equal(eval(fm$floor_kappa), KAPPA)), identical(eval(fm$test_rp_wrong), "none"))
  defs <- parse(file.path(code, "experiments", "interior_quantiles", "individual_nots_20261003", "source", "Individual_Sampler_PMALA_Augmented.R"), keep.source = FALSE)
  gen <- Filter(function(e) is.call(e) && identical(e[[1L]], quote(`<-`)) && identical(e[[2L]], quote(simulate_data)), as.list(defs))
  stopifnot(length(gen) == 1L); genv <- new.env(parent = globalenv()); eval(gen[[1L]], genv)
  gtxt <- gsub(" ", "", paste(deparse(genv$simulate_data), collapse = ""))
  stopifnot(grepl("s<-(1+xs^2)/4", gtxt, fixed = TRUE), grepl("noise<-rnorm(n,0,s)", gtxt, fixed = TRUE))   # sigma_or assumes this noise law
  dat <- genv$simulate_data(seed = task$seed, n = task$n, tau = 0.5, baseline_id = task$signal, noise_id = "Normal")
  y <- dat$y; truth <- dat$truth; n <- length(y)
  pr <- list(hyper = "rp", a0 = 1, b0 = 1, rough = RP_ROUGH)       # a0, b0 are not used under "rp" (the prior is g; prior_rate = b0 is logged)
  ell <- ell_n(n); sig <- sigma_or(n); lam0 <- START_MULT[task$chain + 1L] * ell
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  chain_seed <- 30001L + 10L * task$cell + 100000L * task$chain   # same seed for every arm at the same (cell, chain): paired
  set.seed(chain_seed)
  t0 <- proc.time()[["elapsed"]]
  fit <- gibbs_pmala_aug(y, 0.5, order = ORDER, a0 = pr$a0, b0 = pr$b0, a_sigma = .1, b_sigma = .1,
    gibbs_iter = 30000L, gibbs_burn = 10000L, delta_init = delta_init, lambda_init = lam0,
    adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa, delta_bounds = delta_bounds, control = tf_control,
    metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter, mh = mh_correct, adapt = TRUE, init = theta_init, warm = 200L,
    gamma_warm = gamma_warm, prior_scale = "none", cmap = FALSE, kappa = kappa_metric, adapt_all = FALSE, K = K_theta,
    asis = TRUE, tol = admm_tol, asis_q = "fixed", block = 0L, block_mode = block_mode, verbose = FALSE,
    hyper = pr$hyper, h_alpha = 1, h_beta = 1000, metric_sqrt = TRUE, line_q = 40L, line_c = LINE_C, floor_kappa = KAPPA,
    sigma_fixed = sig, rough = pr$rough, rp_alpha = RP_ALPHA)
  secs <- proc.time()[["elapsed"]] - t0
  rate <- pr$b0
  stopifnot(identical(fit$hyper, pr$hyper), identical(fit$rough, pr$rough), isTRUE(all.equal(fit$prior_rate, rate)),
            identical(fit$sigma_fixed, sig), all(fit$sigma == sig), identical(theta_init, "data"),
            isTRUE(all.equal(fit$rp$ell, ell)), isTRUE(all.equal(fit$rp$rho, 2 * ell)), isTRUE(all.equal(fit$rp$a_n, a_n(n))),
            identical(fit$rp$alpha, RP_ALPHA), identical(fit$rp$test_rp_wrong, "none"), isTRUE(all.equal(fit$lambda[1L], lam0)))
  post <- 10001:30000
  th <- fit$theta; est <- colMeans(th); band <- apply(th, 2L, quantile, probs = c(.025, .975), type = 7L)
  ess_theta <- as.numeric(coda::effectiveSize(th))
  tix <- unique(as.integer(round(seq(1, n, length.out = N_THETA_TRACE))))
  chk <- apply(th, 1L, function(v) { u <- y - v; sum(u * (0.5 - (u < 0))) }); sg <- fit$sigma[post]
  ll <- -chk / sg - n * log(sg)
  esz <- function(v) if (length(unique(v)) > 1L) as.numeric(coda::effectiveSize(v)) else NA_real_
  lam <- fit$lambda[post]
  res <- list(runner = RUNNER, sampler_md5 = unname(tools::md5sum(f_smp)), case = sprintf("%s_n%04d_s%d", task$signal, task$n, task$seed), id = task$id, task = task, arm = task$arm, block = task$block,
    y = y,                                                           # the data (A4: readers assert identical y across arms)
    chain = task$chain, chain_seed = chain_seed, hyper = pr$hyper, a0 = pr$a0, b0 = pr$b0, prior_rate = fit$prior_rate, rough = pr$rough, n = n,
    sigma_fixed = sig, ell = ell, lambda_start = lam0, lambda_start_used = fit$lambda[1L],
    share_below_ell = mean(lam < ell),                               # the soft floor's observable (every arm)
    rp_rho = fit$rp$rho, rp_a_n = fit$rp$a_n, rp_alpha = fit$rp$alpha, share_below_knee = mean(lam < fit$rp$rho),   # RP: the knee 2 ell_n
    floor = fit$p4_floor, floor_kappa = fit$floor_kappa, floor_share = if (is.finite(fit$p4_floor)) mean(lam < 1.01 * fit$p4_floor) else NA_real_,
    line_q = fit$line_q, line_q_burn = fit$line_q_burn, line_c = fit$line_c, line_lambda_tilde = fit$line_lambda_tilde,
    line_sigma_tilde = fit$line_sigma_tilde,
    mse = mean((est - truth)^2), coverage = mean(truth >= band[1, ] & truth <= band[2, ]), band_width = mean(band[2, ] - band[1, ]),
    lambda_median = median(lam), lambda_rel_sd = sd(lam) / mean(lam), sigma_median = median(sg),
    ess_lambda_full = esz(lam), ess_SD_full = esz(fit$SD[post]), ess_loglik_full = esz(ll), ess_sigma_full = esz(sg),
    ess_theta = ess_theta, ess_theta_full = summary(ess_theta), ess_theta_full_p05 = unname(quantile(ess_theta, .05)),
    acc_post = fit$acc_post, delta_final = fit$delta_final, n_sigma_guard = fit$n_sigma_guard, n_ipm_fallback = fit$n_ipm_fallback,
    est = est, lo = band[1, ], hi = band[2, ], truth = truth,
    lambda_post = lam, SD_post = fit$SD[post], loglik_post = ll, sigma_post = sg, theta_idx = tix, theta_trace = th[, tix, drop = FALSE],
    lambda_burn = fit$lambda[seq_len(10000L)], SD_burn = fit$SD[seq_len(10000L)],   # burn-in paths from the dispersed starts (diagnostic)
    seconds = secs, host = Sys.info()[["nodename"]],
    peak_rss_mb = tryCatch(as.numeric(gsub("[^0-9]+", "", grep("VmHWM", readLines("/proc/self/status"), value = TRUE))) / 1024, error = function(e) NA))
  saveRDS(res, paste0(f_out, ".tmp")); file.rename(paste0(f_out, ".tmp"), f_out)
  cat(sprintf("%s | sigma fixed %.5f | lambda start %.3g (used %.3g) | lines %d (lambda~burn %.3g) | %.0f s | acc %.3f | delta %.3g | mse %.3g | cov %.3f | lambda~ %.3g (/2ell %.3f, rel sd %.4f) | below ell %s below knee %s | floor share %s | theta ESS med %.0f p05 %.0f | ||Dth|| ESS %s | loglik ESS %s | lambda ESS %s\n",
    task$id, sig, lam0, res$lambda_start_used, res$line_q, res$line_lambda_tilde, secs, res$acc_post, res$delta_final, res$mse, res$coverage,
    res$lambda_median, res$lambda_median / (2 * ell), res$lambda_rel_sd, format(res$share_below_ell, digits = 3), format(res$share_below_knee, digits = 3), format(res$floor_share, digits = 3),
    res$ess_theta_full[["Median"]], res$ess_theta_full_p05,
    format(res$ess_SD_full, digits = 4), format(res$ess_loglik_full, digits = 4), format(res$ess_lambda_full, digits = 4)))
}
