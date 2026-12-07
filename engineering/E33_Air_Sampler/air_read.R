# E33 pilot reader: the PRE-REGISTERED gates of PILOT_PLAN.md section 3, computed from air_run.R outputs. Read-only; no sampling.
# Usage: Rscript --vanilla air_read.R CODE MANIFEST OUT REPORT_DIR
#   CODE = the run snapshot (for the published SPod curves, engineering/E18_Air_Refit/results_a0_n/spod_curves.csv)
# Writes REPORT_DIR/{chains.csv, cells.csv, spod_compare.csv, tau01_mixing.csv} and prints one line per cell. Thresholds are fixed here
# and in PILOT_PLAN.md (commit before submission); changing one after the pilot is a protocol deviation that must be reported.
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 4L, requireNamespace("coda", quietly = TRUE))
code <- normalizePath(args[1], mustWork = TRUE); man <- read.csv(args[2], stringsAsFactors = FALSE); out <- args[3]; rep_dir <- args[4]
dir.create(rep_dir, showWarnings = FALSE, recursive = TRUE)
# ---- (a) convergence gates (per cell = data x tau x prior x data seed, over its chains) ----
RH_THETA_MED <- 1.01; RH_THETA_P90 <- 1.05      # theta split-R-hat (BDA3), all n coordinates, saved thinned draws
ESS_THETA_MED <- 400; ESS_THETA_P05 <- 100      # theta bulk ESS, pooled over chains, every-30th-sweep basis (E-18's)
RH_LAM_OK <- 1.01; RH_LAM_MAX <- 1.05           # log-lambda split-R-hat: <= 1.01 PASS, (1.01, 1.05] PASS-pilot (reported), > 1.05 FAIL
ESS_LAM <- 400                                  # log-lambda pooled ESS
ACC <- c(.40, .60)                              # post-burn-in P-MALA acceptance, every chain
# ---- (s) simulation: does P2 land, and where, against GN (per tau, paired over the data seeds) ----
LAM_DRIFT <- 0.10                               # |log(median lambda, 2nd half / 1st half)| of the retained draws, every P2 chain
MSE_RATIO <- 1.5                                # geometric-mean MSE ratio P2 / GN over the seeds (pooled 2-chain posterior mean)
# ---- (t) T34: c = 2.2 against c = 1.1 (P2, tau = 0.01, simulation; paired by seed) ----
C_GAIN <- 1.5                                   # "clearly gains": geometric-mean ratio of theta ESS per core-h (median over coordinates,
C_SEEDS_MIN <- 4                                #   full retained draws, summed over the 2 chains) >= 1.5, ratio > 1 in >= 4 of 5 seeds,
C_LAM_MIN <- 0.8                                #   and the log-lambda ESS ratio (geometric mean) >= 0.8 (no material loss on lambda)
# ---- (b) SPod baseline under P2 (against GN and against the published PMALA fit) ----
CAL_TOL <- function(tau) .005 + .15 * tau       # |fraction below - tau| (0.0065 / 0.0125 / 0.020 at tau = 0.01 / 0.05 / 0.10)
T95_REL <- .15                                  # |t95 / t95_ref - 1|
JACC_MIN <- .80                                 # Jaccard of the own-threshold 95% exceedance sets
RMS_IQR_MAX <- .10                              # RMS(curve - reference curve) / IQR(y)
EPI_GAP <- 6L; EPI_SHARE <- .90; EPI_BIG <- 200 # plume episodes: published 95% exceedances merged across gaps <= 6 blocks (60 s);
                                                # >= 90% detected, and every episode with peak residual >= 200 counts detected
PEAK_MIN <- 400                                 # the largest detrended peak still exceeds 400 counts (paper, data_application.tex:41)

rhat <- function(chs) {                         # BDA3 split-R-hat (= E31 select_read.R)
  chs <- Filter(function(x) length(x) > 3L, chs); if (length(chs) < 2L) return(NA_real_)
  hs <- unlist(lapply(chs, function(x) { h <- length(x) %/% 2L; list(x[seq_len(h)], x[h + seq_len(h)]) }), recursive = FALSE)
  m <- min(lengths(hs)); hs <- lapply(hs, `[`, seq_len(m)); W <- mean(vapply(hs, var, 0)); B <- m * var(vapply(hs, mean, 0))
  if (!is.finite(W) || W == 0) return(NA_real_); sqrt(((m - 1) / m * W + B / m) / W) }
