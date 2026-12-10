# E35b air kappa sweep (Felipe 12-10 via HQ): e35_run.R with ONE change, a per-task floor constant kappa (manifest column `kappa`) for H + P2.
# H, harness_priors.R and the E33/E35 files are untouched: harness_priors.R reads the global KAPPA at call time (ell_n() and P2's
# floor_kappa), so this runner sets KAPPA in globalenv right after loading H and asserts ell_n(n) = kappa n^(5/2). Only method "H".
# Derived from E35 e35_run.R (547b812c). Original header follows.
# E35 air quick look (Felipe 12-10 via HQ): one fit of ONE method on one air task per call. Not production.
# Usage:  Rscript --vanilla e35_run.R CODE MANIFEST OUT INDEX
#   CODE     = run snapshot code/ built by e35_stage.sh (from committed git blobs)
#   MANIFEST = CSV, one row per task: task,method,data,n,prior,tau,seed,chain,iter,burn,line_c
#              method "H"    = the frozen individual sampler H through E33's air_run.R library (sourced, NOT copied: everything above
#                              "# ---- Main" of the committed air_run.R is evaluated as parity_check.R does), prior P2, 1 chain
#                     "ADMM" = Brantley et al. (2020) QTF, k = 2, lambda by eBIC: the cycle's production engine (E31 qtf_lp_ebic_cycle.R,
#                              qtf_ebic_path, PIQP), its production config (config_cycle.R cfg$admm, admm_effective_params(cfg, n))
#              data   "sim"    = the sealed E-18 Table 2 archive, data seed `seed`, n = 500 only (air_run.R's air_sim_data)
#                     "simgen" = simulate_air(seed, n) (experiments/air_simulation/drivers/individual_air_sim.R, extracted by
#                                e18_air_generator); truth = baseline + the sealed 0.25 qnorm(tau) offset of table2_offsets.csv
#   INDEX    = 1-based row of the manifest (= SLURM_ARRAY_TASK_ID)
# For method H the main block below is air_run.R's main block with the "simgen" data mode added; the sampler call (air_fit), the chain seed
# (air_chain_seed with data "sim"), the summary (air_summarise) and the metrics (air_sim_metrics) are air_run.R's own functions.
# Output kept small (NOTS $HOME): the theta draws (theta_thin, theta_trace, qgrid) are dropped before saving unless E35_KEEP_DRAWS=1
# (used only by the PC parity check against air_run.R). For data "sim" the task also records whether simulate_air(seed, 500) reproduces the
# archive (computed AFTER the fit; the fit sets its own RNG state, so this cannot change the draws).

# ---- Library ---------------------------------------------------------------------------------------------------------------------------------
e35_load_air_lib <- function(code) {                                           # air_run.R above "# ---- Main" (functions and constants only)
  ar <- file.path(code, "engineering", "E33_Air_Sampler", "air_run.R"); lines <- readLines(ar)
  main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
  eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
  unname(tools::md5sum(ar))
}
e35_offset <- function(E, code, tau) E$e18_checked_offset(E$e18_table2_offsets(code)[match(tau, E$e18_taus)], qnorm(tau))
e35_simgen_data <- function(code, seed, n, tau, E) {                           # simulate_air(seed, n) + the sealed quantile offset
  gen <- E$e18_air_generator(code); g <- gen(seed, n); stopifnot(length(g$y) == n, all(is.finite(g$y)))
  truth <- g$theta + e35_offset(E, code, tau)
  list(y = g$y, truth = truth, signal = g$s, E = E, spline_df = g$df, n_peaks = nrow(g$peaks),
       shas = c(y = E$e18_vector_sha(g$y), baseline = E$e18_vector_sha(g$theta), truth = E$e18_vector_sha(truth)))
}
e35_gen_check <- function(code, seed, E) {                                     # does simulate_air(seed, 500) reproduce archive seed `seed`?
  a <- E$e18_table2_archive(code)$data[[seed]]; g <- E$e18_air_generator(code)(seed, 500L)
  c(y_identical = identical(g$y, a$y), baseline_identical = identical(g$theta, a$theta), signal_identical = identical(g$s, a$s),
    y_maxabs = max(abs(g$y - a$y)), baseline_maxabs = max(abs(g$theta - a$theta)), signal_maxabs = max(abs(g$s - a$s)))
}
DROP_DRAWS <- c("theta_thin", "theta_trace", "qgrid")

