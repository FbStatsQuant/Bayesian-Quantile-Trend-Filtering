# E-T21 VS pilot v2 runner (VS_PILOT_V2_SPEC.md, this folder; HQ ruling P8 12-03). One fit per call. Arms G and P2 (lead P2).
# Derived from engineering/E_T21_Audit/proto1/proto1_run.R (same data generator, sampler settings, line rule, saved fields), with:
#   - VS only: Block A (seed 1, n 1000 / 4000, chains 0-3) and Block B (seeds 2, 3, n 1000, chains 0-1);
#   - dispersed starts v2_start() (spec §3), the same nominal start for every arm, passed as init = list(theta, sigma, lambda);
#     each arm's sampler moves lambda into its own support (P2: max(., 1.01 ell_n));
#   - burn-in BURN[n] sweeps (spec §4), retained KEEP; full lambda / sigma / U traces saved (burn-in included) for the equilibrium check;
#   - fresh chain seeds: 40001 + 10 cell + 1e5 chain (paired across arms).
# P3 and P4 copy proto2_tasks(), v2_start(), BURN, KEEP, SEED0, LAM_START, WIN_MULT and SIG_MULT unchanged into their own runners (spec §6).
# Usage, from the run snapshot's code/ folder:  Rscript proto2_run.R CODE OUT INDEX     (INDEX zero-based, see proto2_tasks())
proto2_tasks <- function(arms = c("G", "P2")) {
  a <- expand.grid(arm = arms, chain = 0:3, n = c(1000L, 4000L), KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE)
  a$seed <- 1L; a$block <- "A"; a$cell <- match(a$n, c(1000L, 4000L))                           # cells 1 (n1000), 2 (n4000)
  b <- expand.grid(arm = arms, chain = 0:1, seed = 2:3, KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE)
  b$n <- 1000L; b$block <- "B"; b$cell <- 2L + match(b$seed, 2:3)                                   # cells 3 (seed 2), 4 (seed 3)
  g <- rbind(a[, c("arm", "chain", "n", "seed", "block", "cell")], b[, c("arm", "chain", "n", "seed", "block", "cell")])
  g$signal <- "VS"
  g$start <- ifelse(g$block == "A", g$chain, c(0L, 3L)[g$chain + 1L])                              # Block B: the two extreme starts
  g$index <- seq_len(nrow(g)) - 1L
  g$id <- sprintf("%s_%s_n%04d_s%d_ch%d", g$arm, g$signal, g$n, g$seed, g$chain)
  g
}
BURN <- c(`1000` = 20000L, `4000` = 60000L); KEEP <- 20000L   # spec §4: burn-in (warm-up included) per n, and retained sweeps
SEED0 <- 40001L                           # chain seed = SEED0 + 10 cell + 1e5 chain (spec §2)
LAM_START <- list(`1000` = c(2e3, 8e3, 3e4, 1.2e5), `4000` = c(2e4, 1e5, 5e5, 2.5e6))   # spec §3, nominal lambda start per start index
WIN_MULT  <- c(0.25, 2, 0.5, 1)           # spec §3: running-median window (multiple of the pilot window) per start index
SIG_MULT  <- c(0.6, 1.5, 1.25, 0.8)       # spec §3: sigma start (multiple of the pilot sigma0) per start index
v2_start <- function(y, s) {              # s = start index 0-3; base R only (stats::runmed), the same construction as pilot_fit()
  n <- length(y); k0 <- max(5L, 2L * (n %/% 40L) + 1L)                                            # pilot_fit()'s window
  k <- as.integer(round(k0 * WIN_MULT[s + 1L])); k <- max(5L, k + (1L - k %% 2L)); k <- min(k, n - (1L - n %% 2L))   # odd, in [5, n]
  sm <- as.numeric(stats::runmed(y, k, endrule = "median")); th <- sm + stats::quantile(y - sm, 0.5, names = FALSE, type = 7)
  s0 <- { s0m <- as.numeric(stats::runmed(y, k0, endrule = "median")); e <- y - s0m; t0 <- s0m + stats::quantile(e, 0.5, names = FALSE, type = 7)
          mean((y - t0) * (0.5 - (y - t0 < 0))) }                                                  # = pilot_fit(y, 0.5)$sigma (tau = 0.5)
  list(theta = th, sigma = s0 * SIG_MULT[s + 1L], lambda = LAM_START[[as.character(n)]][s + 1L], window = k, sigma0 = s0)
}
A0 <- 1
B0 <- c(G = 1e-3, P2 = 1)                 # as proto1: G Gamma(1, 1e-3) on raw lambda; P2 b0 = 1 (rate n^-3), floored at ell_n = 1e-4 n^2.5
KAPPA_FLOOR <- 1e-4
LINE_C <- 1.1
N_THETA_TRACE <- 41L
EQ_TOL <- 0.10                            # spec §4 equilibrium check: |lambda~burn / retained median - 1| <= 0.10 (reported per chain)

