# E30 joint reader and decision (VALIDATION_PLAN.md v1.1 sections 5-6). Usage:
#   Rscript --vanilla joint_read.R OUT MANIFESTS PREFIX [EXT_OUT EXT_MANIFEST] [ARCHIVE_CSV]
#     OUT        folder of joint_run.R results (one .rds per task)
#     MANIFESTS  comma-separated manifest CSVs: every row is an EXPECTED chain (Sol review 3 #1)
#     EXT_OUT, EXT_MANIFEST  the D1 extension run (60k/20k) of failing designs, or "-" "-"; for an extended design its E30 fits replace the
#                main ones in D2-D4 (the extension is triggered by D1 alone)
#     ARCHIVE_CSV the published October 7 per-seed joint MSEs (experiments/extreme_quantiles/tables_4lev_20261023/inputs/
#                joint6_oct7_per_task_metrics.csv) for the paired D3 comparison
# A fit = (sampler, arm, baseline, noise, levels, data_seed). It is EVALUABLE only if every expected chain is present exactly once, has the
# manifest's settings, no error and finite results; otherwise it is unevaluable and every gate that needs it fails (never pooled over the
# surviving chains). Diagnostics: rank-normalised split-R-hat (max of bulk and folded; Vehtari et al. 2021) and multi-chain bulk / tail ESS
# (Geyer initial monotone sequence); an undefined required statistic (NA: e.g. a stuck coordinate with zero within-chain variance) FAILS D1.
# theta diagnostics use the thinned traces (manifest column thin) at 41 indices; lambda, U, loglik and sigma use every retained sweep.
# Bands: mixture of the chains' empirical CDFs on the full 0.25% quantile grid, inverted per index.
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) >= 3L)
out <- args[1]; mans <- strsplit(args[2], ",", fixed = TRUE)[[1]]; pref <- args[3]
ext_out <- if (length(args) >= 5L && args[4] != "-") args[4] else NULL; ext_man <- if (!is.null(ext_out)) args[5] else NULL
arch_csv <- if (length(args) >= 6L) args[6] else NULL
rd <- function(f) read.csv(f, stringsAsFactors = FALSE, colClasses = c(levels = "character"))

zr <- function(M) { r <- rank(M, ties.method = "average"); matrix(qnorm((r - 3 / 8) / (length(M) + 1 / 4)), nrow(M)) }
splitc <- function(M) { M <- as.matrix(M); h <- floor(nrow(M) / 2); cbind(M[seq_len(h), , drop = FALSE], M[nrow(M) - h + seq_len(h), , drop = FALSE]) }
rhat0 <- function(M) { n <- nrow(M); W <- mean(apply(M, 2, var)); if (!is.finite(W) || !(W > 0)) return(NA_real_); B <- n * var(colMeans(M)); sqrt(((n - 1) / n * W + B / n) / W) }
rhat <- function(M) { if (any(!is.finite(M))) return(NA_real_); S <- splitc(M); max(rhat0(zr(S)), rhat0(zr(abs(S - median(S))))) }
ess_mc <- function(M) {
  n <- nrow(M); m <- ncol(M); if (n < 4L || any(!is.finite(M)) || any(apply(M, 2, var) == 0)) return(NA_real_)
  acov <- vapply(seq_len(m), function(c) { x <- M[, c] - mean(M[, c]); Re(fft(Mod(fft(c(x, numeric(n))))^2, inverse = TRUE))[seq_len(n)] / (2 * n) / n }, numeric(n))
  W <- mean(acov[1, ] * n / (n - 1)); vp <- (n - 1) / n * W + var(colMeans(M)); rho <- 1 - (W - rowMeans(acov)) / vp
  P <- numeric(0); k <- 1L; while (k + 1L <= n) { p <- rho[k] + rho[k + 1L]; if (p < 0) break; P <- c(P, p); k <- k + 2L }
  if (!length(P)) return(n * m); n * m / max(-1 + 2 * sum(cummin(P)), 1 / log10(n * m)) }
ess_bulk <- function(M) ess_mc(zr(splitc(M)))
ess_tail <- function(M) { S <- splitc(M); q <- quantile(S, c(.025, .975)); min(ess_mc(1 * (S <= q[1])), ess_mc(1 * (S >= q[2]))) }
pool_band <- function(QG, probs, p) {
  n <- ncol(QG[[1]]); vapply(seq_len(n), function(i) {
    Fm <- function(x) mean(vapply(QG, function(g) approx(g[, i], probs, x, rule = 2, ties = "ordered")$y, 0))
    lo <- min(vapply(QG, function(g) g[1, i], 0)); hi <- max(vapply(QG, function(g) g[nrow(g), i], 0))
    if (Fm(lo) >= p) return(lo); if (Fm(hi) <= p) return(hi); uniroot(function(x) Fm(x) - p, c(lo, hi), tol = 1e-10)$root }, 0) }
