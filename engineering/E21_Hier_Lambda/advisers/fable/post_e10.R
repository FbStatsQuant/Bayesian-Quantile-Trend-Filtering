# E-21 adviser "fable": two-chain summary of the E-10 case.  Usage: Rscript post_e10.R <tag chain 1> <tag chain 2>
# Split R-hat (2 chains x 2 halves) for every theta coordinate (from the per-half means/variances saved by run_fit4.R), for the
# first 40 mode coordinates, log lambda, sigma, ||D theta||_1 and the Delta^2 functional; chain gap in units of the band half-width.
a_ <- commandArgs(TRUE); dir <- "/home/fb31/bqtf-wt-e21/engineering/E21_Hier_Lambda/advisers/fable/out"
r <- lapply(a_[1:2], function(t) readRDS(file.path(dir, paste0(t, ".rds"))))
rhat_ms <- function(M, V, nn) { W <- colMeans(V); B <- apply(M, 2, var); sqrt((nn - 1) / nn + B / W) }       # M, V: segments x params
M <- rbind(r[[1]]$half_mean, r[[2]]$half_mean); V <- rbind(r[[1]]$half_var, r[[2]]$half_var); nn <- r[[1]]$half_n[1]
rh <- rhat_ms(M, V, nn)
split4 <- function(x1, x2) { h <- length(x1) %/% 2; S <- list(x1[1:h], x1[(h + 1):(2 * h)], x2[1:h], x2[(h + 1):(2 * h)])
  rhat_ms(matrix(sapply(S, mean), ncol = 1), matrix(sapply(S, var), ncol = 1), h) }
post <- function(x) x$lam_trace[(x$burn + 1):x$sweeps]
rh_modes <- sapply(1:40, function(j) split4(r[[1]]$Ctrace[, j], r[[2]]$Ctrace[, j]))
hw <- (r[[1]]$band[2, ] - r[[1]]$band[1, ] + r[[2]]$band[2, ] - r[[2]]$band[1, ]) / 4; gap <- abs(r[[1]]$est - r[[2]]$est) / hw
ess2 <- function(f) sum(sapply(r, f))
cat(sprintf("%s + %s | n %d | sweeps %d burn %d | seconds %.0f / %.0f | acc %.3f / %.3f | delta %.2e / %.2e\n", a_[1], a_[2], r[[1]]$n, r[[1]]$sweeps, r[[1]]$burn,
            r[[1]]$seconds, r[[2]]$seconds, r[[1]]$acc_post, r[[2]]$acc_post, r[[1]]$delta_final, r[[2]]$delta_final))
cat(sprintf("  lambda median %.3g / %.3g  [2.5%%, 97.5%%] = [%.3g, %.3g] / [%.3g, %.3g]\n", r[[1]]$lambda_q[3], r[[2]]$lambda_q[3], r[[1]]$lambda_q[1], r[[1]]$lambda_q[5], r[[2]]$lambda_q[1], r[[2]]$lambda_q[5]))
cat(sprintf("  theta split R-hat over all %d coordinates: median %.3f | 90%% %.3f | max %.3f | share > 1.1: %.3f\n", length(rh), median(rh), quantile(rh, .9), max(rh), mean(rh > 1.1)))
cat(sprintf("  mode-coordinate split R-hat: null %s | modes 4-10 %s | modes 11-40 max %.2f\n", paste(sprintf("%.2f", rh_modes[1:3]), collapse = "/"),
            paste(sprintf("%.2f", rh_modes[4:10]), collapse = "/"), max(rh_modes[11:40])))
cat(sprintf("  split R-hat: log lambda %.3f | sigma %.3f | ||D theta||_1 %.3f | Delta^2 %.3f\n", split4(log(post(r[[1]])), log(post(r[[2]]))),
            split4(r[[1]]$sigma_trace, r[[2]]$sigma_trace), split4(r[[1]]$SD_trace, r[[2]]$SD_trace), split4(r[[1]]$d2_trace, r[[2]]$d2_trace)))
cat(sprintf("  chain gap |est1 - est2| / band half-width: median %.2f | max %.2f\n", median(gap), max(gap)))
cat(sprintf("  ESS (sum of 2 chains): null %s | modes 4-10 %s | theta med %.0f + %.0f, min %.0f / %.0f | complement med %.0f / %.0f min %.0f / %.0f | Delta^2 %.0f | ||D theta||_1 %.0f | log lambda %.0f\n",
            paste(sprintf("%.0f", r[[1]]$null_ess + r[[2]]$null_ess), collapse = "/"), paste(sprintf("%.0f", r[[1]]$modes$ess[4:10] + r[[2]]$modes$ess[4:10]), collapse = "/"),
            r[[1]]$theta_ess_med, r[[2]]$theta_ess_med, r[[1]]$theta_ess_min, r[[2]]$theta_ess_min, r[[1]]$comp_ess_med, r[[2]]$comp_ess_med, r[[1]]$comp_ess_min, r[[2]]$comp_ess_min,
            ess2(function(x) x$d2_ess), ess2(function(x) x$SD_ess), ess2(function(x) x$lambda_ess)))
mse <- sapply(r, function(x) mean((x$est - x$truth)^2)); cat(sprintf("  MSE of the posterior mean vs truth: %.3e / %.3e | mean Delta^2 %.3e / %.3e\n", mse[1], mse[2], r[[1]]$d2_mean, r[[2]]$d2_mean))
cat(sprintf("  modes 41-80 ESS (chain 1): min %.0f median %.0f\n", min(r[[1]]$modes$ess[41:80]), median(r[[1]]$modes$ess[41:80])))
