# E-T21-2 prototype-1 pilot runner (PROTOTYPE1_SPEC.md, 17d6d37; HQ rulings 12-03: rule frozen, Blocks A + B). One fit per call.
# Derived from engineering/E21_Hier_Lambda/pilot/e1_m1_run.R (same data generator, sampler settings, line rule, field names for rhat_chains.R),
# with: arms G (Gamma(1, 1e-3) on raw lambda) and P2 (Gamma(1, n^-r) on raw lambda, floored at ell_n = 1e-4 n^(r - 1/2)), sigma learned,
# 4 chains per cell (Block A) or 2 chains per data seed (Block B), and the theta traces at 41 fixed indices saved for split-R-hat.
# Usage, from the run snapshot's code/ folder:  Rscript proto1g5_run.R CODE OUT INDEX     (INDEX zero-based, see proto1g5_tasks())
proto1_tasks <- function() {
  # Block A (indices 0-31): data seed 1, n 1000 / 4000, 4 chains. Index 0 = G VS n1000 ch0, index 1 = P2 VS n1000 ch0 (the smoke pair).
  a <- expand.grid(arm = c("G", "P2"), chain = 0:3, n = c(1000L, 4000L), signal = c("VS", "S"), KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE)
  a$seed <- 1L; a$block <- "A"; a$cell <- match(paste(a$signal, a$n), c("VS 1000", "VS 4000", "S 1000", "S 4000"))   # cells 1-4
  # Block B (indices 32-47): data seeds 2 and 3 at n = 1000, 2 chains (accuracy across seeds only; no pass/fail)
  b <- expand.grid(arm = c("G", "P2"), chain = 0:1, seed = 2:3, signal = c("VS", "S"), KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE)
  b$n <- 1000L; b$block <- "B"; b$cell <- 4L + match(paste(b$signal, b$seed), c("VS 2", "VS 3", "S 2", "S 3"))       # cells 5-8
  g <- rbind(a[, c("arm", "chain", "n", "signal", "seed", "block", "cell")], b[, c("arm", "chain", "n", "signal", "seed", "block", "cell")])
  g$index <- seq_len(nrow(g)) - 1L
  g$id <- sprintf("%s_%s_n%04d_s%d_ch%d", g$arm, g$signal, g$n, g$seed, g$chain)
  g
}
# ---- P2-lead copy for the secondary comparator G5 (HQ ruling P8, 12-03; reported, not gating) ----
# G5 = Gamma(1, 5e-4) on raw lambda (the paper's S constant), everything else identical to G. S design only: the G rows of
# proto1_tasks() with signal S, so the data seeds, cells and chain seeds are exactly those of the paired G and P2 tasks.
# G5 index 0-3: S n1000 s1 ch0-3 | 4-7: S n4000 s1 ch0-3 | 8-11: S n1000 s2 ch0, s2 ch1, s3 ch0, s3 ch1 (source indices kept in src_index).
proto1g5_tasks <- function() {
  g <- proto1_tasks(); g <- g[g$arm == "G" & g$signal == "S", ]
  g$src_index <- g$index; g$arm <- "G5"; g$index <- seq_len(nrow(g)) - 1L
  g$id <- sprintf("%s_%s_n%04d_s%d_ch%d", g$arm, g$signal, g$n, g$seed, g$chain); rownames(g) <- NULL
  g
}
A0 <- 1                                   # both arms: shape a0 = 1
B0 <- c(G = 1e-3, P2 = 1, G5 = 5e-4)      # G: rate 1e-3 (E-21 pilot1 arm G); P2: b0 = 1, so the rate is n^-r (Astra: lambda / n^r ~ Gamma(1, 1)); G5: 5e-4
KAPPA_FLOOR <- 1e-4                       # P2 floor constant on raw lambda, the sampler's default floor_kappa (spec §2)
LINE_C <- 1.1                             # OWNER_RULES E24 line rule
N_THETA_TRACE <- 41L                      # theta traces kept at 41 equally spaced indices (spec §4)

