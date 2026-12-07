# E33 air runner (ED helper, 12-07; HQ GO 12-07). One fit (one chain) of the FROZEN harness sampler H on one air task per call.
# Usage:  Rscript --vanilla air_run.R CODE MANIFEST OUT INDEX
#   CODE     = run snapshot code/ built by stage_code.sh (the harness layout plus the E-18 inputs):
#              method/individual/{Individual_Sampler_PMALA_Augmented_h.R, prox_admm_metric.cpp (H01)}, method/joint/prox_box_metric.cpp,
#              engineering/E_T21_Harness/harness_priors.R, engineering/E18_Air_Refit/{e18_common.R, e18_prepare_spod.R, table2_offsets.csv,
#              table2_data_sha256.csv}, the sealed air archive (e18_archive), applications/Air Quality/S08_2018-06-15.csv
#   MANIFEST = CSV, one row per task: task,data,prior,tau,seed,chain,iter,burn[,line_c]
#              data  "sim"  = the sealed E-18 Table 2 archive, data seed `seed` (1-100), truth = baseline + the sealed 0.25 qnorm(tau) offset
#                    "spod" = the SPod d-PID series of 2018-06-15, 10-s block means, standardised (e18_prepare_spod.R); `seed` unused (0)
#              prior "P2" (harness_priors.R) or "GN" = hyper "fixed", a0 = n, b0 = 1e-2 (E-18's published Gamma(n, 1e-2), on the H kernel);
#                    any other harness prior with sigma learned and rough "none" is accepted
#   INDEX    = 1-based row of the manifest (= SLURM_ARRAY_TASK_ID)
#   line_c   = optional column: the E-21 line-count constant c passed to gibbs_pmala_aug (an existing argument of H; H is not edited).
#              Absent or NA = 1.1, the harness value. T34 (TD ruling ea3f370a): c = 2.2 only in the tau = 0.01 simulation arm.
# Sampler settings: EXACTLY harness_run.R's base_args (prior_scale "none", k = 2, square-root metric, line draws line_q 40 / line_c 1.1
# frozen at the end of burn-in, asis TRUE with asis_q "fixed", warm 200, init "data", adapt_all FALSE, K 1, sigma ~ IG(0.1, 0.1) learned,
# rough "none"). Chain c starts at lambda0 = LAMBDA_MULT[c + 1] * ell_n for every prior (GN included); chain seeds are paired across priors.
# H is never edited. The runner only (i) builds H's line basis before the call (H's own line_basis: the eigendecomposition is cached per
# (n, k) and does not touch the RNG, so the draws are unchanged; this times it), and (ii) wraps pilot_fit / pmala_step / line_basis in
# pass-through timers (no RNG) to split warm-up, burn-in and sampling time. parity_check.R verifies identical() draws against harness_run.R.
QPROBS_SPOD <- c(.90, .95, .99)                     # SPod detection thresholds (e18_real_report.R: p)
THIN <- c(sim = 10L, spod = 30L)                    # saved theta draws: every 10th (sim, n = 500) / 30th (SPod, = E-18's 666 of 20,000)
THIN_E18 <- 30L                                     # E-18's ESS basis (every 30th retained sweep), for comparison with the published ESS
GN_B0 <- 1e-2

