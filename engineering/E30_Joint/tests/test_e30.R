# =============================================================================
# E30 tests for the floored joint sampler (engineering/E30_Joint/DESIGN_SPEC.md v1.2 section 6b/6c).
# Usage:  Rscript --vanilla test_e30.R <code dir (stage_code.sh)> <section> <out dir>
#         section in: a r k b2 b3 c d
#
# ---- PRE-REGISTERED GATES (written 12-06 before any test run; not changed after seeing sampler output) -------------------------------
# Notation: z = |estimate - reference| / sqrt(se_chain^2 + se_ref^2); chain se = max(batch-means se (50 batches), sd / sqrt(ESS)) with
# ESS = coda::effectiveSize (ACF-adjusted); reference se from iid exact draws (sd / sqrt(N)). One-step tests: paired differences d =
# g(out) - g(in) over N iid exact states, z = |mean d| / (sd d / sqrt N) (z = 0 when every d is 0).
# (a) J = 1 parity, n = 60, VS Normal tau 0.9, 500 sweeps (burn 300, warm 50), line_q 20 (rule c = 1.1), asis_q "fixed", harness settings.
#   a1  gibbs_joint_floored(J = 1, z_mode "harness") vs H gibbs_pmala_aug, arms P2 and G: theta, lambda, sigma, delta, line_q, final z and
#       .Random.seed all identical().                                                                       PASS = all identical
#   a2  the same J = 1 run with force_box = TRUE (box kernels, +-Inf bounds): identical() to H as in a1.     PASS = all identical
#   a3  kernel level, 50 random states (n = 60, k = 2): pmala_box_move_sqrt(+-Inf) vs pmala_move_sqrt (prop, p, pstar, q_fwd, q_rev);
#       line_sweep_box_c(+-Inf) vs line_sweep_c; asis_box_step_f(+-Inf, floored) vs asis_step (lambda, theta, .Random.seed).
#                                                                                                            PASS = 0 mismatches
#   a4  z_mode "noclamp" J = 1 vs H: identical iff n_z_outside_harness_clamp == 0.                         PASS = (identical == (count == 0))
# (r) Old-joint regression (R4): mode metric_sqrt FALSE, line_q 0, z_mode "harness", adapt_all TRUE, hyper "fixed" (b0 = 1e-2),
#     lambda0 = m, vs method/joint gibbs_joint_pmala; J = 1, 2, 3, n = 60, 400 sweeps (burn 300, warm 50): theta, lambda, sigma,
#     delta, final z, .Random.seed identical().                                                              PASS = all identical
# (k) Kernel laws vs independent 1-d quadrature.
#   k1  rtgamma_lower: 4 cases covering BOTH branches (envelope; inverse CDF), 1e5 draws each; empirical P(X <= x_p) at the quadrature
#       quantiles p = .1 .3 .5 .7 .9 (binomial se): max |z| < 4, all draws finite and >= ell. WRONG untruncated rgamma: max |z| > 8 on
#       every case whose floor binds. Both branches must be exercised.
#   k2  line_draw_box_c, n = 8, k = 2, tau 0.2, sigma 0.3, lambda 4: two-sided tight, lower-only, upper-only, zero-component direction,
#       infinite; 1e5 draws each vs quadrature on [lo, hi] (lo, hi recomputed in R): max |z| < 4 and every draw in [lo, hi]; singleton
#       case: every draw exactly 0. WRONG wrong = 1 hook (non-null direction, lower-only box): max |z| > 8.
#   k3  pmala_box_move_sqrt Hastings norms, n = 40, k = 2, binding box, c = 50 and c = 1e10 (uncapped), 300 moves each: q_fwd and q_rev
#       vs the direct quadratic form sum d v^2 + c ||D v||^2: max relative error < 1e-6; T_B output inside the box; the IPM branch used
#       at least once; a second call with the same inputs identical (deterministic map).
# (b) Chains vs exact references, n = 8, k = 0, y = cumsum(rnorm(8, 0, .3)) (seed 13), P2 (rate b0 n^-1, b0 = 160), floor ell := the
#     median of lambda_1 under the UNtruncated P2 posterior at the same sigma setting (rule fixed here; computed by the reference pilot),
#     floor_kappa = ell / n^(1/2). ASIS q grid {4} (cubic B-spline span: D p != 0), line_q 4 fixed (line_c 0), delta 0.2 fixed (adapt
#     FALSE), warm 0. 150,000 sweeps, burn 5,000, keep every sweep, keep z.
#     Reference: exact single-level draws (theta = y - ALD(sigma, tau) noise, sigma fixed or ~ IG(5, 2), accepted with prob
#     g(S)/g(0), g(S) = (b + S)^-A Q(A, (b + S) ell), A = a0 + m, S = ||D theta||_1), kept only when ordered; >= 2e5 ordered draws.
#     Statistics per level: theta_i means and sds, E S, E lambda (Rao-Blackwell in the reference), P(lambda < 1.5 ell), E zbar (mean of z_i;
#     RB GIG mean), E sigma (learned), and P(min_i(theta_2 - theta_1) < g0), g0 = the reference median of that gap.
#   b2  J = 2, tau (0.3, 0.6), sigma fixed 0.3 and sigma learned IG(5, 2); plus J = 1 (tau 0.3, unclamped z, sigma fixed): max |z| < 4.
#       Asserted (R4): the floor binds (untruncated P(lambda_1 < ell) in [0.3, 0.7] AND chain share lambda_j < 1.1 ell >= 0.05 at some j)
#       and the box binds (P-MALA support-rejection share >= 0.02 at every level of a J >= 2 chain).
#   b3  J = 3, tau (0.15, 0.5, 0.85), sigma learned IG(5, 2): reference = the same exact per-level draws kept when ordered (0/1 importance
#       weights on exact proposals; >= 1e5 kept); max |z| < 4.
# (c) One-step invariance from exact states (R4), J = 2 sigma-fixed design of b2, N = 2e5 exact states (theta_1 <= theta_2, lambda_j |
#     theta_j by an independent inverse-CDF draw, z_j | theta_j, sigma by rinvgauss without clamp); each block applied ALONE to level 1
#     (box [-Inf, theta_2]) and to level 2 (box [theta_1, Inf]). Statistics of the moved level (paired): theta_i, S, lambda, log lambda,
#     1{lambda < ell}, 1{lambda < 1.5 ell}, 1{crossing}, 1{min gap < g0}.
#     Correct blocks (max |z| < 4): boxed floored ASIS; truncated lambda block; boxed line sweep; boxed sqrt P-MALA (delta 0.2).
#     WRONG (max |z| over both levels > 8): ASIS with the floor omitted; ASIS with the box omitted; untruncated lambda block; line sweep
#     with the box omitted; line sweep with the wrong = 1 hook.
# (d) Non-crossing, n = 200, J = 6 (tau .90 .93 .96 .97 .98 .99), VS Normal seed 1, P2, every move on, 1,500 sweeps (burn 1,000,
#     warm 200): no stop, min gap over every sweep after the warm-up >= 0, n_line_round == 0, n_z_guard == 0; timing reported.
# AMENDMENT 1 (12-06, written after section k ran, before k3b runs): k3 passed but its proposals almost all fell outside the tight box
#   (300/300 at c = 50, 298/300 at c = 1e10), so the reverse-map norm was checked 0 and 2 times. Added k3b (coverage, gates unchanged in
#   kind): the same setup with delta = 2e-4 and a box of half-width 0.05; PASS = max relative error < 1e-6 on >= 100 reverse norms at each
#   c, with the reverse map taking the IPM branch at least once and the ADMM branch at least once (Sol review 1, finding 3).
# AMENDMENT 2 (12-06, after k3b ran, before k3c runs): k3b FAILED its coverage clause (the reverse map took the ADMM branch 283 + 447
#   times and the IPM branch 0 times; every norm matched, max rel err 3.5e-12). k3c: half the moves as k3b; in the other half the box is
#   one-sided at ONE coordinate i0 with the pseudo-response r[i0] placed 1 below its bound, so the unbounded map leaves the box and the IPM
#   branch is taken in both directions. Same PASS rule as k3b (>= 100 reverse norms, rel err < 1e-6, reverse IPM and ADMM each >= 1).
# AMENDMENT 3 (12-06, after k3c ran, before k3d runs): k3c FAILED the same coverage clause (reverse IPM 0; ADMM 452 / 520; norms
#   matched, max rel err 3.5e-12): at gamma = 1e-4 the map moves the trend by ~gamma (r - x) = 1e-4, so it never leaves the 0.01 box. k3d:
#   as k3c but the one-coordinate half uses gamma = 0.05 (map step ~0.05 > 0.01). Same PASS rule.
# ADDITION k3e (12-06, ED order; written after k3d ran and passed, before k3e runs): Astra condition 1 itself. Fixture = k3d's (same seed,
#   600 moves per c, c = 50 and 1e10). For every move whose proposal is inside the box, mv$pstar (the reverse map computed inside the move)
#   must be identical() to the T_B output $p of an INDEPENDENT fresh call pmala_box_move_sqrt(mv$prop, same a, r, d, c, gamma, lambda, rho,
#   box, ctrl). PASS (each c): >= 100 such identities, all identical, with the reverse map on the IPM branch >= 1 and on the ADMM branch >= 1.
#   No further k3 amendment after a failure without the ED's OK.
# ADDITION c2 (12-06, Sol review 3 #7; written after section c passed 9/9, before c2 runs). Same exact states as c (sigma fixed design of b2)
#   except that z_j | theta_j, sigma is drawn by an INDEPENDENT generator: rejection from Gamma(1/2, psi/2) accepted with prob exp(-chi/(2z))
#   (the GIG(1/2, chi, psi) law of z; not rinvgauss). N = 2e5.
#   c2-line+z  (correct, max |z| < 4): the boxed line sweep FOLLOWED BY the z_j refresh (draw_z_e30); paired statistics on the JOINT
#              state: theta_i, S, z_i, theta_i z_i (i = 1..8), mean z. WRONG (|z| > 8): z_j refreshed BEFORE the line sweep (stale z).
#   c2-ind     each omitted constraint gated on its OWN violation indicator (N = 5e4 per level; z = sqrt(N) mean / sd of the paired indicator):
#              ASIS floor omitted -> 1{lambda < ell}; ASIS box omitted -> 1{crossing}; untruncated lambda block -> 1{lambda < ell};
#              line box omitted -> 1{crossing}. Each WRONG: max over levels > 8. Correct ASIS / lambda / line on the same indicators: every
#              indicator difference exactly 0 (no violation in any of the N moves).
# ---- E32 ADDITIONS (12-07; ED order after engineering/E32_Sampler_Check/REVIEW_E30.md; written BEFORE any of these sections runs) ---------
# Machine: every bit-for-bit comparison (a, r, rg_*) runs on ONE machine, the lead's Windows PC (R 4.6.1, the bundled reference BLAS); the
#   identities are valid on that machine only (HQ H-2: line_basis eigenvectors are BLAS-dependent).
# r1_before / r1_after (review P4, finding R1). J = 2, n = 60, VS Normal seed 1, tau (0.90, 0.95), hyper "p4", warm 20, 40 sweeps (burn 30),
#   is_poly_k overridden by function(v, order) !identical(v, y) so the guard fires at the start and at sweep 20.
#   r1_before (sampler 78e7300d, before fix F1): PASS = the run stops with "ordering violated after the level update at sweep 20".
#     Pre-registered fallback (a fixture change, not a gate change): if the primary fixture does not stop, the same section is run once with
#     tau (0.90, 0.91); the gate is then judged on that run.
#   r1_after (after F1, same fixture(s)): PASS = no stop and the minimum gap over sweeps 20-40 >= 0.
# rg_save / rg_compare (bit-for-bit regression of unaffected paths, and HQ condition 1 for b3): fixture G6 = n = 200, J = 6 (tau .90 .93 .96
#   .97 .98 .99), VS Normal seed 1, P2, every move on, 400 sweeps (burn 300, warm 200), seed 9; fixture B3 = b3's exact configuration
#   (run_chain of section b3: tau (0.15, 0.5, 0.85), sigma learned IG(5, 2), its floor rule and seed 3101) shortened to 3,000 sweeps
#   (burn 1,000). rg_save runs on 78e7300d and saves every draw and .Random.seed; rg_compare runs on the new sha. PASS = identical() for
#   theta, lambda, sigma, delta, acc, SD, outside, asis_moved, min_gap, line_q, final state and .Random.seed, for each fixture.
#   If B3 is not identical, b3 reruns on the new sha before validation A/B (HQ).
# p3 (review P3, after fixes F2, F3): exact-identity unit gates, PASS each:
#   draw_z_e30(1e-3, 0.5, 1e-310) stops with "overflow guard"; with z_guard "log" it returns one finite positive z with n_guard = 1;
#   line_sweep_box_c with an empty first interval (mixed-sign direction, trend below its lower bound) stops; with a non-empty interval that
#   excludes 0 (positive direction, trend below its lower bound) it stops (F2); line_draw_box_c in the second case stops (F2);
#   joint_run.R with a manifest row chain = 4 exits non-zero before any fit, with "chain" in its message (F3).
# p1k0 / p1k2 (review P1; one level, FIXED two-sided box, one-step invariance from exact states). n = 8, y = cumsum(rnorm(8, 0, .3)) (seed 13),
#   tau 0.3, sigma fixed 0.3, P2 with prior rate b = 20 (b0 = 20 n^(k+1)); rule fixed now: if the reference acceptance is < 1%, b doubles
#   until it is >= 1% (reference-only pilot, no sampler output read). Floor ell = the median of lambda under the untruncated posterior (b2 rule).
#   Box: L_i, U_i = the 10% and 90% quantiles of theta_i under the floored single-level posterior (10/90 instead of the reviewer's 25/75:
#   joint inclusion of 8 coordinates at 25/75 is too rare for N = 1e5 states within the 30-min PC limit; the box still binds, gated below).
#   Exact states: single-level exact draws (b2's accept-reject) kept when L <= theta <= U, N = 1e5; lambda | theta by independent inverse CDF;
#   z | theta, sigma by the independent GIG(1/2) rejection of c2. ASIS q grid asis_q_grid(8, k, "fixed"); line directions 4 (k = 0), 5 (k = 2).
#   Moves, each applied ALONE: boxed floored ASIS; boxed line sweep followed by the z refresh; box P-MALA (delta 0.2, sqrt metric, iters 300).
#   Statistics (paired out - in): theta_i, S, lambda, log lambda, 1{lambda < ell}, 1{lambda < 1.5 ell}, 1{outside the box},
#   1{min_i min(theta_i - L_i, U_i - theta_i) < g0} (g0 its reference median), 1{theta_i < L_i + (U_i - L_i)/4} (each i), z_i, theta_i z_i, mean z.
#   Gates: correct ASIS, line + z, P-MALA: max |z| < 4. WRONG (max |z| > 8): ASIS with the box omitted; line sweep with the box omitted;
#   P-MALA that CLIPS the proposal into the box (then the usual ratio with T_B of the clipped point) instead of rejecting; P-MALA without the
#   Hastings term (q_fwd - q_rev)/(2 delta). Also gated: correct P-MALA moves whose forward or reverse map took the IPM branch > 0, and the
#   support-rejection share >= 0.02 (the box binds). Cost measured first (p1time, N = 2,000, timing only); each p1 section <= 30 min.
# ---- E32 KERNEL ADDITIONS (12-07, ED order after engineering/E32_Sampler_Check/REVIEW_KERNELS.md R1; written BEFORE tk1 / tk2 run) --------
# Crash fix (p1time0/p1time2 crashed before any gate: the paired-statistic matrix had one column too many). No gate or design change.
# Crash fix (tk1 first run, after 11 cells, before any gate: solve() of the competitor's 3x3 barrier Newton system was singular at large lambda;
#   the competitor's barrier now stops at its last feasible iterate when its Newton system is non-finite or singular; any feasible competitor
#   keeps G a valid bound). No gate or design change.
# Crash fix (tk2 first run, before any gate: integrate() declared an infinite tail divergent at rel.tol 1e-12; the tails are now integrated
#   over a finite range holding all but e^-80 of their mass, rel.tol 1e-10; second run: a segment thousands of units wide (a near-zero u_i)
#   was still judged divergent, so each segment, on which the log density is linear, is trimmed to within 80 log-units of its higher end).
#   No gate or design change.
# The fix under test: prox_box_sqrt.cpp's T_B uses its own interior-point routine (box_ipm_e30) whose Newton systems are factorised plainly
#   first and with the ridge only on failure (band_chol_retry_e30). WRONG control = the pre-fix kernel, commit 5b82a87 (prox_box_sqrt.cpp
#   sha256 10f043ec...), staged beside the new one as method/joint/prox_box_sqrt_pre_e32.cpp and compiled into its own environment.
# tk1 (review T-K1): k = 2, theta = sin(6t), r = theta + 0.2 noise, a = 1/(8 * 0.14 z), z ~ Exp(rate 7), d = a, c = 1.5 lambda^2, gamma = delta/2,
#   rho by the sampler's rule, 150 iterations; upper = (the unbounded map) - 0.03 on indices 0.3n..0.7n, no lower bound; output
#   pmala_box_move_sqrt(theta, ...)$p with the IPM branch asserted (diag_fwd$outer == 1). Competitor: x + N beta (N orthonormal quadratics),
#   beta minimising sum a/2 (x + N beta - r)^2 + sum d/(2 gamma) (N beta)^2 subject to x + N beta <= upper (log-barrier Newton in R; feasible).
#   G = f(output) - f(competitor), f = sum a/2 (b - r)^2 + sum d/(2 gamma)(b - x)^2 + lambda ||D b||_1 + c/(2 gamma) ||D (b - x)||^2.
#   Cells: n in {200, 1000} x lambda in {1e4, 1e5, 1e6, 3e6, 2e7, 1e8} x delta in {0.1, 0.01}; plus (HQ) n = 500 x lambda in {5.6e5 (validation
#   A's largest start, 1000 ell_500), 3e6} x delta in {0.1, 0.01}.
#   PASS (new kernel): G <= 0 in every cell and max |output - competitor| <= 0.05. WRONG (pre-fix kernel): G > 1e4 in every cell with lambda >= 3e6.
#   Reported: whether validation A's lambda range (starts up to 5.6e5; posterior lambda below the starts) reaches the ~3e6 failure threshold.
# tk2 (review T-K2; line_core regression, K unchanged): 400 random configurations (seed 2027: n 5-12, k 0-2, tau, sigma, lambda, e, u, theta
#   random; lo = -Inf, hi = Inf). For each: set.seed(s); t = line_draw_c(...); then set.seed(s); runif(3). Checks against the normalised
#   CDF F of the piecewise-linear log density evaluated from its definition (integrate per segment between consecutive breakpoints): U1 within
#   1e-7 of [F(segment start), F(segment end)] of the segment holding t; (F(t) - F(start)) / (F(end) - F(start)) = U2 (falling, flat, left
#   tail) or 1 - U2 (rising, right tail) within 1e-6; the next uniform after the draw equals the third replayed one.
#   PASS: 0 failures, worst error < 1e-6. WRONG (wrong = 1 hook, first 100 configurations): >= 90 of 100 fail.
# Re-run on the final sha with gates unchanged: k3d, k3e (reverse-map identity on the new kernel), a, r, r1_after, rg_compare (G6 and the b3
#   configuration; the B3 fixture may now differ, because its IPM path changed: then b3 reruns on NOTS), p3, p1k0, p1k2; b2 and c if time
#   allows before 14:30 CT (stated in the LOG if not).
# ---- E32 REVIEW-2 ADDITION (12-07; engineering/E30_Joint/REVIEW2_E30.md R1; written BEFORE tr2 runs) ---------------------------------------
# Kernel change folded into the same fix (before any kernel test ran): T_B's IPM stage returns whichever of {clip(IPM output), clip(T(x)) of
#   the unbounded map} has the smaller box objective (deterministic; diag outer = 2 marks the fallback). Note: the P-MALA wrapper counts
#   ipm = outer > 0, so a fallback counts as an IPM-branch move.
# tr2 (review 2's test): n in {500, 4000}, k = 2, c in {1e8, 1e10, 1e12, 1e14, 1e16} (lambda = sqrt(2c/3)), 50 states each: theta = sin(6t) +
#   0.02 noise, r = theta + 0.2 noise, a = 1/(8 * 0.14 z), z ~ Exp(7), d = a, gamma = 0.05, rho by the sampler's rule, 150 ADMM iterations;
#   upper = (unbounded map) - 0.03 on indices 0.3n..0.7n (binding). F = box_objective. Gate 1: F(T_B(x)) <= F(clip(T(x))) in every instance.
#   Gate 2: F(T_B(x)) - F_best <= 1e-2, F_best = min of {T_B(x), the same map with ipm_max_iter = 1000, clip(T(x))}. Reported: the share of
#   instances where the fallback was used and where the IPM won.
# =============================================================================
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 3L)
code <- normalizePath(args[1], mustWork = TRUE); sec <- args[2]; out <- args[3]; dir.create(out, showWarnings = FALSE, recursive = TRUE)
source(file.path(code, "method", "joint", "Joint_Sampler_Floored.R")); info <- e30_setup(code)
effectiveSize <- function(v) {                                                # coda::effectiveSize's formula (spectrum0.ar); coda is not on the PC
  v <- as.numeric(v); if (var(v) == 0) return(0); a <- ar(v, aic = TRUE); length(v) * var(v) / (a$var.pred / (1 - sum(a$ar))^2) }
