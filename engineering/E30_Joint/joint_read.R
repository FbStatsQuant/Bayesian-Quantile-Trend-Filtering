# E30 joint reader (12-06): pools the joint_run.R chains of each fit and writes per-fit and per-cell tables.
# Usage: Rscript --vanilla joint_read.R OUT_DIR [TABLE_PREFIX]
# A fit = (sampler, arm, baseline, noise, n, levels, data_seed); its chains are pooled. Per fit and level:
#   estimate = mean of the chain posterior means; 95% band = the pooled mixture of the chains' tail grids (QGRID), inverted per index;
#   MSE, MAD, coverage, MCIW against the truth; crossing metrics of the pooled estimate; the minimum gap over every stored draw and every
#   sweep after the warm-up (R5 gate: >= 0, no stop); split-R-hat (rank-normalised, max of bulk and folded) and bulk / tail ESS
#   (Vehtari et al. 2021, multi-chain Geyer) for lambda_j, sigma_j, loglik_j and theta_j at 41 indices; ESS per second; counters; errors.
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) >= 1L)
out <- args[1]; pref <- if (length(args) >= 2L) args[2] else "joint"
files <- list.files(out, pattern = "\\.rds$", full.names = TRUE); stopifnot(length(files) > 0L)
R <- lapply(files, readRDS)

zr <- function(M) { r <- rank(M, ties.method = "average"); matrix(qnorm((r - 3 / 8) / (length(M) + 1 / 4)), nrow(M)) }
splitc <- function(M) { M <- as.matrix(M); h <- floor(nrow(M) / 2); cbind(M[seq_len(h), , drop = FALSE], M[nrow(M) - h + seq_len(h), , drop = FALSE]) }
rhat0 <- function(M) { n <- nrow(M); W <- mean(apply(M, 2, var)); if (!(W > 0)) return(NA_real_); B <- n * var(colMeans(M)); sqrt(((n - 1) / n * W + B / n) / W) }
rhat <- function(M) { S <- splitc(M); max(rhat0(zr(S)), rhat0(zr(abs(S - median(S))))) }
ess_mc <- function(M) {
  n <- nrow(M); m <- ncol(M); if (n < 4L || all(apply(M, 2, var) == 0)) return(NA_real_)
  acov <- vapply(seq_len(m), function(c) { x <- M[, c] - mean(M[, c]); Re(fft(Mod(fft(c(x, numeric(n))))^2, inverse = TRUE))[seq_len(n)] / (2 * n) / n }, numeric(n))
  W <- mean(acov[1, ] * n / (n - 1)); vp <- (n - 1) / n * W + var(colMeans(M)); rho <- 1 - (W - rowMeans(acov)) / vp
  P <- numeric(0); k <- 1L; while (k + 1L <= n) { p <- rho[k] + rho[k + 1L]; if (p < 0) break; P <- c(P, p); k <- k + 2L }
  if (!length(P)) return(n * m); n * m / max(-1 + 2 * sum(cummin(P)), 1 / log10(n * m)) }
ess_bulk <- function(M) ess_mc(zr(splitc(M)))
ess_tail <- function(M) { S <- splitc(M); q <- quantile(S, c(.025, .975)); min(ess_mc(1 * (S <= q[1])), ess_mc(1 * (S >= q[2]))) }
pool_band <- function(QG, probs, p) {               # QG: list over chains of (length(probs) x n); mixture-CDF inversion at p
  n <- ncol(QG[[1]]); vapply(seq_len(n), function(i) {
    Fm <- function(x) mean(vapply(QG, function(g) approx(g[, i], probs, x, rule = 2, ties = "ordered")$y, 0))
    lo <- min(vapply(QG, function(g) g[1, i], 0)); hi <- max(vapply(QG, function(g) g[nrow(g), i], 0))
    if (Fm(lo) >= p) return(lo); if (Fm(hi) <= p) return(hi); uniroot(function(x) Fm(x) - p, c(lo, hi), tol = 1e-10)$root }, 0) }

