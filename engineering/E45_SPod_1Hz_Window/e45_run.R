# E45 (Felipe 12-11 via HQ): the SPod S08 raw 1 Hz two-hour window (2018-06-15 13:10:00-15:10:00, n = 7,200; Brantley et al. 2020 Sec. 5.1
# used a two-hour 1 Hz subset of the same size). Sensor d only; one run per method x tau (HQ 12-11: "one run only as we have only that data set").
#   H    = ours: the E39 air path (H+P2, e39_run.R's H branch: air_fit / air_summarise of E33 air_run.R, 30k/10k, 1 chain, sigma learned,
#          line_c 1.1) with ONE change: kappa = 1e-4 (ell_n = 1e-4 n^2.5, asserted).
#   ADMM = the E39 production ADMM (cycle engine qtf_ebic_path: Brantley's exact LP via PIQP, eBIC, k = 2; config f6684a01 with R1 rescue,
#          R2 upward grid extension, A2). The production config has grids for n = 500/1000/2000 only; n = 7,200 uses the n >= 1000 grid
#          (log lambda = 1, 1.5, ..., 13; the 2000 entry) and the n-scaled df_tol, flagged admm_grid_extrapolated = TRUE (as E38 at n = 4000).
# Data (both methods identical): d_pid; the 120 missing seconds (two gaps) are filled by linear interpolation (approx; as Brantley did for
#   SPod c, and as e18_prepare_spod.R); the series is standardised with its mean and sample SD (e18_prepare_spod.R); fits are mapped back
#   to counts (center + scale * fit). The ADMM objective is 1-homogeneous in (y, theta), so its lambda is the same on either scale.
# Usage: Rscript --vanilla e45_run.R CODE DATA_CSV MANIFEST OUTDIR IDX
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 5L)
code <- normalizePath(args[1], mustWork = TRUE); csv <- normalizePath(args[2], mustWork = TRUE)
man <- read.csv(args[3], stringsAsFactors = FALSE); out <- args[4]; idx <- as.integer(args[5])
stopifnot(idx >= 1L, idx <= nrow(man), !anyDuplicated(man$task)); task <- as.list(man[idx, ]); dir.create(out, showWarnings = FALSE, recursive = TRUE)
f_out <- file.path(out, paste0(task$task, ".rds")); if (file.exists(f_out)) quit(status = 0L)
stopifnot(task$method %in% c("H", "ADMM"), any(abs(c(.01, .05, .10) - task$tau) < 1e-12))
E45_KAPPA <- if (!is.null(task$kappa)) as.numeric(task$kappa) else 1e-4   # E45b (Felipe 12-11): optional manifest column kappa; E45 default 1e-4
stopifnot(E45_KAPPA %in% c(1e-4, 1e-5), task$method == "H" || is.null(task$kappa))
# windows (E45c, Felipe 12-11): optional manifest column win; the data file sits beside DATA_CSV (the E45 file), sha256 asserted.
#   "1310-1510": the E45 2 h window (n = 7,200, 120 missing seconds, interpolated). "1320-1410": E45c, rows sec 600-3599 of the E45 file
#   (n = 3,000, 0 missing), written by e45c_subset.R; its sec column keeps the E45 numbering.
WIN <- list(`1310-1510` = list(file = "spod_s08_2018-06-15_1310-1510_1hz.csv", sha = "73279b96f9f4fdb012ae0de655d95b006dae88989364fa64fe9f14956b713239", sec = 0:7199, nmiss = 120L),
            `1320-1410` = list(file = "spod_s08_2018-06-15_1320-1410_1hz.csv", sha = "e76174e592207314eb0074cc1473c708ededc877aa6d415ef1207f1251080d82", sec = 600:3599, nmiss = 0L))
win <- if (!is.null(task$win)) as.character(task$win) else "1310-1510"; stopifnot(win %in% names(WIN)); W <- WIN[[win]]
csv <- file.path(dirname(csv), W$file); DATA_SHA256 <- W$sha
t_start <- proc.time()[["elapsed"]]
stopifnot("data csv sha256 differs from the E45 record" = identical(unname(tools::sha256sum(csv)), DATA_SHA256))
x <- read.csv(csv)
stopifnot(nrow(x) == length(W$sec), identical(x$sec, W$sec), identical(as.integer(is.na(x$d_pid)), as.integer(x$missing_d)), sum(x$missing_d) == W$nmiss)
NN <- nrow(x); TAU <- as.numeric(task$tau); obs <- x$missing_d == 0L
y_cnt <- as.numeric(x$d_pid); if (any(!obs)) y_cnt[!obs] <- approx(which(obs), y_cnt[obs], xout = which(!obs))$y
stopifnot(all(is.finite(y_cnt)))
center <- mean(y_cnt); scale <- sd(y_cnt); ys <- (y_cnt - center) / scale
res <- list(task = task, method = task$method, n = NN, tau = TAU, window = win, sec = x$sec, data_sha256 = DATA_SHA256, observed = obs, y_counts = y_cnt,
            center = center, scale = scale, host = Sys.info()[["nodename"]], slurm_job = Sys.getenv("SLURM_JOB_ID"),
            cpu_model = tryCatch(sub("^[^:]*:[[:space:]]*", "", grep("^model name", readLines("/proc/cpuinfo"), value = TRUE)[1]), error = function(e) NA_character_),
            R = R.version.string, snapshot = readLines(file.path(code, "SNAPSHOT"))[1])
e31 <- file.path(code, "engineering", "E31_Engines")

