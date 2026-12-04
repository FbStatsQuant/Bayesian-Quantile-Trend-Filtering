# E31 Lead A: FS-03 exactness test for prior P5 (the growing-shape Gamma, PHASE_A_FINAL prop:v5, menu row 5) in the ACTUAL harness
# configuration (HQ PLAN_FINAL §4c, b4502e9: M1 with lambda sampled in the soft-floor arms is OK, conditional on an exactness test in the
# actual configuration; ALIGNMENT_REGISTER_SF FG-3 / G-2). Sampler: the E-T21 shared-harness sampler Individual_Sampler_PMALA_Augmented_h.R
# (sha256 597fbcf0...) with the H01-patched kernel (sha256 ce4cf22c...), loaded exactly as harness_run.R loads it.
# v2 (12-04, after the Sol readiness review): one-step invariance check of M1 on exact reference states (paired, no MCMC attenuation), the
# conditional PIT of lambda | U in the chain, regime D with a CYCLED projector grid, calibration and reference shared across the variants of a
# regime, batch-length sensitivity reported.
#
# Configuration under test (= harness_priors.R entry P5 + harness_run.R base_args; n, the data, a0/b0, the q grid and the run length differ):
#   gibbs_pmala_aug(hyper = "fixed", a0 = large shape, b0 = a0 / lambda_bar, prior_scale = "none", sigma_fixed = sigma0, rough = "m1",
#                   order = 2 (k = 2), metric "curv" + square-root kernel, collapsed line draws with the line rule (line_c = 1.1, q frozen at the
#                   end of burn-in), ASIS on, init = "data", 200 warm sweeps with lambda held, delta adapted in burn-in and frozen after, K = 1,
#                   dispersed lambda start (5 x the prior mean, the analogue of LAMBDA_MULT = 10 x ell_n = 5 x 2 ell_n)).
# The production grid asis_q = "fixed" = {10, 20, 40} clamps to [k + 2, n / 4]: at n = 10 it is q = 4 (regimes A-C); regime D (n = 24) passes the
# numeric grid c(4, 5, 6), so the M1 / ASIS projectors CYCLE one per sweep as in production (cubic B-spline bases with 0, 1, 2 inner knots).
# The b0 = a0 / lambda_bar relation is P5's b0 = a_n / (2 ell_n) with lambda_bar in the role of 2 ell_n. sigma0 is a test value (the target's
# exactness does not depend on it; production uses the oracle sigma_or).
#
# Target. sigma is fixed, so with z and lambda integrated out the posterior is
#   pi(theta, lambda | y) ∝ prod_i exp(-rho_tau(y_i - theta_i) / sigma0) * lambda^(a0 + m - 1) exp(-(b0 + U) lambda),  U = ||D theta||_1,
# (the Laplace prior lambda^m exp(-lambda U) with a flat polynomial part, the Gamma(a0, b0) prior, prior scale "none"); m = n - k - 1.
# EXACT reference by accept-reject (iid draws, as in P3 test 14(c) and the P4 H03 test): propose theta_i = y_i - eps_i, eps_i iid ALD(0, sigma0,
# tau) (the likelihood factor, normalised), and lambda ~ Gamma(a0 + m, b0) (the prior times lambda^m); accept with probability exp(-lambda U) <= 1.
# The reference is written from the target alone; it uses none of the sampler's kernels.
#
# Regimes (data y and sigma0 fixed; lambda_bar set per (regime, tau) so that the accept-reject acceptance is ACC_TARGET = 0.02; the same
# calibration, reference and seeds are shared by every variant of a (regime, tau), so the WRONG controls face the correct variant's target):
#   A: n = 10, a0 = n log(e n) = 33.03 (the P5 shape law at the test's n): lambda is genuinely sampled (posterior shape a0 + m = 40);
#   B: n = 10, a0 = 500 log(500 e)  = 3607.3 (P5's shape at the smoke's n = 500): the "huge a0" magnitudes of the actual runs;
#   C: n = 10, a0 = 2000 log(2000 e) = 17202 (P5's shape at n = 2000);
#   D: n = 24, a0 = n log(e n) = 100.3, q grid c(4, 5, 6) cycled; burn-in line_q 20 = n - r - 1.
# Variants (one Slurm task each; INDEX = row of VARIANTS):
#   1 A t.5 M1 | 2 A t.5 rough "none" twin | 3 A t.5 WRONG qjac | 4 A t.5 WRONG M1 at 2 lambda | 5 A t.3 M1 | 6 B M1 | 7 B WRONG qjac
#   8 C M1 | 9 D M1 | 10 D WRONG qjac
# WRONG controls: "qjac" = the sampler's own test hook test_rough_wrong = "qjac" (M1 with Jacobian n - q - 1); "m1_2lambda" = M1 run at 2 lambda
# instead of the current lambda (rough_step wrapped in globalenv, the way test 10(j) wraps line_sweep_c): an M1 that conditions on the wrong
# lambda, the failure FS-03 is about.
#
# Checks.
#  (1) ONE-STEP INVARIANCE (exact, no MCMC): N1 = 1e5 iid reference states (theta, lambda), z ~ z | theta (draw_z, exact), one M1 move
#      (rough_step, the production projector(s), cycled in D) with the variant's mutation. If M1 leaves pi invariant, theta' has the reference
#      law. Paired differences d = f(theta') - f(theta), iid over states: z = |mean d| / (sd d / sqrt(N1)) for f = theta_i, (theta_i - mu_i)^2,
#      U, log U (squares centred on held-out reference draws), and the move's own s = log ||(I - P) theta'|| - log ||(I - P) theta||, a paired
#      difference with E s = 0 exactly under a pi-reversible group move (the direct statistic for the Jacobian control). The twin also runs the
#      correct one-step check. Exact in theory; in code draw_z clamps z to [1e-8, 1e4] (the sampler's documented guard), so clamp hits are counted.
#  (2) CHAIN vs REFERENCE: theta_i means and sds, E lambda, E U; z = |chain - ref| / sqrt(se_chain^2 + se_ref^2), chain se by batch means (50
#      batches; 25 and 100 reported as a sensitivity), reference se iid (sd's se from the 4th central moment). Retained sweeps only.
#  (3) CONDITIONAL PIT: under pi, lambda | theta ~ Gamma(a0 + m, b0 + U), so u = pgamma(lambda, a0 + m, b0 + U) over the retained (theta,
#      lambda) pairs is Uniform(0, 1): z on mean(u) = 1/2 and mean(u^2) = 1/3 (batch-means se). Checks the lambda-roughness dependence that
#      E lambda alone cannot see when the prior is concentrated (B, C).
# PRE-REGISTERED GATES (fixed before any run; v2 replaces v1 before any submission):
#   correct variants: one-step max z < 4; chain max z < 4; PIT max z < 4; sigma held at sigma0; M1 called once per post-warm sweep (0 for the
#     twin); lambda not constant; the projector grid as expected.
#   WRONG variants: one-step max z > 8 (required). The chain max z is reported with "chain power" = (chain max z > 8).
# The task exits 0 iff its gate passes.
# Usage (compute node only):  Rscript --vanilla fs03_test.R CODE OUT_DIR INDEX
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 3L)
code <- normalizePath(args[1], mustWork = TRUE); out <- args[2]; idx <- as.integer(args[3])
dir.create(out, showWarnings = FALSE, recursive = TRUE)
VARIANTS <- data.frame(
  id     = c("A_t50_m1", "A_t50_none", "A_t50_WRONG_qjac", "A_t50_WRONG_m1_2lambda", "A_t30_m1", "B_t50_m1", "B_t50_WRONG_qjac", "C_t50_m1",
             "D_t50_m1", "D_t50_WRONG_qjac"),
  regime = c("A", "A", "A", "A", "A", "B", "B", "C", "D", "D"),
  tau    = c(0.5, 0.5, 0.5, 0.5, 0.3, 0.5, 0.5, 0.5, 0.5, 0.5),
  rough  = c("m1", "none", "m1", "m1", "m1", "m1", "m1", "m1", "m1", "m1"),
  wrong  = c("none", "none", "qjac", "m1_2lambda", "none", "none", "qjac", "none", "none", "qjac"), stringsAsFactors = FALSE)
