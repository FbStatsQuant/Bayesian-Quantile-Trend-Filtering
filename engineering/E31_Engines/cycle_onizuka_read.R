# Reader for the Onizuka cycle (and the pilot): per-cell summary of MSE against the true quantile curve, coverage, MCIW, ESS, runtime and the
# w^2 floor share, plus the failure count. Reads the task results of a run folder; for NOTS or the PC. NOT YET RUN. Usage:
#   Rscript --vanilla cycle_onizuka_read.R RUN_ROOT OUTDIR [INDICES_FILE]
#   RUN_ROOT     = the run folder (holds code/ and tasks/); the config is code/E31_Engines/config_cycle.R (with E31_CFG_OVERLAY exported
#                  if the run used an overlay: the saved configs must equal it)
#   OUTDIR       = created
#   INDICES_FILE = optional: the global task indices to read (the pilot: cycle_pilot_indices.txt). Default: all 18,000 Onizuka tasks.
# Every task is verified with its output hashes (read_task_result), must carry the task's own row and the config, a finite estimate, and the same
# data (y and truth) as the other Onizuka variant on the same replication. A task that fails any of this is counted in the failure columns,
# listed in failures.csv, and its index is written to retry_indices.txt (feed cycle_retry.slurm; at most 500 per submission).
# Outputs: cell_summary.csv (one row per method x baseline x noise x n x tau, a few hundred rows, far below 5 MB), per_task.csv.gz,
# failures.csv, retry_indices.txt, aggregate_report.txt (by method, baseline, n, x_mode: seconds per sweep, w^2 floor share, ESS).
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) %in% 2:3)
run_root <- normalizePath(args[1], mustWork = TRUE); outdir <- args[2]; dir.create(outdir, showWarnings = FALSE, recursive = TRUE)
code_root <- file.path(run_root, "code")
source(file.path(code_root, "E31_Engines", "config_cycle.R")); source(file.path(code_root, "E31_Engines", "common_cycle.R"))
# E32 / HQ ruling 12-07 (config enforcement): production tables refuse any overlay and require the sealed production config file.
if (nzchar(Sys.getenv("E31_CFG_OVERLAY"))) stop("refused: E31_CFG_OVERLAY is set; the reader uses the production config only (HQ 12-07)")
PRODUCTION_CONFIG_SHA256 <- "f6684a01e70e79f72cca49c8bbda77e5579c3e136d5636f09ace0c8c95c42bc9"   # config_cycle.R with the E42 ADMM fix (HQ 12-11); was d108d297... (pinned engine), both cycle runs restaged
cfg_file_sha <- unname(tools::sha256sum(file.path(code_root, "E31_Engines", "config_cycle.R")))
if (!identical(cfg_file_sha, PRODUCTION_CONFIG_SHA256)) stop(sprintf("refused: config_cycle.R sha256 %s is not the production config %s", cfg_file_sha, PRODUCTION_CONFIG_SHA256))
validate_config(cfg, production = TRUE)
cat(sprintf("production config verified (sha256 %s), no overlay
", substr(cfg_file_sha, 1, 16)))
grid <- task_grid(cfg); grid <- grid[grid$method %in% c("onizuka_lap", "onizuka_hs"), ]
if (length(args) == 3L) {
  idx <- as.integer(readLines(args[3])); stopifnot(!anyNA(idx), all(idx %in% grid$index)); grid <- grid[grid$index %in% idx, ]
}
fval <- function(v) if (is.null(v)) NA_real_ else as.numeric(v)[1]
y_ref <- list(); tr_ref <- list(); rows <- vector("list", nrow(grid)); fail <- character(nrow(grid))
for (i in seq_len(nrow(grid))) {
  row <- grid[i, , drop = FALSE]
  rows[i] <- list(tryCatch({   # rows[i] <- list(NULL) keeps the slot; rows[[i]] <- NULL would delete it
    x <- read_task_result(task_root_of(run_root, row))
    stopifnot(isTRUE(all.equal(x$task, row, check.attributes = FALSE)), identical(x$config, cfg), !isTRUE(x$discarded), nrow(x$est) == row$n, all(is.finite(x$est)), !is.null(x$lo))
    mse <- mean((x$est - x$truth)^2); stopifnot(isTRUE(all.equal(unname(mse), unname(x$MSE), tolerance = 1e-12)))
    cov <- mean(x$truth >= x$lo & x$truth <= x$hi); ciw <- mean(x$hi - x$lo)
    stopifnot(isTRUE(all.equal(cov, unname(x$coverage), tolerance = 1e-12)), isTRUE(all.equal(ciw, unname(x$MCIW), tolerance = 1e-12)))
    dkey <- paste(row$baseline, row$noise, row$n, row$seed, sep = "|"); tkey <- paste(dkey, row$tau, sep = "|")
    if (is.null(y_ref[[dkey]])) y_ref[[dkey]] <- x$y else stopifnot(identical(y_ref[[dkey]], x$y))
    if (is.null(tr_ref[[tkey]])) tr_ref[[tkey]] <- x$truth else stopifnot(identical(tr_ref[[tkey]], x$truth))
    d <- x$diag
    data.frame(index = row$index, method = row$method, baseline = row$baseline, noise = row$noise, n = row$n, tau = row$tau, seed = row$seed,
      MSE = mse, coverage = cov, MCIW = ciw, ess_min = min(d$ess), ess_median = stats::median(d$ess), sigma2_ess = fval(d$sigma2_ess),
      seconds = x$seconds, s_per_sweep = x$seconds / cfg$mcmc_iter, w2_floor_mean = fval(d$w_floor_mean), w2_floor_max = fval(d$w_floor_max),
      w2_ceil_mean = fval(d$w_ceil_mean), tau2_floor = fval(d$tau2_floor_share), tau2_ceil = fval(d$tau2_ceil_share),
      impl = as.character(d$impl), x_mode = as.character(d$X), aux_shape = fval(d$aux_shape), stringsAsFactors = FALSE)
  }, error = function(e) { fail[i] <<- conditionMessage(e); NULL }))
  if (i %% 1000L == 0L) cat("READ", i, "of", nrow(grid), utc(), "\n")
}
ok <- !vapply(rows, is.null, logical(1)); per <- do.call(rbind, rows[ok])
failures <- data.frame(index = grid$index[!ok], method = grid$method[!ok], baseline = grid$baseline[!ok], noise = grid$noise[!ok], n = grid$n[!ok],
                       tau = grid$tau[!ok], seed = grid$seed[!ok], problem = fail[!ok], stringsAsFactors = FALSE)
write.csv(failures, file.path(outdir, "failures.csv"), row.names = FALSE)
writeLines(as.character(failures$index), file.path(outdir, "retry_indices.txt"))
nz <- function(f, v) if (length(v) && any(!is.na(v))) f(v[!is.na(v)]) else NA_real_
se <- function(v) if (length(v) > 1L) sd(v) / sqrt(length(v)) else NA_real_
keys <- unique(grid[c("method", "baseline", "noise", "n", "tau")])
cells <- do.call(rbind, lapply(seq_len(nrow(keys)), function(i) {
  k <- keys[i, , drop = FALSE]; m <- if (is.null(per)) NULL else merge(k, per); tot <- nrow(merge(k, grid))
  m <- if (is.null(m)) data.frame(MSE = numeric(0)) else m
  data.frame(k, n_tasks = tot, n_ok = nrow(m), n_failed = tot - nrow(m),
    mean_MSE = nz(mean, m$MSE), se_MSE = se(m$MSE), mean_coverage = nz(mean, m$coverage), se_coverage = se(m$coverage), mean_MCIW = nz(mean, m$MCIW),
    mean_ess_min = nz(mean, m$ess_min), median_ess_median = nz(stats::median, m$ess_median), median_sigma2_ess = nz(stats::median, m$sigma2_ess),
    mean_seconds = nz(mean, m$seconds), max_seconds = nz(max, m$seconds), mean_w2_floor = nz(mean, m$w2_floor_mean), max_w2_floor = nz(max, m$w2_floor_max),
    impl = paste(sort(unique(m$impl)), collapse = "/"), x_mode = paste(sort(unique(m$x_mode)), collapse = "/"), row.names = NULL)
}))
write.csv(cells, file.path(outdir, "cell_summary.csv"), row.names = FALSE)
if (!is.null(per)) write.csv(per, gzfile(file.path(outdir, "per_task.csv.gz")), row.names = FALSE)
agg <- NULL
if (!is.null(per)) {
  ak <- unique(per[c("method", "baseline", "n", "x_mode", "impl")])
  agg <- do.call(rbind, lapply(seq_len(nrow(ak)), function(i) {
    m <- merge(ak[i, , drop = FALSE], per)
    data.frame(ak[i, , drop = FALSE], fits = nrow(m), mean_s_per_sweep = mean(m$s_per_sweep), max_s_per_sweep = max(m$s_per_sweep), mean_minutes_per_fit = mean(m$seconds) / 60,
      max_minutes_per_fit = max(m$seconds) / 60, mean_w2_floor = nz(mean, m$w2_floor_mean), max_w2_floor = nz(max, m$w2_floor_max),
      mean_w2_ceil = nz(mean, m$w2_ceil_mean), mean_tau2_floor = nz(mean, m$tau2_floor), max_tau2_floor = nz(max, m$tau2_floor), mean_tau2_ceil = nz(mean, m$tau2_ceil),
      median_ess_min = stats::median(m$ess_min), median_sigma2_ess = nz(stats::median, m$sigma2_ess), mean_MSE = mean(m$MSE), mean_coverage = mean(m$coverage), row.names = NULL)
  }))
}
sz <- vapply(c("cell_summary.csv", "per_task.csv.gz"), function(f) if (file.exists(file.path(outdir, f))) file.size(file.path(outdir, f)) else NA_real_, 1)
lines <- c(sprintf("tasks read %d, ok %d, failed %d (retry_indices.txt has %d indices); impl in the configs: %s; seeds %d..%d", nrow(grid), sum(ok), sum(!ok), sum(!ok),
                   cfg$onizuka_impl, min(grid$seed), max(grid$seed)),
           sprintf("file sizes: cell_summary.csv %.0f bytes, per_task.csv.gz %.0f bytes", sz[[1]], sz[[2]]), "",
           "By method, baseline, n, x_mode (pilot: the time limits and decision (d), floor share = share of the w^2 draws at the 1e-6 floor; w2_ceil = share at the 1e6 ceiling; tau2_floor/ceil = HS share of sweeps with tau^2 at 1e-5/1e5):",
           if (!is.null(agg)) capture.output(print(format(agg, digits = 3), row.names = FALSE)) else "no successful task")
writeLines(lines, file.path(outdir, "aggregate_report.txt")); cat(lines, sep = "\n")
if (sum(!ok)) { cat("FAILURES:", sum(!ok), "- first problems:\n"); print(head(failures[c("index", "problem")], 10), row.names = FALSE) }
