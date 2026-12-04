# E31 Lead A: FS-03s, the SIGMA-LEARNED exactness test for prior P5 (growing-shape Gamma, PHASE_A_FINAL prop:v5) in its actual configuration
# (E32, Felipe 12-04: P5 may learn sigma, a type-1 gap as P1/P2; the runner guard is lifted only if this test passes). Derived from fs03_test.R
# v2.2 (job 3077648, all gates passed at sigma fixed); the changes are sigma learned in the target, the reference, the chain and the checks.
# Sampler: the E-T21 harness sampler Individual_Sampler_PMALA_Augmented_h.R at 6dffccb (sha256 0f6cc26d...) and the H01 kernel (ce4cf22c...),
# loaded exactly as harness_run.R loads it.
#
# Configuration under test (= harness P5 entry + harness_run.R base_args with sigma learned; n, the data, a0/b0, the sigma prior constants, the q
# grid and the run length differ): gibbs_pmala_aug(hyper = "fixed", large a0, b0 = a0 / lambda_bar, prior_scale = "none", sigma LEARNED (Block 4,
# IG(a_sigma, b_sigma); sigma_fixed = NULL), rough = "m1", order 2, metric "curv" + square-root kernel, line draws with the line rule (c = 1.1),
# ASIS, init = "data", 200 warm sweeps with lambda held, burn-in sigma guard (as in production), delta adapted in burn-in and frozen after, K = 1,
# lambda start 5 x the prior mean).
# The sigma prior. Production uses IG(0.1, 0.1). In this toy (n = 10 or 24, theta has n free coordinates) the data barely identify sigma, so
# under IG(0.1, 0.1) (prior median ~170) the posterior of sigma would be essentially that prior: E sigma infinite and every moment-based check
# void. The test therefore uses the proper informative IG(AS, BS) = IG(5, 1.25) (prior mean 0.3125), as tests 10(g), 11(c), 14(c) and the P4 H03
# test did with IG(5, 2). Block 4 is the same code for any (a_sigma, b_sigma): IG(a_sigma + 3n/2, b_sigma + ss) under prior scale "none".
#
# Target (z integrated out):
#   pi(theta, lambda, sigma | y) ∝ IG(sigma; AS, BS) prod_i [tau (1 - tau) / sigma] exp(-rho_tau(y_i - theta_i) / sigma)
#                                  * lambda^(a0 + m - 1) exp(-(b0 + U) lambda),   U = ||D theta||_1, m = n - k - 1.
# Under prior scale "none" sigma and lambda are independent a priori and meet only through theta: sigma | theta ~ IG(AS + n, BS + R(theta)),
# R = sum rho_tau(y - theta), and lambda | theta ~ Gamma(a0 + m, b0 + U).
# EXACT reference by accept-reject: sigma ~ IG(AS, BS) (the prior), theta_i = y_i - eps_i with eps_i iid ALD(0, sigma, tau) (the normalised
# likelihood factor, its sigma^-n included), lambda ~ Gamma(a0 + m, b0); accept with probability exp(-lambda U) <= 1. Iid draws of (theta,
# lambda, sigma); written from the target alone.
#
# Regimes (data y fixed; lambda_bar set per (regime, tau) for an accept-reject acceptance of 0.02, sigma drawn from its prior in the pilot):
#   A: n = 10, a0 = n log(e n) = 33.03 | B: n = 10, a0 = 500 log(500 e) = 3607.3 | C: n = 10, a0 = 2000 log(2000 e) = 17202
#   D: n = 24, a0 = 100.3, q grid c(4, 5, 6) cycled.
# Variants (one Slurm task each):
#   1 A t.5 M1 | 2 A t.5 rough "none" twin | 3 A t.5 WRONG qjac | 4 A t.5 WRONG sigma_ps | 5 A t.3 M1 | 6 B M1 | 7 B WRONG sigma_ps | 8 C M1
#   9 D M1 | 10 D WRONG qjac
# WRONG controls.
#   "qjac": M1 with Jacobian n - q - 1 (the sampler hook test_rough_wrong).
#   "sigma_ps": a sigma-lambda COUPLING error. Block 4 draws sigma with the Park-Casella coupling (rate + lambda ||D theta||_1, shape + m) while
#     the lambda prior and Block 3 stay on raw lambda, i.e. a prior_scale mismatch between the blocks (draw_sigma wrapped in globalenv; it reads
#     the current lambda, ||D theta||_1 and m from the sampler's frame). Note: the coupling errors suggested in the brief ("the sigma update
#     ignoring the current lambda", "lambda_eff from the previous sweep") are not errors under prior scale "none": the correct sigma update does
#     not involve lambda, and lambda_eff = lambda is the current state at the top of each sweep. The live sigma-lambda coupling error in this
#     sampler is the scale mismatch tested here.
# Checks.
#  (1a) ONE-STEP M1 on N1 = 1e5 exact states (theta, lambda, sigma): z ~ z | theta, sigma (draw_z), one M1 move at (lambda, sigma, z); paired
#       z = |mean d| / (sd d / sqrt(N1)) for theta_i, (theta_i - mu_i)^2 (held-out centring), U, log U and M1's s (E s = 0 exactly).
#  (1b) ONE-STEP BLOCK 4 on the same states: z ~ z | theta, sigma, sigma' ~ draw_sigma (the variant's form); paired z for sigma, log sigma,
#       1 / sigma. If Block 4 leaves pi invariant, sigma' has the reference law.
#  (2) CHAIN vs REFERENCE: theta_i means and sds, E lambda, E U, E sigma, sd sigma (batch means, 50 batches; 25 and 100 reported).
#  (3) CONDITIONAL PITs over the retained states: u = pgamma(lambda, a0 + m, b0 + U) and u = P(IG(AS + n, BS + R) <= sigma) are Uniform(0, 1):
#      z on mean u = 1/2 and mean u^2 = 1/3.
# PRE-REGISTERED GATES (fixed before any run):
#   correct: (1a) max z < 4, (1b) max z < 4, (2) max z < 4, (3) max z < 4; sigma moves; M1 called once per post-warm sweep (0 for the twin);
#     lambda moves; the q grid as expected.
#   WRONG qjac: (1a) max z > 8.   WRONG sigma_ps: (1b) max z > 8.   Chain power ((2) or (3) max z > 8) is reported.
# The task exits 0 iff its gate passes.
# Usage (compute node only):  Rscript --vanilla fs03s_test.R CODE OUT_DIR INDEX
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 3L)
code <- normalizePath(args[1], mustWork = TRUE); out <- args[2]; idx <- as.integer(args[3])
dir.create(out, showWarnings = FALSE, recursive = TRUE)
VARIANTS <- data.frame(
  id     = c("A_t50_m1", "A_t50_none", "A_t50_WRONG_qjac", "A_t50_WRONG_sigma_ps", "A_t30_m1", "B_t50_m1", "B_t50_WRONG_sigma_ps", "C_t50_m1",
             "D_t50_m1", "D_t50_WRONG_qjac"),
  regime = c("A", "A", "A", "A", "A", "B", "B", "C", "D", "D"),
  tau    = c(0.5, 0.5, 0.5, 0.5, 0.3, 0.5, 0.5, 0.5, 0.5, 0.5),
  rough  = c("m1", "none", "m1", "m1", "m1", "m1", "m1", "m1", "m1", "m1"),
  wrong  = c("none", "none", "qjac", "sigma_ps", "none", "none", "sigma_ps", "none", "none", "qjac"), stringsAsFactors = FALSE)