if (sys.nframe() == 0L) {
  args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 3L)
  code <- normalizePath(args[1], mustWork = TRUE); out <- args[2]; idx <- as.integer(args[3])
  dir.create(out, showWarnings = FALSE, recursive = TRUE)
  tasks <- proto2_tasks(); stopifnot(idx >= 0L, idx < nrow(tasks)); task <- as.list(tasks[idx + 1L, ])
  f_out <- file.path(out, paste0(task$id, ".rds")); if (file.exists(f_out)) quit(status = 0L)
  stopifnot(requireNamespace("coda", quietly = TRUE))
  sdir <- file.path(code, "method", "individual"); lines <- readLines(file.path(sdir, "Individual_Sampler_PMALA_Augmented.R"))
  main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
  old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
  options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); load_prox_cpp(file.path(sdir, "prox_admm_metric.cpp")); setwd(old)
  fm <- formals(gibbs_pmala_aug)
  stopifnot(all(c("rough", "line_c", "floor_kappa") %in% names(fm)), isTRUE(all.equal(eval(fm$floor_kappa), KAPPA_FLOOR)))
  defs <- parse(file.path(code, "experiments", "interior_quantiles", "individual_nots_20261003", "source", "Individual_Sampler_PMALA_Augmented.R"), keep.source = FALSE)
  gen <- Filter(function(e) is.call(e) && identical(e[[1L]], quote(`<-`)) && identical(e[[2L]], quote(simulate_data)), as.list(defs))
  stopifnot(length(gen) == 1L); genv <- new.env(parent = globalenv()); eval(gen[[1L]], genv)
  dat <- genv$simulate_data(seed = task$seed, n = task$n, tau = 0.5, baseline_id = task$signal, noise_id = "Normal")
  y <- dat$y; truth <- dat$truth; n <- length(y)
  burn <- BURN[[as.character(n)]]
  st <- v2_start(y, task$start)
  stopifnot(isTRUE(all.equal(st$sigma0, pilot_fit(y, 0.5)$sigma[1])))                            # sigma0 as the sampler computes it
  hyper <- if (task$arm == "P2") "p2" else "fixed"; b0 <- B0[[task$arm]]
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  chain_seed <- SEED0 + 10L * task$cell + 100000L * task$chain   # same seed for every arm at the same (cell, chain): paired
  set.seed(chain_seed)
  t0 <- proc.time()[["elapsed"]]
  fit <- gibbs_pmala_aug(y, 0.5, order = 2L, a0 = A0, b0 = b0, a_sigma = .1, b_sigma = .1,
    gibbs_iter = burn + KEEP, gibbs_burn = burn, delta_init = delta_init, lambda_init = NULL,
    adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa, delta_bounds = delta_bounds, control = tf_control,
    metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter, mh = mh_correct, adapt = TRUE,
    init = list(theta = st$theta, sigma = st$sigma, lambda = st$lambda), warm = 200L,
    gamma_warm = gamma_warm, prior_scale = "none", cmap = FALSE, kappa = kappa_metric, adapt_all = FALSE, K = K_theta,
    asis = TRUE, tol = admm_tol, asis_q = "fixed", block = 0L, block_mode = block_mode, verbose = FALSE,
    hyper = hyper, h_alpha = 1, h_beta = 1000, metric_sqrt = TRUE, line_q = 40L, line_c = LINE_C, floor_kappa = KAPPA_FLOOR,
    rough = "none")
  secs <- proc.time()[["elapsed"]] - t0
  post <- (burn + 1L):(burn + KEEP)
  th <- fit$theta; est <- colMeans(th); band <- apply(th, 2L, quantile, probs = c(.025, .975), type = 7L)
  ess_theta <- as.numeric(coda::effectiveSize(th))
  tix <- unique(as.integer(round(seq(1, n, length.out = N_THETA_TRACE))))
  chk <- apply(th, 1L, function(v) { u <- y - v; sum(u * (0.5 - (u < 0))) }); sg <- fit$sigma[post]
  ll <- -chk / sg - n * log(sg)
  esz <- function(v) if (length(unique(v)) > 1L) as.numeric(coda::effectiveSize(v)) else NA_real_
  lam <- fit$lambda[post]
  eq_ratio <- fit$line_lambda_tilde / median(lam)
  res <- list(case = sprintf("%s_n%04d_s%d", task$signal, task$n, task$seed), id = task$id, task = task, arm = task$arm, block = task$block,
    chain = task$chain, chain_seed = chain_seed, start = task$start, hyper = hyper, a0 = A0, b0 = b0, prior_rate = fit$prior_rate, n = n,
    burn = burn, keep = KEEP, y = y, lambda_start = st$lambda, lambda_start_eff = fit$lambda[1], sigma_start = st$sigma, sigma0 = st$sigma0,
    theta_start_window = st$window,
    floor = fit$p4_floor, floor_kappa = fit$floor_kappa, floor_share = if (is.finite(fit$p4_floor)) mean(lam < 1.01 * fit$p4_floor) else NA_real_,
    line_q = fit$line_q, line_q_burn = fit$line_q_burn, line_c = fit$line_c, line_lambda_tilde = fit$line_lambda_tilde,
    line_sigma_tilde = fit$line_sigma_tilde, eq_ratio = eq_ratio, eq_ok = abs(eq_ratio - 1) <= EQ_TOL,
    mse = mean((est - truth)^2), coverage = mean(truth >= band[1, ] & truth <= band[2, ]), band_width = mean(band[2, ] - band[1, ]),
    lambda_median = median(lam), sigma_median = median(sg),
    ess_lambda_full = esz(lam), ess_SD_full = esz(fit$SD[post]), ess_loglik_full = esz(ll), ess_sigma_full = esz(sg),
    ess_theta = ess_theta, ess_theta_full = summary(ess_theta), ess_theta_full_p05 = unname(quantile(ess_theta, .05)),
    acc_post = fit$acc_post, delta_final = fit$delta_final, n_sigma_guard = fit$n_sigma_guard, n_ipm_fallback = fit$n_ipm_fallback,
    est = est, lo = band[1, ], hi = band[2, ], truth = truth,
    lambda_post = lam, SD_post = fit$SD[post], loglik_post = ll, sigma_post = sg, theta_idx = tix, theta_trace = th[, tix, drop = FALSE],
    lambda_all = fit$lambda, sigma_all = fit$sigma, SD_all = fit$SD,                                # full traces, burn-in included
    seconds = secs, host = Sys.info()[["nodename"]],
    peak_rss_mb = tryCatch(as.numeric(gsub("[^0-9]+", "", grep("VmHWM", readLines("/proc/self/status"), value = TRUE))) / 1024, error = function(e) NA))
  saveRDS(res, paste0(f_out, ".tmp")); file.rename(paste0(f_out, ".tmp"), f_out)
  cat(sprintf("%s | start %d (lambda %.3g -> %.3g, sigma %.3g, window %d) | lines %d (lambda~burn %.3g, sigma~burn %.3g) | eq ratio %.3f %s | %.0f s | acc %.3f | delta %.3g | mse %.3g | cov %.3f | lambda~ %.3g | floor share %s | sigma~ %.3g | theta ESS med %.0f p05 %.0f | ||Dth|| ESS %s | loglik ESS %s | lambda ESS %s\n",
    task$id, task$start, st$lambda, res$lambda_start_eff, st$sigma, st$window, res$line_q, res$line_lambda_tilde, res$line_sigma_tilde,
    eq_ratio, if (res$eq_ok) "ok" else "NOT AT EQUILIBRIUM", secs, res$acc_post, res$delta_final, res$mse, res$coverage,
    res$lambda_median, format(res$floor_share, digits = 3), res$sigma_median, res$ess_theta_full[["Median"]], res$ess_theta_full_p05,
    format(res$ess_SD_full, digits = 4), format(res$ess_loglik_full, digits = 4), format(res$ess_lambda_full, digits = 4)))
}
