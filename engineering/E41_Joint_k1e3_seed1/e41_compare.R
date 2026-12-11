# E41 comparison (clerical merge of CSVs; no model compute). Run from the repo root:
#   Rscript --vanilla engineering/E41_Joint_k1e3_seed1/e41_compare.R
# Sources: E41 fits (seed 1, kappa 1e-3, 2 chains); paper 100-seed means (tables_20261023/mse_all_levels_all_methods.csv: joint_oct7_b001_30k10k = paper
# joint row, pmala = paper individual row, onizuka_hs / onizuka_lap / admm); the published joint's own seed-1 fit (joint6_oct7_per_task_metrics.csv,
# tau 0.96-0.99 only); validation A seed-1 E30 at kappa 1e-4 (same y and truth: e41_ycheck), 2 chains (c0, c1) and 4 chains.
R <- "engineering/E41_Joint_k1e3_seed1/results_3184420"
E <- read.csv(file.path(R, "summary/e41_fits.csv")); V2 <- read.csv(file.path(R, "summary_valA_2ch/e41_fits.csv")); V4 <- read.csv(file.path(R, "summary_valA_4ch/e41_fits.csv"))
P <- read.csv("experiments/extreme_quantiles/tables_20261023/mse_all_levels_all_methods.csv")
J <- read.csv("experiments/extreme_quantiles/tables_4lev_20261023/inputs/joint6_oct7_per_task_metrics.csv"); J <- J[J$method == "joint" & J$seed == 1, ]
k <- function(b, z, t) paste(b, z, sprintf("%.2f", t))
E$key <- k(E$baseline, E$noise, E$tau); V2$key <- k(V2$baseline, V2$noise, V2$tau); V4$key <- k(V4$baseline, V4$noise, V4$tau)
P$key <- k(P$baseline, P$noise, P$tau); J$key <- k(J$baseline, J$noise, J$tau)
pm <- function(m) { p <- P[P$method == m, ]; p$mean_MSE[match(E$key, p$key)] }
C <- data.frame(baseline = E$baseline, noise = E$noise, tau = E$tau,
  e41_k1e3_s1 = E$mse, valA_k1e4_s1_2ch = V2$mse[match(E$key, V2$key)], valA_k1e4_s1_4ch = V4$mse[match(E$key, V4$key)],
  paper_joint_s1 = J$MSE[match(E$key, J$key)],
  paper_joint_100 = pm("joint_oct7_b001_30k10k"), paper_ind_100 = pm("pmala"), onz_hs_100 = pm("onizuka_hs"), onz_lap_100 = pm("onizuka_lap"), admm_100 = pm("admm"))
C$r_vs_joint_s1 <- C$e41_k1e3_s1 / C$paper_joint_s1                     # seed 1 vs seed 1 (same y: archive pairing as in VALIDATION_PLAN D3)
C$r_vs_k1e4_s1 <- C$e41_k1e3_s1 / C$valA_k1e4_s1_2ch                      # seed 1 vs seed 1, same y verified, both 2 chains
C$r_vs_joint_100 <- C$e41_k1e3_s1 / C$paper_joint_100                    # seed 1 vs 100-seed mean
best <- C[, c("paper_ind_100", "onz_hs_100", "onz_lap_100", "admm_100")]
C$best_comp_100 <- apply(best, 1, min); C$best_comp_name <- c("ind", "hs", "lap", "admm")[apply(best, 1, which.min)]
C$r_vs_best_comp_100 <- C$e41_k1e3_s1 / C$best_comp_100                  # seed 1 vs 100-seed mean
D <- E[, c("baseline", "noise", "tau", "coverage", "mciw", "rhat_max", "essb_lambda", "essb_theta_med", "esst_theta_min", "acc_post", "lambda_med_over_ell", "floor_share",
           "min_gap_draws", "min_gap_sweeps", "cross_est_next", "fit_seconds_c0", "fit_seconds_c1")]
D$coverage_k1e4_2ch <- V2$coverage[match(E$key, V2$key)]; D$lambda_over_ell1e3_k1e4 <- V2$lambda_med_over_ell[match(E$key, V2$key)] / 10
write.csv(C, file.path(R, "e41_comparison.csv"), row.names = FALSE); write.csv(D, file.path(R, "e41_diagnostics.csv"), row.names = FALSE)
gm <- function(x) exp(mean(log(x), na.rm = TRUE))
S <- do.call(rbind, lapply(split(C, paste(C$baseline, C$noise)), function(g) data.frame(design = paste(g$baseline[1], g$noise[1]),
  gm_vs_joint_s1_096_099 = gm(g$r_vs_joint_s1), wins_vs_joint_s1 = sprintf("%d/4", sum(g$r_vs_joint_s1 < 1, na.rm = TRUE)),
  gm_vs_k1e4_s1 = gm(g$r_vs_k1e4_s1), wins_vs_k1e4_s1 = sprintf("%d/6", sum(g$r_vs_k1e4_s1 < 1)),
  gm_vs_joint_100 = gm(g$r_vs_joint_100), gm_vs_best_comp_100 = gm(g$r_vs_best_comp_100))))
write.csv(S, file.path(R, "e41_summary_by_design.csv"), row.names = FALSE)
options(width = 250); print(C, digits = 3, row.names = FALSE); print(S, digits = 3, row.names = FALSE); print(D, digits = 3, row.names = FALSE)
cat(sprintf("overall gm: vs joint s1 (.96-.99) %.3f | vs kappa1e-4 s1 %.3f | vs joint 100 %.3f | vs best comp 100 %.3f\n", gm(C$r_vs_joint_s1), gm(C$r_vs_k1e4_s1), gm(C$r_vs_joint_100), gm(C$r_vs_best_comp_100)))