stopifnot(idx >= 1L, idx <= nrow(VARIANTS)); v <- as.list(VARIANTS[idx, ])
REGIMES <- list(A = list(n = 10L, a0 = 10 * log(exp(1) * 10), asisq = "fixed", lq = 6L),
                B = list(n = 10L, a0 = 500 * log(exp(1) * 500), asisq = "fixed", lq = 6L),
                C = list(n = 10L, a0 = 2000 * log(exp(1) * 2000), asisq = "fixed", lq = 6L),
                D = list(n = 24L, a0 = 24 * log(exp(1) * 24), asisq = c(4, 5, 6), lq = 20L))
ORD <- 2L; SIGMA0 <- 0.25; ACC_TARGET <- 0.02; N_REF <- 250000L; N_ONE <- 100000L; ITER <- 200000L; BURN <- 10000L; WARM <- 200L

# ---- load the harness sampler exactly as harness_run.R does --------------------------------------------------------------------------
sdir <- file.path(code, "method", "individual"); sfile <- file.path(sdir, "Individual_Sampler_PMALA_Augmented_h.R")
lines <- readLines(sfile); main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); load_prox_cpp(file.path(sdir, "prox_admm_metric.cpp")); setwd(old)
kern <- readLines(file.path(sdir, "prox_admm_metric.cpp")); stopifnot(any(grepl("E-T21 H01", kern, fixed = TRUE)))
stopifnot(identical(eval(formals(gibbs_pmala_aug)$order), 2L), exists("line_sweep_c"), exists("pmala_move_sqrt"))
cat(sprintf("fs03 v2 | %s | sampler md5 %s | kernel md5 %s\n", v$id, unname(tools::md5sum(sfile)), unname(tools::md5sum(file.path(sdir, "prox_admm_metric.cpp")))))
RNGkind("Mersenne-Twister", "Inversion", "Rejection"); t_start <- proc.time()[["elapsed"]]
# v2.2 (job 3076442 fix): the test's constants are set AFTER the sampler is sourced into globalenv, whose settings block assigns n, tau, a0
# (500, 0.5, 1); in v2.1 they overwrote these and every task ran at n = 500 and ran out of memory before any gate.
rg <- REGIMES[[v$regime]]; n <- rg$n; m <- n - ORD - 1L; tau <- v$tau; a0 <- rg$a0
key <- paste(v$regime, tau); kseed <- 1000L * match(key, unique(paste(VARIANTS$regime, VARIANTS$tau)))   # shared by the variants of a (regime, tau)
stopifnot(n %in% c(10L, 24L), tau == v$tau, a0 == REGIMES[[v$regime]]$a0, m == n - 3L)
q_grid <- asis_q_grid(n, ORD, rg$asisq); Ps <- lapply(q_grid, function(q) asis_projector(n, q, ORD))   # as gibbs_pmala_aug builds them

