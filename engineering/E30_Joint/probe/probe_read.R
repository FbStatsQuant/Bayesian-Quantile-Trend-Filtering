# E30 mixing PROBE reader (PC, 12-07). NOT the validation reader: it computes no gate, it only reports per-level diagnostics of short runs.
# Usage: Rscript --vanilla probe_read.R OUT MANIFEST PREFIX [JOINT_READ_R]
# The diagnostics (rank-normalised split-R-hat, bulk / tail ESS, pooled bands) are the frozen reader's OWN functions, parsed out of
# engineering/E30_Joint/joint_read.R (sha256 4dcfa473) and evaluated unchanged; this file only adds the per-quantity breakdown,
# ESS per second and the linear ESS extrapolation to 30k/10k and 60k/20k.
`%||%` <- function(a, b) if (is.null(a)) b else a
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) >= 3L)
out <- args[1]; man <- read.csv(args[2], stringsAsFactors = FALSE, colClasses = c(levels = "character")); pref <- args[3]
jr <- if (length(args) >= 4L) args[4] else "../joint_read.R"
ex <- as.list(parse(jr, keep.source = FALSE)); want <- c("zr", "splitc", "rhat0", "rhat", "ess_mc", "ess_bulk", "ess_tail", "pool_band")
for (e in ex) if (is.call(e) && identical(e[[1L]], quote(`<-`)) && is.name(e[[2L]]) && as.character(e[[2L]]) %in% want) eval(e, globalenv())
stopifnot(all(vapply(want, exists, TRUE)))
man$key <- paste(man$baseline, man$noise, man$levels, man$data_seed, sep = "|")
rows <- list(); chrows <- list(); lamrows <- list()
for (k in unique(man$key)) {
  mk <- man[man$key == k, ]; rr <- list()
  for (i in seq_len(nrow(mk))) { f <- file.path(out, paste0(mk$task[i], ".rds")); if (!file.exists(f)) next; r <- readRDS(f)
    chrows[[length(chrows) + 1L]] <- data.frame(task = mk$task[i], chain = mk$chain[i], J = length(r$taus), error = r$error %||% NA, seconds = r$seconds,
      seconds_warm = r$seconds_warm %||% NA, seconds_burn = r$seconds_burn %||% NA, seconds_sampler = r$seconds_sampler %||% NA,
      s_per_sweep_postwarm = if (is.na(r$error)) (r$seconds_sampler - r$seconds_warm) / (as.integer(mk$iter[i]) - 200L) else NA,
      min_gap_draws = r$min_gap_draws %||% NA, min_gap_sweeps = r$min_gap_sweeps %||% NA, n_z_guard = sum(r$n_z_guard %||% NA),
      n_line_round = sum(r$n_line_round %||% NA), n_sigma_guard = sum(r$n_sigma_guard %||% NA), nonfinite = isTRUE(r$nonfinite), stringsAsFactors = FALSE)
    if (is.na(r$error)) for (j in seq_along(r$taus)) lamrows[[length(lamrows) + 1L]] <- data.frame(task = mk$task[i], baseline = mk$baseline[i],
      noise = mk$noise[i], J = length(r$taus), chain = mk$chain[i], tau = r$taus[j], lambda0 = c(1.01, 10, 100, 1000)[mk$chain[i] + 1L] * r$ell,
      # burn-in lambda is stored every 10th sweep (runner); the retained phase every sweep; lambda is held at lambda0 through the warm-up
      max_lambda_burn10 = max(r$lambda_burn[, j]), max_lambda_post = max(r$lambda_post[, j]), med_lambda_post = median(r$lambda_post[, j]),
      # first stored burn-in sweep (every 10th) after the warm-up with lambda within a factor 2 of the retained median (burn-in decay)
      sweep_lambda_within2 = { lb <- r$lambda_burn[, j]; sw <- seq(1L, by = 10L, length.out = length(lb)); md <- median(r$lambda_post[, j])
        ok <- which(sw > 200L & lb < 2 * md & lb > md / 2); if (length(ok)) sw[ok[1]] else NA_integer_ },
      max_lambda_all = max(c(1.01, 10, 100, 1000)[mk$chain[i] + 1L] * r$ell, r$lambda_burn[, j], r$lambda_post[, j]),
      above_3e6_post = mean(r$lambda_post[, j] > 3e6), above_3e6_burn10 = mean(r$lambda_burn[, j] > 3e6),
      # ipm_post = retained-phase share of P-MALA moves whose box map took the IPM branch (diag outer = 1, forward or reverse); burn-in not stored
      ipm_share_post = r$ipm_post[j], ipm_moves_post = round(r$ipm_post[j] * nrow(r$lambda_post)), box_reject_post = r$outside_post[j],
      stringsAsFactors = FALSE)
    if (is.na(r$error) && !isTRUE(r$nonfinite)) rr[[length(rr) + 1L]] <- r }
  if (!length(rr)) next
  taus <- rr[[1]]$taus; J <- length(taus); truth <- rr[[1]]$truth; keep <- nrow(rr[[1]]$lambda_post); nch <- length(rr)
  secs <- sum(vapply(rr, `[[`, 0, "seconds")); secs_ret <- sum(vapply(rr, function(r) r$seconds_sampler - r$seconds_burn, 0))
  est <- Reduce(`+`, lapply(rr, `[[`, "est")) / nch; probs <- rr[[1]]$qgrid_probs
  for (j in seq_len(J)) {
    QG <- lapply(rr, function(r) r$qgrid[, , j]); lo <- pool_band(QG, probs, .025); hi <- pool_band(QG, probs, .975)
    tm <- function(f) do.call(cbind, lapply(rr, f))
    L <- tm(function(r) r$lambda_post[, j]); U <- tm(function(r) r$U_post[, j]); S <- tm(function(r) r$sigma_post[, j]); LL <- tm(function(r) r$loglik_post[, j])
    thr <- vapply(seq_along(rr[[1]]$theta_idx), function(i) { M <- tm(function(r) r$theta_trace[, i, j]); c(rhat(M), ess_bulk(M), ess_tail(M)) }, numeric(3))
    essmin <- min(ess_bulk(U), ess_bulk(L), ess_bulk(LL), min(thr[3, ]))
    rows[[length(rows) + 1L]] <- data.frame(baseline = mk$baseline[1], noise = mk$noise[1], J = J, level = j, tau = taus[j], chains = nch, iter = mk$iter[1],
      burn = mk$burn[1], keep_per_chain = keep,
      rhat_loglam = rhat(log(L)), rhat_U = rhat(U), rhat_loglik = rhat(LL), rhat_sigma = rhat(S), rhat_theta_worst = max(thr[1, ]),
      rhat_max = max(rhat(log(L)), rhat(U), rhat(LL), rhat(S), thr[1, ]),
      essb_U = ess_bulk(U), essb_lambda = ess_bulk(L), essb_loglik = ess_bulk(LL), essb_sigma = ess_bulk(S),
      essb_theta_min = min(thr[2, ]), essb_theta_med = median(thr[2, ]), esst_theta_min = min(thr[3, ]), esst_theta_med = median(thr[3, ], na.rm = TRUE),
      esst_theta_n_na = sum(is.na(thr[3, ])), esst_theta_min_defined = suppressWarnings(min(thr[3, ], na.rm = TRUE)), theta_worst_rhat_idx = rr[[1]]$theta_idx[which.max(thr[1, ])],
      ess_gate_min = essmin, ess_gate_min_per_s = essmin / secs, ess_gate_min_per_s_ret = essmin / secs_ret,
      essb_theta_med_per_s = median(thr[2, ]) / secs,
      # linear extrapolation (stationary chains): retained draws x (20000 / keep) for 30k/10k, x (40000 / keep) for 60k/20k, and x (4 / chains)
      ess_gate_min_30k4 = essmin * (20000 / keep) * (4 / nch), ess_gate_min_60k4 = essmin * (40000 / keep) * (4 / nch),
      acc_post = mean(vapply(rr, function(r) r$acc_post[j], 0)), box_reject = mean(vapply(rr, function(r) r$outside_post[j], 0)),
      floor_share = mean(vapply(rr, function(r) r$share_below_1.01ell[j], 0)), lambda_med = median(L), ell = rr[[1]]$ell,
      line_q = paste(vapply(rr, function(r) as.integer(r$line_q[j]), 0L), collapse = "/"),
      delta_final = paste(sprintf("%.3g", vapply(rr, function(r) r$delta_final[j], 0)), collapse = "/"),
      lambda_med_by_chain = paste(sprintf("%.3g", apply(L, 2, median)), collapse = "/"),
      mse = mean((est[, j] - truth[, j])^2), mad = mean(abs(est[, j] - truth[, j])), coverage = mean(truth[, j] >= lo & truth[, j] <= hi), mciw = mean(hi - lo),
      cross_est_next = if (j < J) sum(est[, j] > est[, j + 1L]) else NA_integer_,
      min_gap_draws = min(vapply(rr, function(r) r$min_gap_draws, 0)), min_gap_sweeps = min(vapply(rr, function(r) r$min_gap_sweeps, 0)),
      seconds_total = secs, stringsAsFactors = FALSE)
  }
  rm(rr); invisible(gc())
}
R <- do.call(rbind, rows); C <- do.call(rbind, chrows); LM <- do.call(rbind, lamrows)
write.csv(LM, file.path(out, paste0(pref, "_lambda_ipm.csv")), row.names = FALSE)
write.csv(R, file.path(out, paste0(pref, "_levels.csv")), row.names = FALSE); write.csv(C, file.path(out, paste0(pref, "_chains.csv")), row.names = FALSE)
op <- options(width = 250); on.exit(options(op))
print(C, digits = 3)
print(R[, c("baseline", "noise", "J", "tau", "chains", "keep_per_chain", "rhat_loglam", "rhat_U", "rhat_loglik", "rhat_sigma", "rhat_theta_worst",
            "essb_U", "essb_lambda", "essb_loglik", "esst_theta_min", "esst_theta_n_na", "esst_theta_min_defined", "essb_theta_med", "ess_gate_min_per_s", "ess_gate_min_30k4", "ess_gate_min_60k4")], digits = 3)
print(R[, c("baseline", "noise", "J", "tau", "acc_post", "box_reject", "floor_share", "lambda_med", "lambda_med_by_chain", "line_q", "delta_final",
            "mse", "coverage", "mciw", "cross_est_next", "min_gap_draws", "min_gap_sweeps")], digits = 3)
print(LM[, -1], digits = 3)