# ---- Main ------------------------------------------------------------------------------------------------------------------------------------
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 4L)
code <- normalizePath(args[1], mustWork = TRUE); man <- read.csv(args[2], stringsAsFactors = FALSE); out <- args[3]; idx <- as.integer(args[4])
stopifnot(idx >= 1L, idx <= nrow(man), !anyDuplicated(man$task)); task <- as.list(man[idx, ]); dir.create(out, showWarnings = FALSE, recursive = TRUE)
f_out <- file.path(out, paste0(task$task, ".rds")); if (file.exists(f_out)) quit(status = 0L)
stopifnot(task$method == "H", task$method %in% c("H", "ADMM"), task$data %in% c("sim", "simgen"), task$data != "sim" || task$n == 500L,
          requireNamespace("coda", quietly = TRUE))
keep_draws <- identical(Sys.getenv("E35_KEEP_DRAWS"), "1")
t_start <- proc.time()[["elapsed"]]
air_md5 <- e35_load_air_lib(code)
E <- air_e18(code); seed <- as.integer(task$seed); n <- as.integer(task$n)
d <- if (task$data == "sim") air_sim_data(code, seed, task$tau, E) else e35_simgen_data(code, seed, n, task$tau, E)
y <- d$y; stopifnot(length(y) == n)
res <- list(task = task, method = task$method, n = n, y = y, truth = d$truth, signal = d$signal, data_shas = d$shas,
            spline_df = d$spline_df, n_peaks = d$n_peaks, air_run_md5 = air_md5,
            host = Sys.info()[["nodename"]], R = R.version.string, blas = extSoftVersion()[["BLAS"]], la = La_version())