RNGkind("Mersenne-Twister", "Inversion", "Rejection")
lQ <- function(s, x) pgamma(x, s, lower.tail = FALSE, log.p = TRUE)
GATES <- data.frame(section = character(), item = character(), value = character(), rule = character(), pass = logical(), stringsAsFactors = FALSE)
gate <- function(item, value, pass, rule) {
  GATES[nrow(GATES) + 1L, ] <<- list(sec, item, as.character(value), rule, isTRUE(pass))
  cat(sprintf("  [%s] %-52s %-28s %s\n", if (isTRUE(pass)) "PASS" else "FAIL", item, as.character(value), rule)) }
finish <- function() { write.csv(GATES, file.path(out, sprintf("gates_%s.csv", sec)), row.names = FALSE)
  cat(sprintf("== section %s: %d / %d gates passed ==\n", sec, sum(GATES$pass), nrow(GATES))); quit(status = if (all(GATES$pass)) 0L else 1L) }
bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
ch_se <- function(v) { if (length(unique(v)) < 2L) return(0); max(bm_se(v), sd(v) / sqrt(max(1, as.numeric(effectiveSize(v))))) }
H_P2 <- list(hyper = "p2", a0 = 1, b0 = 1, floor_kappa = 1e-4)          # harness_priors.R entries (P2, G) as harness_run passes them
H_G  <- list(hyper = "fixed", a0 = 1, b0 = 1e-3)
t_start <- proc.time()[["elapsed"]]
cat(sprintf("E30 tests, section %s | sampler md5 %s | kernel md5 %s | e30 kernel md5 %s\n", sec, info$sampler_md5, info$kernel_md5, info$e30_md5))