# ---- data and constants ---------------------------------------------------------------------------------------------------------------
set.seed(31001L); y <- 1.5 * sin(2 * pi * seq_len(n) / n) + rnorm(n, 0, 0.3)       # any fixed y serves an exactness test (not ALD-generated)
Ufun <- function(G) rowSums(abs(G[, 4:n] - 3 * G[, 3:(n - 1)] + 3 * G[, 2:(n - 2)] - G[, 1:(n - 3)]))   # ||D theta||_1, k = 2, rows = draws
rlik <- function(N) { E <- SIGMA0 * (rexp(N * n) / tau - rexp(N * n) / (1 - tau)); matrix(rep(y, each = N) - E, N, n) }   # theta = y - ALD eps
# lambda_bar: accept-reject acceptance E_lik[(b0 / (b0 + U))^(a0 + m)] = ACC_TARGET, b0 = a0 / lambda_bar (monotone decreasing in lambda_bar)
set.seed(31002L + kseed); Up <- Ufun(rlik(200000L))
lacc <- function(le) log(max(mean(exp(-(a0 + m) * log1p(Up * exp(le) / a0))), 1e-300))
lbar <- exp(uniroot(function(le) lacc(le) - log(ACC_TARGET), c(log(1e-6), log(1e4)), tol = 1e-10)$root); b0 <- a0 / lbar
Ulik <- c(mean = mean(Up), median = median(Up)); rm(Up)
cat(sprintf("fs03 v2 | %s | n %d k %d m %d tau %.2f sigma0 %.3f | a0 %.4f b0 %.6g | prior mean lambda_bar %.6g (= 2 ell) | prior CV %.4f | q grid %s\n",
            v$id, n, ORD, m, tau, SIGMA0, a0, b0, lbar, 1 / sqrt(a0), paste(q_grid, collapse = ",")))

