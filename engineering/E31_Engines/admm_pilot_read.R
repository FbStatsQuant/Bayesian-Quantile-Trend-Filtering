# Reader for the E33 ADMM pilot (admm_pilot.slurm). For NOTS. NOT YET RUN. Usage:
#   Rscript --vanilla admm_pilot_read.R RUN_ROOT OUTDIR [INDICES_FILE]
#   RUN_ROOT = the pilot run folder (holds code/ and tasks/); OUTDIR is created; INDICES_FILE defaults to admm_pilot_indices.txt.
# Every task is hash-verified (read_task_result) and must carry its own row and the config. A task that is missing, unfinished or invalid is
# a FAILURE (listed in failures.csv, index in retry_indices.txt); a task stored as discarded (a grid point did not converge after the retry,
# the paper's rule) is a DISCARD and is not a failure. Prints, by n: wall time per fit (for the cycle time limits), the share of picks at
# the top of the grid with df > 0 (the fallback-grid trigger; HQ decides), other boundary picks, the df-tolerance sensitivity, retries,
# failed grid points, discards and failures; then the top-of-grid share by n x tau and the list of top-of-grid picks with df > 0.
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) %in% 2:3)
run_root <- normalizePath(args[1], mustWork = TRUE); outdir <- args[2]; dir.create(outdir, showWarnings = FALSE, recursive = TRUE)
code_root <- file.path(run_root, "code")
source(file.path(code_root, "E31_Engines", "config_cycle.R")); source(file.path(code_root, "E31_Engines", "common_cycle.R"))
grid <- task_grid(cfg); grid <- grid[grid$method == "admm", ]
idx <- as.integer(readLines(if (length(args) == 3L) args[3] else "admm_pilot_indices.txt"))
stopifnot(!anyNA(idx), !anyDuplicated(idx), all(idx %in% grid$index)); grid <- grid[match(idx, grid$index), ]
fval <- function(v) if (is.null(v)) NA_real_ else as.numeric(v)[1]
rows <- vector("list", nrow(grid)); fail <- character(nrow(grid))
for (i in seq_len(nrow(grid))) {
  row <- grid[i, , drop = FALSE]
  rows[[i]] <- tryCatch({
    x <- read_task_result(task_root_of(run_root, row))
    stopifnot(isTRUE(all.equal(x$task, row, check.attributes = FALSE)), identical(x$config, cfg), length(x$y) == row$n, nrow(x$est) == row$n)
    d <- x$diag; disc <- isTRUE(x$discarded)
    if (!disc) stopifnot(all(is.finite(x$est)), isTRUE(all.equal(mean((x$est - x$truth)^2), unname(x$MSE), tolerance = 1e-12)))
    sens <- if (disc) rep(NA_real_, 3) else as.numeric(d$df_tol_sensitivity)
    data.frame(index = row$index, baseline = row$baseline, noise = row$noise, n = row$n, tau = row$tau, seed = row$seed,
      discarded = disc, seconds = x$seconds, sec_per_lambda = x$seconds / nrow(d$path), df_tol = fval(d$df_tol),
      n_failed_points = fval(d$n_failed), n_retried_points = fval(d$n_retried), max_ipm_iter = max(d$path$iterations, na.rm = TRUE),
      lambda = if (disc) NA_real_ else fval(d$lambda), log_lambda = if (disc) NA_real_ else log(fval(d$lambda)),
      df_selected = if (disc) NA_real_ else fval(d$df_selected),
      top = if (disc) NA else isTRUE(d$at_grid_top), top_df_pos = if (disc) NA else isTRUE(d$at_grid_top_df_pos),
      bottom = if (disc) NA else isTRUE(d$boundary) && !isTRUE(d$at_grid_top),
      df_sens_agree = if (disc) NA else (sens[1] == sens[2] && sens[2] == sens[3]),
      MSE = if (disc) NA_real_ else unname(x$MSE)[1], piqp = as.character(d$piqp_version), stringsAsFactors = FALSE)
  }, error = function(e) { fail[i] <<- conditionMessage(e); NULL })
}
ok <- !vapply(rows, is.null, logical(1)); per <- do.call(rbind, rows[ok])
failures <- data.frame(grid[!ok, c("index", "baseline", "noise", "n", "tau", "seed")], problem = fail[!ok], row.names = NULL)
write.csv(failures, file.path(outdir, "failures.csv"), row.names = FALSE)
writeLines(as.character(failures$index), file.path(outdir, "retry_indices.txt"))
if (is.null(per)) { print(head(failures[c("index", "n", "problem")], 10), row.names = FALSE); stop("no finished pilot task; see ", outdir) }
write.csv(per, file.path(outdir, "per_task.csv"), row.names = FALSE)
share <- function(v) if (length(v) && any(!is.na(v))) mean(v, na.rm = TRUE) else NA_real_
q <- function(v, p) if (length(v)) unname(stats::quantile(v, p)) else NA_real_
# Suggested cycle limit: 3 x the slowest pilot fit, at least 15 min, rounded up to 15 min (the worker also generates the data).
lim <- function(s) { m <- max(15, ceiling(3 * s / 60 / 15) * 15); sprintf("%02d:%02d:00", m %/% 60, m %% 60) }
by_n <- do.call(rbind, lapply(sort(unique(grid$n)), function(nn) {
  m <- per[per$n == nn, ]; v <- m[!m$discarded, ]; tot <- sum(grid$n == nn)
  data.frame(n = nn, tasks = tot, finished = nrow(m), failed = tot - nrow(m), discarded = sum(m$discarded),
    discard_rate = if (nrow(m)) mean(m$discarded) else NA_real_, failure_rate = (tot - nrow(m)) / tot,
    sec_mean = share(m$seconds), sec_median = q(m$seconds, 0.5), sec_p95 = q(m$seconds, 0.95), sec_max = q(m$seconds, 1),
    suggested_time_limit = if (nrow(m)) lim(max(m$seconds)) else NA_character_,
    top_df_pos_share = share(v$top_df_pos), top_df_pos_count = sum(v$top_df_pos), top_any_share = share(v$top), bottom_share = share(v$bottom),
    df_sens_agree_share = share(v$df_sens_agree), median_df = q(v$df_selected, 0.5), median_log_lambda = q(v$log_lambda, 0.5),
    fits_with_retry = sum(m$n_retried_points > 0), failed_points_total = sum(m$n_failed_points), row.names = NULL)
}))
write.csv(by_n, file.path(outdir, "by_n.csv"), row.names = FALSE)
by_nt <- stats::aggregate(cbind(top_df_pos = top_df_pos, top = top, discarded = discarded) ~ n + tau,
                                                      data = transform(per, top_df_pos = as.numeric(top_df_pos), top = as.numeric(top), discarded = as.numeric(discarded)),
                                                      FUN = function(v) mean(v, na.rm = TRUE), na.action = na.pass)