# ======================================================================================================================================
if (sec == "a") {
  dat <- simulate_data(3, 60L, 0.9, "VS", "Normal"); y <- dat$y; n <- 60L; ell <- p4_floor(n, 2L, 1e-4)
  common <- list(order = 2L, a_sigma = .1, b_sigma = .1, gibbs_iter = 500L, gibbs_burn = 300L, delta_init = delta_init, lambda_init = 10 * ell)
  runH <- function(hy, seed) { set.seed(seed)
    f <- do.call(gibbs_pmala_aug, c(list(y, 0.9), common, list(adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa,
      delta_bounds = delta_bounds, control = tf_control, metric = "curv", c_fixed = c_metric, rho = admm_rho, iters = admm_iter, mh = TRUE,
      adapt = TRUE, init = "data", warm = 50L, gamma_warm = gamma_warm, prior_scale = "none", cmap = FALSE, kappa = kappa_metric, adapt_all = FALSE,
      K = 1L, asis = TRUE, tol = admm_tol, asis_q = "fixed", block = 0L, verbose = FALSE, metric_sqrt = TRUE, line_q = 20L, line_c = 1.1), hy))
    list(theta = f$theta, lambda = f$lambda, sigma = f$sigma, delta = f$delta, line_q = f$line_q, z = f$final$z, seed = .Random.seed) }
  runE <- function(hy, seed, ...) { set.seed(seed)
    f <- do.call(gibbs_joint_floored, c(list(y, 0.9), common, list(warm = 50L, gamma_warm = gamma_warm, kappa = kappa_metric, iters = admm_iter,
      tol = admm_tol, rho = admm_rho, asis_q = "fixed", line_q = 20L, line_c = 1.1), hy, list(...)))
    list(theta = f$theta[, , 1], lambda = f$lambda[, 1], sigma = f$sigma[, 1], delta = f$delta[, 1], line_q = f$line_q[1], z = f$final$z[, 1],
         seed = .Random.seed, n_out = f$n_z_outside_harness_clamp) }
  same <- function(A, B) { nm <- c("theta", "lambda", "sigma", "delta", "line_q", "z", "seed"); ok <- vapply(nm, function(k) identical(A[[k]], B[[k]]), TRUE)
    if (all(ok)) "all identical" else paste("differ:", paste(nm[!ok], collapse = ","), "| max|dtheta|", signif(max(abs(A$theta - B$theta)), 3)) }
  for (arm in c("P2", "G")) {
    hy <- if (arm == "P2") H_P2 else H_G
    h <- runH(hy, 41L); e1 <- runE(hy, 41L, z_mode = "harness"); e2 <- runE(hy, 41L, z_mode = "harness", force_box = TRUE)
    s1 <- same(h, e1); s2 <- same(h, e2)
    gate(sprintf("a1 J=1 vs harness, %s", arm), s1, s1 == "all identical", "identical")
    gate(sprintf("a2 J=1 force_box (+-Inf) vs harness, %s", arm), s2, s2 == "all identical", "identical")
    e4 <- runE(hy, 41L, z_mode = "noclamp"); s4 <- same(h, e4)
    gate(sprintf("a4 noclamp vs harness, %s (z outside clamp %d)", arm, e4$n_out), s4, (s4 == "all identical") == (e4$n_out == 0), "identical iff count 0")
  }
  # a3: kernel level
  set.seed(5); mm <- c(pm = 0L, ln = 0L, as = 0L); LBa <- line_basis(60L, 2L, 20L); Pq <- asis_projector(60L, 10L, 2L)
  for (s in 1:50) {
    th <- sin(seq_len(60) / 9) + rnorm(60, 0, .05); yy <- th + rnorm(60, 0, .2); zz <- rexp(60, 1 / .3); cs <- ald_const(0.7)
    a <- 1 / (cs$t2 * .3 * zz); r <- yy - cs$psi * zz; lam <- exp(runif(1, log(50), log(5e4))); gam <- runif(1, .01, .2)
    M <- metric_dc("curv", a, lam, 0, 3, cap = Inf); rho <- 0.1 * (mean(M$d) + M$c) / gam; xi <- rnorm(60)
    m1 <- pmala_move_sqrt(th, a, r, lam, gam, M$d, M$c, 2L, rho, 150L, 0, xi, 2 * gam)
    m2 <- pmala_box_move_sqrt(th, a, r, lam, gam, M$d, M$c, 2L, rho, 150L, 0, xi, 2 * gam, rep(-Inf, 60), rep(Inf, 60), box_ctrl_e30)
    if (!all(vapply(c("prop", "p", "pstar", "q_fwd", "q_rev"), function(k) identical(m1[[k]], m2[[k]]), TRUE))) mm["pm"] <- mm["pm"] + 1L
    sd0 <- sample.int(1e6, 1); set.seed(sd0); l1 <- line_sweep_c(th, yy, 0.7, .3, lam / 100, 2L, LBa$U, LBa$W); r1 <- .Random.seed
    set.seed(sd0); l2 <- line_sweep_box_c(th, yy, 0.7, .3, lam / 100, 2L, LBa$U, LBa$W, rep(-Inf, 60), rep(Inf, 60)); r2 <- .Random.seed
    if (!identical(l1, l2$theta) || !identical(r1, r2)) mm["ln"] <- mm["ln"] + 1L
    el <- lam / 3; sd0 <- sample.int(1e6, 1)
    set.seed(sd0); s1 <- asis_step(th, lam, a, r, 1, 1e-3, Pq, 2L, eta_lo = log(el)); r1 <- .Random.seed
    set.seed(sd0); s2 <- asis_box_step_f(th, lam, a, r, 1, 1e-3, Pq, 2L, rep(-Inf, 60), rep(Inf, 60), eta_floor = log(el), ell = el); r2 <- .Random.seed
    if (!identical(s1$lambda, s2$lambda) || !identical(s1$theta, s2$theta) || !identical(r1, r2)) mm["as"] <- mm["as"] + 1L
    set.seed(sd0 + 1L)
  }
  gate("a3 kernels with +-Inf bounds vs unbounded (mismatches)", paste(names(mm), mm, collapse = " "), all(mm == 0L), "0 mismatches")
  finish()
}

# ======================================================================================================================================
if (sec == "r") {
  jdir <- file.path(code, "method", "joint"); jl <- readLines(file.path(jdir, "Joint_Sampler_PMALA_Augmented.R")); ma <- grep("^# ---- Main", jl)
  jenv <- new.env(parent = globalenv()); old <- setwd(jdir); eval(parse(text = jl[seq_len(ma - 1L)]), envir = jenv); setwd(old)
  dat <- simulate_data(7, 60L, 0.5, "VS", "Normal"); y <- dat$y
  for (taus in list(0.8, c(0.75, 0.9), c(0.7, 0.8, 0.9))) {
    set.seed(77); fo <- jenv$gibbs_joint_pmala(y, taus, 2L, 1, 1e-2, .1, .1, 400L, 300L, 0.2, NULL, .5, 1, .6, c(1e-8, 100), metric = "curv", c_fixed = 0,
      rho = NULL, iters = 150L, mh = TRUE, adapt = TRUE, warm = 50L, gamma_warm = 1e4, kappa = 3, adapt_all = TRUE, K = 1L, asis = TRUE, tol = 0,
      zeta_scale = 1, ctrl = jenv$box_ctrl, asis_q = "auto", verbose = FALSE); so <- .Random.seed
    set.seed(77); fn <- gibbs_joint_floored(y, taus, 2L, a0 = 1, b0 = 1e-2, a_sigma = .1, b_sigma = .1, gibbs_iter = 400L, gibbs_burn = 300L, delta_init = 0.2,
      lambda_init = NULL, iters = 150L, warm = 50L, gamma_warm = 1e4, kappa = 3, adapt_all = TRUE, asis = TRUE, asis_q = "fixed", hyper = "fixed",
      metric_sqrt = FALSE, line_q = 0L, line_c = 0, z_mode = "harness"); sn <- .Random.seed
    nm <- c("theta", "lambda", "sigma", "delta"); ok <- vapply(nm, function(k) identical(unname(fo[[k]]), unname(fn[[k]])), TRUE)
    ok <- c(ok, z = identical(fo$final$z, fn$final$z), seed = identical(so, sn))
    gate(sprintf("r old-joint regression J=%d", length(taus)), if (all(ok)) "all identical" else paste("differ:", paste(names(ok)[!ok], collapse = ",")),
         all(ok), "identical")
  }
  finish()
}

# ======================================================================================================================================
if (sec == "k") {
  # k1: rtgamma_lower vs quadrature
  qcdf <- function(sh, rt, ell) {                                    # CDF on [ell, Inf) by 1-d quadrature of the density scaled at its max
    mo <- max(ell, (sh - 1) / rt); M <- dgamma(mo, sh, rt, log = TRUE); s <- sqrt(sh) / rt; up <- mo + 60 * s + 60 / rt
    f <- function(t) exp(dgamma(t, sh, rt, log = TRUE) - M); Z <- integrate(f, ell, up, rel.tol = 1e-11, subdivisions = 5000L)$value
    function(x) integrate(f, ell, x, rel.tol = 1e-11, subdivisions = 5000L)$value / Z }
  br <- character(0)
  for (cs in list(list(sh = 4, rt = 2, ell = 0.5), list(sh = 22, rt = 3, ell = 7.5), list(sh = 4, rt = 2, ell = 4), list(sh = 501, rt = 1, ell = 501 + 30 * sqrt(501)))) {
    branch <- if (cs$sh > 1 && cs$rt * cs$ell - (cs$sh - 1) >= sqrt(cs$sh - 1)) "envelope" else "inverse-CDF"; br <- c(br, branch)
    Fq <- qcdf(cs$sh, cs$rt, cs$ell); ps <- c(.1, .3, .5, .7, .9)
    xs <- vapply(ps, function(p) uniroot(function(x) Fq(x) - p, c(cs$ell, cs$ell + 100 * sqrt(cs$sh) / cs$rt + 100 / cs$rt), tol = 1e-12)$root, 0)
    set.seed(111); x <- replicate(1e5, rtgamma_lower(cs$sh, cs$rt, cs$ell))
    zc <- max(abs(vapply(xs, function(q) mean(x <= q), 0) - ps) / sqrt(ps * (1 - ps) / 1e5))
    gate(sprintf("k1 rtgamma_lower sh %g rate %g ell %.4g (%s)", cs$sh, cs$rt, cs$ell, branch), sprintf("max z %.2f", zc),
         zc < 4 && all(is.finite(x)) && all(x >= cs$ell), "max|z|<4, finite, >= ell")
    if (pgamma(cs$ell, cs$sh, cs$rt) > 0.01) { set.seed(112); xw <- rgamma(1e5, cs$sh, cs$rt)
      zw <- max(abs(vapply(xs, function(q) mean(xw <= q), 0) - ps) / sqrt(ps * (1 - ps) / 1e5))
      gate(sprintf("k1 WRONG untruncated, ell %.4g", cs$ell), sprintf("max z %.1f", zw), zw > 8, "max|z|>8") }
  }
  gate("k1 both rtgamma branches exercised", paste(unique(br), collapse = "+"), all(c("envelope", "inverse-CDF") %in% br), "both")
  # k2: boxed line draws vs quadrature
  set.seed(72); nn <- 8L; ord <- 2L; tau <- 0.2; sg <- 0.3; lam <- 4; th <- rnorm(nn, 0, .3); yy <- th + rnorm(nn, 0, .4)
  Dm <- diff(diag(nn), differences = ord + 1L); u0 <- rnorm(nn); u0 <- u0 / sqrt(sum(u0^2))
  lfun <- function(t, u) { e <- yy - th; d <- as.numeric(Dm %*% th); w <- as.numeric(Dm %*% u)
    -vapply(t, function(s) sum(rho_tau(e - s * u, tau)) / sg + lam * sum(abs(d + s * w)), 0) }
  rint <- function(u, L, U) { lo <- -Inf; hi <- Inf; for (i in seq_len(nn)) if (u[i] != 0) { e <- sort(c((L[i] - th[i]) / u[i], (U[i] - th[i]) / u[i])); lo <- max(lo, e[1]); hi <- min(hi, e[2]) }; c(lo, hi) }
  run_case <- function(lab, u, L, U, wrong = 0L, expect_fail = FALSE) {
    iv <- rint(u, L, U); g <- seq(max(iv[1], -15), min(iv[2], 15), length.out = 2e5); lp <- lfun(g, u); pg <- exp(lp - max(lp)); cdf <- cumsum(pg) / sum(pg)
    ps <- c(.1, .3, .5, .7, .9); qs <- vapply(ps, function(p) g[which(cdf >= p)[1]], 0); pq <- vapply(qs, function(q) cdf[which(g >= q)[1]], 0)
    set.seed(73); tt <- replicate(1e5, line_draw_box_c(th, yy, u, tau, sg, lam, ord, L, U, wrong))
    zc <- max(abs(vapply(qs, function(q) mean(tt <= q), 0) - pq) / sqrt(pq * (1 - pq) / 1e5)); inr <- all(tt >= iv[1] & tt <= iv[2])
    if (!expect_fail) gate(sprintf("k2 line draw box: %s [%.3g, %.3g]", lab, iv[1], iv[2]), sprintf("max z %.2f, in range %s", zc, inr), zc < 4 && inr, "max|z|<4, all in [lo,hi]")
    else gate(sprintf("k2 WRONG wrong=1 hook: %s", lab), sprintf("max z %.1f", zc), zc > 8, "max|z|>8") }
  run_case("two-sided tight", u0, th - abs(rnorm(nn, 0, .1)), th + abs(rnorm(nn, 0, .1)))
  run_case("lower only", u0, th - abs(rnorm(nn, 0, .2)), rep(Inf, nn))
  run_case("upper only", u0, rep(-Inf, nn), th + abs(rnorm(nn, 0, .2)))
  uz <- u0; uz[c(2, 5)] <- 0; uz <- uz / sqrt(sum(uz^2)); Lz <- rep(-Inf, nn); Lz[c(2, 5, 7)] <- th[c(2, 5, 7)] - c(0, 0, .05)
  run_case("zero components (bounds tight on them)", uz, Lz, rep(Inf, nn))
  run_case("infinite", u0, rep(-Inf, nn), rep(Inf, nn))
  ip <- which(u0 > 0)[1:2]; Ls <- rep(-Inf, nn); Us <- rep(Inf, nn); Ls[ip[1]] <- th[ip[1]]; Us[ip[2]] <- th[ip[2]]
  set.seed(74); ts <- replicate(1e4, line_draw_box_c(th, yy, u0, tau, sg, lam, ord, Ls, Us))
  gate("k2 singleton interval", sprintf("nonzero draws %d", sum(ts != 0)), all(ts == 0), "all exactly 0")
  run_case("lower only", u0, th - abs(rnorm(nn, 0, .2)), rep(Inf, nn), wrong = 1L, expect_fail = TRUE)
  # k3: Hastings norms of the boxed sqrt move
  set.seed(91); n3 <- 40L; D3 <- diff(diag(n3), differences = 3L)
  for (cc in c(50, 1e10)) {
    mx <- 0; ipm <- 0L; inb <- TRUE; det <- TRUE; nout <- 0L
    for (s in 1:300) {
      th <- sin(seq_len(n3) / 7) + rnorm(n3, 0, .02); a <- rexp(n3) * 20 + .1; r <- th + rnorm(n3, 0, .1); d <- a
      L <- th - abs(rnorm(n3, 0, .02)); U <- th + abs(rnorm(n3, 0, .02)); L[1:10] <- -Inf; U[30:40] <- Inf
      gam <- .05; lam <- sqrt(2 * cc / 3); rho <- 0.1 * (mean(d) + cc) / gam; xi <- rnorm(n3)
      mv <- pmala_box_move_sqrt(th, a, r, lam, gam, d, cc, 2L, rho, 150L, 0, xi, 2 * gam, L, U, box_ctrl_e30)
      mv2 <- pmala_box_move_sqrt(th, a, r, lam, gam, d, cc, 2L, rho, 150L, 0, xi, 2 * gam, L, U, box_ctrl_e30); det <- det && identical(mv, mv2)
      qf <- function(v) sum(d * v^2) + cc * sum((D3 %*% v)^2)
      v1 <- mv$prop - mv$p; mx <- max(mx, abs(mv$q_fwd - qf(v1)) / qf(v1)); inb <- inb && all(mv$p >= L & mv$p <= U)
      ipm <- ipm + mv$diag_fwd$outer
      if (!mv$outside) { v2 <- th - mv$pstar; mx <- max(mx, abs(mv$q_rev - qf(v2)) / qf(v2)); inb <- inb && all(mv$pstar >= L & mv$pstar <= U); ipm <- ipm + mv$diag_rev$outer
      } else nout <- nout + 1L
    }
    gate(sprintf("k3 sqrt box move norms, c = %.0e (IPM maps %d, outside %d)", cc, ipm, nout), sprintf("max rel err %.2e", mx),
         mx < 1e-6 && inb && det && ipm > 0, "rel err<1e-6, T_B in box, IPM used, deterministic")
  }
  finish()
}