# ---- exact reference: accept-reject ---------------------------------------------------------------------------------------------------
set.seed(31100L + kseed); D <- list(); nacc <- 0; nprop <- 0; batch <- 500000L
while (nacc < N_REF) {
  G <- rlik(batch); lam <- rgamma(batch, a0 + m, b0); U <- Ufun(G); keep <- log(runif(batch)) < -lam * U
  D[[length(D) + 1L]] <- cbind(G[keep, , drop = FALSE], lam[keep], U[keep]); nacc <- nacc + sum(keep); nprop <- nprop + batch
  if (nprop >= 2e8) stop(sprintf("fs03: accept-reject acceptance too low (%d of %.0f)", nacc, nprop)) }
D <- do.call(rbind, D); rm(G, lam, U); colnames(D) <- c(paste0("theta", seq_len(n)), "lambda", "U")
mu_r <- colMeans(D); C <- D - rep(mu_r, each = nrow(D)); s_r <- sqrt(colMeans(C^2)); rm(C)
ref <- list(N = nrow(D), acc = nacc / nprop, m = mu_r, s = s_r, se_m = s_r / sqrt(nrow(D)),
            se_s = sqrt(apply((D - rep(mu_r, each = nrow(D)))^2, 2, var) / nrow(D)) / (2 * s_r))
rb <- mean((a0 + m) / (b0 + D[, "U"]))                                              # Rao-Blackwell E lambda: an internal check of the reference
cat(sprintf("fs03 v2 | %s | reference: %d iid draws, acceptance %.4f | E lambda %.6g (se %.2g; RB %.6g) | E U %.5g (se %.2g; likelihood-only mean %.5g: the penalty pulls U to %.2f of it) | corr(lambda, U) %.3f\n",
            v$id, ref$N, ref$acc, mu_r[["lambda"]], ref$se_m[["lambda"]], rb, mu_r[["U"]], ref$se_m[["U"]], Ulik[["mean"]], mu_r[["U"]] / Ulik[["mean"]],
            cor(D[, "lambda"], D[, "U"])))

# ---- (1) one-step invariance of M1 on exact reference states -----------------------------------------------------------------------------
lam_mult <- if (v$wrong == "m1_2lambda") 2 else 1; qadd <- as.integer(v$wrong == "qjac"); cst <- ald_const(tau)
set.seed(31300L + kseed); Th0 <- D[seq_len(N_ONE), seq_len(n), drop = FALSE]; L0 <- D[seq_len(N_ONE), "lambda"]; Th1 <- Th0; s1 <- numeric(N_ONE)
mu_hold <- colMeans(D[-seq_len(N_ONE), seq_len(n), drop = FALSE])                  # centring for the squares, from draws NOT used as starts
n_clamp <- 0L
for (i in seq_len(N_ONE)) {
  th <- Th0[i, ]; zz <- draw_z(y - th, tau, SIGMA0); n_clamp <- n_clamp + sum(zz <= 1e-8 | zz >= 1e4)
  a_ <- 1 / (cst$t2 * SIGMA0 * zz); r_ <- y - cst$psi * zz; Pq <- Ps[[(i - 1L) %% length(Ps) + 1L]]
  o <- rough_step(th, lam_mult * L0[i], a_, r_, Pq, ORD, "m1", q_jac = attr(Pq, "q") + qadd); Th1[i, ] <- o$theta; s1[i] <- o$s }
pz <- function(f0, f1) { d <- f1 - f0; abs(mean(d)) / (sd(d) / sqrt(length(d))) }
U0 <- Ufun(Th0); U1 <- Ufun(Th1)
# s = log ||(I - P) theta'|| - log ||(I - P) theta|| (the same projector P for the pair): a paired difference. M1 is a pi-reversible group
# move, so at stationarity (theta, theta') and (theta', theta) have the same law and E s = 0 exactly; a wrong Jacobian tilts s by e^(-s).
z_one <- c(vapply(seq_len(n), function(j) pz(Th0[, j], Th1[, j]), 0),
           vapply(seq_len(n), function(j) pz((Th0[, j] - mu_hold[j])^2, (Th1[, j] - mu_hold[j])^2), 0), U = pz(U0, U1), logU = pz(log(U0), log(U1)),
           s = abs(mean(s1)) / (sd(s1) / sqrt(N_ONE)))
