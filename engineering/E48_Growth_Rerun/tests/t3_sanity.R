# E48 T3 (posterior sanity): short grouped fits on the growth data; the fraction of children below the posterior-mean curve should be
# close to tau. Usage: Rscript --vanilla t3_sanity.R CODE E48_DIR SEX ITER BURN SCALE N_PRIOR TAUS(comma) [OUT.rds]
args <- commandArgs(trailingOnly = TRUE); code <- normalizePath(args[1]); e48 <- normalizePath(args[2])
sex <- args[3]; iter <- as.integer(args[4]); burn <- as.integer(args[5]); scl <- args[6]; np <- args[7]; taus <- as.numeric(strsplit(args[8], ",")[[1]])
source(file.path(e48, "gibbs_grp.R")); source(file.path(e48, "e48_common.R")); md5 <- e48_load_H(code, kappa = 1e-3)
dat <- e48_growth_data(file.path(code, "applications", "Growth", "data", "fdgs.csv"), sex)
out <- list()
for (tau in taus) {
  run <- e48_fit_one(dat, tau, 0L, iter, burn, 1.1, np, scl); stopifnot(!inherits(run$fit, "error"))
  S <- e48_summarise(run, dat, tau, iter, burn, run$center, run$scale)
  cat(sprintf("T3 %s tau %.1f scale %s n_prior %s | %d/%d | frac below %.4f | ell %.4g lam med %.4g (= %.3g ell) floor share %.3f | sigma %.4f | acc %.3f | ESS loglam %.0f | line_q %d | %.0f s = %.4f s/sweep\n",
    sex, tau, scl, np, iter, burn, S$frac_below, run$ell, S$lambda_median, S$lambda_median_over_ell, S$floor_share, S$sigma_mean, S$acc_post,
    S$ess_log_lambda, S$line_q, run$seconds, run$seconds / iter))
  out[[as.character(tau)]] <- list(S = S[setdiff(names(S), "theta_thin")], ell = run$ell, seconds = run$seconds, scale = scl, n_prior = np)
}
if (length(args) >= 9) saveRDS(out, args[9])
