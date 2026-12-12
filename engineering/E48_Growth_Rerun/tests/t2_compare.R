# E48 T2 comparison: grouped H+P2 port (kappa 0) vs the joint growth copy at J = 1, per (sex, tau). z = difference / combined batch-means SE.
# Usage: Rscript --vanilla t2_compare.R DIR OUT.csv   (DIR holds t2_grp_<sex>_<tau>.rds and t2_joint_<sex>_<tau>.rds)
args <- commandArgs(trailingOnly = TRUE); dir <- args[1]
fs <- list.files(dir, "^t2_grp_.*\\.rds$"); rows <- list()
for (f in fs) {
  a <- readRDS(file.path(dir, f)); b <- readRDS(file.path(dir, sub("t2_grp_", "t2_joint_", f))); stopifnot(identical(a$x, b$x))
  zt <- (a$est - b$est) / sqrt(a$se^2 + b$se^2)
  rows[[f]] <- data.frame(sex = a$sex, tau = a$tau, iter = a$iter, burn = a$burn, G = a$G,
    theta_max_abs_diff_cm = max(abs(a$est - b$est)), theta_median_abs_diff_cm = median(abs(a$est - b$est)), theta_median_se_cm = median(sqrt(a$se^2 + b$se^2)),
    theta_max_abs_z = max(abs(zt)), theta_share_abs_z_gt2 = mean(abs(zt) > 2), theta_share_abs_z_gt3 = mean(abs(zt) > 3),
    theta_z_mean = mean(zt), theta_z_sd = sd(zt),
    sigma_grp = a$sigma_mean, sigma_joint = b$sigma_mean, sigma_z = (a$sigma_mean - b$sigma_mean) / sqrt(a$sigma_se^2 + b$sigma_se^2),
    loglam_grp = a$loglam_mean, loglam_joint = b$loglam_mean, loglam_z = (a$loglam_mean - b$loglam_mean) / sqrt(a$loglam_se^2 + b$loglam_se^2),
    ess_loglam_grp = a$ess_loglam, ess_loglam_joint = b$ess_loglam, secs_grp = a$seconds, secs_joint = b$seconds)
}
tab <- do.call(rbind, rows); rownames(tab) <- NULL; print(tab, digits = 4); write.csv(tab, args[2], row.names = FALSE)