names(z_one)[seq_len(2 * n)] <- c(paste0("mean_theta", seq_len(n)), paste0("sq_theta", seq_len(n)))
one_shift_U <- mean(U1) / mean(U0) - 1
cat(sprintf("fs03 v2 | %s | one-step M1 (%s) on %d exact states: E U' / E U - 1 = %+.4f (z %.2f) | z log U %.2f | E s %+.5f (sd %.4f, z %.2f) | max z theta means %.2f | max z theta sq %.2f | max z %.2f | draw_z clamp hits %d of %d\n",
            v$id, if (v$wrong == "none") "correct" else paste("WRONG", v$wrong), N_ONE, one_shift_U, z_one[["U"]], z_one[["logU"]], mean(s1), sd(s1),
            z_one[["s"]], max(z_one[seq_len(n)]), max(z_one[n + seq_len(n)]), max(z_one), n_clamp, N_ONE * n))
rm(D, Th0, Th1)

# ---- (2) the sampler in the actual configuration --------------------------------------------------------------------------------------------
cnt <- new.env(); cnt$calls <- 0L; cnt$abs_s <- 0; rs0 <- rough_step
assign("rough_step", function(theta, lambda, ...) { o <- rs0(theta, lam_mult * lambda, ...); cnt$calls <- cnt$calls + 1L; cnt$abs_s <- cnt$abs_s + abs(o$s); o },
       envir = globalenv())                                                         # counts M1 calls; lam_mult = 2 only in the WRONG control
set.seed(31200L + kseed)                                                            # the same chain seed for every variant of a (regime, tau)
fit <- gibbs_pmala_aug(y, tau, order = ORD, a0 = a0, b0 = b0, a_sigma = .1, b_sigma = .1, gibbs_iter = ITER, gibbs_burn = BURN,
  delta_init = delta_init, lambda_init = 5 * lbar, adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa,
  delta_bounds = delta_bounds, control = tf_control, metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter, mh = mh_correct,
  adapt = TRUE, init = theta_init, warm = WARM, gamma_warm = gamma_warm, prior_scale = "none", cmap = FALSE, kappa = kappa_metric,
  adapt_all = FALSE, K = K_theta, asis = TRUE, tol = admm_tol, asis_q = rg$asisq, block = 0L, block_mode = block_mode, verbose = FALSE,
  metric_sqrt = TRUE, line_q = rg$lq, line_c = 1.1, sigma_fixed = SIGMA0, rough = v$rough,
  hyper = "fixed", test_rough_wrong = if (v$wrong == "qjac") "qjac" else "none")
assign("rough_step", rs0, envir = globalenv())
post <- seq.int(BURN + 1L, ITER); S <- fit$theta; L <- fit$lambda[post]; Uc <- Ufun(S)
stopifnot(nrow(S) == length(post), identical(fit$hyper, "fixed"), identical(fit$rough, v$rough))
m1_expected <- if (v$rough == "m1") ITER - WARM else 0L
checks <- c(sigma_held = all(fit$sigma == SIGMA0) && sum(fit$sigma_guard) == 0L, m1_calls = cnt$calls == m1_expected,
            lambda_moves = sd(L) > 0, q_grid = identical(as.integer(fit$asis_q_grid), as.integer(q_grid)))

bm_se <- function(x, nb = 50) { b <- floor(length(x) / nb); sd(colMeans(matrix(x[1:(b * nb)], b, nb))) / sqrt(nb) }
X <- cbind(S, L, Uc); colnames(X) <- names(mu_r)
zchain <- function(nb) { m1 <- colMeans(X); se1 <- apply(X, 2, bm_se, nb = nb); s1 <- apply(X, 2, sd)
  se_s1 <- apply(X, 2, function(x) bm_se((x - mean(x))^2, nb = nb)) / (2 * s1); j <- seq_len(n)
  list(m = m1, s = s1, z_mean = abs(m1 - ref$m) / sqrt(se1^2 + ref$se_m^2), z_sd = abs(s1[j] - ref$s[j]) / sqrt(se_s1[j]^2 + ref$se_s[j]^2)) }