ess1 <- function(x) if (length(x) > 3L && var(x) > 0) as.numeric(coda::effectiveSize(x)) else 0
q <- function(v, p) unname(quantile(v, p, na.rm = TRUE, names = FALSE))
fs <- file.path(out, paste0(man$task, ".rds")); have <- file.exists(fs)
R <- setNames(lapply(fs[have], readRDS), man$task[have])
num <- function(x) if (is.null(x) || !length(x)) NA_real_ else as.numeric(x)[1L]
chains <- do.call(rbind, lapply(names(R), function(k) { r <- R[[k]]; t <- r$timing
  data.frame(task = k, data = r$task$data, prior = r$prior, line_c = if (is.null(r$line_c)) 1.1 else r$line_c, tau = r$task$tau, seed = r$task$seed, chain = r$task$chain,
    error = r$error, total_s = num(r$total_seconds), eigen_s = num(t$eigen_seconds), warm_s = num(t$warm_seconds), burn_s = num(t$burn_seconds),
    sample_s = num(t$sample_seconds), s_per_sweep_sample = num(t$sample_s_per_sweep), peak_rss_mb = num(r$peak_rss_mb),
    acc = num(r$acc_post), n_dir = num(r$line_q), lambda_tilde = num(r$line_lambda_tilde), lambda_tilde_over_ell = num(r$line_lambda_tilde_over_ell),
    sigma_tilde = num(r$line_sigma_tilde), floor_share = num(r$floor_share), lambda_median = num(r$lambda_median), ell = num(r$ell),
    ess_theta_t30_med = num(r$ess_theta_t30_med), ess_log_lambda = num(r$ess_log_lambda), sigma_guards_post = num(r$n_sigma_guard_postburn),
    nonfinite = isTRUE(r$nonfinite), stalled = isTRUE(r$lambda_stalled) || isTRUE(r$theta_stalled),
    mse = if (!is.null(r$metrics)) r$metrics[["MSE"]] else NA_real_, coverage = if (!is.null(r$metrics)) r$metrics[["coverage"]] else NA_real_)
}))
write.csv(chains, file.path(rep_dir, "chains.csv"), row.names = FALSE)
man$line_c <- if ("line_c" %in% names(man)) ifelse(is.na(man$line_c), 1.1, man$line_c) else 1.1   # T34: the c = 2.2 arm is its own cell
man$arm <- ifelse(abs(man$line_c - 1.1) < 1e-9, man$prior, sprintf("%s_c%g", man$prior, man$line_c))
man$cell <- with(man, paste(data, tau, arm, seed, sep = "|")); ok_run <- function(r) is.na(r$error) && !isTRUE(r$nonfinite)
pooled_curve <- function(rr) {                  # E-18 Stage 2' method: median of the pooled thinned draws, original scale
  th <- do.call(rbind, lapply(rr, `[[`, "theta_thin")); rr[[1]]$center + rr[[1]]$scale * apply(th, 2L, median)
}
cells <- list(); curves <- list()
for (cl in unique(man$cell)) {
  ks <- man$task[man$cell == cl]; rr <- Filter(ok_run, R[intersect(ks, names(R))]); r1 <- if (length(rr)) rr[[1]] else NULL
  d <- list(cell = cl, n_planned = length(ks), n_ok = length(rr))
  if (length(rr) >= 2L) {
    nn <- ncol(rr[[1]]$theta_thin); rth <- vapply(seq_len(nn), function(j) rhat(lapply(rr, function(r) r$theta_thin[, j])), 0)
    ess <- Reduce(`+`, lapply(rr, `[[`, "ess_theta_t30"))
    tail <- vapply(seq_along(r1$theta_idx), function(j) {            # E31 tail ESS at the 41 traced coordinates (reported)
      qq <- q(unlist(lapply(rr, function(r) r$theta_trace[, j])), c(.025, .975))
      min(sum(vapply(rr, function(r) ess1(as.numeric(r$theta_trace[, j] <= qq[1])), 0)),
          sum(vapply(rr, function(r) ess1(as.numeric(r$theta_trace[, j] >= qq[2])), 0))) }, 0)
    rl <- rhat(lapply(rr, function(r) log(r$lambda_post))); el <- sum(vapply(rr, function(r) ess1(log(r$lambda_post)), 0))
    d$lambda_drift <- max(vapply(rr, function(r) { h <- length(r$lambda_post) %/% 2L     # |log(median 2nd half / median 1st half)|
      abs(log(median(r$lambda_post[h + seq_len(h)]) / median(r$lambda_post[seq_len(h)]))) }, 0))
    d$lambda_chain_medians_over_ell <- paste(signif(vapply(rr, function(r) median(r$lambda_post), 0) / r1$ell, 3), collapse = "/")
    d <- c(d, list(theta_rhat_med = median(rth, na.rm = TRUE), theta_rhat_p90 = q(rth, .9), theta_rhat_max = max(rth, na.rm = TRUE),
      theta_rhat_share_gt_1.1 = mean(rth > 1.1, na.rm = TRUE), theta_ess_med = median(ess), theta_ess_p05 = q(ess, .05),
      theta_ess_full_med = if (!is.null(r1$ess_theta_full)) median(Reduce(`+`, lapply(rr, `[[`, "ess_theta_full"))) else NA_real_,
      theta_tail_ess_min41 = min(tail), log_lambda_rhat = rl, log_lambda_ess = el,
      U_rhat = rhat(lapply(rr, `[[`, "U_post")), loglik_rhat = rhat(lapply(rr, `[[`, "loglik_post")),
      sigma_rhat = rhat(lapply(rr, `[[`, "sigma_post")),
      U_ess = sum(vapply(rr, function(r) ess1(r$U_post), 0)), loglik_ess = sum(vapply(rr, function(r) ess1(r$loglik_post), 0))))
    d$A1_theta_rhat <- d$theta_rhat_med <= RH_THETA_MED && d$theta_rhat_p90 <= RH_THETA_P90
    d$A2_theta_ess <- d$theta_ess_med >= ESS_THETA_MED && d$theta_ess_p05 >= ESS_THETA_P05
    d$A3_log_lambda <- if (!is.finite(rl)) NA else if (rl <= RH_LAM_OK && el >= ESS_LAM) "PASS" else
      if (rl <= RH_LAM_MAX && el >= ESS_LAM) "PASS-pilot" else "FAIL"
  }
  if (length(rr)) {
    acc <- vapply(rr, function(r) r$acc_post, 0)
    d$A4_sanity <- length(rr) == length(ks) && all(acc >= ACC[1] & acc <= ACC[2]) &&
      all(vapply(rr, function(r) r$n_sigma_guard_postburn == 0L && !r$lambda_stalled && !r$theta_stalled, NA))
    d$floor_share <- mean(vapply(rr, `[[`, 0, "floor_share")); d$n_dir <- paste(vapply(rr, `[[`, 0L, "line_q"), collapse = "/")
    d$lambda_tilde <- median(vapply(rr, `[[`, 0, "line_lambda_tilde")); d$sigma_tilde <- median(vapply(rr, `[[`, 0, "line_sigma_tilde"))
    d$ell <- r1$ell; d$lambda_median <- median(unlist(lapply(rr, `[[`, "lambda_post")))
    d$cpu_h <- sum(vapply(rr, `[[`, 0, "total_seconds")) / 3600
    if (r1$task$data == "sim") {                # pooled 95% band coverage and MSE of the pooled mean (E-18's metrics)
      th <- do.call(rbind, lapply(rr, `[[`, "theta_thin")); band <- apply(th, 2L, quantile, c(.025, .975), names = FALSE)
      est <- colMeans(th); d$mse <- mean((est - r1$truth)^2); d$coverage <- mean(band[1, ] <= r1$truth & r1$truth <= band[2, ])
    } else curves[[cl]] <- pooled_curve(rr)
  }
  d$A_all <- isTRUE(d$A1_theta_rhat) && isTRUE(d$A2_theta_ess) && isTRUE(d$A3_log_lambda %in% c("PASS", "PASS-pilot")) && isTRUE(d$A4_sanity)
  cells[[cl]] <- as.data.frame(lapply(d, function(v) if (is.null(v)) NA else v))
}
all_cols <- unique(unlist(lapply(cells, names)))                    # cells with < 2 chains lack the between-chain columns
cells <- do.call(rbind, lapply(cells, function(x) { for (k in setdiff(all_cols, names(x))) x[[k]] <- NA; x[, all_cols] }))
write.csv(cells, file.path(rep_dir, "cells.csv"), row.names = FALSE)
# ---- (b) SPod comparison ----
spod <- man[man$data == "spod", ]
if (nrow(spod) && length(curves)) {
  pub <- read.csv(file.path(code, "engineering", "E18_Air_Refit", "results_a0_n", "spod_curves.csv"))
  y <- R[[spod$task[spod$task %in% names(R)][1]]]$block_mean; stopifnot(max(abs(pub$y - y)) < 1e-6)
  feat <- function(curve, tau) { r <- y - curve; t95 <- q(r, .95)
    list(curve = curve, res = r, frac = mean(r < 0), t95 = t95, ex = r > t95, peak = max(r)) }
  jac <- function(a, b) sum(a & b) / sum(a | b)
  episodes <- function(ex, r) { w <- which(ex); if (!length(w)) return(list())
    br <- c(0L, which(diff(w) > EPI_GAP + 1L), length(w)); lapply(seq_len(length(br) - 1L), function(i) w[(br[i] + 1L):br[i + 1L]]) }
  rows <- list()
  for (tau in sort(unique(spod$tau))) {
    pubc <- pub[[sprintf("q%02d", round(100 * tau))]]; P <- feat(pubc, tau)
    epi <- episodes(P$ex, P$res); peak_epi <- vapply(epi, function(e) max(P$res[e]), 0)
    for (pr in unique(spod$prior[spod$tau == tau])) {
      cl <- unique(man$cell[man$data == "spod" & man$tau == tau & man$prior == pr]); if (is.null(curves[[cl]])) next
      C <- feat(curves[[cl]], tau)
      det <- vapply(epi, function(e) any(C$ex[e]), NA)
      gn_cl <- unique(man$cell[man$data == "spod" & man$tau == tau & man$prior == "GN"])
      G <- if (length(gn_cl) && !is.null(curves[[gn_cl]]) && pr != "GN") feat(curves[[gn_cl]], tau) else NULL
      gn_conv <- if (!is.null(G)) isTRUE(cells[cells$cell == gn_cl, "A_all"]) else NA
      iqr <- IQR(y)
      b <- list(tau = tau, prior = pr, fraction_below = C$frac, cal_gap = abs(C$frac - tau), B1_calibration = abs(C$frac - tau) <= CAL_TOL(tau),
        t95 = C$t95, t95_published = P$t95, t95_GN = if (!is.null(G)) G$t95 else NA,
        B2_t95_vs_published = abs(C$t95 / P$t95 - 1) <= T95_REL, B2_t95_vs_GN = if (!is.null(G)) abs(C$t95 / G$t95 - 1) <= T95_REL else NA,
        jaccard_published = jac(C$ex, P$ex), jaccard_GN = if (!is.null(G)) jac(C$ex, G$ex) else NA,
        B3_jaccard_published = jac(C$ex, P$ex) >= JACC_MIN, B3_jaccard_GN = if (!is.null(G)) jac(C$ex, G$ex) >= JACC_MIN else NA,
        rms_over_iqr_published = sqrt(mean((C$curve - pubc)^2)) / iqr, max_over_iqr_published = max(abs(C$curve - pubc)) / iqr,
        rms_over_iqr_GN = if (!is.null(G)) sqrt(mean((C$curve - G$curve)^2)) / iqr else NA,
        B4_distance_published = sqrt(mean((C$curve - pubc)^2)) / iqr <= RMS_IQR_MAX,
        B4_distance_GN = if (!is.null(G)) sqrt(mean((C$curve - G$curve)^2)) / iqr <= RMS_IQR_MAX else NA,
        n_episodes_published = length(epi), share_detected = if (length(epi)) mean(det) else NA,
        big_episodes = sum(peak_epi >= EPI_BIG), big_detected = sum(det[peak_epi >= EPI_BIG]),
        B5_plumes = length(epi) > 0 && mean(det) >= EPI_SHARE && all(det[peak_epi >= EPI_BIG]), peak = C$peak, B6_peak = C$peak > PEAK_MIN,
        GN_converged = gn_conv, y_iqr = iqr)
      # F3 (12-07): the _GN comparisons gate P2 only if GN converged (PILOT_PLAN 3(b)); they are excluded from bb and enter via the term below
      bb <- unlist(b[grepl("^B[0-9]", names(b)) & !grepl("_GN$", names(b))]); b$B_all <- all(bb, na.rm = TRUE) &&
        (is.na(gn_conv) || !gn_conv || all(unlist(b[c("B2_t95_vs_GN", "B3_jaccard_GN", "B4_distance_GN")])))
      rows[[length(rows) + 1L]] <- as.data.frame(b)
    }
  }
  if (length(rows)) write.csv(do.call(rbind, rows), file.path(rep_dir, "spod_compare.csv"), row.names = FALSE)
}
# ---- (s) simulation: where does P2 land, against GN (PILOT_PLAN 3(s)) ----
sc <- cells[grepl("^sim\\|", cells$cell), , drop = FALSE]
if (nrow(sc)) {
  p <- do.call(rbind, strsplit(sc$cell, "|", fixed = TRUE)); sc$tau <- as.numeric(p[, 2]); sc$prior <- p[, 3]; sc$seed <- as.integer(p[, 4])
  sim_rows <- lapply(sort(unique(sc$tau)), function(tau) {
    P <- sc[sc$tau == tau & sc$prior == "P2", ]; G <- sc[sc$tau == tau & sc$prior == "GN", ]; s <- intersect(P$seed, G$seed)
    P <- P[match(s, P$seed), ]; G <- G[match(s, G$seed), ]
    landed <- isTRUE(all(P$A3_log_lambda %in% c("PASS", "PASS-pilot"))) && isTRUE(all(P$lambda_drift <= LAM_DRIFT))
    ratio <- exp(mean(log(P$mse / G$mse)))
    data.frame(tau = tau, n_seeds = length(s), P2_mse_mean = mean(P$mse), GN_mse_mean = mean(G$mse), mse_ratio_geo = ratio,
      P2_coverage = mean(P$coverage), GN_coverage = mean(G$coverage), P2_lambda_over_ell_median = median(P$lambda_median / P$ell),
      GN_lambda_over_ell_median = median(G$lambda_median / G$ell), P2_cells_converged = sum(P$A_all), GN_cells_converged = sum(G$A_all),
      P2_lambda_landed = landed, P2_max_drift = max(P$lambda_drift), P2_max_log_lambda_rhat = max(P$log_lambda_rhat),
      outcome = if (!landed) "S3 unresolved: P2 lambda not stationary" else if (ratio <= MSE_RATIO) "S1 burn-in artefact: P2 lands near GN"
                else "S2 P2 lands rougher than GN")
  })
  write.csv(do.call(rbind, sim_rows), file.path(rep_dir, "sim_compare.csv"), row.names = FALSE)
  print(do.call(rbind, sim_rows)[, c("tau", "n_seeds", "mse_ratio_geo", "P2_coverage", "GN_coverage", "P2_lambda_over_ell_median", "outcome")])
}
# ---- (t34) line constant at tau = 0.01: P2 at c = 2.2 against P2 at c = 1.1, paired by seed (PILOT_PLAN 3(t)) ----
if (nrow(sc) && any(sc$prior == "P2_c2.2")) {
  A <- sc[sc$prior == "P2_c2.2", ]; B <- sc[sc$prior == "P2" & abs(sc$tau - .01) < 1e-9, ]; s <- intersect(A$seed, B$seed)
  A <- A[match(s, A$seed), ]; B <- B[match(s, B$seed), ]
  th_ratio <- (A$theta_ess_full_med / A$cpu_h) / (B$theta_ess_full_med / B$cpu_h); lam_ratio <- A$log_lambda_ess / B$log_lambda_ess
  g <- function(v) exp(mean(log(v)))
  # F1 (12-07): only seeds with a complete pair (both arms finite) enter; fewer than C_SEEDS_MIN complete seeds -> "not computable"
  cmp <- is.finite(th_ratio) & is.finite(lam_ratio); s_inc <- s[!cmp]
  gain <- if (sum(cmp) < C_SEEDS_MIN) NA else (g(th_ratio[cmp]) >= C_GAIN && sum(th_ratio[cmp] > 1) >= C_SEEDS_MIN && g(lam_ratio[cmp]) >= C_LAM_MIN)
  t34 <- data.frame(seed = s, theta_ess_per_core_h_c22 = A$theta_ess_full_med / A$cpu_h, theta_ess_per_core_h_c11 = B$theta_ess_full_med / B$cpu_h,
    theta_ratio = th_ratio, log_lambda_ess_c22 = A$log_lambda_ess, log_lambda_ess_c11 = B$log_lambda_ess, lambda_ratio = lam_ratio,
    lambda_ess_per_core_h_ratio = (A$log_lambda_ess / A$cpu_h) / (B$log_lambda_ess / B$cpu_h), n_dir_c22 = A$n_dir, n_dir_c11 = B$n_dir,
    mse_c22 = A$mse, mse_c11 = B$mse, converged_c22 = A$A_all, converged_c11 = B$A_all)
  t34$complete <- cmp; t34$geo_theta_ratio <- if (any(cmp)) g(th_ratio[cmp]) else NA; t34$geo_lambda_ratio <- if (any(cmp)) g(lam_ratio[cmp]) else NA
  t34$verdict <- if (is.na(gain)) sprintf("not computable: %d complete seeds (< %d); incomplete seeds %s", sum(cmp), C_SEEDS_MIN, paste(s_inc, collapse = " "))
    else if (gain) "c = 2.2 CLEARLY GAINS at tau = 0.01" else "no clear gain: keep c = 1.1"
  write.csv(t34, file.path(rep_dir, "t34_line_c.csv"), row.names = FALSE)
  cat(sprintf("T34 tau 0.01: theta ESS/core-h ratio (c2.2/c1.1) geo %.2f, >1 in %d/%d seeds; log-lambda ESS ratio geo %.2f -> %s\n",
    t34$geo_theta_ratio[1], sum(th_ratio[cmp] > 1), sum(cmp), t34$geo_lambda_ratio[1], t34$verdict[1]))
}
# ---- (c) tau = 0.01 mixing report (reported, no gate) ----
t01 <- chains[!is.na(chains$tau) & abs(chains$tau - .01) < 1e-9, c("task", "data", "prior", "chain", "n_dir", "lambda_tilde",
  "lambda_tilde_over_ell", "sigma_tilde", "ess_theta_t30_med", "ess_log_lambda", "acc", "s_per_sweep_sample")]