fitkey <- function(t) paste(t$sampler, t$arm, t$baseline, t$noise, t$levels, t$data_seed, sep = "|")

read_run <- function(out, mans) {
  man <- do.call(rbind, lapply(mans, rd)); stopifnot(!anyDuplicated(man$task))
  man$key <- vapply(seq_len(nrow(man)), function(i) fitkey(man[i, ]), "")
  chains <- list(); fits <- list()
  for (k in unique(man$key)) {
    mk <- man[man$key == k, ]; rr <- list(); st <- character(nrow(mk))
    for (i in seq_len(nrow(mk))) {
      f <- file.path(out, paste0(mk$task[i], ".rds"))
      if (!file.exists(f)) { st[i] <- "missing"; next }
      r <- readRDS(f); same <- all(vapply(c("arm", "sampler", "baseline", "n", "noise", "levels", "data_seed", "chain", "iter", "burn", "thin"),
                                         function(nm) identical(as.character(r$task[[nm]]), as.character(mk[[nm]][i])), TRUE))
      st[i] <- if (!same) "settings differ" else if (!is.na(r$error)) paste("error:", r$error) else if (isTRUE(r$nonfinite)) "nonfinite" else "ok"
      if (st[i] == "ok") rr[[length(rr) + 1L]] <- r
      chains[[length(chains) + 1L]] <- data.frame(task = mk$task[i], key = k, sampler = mk$sampler[i], arm = mk$arm[i], baseline = mk$baseline[i],
        noise = mk$noise[i], data_seed = mk$data_seed[i], chain = mk$chain[i], status = st[i],
        min_gap_draws = if (st[i] == "ok") r$min_gap_draws else NA_real_, min_gap_sweeps = if (st[i] == "ok") r$min_gap_sweeps else NA_real_,
        n_z_guard = if (st[i] == "ok") sum(r$n_z_guard) else NA_real_, n_line_round = if (st[i] == "ok") sum(r$n_line_round) else NA_real_,
        seconds = if (file.exists(f)) r$seconds else NA_real_, stringsAsFactors = FALSE)
    }
    for (i in which(st == "missing")) chains[[length(chains) + 1L]] <- data.frame(task = mk$task[i], key = k, sampler = mk$sampler[i], arm = mk$arm[i],
      baseline = mk$baseline[i], noise = mk$noise[i], data_seed = mk$data_seed[i], chain = mk$chain[i], status = "missing", min_gap_draws = NA_real_,
      min_gap_sweeps = NA_real_, n_z_guard = NA_real_, n_line_round = NA_real_, seconds = NA_real_, stringsAsFactors = FALSE)
    base <- data.frame(key = k, sampler = mk$sampler[1], arm = mk$arm[1], baseline = mk$baseline[1], noise = mk$noise[1], data_seed = mk$data_seed[1],
                       expected = nrow(mk), ok = length(rr), evaluable = length(rr) == nrow(mk), stringsAsFactors = FALSE)
    if (!base$evaluable) { fits[[length(fits) + 1L]] <- base; next }
    taus <- rr[[1]]$taus; J <- length(taus); truth <- rr[[1]]$truth; secs <- sum(vapply(rr, `[[`, 0, "seconds"))
    est <- Reduce(`+`, lapply(rr, `[[`, "est")) / length(rr); probs <- rr[[1]]$qgrid_probs
    for (j in seq_len(J)) {
      QG <- lapply(rr, function(r) r$qgrid[, , j]); lo <- pool_band(QG, probs, .025); hi <- pool_band(QG, probs, .975)
      tm <- function(f) do.call(cbind, lapply(rr, f))
      L <- tm(function(r) r$lambda_post[, j]); U <- tm(function(r) r$U_post[, j]); S <- tm(function(r) r$sigma_post[, j]); LL <- tm(function(r) r$loglik_post[, j])
      thr <- vapply(seq_along(rr[[1]]$theta_idx), function(i) { M <- tm(function(r) r$theta_trace[, i, j]); c(rhat(M), ess_bulk(M), ess_tail(M)) }, numeric(3))
      fits[[length(fits) + 1L]] <- cbind(base, data.frame(level = j, tau = taus[j], mse = mean((est[, j] - truth[, j])^2), mad = mean(abs(est[, j] - truth[, j])),
        coverage = mean(truth[, j] >= lo & truth[, j] <= hi), mciw = mean(hi - lo),
        rhat_max = max(rhat(log(L)), rhat(U), rhat(LL), rhat(S), thr[1, ]),               # NA if any is undefined (no na.rm)
        essb_U = ess_bulk(U), essb_lambda = ess_bulk(L), essb_loglik = ess_bulk(LL), esst_theta_min = min(thr[3, ]), essb_theta_med = median(thr[2, ]),
        essb_theta_per_s = median(thr[2, ]) / secs, lambda_med = median(L),
        acc_post = mean(vapply(rr, function(r) r$acc_post[j], 0)), outside_post = mean(vapply(rr, function(r) r$outside_post[j], 0)),
        cross_est_next = if (j < J) sum(est[, j] > est[, j + 1L]) else NA_integer_, seconds_total = secs))
    }
    rm(rr); invisible(gc())
  }
  list(chains = do.call(rbind, chains), fits = do.call(rbind, lapply(fits, function(x) { for (nm in c("level", "tau", "mse", "mad", "coverage", "mciw", "rhat_max",
    "essb_U", "essb_lambda", "essb_loglik", "esst_theta_min", "essb_theta_med", "essb_theta_per_s", "lambda_med", "acc_post", "outside_post", "cross_est_next",
    "seconds_total")) if (is.null(x[[nm]])) x[[nm]] <- NA; x })))
}