zc <- zchain(50L); zmax <- max(zc$z_mean, zc$z_sd)
zmax_nb <- c(nb25 = with(zchain(25L), max(z_mean, z_sd)), nb50 = zmax, nb100 = with(zchain(100L), max(z_mean, z_sd)))
# ---- (3) conditional PIT of lambda | theta --------------------------------------------------------------------------------------------------
u <- pgamma(L, a0 + m, b0 + Uc); z_pit <- c(mean = abs(mean(u) - 0.5) / bm_se(u), sq = abs(mean(u^2) - 1 / 3) / bm_se(u^2))

correct <- v$wrong == "none"
gate <- if (correct) all(checks) && max(z_one) < 4 && zmax < 4 && max(z_pit) < 4 else max(z_one) > 8
secs <- proc.time()[["elapsed"]] - t_start
res <- list(version = 2L, variant = v, n = n, order = ORD, tau = tau, sigma0 = SIGMA0, a0 = a0, b0 = b0, lambda_bar = lbar, q_grid = q_grid, y = y,
  ref = ref, ref_rb_lambda = rb, U_lik = Ulik, z_one = z_one, one_shift_U = one_shift_U, one_s_mean = mean(s1), one_s_sd = sd(s1), n_clamp = n_clamp,
  chain_mean = zc$m, chain_sd = zc$s, z_mean = zc$z_mean, z_sd = zc$z_sd, zmax = zmax, zmax_nb = zmax_nb, z_pit = z_pit, checks = checks, gate = gate,
  chain_power = if (correct) NA else zmax > 8,
  acc_post = fit$acc_post, delta_final = fit$delta_final, line_q = fit$line_q, line_q_burn = fit$line_q_burn, line_lambda_tilde = fit$line_lambda_tilde,
  m1_calls = cnt$calls, m1_mean_abs_s = if (cnt$calls > 0L) cnt$abs_s / cnt$calls else NA_real_,
  ess_lambda = if (requireNamespace("coda", quietly = TRUE)) as.numeric(coda::effectiveSize(L)) else NA_real_,
  ess_U = if (requireNamespace("coda", quietly = TRUE)) as.numeric(coda::effectiveSize(Uc)) else NA_real_,
  sampler_md5 = unname(tools::md5sum(sfile)), kernel_md5 = unname(tools::md5sum(file.path(sdir, "prox_admm_metric.cpp"))), seconds = secs,
  host = Sys.info()[["nodename"]])
saveRDS(res, file.path(out, paste0("fs03_", v$id, ".rds")))
cat(sprintf("fs03 v2 | %s | chain: acc %.2f | q %d | M1 calls %d (mean |s| %.3f) | checks %s | E lambda %.6g vs %.6g (z %.2f) | E U %.5g vs %.5g (z %.2f) | max |mean z| theta %.2f | max |sd z| %.2f | max z %.2f (nb 25/100: %.2f/%.2f) | PIT z %.2f/%.2f | ESS lambda %.0f U %.0f | %.0f s\n",
            v$id, fit$acc_post, fit$line_q, cnt$calls, res$m1_mean_abs_s, paste(names(checks), checks, sep = "=", collapse = ","),
            zc$m[["lambda"]], ref$m[["lambda"]], zc$z_mean[["lambda"]], zc$m[["U"]], ref$m[["U"]], zc$z_mean[["U"]], max(zc$z_mean[seq_len(n)]),
            max(zc$z_sd), zmax, zmax_nb[["nb25"]], zmax_nb[["nb100"]], z_pit[["mean"]], z_pit[["sq"]], res$ess_lambda, res$ess_U, secs))
cat(sprintf("fs03 v2 | %s | GATE %s (%s)%s\n", v$id, if (gate) "PASS" else "FAIL",
            if (correct) "correct: one-step, chain and PIT max z < 4, and the checks" else "WRONG control: one-step max z > 8",
            if (correct) "" else sprintf(" | chain power (chain max z > 8): %s", zmax > 8)))
quit(save = "no", status = if (gate) 0L else 1L)