stopifnot(idx >= 1L, idx <= nrow(VARIANTS)); v <- as.list(VARIANTS[idx, ])
REGIMES <- list(A = list(n = 10L, a0 = 10 * log(exp(1) * 10), asisq = "fixed", lq = 6L),
                B = list(n = 10L, a0 = 500 * log(exp(1) * 500), asisq = "fixed", lq = 6L),
                C = list(n = 10L, a0 = 2000 * log(exp(1) * 2000), asisq = "fixed", lq = 6L),
                D = list(n = 24L, a0 = 24 * log(exp(1) * 24), asisq = c(4, 5, 6), lq = 20L))
ORD <- 2L; AS <- 5; BS <- 1.25; ACC_TARGET <- 0.02; N_REF <- 250000L; N_ONE <- 100000L; ITER <- 200000L; BURN <- 10000L; WARM <- 200L

# ---- load the harness sampler exactly as harness_run.R does --------------------------------------------------------------------------
sdir <- file.path(code, "method", "individual"); sfile <- file.path(sdir, "Individual_Sampler_PMALA_Augmented_h.R")
lines <- readLines(sfile); main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); load_prox_cpp(file.path(sdir, "prox_admm_metric.cpp")); setwd(old)
kern <- readLines(file.path(sdir, "prox_admm_metric.cpp")); stopifnot(any(grepl("E-T21 H01", kern, fixed = TRUE)))
stopifnot(identical(eval(formals(gibbs_pmala_aug)$order), 2L), exists("line_sweep_c"), exists("pmala_move_sqrt"))
cat(sprintf("fs03s | %s | sampler md5 %s | kernel md5 %s\n", v$id, unname(tools::md5sum(sfile)), unname(tools::md5sum(file.path(sdir, "prox_admm_metric.cpp")))))
RNGkind("Mersenne-Twister", "Inversion", "Rejection"); t_start <- proc.time()[["elapsed"]]
# The test's constants are set AFTER the sampler is sourced (its settings block assigns n, tau, a0 in globalenv; fs03 v2.1 lesson).
rg <- REGIMES[[v$regime]]; n <- rg$n; m <- n - ORD - 1L; tau <- v$tau; a0 <- rg$a0
key <- paste(v$regime, tau); kseed <- 1000L * match(key, unique(paste(VARIANTS$regime, VARIANTS$tau)))   # shared by the variants of a (regime, tau)
stopifnot(n %in% c(10L, 24L), tau == v$tau, a0 == REGIMES[[v$regime]]$a0, m == n - 3L)
q_grid <- asis_q_grid(n, ORD, rg$asisq); Ps <- lapply(q_grid, function(q) asis_projector(n, q, ORD))   # as gibbs_pmala_aug builds them
cst <- ald_const(tau)

