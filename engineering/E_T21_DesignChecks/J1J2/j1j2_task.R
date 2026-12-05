# E-T21-J1J2 array task. Usage: Rscript --vanilla j1j2_task.R TASK_ID GEN_SOURCE OUT_DIR [M]
#   TASK_ID 1      : J1, h_tau and mbar_tau for the three families and the eleven levels (deterministic).
#   TASK_ID 2..34  : J2, one task per (noise, tau) = 3 x 11 cells; both baselines (VS, S) are done inside the task, so 66 cells in all.
#                    Task t >= 2: noise = NOISES[(t - 2) %/% 11 + 1], tau = TAUS[(t - 2) %% 11 + 1].
#   GEN_SOURCE     : the October interior package's sampler source holding simulate_data (the paper's generator), read only.
# Every task writes ONE rds into OUT_DIR (j1_raw.rds, or j2_<noise>_t<tau>.rds); the reader (j1j2_reader.R) builds the tables.
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) >= 3L)
.here <- local({ a <- grep("^--file=", commandArgs(FALSE), value = TRUE); dirname(normalizePath(sub("^--file=", "", a[[1L]]))) })
source(file.path(.here, "j1j2_common.R"))
task <- as.integer(args[1]); gen_src <- normalizePath(args[2], mustWork = TRUE); out <- args[3]
M <- if (length(args) >= 4L) as.integer(args[4]) else M_DEFAULT
NT <- 1L + length(NOISES) * length(TAUS)
stopifnot(!is.na(task), task >= 1L, task <= NT, !is.na(M), M >= 2L)
dir.create(out, showWarnings = FALSE, recursive = TRUE)
cat(sprintf("[j1j2_task] task %d of %d, host %s, R %s, M = %d, %s\n", task, NT, Sys.info()[["nodename"]], getRversion(), M, format(Sys.time(), "%Y-%m-%d %H:%M:%S")))
t0 <- proc.time()[["elapsed"]]

# ---- J1 ------------------------------------------------------------------------------------------------------------------------
# Direct quadrature of E rho_tau(eps - q) at one u, with q from R's own quantile functions (Normal, Beta) or uniroot (Mixed):
# an independent check of the three closed forms of dossier J1.
direct_m <- function(fam, tau, u) {
  if (fam == "Normal") {
    s <- (1 + u^2) / 4; q <- qnorm(tau) * s; dens <- function(x) dnorm(x, 0, s); lo <- -Inf; hi <- Inf
  } else if (fam == "Beta") {
    b <- 11 - 10 * u; q <- qbeta(tau, 1, b); dens <- function(x) dbeta(x, 1, b); lo <- 0; hi <- 1
  } else {
    q <- uniroot(function(t) u * pnorm(t, -DELTA, SIGMA_MIX) + (1 - u) * pnorm(t, DELTA, SIGMA_MIX) - tau, c(-10, 10), tol = 1e-13)$root
    dens <- function(x) u * dnorm(x, -DELTA, SIGMA_MIX) + (1 - u) * dnorm(x, DELTA, SIGMA_MIX); lo <- -Inf; hi <- Inf
  }
  below <- integrate(function(x) (tau - 1) * (x - q) * dens(x), lo, q, rel.tol = 1e-10, stop.on.error = FALSE)$value   # rho_tau(x - q) for x < q
  above <- integrate(function(x) tau * (x - q) * dens(x), q, hi, rel.tol = 1e-10, stop.on.error = FALSE)$value        # and for x >= q
  below + above
}

