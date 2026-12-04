# E-T21 shared harness reader (ED head). Post-processing only (base R + no fits). Run on NOTS as a small read job.
# Usage: Rscript --vanilla harness_read.R OUT_DIR MANIFEST SUMMARY_PREFIX
# Writes SUMMARY_PREFIX_cells.csv (one row per prior x baseline x n x tau x data_seed: chains pooled) and SUMMARY_PREFIX_table.csv
# (one row per prior x baseline x n x tau: averaged over data seeds, with ratios to G and to the best prior), and prints a short log.
# Metrics (HQ E31 deliverable): MSE of the pooled posterior mean; MSE / MSE(G) and / MSE(best prior) in the same cell and seed; coverage and
# band width (CHAIN-AVERAGE of per-chain 95% pointwise bands, exploratory); split-R-hat (BDA3) over chains for U, loglik, lambda, sigma and
# the max over 41 traced theta indices; pooled ESS for U, lambda, loglik, theta p05 and per second of total runtime; runtime; lambda floor and
# lower-tail activity (share of retained lambda < ell_n and < 1.01 ell_n); burn-in drift (median burn lambda / retained median); failures.
args <- commandArgs(TRUE); stopifnot(length(args) == 3L)
out <- args[1]; man <- read.csv(args[2], stringsAsFactors = FALSE); pre <- args[3]
rhat <- function(chs) { chs <- Filter(function(x) length(x) > 3L, chs); if (length(chs) < 2L) return(NA_real_)
  hs <- unlist(lapply(chs, function(x) { h <- length(x) %/% 2L; list(x[seq_len(h)], x[h + seq_len(h)]) }), recursive = FALSE)
  m <- min(lengths(hs)); hs <- lapply(hs, `[`, seq_len(m)); W <- mean(vapply(hs, var, 0)); B <- m * var(vapply(hs, mean, 0))
  if (!is.finite(W) || W == 0) return(NA_real_); sqrt(((m - 1) / m * W + B / m) / W) }
R <- list(); miss <- character()
for (i in seq_len(nrow(man))) { f <- file.path(out, paste0(man$task[i], ".rds")); if (file.exists(f)) R[[man$task[i]]] <- readRDS(f) else miss <- c(miss, man$task[i]) }
cat(sprintf("harness_read: %d of %d result files present; %d missing\n", length(R), nrow(man), length(miss)))
if (length(miss)) cat("  missing:", paste(head(miss, 20), collapse = ", "), if (length(miss) > 20) "..." else "", "\n")
man$key <- with(man, paste(prior, sigma_mode, rough, baseline, n, tau, data_seed, sep = "|"))   # learned and fixed-sigma arms are separate cells
cells <- list()
for (k in unique(man$key)) {
  rows <- man[man$key == k, ]; rr <- R[intersect(rows$task, names(R))]
  ok <- Filter(function(r) is.na(r$error), rr); err <- Filter(function(r) !is.na(r$error), rr)
  base <- rows[1, c("prior", "baseline", "n", "tau", "data_seed")]
  if (length(rr) && length(unique(lapply(rr, `[[`, "y"))) > 1L) stop("cell ", k, ": chains disagree on the data y")
  if (!length(ok)) { cells[[k]] <- cbind(base, n_chains = 0L, n_fail = length(err), n_missing = nrow(rows) - length(rr),
                       error = if (length(err)) err[[1]]$error else "missing", stringsAsFactors = FALSE); next }
  g <- function(f) vapply(ok, function(r) as.numeric(r[[f]]), 0)
  est <- Reduce(`+`, lapply(ok, `[[`, "est")) / length(ok); truth <- ok[[1]]$truth
  essT <- Reduce(`+`, lapply(ok, `[[`, "ess_theta")); secs <- sum(g("seconds"))
  rth <- vapply(seq_along(ok[[1]]$theta_idx), function(j) rhat(lapply(ok, function(r) r$theta_trace[, j])), 0)
  cells[[k]] <- cbind(base, data.frame(n_chains = length(ok), n_fail = length(err), n_missing = nrow(rows) - length(rr),
    error = if (length(err)) err[[1]]$error else NA_character_,
    sigma_mode = ok[[1]]$sigma_mode, sigma_fixed = if (is.null(ok[[1]]$sigma_fixed)) NA_real_ else ok[[1]]$sigma_fixed, rough = ok[[1]]$rough,
    mse = mean((est - truth)^2), coverage_chainavg = mean(g("coverage")), width_chainavg = mean(g("band_width")),
    rhat_U = rhat(lapply(ok, `[[`, "U_post")), rhat_loglik = rhat(lapply(ok, `[[`, "loglik_post")), rhat_lambda = rhat(lapply(ok, `[[`, "lambda_post")), rhat_loglambda = rhat(lapply(ok, function(r) log(r$lambda_post))),
    rhat_sigma = if (ok[[1]]$sigma_mode == "fixed") NA_real_ else rhat(lapply(ok, `[[`, "sigma_post")), rhat_theta_max = max(rth, na.rm = TRUE),
    ess_U = sum(g("ess_U")), ess_lambda = sum(g("ess_lambda")), ess_loglik = sum(g("ess_loglik")), ess_theta_p05 = unname(quantile(essT, .05)),
    runtime_s = secs, ess_U_per_s = sum(g("ess_U")) / secs, ess_lambda_per_s = sum(g("ess_lambda")) / secs, ess_theta_p05_per_s = unname(quantile(essT, .05)) / secs,
    lambda_median = median(unlist(lapply(ok, `[[`, "lambda_post"))), ell = ok[[1]]$ell,
    share_below_ell = mean(g("share_below_ell")), share_below_1.01ell = mean(g("share_below_1.01ell")),
    burn_ratio_max = max(abs(log(g("burn_ratio")))) , q_min = min(g("line_q")), q_max = max(g("line_q")),
    acc_min = min(g("acc_post")), sigma_guard = sum(g("n_sigma_guard")), nonfinite = any(vapply(ok, `[[`, NA, "nonfinite")),
    kernel_md5 = paste(unique(vapply(ok, `[[`, "", "kernel_md5")), collapse = ";"), stringsAsFactors = FALSE))
}
C <- do.call(rbind, lapply(cells, function(x) { for (nm in setdiff(names(cells[[which.max(vapply(cells, ncol, 0L))]]), names(x))) x[[nm]] <- NA; x }))
C$burn_ratio_max <- exp(C$burn_ratio_max)                                    # max over chains of max(r, 1/r)
gkey <- with(C, paste(sigma_mode, baseline, n, tau, data_seed, sep = "|")); C$mse_ratio_G <- NA_real_; C$mse_ratio_best <- NA_real_   # like for like: same sigma mode
for (gk in unique(gkey)) { ix <- which(gkey == gk); mG <- C$mse[ix][C$prior[ix] == "G"]; mb <- suppressWarnings(min(C$mse[ix], na.rm = TRUE))
  if (length(mG) == 1L && is.finite(mG)) C$mse_ratio_G[ix] <- C$mse[ix] / mG; if (is.finite(mb)) C$mse_ratio_best[ix] <- C$mse[ix] / mb }
