# E40 comparison (a clerical merge; no model compute). Run from the repo root: Rscript --vanilla engineering/E40_n4000_k1e4/e40_compare.R
# E40 = H + P2 at kappa 1e-4, n = 4000, seed 1 (job 3184285). E38 = the same y (md5-checked here): H at kappa 1e-3 and the competitors (VS: Onizuka HS;
# S and air: ADMM with the n = 2000 grid extrapolated to n = 4000), jobs 3182823/3182824.
E <- read.csv("engineering/E40_n4000_k1e4/results_3184285/per_task.csv"); A <- read.csv("engineering/E38_Scaling_k1e3/results_3182823_3182824/per_task.csv")
A <- A[A$n == 4000, ]; k <- function(d) paste(d$baseline, d$noise, sprintf("%.2f", d$tau))
E$key <- k(E); A$key <- k(A); H3 <- A[A$method == "H", ]; CP <- A[A$method != "H", ]
stopifnot(all(E$status == "OK"), nrow(E) == 33L, all(E$key %in% H3$key), all(E$key %in% CP$key))
h <- H3[match(E$key, H3$key), ]; cp <- CP[match(E$key, CP$key), ]
ymd5 <- E$y_md5 == h$y_md5 & E$y_md5 == cp$y_md5 & E$truth_md5 == h$truth_md5
C <- data.frame(baseline = E$baseline, noise = E$noise, tau = E$tau, competitor = cp$method, same_y = ymd5,
  mse_k1e4 = E$MSE, mse_k1e3 = h$MSE, mse_comp = cp$MSE, r_k1e4_comp = E$MSE / cp$MSE, r_k1e3_comp = h$MSE / cp$MSE, r_k1e4_k1e3 = E$MSE / h$MSE,
  mad_k1e4 = E$MAD, mad_k1e3 = h$MAD, mad_comp = cp$MAD,
  cov_k1e4 = E$coverage, cov_k1e3 = h$coverage, cov_comp = cp$coverage,
  lam_over_ell_k1e4 = E$lambda_median_over_ell, lam_over_ell_k1e3 = h$lambda_median_over_ell, floor_k1e4 = E$floor_share, floor_k1e3 = h$floor_share,
  acc_k1e4 = E$acc_post, ess_theta_k1e4 = E$ess_theta_full_med, ess_loglam_k1e4 = E$ess_log_lambda, fit_s_k1e4 = E$fit_seconds, fit_s_k1e3 = h$fit_seconds,
  admm_boundary = cp$admm_boundary, admm_failed = cp$admm_failed_points)
C <- C[order(C$baseline, C$noise, C$tau), ]
write.csv(C, "engineering/E40_n4000_k1e4/results_3184285/e40_comparison.csv", row.names = FALSE)
gm <- function(x) exp(mean(log(x)))
S <- do.call(rbind, lapply(split(C, C$baseline), function(g) data.frame(benchmark = g$baseline[1], competitor = g$competitor[1], cells = nrow(g),
  gm_k1e4_comp = gm(g$r_k1e4_comp), wins_k1e4 = sum(g$r_k1e4_comp < 1), gm_k1e3_comp = gm(g$r_k1e3_comp), wins_k1e3 = sum(g$r_k1e3_comp < 1),
  gm_k1e4_k1e3 = gm(g$r_k1e4_k1e3), k1e4_better = sum(g$r_k1e4_k1e3 < 1))))
write.csv(S, "engineering/E40_n4000_k1e4/results_3184285/e40_summary.csv", row.names = FALSE)
options(width = 250); cat("same y in all 33 cells:", all(C$same_y), "\n"); print(C, digits = 3, row.names = FALSE); print(S, digits = 3, row.names = FALSE)