if (nrow(t01)) {
  t01$sigma_tilde_over_calibration <- t01$sigma_tilde / .14                  # c = 1.1 was calibrated at sigma ~ 0.13-0.15
  t01$theory_recheck_flag <- t01$sigma_tilde < .13 / 2 | t01$sigma_tilde > .15 * 2   # E23 PLAN:35 (> 2x away): HQ -> Theory; line_c unchanged
  t01$published_theta_ess_med <- ifelse(t01$data == "sim", 5.7, 4.5)          # E-18 (pmala_cells.csv; spod_cell_health.csv, per chain)
  t01$ess_ratio_vs_published <- t01$ess_theta_t30_med / t01$published_theta_ess_med
  write.csv(t01, file.path(rep_dir, "tau01_mixing.csv"), row.names = FALSE)
}
for (k in c("theta_rhat_med", "theta_rhat_p90", "theta_ess_med", "theta_ess_p05", "log_lambda_rhat", "log_lambda_ess"))   # F2 (12-07): chain-0-only
  if (!k %in% names(cells)) cells[[k]] <- NA_real_                       #   cells have no between-chain columns; print NA instead of failing
for (i in seq_len(nrow(cells))) with(cells[i, ], cat(sprintf("%-22s ok %d/%d | theta R-hat med %.3f p90 %.3f | ESS med %.0f p05 %.0f | log-lam R-hat %.3f ESS %.0f | A %s\n",
  cell, n_ok, n_planned, num(theta_rhat_med), num(theta_rhat_p90), num(theta_ess_med), num(theta_ess_p05), num(log_lambda_rhat),
  num(log_lambda_ess), A_all)))
