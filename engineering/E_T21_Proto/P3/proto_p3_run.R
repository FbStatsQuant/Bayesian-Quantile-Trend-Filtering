# E-T21 P3 pilot runner (OWNER_RULES E26; design PROTOTYPE1_SPEC.md, rule frozen by HQ 12-03). One fit per call.
# Derived from engineering/E_T21_Audit/proto1/proto1_run.R: the same data generator, sampler settings, line rule, cells, data seeds and
# chain seeds (chain_seed = 30001 + 10 cell + 100000 chain, so P3 chain c pairs with G chain c), and the same result fields, plus b.
# It runs ONLY the P3 arm (24 tasks); the G arm is lead P2's. P3 = the two-level Gamma with the floor on the JOINT law of (b, lambda),
# hyper = "p3" of the patched sampler (P3/sampler/Individual_Sampler_PMALA_Augmented_p3.R, staged in the run snapshot under the shared
# file name): (a, alpha, beta) = (1, 1, 1000) on raw lambda (Theory R1 ruling Q3), floor ell_n = 1e-4 n^(r - 1/2) on raw lambda (Q5),
# b starts at b0 = 1e-3 (a valid positive start, as arm BP; 1e-3 is E b of the UNfloored hierarchy, alpha / beta. Under the joint floor
# the marginal of b at a = alpha = 1 is Exp(beta + ell_n), mean 1 / (1000 + ell_n): Astra-H H12), sigma learned (D4 learned-sigma clause, a type-1 gap).
# Usage, from the run snapshot's code/ folder:  Rscript proto_p3_run.R CODE OUT INDEX     (INDEX zero-based, see proto_p3_tasks())
proto_p3_tasks <- function() {
  # The proto1_tasks() grid restricted to its P2 rows, relabelled P3 (cells, seeds and chains unchanged), re-indexed from 0:
  #   Block A 0-15: VS n1000 0-3, VS n4000 4-7, S n1000 8-11, S n4000 12-15 (chains 0-3); Block B 16-23 (n = 1000, data seeds 2 and 3).
  #   Index 0 = P3 VS n1000 ch0 (the smoke task). n = 4000 indices: 4-7, 12-15.
  a <- expand.grid(arm = c("G", "P2"), chain = 0:3, n = c(1000L, 4000L), signal = c("VS", "S"), KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE)
  a$seed <- 1L; a$block <- "A"; a$cell <- match(paste(a$signal, a$n), c("VS 1000", "VS 4000", "S 1000", "S 4000"))   # cells 1-4
  b <- expand.grid(arm = c("G", "P2"), chain = 0:1, seed = 2:3, signal = c("VS", "S"), KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE)
  b$n <- 1000L; b$block <- "B"; b$cell <- 4L + match(paste(b$signal, b$seed), c("VS 2", "VS 3", "S 2", "S 3"))       # cells 5-8
  g <- rbind(a[, c("arm", "chain", "n", "signal", "seed", "block", "cell")], b[, c("arm", "chain", "n", "signal", "seed", "block", "cell")])
  g <- g[g$arm == "P2", ]; g$arm <- "P3"; rownames(g) <- NULL
  g$index <- seq_len(nrow(g)) - 1L
  g$id <- sprintf("%s_%s_n%04d_s%d_ch%d", g$arm, g$signal, g$n, g$seed, g$chain)
  g
}
A0 <- 1; ALPHA <- 1; BETA <- 1000         # P3 (a, alpha, beta) on raw lambda (Theory R1 ruling Q3)
B_START <- 1e-3                           # starting b (= b0 argument; the hier path starts b at b0), as arm BP; the UNfloored E b (H12)
KAPPA_FLOOR <- 1e-4                       # floor constant on raw lambda (Q5), the sampler's default floor_kappa
LINE_C <- 1.1                             # OWNER_RULES E24 line rule
N_THETA_TRACE <- 41L                      # theta traces kept at 41 equally spaced indices (spec §4)