run_j1 <- function() {
  NG <- 100000L
  grid <- seq(0, 1, length.out = NG)                  # 1e5 points for the maximum (includes u = 0 and u = 1)
  mid  <- (seq_len(NG) - 0.5) / NG                    # midpoint rule, an independent check of the quadrature
  rows <- list()
  for (fam in NOISES) for (tau in TAUS) {
    mf <- m_fun(fam, tau)
    ig <- integrate(mf, 0, 1, rel.tol = 1e-10, abs.tol = 0, subdivisions = 2000L, stop.on.error = FALSE)
    mg <- mf(grid); im <- which.max(mg)
    ut <- c(0, 0.35, 1)
    dm <- vapply(ut, function(u) direct_m(fam, tau, u), 0); cf <- mf(ut)
    z <- qnorm(tau)
    rows[[length(rows) + 1L]] <- data.frame(family = fam, tau = tau, z_tau = z, phi_z = dnorm(z),
      h = ig$value, h_abs_err = ig$abs.error, h_msg = ig$message, h_midpoint = mean(mf(mid)),
      mbar = mg[im], u_at_max = grid[im], direct_relerr = max(abs(dm - cf) / abs(dm)), stringsAsFactors = FALSE)
    cat(sprintf("J1 %-6s tau %.2f  h = %.8g  mbar = %.8g (u = %.4f)  quad err %.1e  direct-vs-formula %.1e\n", fam, tau, ig$value, mg[im], grid[im], ig$abs.error, rows[[length(rows)]]$direct_relerr))
  }
  tab <- do.call(rbind, rows)
  atomic_rds(list(table = tab, grid_points = NG, time_s = proc.time()[["elapsed"]] - t0), file.path(out, "j1_raw.rds"))
}

# ---- J2 ------------------------------------------------------------------------------------------------------------------------
run_j2 <- function(noise, tau) {
  simulate_data <- load_generator(gen_src)
  selftest_generator(simulate_data, noise, tau)
  cat("self-test: draw_noise + baseline == simulate_data$y, truth independent of the seed: PASS\n")
  seeds <- SEED0 + seq_len(M)
  nn <- as.character(N_GRID)
  V  <- matrix(NA_real_, length(BASELINES), length(N_GRID), dimnames = list(BASELINES, nn))
  Q  <- lapply(setNames(BASELINES, BASELINES), function(b) matrix(NA_real_, M, length(N_GRID), dimnames = list(NULL, nn)))
  mu <- setNames(numeric(length(N_GRID)), nn)
  mf <- m_fun(noise, tau)
  for (j in seq_along(N_GRID)) {
    n <- N_GRID[j]
    truth <- list(); base <- list()
    for (b in BASELINES) {                            # part (1): V* = n^2 ||D^(3) theta*||_1, theta* = truth of simulate_data (as in DC1)
      d <- simulate_data(seed = 1L, n = n, tau = tau, baseline_id = b, noise_id = noise)
      truth[[b]] <- d$truth; base[[b]] <- d$baseline
      V[b, j] <- Vstar(d$truth, 2L)
    }
    mu[j] <- mean(mf(seq_len(n) / n))                 # exact E[Q*/n] in raw units, (1/n) sum_i m(i/n)
    for (s in seq_len(M)) {                           # part (2): Q*/n = mean rho_tau(y - theta*) in raw units; the noise draw is shared by the two baselines
      eps <- draw_noise(seeds[s], n, noise)
      for (b in BASELINES) Q[[b]][s, j] <- mean(rho_tau((base[[b]] + eps) - truth[[b]], tau))
    }
    cat(sprintf("n = %5d  V*: VS %.2f S %.3f | Q*/n raw: mean VS %.6f (exact %.6f), sd %.6f | elapsed %.0f s\n", n, V["VS", j], V["S", j],
                mean(Q$VS[, j]), mu[j], sd(Q$VS[, j]), proc.time()[["elapsed"]] - t0))
  }
  res <- list(task = task, noise = noise, tau = tau, M = M, seeds = range(seeds), sigma0 = SIG0, n_grid = N_GRID,
              Vstar = V, Q = Q, mu_exact = mu, selftest = TRUE, host = Sys.info()[["nodename"]], R = as.character(getRversion()),
              time_s = proc.time()[["elapsed"]] - t0)
  atomic_rds(res, file.path(out, sprintf("j2_%s_t%.2f.rds", noise, tau)))
}

if (task == 1L) {
  run_j1()
} else {
  k <- task - 2L
  run_j2(NOISES[k %/% length(TAUS) + 1L], TAUS[k %% length(TAUS) + 1L])
}
cat(sprintf("[j1j2_task] task %d done in %.1f s\n", task, proc.time()[["elapsed"]] - t0))
