SP <- commandArgs(TRUE)[1]
for (arm in c("fixed", "p4_km3", "p4eff")) {
  a <- readRDS(file.path(SP, "quick_all", sprintf("VS_%s_n1000_t50_s001_c1_N_ng.rds", arm)))
  b <- readRDS(file.path(SP, "units", sprintf("VS_%s_n1000_t50_s001_c1_N_y1000_ng.rds", arm)))
  stopifnot(isTRUE(all.equal(b$y / 1000, a$y)))
  cat(sprintf("%-7s | curve: max |est_1000/1000 - est_1| / sd(y) = %.3f, rel L2 diff = %.3f | D2 (y units) %.2e vs %.2e | cov %.3f vs %.3f | width %.4f vs %.4f | lam med %.3g vs %.3g (x1000: %.3g) | sigma med %.4f vs %.4f (/1000)\n",
    arm, max(abs(b$est / 1000 - a$est)) / sd(a$y), sqrt(mean((b$est / 1000 - a$est)^2) / mean((a$est - mean(a$est))^2)),
    a$d2_postmean, b$d2_postmean / 1e6, a$coverage, b$coverage, a$band_width, b$band_width / 1000,
    a$lambda_median, b$lambda_median, b$lambda_median * 1000, a$sigma_median, b$sigma_median / 1000))
}