if (task$method == "H") {
  ar <- file.path(code, "engineering", "E33_Air_Sampler", "air_run.R"); lines <- readLines(ar); main_at <- grep("^# ---- Main", lines)
  stopifnot(length(main_at) == 1L); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
  md5 <- air_load_H(code); instrument_H(); t_load <- proc.time()[["elapsed"]] - t_start
  assign("KAPPA", E45_KAPPA, envir = globalenv())
  # loading H overwrites the globals n, tau, seed, order (E37 bug, memory "H load clobbers globals"): restore and pass tau explicitly
  n <- NN; tau <- TAU; seed <- 0L; order <- 2L
  stopifnot(isTRUE(all.equal(ell_n(NN, 2L), E45_KAPPA * NN^2.5)), isTRUE(all.equal(air_prior_args("P2", NN, 2L)$floor_kappa, E45_KAPPA)))
  chain_seed <- air_chain_seed("spod", 0L, TAU, 0L)                            # E33's SPod formula, chain 0
  run <- air_fit(ys, TAU, "P2", 0L, 30000L, 10000L, chain_seed, 1.1)
  stopifnot("fit's ell_n is not kappa n^2.5" = isTRUE(all.equal(run$ell, E45_KAPPA * NN^2.5)))
  res <- c(res, list(kappa = E45_KAPPA, chain_seed = chain_seed, ell = run$ell, lambda_start = run$lambda_start, prior_args = run$prior_args,
                     md5 = md5, load_seconds = t_load, timing = run$timing, fit_seconds = run$timing$call_seconds))
  if (inherits(run$fit, "error")) res$error <- conditionMessage(run$fit) else {
    S <- tryCatch(air_summarise(run, ys, TAU, "spod", 30000L, 10000L), error = function(e) e)
    if (inherits(S, "error")) res$error <- paste("post-processing:", conditionMessage(S)) else {
      cnt <- function(v) center + scale * v
      keepS <- c("ess_theta_t30_med", "ess_theta_t30_p05", "ess_log_lambda", "ess_lambda", "ess_sigma", "lambda_median", "sigma_median",
                 "lambda_median_over_ell", "burn_ratio", "share_below_1.01ell", "share_below_1.5ell", "min_lambda_over_ell", "floor_share",
                 "line_q", "acc_post", "delta_final", "lambda_acc", "n_sigma_guard", "n_sigma_guard_postburn", "n_ipm_fallback",
                 "n_warm_ipm_unconverged", "lambda_hold_until", "lambda_stalled", "theta_stalled", "nonfinite")
      res <- c(res, list(error = NA_character_, est = cnt(S$est), median = cnt(S$median), lo = cnt(S$lo), hi = cnt(S$hi),
                         lambda_post = S$lambda_post, sigma_post = S$sigma_post, lambda_burn = S$lambda_burn,
                         lambda_q95 = quantile(S$lambda_post, c(.025, .5, .975), names = FALSE), theta_trace = S$theta_trace, theta_idx = S$theta_idx),
               S[keepS])
    }
  }
} else {
  source(file.path(e31, "config_cycle.R")); source(file.path(e31, "common_cycle.R")); validate_config(cfg, production = TRUE)
  source(file.path(e31, "qtf_lp_ebic_cycle.R")); stopifnot(requireNamespace("piqp", quietly = TRUE))
  cfg2 <- cfg; cfg2$admm$lambda_log_grid_by_n[[as.character(NN)]] <- cfg$admm$lambda_log_grid_by_n[["2000"]]
  p <- admm_effective_params(cfg2, NN)
  stopifnot(isTRUE(p$rescue_scale_cost), identical(p$piqp_rescue_max_iter, 50000L), isTRUE(p$grid_extend),
            isTRUE(all.equal(p$lambda_log_grid, seq(1, 13, by = 0.5))))
  t0 <- proc.time()[["elapsed"]]; f <- tryCatch(qtf_ebic_path(ys, TAU, cfg$order, p), error = function(e) e); secs <- proc.time()[["elapsed"]] - t0
  res <- c(res, list(fit_seconds = secs, admm_log_grid = p$lambda_log_grid, admm_grid_extrapolated = TRUE, admm_df_tol = p$df_tol))
  if (inherits(f, "error")) res$error <- conditionMessage(f)
  else if (isTRUE(f$discarded)) { res$error <- "discarded"; res$admm <- f[setdiff(names(f), "est")] }
  else res <- c(res, list(error = NA_character_, est = center + scale * f$est, admm = f[setdiff(names(f), "est")]))
}
res$total_seconds <- proc.time()[["elapsed"]] - t_start
saveRDS(res, paste0(f_out, ".tmp")); file.rename(paste0(f_out, ".tmp"), f_out)
cat(sprintf("%s | %s tau %.2f | %s | total %.0f s\n", task$task, task$method, TAU,
  if (!is.na(res$error)) paste("ERROR:", res$error) else if (task$method == "H")
    sprintf("acc %.3f lam med %.4g [%.4g, %.4g] lam/ell %.3g floor %.3f ESS loglam %.0f sigma guard %d", res$acc_post, res$lambda_q95[2],
            res$lambda_q95[1], res$lambda_q95[3], res$lambda_median_over_ell, res$floor_share, res$ess_log_lambda, as.integer(res$n_sigma_guard))
  else sprintf("log lambda %.2f df %d failed pts %d ext up %d stop %s", log(res$admm$lambda), as.integer(res$admm$df_selected),
               as.integer(res$admm$n_failed_points), as.integer(res$admm$grid_ext$steps_up), res$admm$grid_ext$stop), res$total_seconds))