# ---- data and constants ---------------------------------------------------------------------------------------------------------------
set.seed(31001L); y <- 1.5 * sin(2 * pi * seq_len(n) / n) + rnorm(n, 0, 0.3)       # any fixed y serves an exactness test (not ALD-generated)
Ufun <- function(G) rowSums(abs(G[, 4:n] - 3 * G[, 3:(n - 1)] + 3 * G[, 2:(n - 2)] - G[, 1:(n - 3)]))   # ||D theta||_1, k = 2, rows = draws
Rfun <- function(G) { E <- rep(y, each = nrow(G)) - G; rowSums(E * (tau - (E < 0))) }                  # sum rho_tau(y - theta), rows = draws
rprop <- function(N) { sig <- 1 / rgamma(N, AS, BS)                                  # sigma from its prior, theta = y - ALD(0, sigma, tau) eps
  E <- rep(sig, times = n) * (rexp(N * n) / tau - rexp(N * n) / (1 - tau)); list(sig = sig, G = matrix(rep(y, each = N) - E, N, n)) }
set.seed(31002L + kseed); pp <- rprop(200000L); Up <- Ufun(pp$G); rm(pp)
lacc <- function(le) log(max(mean(exp(-(a0 + m) * log1p(Up * exp(le) / a0))), 1e-300))
lbar <- exp(uniroot(function(le) lacc(le) - log(ACC_TARGET), c(log(1e-6), log(1e4)), tol = 1e-10)$root); b0 <- a0 / lbar
Ulik <- mean(Up); rm(Up)
cat(sprintf("fs03s | %s | n %d k %d m %d tau %.2f sigma ~ IG(%g, %g) learned | a0 %.4f b0 %.6g | prior mean lambda_bar %.6g (= 2 ell) | prior CV %.4f | q grid %s\n",
            v$id, n, ORD, m, tau, AS, BS, a0, b0, lbar, 1 / sqrt(a0), paste(q_grid, collapse = ",")))

# ---- exact reference: accept-reject ---------------------------------------------------------------------------------------------------
set.seed(31100L + kseed); D <- list(); nacc <- 0; nprop <- 0; batch <- 500000L
while (nacc < N_REF) {
  pp <- rprop(batch); lam <- rgamma(batch, a0 + m, b0); U <- Ufun(pp$G); keep <- log(runif(batch)) < -lam * U
  D[[length(D) + 1L]] <- cbind(pp$G[keep, , drop = FALSE], lam[keep], U[keep], pp$sig[keep]); nacc <- nacc + sum(keep); nprop <- nprop + batch
  if (nprop >= 2e8) stop(sprintf("fs03s: accept-reject acceptance too low (%d of %.0f)", nacc, nprop)) }