if (sys.nframe() == 0L) {
  args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 3L)
  code <- normalizePath(args[1], mustWork = TRUE); out <- args[2]; idx <- as.integer(args[3])
  dir.create(out, showWarnings = FALSE, recursive = TRUE)
  tasks <- proto_p3_tasks(); stopifnot(nrow(tasks) == 24L, idx >= 0L, idx < nrow(tasks)); task <- as.list(tasks[idx + 1L, ])
  f_out <- file.path(out, paste0(task$id, ".rds")); if (file.exists(f_out)) quit(status = 0L)
  stopifnot(requireNamespace("coda", quietly = TRUE))
  sdir <- file.path(code, "method", "individual"); f_smp <- file.path(sdir, "Individual_Sampler_PMALA_Augmented.R"); lines <- readLines(f_smp)
  stopifnot(any(grepl('flr <- hyper %in% c("p1", "p2", "p3")', lines, fixed = TRUE)))   # the P3-patched sampler, not 9f2476f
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
  hyper <- "p3"
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  chain_seed <- 30001L + 10L * task$cell + 100000L * task$chain   # same seed as G (and P2) at the same (cell, chain): paired
  set.seed(chain_seed)
  t0 <- proc.time()[["elapsed"]]
  fit <- gibbs_pmala_aug(y, 0.5, order = 2L, a0 = A0, b0 = B_START, a_sigma = .1, b_sigma = .1,
    gibbs_iter = 30000L, gibbs_burn = 10000L, delta_init = delta_init, lambda_init = NULL,
    adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa, delta_bounds = delta_bounds, control = tf_control,
    metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter, mh = mh_correct, adapt = TRUE, init = theta_init, warm = 200L,
    gamma_warm = gamma_warm, prior_scale = "none", cmap = FALSE, kappa = kappa_metric, adapt_all = FALSE, K = K_theta,
    asis = TRUE, tol = admm_tol, asis_q = "fixed", block = 0L, block_mode = block_mode, verbose = FALSE,
    hyper = hyper, h_alpha = ALPHA, h_beta = BETA, b_init = NULL, metric_sqrt = TRUE, line_q = 40L, line_c = LINE_C, floor_kappa = KAPPA_FLOOR,
    rough = "none")
  secs <- proc.time()[["elapsed"]] - t0
  stopifnot(identical(fit$hyper, "p3"), isTRUE(all.equal(fit$floor_kappa, KAPPA_FLOOR)))
  post <- 10001:30000
  th <- fit$theta; est <- colMeans(th); band <- apply(th, 2L, quantile, probs = c(.025, .975), type = 7L)
  ess_theta <- as.numeric(coda::effectiveSize(th))
  tix <- unique(as.integer(round(seq(1, n, length.out = N_THETA_TRACE))))
  chk <- apply(th, 1L, function(v) { u <- y - v; sum(u * (0.5 - (u < 0))) }); sg <- fit$sigma[post]
  ll <- -chk / sg - n * log(sg)
  esz <- function(v) if (length(unique(v)) > 1L) as.numeric(coda::effectiveSize(v)) else NA_real_
  lam <- fit$lambda[post]; bpost <- fit$b[post]
  res <- list(case = sprintf("%s_n%04d_s%d", task$signal, task$n, task$seed), id = task$id, task = task, arm = task$arm, block = task$block,
    chain = task$chain, chain_seed = chain_seed, hyper = hyper, a0 = A0, b0 = B_START, h_alpha = ALPHA, h_beta = BETA, prior_rate = fit$prior_rate, n = n,
    sampler_md5 = unname(tools::md5sum(f_smp)),
    floor = fit$p4_floor, floor_kappa = fit$floor_kappa, floor_share = if (is.finite(fit$p4_floor)) mean(lam < 1.01 * fit$p4_floor) else NA_real_,
    line_q = fit$line_q, line_q_burn = fit$line_q_burn, line_c = fit$line_c, line_lambda_tilde = fit$line_lambda_tilde,
    line_sigma_tilde = fit$line_sigma_tilde,
    mse = mean((est - truth)^2), coverage = mean(truth >= band[1, ] & truth <= band[2, ]), band_width = mean(band[2, ] - band[1, ]),
    lambda_median = median(lam), sigma_median = median(sg), b_median = median(bpost),
    ess_lambda_full = esz(lam), ess_SD_full = esz(fit$SD[post]), ess_loglik_full = esz(ll), ess_sigma_full = esz(sg), ess_b_full = esz(bpost),
    ess_theta = ess_theta, ess_theta_full = summary(ess_theta), ess_theta_full_p05 = unname(quantile(ess_theta, .05)),
    acc_post = fit$acc_post, delta_final = fit$delta_final, n_sigma_guard = fit$n_sigma_guard, n_ipm_fallback = fit$n_ipm_fallback,
    est = est, lo = band[1, ], hi = band[2, ], truth = truth,
    lambda_post = lam, SD_post = fit$SD[post], loglik_post = ll, sigma_post = sg, b_post = bpost, theta_idx = tix, theta_trace = th[, tix, drop = FALSE],
    seconds = secs, host = Sys.info()[["nodename"]],
    peak_rss_mb = tryCatch(as.numeric(gsub("[^0-9]+", "", grep("VmHWM", readLines("/proc/self/status"), value = TRUE))) / 1024, error = function(e) NA))
  saveRDS(res, paste0(f_out, ".tmp")); file.rename(paste0(f_out, ".tmp"), f_out)
  cat(sprintf("%s | lines %d (lambda~burn %.3g, sigma~burn %.3g) | %.0f s | acc %.3f | delta %.3g | mse %.3g | cov %.3f | lambda~ %.3g | floor %.4g share %s | b~ %.3g | sigma~ %.3g | theta ESS med %.0f p05 %.0f | ||Dth|| ESS %s | loglik ESS %s | lambda ESS %s | b ESS %s\n",
    task$id, res$line_q, res$line_lambda_tilde, res$line_sigma_tilde, secs, res$acc_post, res$delta_final, res$mse, res$coverage,
    res$lambda_median, res$floor, format(res$floor_share, digits = 3), res$b_median, res$sigma_median, res$ess_theta_full[["Median"]], res$ess_theta_full_p05,
    format(res$ess_SD_full, digits = 4), format(res$ess_loglik_full, digits = 4), format(res$ess_lambda_full, digits = 4), format(res$ess_b_full, digits = 4)))
}
