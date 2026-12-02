# E-21 cap diagnostic: is the cap-vs-fix shift of the posterior mean explained by Monte Carlo error? (HQ condition (b), 2026-12-02)
# Usage: Rscript capdiag_shift.R OUT_DIR CASE [CASE ...]   (reads OUT_DIR/<CASE>_cf0.rds and _cf1.rds written by capdiag_run.R)
# Per point i: z_i = |mean_cap_i - mean_fix_i| / sqrt(sd_i^2 / ESS_cap + sd_i^2 / ESS_fix), with sd_i = (hi_i - lo_i) / 3.92 from each arm's
# own 95% band and ESS = that arm's median full-chain theta ESS (the only per-arm ESS stored). Reports the z distribution and the shift in
# band-width units. Rule (HQ): clean if the shift is within ~3 MC sd, i.e. max z <= ~3 given the number of points, or the share of z > 3
# is near the Gaussian tail share 0.0027.
args <- commandArgs(trailingOnly = TRUE); out <- args[1]; cases <- args[-1]
for (cs in cases) {
  a <- readRDS(file.path(out, paste0(cs, "_cf0.rds"))); b <- readRDS(file.path(out, paste0(cs, "_cf1.rds")))
  ea <- a$ess_theta_full[["Median"]]; eb <- b$ess_theta_full[["Median"]]
  sa <- (a$hi - a$lo) / 3.92; sb <- (b$hi - b$lo) / 3.92
  z <- abs(a$est - b$est) / sqrt(sa^2 / ea + sb^2 / eb)
  bw <- ((a$hi - a$lo) + (b$hi - b$lo)) / 2; d <- abs(a$est - b$est) / bw
  cat(sprintf("%s | n %d | ESS cap %.0f fix %.0f | shift/bandwidth med %.3f p95 %.3f max %.3f | MC z med %.2f p99 %.2f max %.2f | share z>3 %.4f (Gaussian 0.0027) | bandwidth ratio fix/cap med %.3f | mse cap %.3g fix %.3g | cover cap %.3f fix %.3f\n",
    cs, length(z), ea, eb, median(d), quantile(d, .95), max(d), median(z), quantile(z, .99), max(z), mean(z > 3),
    median((b$hi - b$lo) / (a$hi - a$lo)), a$mse, b$mse,
    if (!is.null(a$truth)) mean(a$truth >= a$lo & a$truth <= a$hi) else NA, if (!is.null(b$truth)) mean(b$truth >= b$lo & b$truth <= b$hi) else NA))
}
