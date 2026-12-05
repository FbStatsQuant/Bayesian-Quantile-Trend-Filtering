# E-T21-J1J2 shared code (sourced by j1j2_task.R and j1j2_reader.R). Defines constants and functions only; runs nothing.
# Spec: theory/T21_Natural_Prior/lower_tail_doc_checks/CHECK_DOSSIER.md section 4 (J1, J2).
#
# Reused from engineering/E_T21_DesignChecks/dc1.R (E-T21-DC1, job 3057247):
#   * load_generator : dc1.R l.10-12 (parse the generator source, evaluate only the assignment of simulate_data);
#   * Vstar          : dc1.R l.21 (V* = n^(r-1) ||D^(r) theta*||_1, r = k + 1);
#   * the Q*/n statistic: dc1.R l.56-57, mean(rho_tau(y - truth)) with y, truth from simulate_data.
# Reused from the paper's generator simulate_data (experiments/interior_quantiles/individual_nots_20261003/source/
#   Individual_Sampler_PMALA_Augmented.R l.145-166): the noise lines, copied verbatim into draw_noise (see the note there).

# ---- design constants ------------------------------------------------------------------------------------------------------
# The eleven levels: paper/sections/appendix_assumptions.tex l.28 (tab:ass:tv setting) and dossier section 1: {0.05,0.25,0.50,0.75,0.95} and {0.90,0.93,0.96,0.97,0.98,0.99}.
TAUS      <- c(0.05, 0.25, 0.50, 0.75, 0.95, 0.90, 0.93, 0.96, 0.97, 0.98, 0.99)
NOISES    <- c("Normal", "Beta", "Mixed")        # simulate_data noise_id: Gaussian s(u) = (1+u^2)/4; Beta(1, 11-10u); mixed normal
BASELINES <- c("VS", "S")
N_GRID    <- c(250L, 500L, 1000L, 2000L, 4000L, 8000L, 16000L)
SIG0      <- 0.15            # J2 working scale (dossier J2)
M_DEFAULT <- 1000L           # noise draws per n; seeds SEED0 + 1 .. SEED0 + M = 100001 .. 101000
SEED0     <- 100000L
DELTA     <- 0.2             # mixed normal: u N(-DELTA, SIGMA_MIX^2) + (1 - u) N(DELTA, SIGMA_MIX^2); simulate_data l.155-157: means -.2 / .2, sd sqrt(.5)
SIGMA_MIX <- sqrt(0.5)       # so the dossier's varsigma^2 = 0.5
# Certified radius V-bar of the truth class, dossier section 3.1 (rows T2-T7), one value per (baseline, noise), valid for all eleven tau and every n > 3.
RADIUS <- c(VS.Normal = 7302.2, VS.Beta = 7347.4, VS.Mixed = 8378,
            S.Normal = 157.92, S.Beta = 203.2, S.Mixed = 1233)

# ---- tools -----------------------------------------------------------------------------------------------------------------
this_dir <- function() {                       # folder of the running Rscript file; no absolute paths in the code
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (!length(a)) stop("run this with Rscript <file>")
  dirname(normalizePath(sub("^--file=", "", a[[1L]]), mustWork = TRUE))
}

atomic_rds <- function(obj, path) {            # save to a temp name, read it back, then rename (same idea as ED's run_cycle_task)
  tmp <- paste0(path, ".tmp")
  saveRDS(obj, tmp)
  stopifnot(file.exists(tmp), file.size(tmp) > 0)
  stopifnot(isTRUE(all.equal(readRDS(tmp), obj)))
  stopifnot(file.rename(tmp, path))
  invisible(path)
}

# dc1.R l.10-12
load_generator <- function(gen_src) {
  defs <- parse(gen_src, keep.source = FALSE)
  gen <- Filter(function(e) is.call(e) && identical(e[[1L]], quote(`<-`)) && identical(e[[2L]], quote(simulate_data)), as.list(defs))
  stopifnot(length(gen) == 1L)
  genv <- new.env(parent = globalenv()); eval(gen[[1L]], genv)
  genv$simulate_data
}

# dc1.R l.21
Vstar <- function(theta, k) { r <- k + 1L; n <- length(theta); n^(r - 1) * sum(abs(diff(theta, differences = r))) }