if (task$method == "H") {
  stopifnot(identical(task$prior, "P2"), task$burn > 200L, task$iter > task$burn)
  md5 <- air_load_H(code); instrument_H(); t_load <- proc.time()[["elapsed"]] - t_start
  kap <- as.numeric(task$kappa); stopifnot(length(kap) == 1L, is.finite(kap), kap > 0)       # E35b: the only change
  assign("KAPPA", kap, envir = globalenv()); n <- as.integer(task$n)           # (loading H also resets the global n: restore it)
  stopifnot(isTRUE(all.equal(ell_n(n, 2L), kap * n^2.5)), isTRUE(all.equal(air_prior_args(task$prior, n, 2L)$floor_kappa, kap)))
  chain_seed <- air_chain_seed("sim", seed, task$tau, as.integer(task$chain))  # simgen: the same formula as the archive (n differs)
  lc <- if (is.null(task$line_c) || is.na(task$line_c)) 1.1 else as.numeric(task$line_c); stopifnot(is.finite(lc), lc > 0)
  run <- air_fit(y, task$tau, task$prior, as.integer(task$chain), as.integer(task$iter), as.integer(task$burn), chain_seed, lc)
  res <- c(res, list(kappa = kap, prior = task$prior, line_c = lc, prior_args = run$prior_args, chain = task$chain, chain_seed = chain_seed,
    lambda_start = run$lambda_start, ell = run$ell, md5 = md5, load_seconds = t_load, timing = run$timing))
  if (inherits(run$fit, "error")) {                                            # a failure is a result: recorded, never dropped
    res$error <- conditionMessage(run$fit)
  } else {
    t_post <- proc.time()[["elapsed"]]
    S <- tryCatch({ S <- air_summarise(run, y, task$tau, "sim", as.integer(task$iter), as.integer(task$burn))
      c(S, air_sim_metrics(S, d, task$tau)) }, error = function(e) e)
    if (inherits(S, "error")) {
      res$error <- paste("post-processing:", conditionMessage(S))
      f <- run$fit; res$fallback <- list(lambda = f$lambda, sigma = f$sigma, acc_post = f$acc_post, est = colMeans(f$theta),
                                         mse = mean((colMeans(f$theta) - d$truth)^2))
    } else {
      if (!keep_draws) S[DROP_DRAWS] <- NULL
      res <- c(res, list(error = NA_character_), S)
    }
    res$post_seconds <- proc.time()[["elapsed"]] - t_post
  }
} else {                                                                       # ADMM: the cycle's production engine on this y
  stopifnot(!nzchar(Sys.getenv("E31_CFG_OVERLAY")), requireNamespace("piqp", quietly = TRUE))
  e31 <- file.path(code, "engineering", "E31_Engines")
  source(file.path(e31, "config_cycle.R")); source(file.path(e31, "qtf_lp_ebic_cycle.R"))
  validate_config(cfg, production = TRUE)                                     # the production ADMM spec (grid by n, df_tol, solver caps)
  p <- admm_effective_params(cfg, n)
  t0 <- proc.time()[["elapsed"]]
  f <- tryCatch(qtf_ebic_path(y, task$tau, cfg$order, p), error = function(e) e)
  secs <- proc.time()[["elapsed"]] - t0
  res <- c(res, list(admm_settings = p, admm_md5 = unname(tools::md5sum(file.path(e31, c("config_cycle.R", "qtf_lp_ebic_cycle.R")))),
                     fit_seconds = secs, piqp = as.character(utils::packageVersion("piqp"))))
  if (inherits(f, "error")) res$error <- conditionMessage(f)
  else if (isTRUE(f$discarded)) { res$error <- "discarded"; res$admm <- f }
  else {
    res$error <- NA_character_; res$est <- f$est
    res$admm <- f[setdiff(names(f), "est")]
    res$metrics <- E$e18_metrics(y, f$est, d$truth, d$signal, task$tau)
  }
}
if (task$data == "sim") res$gen_check <- e35_gen_check(code, seed, E)
res$total_seconds <- proc.time()[["elapsed"]] - t_start; res$peak_rss_mb <- peak_rss_mb()
saveRDS(res, paste0(f_out, ".tmp")); file.rename(paste0(f_out, ".tmp"), f_out)
mse <- if (!is.null(res$metrics)) res$metrics[["MSE"]] else NA_real_
cat(sprintf("%s | %s %s n %d tau %.2f seed %d | %s\n", task$task, task$method, task$data, n, task$tau, seed,
  if (!is.na(res$error)) paste("ERROR:", res$error)
  else if (task$method == "H") sprintf(paste("MSE %.4g | total %.0f s (sample %.3f s/sw) | acc %.3f | lam med %.4g = %.3g ell | floor share %.3f",
    "| ESS theta full med %.0f, t30 med %.1f, log-lam %.0f | n_dir %d | peak RSS %.0f MB"), mse, res$total_seconds,
    res$timing$sample_s_per_sweep, res$acc_post, res$lambda_median, res$lambda_median_over_ell, res$floor_share, res$ess_theta_full_med,
    res$ess_theta_t30_med, res$ess_log_lambda, res$line_q, res$peak_rss_mb)
  else sprintf("MSE %.4g | fit %.0f s | lambda %.4g (k %d of %d, boundary %s, top df>0 %s) | df %d | failed points %d | peak RSS %.0f MB",
    mse, res$fit_seconds, res$admm$lambda, res$admm$selected, nrow(res$admm$path), res$admm$boundary, res$admm$at_grid_top_df_pos,
    res$admm$df_selected, res$admm$n_failed_points, res$peak_rss_mb)))
if (!is.null(res$gen_check)) cat("gen_check (simulate_air(seed, 500) vs archive):", paste(names(res$gen_check), signif(res$gen_check, 4),
  sep = "=", collapse = " "), "\n")