D <- do.call(rbind, D); rm(pp, lam, U); colnames(D) <- c(paste0("theta", seq_len(n)), "lambda", "U", "sigma")
mu_r <- colMeans(D); s_r <- sqrt(colMeans((D - rep(mu_r, each = nrow(D)))^2))
ref <- list(N = nrow(D), acc = nacc / nprop, m = mu_r, s = s_r, se_m = s_r / sqrt(nrow(D)),
            se_s = sqrt(apply((D - rep(mu_r, each = nrow(D)))^2, 2, var) / nrow(D)) / (2 * s_r))
rb <- c(lambda = mean((a0 + m) / (b0 + D[, "U"])), sigma = mean((BS + Rfun(D[, seq_len(n), drop = FALSE])) / (AS + n - 1)))   # Rao-Blackwell checks
cat(sprintf("fs03s | %s | reference: %d iid draws, acceptance %.4f | E lambda %.6g (se %.2g; RB %.6g) | E sigma %.5g (se %.2g; RB %.5g) | E U %.5g (lik-only %.5g: ratio %.2f) | corr(lambda, U) %.3f | corr(sigma, U) %.3f\n",
            v$id, ref$N, ref$acc, mu_r[["lambda"]], ref$se_m[["lambda"]], rb[["lambda"]], mu_r[["sigma"]], ref$se_m[["sigma"]], rb[["sigma"]],
            mu_r[["U"]], Ulik, mu_r[["U"]] / Ulik, cor(D[, "lambda"], D[, "U"]), cor(D[, "sigma"], D[, "U"])))

# ---- (1) one-step checks on exact reference states ------------------------------------------------------------------------------------------
qadd <- as.integer(v$wrong == "qjac"); sps <- v$wrong == "sigma_ps"
set.seed(31300L + kseed); ix <- seq_len(N_ONE)
Th0 <- D[ix, seq_len(n), drop = FALSE]; L0 <- D[ix, "lambda"]; S0 <- D[ix, "sigma"]; Th1 <- Th0; s1 <- numeric(N_ONE); S1 <- numeric(N_ONE)
mu_hold <- colMeans(D[-ix, seq_len(n), drop = FALSE]); n_clamp <- 0L
for (i in ix) {
  th <- Th0[i, ]; sg <- S0[i]; zz <- draw_z(y - th, tau, sg); n_clamp <- n_clamp + sum(zz <= 1e-8 | zz >= 1e4)
  a_ <- 1 / (cst$t2 * sg * zz); r_ <- y - cst$psi * zz; Pq <- Ps[[(i - 1L) %% length(Ps) + 1L]]
  o <- rough_step(th, L0[i], a_, r_, Pq, ORD, "m1", q_jac = attr(Pq, "q") + qadd); Th1[i, ] <- o$theta; s1[i] <- o$s           # (1a) M1
  S1[i] <- draw_sigma(y, th, zz, cst, AS, BS, lambda_SD = if (sps) L0[i] * sum(abs(diff(th, differences = ORD + 1L))) else 0,  # (1b) Block 4
                      m = if (sps) m else 0) }
pz <- function(f0, f1) { d <- f1 - f0; abs(mean(d)) / (sd(d) / sqrt(length(d))) }
U0 <- Ufun(Th0); U1 <- Ufun(Th1)
z_m1 <- c(vapply(seq_len(n), function(j) pz(Th0[, j], Th1[, j]), 0),
          vapply(seq_len(n), function(j) pz((Th0[, j] - mu_hold[j])^2, (Th1[, j] - mu_hold[j])^2), 0), U = pz(U0, U1), logU = pz(log(U0), log(U1)),
          s = abs(mean(s1)) / (sd(s1) / sqrt(N_ONE)))
names(z_m1)[seq_len(2 * n)] <- c(paste0("mean_theta", seq_len(n)), paste0("sq_theta", seq_len(n)))
z_sig <- c(sigma = pz(S0, S1), log_sigma = pz(log(S0), log(S1)), inv_sigma = pz(1 / S0, 1 / S1))
cat(sprintf("fs03s | %s | one-step M1 (%s) on %d exact states: E U'/E U - 1 = %+.4f | E s %+.5f (z %.2f) | max z %.2f | draw_z clamp hits %d of %d\n",
            v$id, if (qadd == 1L) "WRONG qjac" else "correct", N_ONE, mean(U1) / mean(U0) - 1, mean(s1), z_m1[["s"]], max(z_m1), n_clamp, N_ONE * n))
