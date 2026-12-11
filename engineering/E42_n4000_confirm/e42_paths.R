# E42 step 1 (diagnosis): dump the eBIC path of every existing seed-1 ADMM fit (E37: n 500/1000; E38: n 2000/4000 and air 4000), read-only.
# Usage: Rscript --vanilla e42_paths.R OUT_CSV DIR1 [DIR2 ...]   (each DIR = a run's out/ folder; files *ADMM*.rds)
a <- commandArgs(trailingOnly = TRUE); out <- a[1]; dirs <- a[-1]
rows <- list()
for (d in dirs) for (f in list.files(d, pattern = "ADMM.*[.]rds$", full.names = TRUE)) {
  r <- readRDS(f); P <- r$admm$path; if (is.null(P)) { cat("no path:", f, "\n"); next }
  P$task <- basename(f); P$baseline <- r$task$baseline; P$noise <- r$task$noise; P$n <- as.integer(r$task$n); P$tau <- as.numeric(r$task$tau)
  P$log_lambda <- log(P$lambda); P$selected <- seq_len(nrow(P)) == r$admm$selected; P$df_tol <- r$admm_df_tol %||% NA_real_
  rows[[length(rows) + 1L]] <- P }
X <- do.call(rbind, rows); write.csv(X, out, row.names = FALSE)
cat(nrow(X), "path rows from", length(rows), "fits\n"); print(table(X$n, X$status))
print(X[X$status != "solved", c("task", "log_lambda", "status", "iterations", "iterations_total", "retried")], row.names = FALSE)
