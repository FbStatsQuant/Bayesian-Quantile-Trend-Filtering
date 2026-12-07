# E30 read dry-run: SYNTHETIC joint_run.R outputs with planted gate answers (no sampler is run; no real output is read).
# Usage: Rscript --vanilla make_synth.R MANIFESTS OUT NIDX ARCHIVE_CSV [EXT]
#   MANIFESTS  comma-separated manifest CSVs (every row gets one .rds, named <task>.rds, in OUT)
#   NIDX       length of the data index dimension written for y / truth / est / lo / hi / qgrid ("500" = the exact format;
#              a smaller value keeps every other dimension exact and only shortens the per-index band work in joint_read.R)
#   EXT        "ext" for the 60k/20k extension set (the D1b plant is removed there, the D1 plant is kept)
# Field list, order and types follow joint_run.R (the success branch, lines 66-87).
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) >= 4L)
mans <- strsplit(args[1], ",", fixed = TRUE)[[1]]; out <- args[2]; nidx <- as.integer(args[3]); arch <- read.csv(args[4], stringsAsFactors = FALSE)
is_ext <- length(args) >= 5L && args[5] == "ext"
man <- do.call(rbind, lapply(mans, read.csv, stringsAsFactors = FALSE, colClasses = c(levels = "character")))
dir.create(out, showWarnings = FALSE, recursive = TRUE)
QGRID <- seq(.0025, .9975, by = .0025); ell <- 559.0                         # ell_n(500, 2) per the plan (lambda >= ell_n = 559)
PROJ_DIGEST <- "e462cde6890215c84dfe64359211ca12"
`%||%` <- function(a, b) if (is.null(a)) b else a
# ---- planted answers (see DRYRUN.md section 1)
plant_d1  <- function(t, j) t$baseline == "S"  && t$noise == "Normal" && t$data_seed == 3 && j == 4 && t$chain == 2 && grepl(";", t$levels)  # lambda shift -> R-hat
plant_d1b <- function(t, j) !is_ext && t$baseline == "VS" && t$noise == "Beta" && t$data_seed == 2 && j == 6 && t$chain == 1 && grepl(";", t$levels) # proj mean shift
cell_r    <- function(b, nz, tau) if (b == "S" && nz == "Beta" && abs(tau - .93) < 1e-9) 1.6 else 1       # D2: E30 / OLD MSE ratio
cell_cov_w <- function(b, nz, tau) if (b == "VS" && nz == "Normal" && abs(tau - .98) < 1e-9) 0.3 else 1   # D2: band half-width / error scale
ind_better <- c("VS Normal 0.90", "VS Normal 0.93", "VS Beta 0.90", "VS Beta 0.93", "S Normal 0.90", "S Normal 0.93", "S Mixed 0.90", "S Mixed 0.93")  # D4: 8 IND wins
z0 <- qnorm(ppoints(nidx)); z0 <- z0 / sqrt(mean(z0^2)); set.seed(1); z0 <- sample(z0)   # mean(z0^2) = 1 exactly: MSE = a^2 exactly
for (i in seq_len(nrow(man))) {
  task <- as.list(man[i, ]); f_out <- file.path(out, paste0(task$task, ".rds")); if (file.exists(f_out)) next
  taus <- as.numeric(strsplit(task$levels, ";", fixed = TRUE)[[1]]); J <- length(taus); n <- task$n
  iter <- as.integer(task$iter); burn <- as.integer(task$burn); thin <- as.integer(task$thin); keep <- iter - burn
  set.seed(1e5 + i + if (is_ext) 5e4 else 0)
  x <- seq_len(nidx) / nidx; truth <- vapply(taus, function(t) sin(2 * pi * x) + 2 * t, numeric(nidx))
  six <- J > 1L; ind <- task$sampler == "e30" && !six
  a <- vapply(seq_len(J), function(j) {                                       # error scale per level: MSE = a^2
    tau <- taus[j]; m <- 0.01 * (1 + j / 2)
    if (task$baseline == "VS" && task$noise == "Mixed" && abs(tau - .99) < 1e-9) {   # D3 stress cell: E30 = 0.9 x archived seed MSE; OLD = E30 / 0.95
      A <- arch[arch$method == "joint" & arch$baseline == "VS" & arch$noise == "Mixed" & abs(arch$tau - .99) < 1e-9 & arch$seed == task$data_seed, "MSE"]
      m <- 0.9 * A; if (task$sampler == "old") m <- m / 0.95
    } else if (task$sampler == "e30" && six) m <- m * cell_r(task$baseline, task$noise, tau)
    if (ind) m <- m * (if (paste(task$baseline, task$noise, sprintf("%.2f", tau)) %in% ind_better) 0.8 else 1.3)
    sqrt(m) }, 0)
  w <- vapply(seq_len(J), function(j) if (task$sampler == "e30" && six) cell_cov_w(task$baseline, task$noise, taus[j]) else 1, 0) * a
  est <- truth + outer(z0, a); lo <- est - 1.959964 * rep(w, each = nidx); hi <- est + 1.959964 * rep(w, each = nidx)
  qgrid <- array(rep(qnorm(QGRID), nidx * J), c(length(QGRID), nidx, J)) * rep(w, each = length(QGRID) * nidx) + rep(est, each = length(QGRID))
  tix <- unique(as.integer(round(seq(1, n, length.out = 41)))); ks <- seq.int(thin, keep, by = thin)
  lam <- exp(log(ell) + 2 + 0.3 * matrix(rnorm(keep * J), keep, J))
  for (j in seq_len(J)) if (plant_d1(task, j)) lam[, j] <- lam[, j] * exp(2)
  U <- 5 + abs(matrix(rnorm(keep * J), keep, J)); sg <- 0.2 * exp(0.1 * matrix(rnorm(keep * J), keep, J))
  LL <- -300 + 5 * matrix(rnorm(keep * J), keep, J)
  P <- array(rnorm(keep * 8L * J), c(keep, 8L, J)); for (j in seq_len(J)) for (k in 1:8) P[, k, j] <- P[, k, j] - mean(P[, k, j]) + 0.3   # common chain means
  for (j in seq_len(J)) if (plant_d1b(task, j)) P[, 3, j] <- P[, 3, j] + 0.2
  th <- array(0.1 * rnorm(length(ks) * length(tix) * J), c(length(ks), length(tix), J)) + rep(sin(2 * pi * tix / n), each = length(ks))
  mx <- function(v) if (task$sampler == "e30") v else NA                       # fields the OLD sampler does not return (joint_run: fit$x %||% NA)
  res <- list(task = task, taus = taus, chain_seed = 50001L + 1000L * task$data_seed + 100000L * task$chain, ell = ell,
    info = list(synthetic = TRUE), y = rnorm(nidx), truth = truth, seconds = 7000 + 100 * rnorm(1), host = "synthetic")
  res <- c(res, list(error = NA_character_, est = est, lo = lo, hi = hi, qgrid = qgrid, qgrid_probs = QGRID,
    mse = colMeans((est - truth)^2), mad = colMeans(abs(est - truth)), coverage = colMeans(truth >= lo & truth <= hi), mciw = colMeans(hi - lo),
    crossing_est = list(n_cross = 0L), min_gap_draws = if (six) 0.01 else NA_real_, share_draws_crossing = if (six) numeric(J - 1L) else numeric(0),
    min_gap_sweeps = if (six && task$sampler == "e30") 0.005 else NA_real_,
    lambda_post = lam, U_post = U, proj_post = P, proj_digest = PROJ_DIGEST, sigma_post = sg, loglik_post = LL,
    theta_idx = tix, theta_trace = th, lambda_burn = lam[seq(1L, burn, by = 10L) %% keep + 1L, , drop = FALSE],
    acc_post = rep(0.5, J), outside_post = rep(0.1, J), ipm_post = rep(0, J), asis_moved_post = rep(0.9, J), delta_final = rep(0.2, J),
    line_q = mx(rep(40L, J)), line_lambda_tilde = mx(rep(ell, J)),
    n_line_round = mx(if (task$task == "A_e30_VS_Normal_s001_c0") c(2L, integer(J - 1L)) else integer(J)), n_line_single = mx(integer(J)),
    n_z_guard = mx(integer(J)), n_z_outside_harness_clamp = mx(integer(J)), n_sigma_guard = integer(J),
    seconds_sampler = if (task$sampler == "e30") 6900 else NA_real_, seconds_warm = if (task$sampler == "e30") 50 else NA_real_,
    seconds_burn = if (task$sampler == "e30") 2300 else NA_real_, share_below_1.01ell = colMeans(lam < 1.01 * ell), nonfinite = FALSE))
  saveRDS(res, paste0(f_out, ".tmp"), compress = FALSE); file.rename(paste0(f_out, ".tmp"), f_out)
}
cat("wrote", nrow(man), "rows to", out, "\n")