M <- read_run(out, mans); write.csv(M$chains, file.path(out, sprintf("%s_chains.csv", pref)), row.names = FALSE)
write.csv(M$fits, file.path(out, sprintf("%s_fits.csv", pref)), row.names = FALSE)
E <- if (!is.null(ext_out)) read_run(ext_out, ext_man) else NULL
des_of <- function(d) paste(d$baseline, d$noise)
# ---- D0 (R5): every expected E30 joint chain (main and extension): status ok, z guard 0, both minimum gaps finite and >= 0
ch0 <- rbind(M$chains, if (!is.null(E)) E$chains); e30j <- ch0[ch0$sampler == "e30" & grepl(";", ch0$key, fixed = TRUE), ]
d0_ok <- e30j$status == "ok" & is.finite(e30j$min_gap_draws) & e30j$min_gap_draws >= 0 & is.finite(e30j$min_gap_sweeps) & e30j$min_gap_sweeps >= 0 & e30j$n_z_guard == 0
D0 <- nrow(e30j) > 0 && all(d0_ok)
cat(sprintf("D0 (R5): %s | E30 joint chains %d, failing %d | line-rounding events %s\n", if (D0) "PASS" else "FAIL", nrow(e30j), sum(!d0_ok),
            sum(e30j$n_line_round, na.rm = TRUE)))
# ---- D1 per design (E30 joint): every seed and level: evaluable; rhat_max <= 1.05; essb_U, essb_lambda, essb_loglik >= 400; esst_theta_min >= 400;
#      rhat_max <= 1.01 in >= 4 of 5 seeds at every level. NA fails.
d1 <- function(F) { f <- F[F$sampler == "e30" & grepl(";", F$key, fixed = TRUE), ]
  do.call(rbind, lapply(split(f, des_of(f)), function(g) {
    lv <- g[!is.na(g$level), ]; ok_all <- all(g$evaluable) && nrow(lv) > 0 && all(!is.na(lv$rhat_max) & lv$rhat_max <= 1.05) &&
      all(vapply(c("essb_U", "essb_lambda", "essb_loglik", "esst_theta_min"), function(v) all(!is.na(lv[[v]]) & lv[[v]] >= 400), TRUE)) &&
      all(tapply(lv$rhat_max <= 1.01, lv$level, function(v) sum(v, na.rm = TRUE) >= length(unique(g$data_seed)) - 1L))
    data.frame(design = des_of(g[1, ]), D1 = isTRUE(ok_all)) })) }
D1m <- d1(M$fits); D1e <- if (!is.null(E)) d1(E$fits) else NULL
use_ext <- if (!is.null(D1e)) D1e$design[D1e$design %in% D1m$design[!D1m$D1]] else character(0)
D1 <- D1m; if (length(use_ext)) D1$D1[match(use_ext, D1$design)] <- D1e$D1[match(use_ext, D1e$design)]
print(D1)
FE <- M$fits[M$fits$sampler == "e30" & grepl(";", M$fits$key, fixed = TRUE) & !(des_of(M$fits) %in% use_ext), ]
if (length(use_ext)) FE <- rbind(FE, E$fits[E$fits$sampler == "e30" & des_of(E$fits) %in% use_ext, ])
FO <- M$fits[M$fits$sampler == "old", ]; FI <- M$fits[M$fits$sampler == "e30" & !grepl(";", M$fits$key, fixed = TRUE), ]
# ---- D2: paired MSE ratio E30 / OLD per (design, level), geometric mean over seeds; an unevaluable E30 or OLD fit makes its cell unevaluable
cellkey <- function(f) paste(f$baseline, f$noise, sprintf("%.2f", f$tau))
pr <- merge(FE[, c("baseline", "noise", "data_seed", "tau", "mse", "coverage", "evaluable")], FO[, c("baseline", "noise", "data_seed", "tau", "mse", "evaluable")],
            by = c("baseline", "noise", "data_seed", "tau"), suffixes = c("_e30", "_old"))