# Cross-mode comparator (HQ 12-04): every arm's MSE relative to the PRODUCTION comparator, G with sigma learned, in the same cell and seed.
C$mse_ratio_G_learned <- NA_real_
ck <- with(C, paste(baseline, n, tau, data_seed, sep = "|"))
for (k in unique(ck)) { ix <- which(ck == k); mG <- C$mse[ix][C$prior[ix] == "G" & C$sigma_mode[ix] == "learned"]
  if (length(mG) == 1L && is.finite(mG)) C$mse_ratio_G_learned[ix] <- C$mse[ix] / mG }
# P5 diagnostic (HQ 12-04): posterior lambda against ell_n and against G's posterior lambda (does P5 behave like a fixed-lambda arm?)
C$lambda_over_ell <- C$lambda_median / C$ell
C$lambda_over_G <- NA_real_
for (k in unique(ck)) { ix <- which(ck == k); lG <- C$lambda_median[ix][C$prior[ix] == "G" & C$sigma_mode[ix] == "learned"]
  if (length(lG) == 1L) C$lambda_over_G[ix] <- C$lambda_median[ix] / lG }
write.csv(C, paste0(pre, "_cells.csv"), row.names = FALSE)
tk <- with(C, paste(prior, sigma_mode, rough, baseline, n, tau, sep = "|"))
agg <- function(v) c(mean = mean(v, na.rm = TRUE), min = suppressWarnings(min(v, na.rm = TRUE)), max = suppressWarnings(max(v, na.rm = TRUE)))
T <- do.call(rbind, lapply(unique(tk), function(k) { x <- C[tk == k, ]
  data.frame(prior = x$prior[1], rough = x$rough[1], baseline = x$baseline[1], n = x$n[1], tau = x$tau[1], n_seeds = nrow(x), chains = sum(x$n_chains), failures = sum(x$n_fail),
    sigma_mode = x$sigma_mode[1], mse = mean(x$mse), mse_ratio_G_learned_mean = mean(x$mse_ratio_G_learned, na.rm = TRUE), lambda_over_ell = mean(x$lambda_over_ell), lambda_over_G = mean(x$lambda_over_G, na.rm = TRUE), mse_ratio_G_mean = agg(x$mse_ratio_G)[["mean"]], mse_ratio_G_min = agg(x$mse_ratio_G)[["min"]],
    mse_ratio_G_max = agg(x$mse_ratio_G)[["max"]], mse_ratio_best_mean = mean(x$mse_ratio_best, na.rm = TRUE), coverage_chainavg = mean(x$coverage_chainavg),
    rhat_max = max(c(x$rhat_U, x$rhat_loglik, x$rhat_lambda, x$rhat_sigma, x$rhat_theta_max), na.rm = TRUE), rhat_loglambda_max = max(x$rhat_loglambda, na.rm = TRUE),
    ess_U_min = min(x$ess_U), ess_lambda_min = min(x$ess_lambda), ess_theta_p05_per_s = mean(x$ess_theta_p05_per_s), ess_U_per_s = mean(x$ess_U_per_s),
    runtime_s_per_chain = sum(x$runtime_s) / sum(x$n_chains), share_below_ell = mean(x$share_below_ell), burn_ratio_max = max(x$burn_ratio_max),
    stringsAsFactors = FALSE) }))
write.csv(T, paste0(pre, "_table.csv"), row.names = FALSE)
cat(sprintf("harness_read: %d cells, %d table rows; failures %d; wrote %s_cells.csv and %s_table.csv\n", nrow(C), nrow(T), sum(C$n_fail, na.rm = TRUE), pre, pre))