key <- vapply(R, function(r) with(r$task, paste(sampler, arm, baseline, noise, n, levels, data_seed, sep = "|")), "")
rows <- list(); fits <- list()
for (k in unique(key)) {
  rr <- R[key == k]; t1 <- rr[[1]]$task; err <- vapply(rr, function(r) if (is.na(r$error)) "" else r$error, "")
  base <- data.frame(sampler = t1$sampler, arm = t1$arm, baseline = t1$baseline, noise = t1$noise, n = t1$n, data_seed = t1$data_seed,
                     chains = length(rr), errors = sum(nzchar(err)), first_error = if (any(nzchar(err))) err[nzchar(err)][1] else "", stringsAsFactors = FALSE)
  ok <- rr[!nzchar(err)]; if (!length(ok)) { rows[[length(rows) + 1L]] <- base; next }
  taus <- ok[[1]]$taus; J <- length(taus); truth <- ok[[1]]$truth; secs <- sum(vapply(ok, `[[`, 0, "seconds"))
  est <- Reduce(`+`, lapply(ok, `[[`, "est")) / length(ok)
  for (j in seq_len(J)) {
    QG <- lapply(ok, function(r) r$qgrid[, , j]); probs <- ok[[1]]$qgrid_probs
    lo <- pool_band(QG, probs, .025); hi <- pool_band(QG, probs, .975)
    trace_mat <- function(f) do.call(cbind, lapply(ok, function(r) f(r)))
    L <- trace_mat(function(r) r$lambda_post[, j]); U <- trace_mat(function(r) r$U_post[, j]); S <- trace_mat(function(r) r$sigma_post[, j]); LL <- trace_mat(function(r) r$loglik_post[, j])
    thr <- vapply(seq_along(ok[[1]]$theta_idx), function(i) { M <- trace_mat(function(r) r$theta_trace[, i, j]); c(rhat(M), ess_bulk(M), ess_tail(M)) }, numeric(3))
    rows[[length(rows) + 1L]] <- cbind(base, data.frame(level = j, tau = taus[j], mse = mean((est[, j] - truth[, j])^2), mad = mean(abs(est[, j] - truth[, j])),
      coverage = mean(truth[, j] >= lo & truth[, j] <= hi), mciw = mean(hi - lo),
      rhat_lambda = rhat(log(L)), rhat_U = rhat(U), rhat_sigma = rhat(S), rhat_loglik = rhat(LL), rhat_theta_max = max(thr[1, ], na.rm = TRUE),
      essb_lambda = ess_bulk(L), essb_U = ess_bulk(U), esst_lambda = ess_tail(L), essb_loglik = ess_bulk(LL), essb_theta_min = min(thr[2, ], na.rm = TRUE),
      esst_theta_min = min(thr[3, ], na.rm = TRUE), essb_theta_med = median(thr[2, ], na.rm = TRUE), essb_theta_per_s = median(thr[2, ], na.rm = TRUE) / secs,
      lambda_med = median(L), acc_post = mean(vapply(ok, function(r) r$acc_post[j], 0)), outside_post = mean(vapply(ok, function(r) r$outside_post[j], 0)),
      ipm_post = mean(vapply(ok, function(r) r$ipm_post[j], 0)), share_below_1.01ell = mean(vapply(ok, function(r) r$share_below_1.01ell[j], 0)),
      cross_est_next = if (j < J) sum(est[, j] > est[, j + 1L]) else NA_integer_,
      min_gap_draws = min(vapply(ok, `[[`, 0, "min_gap_draws")), min_gap_sweeps = min(vapply(ok, `[[`, 0, "min_gap_sweeps")),
      n_line_round = sum(vapply(ok, function(r) sum(r$n_line_round), 0)), n_z_guard = sum(vapply(ok, function(r) sum(r$n_z_guard), 0)),
      seconds_total = secs))
  }
}
tab <- do.call(rbind, lapply(rows, function(x) { for (nm in setdiff(names(rows[[which.max(vapply(rows, ncol, 0L))]]), names(x))) x[[nm]] <- NA; x }))
write.csv(tab, file.path(out, sprintf("%s_fits.csv", pref)), row.names = FALSE)
cell <- aggregate(cbind(mse, mad, coverage, mciw, rhat_lambda, rhat_theta_max, essb_theta_min, essb_theta_per_s, min_gap_draws, errors) ~
                  sampler + arm + baseline + noise + tau, data = tab, FUN = function(v) if (length(v)) mean(v) else NA, na.action = na.pass)
write.csv(cell, file.path(out, sprintf("%s_cells.csv", pref)), row.names = FALSE)
cat(sprintf("read %d chain files, %d fits, %d fit-levels; errors in %d fits; min gap over all draws %.3g\n", length(R), length(unique(key)), nrow(tab),
            sum(tab$errors[!duplicated(paste(tab$sampler, tab$arm, tab$baseline, tab$noise, tab$data_seed))] > 0, na.rm = TRUE), min(tab$min_gap_draws, na.rm = TRUE)))
