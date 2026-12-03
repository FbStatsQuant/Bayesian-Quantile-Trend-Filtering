# E-T21 diagnostic I4 read (HQ P8 12-03; diagnostic, no pass/fail): P2 VS n4000 seed 1 chains 0-1 with asis_q = c(25, 50, 100) (out_i4/)
# against v1's P2 VS n4000 chains 0-1 with asis_q "fixed" = c(10, 20, 40) (out/). Base R + coda; run in a Slurm job on NOTS.
# Usage: Rscript --vanilla i4_read.R RUN_DIR CPU_CSV      CPU_CSV: file,coreh (Slurm TotalCPU) for the four files.
# Per chain: ESS of lambda, U, loglik (raw and per core-h; saved by the runner) and of the theta 5th percentile; q, lambda~, eq ratio,
# MSE. Over the 2 chains: classic split-R-hat (4 halves) for U, loglik, lambda, sigma, max over the 41 traced theta; pooled MSE.
args <- commandArgs(TRUE); stopifnot(length(args) == 2L); run <- args[1]; cpu <- read.csv(args[2], stringsAsFactors = FALSE)
split_rhat <- function(chs) {
  hs <- unlist(lapply(chs, function(x) { h <- length(x) %/% 2L; list(x[seq_len(h)], x[h + seq_len(h)]) }), recursive = FALSE)
  n <- length(hs[[1]]); W <- mean(vapply(hs, var, 0)); B <- n * var(vapply(hs, mean, 0))
  if (!is.finite(W) || W == 0) return(NA_real_); sqrt(((n - 1) / n * W + B / n) / W)
}
arms <- list(`v1 fixed {10,20,40}` = file.path(run, "out", sprintf("P2_VS_n4000_s1_ch%d.rds", 0:1)),
             `I4 {25,50,100}`      = file.path(run, "out_i4", sprintf("P2i4_VS_n4000_s1_ch%d.rds", 0:1)))
for (lab in names(arms)) {
  g <- lapply(arms[[lab]], readRDS)
  stopifnot(identical(vapply(g, function(r) as.integer(r$chain_seed), 0L), c(30021L, 130021L)), identical(g[[1]]$truth, g[[2]]$truth))
  cat(sprintf("\n== %s\n", lab))
  for (r in g) {
    h <- cpu$coreh[cpu$file == paste0(r$id, ".rds")]; stopifnot(length(h) == 1L)
    l <- r$lambda_post; qs <- vapply(split(l, rep(1:4, each = length(l) %/% 4L)), median, 0)
    cat(sprintf("  chain %d | core-h %.3f | q %d | lambda~burn %.4g | lambda~ %.4g | eq ratio %.3f | quarter Q4/Q1 %.3f | MSE %.4g\n",
      r$chain, h, r$line_q, r$line_lambda_tilde, median(l), r$line_lambda_tilde / median(l), qs[4] / qs[1], r$mse))
    cat(sprintf("     ESS lambda %.0f (%.0f/core-h) | U %.0f (%.0f) | loglik %.0f (%.0f) | theta p05 %.0f (%.0f) | acc %.3f | delta %.3g\n",
      r$ess_lambda_full, r$ess_lambda_full / h, r$ess_SD_full, r$ess_SD_full / h, r$ess_loglik_full, r$ess_loglik_full / h,
      r$ess_theta_full_p05, r$ess_theta_full_p05 / h, r$acc_post, r$delta_final))
  }
  est <- (g[[1]]$est + g[[2]]$est) / 2
  rth <- max(vapply(seq_along(g[[1]]$theta_idx), function(j) split_rhat(lapply(g, function(r) r$theta_trace[, j])), 0))
  cat(sprintf("  2-chain split-R-hat: U %.4f | loglik %.4f | lambda %.4f | sigma %.4f | theta max %.4f | pooled MSE %.4g\n",
    split_rhat(lapply(g, `[[`, "SD_post")), split_rhat(lapply(g, `[[`, "loglik_post")), split_rhat(lapply(g, `[[`, "lambda_post")),
    split_rhat(lapply(g, `[[`, "sigma_post")), rth, mean((est - g[[1]]$truth)^2)))
}
