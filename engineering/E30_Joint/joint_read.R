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
bm_se <- function(v, nb = 50L) { b <- floor(length(v) / nb); if (b < 2L) return(NA_real_); sd(colMeans(matrix(v[seq_len(b * nb)], b, nb))) / sqrt(nb) }
# D1b projection mixing gate (VALIDATION_PLAN D1b): for each of the 8 fixed projections and each chain c, z_c = |m_c - mean of the other chains'
# means| / sqrt(se_c^2 + sum_{c' != c} se_c'^2 / (C - 1)^2), se by batch means (50 batches); the statistic is the max over chains and projections.
PROJ_DIGEST <- c(`500` = "e462cde6890215c84dfe64359211ca12")                    # the registered projection file (content digest; see joint_run.R)
proj_ok <- function(r, j) { P <- r$proj_post; !is.null(P) && identical(r$proj_digest, unname(PROJ_DIGEST[as.character(r$task$n)])) &&
  length(dim(P)) == 3L && dim(P)[1] == r$task$iter - r$task$burn && dim(P)[2] == 8L && dim(P)[3] == length(r$taus) && all(is.finite(P[, , j])) }
proj_z <- function(PJ) { if (any(vapply(PJ, function(M) is.null(M) || any(!is.finite(M)), TRUE))) return(NA_real_); C <- length(PJ)
  max(vapply(seq_len(ncol(PJ[[1]])), function(k) { m <- vapply(PJ, function(M) mean(M[, k]), 0); se <- vapply(PJ, function(M) bm_se(M[, k]), 0)
    max(vapply(seq_len(C), function(c) abs(m[c] - mean(m[-c])) / sqrt(se[c]^2 + sum(se[-c]^2) / (C - 1)^2), 0)) }, 0)) }
fitkey <- function(t) paste(t$sampler, t$arm, t$baseline, t$noise, t$levels, t$data_seed, sep = "|")

METRICS <- c("mse", "mad", "coverage", "mciw", "proj_zmax", "rhat_max", "essb_U", "essb_lambda", "essb_loglik", "esst_theta_min", "essb_theta_med",
             "essb_theta_per_s", "lambda_med", "acc_post", "outside_post", "cross_est_next", "seconds_total")
finite_all <- function(r) all(is.finite(r$est)) && all(is.finite(r$qgrid)) && all(is.finite(r$qgrid_probs)) && all(is.finite(r$truth)) &&
  all(is.finite(r$lambda_post)) && all(is.finite(r$sigma_post)) && all(is.finite(r$U_post)) && all(is.finite(r$loglik_post)) && all(is.finite(r$theta_trace)) &&
  (length(r$taus) < 2L || (is.finite(r$min_gap_draws) &&                         # every sampler: gap over the stored draws
                           (r$task$sampler != "e30" || is.finite(r$min_gap_sweeps))))  # per-sweep gap: E30 only (OLD does not record it)