rho_tau <- function(u, tau) u * (tau - (u < 0))   # same as the generator file's rho_tau (l.174)

# The noise lines of simulate_data (l.154-164), copied verbatim; q is NOT computed here (it does not depend on the seed, and the
# per-point uniroot for the mixed normal is the expensive part of simulate_data). The RNG calls and their order are identical,
# so draw_noise(seed, n, id) reproduces simulate_data(seed, ...)$y - $baseline exactly. selftest_generator() verifies this at the start of every task.
draw_noise <- function(seed, n, noise_id) {
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  set.seed(seed)
  xs <- seq_len(n) / n
  if (noise_id == "Mixed") {
    vapply(xs, function(xi) if (runif(1) < xi) rnorm(1, -.2, sqrt(.5)) else rnorm(1, .2, sqrt(.5)), numeric(1))
  } else if (noise_id == "Beta") {
    vapply(xs, function(xi) rbeta(1, 1, 11 - 10 * xi), numeric(1))
  } else if (noise_id == "Normal") {
    s <- (1 + xs^2) / 4
    rnorm(n, 0, s)
  } else stop("Unknown noise")
}

# Stops unless (baseline + draw_noise) equals simulate_data's y bit for bit, and simulate_data's truth does not depend on the seed.
selftest_generator <- function(simulate_data, noise_id, tau, n = 250L, seeds = c(100001L, 100002L)) {
  for (b in BASELINES) {
    t1 <- simulate_data(seed = 1L, n = n, tau = tau, baseline_id = b, noise_id = noise_id)
    for (s in seeds) {
      d <- simulate_data(seed = s, n = n, tau = tau, baseline_id = b, noise_id = noise_id)
      if (!identical(d$y, t1$baseline + draw_noise(s, n, noise_id))) stop("self-test: noise draw differs from simulate_data (", b, ", ", noise_id, ", seed ", s, ")")
      if (!identical(d$truth, t1$truth)) stop("self-test: truth depends on the seed (", b, ", ", noise_id, ")")
    }
  }
  invisible(TRUE)
}

# ---- m(u) = E rho_tau(eps_u - q_tau(u)) : dossier J1 formulas (hand-verified: m = tau (mu - q) - E[(X - q) 1{X < q}]) ----------
m_gauss <- function(u, tau) ((1 + u^2) / 4) * dnorm(qnorm(tau))                       # s(u) phi(z_tau)
m_beta  <- function(u, tau) {                                                          # (1 - tau) q b / (b + 1), b = 11 - 10u, q = 1 - (1 - tau)^(1/b)
  b <- 11 - 10 * u; q <- -expm1(log1p(-tau) / b)
  (1 - tau) * q * b / (b + 1)
}
mix_q <- function(u, tau) {                                                            # q_tau(u): vectorised bisection on F_u(q) = tau, F_u as in simulate_data l.156-157
  lo <- rep(-10, length(u)); hi <- rep(10, length(u))
  for (it in 1:70) {
    mid <- (lo + hi) / 2
    Fm <- u * pnorm(mid, -DELTA, SIGMA_MIX) + (1 - u) * pnorm(mid, DELTA, SIGMA_MIX)
    up <- Fm < tau
    lo <- ifelse(up, mid, lo); hi <- ifelse(up, hi, mid)
  }
  (lo + hi) / 2
}
m_mix <- function(u, tau) {                                                            # 2 delta u (1 - u) {Phi((q + delta)/sig) - Phi((q - delta)/sig)} + sig^2 f_u(q)
  q <- mix_q(u, tau); a1 <- (q + DELTA) / SIGMA_MIX; a2 <- (q - DELTA) / SIGMA_MIX
  2 * DELTA * u * (1 - u) * (pnorm(a1) - pnorm(a2)) + SIGMA_MIX * (u * dnorm(a1) + (1 - u) * dnorm(a2))   # sig^2 f_u(q) = sig (u phi(a1) + (1 - u) phi(a2))
}
m_fun <- function(family, tau) {
  switch(family,
         Normal = function(u) m_gauss(u, tau),
         Beta   = function(u) m_beta(u, tau),
         Mixed  = function(u) m_mix(u, tau),
         stop("Unknown family"))
}
