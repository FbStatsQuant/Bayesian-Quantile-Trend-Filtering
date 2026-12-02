# E-21 line-rule confirmation (Theory 12-02 reading rule): split-R-hat across chains from capdiag_run.R outputs.
# Usage: Rscript --vanilla rhat_chains.R <file1.rds> <file2.rds> [...]. Each chain is split in half; R-hat is the split-R-hat of
# Gelman et al. (BDA3, eq. 11.4) on the 2 x (number of chains) halves, for lambda, log lambda, ||D theta||_1 and the working
# log-likelihood. Base R only (no coda), so it also runs on the PC.
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) >= 2L)
rs <- lapply(args, readRDS)
stopifnot(all(vapply(rs, function(r) !is.null(r$lambda_post), logical(1))), length(unique(vapply(rs, function(r) r$case, ""))) == 1L)
halves <- function(x) { h <- length(x) %/% 2L; list(x[seq_len(h)], x[h + seq_len(h)]) }
rhat <- function(get) {
  X <- do.call(cbind, unlist(lapply(rs, function(r) halves(get(r))), recursive = FALSE)); n <- nrow(X)
  W <- mean(apply(X, 2L, var)); B <- n * var(colMeans(X)); sqrt(((n - 1) / n * W + B / n) / W)
}
cat(sprintf("%s | chains %s | split-R-hat lambda %.4f | log lambda %.4f | ||Dth||_1 %.4f | loglik %.4f\n", rs[[1]]$case,
            paste(vapply(rs, function(r) as.character(if (is.null(r$chain)) 0L else r$chain), ""), collapse = ","),
            rhat(function(r) r$lambda_post), rhat(function(r) log(r$lambda_post)), rhat(function(r) r$SD_post), rhat(function(r) r$loglik_post)))
for (r in rs) cat(sprintf("  chain %s: line_q %d (burn %d), lambda~burn %.4g, sigma~burn %.3g | lambda~ %.4g | sigma~ %.3g | theta ESS med %.0f p05 %.0f | ||Dth|| ESS %.0f | lambda ESS %.0f | mse %.4g | %.0f s | theta ESS/core-h %.0f\n",
  as.character(if (is.null(r$chain)) 0L else r$chain), r$line_q, r$line_q_burn, r$line_lambda_tilde,
  if (is.null(r$line_sigma_tilde)) NA_real_ else r$line_sigma_tilde, r$lambda_median, if (is.null(r$sigma_median)) NA_real_ else r$sigma_median,r$ess_theta_full[["Median"]], r$ess_theta_full_p05,
  r$ess_SD_full, r$ess_lambda_full, r$mse, r$seconds, r$ess_theta_full[["Median"]] / (r$seconds / 3600)))