read_run <- function(out, mans) {
  man <- do.call(rbind, lapply(mans, rd)); if (anyDuplicated(man$task)) stop("manifest: duplicated task names")
  man$key <- vapply(seq_len(nrow(man)), function(i) fitkey(man[i, ]), "")
  if (anyDuplicated(paste(man$key, man$chain))) stop("manifest: a chain id appears twice in one fit")
  chains <- list(); fits <- list()
  for (k in unique(man$key)) {
    mk <- man[man$key == k, ]; rr <- list(); taus <- as.numeric(strsplit(mk$levels[1], ";", fixed = TRUE)[[1]])
    for (i in seq_len(nrow(mk))) {
      f <- file.path(out, paste0(mk$task[i], ".rds")); r <- if (file.exists(f)) readRDS(f) else NULL
      st <- if (is.null(r)) "missing" else {
        same <- all(vapply(c("arm", "sampler", "baseline", "n", "noise", "levels", "data_seed", "chain", "iter", "burn", "thin"),
                           function(nm) identical(as.character(r$task[[nm]]), as.character(mk[[nm]][i])), TRUE))
        if (!same) "settings differ" else if (!is.na(r$error)) paste("error:", r$error) else if (isTRUE(r$nonfinite) || !finite_all(r)) "nonfinite" else "ok" }
      ok <- st == "ok"; if (ok) rr[[length(rr) + 1L]] <- r
      chains[[length(chains) + 1L]] <- data.frame(task = mk$task[i], key = k, sampler = mk$sampler[i], arm = mk$arm[i], baseline = mk$baseline[i],
        noise = mk$noise[i], levels = mk$levels[i], data_seed = mk$data_seed[i], chain = mk$chain[i], status = st,
        min_gap_draws = if (ok) r$min_gap_draws else NA_real_, min_gap_sweeps = if (ok) r$min_gap_sweeps else NA_real_,
        n_z_guard = if (ok) sum(r$n_z_guard) else NA_real_, n_line_round = if (ok) sum(r$n_line_round) else NA_real_,
        seconds = if (!is.null(r)) r$seconds else NA_real_, seconds_warm = if (!is.null(r) && !is.null(r$seconds_warm)) r$seconds_warm else NA_real_,
        seconds_burn = if (!is.null(r) && !is.null(r$seconds_burn)) r$seconds_burn else NA_real_,
        seconds_sampler = if (!is.null(r) && !is.null(r$seconds_sampler)) r$seconds_sampler else NA_real_,
        stringsAsFactors = FALSE)
    }
    ev <- length(rr) == nrow(mk)
    base <- data.frame(key = k, sampler = mk$sampler[1], arm = mk$arm[1], baseline = mk$baseline[1], noise = mk$noise[1], levels = mk$levels[1],
                       data_seed = mk$data_seed[1], expected = nrow(mk), ok = length(rr), evaluable = ev, stringsAsFactors = FALSE)
    if (!ev) { for (j in seq_along(taus)) { x <- cbind(base, level = j, tau = taus[j]); for (nm in METRICS) x[[nm]] <- NA_real_; fits[[length(fits) + 1L]] <- x }; next }
    J <- length(taus); stopifnot(isTRUE(all.equal(rr[[1]]$taus, taus))); truth <- rr[[1]]$truth; secs <- sum(vapply(rr, `[[`, 0, "seconds"))
    est <- Reduce(`+`, lapply(rr, `[[`, "est")) / length(rr); probs <- rr[[1]]$qgrid_probs
    for (j in seq_len(J)) {
      QG <- lapply(rr, function(r) r$qgrid[, , j]); lo <- pool_band(QG, probs, .025); hi <- pool_band(QG, probs, .975)
      tm <- function(f) do.call(cbind, lapply(rr, f))
      L <- tm(function(r) r$lambda_post[, j]); U <- tm(function(r) r$U_post[, j]); S <- tm(function(r) r$sigma_post[, j]); LL <- tm(function(r) r$loglik_post[, j])
      thr <- vapply(seq_along(rr[[1]]$theta_idx), function(i) { M <- tm(function(r) r$theta_trace[, i, j]); c(rhat(M), ess_bulk(M), ess_tail(M)) }, numeric(3))
      fits[[length(fits) + 1L]] <- cbind(base, data.frame(level = j, tau = taus[j], mse = mean((est[, j] - truth[, j])^2), mad = mean(abs(est[, j] - truth[, j])),
        coverage = mean(truth[, j] >= lo & truth[, j] <= hi), mciw = mean(hi - lo),
        proj_zmax = proj_z(lapply(rr, function(r) if (!proj_ok(r, j)) NULL else r$proj_post[, , j])),   # NA (fails D1) if missing, unregistered or misshapen
        rhat_max = max(rhat(log(L)), rhat(U), rhat(LL), rhat(S), thr[1, ]),               # NA if any is undefined (no na.rm)
        essb_U = ess_bulk(U), essb_lambda = ess_bulk(L), essb_loglik = ess_bulk(LL), esst_theta_min = min(thr[3, ]), essb_theta_med = median(thr[2, ]),
        essb_theta_per_s = median(thr[2, ]) / secs, lambda_med = median(L),
        acc_post = mean(vapply(rr, function(r) r$acc_post[j], 0)), outside_post = mean(vapply(rr, function(r) r$outside_post[j], 0)),
        cross_est_next = if (j < J) sum(est[, j] > est[, j + 1L]) else NA_integer_, seconds_total = secs))
    }
    rm(rr); invisible(gc())
  }
  list(man = man, chains = do.call(rbind, chains), fits = do.call(rbind, fits))
}

