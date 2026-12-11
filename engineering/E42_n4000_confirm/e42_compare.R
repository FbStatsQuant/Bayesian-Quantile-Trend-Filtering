# E42 comparison (a clerical merge of reader CSVs; no model compute). Run from the repo root:
#   Rscript --vanilla engineering/E42_n4000_confirm/e42_compare.R RESULTS_DIR
# RESULTS_DIR holds summary_A/per_task.csv (ADMM fix, seed 1) and summary_B/per_task.csv (seed 2, n = 4000).
# Seed 1 at n = 4000 also uses E38 (H kappa 1e-3, ONZ_HS, old ADMM) and E40 (H kappa 1e-4); the old n <= 2000 ADMM rows come from E37 (500/1000)
# and E38 (2000). Old ADMM rows are S only (E37/E38 ran no VS ADMM).
a <- commandArgs(trailingOnly = TRUE); R <- a[1]
# Optional (A2 addendum): a[2] = override CSV of ADMM fit rows (task + the per_task columns to replace) applied to summary_A and summary_B,
# a[3] = output subfolder of R (default: R itself).
OVR <- if (length(a) >= 2L) read.csv(a[2], stringsAsFactors = FALSE) else NULL; OD <- if (length(a) >= 3L) file.path(R, a[3]) else R
dir.create(OD, showWarnings = FALSE, recursive = TRUE)
rd <- function(f) read.csv(f, stringsAsFactors = FALSE)
A <- rd(file.path(R, "summary_A/per_task.csv")); B <- rd(file.path(R, "summary_B/per_task.csv"))
E38 <- rd("engineering/E38_Scaling_k1e3/results_3182823_3182824/per_task.csv"); E40 <- rd("engineering/E40_n4000_k1e4/results_3184285/per_task.csv")
E37 <- rd("engineering/E37_VS_S_k1e2/results_3177964/per_task.csv")
if (!is.null(OVR)) for (i in seq_len(nrow(OVR))) for (nm in setdiff(names(OVR), "task")) {
  if (OVR$task[i] %in% A$task) A[A$task == OVR$task[i], nm] <- OVR[i, nm]
  if (OVR$task[i] %in% B$task) B[B$task == OVR$task[i], nm] <- OVR[i, nm] }
stopifnot(all(A$status == "OK"), all(B$status == "OK"), nrow(A) == 108L, nrow(B) == 99L)  # kappa is read as numeric
k <- function(d) paste(d$baseline, d$noise, d$n, sprintf("%.2f", d$tau)); for (nm in c("A", "B", "E38", "E40", "E37")) { x <- get(nm); x$key <- k(x); assign(nm, x) }
gm <- function(x) exp(mean(log(x)))
# ---- 1. ADMM fix: old vs new, seed 1 ----
old <- rbind(E37[E37$method == "ADMM", ], E38[E38$method == "ADMM", ])
oo <- old[match(A$key, old$key), ]
F1 <- data.frame(baseline = A$baseline, noise = A$noise, n = A$n, tau = A$tau, same_y = is.na(oo$y_md5) | oo$y_md5 == A$y_md5,
  mse_old = oo$MSE, mse_new = A$MSE, mad_old = oo$MAD, mad_new = A$MAD, loglam_old = log(oo$admm_lambda), loglam_new = A$admm_log_lambda,
  df_old = oo$admm_df, df_new = A$admm_df, boundary_old = oo$admm_boundary, boundary_fix_new = A$admm_boundary_fix,
  failed_old = oo$admm_failed_points, failed_new = A$admm_failed_points, rescued_new = A$admm_n_rescued,
  ext_up = A$admm_ext_up, ext_down = A$admm_ext_down, ext_stop = A$admm_ext_stop, grid_points = A$admm_grid_points, fit_s_old = oo$fit_seconds, fit_s_new = A$fit_seconds)
stopifnot(all(F1$same_y))
write.csv(F1, file.path(OD, "e42_admm_fix_seed1.csv"), row.names = FALSE)
cnt <- function(d) data.frame(cells = nrow(d), old_cells = sum(!is.na(d$mse_old)),
  boundary_old = sum(d$boundary_old == 1, na.rm = TRUE), boundary_fix_new = sum(d$boundary_fix_new), stop_df0 = sum(d$ext_stop == "df0"),
  stop_cap = sum(grepl("cap", d$ext_stop)), extended = sum(d$ext_up > 0 | d$ext_down > 0),
  failed_cells_old = sum(d$failed_old > 0, na.rm = TRUE), failed_pts_old = sum(d$failed_old, na.rm = TRUE),
  failed_pts_new = sum(d$failed_new), rescued_pts_new = sum(d$rescued_new), pick_changed = sum(abs(d$loglam_old - d$loglam_new) > 1e-9, na.rm = TRUE),
  gm_mse_new_over_old = if (any(!is.na(d$mse_old))) gm(d$mse_new[!is.na(d$mse_old)] / d$mse_old[!is.na(d$mse_old)]) else NA)
