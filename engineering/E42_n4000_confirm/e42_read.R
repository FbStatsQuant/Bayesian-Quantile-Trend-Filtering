# E42 reader (= E38 e38_read.R + the E42 ADMM fix fields and the seed/kappa columns): one CSV row per task from the result .rds files. Usage: Rscript --vanilla e37_read.R OUTDIR MANIFEST SUMMARYDIR (a Slurm job on NOTS)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 3L)
od <- args[1]; man <- read.csv(args[2], stringsAsFactors = FALSE); sd <- args[3]; dir.create(sd, showWarnings = FALSE, recursive = TRUE)
g <- function(x, d = NA_real_) if (is.null(x) || length(x) == 0L) d else x
rows <- lapply(seq_len(nrow(man)), function(i) {
  t <- man[i, ]; f <- file.path(od, paste0(t$task, ".rds"))
  b <- data.frame(task = t$task, method = t$method, baseline = t$baseline, noise = t$noise, n = t$n, tau = t$tau, seed = t$seed, kappa = t$kappa)
  if (!file.exists(f)) return(cbind(b, status = "MISSING"))
  r <- readRDS(f); ok <- is.na(r$error); m <- r$metrics
  cbind(b, status = if (ok) "OK" else paste("ERROR:", r$error), y_md5 = r$y_md5, truth_md5 = r$truth_md5,
    MSE = if (ok) m[["MSE"]] else NA, MAD = if (ok) m[["MAD"]] else NA, coverage = if (ok) m[["coverage"]] else NA, MCIW = if (ok) m[["MCIW"]] else NA,
    fit_seconds = g(r$fit_seconds), total_seconds = g(r$total_seconds),
    acc_post = g(r$acc_post), ess_theta_full_med = g(r$ess_theta_full_med), ess_log_lambda = g(r$ess_log_lambda),
    lambda_median = g(r$lambda_median), lambda_median_over_ell = g(r$lambda_median_over_ell), floor_share = g(r$floor_share), ell = g(r$ell),
    line_q = g(r$line_q), onz_ess_theta_med = g(r$ess_theta_med), onz_tau2_floor_share = g(r$onz_diag$tau2_floor_share),
    admm_lambda = g(r$admm$lambda), admm_boundary = g(r$admm$boundary), admm_failed_points = g(r$admm$n_failed_points),
    admm_top_df_pos = g(r$admm$at_grid_top_df_pos), admm_df = g(r$admm$df_selected),
    admm_log_lambda = if (!is.null(r$admm$lambda)) log(r$admm$lambda) else NA_real_, admm_boundary_fix = g(r$admm$boundary_fix),
    admm_n_rescued = g(r$admm$n_rescued), admm_ext_up = g(r$admm$grid_ext$steps_up), admm_ext_down = g(r$admm$grid_ext$steps_down),
    admm_ext_stop = g(r$admm$grid_ext$stop, NA_character_), admm_grid_points = if (!is.null(r$admm$path)) nrow(r$admm$path) else NA_integer_)
})
nm <- unique(unlist(lapply(rows, names)))
per <- do.call(rbind, lapply(rows, function(x) { x[setdiff(nm, names(x))] <- NA; x[nm] }))
write.csv(per, file.path(sd, "per_task.csv"), row.names = FALSE); cat(nrow(per), "rows;", sum(per$status == "OK"), "OK\n")