tops <- per[which(per$top_df_pos), c("index", "baseline", "noise", "n", "tau", "seed", "df_selected", "MSE")]
g500 <- if (!is.null(cfg$admm$lambda_log_grid)) cfg$admm$lambda_log_grid else cfg$admm$lambda_log_grid_by_n[["500"]]   # E33 config, or the per-n config
lines <- c(sprintf("E33 ADMM pilot: %d tasks, finished %d, failed (missing/invalid) %d, discarded %d; grid exp(%g..%g) %d points; piqp %s",
                   nrow(grid), sum(ok), sum(!ok), sum(per$discarded), min(g500), max(g500), length(g500), paste(unique(per$piqp), collapse = "/")), "",
           "By n (seconds = wall time of the fit only; failure = no valid result; discard = a grid point failed after the retry):",
           capture.output(print(format(by_n, digits = 3), row.names = FALSE)), "",
           "Share of fits at the top of the grid (top_df_pos: with df > 0, the fallback trigger) and discard rate, by n x tau:",
           capture.output(print(format(by_nt, digits = 3), row.names = FALSE)), "",
           sprintf("Top-of-grid picks with df > 0: %d", nrow(tops)),
           if (nrow(tops)) capture.output(print(tops, row.names = FALSE)) else character(0))
writeLines(lines, file.path(outdir, "pilot_report.txt")); cat(lines, sep = "\n")
if (sum(!ok)) { cat("FAILURES:", sum(!ok), "- first problems:\n"); print(head(failures[c("index", "n", "problem")], 10), row.names = FALSE) }
cat("ADMM_PILOT_READ_DONE", outdir, "\n")