# ---- Library (parity_check.R and spod_probe.R evaluate this file up to "# ---- Main") -----------------------------------------------------
air_tm <- new.env()                                                            # pass-through timers (instrument_H)
air_load_H <- function(code) {                                                 # exactly as harness_run.R
  sdir <- file.path(code, "method", "individual"); sfile <- file.path(sdir, "Individual_Sampler_PMALA_Augmented_h.R")
  lines <- readLines(sfile); main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
  old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
  options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); load_prox_cpp(file.path(sdir, "prox_admm_metric.cpp")); setwd(old)
  kern <- readLines(file.path(sdir, "prox_admm_metric.cpp")); stopifnot(any(grepl("E-T21 H01", kern, fixed = TRUE)))   # the H01-patched kernel
  stopifnot(identical(eval(formals(gibbs_pmala_aug)$order), 2L))
  source(file.path(code, "engineering", "E_T21_Harness", "harness_priors.R"))   # harness_priors, ell_n, LAMBDA_MULT, QGRID (globalenv)
  list(kernel_md5 = unname(tools::md5sum(file.path(sdir, "prox_admm_metric.cpp"))), sampler_md5 = unname(tools::md5sum(sfile)),
       priors_md5 = unname(tools::md5sum(file.path(code, "engineering", "E_T21_Harness", "harness_priors.R"))))
}
instrument_H <- function() {                                                   # timers only: same arguments, same values, no RNG
  stopifnot(!isTRUE(air_tm$installed))
  o_pf <- pilot_fit; o_pm <- pmala_step; o_lb <- line_basis
  assign("pilot_fit", function(...) { air_tm$pilot_start <- proc.time()[["elapsed"]]; r <- o_pf(...)
    air_tm$pilot_end <- proc.time()[["elapsed"]]; r }, envir = globalenv())
  assign("pmala_step", function(...) { if (is.null(air_tm$first_pmala)) air_tm$first_pmala <- proc.time()[["elapsed"]]; o_pm(...) },
    envir = globalenv())
  assign("line_basis", function(n, order, q) { t1 <- proc.time()[["elapsed"]]; r <- o_lb(n, order, q)
    air_tm$lb <- rbind(air_tm$lb, data.frame(q = q, start = t1, end = proc.time()[["elapsed"]])); r }, envir = globalenv())
  air_tm$installed <- TRUE; invisible(TRUE)
}
air_prior_args <- function(prior, n, order) {
  if (identical(prior, "GN")) return(list(hyper = "fixed", a0 = n, b0 = GN_B0))
  stopifnot(prior %in% names(harness_priors)); pr <- harness_priors[[prior]]
  stopifnot(pr$sigma == "learned", pr$rough == "none")                         # the air runs learn sigma and use no roughness move
  pr$args(n, order)
}
air_chain_seed <- function(data, seed, tau, chain) {                           # paired across priors (P2 and GN share it)
  tc <- match(round(tau, 2), c(.01, .05, .10)); stopifnot(!is.na(tc), chain >= 0L, chain < length(LAMBDA_MULT))
  if (data == "sim") 50001L + 1000L * as.integer(seed) + 7L * tc + 100000L * as.integer(chain)
  else if (data == "spod") 70001L + 7L * tc + 100000L * as.integer(chain) else stop("unknown data ", data)
}
air_sha <- function(path) {                                                    # = e18_sha, also on Windows: Git's sha256sum prefixes "\"
  res <- system2("sha256sum", shQuote(gsub("\\\\", "/", path)), stdout = TRUE)  # to the line when the path holds backslashes
  stopifnot(length(res) == 1L, is.null(attr(res, "status"))); substr(sub("^\\\\", "", res), 1L, 64L)
}
air_e18 <- function(code) {                                                    # the E-18 helpers, read-only (e18_sha replaced by air_sha)
  env <- new.env(parent = globalenv()); sys.source(file.path(code, "engineering", "E18_Air_Refit", "e18_common.R"), envir = env)
  env$e18_sha <- air_sha; env
}
air_sim_data <- function(code, seed, tau, E = air_e18(code)) {                 # as e18_run.R (stage "sim"): sealed archive + audited truth
  offset <- E$e18_checked_offset(E$e18_table2_offsets(code)[match(tau, E$e18_taus)], qnorm(tau))
  d <- E$e18_table2_archive(code)$data[[seed]]; stopifnot(all(lengths(d[c("y", "theta", "s")]) == 500L))
  truth <- d$theta + offset
  audit <- read.csv(file.path(code, "engineering", "E18_Air_Refit", "table2_data_sha256.csv"))
  shas <- c(y = E$e18_vector_sha(d$y), baseline = E$e18_vector_sha(d$theta), truth = E$e18_vector_sha(truth))
  stopifnot(identical(unname(shas["y"]), audit$y_sha256[seed]), identical(unname(shas["baseline"]), audit$baseline_sha256[seed]),
            identical(unname(shas["truth"]), audit[[sprintf("q%02d_sha256", round(100 * tau))]][seed]))
  list(y = d$y, truth = truth, signal = d$s, shas = shas, E = E)
}
SPOD_BLOCK_MEAN_SHA <- "46964e503f01a11bc9a54a18abce6ed1e09bd708f67b96d615963c356dfec91b"   # PC prep 12-07 (R 4.6.1)
air_spod_data <- function(code, E = air_e18(code)) {                           # e18_prepare_spod.R, run in-process into a temp file
  f <- tempfile(fileext = ".rds"); old <- setwd(code); on.exit(setwd(old), add = TRUE)
  env <- new.env(parent = globalenv()); env$commandArgs <- function(...) f; env$e18_sha <- air_sha
  utils::capture.output(sys.source(file.path("engineering", "E18_Air_Refit", "e18_prepare_spod.R"), envir = env))
  d <- readRDS(f); unlink(f)
  stopifnot(length(d$standardized) == 8640L, all(is.finite(d$standardized)))
  bm_sha <- E$e18_vector_sha(d$block_mean)
  if (!is.na(SPOD_BLOCK_MEAN_SHA)) stopifnot(identical(bm_sha, SPOD_BLOCK_MEAN_SHA))
  d$block_mean_sha <- bm_sha; d$standardized_sha <- E$e18_vector_sha(d$standardized); d
}
air_fit <- function(y, tau, prior, chain, iter, burn, chain_seed, line_c = 1.1) {          # THE sampler call: harness_run.R's base_args, sigma learned
  n <- length(y); order <- 2L; ell <- ell_n(n, order); lam0 <- LAMBDA_MULT[chain + 1L] * ell
  pargs <- air_prior_args(prior, n, order)
  if (isTRUE(air_tm$installed)) air_tm$lb <- NULL
  heap_mb <- function() sum(gc()[, 6L])                                        # "max used" (Mb) since the last reset: R heap incl. LAPACK work
  gc(reset = TRUE); t_eig <- proc.time()[["elapsed"]]; invisible(line_basis(n, order, 40L))   # cache H's basis (eigen of D'D)
  t_eig <- proc.time()[["elapsed"]] - t_eig; heap_eig <- heap_mb()
  gc(reset = TRUE)
  RNGkind("Mersenne-Twister", "Inversion", "Rejection"); set.seed(chain_seed)
  base_args <- list(y, tau, order = order, a_sigma = .1, b_sigma = .1, gibbs_iter = as.integer(iter), gibbs_burn = as.integer(burn),
    delta_init = delta_init, lambda_init = lam0, adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa,
    delta_bounds = delta_bounds, control = tf_control, metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter, mh = mh_correct,
    adapt = TRUE, init = theta_init, warm = 200L, gamma_warm = gamma_warm, prior_scale = "none", cmap = FALSE, kappa = kappa_metric,
    adapt_all = FALSE, K = K_theta, asis = TRUE, tol = admm_tol, asis_q = "fixed", block = 0L, block_mode = block_mode, verbose = FALSE,
    metric_sqrt = TRUE, line_q = 40L, line_c = line_c, sigma_fixed = NULL, rough = "none")
  air_tm$first_pmala <- NULL
  t0 <- proc.time()[["elapsed"]]
  fit <- tryCatch(do.call(gibbs_pmala_aug, c(base_args, pargs)), error = function(e) e)
  t1 <- proc.time()[["elapsed"]]
  tm <- list(eigen_seconds = t_eig, call_seconds = t1 - t0, r_heap_max_mb_eigen = heap_eig, r_heap_max_mb = heap_mb())
  if (!inherits(fit, "error") && isTRUE(air_tm$installed)) {
    loop_start <- t1 - fit$seconds; lb <- air_tm$lb; lb_in <- lb[lb$start >= t0, , drop = FALSE]
    burn_end <- if (nrow(lb_in) >= 2L) lb_in$start[2L] else NA_real_              # H rebuilds the basis at sweep == burn (frozen n_dir)
    lb_burn <- if (nrow(lb_in) >= 2L) lb_in$end[2L] - lb_in$start[2L] else NA_real_
    tm <- c(tm, list(setup_seconds = loop_start - t0, pilot_seconds = air_tm$pilot_end - air_tm$pilot_start,
      warm_seconds = air_tm$first_pmala - loop_start, burn_seconds = burn_end - air_tm$first_pmala,
      sample_seconds = t1 - burn_end - lb_burn, basis_rebuild_seconds = lb_burn,
      burn_s_per_sweep = (burn_end - air_tm$first_pmala) / (burn - 200L), sample_s_per_sweep = (t1 - burn_end - lb_burn) / (iter - burn)))
  }
  list(fit = fit, timing = tm, lambda_start = lam0, ell = ell, prior_args = pargs, chain_seed = chain_seed)
}
peak_rss_mb <- function() {                                                    # OS peak resident set of this R process
  if (file.exists("/proc/self/status")) {
    v <- grep("^VmHWM:", readLines("/proc/self/status"), value = TRUE); return(as.numeric(gsub("[^0-9]", "", v)) / 1024)
  }
  if (.Platform$OS.type == "windows") {
    o <- tryCatch(suppressWarnings(system2("powershell", c("-NoProfile", "-Command",
      sprintf("(Get-Process -Id %d).PeakWorkingSet64", Sys.getpid())), stdout = TRUE)), error = function(e) NA)
    return(as.numeric(o[1L]) / 2^20)
  }
  NA_real_
}
esz <- function(v) if (length(v) > 3L && length(unique(v)) > 1L) as.numeric(coda::effectiveSize(v)) else NA_real_
air_summarise <- function(run, y, tau, data, iter, burn) {                     # everything but the full draws
  fit <- run$fit; th <- fit$theta; n <- ncol(th); keep <- nrow(th); post <- seq.int(burn + 1L, iter); ell <- run$ell
  lam <- fit$lambda[post]; sg <- fit$sigma[post]; U <- fit$SD[post]
  est <- colMeans(th); qg <- apply(th, 2L, quantile, probs = QGRID, names = FALSE, type = 7L)
  qi <- function(p) which.min(abs(QGRID - p)); med <- qg[qi(.5), ]; lo <- qg[qi(.025), ]; hi <- qg[qi(.975), ]
  thin <- THIN[[data]]; theta_thin <- th[seq.int(thin, keep, by = thin), , drop = FALSE]
  t30 <- th[seq.int(THIN_E18, keep, by = THIN_E18), , drop = FALSE]
  ess_t30 <- as.numeric(coda::effectiveSize(t30))
  ess_full <- if (data == "sim") as.numeric(coda::effectiveSize(th)) else NULL  # n = 8640: the E-18 thinned basis only (cost)
  ll <- vapply(seq_len(keep), function(i) { u <- y - th[i, ]; -sum(u * (tau - (u < 0))) / sg[i] - n * log(sg[i]) }, 0)
  tix <- unique(as.integer(round(seq(1, n, length.out = 41))))
  w0 <- max(200L, fit$lambda_hold_until); burn_w <- seq.int(w0 + (burn - w0) %/% 2L + 1L, burn)
  list(est = est, median = med, lo = lo, hi = hi, qgrid = qg, qgrid_probs = QGRID, theta_thin = theta_thin, thin = thin,
    theta_idx = tix, theta_trace = th[seq.int(1L, keep, by = 10L), tix, drop = FALSE],
    ess_theta_t30 = ess_t30, ess_theta_t30_med = median(ess_t30), ess_theta_t30_p05 = unname(quantile(ess_t30, .05)),
    ess_theta_full = ess_full, ess_theta_full_med = if (!is.null(ess_full)) median(ess_full) else NA_real_,
    ess_theta_full_p05 = if (!is.null(ess_full)) unname(quantile(ess_full, .05)) else NA_real_,
    lambda_post = lam, sigma_post = sg, U_post = U, loglik_post = ll,
    lambda_burn = fit$lambda[seq.int(1L, burn, by = 10L)], sigma_burn = fit$sigma[seq.int(1L, burn, by = 10L)],
    ess_log_lambda = esz(log(lam)), ess_lambda = esz(lam), ess_sigma = esz(sg), ess_U = esz(U), ess_loglik = esz(ll),
    lambda_median = median(lam), lambda_q = quantile(lam, c(.05, .5, .95), names = FALSE), sigma_median = median(sg),
    lambda_median_over_ell = median(lam) / ell, burn_ratio = median(fit$lambda[burn_w]) / median(lam),
    share_below_1.01ell = mean(lam < 1.01 * ell), share_below_1.5ell = mean(lam < 1.5 * ell), min_lambda_over_ell = min(lam) / ell,
    floor_share = mean(lam < 1.01 * ell),                                       # the "floor share": retained lambda within 1% of ell_n
    line_q = fit$line_q, line_q_burn = fit$line_q_burn, line_lambda_tilde = fit$line_lambda_tilde, line_sigma_tilde = fit$line_sigma_tilde,
    line_lambda_tilde_over_ell = fit$line_lambda_tilde / ell,
    acc_post = fit$acc_post, delta_final = fit$delta_final, lambda_acc = fit$lambda_acc, n_sigma_guard = fit$n_sigma_guard,
    n_sigma_guard_postburn = sum(fit$sigma_guard[post]), n_ipm_fallback = fit$n_ipm_fallback,
    n_warm_ipm_unconverged = sum(fit$warm_ipm_unconverged), sigma0 = fit$sigma0, lambda_hold_until = fit$lambda_hold_until,
    lambda_stalled = all(lam == lam[1L]), theta_stalled = all(th[keep, ] == th[1L, ]),
    nonfinite = !all(is.finite(c(est, lam, sg))))
}
air_sim_metrics <- function(S, d, tau) {                                       # E-18's metrics (e18_metrics) + E-18's ESS of the squared error
  m <- d$E$e18_metrics(d$y, S$est, d$truth, d$signal, tau, S$lo, S$hi)
  t30 <- S$theta_thin[seq.int(THIN_E18 / S$thin, nrow(S$theta_thin), by = THIN_E18 / S$thin), , drop = FALSE]
  list(metrics = m, band_width = mean(S$hi - S$lo), ess_error_sq_t30 = esz(rowSums(sweep(t30, 2L, d$truth)^2)))
}
air_spod_metrics <- function(S, d) {                                           # e18_real_report.R's per-curve quantities, for this chain
  one <- function(theta_std) {
    curve <- d$center + d$scale * theta_std; res <- d$block_mean - curve; cuts <- quantile(res, QPROBS_SPOD, names = FALSE)
    list(curve = curve, fraction_below = mean(res < 0), thresholds = setNames(cuts, paste0("t", 100 * QPROBS_SPOD)),
         exceed = setNames(lapply(cuts, function(h) which(res > h)), paste0("t", 100 * QPROBS_SPOD)))
  }
  list(median_curve = one(S$median), mean_curve = one(S$est), band_lo = d$center + d$scale * S$lo, band_hi = d$center + d$scale * S$hi,
       y_iqr = IQR(d$block_mean), center = d$center, scale = d$scale)
}