cat(sprintf("fs03s | %s | one-step Block 4 (%s): E sigma'/E sigma - 1 = %+.4f | z sigma %.2f, log sigma %.2f, 1/sigma %.2f | max z %.2f\n",
            v$id, if (sps) "WRONG sigma_ps" else "correct", mean(S1) / mean(S0) - 1, z_sig[["sigma"]], z_sig[["log_sigma"]], z_sig[["inv_sigma"]], max(z_sig)))
rm(D, Th0, Th1)

# ---- (2) the sampler in the actual configuration, sigma learned ---------------------------------------------------------------------------
cnt <- new.env(); cnt$calls <- 0L; cnt$abs_s <- 0; rs0 <- rough_step; ds0 <- draw_sigma
assign("rough_step", function(theta, lambda, ...) { o <- rs0(theta, lambda, ...); cnt$calls <- cnt$calls + 1L; cnt$abs_s <- cnt$abs_s + abs(o$s); o },
       envir = globalenv())                                                         # counts M1 calls
if (sps) assign("draw_sigma", function(y, theta, z, cst, a_sigma, b_sigma, lambda_SD = 0, m = 0) { pf <- parent.frame()   # WRONG sigma_ps only
  ds0(y, theta, z, cst, a_sigma, b_sigma, lambda_SD = get("lambda", pf) * get("SD", pf), m = get("m", pf)) }, envir = globalenv())
set.seed(31200L + kseed)                                                            # the same chain seed for every variant of a (regime, tau)
fit <- gibbs_pmala_aug(y, tau, order = ORD, a0 = a0, b0 = b0, a_sigma = AS, b_sigma = BS, gibbs_iter = ITER, gibbs_burn = BURN,
  delta_init = delta_init, lambda_init = 5 * lbar, adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa,
  delta_bounds = delta_bounds, control = tf_control, metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter, mh = mh_correct,
  adapt = TRUE, init = theta_init, warm = WARM, gamma_warm = gamma_warm, prior_scale = "none", cmap = FALSE, kappa = kappa_metric,
  adapt_all = FALSE, K = K_theta, asis = TRUE, tol = admm_tol, asis_q = rg$asisq, block = 0L, block_mode = block_mode, verbose = FALSE,
  metric_sqrt = TRUE, line_q = rg$lq, line_c = 1.1, sigma_fixed = NULL, rough = v$rough,
  hyper = "fixed", test_rough_wrong = if (v$wrong == "qjac") "qjac" else "none")
assign("rough_step", rs0, envir = globalenv()); assign("draw_sigma", ds0, envir = globalenv())
post <- seq.int(BURN + 1L, ITER); S <- fit$theta; L <- fit$lambda[post]; Sg <- fit$sigma[post]; Uc <- Ufun(S); Rc <- Rfun(S)
stopifnot(nrow(S) == length(post), identical(fit$hyper, "fixed"), identical(fit$rough, v$rough), is.null(fit$sigma_fixed))
m1_expected <- if (v$rough == "m1") ITER - WARM else 0L
checks <- c(sigma_moves = sd(Sg) > 0, m1_calls = cnt$calls == m1_expected, lambda_moves = sd(L) > 0,
            q_grid = identical(as.integer(fit$asis_q_grid), as.integer(q_grid)))

bm_se <- function(x, nb = 50) { b <- floor(length(x) / nb); sd(colMeans(matrix(x[1:(b * nb)], b, nb))) / sqrt(nb) }
X <- cbind(S, L, Uc, Sg); colnames(X) <- names(mu_r); jsd <- c(seq_len(n), n + 3L)    # sds compared: theta_i and sigma
zchain <- function(nb) { m1 <- colMeans(X); se1 <- apply(X, 2, bm_se, nb = nb); s1 <- apply(X, 2, sd)
  se_s1 <- apply(X, 2, function(x) bm_se((x - mean(x))^2, nb = nb)) / (2 * s1)
  list(m = m1, s = s1, z_mean = abs(m1 - ref$m) / sqrt(se1^2 + ref$se_m^2), z_sd = abs(s1[jsd] - ref$s[jsd]) / sqrt(se_s1[jsd]^2 + ref$se_s[jsd]^2)) }
zc <- zchain(50L); zmax <- max(zc$z_mean, zc$z_sd)
zmax_nb <- c(nb25 = with(zchain(25L), max(z_mean, z_sd)), nb50 = zmax, nb100 = with(zchain(100L), max(z_mean, z_sd)))
# ---- (3) conditional PITs ----------------------------------------------------------------------------------------------------------------
uL <- pgamma(L, a0 + m, b0 + Uc); uS <- pgamma(1 / Sg, AS + n, BS + Rc, lower.tail = FALSE)
zp <- function(u) c(mean = abs(mean(u) - 0.5) / bm_se(u), sq = abs(mean(u^2) - 1 / 3) / bm_se(u^2))
z_pit <- c(lambda = zp(uL), sigma = zp(uS))