# ======================================================================================================================================
if (sec %in% c("k3b", "k3c", "k3d", "k3e")) {
  set.seed(92); n3 <- 40L; D3 <- diff(diag(n3), differences = 3L)
  for (cc in c(50, 1e10)) {
    mx <- 0; nrev <- 0L; rev_ipm <- 0L; rev_admm <- 0L; inb <- TRUE; nid <- 0L; nid_bad <- 0L
    for (s in 1:600) {
      th <- sin(seq_len(n3) / 7) + rnorm(n3, 0, .02); a <- rexp(n3) * 20 + .1; r <- th + rnorm(n3, 0, .1); d <- a
      L <- th - abs(rnorm(n3, 0, .05)); U <- th + abs(rnorm(n3, 0, .05)); L[1:10] <- -Inf; U[30:40] <- Inf
      gam <- 1e-4
      if (sec %in% c("k3c", "k3d", "k3e") && s %% 2 == 0) { i0 <- 20L; L <- rep(-Inf, n3); U <- rep(Inf, n3); L[i0] <- th[i0] - .01; r[i0] <- L[i0] - 1
                                                   if (sec %in% c("k3d", "k3e")) gam <- 0.05 }
      lam <- sqrt(2 * cc / 3); rho <- 0.1 * (mean(d) + cc) / gam; xi <- rnorm(n3)
      mv <- pmala_box_move_sqrt(th, a, r, lam, gam, d, cc, 2L, rho, 150L, 0, xi, 2 * gam, L, U, box_ctrl_e30)
      qf <- function(v) sum(d * v^2) + cc * sum((D3 %*% v)^2)
      v1 <- mv$prop - mv$p; mx <- max(mx, abs(mv$q_fwd - qf(v1)) / qf(v1)); inb <- inb && all(mv$p >= L & mv$p <= U)
      if (!mv$outside) { v2 <- th - mv$pstar; mx <- max(mx, abs(mv$q_rev - qf(v2)) / qf(v2)); inb <- inb && all(mv$pstar >= L & mv$pstar <= U)
        nrev <- nrev + 1L; if (mv$diag_rev$outer == 1) rev_ipm <- rev_ipm + 1L else rev_admm <- rev_admm + 1L
        if (sec == "k3e") { fresh <- pmala_box_move_sqrt(mv$prop, a, r, lam, gam, d, cc, 2L, rho, 150L, 0, rnorm(n3), 2 * gam, L, U, box_ctrl_e30)$p
                            nid <- nid + 1L; if (!identical(as.numeric(mv$pstar), as.numeric(fresh))) nid_bad <- nid_bad + 1L } }
    }
    if (sec == "k3e") gate(sprintf("k3e reverse map = fresh T_B(prop), c = %.0e (reverse IPM %d / ADMM %d)", cc, rev_ipm, rev_admm),
                           sprintf("%d identities, %d differ", nid, nid_bad), nid >= 100 && nid_bad == 0 && rev_ipm >= 1 && rev_admm >= 1,
                           ">=100 identical, both branches")
    else gate(sprintf("%s reverse norms, c = %.0e (reverse IPM %d / ADMM %d)", sec, cc, rev_ipm, rev_admm), sprintf("max rel err %.2e on %d reverse", mx, nrev),
         mx < 1e-6 && inb && nrev >= 100 && rev_ipm >= 1 && rev_admm >= 1, "rel err<1e-6, >=100 reverse, both branches")
  }
  finish()
}
# ======================================================================================================================================
# Reference machinery for (b) and (c): n = 8, k = 0
if (sec %in% c("b2", "b3", "c", "c2")) {
  set.seed(13); nT <- 8L; kT <- 0L; yT <- cumsum(rnorm(nT, 0, .3)); mT <- nT - kT - 1L; a0T <- 1; b0T <- 160; bT <- b0T * nT^(-(kT + 1)); AT <- a0T + mT
  DmT <- diff(diag(nT), differences = kT + 1L)
  rald <- function(N, tau, sigma) sigma * (rexp(N) / tau - rexp(N) / (1 - tau))
  Sfun <- function(TH) rowSums(abs(TH %*% t(DmT)))
  lg <- function(S, ell) -AT * log(bT + S) + (if (ell > 0) lQ(AT, (bT + S) * ell) else 0)
  # exact single-level draws: theta = y - ALD noise (sigma fixed, or sigma ~ IG(5, 2)), accepted with prob g(S) / g(0)
  ref_level <- function(N, tau, ell, sig_fixed = NULL, as_ = 5, bs_ = 2, chunk = 2e5) {
    TH <- matrix(NA_real_, 0, nT); SG <- numeric(0); tried <- 0
    while (nrow(TH) < N) {
      sg <- if (is.null(sig_fixed)) 1 / rgamma(chunk, as_, bs_) else rep(sig_fixed, chunk)
      th <- matrix(yT, chunk, nT, byrow = TRUE) - rald(chunk * nT, tau, rep(sg, nT)) ; S <- Sfun(th)
      acc <- log(runif(chunk)) < lg(S, ell) - lg(0, ell); tried <- tried + chunk
      TH <- rbind(TH, th[acc, , drop = FALSE]); SG <- c(SG, sg[acc]) }
    list(theta = TH[seq_len(N), , drop = FALSE], sigma = SG[seq_len(N)], acc_rate = N / tried) }
  # the floor rule: ell = median of lambda_1 under the untruncated posterior (tau_1, the same sigma setting)
  ell_rule <- function(tau1, sig_fixed) { set.seed(1001); R0 <- ref_level(1e5, tau1, 0, sig_fixed); S <- Sfun(R0$theta)
    uniroot(function(l) mean(pgamma(l, AT, bT + S)) - 0.5, c(1e-6, 1e3), tol = 1e-10)$root }
  ref_joint <- function(taus, ell, sig_fixed, Nkeep, seed) {
    set.seed(seed); keepT <- vector("list", length(taus)); keepS <- keepT; got <- 0; tried <- 0; acc1 <- NULL
    while (got < Nkeep) {
      Rs <- lapply(taus, function(t) ref_level(2e5, t, ell, sig_fixed)); if (is.null(acc1)) acc1 <- vapply(Rs, `[[`, 0, "acc_rate")
      ok <- rep(TRUE, 2e5); for (j in seq_along(taus)[-1]) ok <- ok & apply(Rs[[j]]$theta >= Rs[[j - 1]]$theta, 1, all)
      for (j in seq_along(taus)) { keepT[[j]] <- rbind(keepT[[j]], Rs[[j]]$theta[ok, , drop = FALSE]); keepS[[j]] <- c(keepS[[j]], Rs[[j]]$sigma[ok]) }
      got <- got + sum(ok); tried <- tried + 2e5 }
    list(theta = keepT, sigma = keepS, p_order = got / tried, acc_rate = acc1, N = got) }
  rb_lambda <- function(S, ell) AT / (bT + S) * exp(lQ(AT + 1, (bT + S) * ell) - lQ(AT, (bT + S) * ell))
  rb_near <- function(S, ell) 1 - exp(lQ(AT, (bT + S) * 1.5 * ell) - lQ(AT, (bT + S) * ell))
  rb_zbar <- function(TH, sg, tau) { cs <- ald_const(tau); e <- matrix(yT, nrow(TH), nT, byrow = TRUE) - TH
    chi <- pmax(e^2, 1e-300) / (cs$t2 * sg); psi <- cs$psi^2 / (cs$t2 * sg) + 2 / sg; rowMeans(sqrt(chi / psi) * (1 + 1 / sqrt(chi * psi))) }
}

