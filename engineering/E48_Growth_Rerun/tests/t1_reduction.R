# E48 T1 (exact reduction): with one child per grid point (g = 1..n) the grouped sampler gibbs_grp must give draws identical() to H's
# gibbs_pmala_aug called through E33 air_fit(), on simulated data, same seed and settings (H+P2, kappa = 1e-3, line_c 1.1).
# Usage: Rscript --vanilla t1_reduction.R CODE E48_DIR [n iter burn]
args <- commandArgs(trailingOnly = TRUE); code <- normalizePath(args[1]); e48 <- normalizePath(args[2])
nn <- if (length(args) >= 3) as.integer(args[3]) else 200L; iter <- if (length(args) >= 4) as.integer(args[4]) else 2000L
burn <- if (length(args) >= 5) as.integer(args[5]) else 1000L
source(file.path(e48, "gibbs_grp.R")); md5 <- e48_load_H(code, kappa = 1e-3)
cmp_fields <- c("theta", "lambda", "sigma", "delta", "acc", "SD", "b", "line_q", "line_q_burn", "line_lambda_tilde", "line_sigma_tilde",
                "p4_floor", "prior_rate", "acc_post", "delta_final", "sigma0", "lambda_hold_until", "n_ipm_fallback", "n_sigma_guard", "final")
res <- list()
for (cs in list(list(tau = 0.5, base = "VS", seed = 11L), list(tau = 0.1, base = "VS", seed = 12L), list(tau = 0.9, base = "PC", seed = 13L))) {
  dat <- simulate_data(cs$seed, nn, cs$tau, cs$base, "Normal"); y <- dat$y
  chain_seed <- 4800L + cs$seed
  rh <- air_fit(y, cs$tau, "P2", 0L, iter, burn, chain_seed, 1.1)
  rg <- grp_fit(y, seq_len(nn), cs$tau, 0L, iter, burn, chain_seed, 1.1)
  stopifnot(!inherits(rh$fit, "error"), !inherits(rg$fit, "error"))
  same <- vapply(cmp_fields, function(f) identical(rh$fit[[f]], rg$fit[[f]]), TRUE)
  cat(sprintf("T1 n %d tau %.1f %s: %d sweeps (burn %d) | identical: %s | %s | ell %.1f lam med %.1f floor share %.3f line_q %d->%d | H %.1fs grp %.1fs\n",
      nn, cs$tau, cs$base, iter, burn, all(same), if (all(same)) "all fields" else paste(names(same)[!same], collapse = ","),
      rh$ell, median(rh$fit$lambda[(burn + 1):iter]), mean(rh$fit$lambda[(burn + 1):iter] < 1.01 * rh$ell), rh$fit$line_q_burn, rh$fit$line_q,
      rh$timing$call_seconds, rg$seconds))
  if (!all(same)) for (f in names(same)[!same]) cat("   ", f, "max abs diff", tryCatch(max(abs(unlist(rh$fit[[f]]) - unlist(rg$fit[[f]]))), error = function(e) NA), "\n")
  res[[length(res) + 1L]] <- data.frame(n = nn, tau = cs$tau, baseline = cs$base, seed = cs$seed, iter = iter, burn = burn, identical = all(same),
    ell = rh$ell, lambda_median = median(rh$fit$lambda[(burn + 1):iter]), line_q = rh$fit$line_q, secs_H = rh$timing$call_seconds, secs_grp = rg$seconds)
}
res <- do.call(rbind, res); print(res)
if (length(args) >= 6) write.csv(res, args[6], row.names = FALSE)
cat(if (all(res$identical)) "T1 PASS\n" else "T1 FAIL\n"); quit(status = if (all(res$identical)) 0L else 1L)