# ---- Main ------------------------------------------------------------------------------------------------------------------------------------
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 4L)
code <- normalizePath(args[1], mustWork = TRUE); man <- read.csv(args[2], stringsAsFactors = FALSE); out <- args[3]; idx <- as.integer(args[4])
stopifnot(idx >= 1L, idx <= nrow(man), !anyDuplicated(man$task)); task <- as.list(man[idx, ]); dir.create(out, showWarnings = FALSE, recursive = TRUE)
f_out <- file.path(out, paste0(task$task, ".rds")); if (file.exists(f_out)) quit(status = 0L)
stopifnot(task$data %in% c("sim", "spod"), requireNamespace("coda", quietly = TRUE), task$burn > 200L, task$iter > task$burn)
t_start <- proc.time()[["elapsed"]]
md5 <- air_load_H(code); instrument_H(); t_load <- proc.time()[["elapsed"]] - t_start
E <- air_e18(code)
d <- if (task$data == "sim") air_sim_data(code, as.integer(task$seed), task$tau, E) else air_spod_data(code, E)
y <- if (task$data == "sim") d$y else d$standardized
chain_seed <- air_chain_seed(task$data, task$seed, task$tau, as.integer(task$chain))
lc <- if (is.null(task$line_c) || is.na(task$line_c)) 1.1 else as.numeric(task$line_c); stopifnot(is.finite(lc), lc > 0)
run <- air_fit(y, task$tau, task$prior, as.integer(task$chain), as.integer(task$iter), as.integer(task$burn), chain_seed, lc)
res <- c(list(task = task, prior = task$prior, line_c = lc, prior_args = run$prior_args, chain = task$chain, chain_seed = chain_seed,
  lambda_start = run$lambda_start, ell = run$ell, n = length(y), y = y, md5 = md5, load_seconds = t_load, timing = run$timing,
  host = Sys.info()[["nodename"]], R = R.version.string, blas = extSoftVersion()[["BLAS"]], la = La_version()),
  if (task$data == "sim") list(truth = d$truth, signal = d$signal, data_shas = d$shas)
  else list(block_mean = d$block_mean, center = d$center, scale = d$scale, offsets = d$offsets, imputed = d$imputed,
            block_mean_sha = d$block_mean_sha, standardized_sha = d$standardized_sha))