# ---- (b): chains vs exact references ----------------------------------------------------------------------------------------------
if (sec %in% c("b2", "b3")) {
  run_chain <- function(taus, ell, sig_fixed, seed, z_mode = "noclamp") {
    set.seed(seed)
    gibbs_joint_floored(yT, taus, kT, a0 = a0T, b0 = b0T, a_sigma = 5, b_sigma = 2, gibbs_iter = 150000L, gibbs_burn = 5000L, delta_init = 0.2,
      lambda_init = 1.5 * ell, adapt = FALSE, warm = 0L, kappa = 3, iters = 300L, asis = TRUE, asis_q = "fixed", hyper = "p2",
      floor_kappa = ell / nT^(kT + 0.5), line_q = 4L, line_c = 0, sigma_fixed = sig_fixed, z_mode = z_mode, keep_z = TRUE) }
  compare <- function(lab, fit, ref, taus, ell, sig_fixed) {
    J <- length(taus); post <- 5001:150000; zs <- c(); ref_g <- if (J > 1) apply(ref$theta[[2]] - ref$theta[[1]], 1, min) else NULL
    g0 <- if (J > 1) median(ref_g) else NA
    add <- function(nm, chain_v, ref_v, ref_rb = NULL) { r <- if (is.null(ref_rb)) ref_v else ref_rb
      zs[nm] <<- abs(mean(chain_v) - mean(r)) / sqrt(ch_se(chain_v)^2 + var(r) / length(r)) }
    for (j in seq_len(J)) {
      TH <- fit$theta[, , j]; RT <- ref$theta[[j]]; Sr <- Sfun(RT); Sc <- Sfun(TH)
      for (i in seq_len(nT)) { add(sprintf("L%d mean th%d", j, i), TH[, i], RT[, i])
        cm <- mean(RT[, i]); add(sprintf("L%d sq th%d", j, i), (TH[, i] - cm)^2, (RT[, i] - cm)^2) }
      add(sprintf("L%d S", j), Sc, Sr); add(sprintf("L%d lambda", j), fit$lambda[post, j], NULL, rb_lambda(Sr, ell))
      add(sprintf("L%d P(lam<1.5ell)", j), as.numeric(fit$lambda[post, j] < 1.5 * ell), NULL, rb_near(Sr, ell))
      sgr <- if (is.null(sig_fixed)) ref$sigma[[j]] else rep(sig_fixed, nrow(RT))
      add(sprintf("L%d zbar", j), rowMeans(fit$z[, , j]), NULL, rb_zbar(RT, sgr, taus[j]))
      if (is.null(sig_fixed)) add(sprintf("L%d sigma", j), fit$sigma[post, j], ref$sigma[[j]])
    }
    if (J > 1) { gc <- apply(fit$theta[, , 2] - fit$theta[, , 1], 1, min); add("P(gap12 < g0)", as.numeric(gc < g0), as.numeric(ref_g < g0)) }
    worst <- names(which.max(zs))
    gate(sprintf("%s: max |z| over %d stats", lab, length(zs)), sprintf("%.2f (%s)", max(zs), worst), max(zs) < 4, "max|z|<4")
    write.csv(data.frame(stat = names(zs), z = zs), file.path(out, sprintf("z_%s.csv", gsub("[^A-Za-z0-9]+", "_", lab))), row.names = FALSE)
    fit }
  if (sec == "b2") {
    for (sf in list(0.3, NULL)) {
      lab_s <- if (is.null(sf)) "sigma learned" else "sigma fixed"
      ell <- ell_rule(0.3, sf); set.seed(1002); R0 <- ref_level(1e5, 0.3, 0, sf); pu <- mean(pgamma(ell, AT, bT + Sfun(R0$theta)))
      gate(sprintf("b2 floor rule (%s): ell %.4f, untruncated P(lam1<ell)", lab_s, ell), sprintf("%.3f", pu), pu >= .3 && pu <= .7, "in [0.3, 0.7]")
      ref <- ref_joint(c(0.3, 0.6), ell, sf, 2e5, 2001); cat(sprintf("  reference: single-level acceptance %s, P(ordered) %.4f, N %d\n",
        paste(sprintf("%.3f", ref$acc_rate), collapse = "/"), ref$p_order, ref$N))
      t0 <- proc.time()[[3]]; fit <- run_chain(c(0.3, 0.6), ell, sf, 3001); cat(sprintf("  chain J=2 (%s): %.0f s\n", lab_s, proc.time()[[3]] - t0))
      compare(sprintf("b2 J=2 %s", lab_s), fit, ref, c(0.3, 0.6), ell, sf)
      fb <- max(colMeans(fit$lambda[5001:150000, , drop = FALSE] < 1.1 * ell)); bb <- min(fit$outside_post)
      gate(sprintf("b2 floor binds (%s): max_j share lam<1.1ell", lab_s), sprintf("%.3f", fb), fb >= .05, ">= 0.05")
      gate(sprintf("b2 box binds (%s): min_j P-MALA support rejection", lab_s), sprintf("%.3f", bb), bb >= .02, ">= 0.02")
      gate(sprintf("b2 counters (%s): line round / z guard / min gap", lab_s), sprintf("%s / %d / %.3g", paste(fit$n_line_round, collapse = ","), fit$n_z_guard, fit$min_gap_post),
           all(fit$n_line_round == 0) && fit$n_z_guard == 0 && fit$min_gap_post >= 0, "0 / 0 / >= 0")
      if (!is.null(sf)) {                                                    # J = 1, unclamped z (Sol 6)
        set.seed(2003); R1 <- ref_level(2e5, 0.3, ell, sf); ref1 <- list(theta = list(R1$theta), sigma = list(R1$sigma))
        fit1 <- run_chain(0.3, ell, sf, 3002); compare("b2 J=1 sigma fixed (noclamp)", fit1, ref1, 0.3, ell, sf) }
    }
  }
  if (sec == "b3") {
    ell <- ell_rule(0.15, NULL); ref <- ref_joint(c(0.15, 0.5, 0.85), ell, NULL, 1e5, 2101)
    cat(sprintf("  reference J=3: single-level acceptance %s, P(ordered) %.4f, N %d\n", paste(sprintf("%.3f", ref$acc_rate), collapse = "/"), ref$p_order, ref$N))
    t0 <- proc.time()[[3]]; fit <- run_chain(c(0.15, 0.5, 0.85), ell, NULL, 3101); cat(sprintf("  chain J=3: %.0f s\n", proc.time()[[3]] - t0))
    compare("b3 J=3 sigma learned", fit, ref, c(0.15, 0.5, 0.85), ell, NULL)
    gate("b3 counters: line round / z guard / min gap", sprintf("%s / %d / %.3g", paste(fit$n_line_round, collapse = ","), fit$n_z_guard, fit$min_gap_post),
         all(fit$n_line_round == 0) && fit$n_z_guard == 0 && fit$min_gap_post >= 0, "0 / 0 / >= 0")
  }
  finish()
}

# ---- (c): one-step invariance from exact states -----------------------------------------------------------------------------------
if (sec == "c") {
  sf <- 0.3; taus <- c(0.3, 0.6); ell <- ell_rule(0.3, sf); N <- 2e5L
  ref <- ref_joint(taus, ell, sf, N, 2001); TH <- lapply(1:2, function(j) ref$theta[[j]][seq_len(N), , drop = FALSE])
  set.seed(4001)
  LAM <- lapply(1:2, function(j) { R <- bT + Sfun(TH[[j]]); p0 <- pgamma(ell, AT, R); qgamma(p0 + runif(N) * (1 - p0), AT, R) })   # independent exact draw
  ZZ <- lapply(1:2, function(j) t(apply(TH[[j]], 1, function(th) as.numeric(draw_z_e30(yT - th, taus[j], sf)))))
  g0 <- median(apply(TH[[2]] - TH[[1]], 1, min)); cst <- lapply(taus, ald_const); Pq <- asis_projector(nT, 4L, kT); LBc <- line_basis(nT, kT, 4L)
  stats <- function(th, lam, other, j) { gap <- if (j == 1) min(other - th) else min(th - other)
    c(th, S = sum(abs(diff(th))), lam = lam, loglam = log(lam), below = lam < ell, near = lam < 1.5 * ell, cross = gap < 0, gapg0 = gap < g0) }
  onestep <- function(kernel, variant, j) {
    set.seed(5000 + 10 * j + match(variant, c("correct", "floor omitted", "box omitted", "untruncated", "wrong1")))
    other <- TH[[3 - j]]; Dm <- matrix(NA_real_, N, nT + 7L); cs <- cst[[j]]
    for (s in seq_len(N)) {
      th <- TH[[j]][s, ]; lam <- LAM[[j]][s]; z <- ZZ[[j]][s, ]; lower <- if (j == 1) rep(-Inf, nT) else other[s, ]; upper <- if (j == 1) other[s, ] else rep(Inf, nT)
      a <- 1 / (cs$t2 * sf * z); r <- yT - cs$psi * z
      if (kernel == "asis") { o <- asis_box_step_f(th, lam, a, r, a0T, bT, Pq, kT, lower, upper, eta_floor = if (variant == "floor omitted") -Inf else log(ell),
                                                   ell = if (variant == "floor omitted") 0 else ell, ignore_box = variant == "box omitted"); th1 <- o$theta; lam1 <- o$lambda
      } else if (kernel == "lambda") { th1 <- th; S <- sum(abs(diff(th))); lam1 <- if (variant == "untruncated") rgamma(1, AT, bT + S) else rtgamma_lower(AT, bT + S, ell)
      } else if (kernel == "line") { th1 <- line_sweep_box_c(th, yT, taus[j], sf, lam, kT, LBc$U, LBc$W, lower, upper, as.integer(variant == "wrong1"), as.integer(variant == "box omitted"))$theta; lam1 <- lam
      } else { th1 <- pmala_box_sqrt_step(th, yT, z, lam, sf, 0.2, cs, kT, lower, upper, iters = 300L)$theta; lam1 <- lam }
      Dm[s, ] <- stats(th1, lam1, other[s, ], j) - stats(th, lam, other[s, ], j)
    }
    zz <- apply(Dm, 2, function(v) { s <- sd(v); if (s == 0) 0 else abs(mean(v)) / (s / sqrt(N)) }); zz }
  for (kv in list(c("asis", "correct"), c("lambda", "correct"), c("line", "correct"), c("pmala", "correct"),
                  c("asis", "floor omitted"), c("asis", "box omitted"), c("lambda", "untruncated"), c("line", "box omitted"), c("line", "wrong1"))) {
    t0 <- proc.time()[[3]]; z1 <- onestep(kv[1], kv[2], 1L); z2 <- onestep(kv[1], kv[2], 2L); mz <- max(z1, z2)
    lab <- sprintf("c one-step %s, %s", kv[1], kv[2]); val <- sprintf("max z %.2f (L1 %.2f, L2 %.2f) %.0fs", mz, max(z1), max(z2), proc.time()[[3]] - t0)
    if (kv[2] == "correct") gate(lab, val, mz < 4, "max|z|<4") else gate(lab, val, mz > 8, "max|z|>8")
  }
  finish()
}