M <- read_run(out, mans); write.csv(M$chains, file.path(out, sprintf("%s_chains.csv", pref)), row.names = FALSE)
write.csv(M$fits, file.path(out, sprintf("%s_fits.csv", pref)), row.names = FALSE)
des_of <- function(d) paste(d$baseline, d$noise)
is6 <- function(d) d$sampler == "e30" & grepl(";", d$levels, fixed = TRUE)
yes <- function(v) !is.na(v) & v                                               # NA counts as failure everywhere below
# ---- D1 per design (E30 six-level): every expected seed and level evaluable; D1b projection gate proj_zmax < 4; rhat_max <= 1.05; bulk ESS U, lambda, loglik >= 400; tail ESS
#      >= 400 at the 41 coordinates; rhat_max <= 1.01 in >= (manifest seeds - 1) seeds at every level (4 of 5). NA fails.
d1 <- function(F, man) { f <- F[is6(F), ]; m6 <- man[is6(man), ]
  do.call(rbind, lapply(split(f, des_of(f)), function(g) {
    ns <- length(unique(m6$data_seed[des_of(m6) == des_of(g[1, ])]))
    ok <- ns == 5L && all(g$evaluable) && all(yes(g$proj_zmax < 4)) && all(yes(g$rhat_max <= 1.05)) && all(yes(g$essb_U >= 400) & yes(g$essb_lambda >= 400) & yes(g$essb_loglik >= 400) & yes(g$esst_theta_min >= 400)) &&
      all(tapply(yes(g$rhat_max <= 1.01), g$level, sum) >= ns - 1L) && nrow(g) == ns * 6L
    data.frame(design = des_of(g[1, ]), seeds = ns, D1 = isTRUE(ok)) })) }