D2c <- do.call(rbind, lapply(split(pr, cellkey(pr)), function(g) data.frame(cell = cellkey(g[1, ]), seeds = nrow(g),
  r = exp(mean(log(g$mse_e30 / g$mse_old))), coverage_e30 = mean(g$coverage), evaluable = all(g$evaluable_e30 & g$evaluable_old) && nrow(g) == 5L)))
D2 <- nrow(D2c) == 36L && all(D2c$evaluable) && all(D2c$r <= 1.25) && exp(mean(log(D2c$r))) <= 1.05 && all(D2c$coverage_e30 >= 0.80)
write.csv(D2c, file.path(out, sprintf("%s_D2_cells.csv", pref)), row.names = FALSE)
cat(sprintf("D2: %s | cells %d, max r %.3f, geometric mean r %.3f, min coverage %.3f, unevaluable cells %d\n", if (isTRUE(D2)) "PASS" else "FAIL", nrow(D2c),
            max(D2c$r), exp(mean(log(D2c$r))), min(D2c$coverage_e30), sum(!D2c$evaluable)))
# ---- D3 (R6): VS Mixed 0.99: paired vs current OLD and paired vs the archived October 7 per-seed MSEs (seeds 1-5); 100-seed benchmark reported
s3 <- pr[pr$baseline == "VS" & pr$noise == "Mixed" & abs(pr$tau - .99) < 1e-9, ]
r_old <- exp(mean(log(s3$mse_e30 / s3$mse_old)))
r_arch <- NA_real_
if (!is.null(arch_csv)) { A <- read.csv(arch_csv, stringsAsFactors = FALSE); A <- A[A$method == "joint" & A$baseline == "VS" & A$noise == "Mixed" & abs(A$tau - .99) < 1e-9, ]
  m3 <- merge(s3, A[, c("seed", "MSE")], by.x = "data_seed", by.y = "seed"); if (nrow(m3) == 5L) r_arch <- exp(mean(log(m3$mse_e30 / m3$MSE))) }
D3 <- nrow(s3) == 5L && all(s3$evaluable_e30) && r_old <= 1.25 && is.finite(r_arch) && r_arch <= 1.25
cat(sprintf("D3 (stress cell VS Mixed 0.99): %s | paired r vs current OLD %.3f, vs archived Oct 7 seeds 1-5 %.3f | E30 5-seed mean %.4f (published 100-seed 0.1240)\n",
            if (isTRUE(D3)) "no degradation" else "DEGRADATION or unevaluable: to HQ", r_old, r_arch, mean(s3$mse_e30)))
# ---- D4 (reported): cells where the E30 joint mean MSE < IND mean MSE (over the 5 seeds)
if (nrow(FI)) { FI$ok4 <- FI$evaluable & !is.na(FI$rhat_max) & FI$rhat_max <= 1.05             # an IND cell counts only if all its fits pass
  mi <- aggregate(mse ~ baseline + noise + tau, FI, mean); mi$ok4 <- aggregate(ok4 ~ baseline + noise + tau, FI, all)$ok4
  me <- aggregate(mse ~ baseline + noise + tau, FE, mean); m4 <- merge(me, mi, by = c("baseline", "noise", "tau"), suffixes = c("_joint", "_ind"))
  ev <- m4[m4$ok4, ]
  cat(sprintf("D4 (reported): joint < individual in %d of %d evaluable cells (%d IND cells unevaluable)%s\n", sum(ev$mse_joint < ev$mse_ind), nrow(ev),
              nrow(m4) - nrow(ev), if (sum(ev$mse_joint < ev$mse_ind) < 30) " -> flag to HQ / Writing" else "")) }
rec <- if (!D0) "NO HORSE (D0 failed: type 2 to ED and HQ)" else if (all(D1$D1) && isTRUE(D2) && isTRUE(D3)) "E30-P2 is the joint running horse" else
  "HQ decides (D0 passed; failing items listed above)"
cat("RECOMMENDATION:", rec, "\n")