# ---- (c2): line + z refresh on the joint state, independent z; per-indicator gates -------------------------------------------------
if (sec == "c2") {
  sf <- 0.3; taus <- c(0.3, 0.6); ell <- ell_rule(0.3, sf); N <- 2e5L
  ref <- ref_joint(taus, ell, sf, N, 2001); TH <- lapply(1:2, function(j) ref$theta[[j]][seq_len(N), , drop = FALSE])
  set.seed(4101)
  LAM <- lapply(1:2, function(j) { R <- bT + Sfun(TH[[j]]); p0 <- pgamma(ell, AT, R); qgamma(p0 + runif(N) * (1 - p0), AT, R) })
  rgig_half <- function(e, tau, sigma) {                             # independent exact z | theta, sigma: GIG(1/2, chi, psi) by rejection
    cs <- ald_const(tau); chi <- e^2 / (cs$t2 * sigma); psi <- cs$psi^2 / (cs$t2 * sigma) + 2 / sigma; z <- numeric(length(e)); todo <- seq_along(e)
    while (length(todo)) { x <- rgamma(length(todo), 0.5, psi / 2); acc <- log(runif(length(todo))) < -chi[todo] / (2 * x)
      z[todo[acc]] <- x[acc]; todo <- todo[!acc] }
    z }
  ZZ <- lapply(1:2, function(j) t(apply(TH[[j]], 1, function(th) rgig_half(yT - th, taus[j], sf))))
  LBc <- line_basis(nT, kT, 4L); Pq <- asis_projector(nT, 4L, kT)
  pz <- function(v) { s <- sd(v); if (s == 0) 0 else abs(mean(v)) / (s / sqrt(length(v))) }
  for (variant in c("correct", "WRONG stale z")) {
    mz <- 0
    for (j in 1:2) { set.seed(6000 + j + 10 * (variant != "correct")); other <- TH[[3 - j]]; Dm <- matrix(NA_real_, N, 3L * nT + 2L)
      for (s in seq_len(N)) { th <- TH[[j]][s, ]; z <- ZZ[[j]][s, ]; lam <- LAM[[j]][s]
        lower <- if (j == 1) rep(-Inf, nT) else other[s, ]; upper <- if (j == 1) other[s, ] else rep(Inf, nT)
        if (variant == "correct") { th1 <- line_sweep_box_c(th, yT, taus[j], sf, lam, kT, LBc$U, LBc$W, lower, upper)$theta; z1 <- as.numeric(draw_z_e30(yT - th1, taus[j], sf))
        } else { z1 <- as.numeric(draw_z_e30(yT - th, taus[j], sf)); th1 <- line_sweep_box_c(th, yT, taus[j], sf, lam, kT, LBc$U, LBc$W, lower, upper)$theta }
        g <- function(t, zz) c(t, sum(abs(diff(t))), zz, t * zz, mean(zz))
        Dm[s, ] <- g(th1, z1) - g(th, z) }
      mz <- max(mz, apply(Dm, 2, pz)) }
    if (variant == "correct") gate("c2 line sweep + z refresh, joint (theta, z) stats", sprintf("max z %.2f", mz), mz < 4, "max|z|<4")
    else gate("c2 WRONG z refreshed before the line sweep", sprintf("max z %.1f", mz), mz > 8, "max|z|>8")
  }
  N2 <- 5e4L
  ind <- function(kernel, variant, j) {
    set.seed(7000 + j + 10 * match(variant, c("correct", "floor omitted", "box omitted", "untruncated")))
    other <- TH[[3 - j]]; cs <- ald_const(taus[j]); v <- numeric(N2)
    for (s in seq_len(N2)) { th <- TH[[j]][s, ]; lam <- LAM[[j]][s]; z <- ZZ[[j]][s, ]
      lower <- if (j == 1) rep(-Inf, nT) else other[s, ]; upper <- if (j == 1) other[s, ] else rep(Inf, nT); a <- 1 / (cs$t2 * sf * z); r <- yT - cs$psi * z
      if (kernel == "asis") { o <- asis_box_step_f(th, lam, a, r, a0T, bT, Pq, kT, lower, upper, eta_floor = if (variant == "floor omitted") -Inf else log(ell),
                                                   ell = if (variant == "floor omitted") 0 else ell, ignore_box = variant == "box omitted"); th1 <- o$theta; lam1 <- o$lambda
      } else if (kernel == "lambda") { th1 <- th; S <- sum(abs(diff(th))); lam1 <- if (variant == "untruncated") rgamma(1, AT, bT + S) else rtgamma_lower(AT, bT + S, ell)
      } else { th1 <- line_sweep_box_c(th, yT, taus[j], sf, lam, kT, LBc$U, LBc$W, lower, upper, 0L, as.integer(variant == "box omitted"))$theta; lam1 <- lam }
      v[s] <- if (variant %in% c("floor omitted", "untruncated") || (variant == "correct" && kernel == "lambda")) (lam1 < ell) - (lam < ell) else (!all(th1 >= lower & th1 <= upper)) - 0 }
    v }
  for (kv in list(c("asis", "floor omitted", "1{lambda < ell}"), c("asis", "box omitted", "1{crossing}"), c("lambda", "untruncated", "1{lambda < ell}"),
                  c("line", "box omitted", "1{crossing}"), c("asis", "correct", "1{crossing}"), c("lambda", "correct", "1{lambda < ell}"), c("line", "correct", "1{crossing}"))) {
    v1 <- ind(kv[1], kv[2], 1L); v2 <- ind(kv[1], kv[2], 2L); mz <- max(pz(v1), pz(v2))
    if (kv[2] == "correct") gate(sprintf("c2-ind %s correct, %s", kv[1], kv[3]), sprintf("violations %d", sum(v1 != 0) + sum(v2 != 0)), all(v1 == 0) && all(v2 == 0), "0 violations")
    else gate(sprintf("c2-ind WRONG %s %s, %s", kv[1], kv[2], kv[3]), sprintf("max z %.1f (violations %d)", mz, sum(v1 != 0) + sum(v2 != 0)), mz > 8, "z>8 on own indicator")
  }
  finish()
}
# ---- (d): non-crossing over a full short chain ------------------------------------------------------------------------------------
if (sec == "d") {
  taus <- c(.90, .93, .96, .97, .98, .99); dat <- simulate_data(1, 200L, taus, "VS", "Normal"); n <- 200L; ell <- p4_floor(n, 2L, 1e-4)
  set.seed(9); t0 <- proc.time()[[3]]
  fit <- tryCatch(gibbs_joint_floored(dat$y, taus, 2L, a0 = 1, b0 = 1, gibbs_iter = 1500L, gibbs_burn = 1000L, lambda_init = 10 * ell, warm = 200L,
                                      hyper = "p2", floor_kappa = 1e-4, line_q = 40L, line_c = 1.1, keep_every = 1L), error = function(e) e)
  secs <- proc.time()[[3]] - t0
  if (inherits(fit, "error")) gate("d run", conditionMessage(fit), FALSE, "no stop") else {
    gate("d run without stop (n=200, J=6, P2, all moves)", sprintf("%.0f s; %.3f s/sweep after warm-up", secs, secs / 1500), TRUE, "no stop")
    mg <- min(fit$min_gap[201:1500]); dg <- min(apply(fit$theta, c(1, 2), function(v) min(diff(v))))
    gate("d min gap over all sweeps after warm-up / stored draws", sprintf("%.3g / %.3g", mg, dg), mg >= 0 && dg >= 0, ">= 0")
    gate("d counters: line round / single / z guard / z outside clamp", sprintf("%d / %d / %d / %d", sum(fit$n_line_round), sum(fit$n_line_single), fit$n_z_guard, fit$n_z_outside_harness_clamp),
         sum(fit$n_line_round) == 0 && fit$n_z_guard == 0, "round 0, guard 0")
    cat(sprintf("  acc %s | outside %s | line_q %s | min lambda/ell %.2f | ipm share %s\n", paste(sprintf("%.2f", fit$acc_post), collapse = "/"),
                paste(sprintf("%.2f", fit$outside_post), collapse = "/"), paste(fit$line_q, collapse = "/"), min(fit$lambda[201:1500, ]) / ell,
                paste(sprintf("%.2f", fit$ipm_post), collapse = "/")))
  }
  finish()
}
# ---- E32 additions -------------------------------------------------------------------------------------------------------------------
if (sec %in% c("r1_before", "r1_after", "r1_before_fb", "r1_after_fb")) {
  taus <- if (grepl("_fb$", sec)) c(0.90, 0.91) else c(0.90, 0.95)
  dat <- simulate_data(1, 60L, 0.5, "VS", "Normal"); yy <- dat$y
  assign("is_poly_k", function(v, order) !identical(v, yy), envir = globalenv())
  set.seed(21); fit <- tryCatch(gibbs_joint_floored(yy, taus, 2L, a0 = 1, b0 = 1e-3, gibbs_iter = 40L, gibbs_burn = 30L, warm = 20L, hyper = "p4",
                                                    line_q = 20L, line_c = 1.1), error = function(e) e)
  msg <- if (inherits(fit, "error")) conditionMessage(fit) else "no stop"
  if (startsWith(sec, "r1_before")) gate(sprintf("%s (tau %s)", sec, paste(taus, collapse = "/")), substr(msg, 1, 70),
                                         grepl("ordering violated after the level update at sweep 20", msg, fixed = TRUE), "stops at sweep 20 (R1 present)")
  else gate(sprintf("%s (tau %s)", sec, paste(taus, collapse = "/")), if (inherits(fit, "error")) substr(msg, 1, 70) else sprintf("min gap sweeps 20-40 %.3g", min(fit$min_gap[20:40])),
            !inherits(fit, "error") && min(fit$min_gap[20:40]) >= 0, "no stop, min gap >= 0")
  finish()
}
if (sec %in% c("rg_save", "rg_compare")) {
  keep <- c("theta", "lambda", "sigma", "delta", "acc", "SD", "outside", "asis_moved", "min_gap", "line_q", "final")
  runs <- list()
  taus6 <- c(.90, .93, .96, .97, .98, .99); d6 <- simulate_data(1, 200L, 0.5, "VS", "Normal")
  set.seed(9); f <- gibbs_joint_floored(d6$y, taus6, 2L, a0 = 1, b0 = 1, gibbs_iter = 400L, gibbs_burn = 300L, lambda_init = 10 * p4_floor(200, 2L, 1e-4),
                                        warm = 200L, hyper = "p2", floor_kappa = 1e-4, line_q = 40L, line_c = 1.1)
  runs$G6 <- c(f[keep], list(seed = .Random.seed))
  # B3: section b3's run_chain, shortened (same reference machinery for its floor)
  set.seed(13); nT <- 8L; kT <- 0L; yT <- cumsum(rnorm(nT, 0, .3)); mT <- nT - kT - 1L; a0T <- 1; b0T <- 160; bT <- b0T * nT^(-(kT + 1)); AT <- a0T + mT
  DmT <- diff(diag(nT), differences = kT + 1L); Sfun <- function(TH) rowSums(abs(TH %*% t(DmT)))
  rald <- function(N, tau, sigma) sigma * (rexp(N) / tau - rexp(N) / (1 - tau))
  lg <- function(S, ell) -AT * log(bT + S) + (if (ell > 0) lQ(AT, (bT + S) * ell) else 0)
  ref_level <- function(N, tau, ell, sig_fixed = NULL, as_ = 5, bs_ = 2, chunk = 2e5) { TH <- matrix(NA_real_, 0, nT); tried <- 0
    while (nrow(TH) < N) { sg <- if (is.null(sig_fixed)) 1 / rgamma(chunk, as_, bs_) else rep(sig_fixed, chunk)
      th <- matrix(yT, chunk, nT, byrow = TRUE) - rald(chunk * nT, tau, rep(sg, nT)); S <- Sfun(th)
      acc <- log(runif(chunk)) < lg(S, ell) - lg(0, ell); TH <- rbind(TH, th[acc, , drop = FALSE]) }
    list(theta = TH[seq_len(N), , drop = FALSE]) }
  set.seed(1001); R0 <- ref_level(1e5, 0.15, 0, NULL); S0 <- Sfun(R0$theta)
  ell <- uniroot(function(l) mean(pgamma(l, AT, bT + S0)) - 0.5, c(1e-6, 1e3), tol = 1e-10)$root
  set.seed(3101); f <- gibbs_joint_floored(yT, c(0.15, 0.5, 0.85), kT, a0 = a0T, b0 = b0T, a_sigma = 5, b_sigma = 2, gibbs_iter = 3000L, gibbs_burn = 1000L,
    delta_init = 0.2, lambda_init = 1.5 * ell, adapt = FALSE, warm = 0L, kappa = 3, iters = 300L, asis = TRUE, asis_q = "fixed", hyper = "p2",
    floor_kappa = ell / nT^(kT + 0.5), line_q = 4L, line_c = 0, sigma_fixed = NULL, z_mode = "noclamp", keep_z = TRUE)
  runs$B3 <- c(f[keep], list(z = f$z, seed = .Random.seed))
  ref_file <- file.path(out, "rg_reference_78e7300d.rds")
  if (sec == "rg_save") { saveRDS(runs, ref_file); gate("rg_save (on 78e7300d)", sprintf("saved %s", basename(ref_file)), file.exists(ref_file), "saved") }
  else { R <- readRDS(ref_file)
    for (fx in names(runs)) { nm <- names(runs[[fx]]); ok <- vapply(nm, function(k) identical(runs[[fx]][[k]], R[[fx]][[k]]), TRUE)
      gate(sprintf("rg_compare %s vs 78e7300d", fx), if (all(ok)) "all identical" else paste("differ:", paste(nm[!ok], collapse = ",")), all(ok), "identical") } }
  finish()
}
if (sec == "p3") {
  e1 <- tryCatch(draw_z_e30(1e-3, 0.5, 1e-310), error = function(e) conditionMessage(e))
  gate("p3 z overflow guard stops", substr(as.character(e1), 1, 60), is.character(e1) && grepl("overflow guard", e1), "stops")
  z2 <- draw_z_e30(1e-3, 0.5, 1e-310, z_guard = "log")
  gate("p3 z guard 'log' substitutes", sprintf("z %.3g, n_guard %d", z2, attr(z2, "n_guard")), length(z2) == 1L && is.finite(z2) && z2 > 0 && attr(z2, "n_guard") == 1L, "finite positive, n_guard 1")
  nn <- 8L; set.seed(3); th <- rnorm(nn); yy <- th + rnorm(nn, 0, .3); Dm <- diff(diag(nn), differences = 3L)
  umix <- c(1, -1, 1, -1, 1, -1, 1, -1) / sqrt(8); upos <- rep(1, nn) / sqrt(8); Lb <- th + 0.1; Ub <- rep(Inf, nn)
  eA <- tryCatch(line_sweep_box_c(th, yy, .3, .3, 1, 2L, matrix(umix, nn), Dm %*% matrix(umix, nn), Lb, Ub), error = function(e) conditionMessage(e))
  gate("p3 line sweep: empty interval stops", substr(as.character(eA)[1], 1, 60), is.character(eA) && grepl("empty t-interval", eA), "stops")
  eB <- tryCatch(line_sweep_box_c(th, yy, .3, .3, 1, 2L, matrix(upos, nn), Dm %*% matrix(upos, nn), Lb, Ub), error = function(e) conditionMessage(e))
  gate("p3 line sweep: interval excluding 0 stops (F2)", substr(as.character(eB)[1], 1, 60), is.character(eB) && grepl("outside its box", eB), "stops")
  eC <- tryCatch(line_draw_box_c(th, yy, upos, .3, .3, 1, 2L, Lb, Ub), error = function(e) conditionMessage(e))
  gate("p3 line draw: interval excluding 0 stops (F2)", substr(as.character(eC)[1], 1, 60), is.character(eC) && grepl("outside its box", eC), "stops")
  runner <- Sys.getenv("E30_RUNNER"); mf <- tempfile(fileext = ".csv"); od <- tempfile()
  write.csv(data.frame(task = "chk4", arm = "P2", sampler = "e30", baseline = "VS", n = 500L, noise = "Normal", levels = "0.90;0.93", data_seed = 1L, chain = 4L,
                       iter = 100L, burn = 50L, thin = 1L), mf, row.names = FALSE)
  o <- suppressWarnings(system2(file.path(R.home("bin"), "Rscript"), c("--vanilla", shQuote(runner), shQuote(code), shQuote(mf), shQuote(od), "1"), stdout = TRUE, stderr = TRUE))
  st <- attr(o, "status"); st <- if (is.null(st)) 0L else st
  gate("p3 runner refuses chain 4 (F3)", sprintf("exit %d; %s", st, substr(paste(o, collapse = " "), 1, 50)),
       st != 0L && any(grepl("chain", o)) && !file.exists(file.path(od, "chk4.rds")), "non-zero exit, no result")
  finish()
}
if (sec %in% c("p1k0", "p1k2", "p1time0", "p1time2")) {
  kP <- if (grepl("2$", sec)) 2L else 0L; timing <- startsWith(sec, "p1time"); NS <- if (timing) 2000L else 100000L
  set.seed(13); nP <- 8L; yP <- cumsum(rnorm(nP, 0, .3)); mP <- nP - kP - 1L; a0P <- 1; AP <- a0P + mP; tauP <- 0.3; sf <- 0.3; cs <- ald_const(tauP)
  DmP <- diff(diag(nP), differences = kP + 1L); SfunP <- function(TH) rowSums(abs(TH %*% t(DmP)))
  rald <- function(N, tau, sigma) sigma * (rexp(N) / tau - rexp(N) / (1 - tau))
  refP <- function(N, ell, bP, chunk = 2e5) { TH <- matrix(NA_real_, 0, nP); tried <- 0
    lg <- function(S) -AP * log(bP + S) + (if (ell > 0) lQ(AP, (bP + S) * ell) else 0)
    while (nrow(TH) < N) { th <- matrix(yP, chunk, nP, byrow = TRUE) - rald(chunk * nP, tauP, sf); S <- SfunP(th)
      acc <- log(runif(chunk)) < lg(S) - lg(0); TH <- rbind(TH, th[acc, , drop = FALSE]); tried <- tried + chunk }
    list(theta = TH[seq_len(N), , drop = FALSE], acc = N / tried) }
  bP <- 20; set.seed(1001); repeat { R0 <- refP(2e4, 0, bP); if (R0$acc >= 0.01) break; bP <- 2 * bP }
  set.seed(1002); R0 <- refP(1e5, 0, bP); S0 <- SfunP(R0$theta); b0P <- bP * nP^(kP + 1)
  ell <- uniroot(function(l) mean(pgamma(l, AP, bP + S0)) - 0.5, c(1e-8, 1e4), tol = 1e-12)$root
  set.seed(1003); R1 <- refP(1e5, ell, bP); Lb <- apply(R1$theta, 2, quantile, .10); Ub <- apply(R1$theta, 2, quantile, .90)
  set.seed(1004); TH <- matrix(NA_real_, 0, nP); while (nrow(TH) < NS) { R <- refP(5e4, ell, bP)$theta; TH <- rbind(TH, R[apply(R >= rep(Lb, each = nrow(R)) & R <= rep(Ub, each = nrow(R)), 1, all), , drop = FALSE]) }
  TH <- TH[seq_len(NS), , drop = FALSE]
  cat(sprintf("  p1 k = %d: b = %g (b0 %g), ref acceptance %.3f, ell %.4g\n", kP, bP, b0P, R0$acc, ell))
  set.seed(4101); Rr <- bP + SfunP(TH); p0 <- pgamma(ell, AP, Rr); LAM <- qgamma(p0 + runif(NS) * (1 - p0), AP, Rr)
  rgig_half <- function(e) { chi <- e^2 / (cs$t2 * sf); psi <- cs$psi^2 / (cs$t2 * sf) + 2 / sf; z <- numeric(length(e)); todo <- seq_along(e)
    while (length(todo)) { x <- rgamma(length(todo), 0.5, psi / 2); acc <- log(runif(length(todo))) < -chi[todo] / (2 * x); z[todo[acc]] <- x[acc]; todo <- todo[!acc] }; z }
  ZZ <- t(apply(TH, 1, function(th) rgig_half(yP - th)))
  dmin <- function(th) min(pmin(th - Lb, Ub - th)); g0 <- median(apply(TH, 1, dmin)); quart <- Lb + (Ub - Lb) / 4
  stat <- function(th, lam, z) c(th, sum(abs(DmP %*% th)), lam, log(lam), lam < ell, lam < 1.5 * ell, !all(th >= Lb & th <= Ub), dmin(th) < g0, th < quart, z, th * z, mean(z))
  qgr <- asis_q_grid(nP, kP, "fixed"); Pq <- asis_projector(nP, qgr[1], kP); LBp <- line_basis(nP, kP, if (kP == 0L) 4L else 5L)
  pm_wrong <- function(th, z, lam, mode) {
    gamma <- 0.1; a <- 1 / (cs$t2 * sf * z); r <- yP - cs$psi * z; M <- metric_dc("curv", a, lam, 0, 3, cap = Inf); d <- M$d; cc <- M$c
    rho <- 0.1 * (mean(d) + cc) / gamma; mv <- pmala_box_move_sqrt(th, a, r, lam, gamma, d, cc, kP, rho, 300L, 0, rnorm(nP), 0.2, Lb, Ub, box_ctrl_e30)
    qf <- function(v) sum(d * v^2) + cc * sum((DmP %*% v)^2)
    if (mode == "clip") { prop <- pmin(pmax(mv$prop, Lb), Ub)
      pst <- pmala_box_move_sqrt(prop, a, r, lam, gamma, d, cc, kP, rho, 300L, 0, numeric(nP), 0.2, Lb, Ub, box_ctrl_e30)$p
      la <- U_cond(th, a, r, lam, kP) - U_cond(prop, a, r, lam, kP) + (qf(prop - mv$p) - qf(th - pst)) / (2 * 0.2)
    } else { if (mv$outside) return(th); prop <- mv$prop; la <- U_cond(th, a, r, lam, kP) - U_cond(prop, a, r, lam, kP) }
    if (is.finite(la) && log(runif(1)) < la) prop else th }
  onestep <- function(move, variant) {
    set.seed(8000 + 10 * match(move, c("asis", "line", "pmala")) + match(variant, c("correct", "box omitted", "clip", "no Hastings")))
    D <- matrix(NA_real_, NS, length(stat(TH[1, ], LAM[1], ZZ[1, ]))); n_ipm <- 0L; n_out <- 0L; t0 <- proc.time()[[3]]
    for (s in seq_len(NS)) { th <- TH[s, ]; lam <- LAM[s]; z <- ZZ[s, ]; th1 <- th; lam1 <- lam; z1 <- z
      a <- 1 / (cs$t2 * sf * z); r <- yP - cs$psi * z
      if (move == "asis") { o <- asis_box_step_f(th, lam, a, r, a0P, bP, Pq, kP, Lb, Ub, eta_floor = log(ell), ell = ell, ignore_box = variant == "box omitted")
        th1 <- o$theta; lam1 <- o$lambda
      } else if (move == "line") { th1 <- line_sweep_box_c(th, yP, tauP, sf, lam, kP, LBp$U, LBp$W, Lb, Ub, 0L, as.integer(variant == "box omitted"))$theta
        z1 <- as.numeric(draw_z_e30(yP - th1, tauP, sf))
      } else if (variant == "correct") { st <- pmala_box_sqrt_step(th, yP, z, lam, sf, 0.2, cs, kP, Lb, Ub, iters = 300L); th1 <- st$theta
        n_ipm <- n_ipm + (isTRUE(st$ipm > 0)); n_out <- n_out + isTRUE(st$outside)
      } else th1 <- pm_wrong(th, z, lam, if (variant == "clip") "clip" else "noH")
      D[s, ] <- stat(th1, lam1, z1) - stat(th, lam, z) }
    zz <- apply(D, 2, function(v) { sv <- sd(v); if (sv == 0) 0 else abs(mean(v)) / (sv / sqrt(NS)) })
    list(z = max(zz), ipm = n_ipm, out = n_out / NS, secs = proc.time()[[3]] - t0) }
  for (mv in list(c("asis", "correct"), c("line", "correct"), c("pmala", "correct"), c("asis", "box omitted"), c("line", "box omitted"),
                  c("pmala", "clip"), c("pmala", "no Hastings"))) {
    o <- onestep(mv[1], mv[2]); lab <- sprintf("%s k=%d %s, %s", sub("time.*", "", sec), kP, mv[1], mv[2])
    if (timing) { cat(sprintf("  TIMING %s: %.1f s for %d states -> %.0f s per 1e5\n", lab, o$secs, NS, o$secs * 1e5 / NS)); next }
    if (mv[2] == "correct") gate(lab, sprintf("max z %.2f (%.0fs)", o$z, o$secs), o$z < 4, "max|z|<4")
    else gate(lab, sprintf("max z %.1f (%.0fs)", o$z, o$secs), o$z > 8, "max|z|>8")
    if (mv[1] == "pmala" && mv[2] == "correct") gate(sprintf("%s k=%d P-MALA IPM branch / support rejections", sub("time.*", "", sec), kP),
                                                     sprintf("IPM moves %d, outside share %.3f", o$ipm, o$out), o$ipm > 0 && o$out >= 0.02, "IPM > 0, outside >= 0.02")
  }
  if (timing) quit(status = 0L)
  finish()
}
if (sec == "tk1") {
  oldenv <- new.env(); bdir <- file.path(tempdir(), "pre_e32"); dir.create(bdir, showWarnings = FALSE)
  file.copy(file.path(code, "method", "joint", "prox_box_sqrt_pre_e32.cpp"), file.path(bdir, "prox_box_sqrt.cpp"), overwrite = TRUE)
  oldf <- Sys.getenv("PKG_CPPFLAGS"); Sys.setenv(PKG_CPPFLAGS = sprintf('-I"%s" -I"%s"', file.path(code, "method", "joint"), file.path(code, "method", "individual")))
  Rcpp::sourceCpp(file.path(bdir, "prox_box_sqrt.cpp"), env = oldenv); Sys.setenv(PKG_CPPFLAGS = oldf)
  quad_comp <- function(x, a, r, d, gamma, up, n) {                     # competitor: x + N beta in the quadratics, x + N beta <= up (finite entries)
    N <- qr.Q(qr(outer(seq_len(n) / n, 0:2, "^"))); fi <- is.finite(up)
    H <- crossprod(N, (a + d / gamma) * N); g0 <- crossprod(N, a * (x - r))
    s0 <- max(0, max((x - up)[fi])) + 0.1; beta <- as.numeric(crossprod(N, rep(-s0, n)))   # a constant shift down: feasible
    done <- FALSE
    for (mu in 10^seq(2, -12, by = -1)) { if (done) break; for (it in 1:60) {
      sl <- (up - x - N %*% beta)[fi]; G <- H %*% beta + g0 + mu * crossprod(N[fi, , drop = FALSE], 1 / sl)
      Hb <- H + mu * crossprod(N[fi, , drop = FALSE] / as.numeric(sl), N[fi, , drop = FALSE] / as.numeric(sl))
      st <- if (all(is.finite(Hb)) && all(is.finite(G))) tryCatch(-solve(Hb, G), error = function(e) NULL) else NULL   # competitor numerics only:
      if (is.null(st) || any(!is.finite(st))) { done <- TRUE; break }                                                  # stop at the last feasible beta
      tt <- 1; obj <- function(b) { s2 <- (up - x - N %*% b)[fi]; if (any(s2 <= 0)) Inf else 0.5 * sum(b * (H %*% b)) + sum(g0 * b) - mu * sum(log(s2)) }
      o0 <- obj(beta); while (obj(beta + tt * st) > o0 + 1e-4 * tt * sum(G * st) && tt > 1e-12) tt <- tt / 2
      beta <- beta + tt * as.numeric(st); if (sqrt(sum(st^2)) * tt < 1e-14) break } }
    as.numeric(x + N %*% beta) }
  fobj <- function(b, x, a, r, d, gamma, lam, cc, Dm) sum(a / 2 * (b - r)^2) + sum(d / (2 * gamma) * (b - x)^2) + lam * sum(abs(Dm %*% b)) + cc / (2 * gamma) * sum((Dm %*% (b - x))^2)
  cells <- rbind(expand.grid(n = c(200L, 1000L), lam = c(1e4, 1e5, 1e6, 3e6, 2e7, 1e8), del = c(0.1, 0.01)), expand.grid(n = 500L, lam = c(5.6e5, 3e6), del = c(0.1, 0.01)))
  okN <- TRUE; okW <- TRUE; rows <- list()
  for (i in seq_len(nrow(cells))) {
    n <- cells$n[i]; lam <- cells$lam[i]; del <- cells$del[i]; set.seed(500 + i); tt <- seq_len(n) / n; th <- sin(6 * tt); r <- th + 0.2 * rnorm(n)
    z <- rexp(n, 7); a <- 1 / (8 * 0.14 * z); d <- a; cc <- 1.5 * lam^2; gamma <- del / 2; rho <- 0.1 * (mean(d) + cc) / gamma; Dm <- diff(diag(n), differences = 3L)
    ninf <- rep(-Inf, n); pinf <- rep(Inf, n); xi <- rnorm(n)
    unb <- pmala_box_move_sqrt(th, a, r, lam, gamma, d, cc, 2L, rho, 150L, 0, xi, del, ninf, pinf, box_ctrl_e30)$p
    up <- pinf; mid <- seq(floor(0.3 * n), ceiling(0.7 * n)); up[mid] <- unb[mid] - 0.03
    comp <- quad_comp(th, a, r, d, gamma, up, n); stopifnot(all(comp <= up))
    mvN <- pmala_box_move_sqrt(th, a, r, lam, gamma, d, cc, 2L, rho, 150L, 0, xi, del, ninf, up, box_ctrl_e30)
    mvO <- oldenv$pmala_box_move_sqrt(th, a, r, lam, gamma, d, cc, 2L, rho, 150L, 0, xi, del, ninf, up, box_ctrl_e30)
    stopifnot(mvN$diag_fwd$outer == 1, mvO$diag_fwd$outer == 1)
    fc <- fobj(comp, th, a, r, d, gamma, lam, cc, Dm); GN <- fobj(mvN$p, th, a, r, d, gamma, lam, cc, Dm) - fc; GO <- fobj(mvO$p, th, a, r, d, gamma, lam, cc, Dm) - fc
    eN <- max(abs(mvN$p - comp)); okN <- okN && GN <= 0 && eN <= 0.05; if (lam >= 3e6) okW <- okW && GO > 1e4
    rows[[i]] <- sprintf("    n %4d lambda %.1e delta %.2f | new G %10.3g max|out-comp| %.3g | pre-fix G %10.3g", n, lam, del, GN, eN, GO); cat(rows[[i]], "\n")
  }
  gate("tk1 new kernel: G <= 0 and max|output - competitor| <= 0.05 in every cell", sprintf("%d cells", nrow(cells)), okN, "all cells")
  gate("tk1 WRONG (pre-fix kernel): G > 1e4 in every cell with lambda >= 3e6", sprintf("%d cells", sum(cells$lam >= 3e6)), okW, "all such cells")
  cat("  validation A at n = 500: largest lambda start mu = 1000 -> 1000 * ell_500 =", sprintf("%.3g", 1000 * p4_floor(500, 2L, 1e-4)),
      "< 3e6, so A's starts stay below the failure threshold; A exercises the fix only if a posterior lambda exceeds ~3e6 (pilot posterior medians were ~1e4-1e5).\n")
  finish()
}
if (sec == "tk2") {
  rho_t <- function(u, tau) u * (tau - (u < 0))
  check1 <- function(cfg, wrong) {
    with(cfg, {
      lf <- function(t) vapply(t, function(s) -sum(rho_t(e - s * u, tau)) / sigma - lambda * sum(abs(d + s * w)), 0)
      bp <- sort(unique(c(e[u != 0] / u[u != 0], -d[w != 0] / w[w != 0]))); M <- max(lf(bp))
      f <- function(t) exp(lf(t) - M); edges <- c(-Inf, bp, Inf)
      sL <- lf(bp[1]) - lf(bp[1] - 1); sR <- lf(bp[length(bp)] + 1) - lf(bp[length(bp)])          # tail slopes (log density linear there)
      cutL <- bp[1] - 80 / sL; cutR <- bp[length(bp)] + 80 / (-sR)                               # e^-80 of the tail mass lies beyond
      lim <- function(v) if (v == -Inf) cutL else if (v == Inf) cutR else v
      I <- function(lo, hi) { a <- lim(lo); b <- lim(hi); if (!(b > a)) return(0)                # within a segment lf is linear: keep the part
        la <- lf(a); lb <- lf(b); sl <- abs(lb - la) / (b - a)                                      # within 80 log-units of its higher end
        if (sl * (b - a) > 80) { if (la > lb) b <- a + 80 / sl else a <- b - 80 / sl }
        integrate(f, a, b, rel.tol = 1e-10, abs.tol = 0, subdivisions = 2000L)$value }
      seg <- vapply(seq_len(length(edges) - 1L), function(i) I(edges[i], edges[i + 1L]), 0)
      tot <- sum(seg); cum <- c(0, cumsum(seg)) / tot
      set.seed(seed); t <- line_draw_c(e, u, d, w, tau, sigma, lambda, -Inf, Inf, wrong); nxt <- runif(1)
      set.seed(seed); U <- runif(3)
      k <- findInterval(t, edges, left.open = TRUE); k <- max(1L, min(k, length(seg)))
      Ft <- cum[k] + I(edges[k], t) / tot
      frac <- (Ft - cum[k]) / (cum[k + 1L] - cum[k])
      slope <- (lf(min(t + 1e-9, if (is.finite(edges[k + 1L])) (edges[k + 1L] + t) / 2 else t + 1)) - lf(t)) / 1e-9
      rising <- if (!is.finite(edges[k])) FALSE else if (!is.finite(edges[k + 1L])) TRUE else { mid <- (edges[k] + edges[k + 1L]) / 2; lf(mid + 1e-7 * (edges[k + 1L] - edges[k])) > lf(mid) + 1e-15 }
      flat <- is.finite(edges[k]) && is.finite(edges[k + 1L]) && abs(lf(edges[k + 1L]) - lf(edges[k])) < 1e-12
      target <- if (rising && !flat) 1 - U[2] else U[2]
      err1 <- if (U[1] < cum[k] - 1e-7) cum[k] - U[1] else if (U[1] > cum[k + 1L] + 1e-7) U[1] - cum[k + 1L] else 0
      c(e1 = err1, e2 = abs(frac - target), e3 = as.numeric(nxt != U[3])) }) }
  set.seed(2027); cfgs <- lapply(1:400, function(s) { n <- sample(5:12, 1); k <- sample(0:2, 1); Dm <- diff(diag(n), differences = k + 1L)
    th <- rnorm(n); u <- rnorm(n); u <- u / sqrt(sum(u^2)); y <- th + rnorm(n, 0, .5)
    list(e = y - th, u = u, d = as.numeric(Dm %*% th), w = as.numeric(Dm %*% u), tau = runif(1, .05, .95), sigma = runif(1, .1, 1), lambda = exp(runif(1, log(.1), log(10))), seed = 9000L + s) })
  E <- t(vapply(cfgs, check1, numeric(3), wrong = 0L)); fails <- sum(E[, 1] > 0 | E[, 2] > 1e-6 | E[, 3] > 0)
  gate("tk2 line_core replayed uniforms (400 configurations)", sprintf("failures %d, worst %.2e", fails, max(E[, 1:2])), fails == 0 && max(E[, 1:2]) < 1e-6, "0 failures, worst < 1e-6")
  W <- t(vapply(cfgs[1:100], check1, numeric(3), wrong = 1L)); fw <- sum(W[, 1] > 0 | W[, 2] > 1e-6 | W[, 3] > 0)
  gate("tk2 WRONG (wrong = 1 hook)", sprintf("%d of 100 fail", fw), fw >= 90, ">= 90 of 100 fail")
  finish()
}
if (sec == "tr2") {
  ok1 <- TRUE; ok2 <- TRUE; ctrl1000 <- c(1, 1, 1000, 1e-8, 0)
  for (n in c(500L, 4000L)) for (cc in 10^c(8, 10, 12, 14, 16)) {
    nfb <- 0L; worst <- -Inf; g1 <- TRUE
    for (s in 1:50) {
      set.seed(7000 + s + n); tt <- seq_len(n) / n; th <- sin(6 * tt) + rnorm(n, 0, .02); r <- th + 0.2 * rnorm(n); z <- rexp(n, 7); a <- 1 / (8 * 0.14 * z); d <- a
      lam <- sqrt(2 * cc / 3); gamma <- 0.05; rho <- 0.1 * (mean(d) + cc) / gamma; ninf <- rep(-Inf, n); pinf <- rep(Inf, n); xi <- numeric(n)
      Tu <- pmala_box_move_sqrt(th, a, r, lam, gamma, d, cc, 2L, rho, 150L, 0, xi, 2 * gamma, ninf, pinf, box_ctrl_e30)$p
      up <- pinf; mid <- seq(floor(0.3 * n), ceiling(0.7 * n)); up[mid] <- Tu[mid] - 0.03
      m1 <- pmala_box_move_sqrt(th, a, r, lam, gamma, d, cc, 2L, rho, 150L, 0, xi, 2 * gamma, ninf, up, box_ctrl_e30)
      m2 <- pmala_box_move_sqrt(th, a, r, lam, gamma, d, cc, 2L, rho, 150L, 0, xi, 2 * gamma, ninf, up, ctrl1000)
      F <- function(b) box_objective(b, th, a, r, lam, gamma, d, cc, 2L, ninf, up)
      f1 <- F(m1$p); fc <- F(pmin(Tu, up)); fb <- min(f1, F(m2$p), fc)
      g1 <- g1 && f1 <= fc; worst <- max(worst, f1 - fb); nfb <- nfb + (m1$diag_fwd$outer == 2) }
    ok1 <- ok1 && g1; ok2 <- ok2 && worst <= 1e-2
    cat(sprintf("    n %4d c %.0e | gate1 %s | worst F - F_best %.3g | fallback %d / 50\n", n, cc, g1, worst, nfb)) }
  gate("tr2 gate 1: F(T_B) <= F(clip(T)) in every instance", "", ok1, "all")
  gate("tr2 gate 2: F(T_B) - F_best <= 1e-2", "", ok2, "all")
  finish()
}
stop("unknown section: ", sec)
