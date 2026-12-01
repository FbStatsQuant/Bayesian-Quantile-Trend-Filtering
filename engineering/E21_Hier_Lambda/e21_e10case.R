# E-21: the E-10 case (VS, tau = 0.5, n = 2000, Normal noise, data seed 1, lambda ~ Gamma(1, 1e-5), spline ASIS q "fixed" = {10, 20, 40},
# chain seeds 1001/1002, 30k sweeps / 10k burn) on the branch sampler, Block 1c (null_gibbs) off vs on. Call as engineering/E10_Lambda_Mixing/e10_run.R
# does; current branch globals otherwise, so absolute numbers need not reproduce E-10's.
# Usage: Rscript e21_e10case.R CODE_DIR OUT_DIR CHAIN(1|2) NG(0|1) [SWEEPS BURN]
suppressPackageStartupMessages(library(coda))
a <- commandArgs(TRUE); code <- normalizePath(a[1]); out <- a[2]; ch <- as.integer(a[3]); ng <- a[4] == "1"
source(file.path(code, "engineering", "E21_Hier_Lambda", "e21_run.R")); e21_load_sampler(code)
if (length(a) >= 6) { gibbs_iter <- as.integer(a[5]); gibbs_burn <- as.integer(a[6]) } else { gibbs_iter <- 30000L; gibbs_burn <- 10000L }
dir.create(out, showWarnings = FALSE, recursive = TRUE)
n <- 2000L; tau <- 0.5; order <- 2L
dat <- simulate_data(1, n, tau, "VS", "Normal")
set.seed(1000 + ch)
fit <- gibbs_pmala_aug(dat$y, tau, order, 1, 1e-5, 0.1, 0.1, gibbs_iter, gibbs_burn, delta_init, lambda_init,
                       adapt_target, adapt_gain, adapt_kappa, delta_bounds, tf_control,
                       metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter,
                       mh = mh_correct, adapt = adapt_delta, init = theta_init, warm = warm_sweeps, gamma_warm = gamma_warm,
                       K = K_theta, asis = TRUE, tol = admm_tol, prior_scale = "none", cmap = FALSE,
                       kappa = kappa_metric, adapt_all = adapt_all, asis_q = "fixed", verbose = FALSE, null_gibbs = ng)
post <- (gibbs_burn + 1):gibbs_iter; TH <- fit$theta; H <- nrow(TH) %/% 2
est <- colMeans(TH); q <- apply(TH, 2, quantile, c(.025, .975))
ess_th <- as.numeric(effectiveSize(TH))
Q <- null_basis(n, order); cn <- TH %*% Q
d2 <- rowMeans((TH - rep(dat$truth, each = nrow(TH)))^2)
pts <- round(n * c(0.1, 0.3, 0.5, 0.7, 0.9))
id <- sprintf("e10case_VS_t050_n2000_c%d_%s", ch, if (ng) "ng" else "base")
res <- list(id = id, chain = ch, null_gibbs = ng, seconds = fit$seconds, acc_post = fit$acc_post, delta_final = fit$delta_final,
            lambda = fit$lambda, sigma = fit$sigma, theta_pts = TH[, pts], pts = pts, null_trace = cn, d2_trace = d2,
            est = est, lo = q[1, ], hi = q[2, ], truth = dat$truth, ess_th = ess_th,
            half_mean = cbind(colMeans(TH[1:H, ]), colMeans(TH[(H + 1):(2 * H), ])),
            half_var = cbind(apply(TH[1:H, ], 2, var), apply(TH[(H + 1):(2 * H), ], 2, var)), half_len = H,
            mse = mean((est - dat$truth)^2), coverage = mean(dat$truth >= q[1, ] & dat$truth <= q[2, ]), width = mean(q[2, ] - q[1, ]),
            lam_ess = as.numeric(effectiveSize(fit$lambda[post])), sig_ess = as.numeric(effectiveSize(fit$sigma[post])),
            null_ess = as.numeric(effectiveSize(cn)), d2_ess = as.numeric(effectiveSize(d2)))
saveRDS(res, file.path(out, paste0(id, ".tmp.rds"))); file.rename(file.path(out, paste0(id, ".tmp.rds")), file.path(out, paste0(id, ".rds")))
cat(sprintf("%s | %.1f min | acc %.3f | delta %.2e | lam med %.3g ESS %.0f | null ESS %s | theta ESS min %.1f med %.0f | d2 ESS %.0f | MSE %.3e | cov %.3f\n",
            id, fit$seconds / 60, fit$acc_post, fit$delta_final, median(fit$lambda[post]), res$lam_ess,
            paste(round(res$null_ess), collapse = "/"), min(ess_th), median(ess_th), res$d2_ess, res$mse, res$coverage))
