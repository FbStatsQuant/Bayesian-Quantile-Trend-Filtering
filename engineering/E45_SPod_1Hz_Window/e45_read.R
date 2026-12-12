# E45 reader: the 6 fits (H = ours, ADMM; tau .01/.05/.10; sensor d) -> summary.csv, fits.csv.gz, one figure per tau, report.txt.
# Metrics are in counts, on the OBSERVED seconds (E45: 7,080; the 120 interpolated seconds are excluded. E45c: all 3,000):
#   frac_below  = share of observations below the fit (target ~ tau);  check_loss = mean rho_tau(y - fit);
#   ours: posterior-mean fit (as E39), lambda posterior median and 95% interval, MCIW = mean(hi - lo); sampler health;
#   ADMM: the eBIC-selected lambda, df, convergence (failed / rescued points, grid extension), the paper's discard flag.
# Usage (compute node, from the E45 run folder): Rscript --vanilla e45_read.R OUTDIR SUMMARYDIR
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 2L)
od <- args[1]; sd <- args[2]; dir.create(sd, showWarnings = FALSE, recursive = TRUE)
fs <- sort(list.files(od, pattern = "^e45[a-z]?_.*\\.rds$", full.names = TRUE)); stopifnot(length(fs) >= 1L)
R <- lapply(fs, readRDS); names(R) <- vapply(R, function(r) r$task$task, "")
rho <- function(u, tau) u * (tau - (u < 0))
g <- function(v) if (is.null(v) || !length(v)) NA else v[1]
y <- R[[1]]$y_counts; obs <- R[[1]]$observed
stopifnot(all(vapply(R, function(r) identical(r$y_counts, y) && identical(r$observed, obs), TRUE)))
rows <- lapply(R, function(r) {
  ok <- is.na(r$error); fit <- if (ok) r$est else rep(NA_real_, length(y)); u <- (y - fit)[obs]
  base <- data.frame(task = r$task$task, method = r$method, tau = r$tau, error = if (ok) "" else r$error, n = r$n, n_observed = sum(obs),
                     frac_below = if (ok) mean(u < 0) else NA, check_loss = if (ok) mean(rho(u, r$tau)) else NA,
                     fit_hours = g(r$fit_seconds) / 3600, total_hours = g(r$total_seconds) / 3600, host = r$host, slurm_job = r$slurm_job)
  if (r$method == "H") cbind(base, kappa = g(r$kappa), ell = g(r$ell), chain_seed = g(r$chain_seed),
      lambda_med = if (ok) r$lambda_q95[2] else NA, lambda_lo95 = if (ok) r$lambda_q95[1] else NA, lambda_hi95 = if (ok) r$lambda_q95[3] else NA,
      lambda_over_ell = g(r$lambda_median_over_ell), MCIW = if (ok) mean((r$hi - r$lo)[obs]) else NA,
      frac_below_median_curve = if (ok) mean((y - r$median)[obs] < 0) else NA,
      acc_post = g(r$acc_post), ess_log_lambda = g(r$ess_log_lambda), ess_theta_t30_med = g(r$ess_theta_t30_med), floor_share = g(r$floor_share),
      burn_ratio = g(r$burn_ratio), n_sigma_guard = g(r$n_sigma_guard), n_sigma_guard_postburn = g(r$n_sigma_guard_postburn),
      n_ipm_fallback = g(r$n_ipm_fallback), n_warm_ipm_unconverged = g(r$n_warm_ipm_unconverged), lambda_stalled = g(r$lambda_stalled),
      theta_stalled = g(r$theta_stalled), nonfinite = g(r$nonfinite), sigma_median_std = g(r$sigma_median))
  else { a <- r$admm; cbind(base, lambda_ebic = g(a$lambda), log_lambda_ebic = log(g(a$lambda)), df_selected = g(a$df_selected),
      n_grid_points = if (!is.null(a$path)) nrow(a$path) else NA, n_failed_points = g(a$n_failed_points), n_rescued = g(a$n_rescued),
      paper_discard = g(a$paper_discard), ext_up = g(a$grid_ext$steps_up), ext_down = g(a$grid_ext$steps_down), ext_stop = g(a$grid_ext$stop),
      boundary_fix = g(a$boundary_fix), at_grid_top_df_pos = g(a$at_grid_top_df_pos), failed_adjacent_to_pick = g(a$failed_adjacent_to_pick),
      margin = g(a$margin), grid_extrapolated = g(r$admm_grid_extrapolated), df_tol = g(r$admm_df_tol)) }
})
allc <- unique(unlist(lapply(rows, names)))
S <- do.call(rbind, lapply(rows, function(d) { d[setdiff(allc, names(d))] <- NA; d[allc] })); S <- S[order(S$tau, S$method), ]
write.csv(S, file.path(sd, "summary.csv"), row.names = FALSE)
# per-second fits (counts)
secv <- if (!is.null(R[[1]]$sec)) R[[1]]$sec else seq_along(y) - 1L                          # E45c: sec keeps the E45 numbering (13:10:00 = 0)
Fd <- data.frame(sec = secv, y = y, observed = obs)
for (r in R) if (is.na(r$error)) { k <- sprintf("%s_t%02d", r$method, round(100 * r$tau)); Fd[[paste0(k, "_fit")]] <- r$est
  if (r$method == "H") { Fd[[paste0(k, "_lo")]] <- r$lo; Fd[[paste0(k, "_hi")]] <- r$hi } }
