a <- commandArgs(TRUE); dir <- a[1]; png_out <- a[2]
fs <- list.files(dir, "\\.rds$", full.names = TRUE); R <- lapply(fs, readRDS)
tab <- do.call(rbind, lapply(R, function(r) data.frame(truth = r$task$truth, arm = r$task$arm, noise = r$noise,
  d2_postmean = signif(r$d2_postmean, 3), coverage = round(r$coverage, 3), band_width = signif(r$band_width, 3),
  lambda_med = signif(r$lambda_median, 3), floor = signif(r$p4_floor, 3), lam_over_floor = signif(r$lambda_median / r$p4_floor, 3),
  lambda_acc = round(r$lambda_acc, 3), theta_acc = round(r$acc_post, 3), delta = signif(r$delta_final, 2),
  d2_ess = round(r$d2_ess), worst_theta_ess = round(r$dirdiag$theta_ess_all_min, 1), min_theta_ess50 = round(r$theta_ess_min),
  minutes = round(r$seconds / 60, 1))))
tab <- tab[order(tab$truth, tab$arm), ]; print(tab, row.names = FALSE)
write.csv(tab, sub("\\.png$", ".csv", png_out), row.names = FALSE)
if (!is.na(png_out)) {
  truths <- unique(tab$truth); cols <- c(fixed = "#1b9e77", p4_km3 = "#d95f02", p4_km2 = "#e7298a", p4_km1 = "#66a61e", p4_k0 = "#7570b3", p4eff = "#e6ab02")
  lab <- c(fixed = "Gamma(1, 1e-3)", p4_km3 = "P4 kappa=1e-3", p4_km2 = "P4 kappa=1e-2", p4_km1 = "P4 kappa=1e-1", p4_k0 = "P4 kappa=1", p4eff = "Effective P4 (psi)")
  png(png_out, width = 900 * length(truths), height = 750, res = 130); par(mfrow = c(1, length(truths)), mar = c(4, 4, 3, 1))
  for (tr in truths) {
    rr <- Filter(function(r) r$task$truth == tr, R); x <- seq_along(rr[[1]]$y) / length(rr[[1]]$y)
    plot(x, rr[[1]]$y, pch = 16, cex = 0.35, col = "grey75", xlab = "x", ylab = "y", main = sprintf("%s (%s noise), n = %d", tr, rr[[1]]$noise, length(x)))
    for (r in rr) { cl <- cols[[r$task$arm]]; polygon(c(x, rev(x)), c(r$lo, rev(r$hi)), col = adjustcolor(cl, 0.18), border = NA) }
    lines(x, rr[[1]]$truth, lty = 3, lwd = 2.5)
    for (r in rr) lines(x, r$est, col = cols[[r$task$arm]], lwd = 1.6)
    arms <- sapply(rr, function(r) r$task$arm)
    legend("topright", c("truth", sprintf("%s: D2 %.2e, cov %.2f", lab[arms], sapply(rr, `[[`, "d2_postmean"), sapply(rr, `[[`, "coverage"))),
           col = c("black", cols[arms]), lty = c(3, rep(1, length(arms))), lwd = 2, bg = "white", cex = 0.75)
  }
  dev.off()
}