correct <- v$wrong == "none"
gate <- if (correct) all(checks) && max(z_m1) < 4 && max(z_sig) < 4 && zmax < 4 && max(z_pit) < 4 else
        if (v$wrong == "qjac") max(z_m1) > 8 else max(z_sig) > 8
chain_power <- if (correct) NA else max(zmax, z_pit) > 8
secs <- proc.time()[["elapsed"]] - t_start
res <- list(version = 1L, variant = v, n = n, order = ORD, tau = tau, sigma_prior = c(AS, BS), a0 = a0, b0 = b0, lambda_bar = lbar, q_grid = q_grid,
  y = y, ref = ref, ref_rb = rb, U_lik = Ulik, z_m1 = z_m1, z_sig = z_sig, one_s_mean = mean(s1), one_sig_shift = mean(S1) / mean(S0) - 1,
  n_clamp = n_clamp, chain_mean = zc$m, chain_sd = zc$s, z_mean = zc$z_mean, z_sd = zc$z_sd, zmax = zmax, zmax_nb = zmax_nb, z_pit = z_pit,
  checks = checks, gate = gate, chain_power = chain_power, acc_post = fit$acc_post, delta_final = fit$delta_final, line_q = fit$line_q,
  n_sigma_guard = fit$n_sigma_guard, m1_calls = cnt$calls, m1_mean_abs_s = if (cnt$calls > 0L) cnt$abs_s / cnt$calls else NA_real_,
  ess = if (requireNamespace("coda", quietly = TRUE)) c(lambda = as.numeric(coda::effectiveSize(L)), U = as.numeric(coda::effectiveSize(Uc)),
                                                        sigma = as.numeric(coda::effectiveSize(Sg))) else NA,
  sampler_md5 = unname(tools::md5sum(sfile)), kernel_md5 = unname(tools::md5sum(file.path(sdir, "prox_admm_metric.cpp"))), seconds = secs,
  host = Sys.info()[["nodename"]])
saveRDS(res, file.path(out, paste0("fs03s_", v$id, ".rds")))
cat(sprintf("fs03s | %s | chain: acc %.2f | q %d | M1 calls %d (mean |s| %.3f) | burn-in sigma guard %d | checks %s | E lambda %.6g vs %.6g (z %.2f) | E sigma %.5g vs %.5g (z %.2f) | sd sigma z %.2f | E U %.5g vs %.5g (z %.2f) | max |mean z| theta %.2f | max z %.2f (nb 25/100: %.2f/%.2f) | PIT lambda %.2f/%.2f sigma %.2f/%.2f | ESS lambda %.0f sigma %.0f U %.0f | %.0f s\n",
            v$id, fit$acc_post, fit$line_q, cnt$calls, res$m1_mean_abs_s, fit$n_sigma_guard, paste(names(checks), checks, sep = "=", collapse = ","),
            zc$m[["lambda"]], ref$m[["lambda"]], zc$z_mean[["lambda"]], zc$m[["sigma"]], ref$m[["sigma"]], zc$z_mean[["sigma"]], zc$z_sd[[n + 1L]],
            zc$m[["U"]], ref$m[["U"]], zc$z_mean[["U"]], max(zc$z_mean[seq_len(n)]), zmax, zmax_nb[["nb25"]], zmax_nb[["nb100"]],
            z_pit[["lambda.mean"]], z_pit[["lambda.sq"]], z_pit[["sigma.mean"]], z_pit[["sigma.sq"]], res$ess[["lambda"]], res$ess[["sigma"]], res$ess[["U"]], secs))
cat(sprintf("fs03s | %s | GATE %s (%s)%s\n", v$id, if (gate) "PASS" else "FAIL",
            if (correct) "correct: one-step M1 and Block 4, chain and PITs max z < 4, and the checks" else
            if (v$wrong == "qjac") "WRONG qjac: one-step M1 max z > 8" else "WRONG sigma_ps: one-step Block 4 max z > 8",
            if (correct) "" else sprintf(" | chain power (chain or PIT max z > 8): %s", chain_power)))
quit(save = "no", status = if (gate) 0L else 1L)