D1m <- d1(M$fits, M$man); print(D1m)
fail_des <- D1m$design[!D1m$D1]; E <- NULL; use_ext <- character(0)
if (!is.null(ext_out)) {                                                       # the extension must be exactly the pre-registered one
  E <- read_run(ext_out, ext_man); me <- E$man
  m6 <- M$man[is6(M$man) & des_of(M$man) %in% fail_des, ]
  same_set <- function(a, b) identical(sort(a), sort(b))
  cfg <- function(d) paste(d$arm, d$n, d$thin, d$sampler)                    # the main run's arm, n, thinning and sampler, unchanged
  valid <- all(is6(me)) && all(me$iter == 60000L & me$burn == 20000L) && same_set(unique(des_of(me)), fail_des) &&
    length(unique(c(cfg(me), cfg(m6)))) == 1L &&
    same_set(paste(des_of(me), me$data_seed, me$chain, me$levels), paste(des_of(m6), m6$data_seed, m6$chain, m6$levels))
  if (!valid) stop("extension manifest is not the pre-registered extension (failing designs x same seeds x same chains, E30 six-level, 60k/20k)")
  D1e <- d1(E$fits, me); use_ext <- fail_des; D1m$D1[match(D1e$design, D1m$design)] <- D1e$D1; cat("after the extension:\n"); print(D1m)
}
D1all <- nrow(D1m) == 6L && all(D1m$D1)
# ---- D0 (R5): every expected E30 six-level chain (main; the extension too when it is used): ok, z guard 0, both minimum gaps finite and >= 0
ch0 <- rbind(M$chains[is6(M$chains), ], if (!is.null(E)) E$chains[is6(E$chains), ])
d0_ok <- ch0$status == "ok" & yes(ch0$min_gap_draws >= 0) & yes(ch0$min_gap_sweeps >= 0) & yes(ch0$n_z_guard == 0)
D0 <- nrow(ch0) > 0 && all(d0_ok)
if (sum(ch0$n_line_round, na.rm = TRUE) > 0) cat("TYPE-2 FLAG: line-rounding rejections in E30 chains (", sum(ch0$n_line_round, na.rm = TRUE), "): report to the ED
")
cat(sprintf("D0 (R5): %s | E30 joint chains %d, failing %d | line-rounding events %s | warm-up / burn-in share of time %.2f / %.2f\n", if (D0) "PASS" else "FAIL", nrow(ch0),
            sum(!d0_ok), sum(ch0$n_line_round, na.rm = TRUE), median(ch0$seconds_warm / ch0$seconds_sampler, na.rm = TRUE), median(ch0$seconds_burn / ch0$seconds_sampler, na.rm = TRUE)))
FE <- rbind(M$fits[is6(M$fits) & !(des_of(M$fits) %in% use_ext), ], if (length(use_ext)) E$fits[is6(E$fits) & des_of(E$fits) %in% use_ext, ])
FO <- M$fits[M$fits$sampler == "old", ]; FI <- M$fits[M$fits$sampler == "e30" & !grepl(";", M$fits$levels, fixed = TRUE), ]
# ---- D2: expected grid = every (design, seed, level) of the E30 six-level manifest; paired with OLD by data seed; a pair is evaluable only if
#      both fits are; a cell (design, level) is evaluable only if all its manifest seeds are; PASS needs 36 evaluable cells and the thresholds.
kc <- c("baseline", "noise", "data_seed", "tau")
G <- unique(FE[, kc]); G <- merge(G, FE[, c(kc, "mse", "coverage", "evaluable")], by = kc, all.x = TRUE)
G <- merge(G, setNames(FO[, c(kc, "mse", "evaluable")], c(kc, "mse_old", "evaluable_old")), by = kc, all.x = TRUE)
G$pair_ok <- yes(G$evaluable) & yes(G$evaluable_old) & is.finite(G$mse) & is.finite(G$mse_old)
cellkey <- function(f) paste(f$baseline, f$noise, sprintf("%.2f", f$tau))
D2c <- do.call(rbind, lapply(split(G, cellkey(G)), function(g) { ok <- all(g$pair_ok) && nrow(g) == 5L
  data.frame(cell = cellkey(g[1, ]), seeds = nrow(g), evaluable = ok, r = if (ok) exp(mean(log(g$mse / g$mse_old))) else NA_real_,
             coverage_e30 = if (ok) mean(g$coverage) else NA_real_) }))
D2 <- nrow(D2c) == 36L && all(D2c$evaluable) && all(D2c$r <= 1.25) && exp(mean(log(D2c$r))) <= 1.05 && all(D2c$coverage_e30 >= 0.80)
write.csv(D2c, file.path(out, sprintf("%s_D2_cells.csv", pref)), row.names = FALSE)
cat(sprintf("D2: %s | cells %d (evaluable %d), max r %.3f, geometric mean r %.3f, min coverage %.3f\n", if (isTRUE(D2)) "PASS" else "FAIL", nrow(D2c),
            sum(D2c$evaluable), suppressWarnings(max(D2c$r, na.rm = TRUE)), exp(mean(log(D2c$r), na.rm = TRUE)), suppressWarnings(min(D2c$coverage_e30, na.rm = TRUE))))
# ---- D3 (R6): VS Mixed 0.99, seeds 1-5: E30 and OLD evaluable at all five; the archive has exactly one row for each of the five seeds
s3 <- G[G$baseline == "VS" & G$noise == "Mixed" & abs(G$tau - .99) < 1e-9, ]; ok3 <- nrow(s3) == 5L && all(s3$pair_ok) && identical(sort(s3$data_seed), 1:5)
r_old <- if (ok3) exp(mean(log(s3$mse / s3$mse_old))) else NA_real_; r_arch <- NA_real_
if (ok3 && !is.null(arch_csv)) { A <- read.csv(arch_csv, stringsAsFactors = FALSE)
  A <- A[A$method == "joint" & A$baseline == "VS" & A$noise == "Mixed" & abs(A$tau - .99) < 1e-9 & A$seed %in% 1:5, ]
  if (nrow(A) == 5L && identical(sort(A$seed), 1:5) && all(is.finite(A$MSE) & A$MSE > 0)) { m3 <- merge(s3, A[, c("seed", "MSE")], by.x = "data_seed", by.y = "seed"); r_arch <- exp(mean(log(m3$mse / m3$MSE))) } }
D3 <- ok3 && yes(r_old <= 1.25) && yes(r_arch <= 1.25)
cat(sprintf("D3 (stress cell VS Mixed 0.99): %s | paired r vs current OLD %.3f, vs archived Oct 7 seeds 1-5 %.3f | E30 5-seed mean %.4f (published 100-seed 0.1240, se 0.0041)\n",
            if (isTRUE(D3)) "no degradation" else "DEGRADATION or unevaluable: to HQ, recommendation held", r_old, r_arch, if (nrow(s3)) mean(s3$mse) else NA_real_))
# ---- D4 (reported): per cell, five evaluable E30 fits and five evaluable IND fits (each IND fit rhat_max <= 1.05) on the same seeds
if (nrow(FI)) { FI$ok4 <- FI$evaluable & yes(FI$rhat_max <= 1.05)
  c4 <- do.call(rbind, lapply(split(G, cellkey(G)), function(g) { gi <- FI[cellkey(FI) == cellkey(g[1, ]), ]
    ok <- nrow(g) == 5L && all(yes(g$evaluable)) && nrow(gi) == 5L && all(gi$ok4) && identical(sort(gi$data_seed), sort(g$data_seed))
    data.frame(cell = cellkey(g[1, ]), evaluable = ok, win = ok && mean(g$mse) < mean(gi$mse)) }))
  cat(sprintf("D4 (reported): joint < individual in %d of %d cells (%d unevaluable)%s\n", sum(c4$win), nrow(c4), sum(!c4$evaluable),
              if (sum(c4$win) < 30) " -> flag to HQ / Writing" else "")) }
rec <- if (!D0) "NO HORSE (D0 failed: type 2 to ED and HQ)" else if (D1all && isTRUE(D2) && isTRUE(D3)) "E30-P2 is the joint running horse" else
  "HQ decides (D0 passed; failing items listed above)"
cat("RECOMMENDATION:", rec, "\n")
