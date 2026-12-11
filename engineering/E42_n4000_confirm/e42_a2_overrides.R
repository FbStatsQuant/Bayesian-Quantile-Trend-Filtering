# E42 Amendment A2 addendum (clerical): override rows for the 6 n = 4000 runaway ADMM fits, from the A2 replay (diag job 3189847) and the A2 smoke
# (job 3189861: S Beta 4000 .05 s1 -> pick log lambda 13.0, df 9, MSE 1.322e-4 = E38's pinned fit at the same lambda, same solve).
# The 5 other fits keep their pick (MSE unchanged); only failed-point counts, extension steps and stop reason change. Run from the repo root.
D <- "engineering/E42_n4000_confirm/results_3186341_3186342"
E38 <- read.csv("engineering/E38_Scaling_k1e3/results_3182823_3182824/per_task.csv"); o <- E38[E38$task == "e38_S_ADMM_Beta_n4000_t05_s1", ]
stopifnot(nrow(o) == 1L, abs(o$MSE - 0.0001322) < 5e-8, abs(log(o$admm_lambda) - 13) < 1e-9)
A <- read.csv(file.path(D, "summary_A/per_task.csv")); B <- read.csv(file.path(D, "summary_B/per_task.csv")); AB <- rbind(A, B[, names(A)])
X <- data.frame(task = c("e42_S_ADMM_Beta_n4000_t05_s1", "e42_S_ADMM_Beta_n4000_t95_s1", "e42_S_ADMM_Mixed_n4000_t05_s1", "e42_S_ADMM_Mixed_n4000_t95_s1",
                         "e42_S_ADMM_Normal_n4000_t95_s1", "e42_S_ADMM_Normal_n4000_t95_s2"),
  admm_failed_points = c(2L, 3L, 4L, 2L, 4L, 3L), admm_ext_up = 2L, admm_ext_stop = "ext_failed", admm_grid_points = 27L, admm_boundary_fix = TRUE)
r <- AB[match(X$task, AB$task), ]; stopifnot(!anyNA(r$task), all(r$admm_ext_stop == "cap_top"))
X$MSE <- r$MSE; X$MAD <- r$MAD; X$admm_log_lambda <- r$admm_log_lambda; X$admm_df <- r$admm_df
X$MSE[1] <- o$MSE; X$MAD[1] <- o$MAD; X$admm_log_lambda[1] <- 13; X$admm_df[1] <- o$admm_df
write.csv(X, file.path(D, "a2_overrides.csv"), row.names = FALSE); print(X)