write.csv(Fd, gzfile(file.path(sd, "fits.csv.gz")), row.names = FALSE)
# plume probes (HQ 12-11): baseline height at the highest observation in each window (13:38-13:42, 14:11-14:15) and the mean over 13:49:30-13:50:30
hh <- 13 + 10 / 60 + Fd$sec / 3600; tsec <- function(hm) round((hm - (13 + 10 / 60)) * 3600)
probes <- list(peak_1340 = c(13 + 38 / 60, 13 + 42 / 60), peak_1413 = c(14 + 11 / 60, 14 + 15 / 60), mean_1350 = c(13 + 49.5 / 60, 13 + 50.5 / 60))
PR <- do.call(rbind, lapply(names(probes), function(pn) { w <- which(Fd$sec >= tsec(probes[[pn]][1]) & Fd$sec <= tsec(probes[[pn]][2]) & obs); if (!length(w)) return(NULL)
  i <- if (startsWith(pn, "peak")) w[which.max(Fd$y[w])] else w
  do.call(rbind, lapply(grep("_fit$", names(Fd), value = TRUE), function(k) data.frame(probe = pn, at = if (length(i) == 1L) sprintf("%02d:%02d:%02d", 13 + (Fd$sec[i] + 600) %/% 3600, ((Fd$sec[i] + 600) %% 3600) %/% 60, Fd$sec[i] %% 60) else "mean",
    y = mean(Fd$y[i]), fit = sub("_fit$", "", k), baseline = mean(Fd[[k]][i]), stringsAsFactors = FALSE))) }))
if (!is.null(PR)) write.csv(PR, file.path(sd, "probes.csv"), row.names = FALSE)
# figures: data in grey, ours (posterior mean, 95% band) and ADMM baselines, one per tau
h <- hh; wl <- if (!is.null(R[[1]]$window)) R[[1]]$window else "1310-1510"; kap <- g(R[[which(vapply(R, function(r) r$method == "H", TRUE))[1]]]$kappa)
for (tau in sort(unique(S$tau))) {
  # headless compute node (no X11, job 3264225): cairo PNG, else ragg, else PDF
  ff <- file.path(sd, sprintf("fig_tau%02d", round(100 * tau)))
  if (isTRUE(capabilities("cairo"))) png(paste0(ff, ".png"), width = 1800, height = 900, res = 140, type = "cairo") else
    if (requireNamespace("ragg", quietly = TRUE)) ragg::agg_png(paste0(ff, ".png"), width = 1800, height = 900, res = 140) else pdf(paste0(ff, ".pdf"), width = 12.9, height = 6.4)
  par(mar = c(4.2, 4.5, 2.5, 1))
  yl <- range(y, na.rm = TRUE); yl[2] <- min(yl[2], quantile(y, .999)); yl[1] <- yl[1] - 0.02 * diff(yl)
  plot(h, ifelse(obs, y, NA), type = "l", col = "grey65", lwd = 0.5, ylim = yl, xlab = "hour (June 15, 2018)", ylab = "PID counts (sensor d)",
       main = sprintf("SPod S08 sensor d, 1 Hz, %s:%s-%s:%s (n = %s%s); baselines at tau = %.2f", substr(wl, 1, 2), substr(wl, 3, 4), substr(wl, 6, 7), substr(wl, 8, 9),
         format(length(y), big.mark = ","), if (any(!obs)) sprintf("; %d s interpolated, red rug", sum(!obs)) else "; no missing seconds", tau))
  if (any(!obs)) rug(h[!obs], col = "red", ticksize = 0.02)
  kH <- sprintf("H_t%02d", round(100 * tau)); kA <- sprintf("ADMM_t%02d", round(100 * tau))
  if (!is.null(Fd[[paste0(kH, "_lo")]])) polygon(c(h, rev(h)), c(Fd[[paste0(kH, "_lo")]], rev(Fd[[paste0(kH, "_hi")]])), col = adjustcolor("steelblue", 0.25), border = NA)
  if (!is.null(Fd[[paste0(kH, "_fit")]])) lines(h, Fd[[paste0(kH, "_fit")]], col = "steelblue4", lwd = 1.6)
  if (!is.null(Fd[[paste0(kA, "_fit")]])) lines(h, Fd[[paste0(kA, "_fit")]], col = "firebrick", lwd = 1.4, lty = 1)
  sH <- S[S$method == "H" & S$tau == tau, ]; sA <- S[S$method == "ADMM" & S$tau == tau, ]
  legend("topright", bty = "n", cex = 0.85, lwd = c(0.8, 1.6, 8, 1.4), col = c("grey65", "steelblue4", adjustcolor("steelblue", 0.25), "firebrick"),
         legend = c("data (counts)", sprintf("ours, H+P2 kappa %s (below: %.3f)", format(kap, scientific = TRUE), sH$frac_below), "ours 95% band",
                    sprintf("ADMM, eBIC (below: %.3f)", sA$frac_below)))
  dev.off()
}
L <- c(sprintf("E45 reader | %d fits read from %s", length(R), od), sprintf("errors: %d", sum(S$error != "")), "")
L <- c(L, capture.output(print(S[, intersect(c("task", "error", "frac_below", "check_loss", "lambda_med", "lambda_lo95", "lambda_hi95", "MCIW",
  "acc_post", "ess_log_lambda", "floor_share", "n_sigma_guard", "lambda_ebic", "df_selected", "n_failed_points", "paper_discard", "ext_stop",
  "fit_hours"), names(S))], row.names = FALSE, digits = 4)))
if (!is.null(PR)) L <- c(L, "", "Plume probes (counts): baseline at the peak second / mean over 13:49:30-13:50:30", capture.output(print(PR, row.names = FALSE, digits = 5)))
writeLines(L, file.path(sd, "report.txt")); cat(L, sep = "\n")
