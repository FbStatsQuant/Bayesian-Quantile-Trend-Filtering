# E35 reader: one CSV row per task from the result .rds files, plus the MSE table (rows n x tau; ADMM, H+P2, ratio H+P2/ADMM).
# Usage: Rscript --vanilla e35_read.R OUTDIR MANIFEST SUMMARYDIR      (runs in a Slurm job on NOTS, or on the PC on copied outputs)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 3L)
od <- args[1]; man <- read.csv(args[2], stringsAsFactors = FALSE); sd <- args[3]; dir.create(sd, showWarnings = FALSE, recursive = TRUE)
g <- function(x, d = NA_real_) if (is.null(x) || length(x) == 0L) d else x
rows <- lapply(seq_len(nrow(man)), function(i) {
  t <- man[i, ]; f <- file.path(od, paste0(t$task, ".rds"))
  base <- data.frame(task = t$task, method = t$method, data = t$data, n = t$n, tau = t$tau, seed = t$seed)
  if (!file.exists(f)) return(cbind(base, status = "MISSING"))
  r <- readRDS(f); ok <- is.na(r$error)
  cbind(base, status = if (ok) "OK" else paste("ERROR:", r$error),
    MSE = if (ok) r$metrics[["MSE"]] else NA_real_, CL = if (ok) r$metrics[["CL"]] else NA_real_,
    coverage = if (ok) g(r$metrics[["coverage"]]) else NA_real_,
    total_seconds = g(r$total_seconds), fit_seconds = if (t$method == "H") g(r$timing$call_seconds) else g(r$fit_seconds),
    peak_rss_mb = g(r$peak_rss_mb),
    # H diagnostics
    acc_post = g(r$acc_post), ell = g(r$ell), lambda_median = g(r$lambda_median), lambda_median_over_ell = g(r$lambda_median_over_ell),
    floor_share = g(r$floor_share), min_lambda_over_ell = g(r$min_lambda_over_ell), line_lambda_tilde_over_ell = g(r$line_lambda_tilde_over_ell),
    sigma_median = g(r$sigma_median), ess_theta_full_med = g(r$ess_theta_full_med), ess_theta_full_p05 = g(r$ess_theta_full_p05),
    ess_theta_t30_med = g(r$ess_theta_t30_med), ess_log_lambda = g(r$ess_log_lambda), ess_error_sq_t30 = g(r$ess_error_sq_t30),
    line_q = g(r$line_q), n_sigma_guard = g(r$n_sigma_guard), n_ipm_fallback = g(r$n_ipm_fallback),
    sample_s_per_sweep = g(r$timing$sample_s_per_sweep), eigen_seconds = g(r$timing$eigen_seconds),
    # ADMM diagnostics
    admm_lambda = g(r$admm$lambda), admm_log_lambda = g(log(g(r$admm$lambda))), admm_k = g(r$admm$selected),
    admm_grid_points = if (!is.null(r$admm$path)) nrow(r$admm$path) else NA_integer_, admm_boundary = g(r$admm$boundary),
    admm_top_df_pos = g(r$admm$at_grid_top_df_pos), admm_df = g(r$admm$df_selected), admm_failed_points = g(r$admm$n_failed_points),
    admm_retried = g(r$admm$n_retried),
    spline_df = g(r$spline_df), n_peaks = g(r$n_peaks),
    gen_y_identical = g(r$gen_check[["y_identical"]]), gen_y_maxabs = g(r$gen_check[["y_maxabs"]]),
    gen_baseline_maxabs = g(r$gen_check[["baseline_maxabs"]]), gen_signal_maxabs = g(r$gen_check[["signal_maxabs"]]),
    y_sha = g(r$data_shas[["y"]], NA_character_), host = g(r$host, NA_character_), R = g(r$R, NA_character_))
})
nm <- unique(unlist(lapply(rows, names)))
per <- do.call(rbind, lapply(rows, function(x) { x[setdiff(nm, names(x))] <- NA; x[nm] }))
write.csv(per, file.path(sd, "per_task.csv"), row.names = FALSE)
cells <- unique(per[c("n", "tau")]); cells <- cells[order(cells$n, cells$tau), ]
tab <- do.call(rbind, lapply(seq_len(nrow(cells)), function(i) {
  s <- per[per$n == cells$n[i] & per$tau == cells$tau[i], ]
  a <- s$MSE[s$method == "ADMM"]; h <- s$MSE[s$method == "H"]
  data.frame(n = cells$n[i], tau = cells$tau[i], ADMM = g(a), H_P2 = g(h), ratio_H_over_ADMM = g(h) / g(a))
}))
write.csv(tab, file.path(sd, "mse_table.csv"), row.names = FALSE)
print(tab, digits = 4); cat("\n"); print(per[c("task", "status", "MSE", "fit_seconds", "acc_post", "lambda_median_over_ell", "floor_share",
  "ess_theta_full_med", "admm_log_lambda", "admm_boundary", "admm_failed_points")], digits = 4)