if (inherits(run$fit, "error")) {                                             # a failure is a result: recorded, never dropped
  res$error <- conditionMessage(run$fit)
} else {
  t_post <- proc.time()[["elapsed"]]
  S <- tryCatch({ S <- air_summarise(run, y, task$tau, task$data, as.integer(task$iter), as.integer(task$burn))
    c(S, if (task$data == "sim") air_sim_metrics(S, d, task$tau) else list(spod = air_spod_metrics(S, d))) }, error = function(e) e)
  if (inherits(S, "error")) {                                                 # never lose a long chain to a summary bug: keep the
    f <- run$fit; th <- f$theta                                               # every-30th theta draws and the scalar traces
    res <- c(res, list(error = paste("post-processing:", conditionMessage(S)), fallback = list(theta_t30 = th[seq.int(THIN_E18, nrow(th),
      by = THIN_E18), , drop = FALSE], lambda = f$lambda, sigma = f$sigma, SD = f$SD, acc = f$acc, line_q = f$line_q,
      line_lambda_tilde = f$line_lambda_tilde, line_sigma_tilde = f$line_sigma_tilde, acc_post = f$acc_post)))
  } else res <- c(res, list(error = NA_character_), S)
  res$post_seconds <- proc.time()[["elapsed"]] - t_post
}
res$total_seconds <- proc.time()[["elapsed"]] - t_start; res$peak_rss_mb <- peak_rss_mb()
saveRDS(res, paste0(f_out, ".tmp")); file.rename(paste0(f_out, ".tmp"), f_out)
tm <- res$timing
cat(sprintf("%s | %s %s tau %.2f seed %s ch %d | %s\n", task$task, task$prior, task$data, task$tau, task$seed, task$chain,
  if (!is.na(res$error)) paste("ERROR:", res$error) else sprintf(paste(
    "total %.0f s (eigen %.1f, warm %.0f, burn %.0f = %.3f s/sw, sample %.0f = %.3f s/sw) | acc %.3f | n_dir %d (burn %d) | lam~ %.4g = %.3g ell",
    "| sig~ %.4g | floor share %.3f | lam med %.4g | ESS t30 med %.1f, log-lam %.0f | peak RSS %.0f MB, R heap max %.0f MB%s"),
    res$total_seconds, tm$eigen_seconds, tm$warm_seconds, tm$burn_seconds, tm$burn_s_per_sweep, tm$sample_seconds, tm$sample_s_per_sweep,
    res$acc_post, res$line_q, res$line_q_burn, res$line_lambda_tilde, res$line_lambda_tilde_over_ell, res$line_sigma_tilde, res$floor_share,
    res$lambda_median, res$ess_theta_t30_med, res$ess_log_lambda, res$peak_rss_mb, tm$r_heap_max_mb,
    if (task$data == "sim") sprintf(" | MSE %.4g cov %.3f", res$metrics[["MSE"]], res$metrics[["coverage"]])
    else sprintf(" | frac below %.4f t95 %.1f", res$spod$median_curve$fraction_below, res$spod$median_curve$thresholds[["t95"]]))))