S1 <- do.call(rbind, lapply(split(F1, paste(F1$baseline, F1$n)), function(d) cbind(group = paste(d$baseline[1], d$n[1]), cnt(d))))
write.csv(S1, file.path(OD, "e42_admm_fix_counts.csv"), row.names = FALSE)
# ---- 2. seed-2 cells (n = 4000) and seed-1 cells with the fixed ADMM ----
cell <- function(H4, H3, CP) {
  h3 <- H3[match(H4$key, H3$key), ]; cp <- CP[match(H4$key, CP$key), ]
  data.frame(baseline = H4$baseline, noise = H4$noise, tau = H4$tau, competitor = cp$method,
    same_y = H4$y_md5 == h3$y_md5 & H4$y_md5 == cp$y_md5 & H4$truth_md5 == h3$truth_md5 & H4$truth_md5 == cp$truth_md5,
    mse_k1e4 = H4$MSE, mse_k1e3 = h3$MSE, mse_comp = cp$MSE, r_k1e4_comp = H4$MSE / cp$MSE, r_k1e3_comp = h3$MSE / cp$MSE, r_k1e4_k1e3 = H4$MSE / h3$MSE,
    mad_k1e4 = H4$MAD, mad_k1e3 = h3$MAD, mad_comp = cp$MAD, cov_k1e4 = H4$coverage, cov_k1e3 = h3$coverage, cov_comp = cp$coverage,
    lam_over_ell_k1e4 = H4$lambda_median_over_ell, lam_over_ell_k1e3 = h3$lambda_median_over_ell, floor_k1e4 = H4$floor_share, floor_k1e3 = h3$floor_share,
    acc_k1e4 = H4$acc_post, acc_k1e3 = h3$acc_post, ess_theta_k1e4 = H4$ess_theta_full_med, ess_theta_k1e3 = h3$ess_theta_full_med,
    ess_loglam_k1e4 = H4$ess_log_lambda, ess_loglam_k1e3 = h3$ess_log_lambda, fit_s_k1e4 = H4$fit_seconds, fit_s_k1e3 = h3$fit_seconds, fit_s_comp = cp$fit_seconds,
    admm_boundary_fix = cp$admm_boundary_fix, admm_failed = cp$admm_failed_points, admm_rescued = cp$admm_n_rescued, admm_ext_stop = cp$admm_ext_stop) }
kp <- suppressWarnings(as.numeric(B$kappa)); b4 <- B[B$method == "H" & abs(kp - 1e-4) < 1e-12, ]; b3 <- B[B$method == "H" & abs(kp - 1e-3) < 1e-12, ]; bc <- B[B$method != "H", ]
C2 <- cbind(seed = 2L, cell(b4, b3, bc))
ub <- function(x, y) { nm <- union(names(x), names(y)); x[setdiff(nm, names(x))] <- NA; y[setdiff(nm, names(y))] <- NA; rbind(x[nm], y[nm]) }
s1comp <- ub(E38[E38$method == "ONZ_HS" & E38$n == 4000, ], A[A$n == 4000, ])   # seed 1: HS (E38) + FIXED ADMM (E42 A)
C1 <- cbind(seed = 1L, cell(E40, E38[E38$method == "H" & E38$n == 4000, ], s1comp))
CC <- rbind(C1, C2); CC <- CC[order(CC$seed, CC$baseline, CC$noise, CC$tau), ]
stopifnot(all(CC$same_y), nrow(CC) == 66L)
write.csv(CC, file.path(OD, "e42_cells_seed1_seed2.csv"), row.names = FALSE)
bench <- function(d) data.frame(cells = nrow(d), gm_k1e4_comp = gm(d$r_k1e4_comp), wins_k1e4 = sum(d$r_k1e4_comp < 1), gm_k1e3_comp = gm(d$r_k1e3_comp),
  wins_k1e3 = sum(d$r_k1e3_comp < 1), gm_k1e4_k1e3 = gm(d$r_k1e4_k1e3), k1e4_better = sum(d$r_k1e4_k1e3 < 1))
SB <- rbind(do.call(rbind, lapply(split(C2, C2$baseline), function(d) cbind(scope = "seed 2", benchmark = d$baseline[1], bench(d)))),
            do.call(rbind, lapply(split(C1, C1$baseline), function(d) cbind(scope = "seed 1 (fixed ADMM)", benchmark = d$baseline[1], bench(d)))),
            do.call(rbind, lapply(split(CC, CC$baseline), function(d) cbind(scope = "seeds 1+2", benchmark = d$baseline[1], bench(d)))))
write.csv(SB, file.path(OD, "e42_summary.csv"), row.names = FALSE)
options(width = 250)
cat("=== ADMM fix counts (seed 1) ===\n"); print(S1, row.names = FALSE, digits = 3)
cat("=== ADMM fix, cells with any change or problem ===\n")
print(F1[F1$boundary_old %in% 1 | F1$boundary_fix_new | F1$failed_old %in% 1:99 | F1$failed_new > 0 | F1$ext_up > 0, ], row.names = FALSE, digits = 3)
cat("=== benchmarks ===\n"); print(SB, row.names = FALSE, digits = 3)
cat("=== air ===\n"); print(CC[CC$baseline == "AIR", c("seed", "tau", "mse_k1e4", "mse_k1e3", "mse_comp", "mad_k1e4", "mad_k1e3", "mad_comp", "cov_k1e4", "cov_k1e3",
  "floor_k1e4", "floor_k1e3", "lam_over_ell_k1e4")], row.names = FALSE, digits = 3)
cat("=== by noise (seed 2) ===\n"); print(aggregate(cbind(r_k1e4_comp, r_k1e3_comp, r_k1e4_k1e3) ~ baseline + noise, C2, gm), digits = 3)
cat("=== floor / lambda (seed 2) ===\n"); print(aggregate(cbind(floor_k1e4, floor_k1e3, lam_over_ell_k1e4, lam_over_ell_k1e3) ~ baseline + noise, C2, function(v) round(c(min(v), max(v)), 3)))
cat("=== diagnostics (seed 2) ===\n"); print(sapply(C2[, c("acc_k1e4", "acc_k1e3", "ess_theta_k1e4", "ess_theta_k1e3", "ess_loglam_k1e4", "ess_loglam_k1e3", "fit_s_k1e4", "fit_s_k1e3")], range))