if (sys.nframe() == 0L) {
  args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 3L)
  code <- normalizePath(args[1], mustWork = TRUE); out <- args[2]; idx <- as.integer(args[3])
  dir.create(out, showWarnings = FALSE, recursive = TRUE)
  tasks <- proto1g5_tasks(); stopifnot(idx >= 0L, idx < nrow(tasks)); task <- as.list(tasks[idx + 1L, ])
  f_out <- file.path(out, paste0(task$id, ".rds")); if (file.exists(f_out)) quit(status = 0L)
  stopifnot(requireNamespace("coda", quietly = TRUE))
  sdir <- file.path(code, "method", "individual"); lines <- readLines(file.path(sdir, "Individual_Sampler_PMALA_Augmented.R"))
  main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
  old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
  options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); load_prox_cpp(file.path(sdir, "prox_admm_metric.cpp")); setwd(old)
  fm <- formals(gibbs_pmala_aug)
  stopifnot(all(c("rough", "line_c", "floor_kappa") %in% names(fm)), isTRUE(all.equal(eval(fm$floor_kappa), KAPPA_FLOOR)))   # default floor_kappa
  defs <- parse(file.path(code, "experiments", "interior_quantiles", "individual_nots_20261003", "source", "Individual_Sampler_PMALA_Augmented.R"), keep.source = FALSE)
  gen <- Filter(function(e) is.call(e) && identical(e[[1L]], quote(`<-`)) && identical(e[[2L]], quote(simulate_data)), as.list(defs))
  stopifnot(length(gen) == 1L); genv <- new.env(parent = globalenv()); eval(gen[[1L]], genv)
  dat <- genv$simulate_data(seed = task$seed, n = task$n, tau = 0.5, baseline_id = task$signal, noise_id = "Normal")
  y <- dat$y; truth <- dat$truth; n <- length(y)
  hyper <- if (task$arm == "P2") "p2" else "fixed"; b0 <- B0[[task$arm]]
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  chain_seed <- 30001L + 10L * task$cell + 100000L * task$chain   # same seed for G and P2 at the same (cell, chain): paired
  set.seed(chain_seed)
  t0 <- proc.time()[["elapsed"]]
  fit <- gibbs_pmala_aug(y, 0.5, order = 2L, a0 = A0, b0 = b0, a_sigma = .1, b_sigma = .1,
    gibbs_iter = 30000L, gibbs_burn = 10000L, delta_init = delta_init, lambda_init = NULL,
    adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa, delta_bounds = delta_bounds, control = tf_control,
    metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter, mh = mh_correct, adapt = TRUE, init = theta_init, warm = 200L,
    gamma_warm = gamma_warm, prior_scale = "none", cmap = FALSE, kappa = kappa_metric, adapt_all = FALSE, K = K_theta,
    asis = TRUE, tol = admm_tol, asis_q = "fixed", block = 0L, block_mode = block_mode, verbose = FALSE,
    hyper = hyper, h_alpha = 1, h_beta = 1000, metric_sqrt = TRUE, line_q = 40L, line_c = LINE_C, floor_kappa = KAPPA_FLOOR,
    rough = "none")
  secs <- proc.time()[["elapsed"]] - t0
  post <- 10001:30000
  th <- fit$theta; est <- colMeans(th); band <- apply(th, 2L, quantile, probs = c(.025, .975), type = 7L)
  ess_theta <- as.numeric(coda::effectiveSize(th))
  tix <- unique(as.integer(round(seq(1, n, length.out = N_THETA_TRACE))))
  chk <- apply(th, 1L, function(v) { u <- y - v; sum(u * (0.5 - (u < 0))) }); sg <- fit$sigma[post]
  ll <- -chk / sg - n * log(sg)
  esz <- function(v) if (length(unique(v)) > 1L) as.numeric(coda::effectiveSize(v)) else NA_real_
  lam <- fit$lambda[post]
  res <- list(case = sprintf("%s_n%04d_s%d", task$signal, task$n, task$seed), id = task$id, task = task, arm = task$arm, block = task$block,
    chain = task$chain, chain_seed = chain_seed, hyper = hyper, a0 = A0, b0 = b0, prior_rate = fit$prior_rate, n = n,
    floor = fit$p4_floor, floor_kappa = fit$floor_kappa, floor_share = if (is.finite(fit$p4_floor)) mean(lam < 1.01 * fit$p4_floor) else NA_real_,
    line_q = fit$line_q, line_q_burn = fit$line_q_burn, line_c = fit$line_c, line_lambda_tilde = fit$line_lambda_tilde,
    line_sigma_tilde = fit$line_sigma_tilde,
    mse = mean((est - truth)^2), coverage = mean(truth >= band[1, ] & truth <= band[2, ]), band_width = mean(band[2, ] - band[1, ]),
    lambda_median = median(lam), sigma_median = median(sg),
    ess_lambda_full = esz(lam), ess_SD_full = esz(fit$SD[post]), ess_loglik_full = esz(ll), ess_sigma_full = esz(sg),
    ess_theta = ess_theta, ess_theta_full = summary(ess_theta), ess_theta_full_p05 = unname(quantile(ess_theta, .05)),
    acc_post = fit$acc_post, delta_final = fit$delta_final, n_sigma_guard = fit$n_sigma_guard, n_ipm_fallback = fit$n_ipm_fallback,
    est = est, lo = band[1, ], hi = band[2, ], truth = truth,
    lambda_post = lam, SD_post = fit$SD[post], loglik_post = ll, sigma_post = sg, theta_idx = tix, theta_trace = th[, tix, drop = FALSE],
    seconds = secs, host = Sys.info()[["nodename"]],
    peak_rss_mb = tryCatch(as.numeric(gsub("[^0-9]+", "", grep("VmHWM", readLines("/proc/self/status"), value = TRUE))) / 1024, error = function(e) NA))
  saveRDS(res, paste0(f_out, ".tmp")); file.rename(paste0(f_out, ".tmp"), f_out)
  cat(sprintf("%s | lines %d (lambda~burn %.3g, sigma~burn %.3g) | %.0f s | acc %.3f | delta %.3g | mse %.3g | cov %.3f | lambda~ %.3g | floor share %s | sigma~ %.3g | theta ESS med %.0f p05 %.0f | ||Dth|| ESS %s | loglik ESS %s | lambda ESS %s\n",
    task$id, res$line_q, res$line_lambda_tilde, res$line_sigma_tilde, secs, res$acc_post, res$delta_final, res$mse, res$coverage,
    res$lambda_median, format(res$floor_share, digits = 3), res$sigma_median, res$ess_theta_full[["Median"]], res$ess_theta_full_p05,
    format(res$ess_SD_full, digits = 4), format(res$ess_loglik_full, digits = 4), format(res$ess_lambda_full, digits = 4)))
}
