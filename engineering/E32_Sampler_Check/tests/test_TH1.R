# E32 test T-H1 (test helper T2, 2026-12-07): the individual harness sampler H with ALL THREE of
#   (1) P2's HARD floor (hyper "p2", lambda >= ell_n = floor_kappa n^(5/2), floor_kappa set so the floor binds at toy n),
#   (2) the spline-cycle ASIS (q > k + 1: cubic B-spline projectors, poly = FALSE, D p != 0, exponent a0 + q - k - 1, eta >= log ell_n),
#   (3) the line-draw rule (line_c = 1.1: line_q in burn-in, then set once from lambda~ and frozen),
# through gibbs_pmala_aug, with sigma learned. Closes REVIEW_H.md finding H-1 (design T-H1, REVIEW_H.md s5); see PAPER_FACTS_W20.md s4.
# Modelled on H's test 11 (b)/(c) and test 6b, and on engineering/E_T21_Proto/E31_A/fs03s_test.R (exact reference + one-step invariance).
#
# H is FROZEN and is not edited. It is loaded exactly as engineering/E_T21_Harness/harness_run.R loads it (eval up to "# ---- Main" in
# globalenv, setwd to the snapshot's method/individual, load_prox_cpp, H01 marker checked). The CODE snapshot is built by
# engineering/E32_Sampler_Check/tests/rerun/make_h_snapshot.sh (H sha256 0f6cc26d..., H01 kernel sha256 ce4cf22c...). The WRONG 2 control
# and the wiring counters wrap asis_step / line_sweep_c in globalenv (pass-through, RNG unchanged), as test 10(j) and fs03s do; the
# originals are restored on exit and checked.
#
# Usage (PC only):  Rscript --vanilla test_TH1.R CODE OUT_DIR PART
#   PART: time | A_ref | A_ok | A_w1 | A_w2 | B_pilot | B_ref | B_ok | B_w1 | B_w2 | summary
#   Each PART is one R process (each <= 30 min wall). A_* chains read A_ref.rds; B_* read B_pilot.rds; B chains read B_ref.rds.
#
# ---- Design ------------------------------------------------------------------------------------------------------------------------
# Common: k = 2, tau = 0.3, sigma LEARNED with IG(AS, BS) = IG(5, 2) (informative, as test 11(c): the toy data barely identify sigma),
#   hyper "p2" with a0 = b0 = 1 (rate b = b0 n^-3), prior_scale "none", init "data", warm 200 (lambda held), burn 10,000 (delta adapted,
#   then frozen; adapt_all FALSE), metric "curv" + square-root kernel, K = 1, ADMM admm_iter, sigma guard in burn-in (production).
#   lambda start 10 ell (the harness chain-1 multiplier).
# Part A (exact reference). n = 8, asis_q "fixed" (clamped to q = 4: cubic B-splines, poly = FALSE, D p != 0), line_q 4 + rule c = 1.1.
#   Target (z integrated out): IG(sigma; AS, BS) prod_i [tau(1-tau)/sigma] e^(-rho_tau(y_i - theta_i)/sigma)
#                              * lambda^(a0 + m - 1) e^(-(b + U) lambda) 1{lambda >= ell},  U = ||D theta||_1, m = n - 3.
#   EXACT reference by accept-reject (15B part B construction with sigma learned as test 14(c)): S = {1, 4, 8} (k + 1 free coordinates);
#   sigma ~ IG(AS + n - |S|, BS); lambda ~ Gamma(a0, b) truncated to [ell, Inf) (untruncated for the unfloored law); theta_S = y_S - eps,
#   eps iid ALD(0, sigma, tau); d = D theta iid Laplace(lambda); theta = A^-1 (theta_S, d), A = [E_S; D]; accept w.p.
#   exp(-sum_{i not in S} rho_tau(y_i - theta_i) / sigma) <= 1. Iid draws of (theta, lambda, sigma).
#   Floor: ell = the median of lambda under the UNFLOORED law (same prior, no floor), from the Rao-Blackwell CDF
#   mean pgamma(ell, a0 + m, b + U) over unfloored accept-reject draws (calibration batch); floor_kappa = ell / n^(5/2); the sampler's own
#   p4_floor(n, 2, floor_kappa) is then used everywhere (reference, gates). Binding is measured on an INDEPENDENT unfloored batch.
#   (1) ONE-STEP: on N1 exact floored states, z ~ z | theta, sigma (draw_z), one H asis_step with H's spline projector (q = 4), eta_lo =
#       log ell, prior term at rate b; paired z = |mean d| / (sd d / sqrt(N1)) for theta_i, (theta_i - mu_i)^2 (held-out centring), lambda,
#       log lambda, U, log U. Variants: correct; WRONG 1 eta_lo = -Inf (unfloored); WRONG 2 q_jac = q + 1 (H's asis_step test hook).
#   (2) CHAIN: gibbs_pmala_aug in the configuration above vs the reference: E theta_i, sd theta_i, E lambda, E log lambda, E sigma
#       (batch means, 50 batches; 25 and 100 reported), min lambda. Variants: correct; WRONG 1 test_asis_unfloored = TRUE (H's hook);
#       WRONG 2 asis_step wrapped to pass q_jac = attr(P, "q") + 1.
# Part B (the cycle). n = 24, asis_q c(4, 5, 6) (all survive the clamp at n/4 = 6; q = 5, 6 are B-splines with interior knots), line_q 6 +
#   rule c = 1.1. Floor at the unfloored posterior median: from an unfloored production-configuration chain (floor_kappa = 0, the
#   FS-03/15B-tested configuration), RB median from its first half, binding measured on its second half.
#   Reference: the same sampler with asis = FALSE and line_q = 0 (line_c = 0), a longer run (parts covered by tests 10 and 11).
#   Chain stats: E lambda, E log lambda, E sigma, sd lambda, E theta_i at 6 coordinates; z with batch-means se on both chains.
#   Reported only (not gated): one-step ASIS per q in {4, 5, 6} from thinned reference-chain states (approximately exact states).
#
# ---- PRE-REGISTERED GATES (fixed before any run; never loosened; no amendment after a failure without the ED's OK) ------------------
#   A-G0  binding:   untruncated (unfloored-law) P(lambda < ell) on the independent batch >= 0.2.
#   A-G1  one-step correct:   max z < 4 and min lambda' >= ell.
#   A-G2  one-step WRONG 1 (ASIS unfloored):   max z > 8.
#   A-G3  one-step WRONG 2 (Jacobian exponent q + 1):   max z > 8.
#   A-G4  chain correct:   max z < 4, min lambda >= ell (all sweeps), and the wiring checks (below) all TRUE.
#   A-G5  chain WRONG 1 (test_asis_unfloored):   max z > 8   (min lambda < ell reported).
#   A-G6  chain WRONG 2 (q_jac = q + 1):   max z > 8.
#   B-G0  binding:   untruncated P(lambda < ell) on the second half of the unfloored pilot >= 0.2.
#   B-G1  chain correct vs reference:   max z < 4, min lambda >= ell (both chains, all sweeps), wiring checks all TRUE.
#   B-G2  chain WRONG 1:   max z > 8.          B-G3  chain WRONG 2:   max z > 8.
#   Wiring checks (correct and WRONG chains): asis_step called once per sweep after sweep 200, every call with a spline projector
#   (poly FALSE) whose q is in the grid (each grid q used), eta_lo = log ell (-Inf for WRONG 1); line_sweep_c called once per sweep after
#   sweep 200 with ncol(U) = line_q (burn-in) and = fit$line_q afterwards; fit$line_q = line_q_rule(n, 2, fit$line_lambda_tilde, 1.1);
#   fit$p4_floor = ell; fit$prior_rate = b0 n^-3; sigma moves; asis_step and line_sweep_c restored after the run.
#   The PART exits 0 iff its gates pass (time / B_pilot / B_ref gate only their own items: B_pilot B-G0; B_ref its min lambda >= ell).
# Run lengths were fixed from the PART "time" run (short, ungated) before any gated run; they are the constants below. PC timing
#   (shared, loaded PC, 12-07): A production 2.3 ms/sweep, B production 4.0 ms/sweep, B reference 1.7 ms/sweep, A unfloored accept-reject
#   acceptance 0.0021. The 30-min cap per process sets N_CAL 5e4, N_REF 2e5, B reference 8e5 and B chains 3.5e5 (reviewer: 4e5-8e5).
#   Amended before any Part B run (12:15 CT; no gate changed): A_ok took 1085 s vs 924 s estimated (PC load +17%), so the B lengths are cut
#   to stay inside the 30-min cap: B reference 7e5, B chains 3e5.
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 3L)
code <- normalizePath(args[1], mustWork = TRUE); out <- args[2]; part <- args[3]
PARTS <- c("time", "A_ref", "A_ok", "A_w1", "A_w2", "B_pilot", "B_ref", "B_ok", "B_w1", "B_w2", "summary")
stopifnot(part %in% PARTS); dir.create(out, showWarnings = FALSE, recursive = TRUE)

if (part == "summary") {                                                         # gate table from the saved PART results (no sampler)
  rows <- list()
  for (p in setdiff(PARTS, c("time", "summary"))) { f <- file.path(out, paste0("TH1_", p, ".rds")); if (!file.exists(f)) next
    r <- readRDS(f); for (g in r$gates) rows[[length(rows) + 1L]] <- data.frame(part = p, gate = g$id, rule = g$rule, value = g$value,
                                                                                 result = if (g$pass) "PASS" else "FAIL", secs = round(r$seconds)) }
  tab <- do.call(rbind, rows); print(tab, row.names = FALSE)
  write.csv(tab, file.path(out, "TH1_gates.csv"), row.names = FALSE)
  quit(save = "no", status = if (all(tab$result == "PASS")) 0L else 1L)
}

# ---- load H exactly as harness_run.R does -------------------------------------------------------------------------------------------
sdir <- file.path(code, "method", "individual"); sfile <- file.path(sdir, "Individual_Sampler_PMALA_Augmented_h.R")
kfile <- file.path(sdir, "prox_admm_metric.cpp")
lines <- readLines(sfile); main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); load_prox_cpp(kfile); setwd(old)
stopifnot(any(grepl("E-T21 H01", readLines(kfile), fixed = TRUE)), identical(eval(formals(gibbs_pmala_aug)$order), 2L),
          exists("line_sweep_c"), exists("pmala_move_sqrt"))
AS_ORIG <- asis_step; LS_ORIG <- line_sweep_c                                     # originals (the wrappers are checked restored)
sampler_md5 <- unname(tools::md5sum(sfile)); kernel_md5 <- unname(tools::md5sum(kfile))
stopifnot(sampler_md5 == "a8b888f01fd3f8ac2ff89a15229d663b", kernel_md5 == "408cf0b54d59ab3a0e13da8daf0cf465")   # the reviewed files
RNGkind("Mersenne-Twister", "Inversion", "Rejection"); t_start <- proc.time()[["elapsed"]]
say <- function(...) { cat(sprintf(...), "\n", sep = ""); flush.console() }
say("TH1 | %s | host %s | %s | sampler md5 %s | kernel md5 %s", part, Sys.info()[["nodename"]], R.version.string, sampler_md5, kernel_md5)

# ---- constants (set AFTER sourcing H: its settings block assigns n, tau, a0, b0 ... in globalenv) -----------------------------------
ORD <- 2L; TAU <- 0.3; AS <- 5; BS <- 2; A0 <- 1; B0 <- 1; WARM <- 200L; BURN <- 10000L; LAMMULT <- 10
N_CAL <- 50000L; N_REF <- 200000L; N1 <- 100000L                                  # Part A: calibration batches, reference, one-step states
ITER_A <- 400000L                                                                 # Part A chains
ITER_BP <- 100000L; ITER_BREF <- 700000L; ITER_B <- 300000L; THIN_B1 <- 20L       # Part B: pilot, reference, chains; one-step thinning
ITER_TIME <- 12000L                                                               # PART time
bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
zstat <- function(x, nb = 50) list(m = mean(x), se = bm_se(x, nb), s = sd(x), se_s = bm_se((x - mean(x))^2, nb) / (2 * sd(x)))
pz <- function(f0, f1) { d <- f1 - f0; if (sd(d) == 0) return(if (mean(d) == 0) 0 else Inf); abs(mean(d)) / (sd(d) / sqrt(length(d))) }
gate <- function(id, rule, value, pass) list(id = id, rule = rule, value = value, pass = isTRUE(pass))

fixture <- function(P) {                                                          # data are fixed per part (any fixed y serves)
  if (P == "A") { set.seed(41001L); n <- 8L; y <- 1.5 * sin(2 * pi * seq_len(n) / n) + rnorm(n, 0, 0.3); qg <- "fixed"; lq <- 4L }
  else          { set.seed(42001L); n <- 24L; y <- 1.5 * sin(2 * pi * seq_len(n) / n) + rnorm(n, 0, 0.3); qg <- c(4, 5, 6); lq <- 6L }
  m <- n - ORD - 1L; b <- B0 * n^(-(ORD + 1)); grid <- asis_q_grid(n, ORD, qg)
  if (P == "A") stopifnot(identical(as.integer(grid), 4L)) else stopifnot(identical(as.integer(grid), 4:6))
  Ps <- lapply(grid, function(q) asis_projector(n, q, ORD)); stopifnot(!any(vapply(Ps, function(p) isTRUE(attr(p, "poly")), TRUE)))
  Dm <- diff(diag(n), differences = ORD + 1L)
  list(P = P, n = n, m = m, y = y, b = b, asis_q = qg, grid = as.integer(grid), Ps = Ps, line_q = lq, Dm = Dm,
       Ufun = function(G) rowSums(abs(G %*% t(Dm)))) }

# ---- the sampler, with pass-through wiring counters (WRONG 2: q_jac = q + 1) --------------------------------------------------------
run_chain <- function(fx, kap, iter, asis = TRUE, line_q = fx$line_q, line_c = 1.1, wrong = "none", seed, lambda_init) {
  as0 <- asis_step; ls0 <- line_sweep_c; cnt <- new.env()
  cnt$asis <- 0L; cnt$qtab <- integer(64); cnt$qfirst <- integer(0); cnt$poly <- 0L; cnt$etalo <- numeric(0); cnt$line <- 0L; cnt$lineq <- integer(0)
  on.exit({ assign("asis_step", as0, envir = globalenv()); assign("line_sweep_c", ls0, envir = globalenv()) }, add = TRUE)
  assign("asis_step", function(theta, lambda, a, r, a0, b0, P, order, ...) {
    cnt$asis <- cnt$asis + 1L; q <- attr(P, "q"); cnt$qtab[q] <- cnt$qtab[q] + 1L; if (length(cnt$qfirst) < 6L) cnt$qfirst <- c(cnt$qfirst, q)
    cnt$poly <- cnt$poly + isTRUE(attr(P, "poly")); el <- list(...)$eta_lo; cnt$etalo <- unique(c(cnt$etalo, if (is.null(el)) NA else el))
    as0(theta, lambda, a, r, a0, b0, P, order, ..., q_jac = attr(P, "q") + (wrong == "w2")) }, envir = globalenv())
  assign("line_sweep_c", function(theta, y, tau, sigma, lambda, order, U, W) {
    cnt$line <- cnt$line + 1L; cnt$lineq <- unique(c(cnt$lineq, ncol(U))); ls0(theta, y, tau, sigma, lambda, order, U, W) }, envir = globalenv())
  set.seed(seed)
  fit <- gibbs_pmala_aug(fx$y, TAU, order = ORD, a0 = A0, b0 = B0, a_sigma = AS, b_sigma = BS, gibbs_iter = iter, gibbs_burn = BURN,
    delta_init = delta_init, lambda_init = lambda_init, adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa,
    delta_bounds = delta_bounds, control = tf_control, metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter, mh = mh_correct,
    adapt = TRUE, init = "data", warm = WARM, gamma_warm = gamma_warm, prior_scale = "none", cmap = FALSE, kappa = kappa_metric,
    adapt_all = FALSE, K = K_theta, asis = asis, tol = admm_tol, asis_q = fx$asis_q, block = 0L, block_mode = block_mode, verbose = FALSE,
    metric_sqrt = TRUE, line_q = line_q, line_c = line_c, sigma_fixed = NULL, rough = "none", hyper = "p2", floor_kappa = kap,
    test_asis_unfloored = (wrong == "w1"))
  fit$cnt <- as.list(cnt); fit
}
wiring <- function(fit, fx, iter, ell, wrong, asis = TRUE, line = TRUE) {
  c(asis_calls   = if (asis) fit$cnt$asis == iter - WARM else fit$cnt$asis == 0L,
    asis_spline  = fit$cnt$poly == 0L,
    asis_q_cycle = if (asis) setequal(which(fit$cnt$qtab > 0L), fx$grid) && max(fit$cnt$qtab) - min(fit$cnt$qtab[fx$grid]) <= 1L &&
                     identical(fit$cnt$qfirst[seq_along(fx$grid)], fx$grid[((WARM + seq_along(fx$grid) - 1L) %% length(fx$grid)) + 1L]) else TRUE,
    asis_eta_lo  = if (asis) identical(fit$cnt$etalo, if (wrong == "w1") -Inf else log(ell)) else TRUE,
    line_calls   = if (line) fit$cnt$line == iter - WARM else fit$cnt$line == 0L,
    line_q_rule  = if (line) fit$line_q == line_q_rule(fx$n, ORD, fit$line_lambda_tilde, 1.1) && setequal(fit$cnt$lineq, unique(c(fx$line_q, fit$line_q))) else TRUE,
    floor        = isTRUE(all.equal(fit$p4_floor, ell, tolerance = 0)) && fit$p4_floor == ell,
    prior_rate   = isTRUE(all.equal(fit$prior_rate, fx$b)),
    sigma_moves  = sd(fit$sigma[(BURN + 1):iter]) > 0,
    restored     = identical(get("asis_step", envir = globalenv()), AS_ORIG) && identical(get("line_sweep_c", envir = globalenv()), LS_ORIG)) }
# (asis_q_cycle: the projector index is (it - 1) %% length(grid) + 1 and the first ASIS sweep is it = WARM + 1)

# ---- Part A: accept-reject generator ----------------------------------------------------------------------------------------------
genA <- function(fx, ell, S = c(1L, 4L, 8L)) {
  n <- fx$n; m <- fx$m; y <- fx$y; nS <- setdiff(seq_len(n), S); Am <- rbind(diag(n)[S, , drop = FALSE], fx$Dm)
  stopifnot(nrow(Am) == n, abs(det(Am)) > 1e-8); tMi <- t(solve(Am)); lp0 <- pgamma(ell, A0, fx$b, lower.tail = FALSE, log.p = TRUE)
  function(N) {
    sig <- 1 / rgamma(N, AS + n - length(S), BS)
    lam <- if (ell > 0) qgamma(lp0 + log(runif(N)), A0, fx$b, lower.tail = FALSE, log.p = TRUE) else rgamma(N, A0, fx$b)
    TS <- matrix(rep(y[S], each = N), N) - sig * (matrix(rexp(N * length(S)), N) / TAU - matrix(rexp(N * length(S)), N) / (1 - TAU))
    Dd <- matrix(rexp(N * m), N) / lam * ifelse(matrix(runif(N * m), N) < 0.5, -1, 1)
    TH <- cbind(TS, Dd) %*% tMi; colnames(TH) <- paste0("theta", seq_len(n))
    list(draws = cbind(TH, lambda = lam, loglam = log(lam), sigma = sig, U = fx$Ufun(TH)),
         logacc = -rowSums(rho_tau(matrix(rep(y[nS], each = N), N) - TH[, nS, drop = FALSE], TAU)) / sig) } }
ar <- function(gen, need, batch = 1000000L, max_prop = 2e9) {
  out_ <- list(); nacc <- 0; nprop <- 0
  while (nacc < need) { x <- gen(batch); keep <- log(runif(batch)) < x$logacc
    out_[[length(out_) + 1L]] <- x$draws[keep, , drop = FALSE]; nacc <- nacc + sum(keep); nprop <- nprop + batch
    if (nprop >= max_prop) stop(sprintf("TH1: accept-reject acceptance too low (%d of %.0f)", nacc, nprop)) }
  D <- do.call(rbind, out_)[seq_len(need), , drop = FALSE]; list(D = D, acc = nacc / nprop) }

finish <- function(res, gates) {
  res$gates <- gates; res$seconds <- proc.time()[["elapsed"]] - t_start; res$sampler_md5 <- sampler_md5; res$kernel_md5 <- kernel_md5
  res$host <- Sys.info()[["nodename"]]; saveRDS(res, file.path(out, paste0("TH1_", part, ".rds")))
  for (g in gates) say("TH1 | %s | GATE %-6s %s | %s | value %s", part, g$id, if (g$pass) "PASS" else "FAIL", g$rule, g$value)
  ok <- all(vapply(gates, `[[`, TRUE, "pass")); say("TH1 | %s | %s | %.0f s", part, if (ok) "ALL GATES PASS" else "GATE FAILURE", res$seconds)
  quit(save = "no", status = if (ok) 0L else 1L) }

# =========================================================================================================================================
if (part == "time") {                                                             # ungated: seconds per sweep for the run-length choice
  for (P in c("A", "B")) { fx <- fixture(P); kap <- 1e3 / fx$n^2.5
    for (cfg in list(list(lab = "production", asis = TRUE, lq = fx$line_q, lc = 1.1), list(lab = "reference", asis = FALSE, lq = 0L, lc = 0))) {
      t0 <- proc.time()[["elapsed"]]; fit <- run_chain(fx, kap, ITER_TIME, cfg$asis, cfg$lq, cfg$lc, seed = 1L, lambda_init = 10 * kap * fx$n^2.5)
      say("TH1 | time | part %s n %d | %-10s | %d sweeps (burn %d) | %.2f ms/sweep | line_q %d | lambda med %.4g", P, fx$n, cfg$lab, ITER_TIME, BURN,
          1e3 * (proc.time()[["elapsed"]] - t0) / ITER_TIME, fit$line_q, median(fit$lambda)) } }
  t0 <- proc.time()[["elapsed"]]; fx <- fixture("A"); x <- ar(genA(fx, 0), 2000L, batch = 200000L)
  say("TH1 | time | A unfloored accept-reject acceptance %.4g | %.1f s for 2000 draws", x$acc, proc.time()[["elapsed"]] - t0)
  quit(save = "no", status = 0L)
}

if (part == "A_ref") {
  fx <- fixture("A"); P4 <- fx$Ps[[1]]; n <- fx$n; m <- fx$m; cst <- ald_const(TAU)
  set.seed(41101L); cal <- ar(genA(fx, 0), N_CAL)                                 # unfloored law: calibration batch
  Fcal <- function(l, U) mean(pgamma(l, A0 + m, fx$b + U))
  ell0 <- exp(uniroot(function(le) Fcal(exp(le), cal$D[, "U"]) - 0.5, c(log(1e-8), log(1e10)), tol = 1e-12)$root)
  kap <- ell0 / n^(ORD + 0.5); ell <- p4_floor(n, ORD, kap)                         # the sampler's own floor value
  set.seed(41102L); ind <- ar(genA(fx, 0), N_CAL)                                 # unfloored law: independent batch (binding gate)
  p_bind <- Fcal(ell, ind$D[, "U"]); p_bind_emp <- mean(ind$D[, "lambda"] < ell)
  say("TH1 | A_ref | n %d k %d m %d tau %.2f | y %s | P2 rate b = %.6g | unfloored acceptance %.4g | ell = %.6g (kappa %.6g) | untruncated P(lambda < ell): RB %.4f, empirical %.4f (independent batch)",
      n, ORD, m, TAU, paste(sprintf("%.3f", fx$y), collapse = " "), fx$b, cal$acc, ell, kap, p_bind, p_bind_emp)
  set.seed(41103L); R <- ar(genA(fx, ell), N_REF); D <- R$D                       # floored law: the exact reference
  stopifnot(min(D[, "lambda"]) >= ell)
  mu <- colMeans(D); C <- D - rep(mu, each = nrow(D)); s <- sqrt(colMeans(C^2))
  ref <- list(N = nrow(D), acc = R$acc, m = mu, s = s, se_m = s / sqrt(nrow(D)), se_s = sqrt(apply(C^2, 2, var) / nrow(D)) / (2 * s))
  rb <- c(lambda = mean(D[, "lambda"]), lambda_RB = mean(pgamma(ell, A0 + m + 1, fx$b + D[, "U"], lower.tail = FALSE) /
                                                           pgamma(ell, A0 + m, fx$b + D[, "U"], lower.tail = FALSE) * (A0 + m) / (fx$b + D[, "U"])))
  say("TH1 | A_ref | floored reference: %d iid draws, acceptance %.4g | E lambda %.6g (se %.2g; RB %.6g) | E log lambda %.5f | E sigma %.5f (se %.2g) | at-floor share (< 1.01 ell) %.4f",
      ref$N, ref$acc, mu[["lambda"]], ref$se_m[["lambda"]], rb[["lambda_RB"]], mu[["loglam"]], mu[["sigma"]], ref$se_m[["sigma"]], mean(D[, "lambda"] < 1.01 * ell))
  # (1) one-step ASIS on exact states
  ix <- seq_len(N1); Th0 <- D[ix, 1:n]; L0 <- D[ix, "lambda"]; S0 <- D[ix, "sigma"]; mu_hold <- colMeans(D[-ix, 1:n])
  one <- list()
  for (v in c("correct", "w1", "w2")) {
    set.seed(41201L); Th1 <- Th0; L1 <- numeric(N1); n_clamp <- 0L
    for (i in ix) { th <- Th0[i, ]; zz <- draw_z(fx$y - th, TAU, S0[i]); n_clamp <- n_clamp + sum(zz <= 1e-8 | zz >= 1e4)
      a_ <- 1 / (cst$t2 * S0[i] * zz); r_ <- fx$y - cst$psi * zz
      o <- asis_step(th, L0[i], a_, r_, A0, fx$b, P4, ORD, eta_lo = if (v == "w1") -Inf else log(ell), q_jac = attr(P4, "q") + (v == "w2"))
      Th1[i, ] <- o$theta; L1[i] <- o$lambda }
    U0 <- fx$Ufun(Th0); U1 <- fx$Ufun(Th1)
    z <- c(setNames(vapply(1:n, function(j) pz(Th0[, j], Th1[, j]), 0), paste0("mean_theta", 1:n)),
           setNames(vapply(1:n, function(j) pz((Th0[, j] - mu_hold[j])^2, (Th1[, j] - mu_hold[j])^2), 0), paste0("sq_theta", 1:n)),
           lambda = pz(L0, L1), loglam = pz(log(L0), log(L1)), U = pz(U0, U1), logU = pz(log(U0), log(U1)))
    one[[v]] <- list(z = z, maxz = max(z), min_lambda = min(L1), share_below = mean(L1 < ell), moved = mean(L1 != L0), n_clamp = n_clamp,
                     dloglam = mean(log(L1)) - mean(log(L0)))
    say("TH1 | A_ref | one-step ASIS (q = 4 spline, %s) on %d exact states: moved %.3f | E log lambda' - E log lambda %+.4f (z %.2f) | E U'/E U - 1 %+.4f | min lambda'/ell %.6f | share below ell %.4f | max z %.2f (%s) | z clamp hits %d",
        v, N1, one[[v]]$moved, one[[v]]$dloglam, z[["loglam"]], mean(U1) / mean(U0) - 1, min(L1) / ell, one[[v]]$share_below, max(z), names(which.max(z)), n_clamp) }
  res <- list(fx = fx[c("n", "m", "y", "b", "grid", "line_q")], ell = ell, kap = kap, ell0 = ell0, acc_cal = cal$acc, p_bind = p_bind,
              p_bind_emp = p_bind_emp, ref = ref, rb = rb, one = one)
  finish(res, list(
    gate("A-G0", "untruncated P(lambda < ell) >= 0.2 (independent batch, RB)", sprintf("%.4f", p_bind), p_bind >= 0.2),
    gate("A-G1", "one-step correct: max z < 4 and min lambda' >= ell", sprintf("max z %.2f, min lambda'/ell %.8f", one$correct$maxz, one$correct$min_lambda / ell),
         one$correct$maxz < 4 && one$correct$min_lambda >= ell),
    gate("A-G2", "one-step WRONG 1 (unfloored ASIS): max z > 8", sprintf("max z %.2f (share below ell %.4f)", one$w1$maxz, one$w1$share_below), one$w1$maxz > 8),
    gate("A-G3", "one-step WRONG 2 (q_jac = q + 1): max z > 8", sprintf("max z %.2f", one$w2$maxz), one$w2$maxz > 8)))
}

if (part %in% c("A_ok", "A_w1", "A_w2")) {
  A <- readRDS(file.path(out, "TH1_A_ref.rds")); fx <- fixture("A"); stopifnot(identical(fx$y, A$fx$y)); n <- fx$n; ell <- A$ell; ref <- A$ref
  wrong <- switch(part, A_ok = "none", A_w1 = "w1", A_w2 = "w2")
  fit <- run_chain(fx, A$kap, ITER_A, wrong = wrong, seed = 41301L, lambda_init = LAMMULT * ell)
  chk <- wiring(fit, fx, ITER_A, ell, wrong)
  post <- (BURN + 1):ITER_A; L <- fit$lambda[post]
  X <- cbind(fit$theta, lambda = L, loglam = log(L), sigma = fit$sigma[post]); colnames(X)[1:n] <- paste0("theta", 1:n)
  rk <- c(paste0("theta", 1:n), "lambda", "loglam", "sigma"); rk_ref <- rk
  zz <- function(nb) { zm <- vapply(seq_along(rk), function(j) { s <- zstat(X[, j], nb); abs(s$m - ref$m[[rk_ref[j]]]) / sqrt(s$se^2 + ref$se_m[[rk_ref[j]]]^2) }, 0)
    zs <- vapply(1:n, function(j) { s <- zstat(X[, j], nb); abs(s$s - ref$s[[rk[j]]]) / sqrt(s$se_s^2 + ref$se_s[[rk[j]]]^2) }, 0)
    c(setNames(zm, paste0("E_", rk)), setNames(zs, paste0("sd_", rk[1:n]))) }
  z50 <- zz(50); z25 <- zz(25); z100 <- zz(100); minlam <- min(fit$lambda)
  ess <- if (requireNamespace("coda", quietly = TRUE)) c(lambda = as.numeric(coda::effectiveSize(L)), sigma = as.numeric(coda::effectiveSize(X[, "sigma"]))) else NA
  say("TH1 | %s | chain (%s) %d sweeps: acc %.2f | delta %.3g | line_q burn %d -> %d (lambda~ %.4g) | sigma guard %d | min lambda/ell %.8f (share below ell %.4f) | ESS lambda %.0f sigma %.0f | checks %s",
      part, wrong, ITER_A, fit$acc_post, fit$delta_final, fit$line_q_burn, fit$line_q, fit$line_lambda_tilde, fit$n_sigma_guard, minlam / ell, mean(L < ell),
      ess[1], ess[2], paste(names(chk), chk, sep = "=", collapse = ","))
  say("TH1 | %s | E lambda %.6g vs %.6g (z %.2f) | E log lambda %.5f vs %.5f (z %.2f) | E sigma %.5f vs %.5f (z %.2f) | max |E theta z| %.2f | max |sd theta z| %.2f | max z %.2f (%s) | nb 25/100: %.2f/%.2f",
      part, mean(L), ref$m[["lambda"]], z50[["E_lambda"]], mean(log(L)), ref$m[["loglam"]], z50[["E_loglam"]], mean(X[, "sigma"]), ref$m[["sigma"]], z50[["E_sigma"]],
      max(z50[paste0("E_theta", 1:n)]), max(z50[paste0("sd_theta", 1:n)]), max(z50), names(which.max(z50)), max(z25), max(z100))
  res <- list(wrong = wrong, z50 = z50, z25 = z25, z100 = z100, checks = chk, min_lambda = minlam, ell = ell, share_below = mean(L < ell), ess = ess,
              acc_post = fit$acc_post, delta_final = fit$delta_final, line_q = fit$line_q, line_lambda_tilde = fit$line_lambda_tilde,
              n_sigma_guard = fit$n_sigma_guard, chain_mean = colMeans(X), cnt = fit$cnt[c("asis", "qtab", "qfirst", "poly", "etalo", "line", "lineq")])
  g <- switch(wrong,
    none = gate("A-G4", "chain correct: max z < 4, min lambda >= ell, wiring checks", sprintf("max z %.2f, min lambda/ell %.8f, checks %d/%d", max(z50), minlam / ell, sum(chk), length(chk)),
                max(z50) < 4 && minlam >= ell && all(chk)),
    w1 = gate("A-G5", "chain WRONG 1 (test_asis_unfloored): max z > 8", sprintf("max z %.2f (min lambda/ell %.4f; checks %d/%d)", max(z50), minlam / ell, sum(chk), length(chk)), max(z50) > 8),
    w2 = gate("A-G6", "chain WRONG 2 (q_jac = q + 1): max z > 8", sprintf("max z %.2f (checks %d/%d)", max(z50), sum(chk), length(chk)), max(z50) > 8))
  finish(res, list(g))
}

if (part == "B_pilot") {
  fx <- fixture("B"); n <- fx$n; m <- fx$m
  fit <- run_chain(fx, 0, ITER_BP, seed = 42101L, lambda_init = NULL)             # unfloored (floor_kappa = 0): FS-03/15B configuration
  post <- (BURN + 1):ITER_BP; h1 <- post[seq_len(length(post) %/% 2)]; h2 <- setdiff(post, h1)
  Fh <- function(l, ix) mean(pgamma(l, A0 + m, fx$b + fit$SD[ix]))
  ell0 <- exp(uniroot(function(le) Fh(exp(le), h1) - 0.5, c(log(1e-8), log(1e12)), tol = 1e-12)$root)
  kap <- ell0 / n^(ORD + 0.5); ell <- p4_floor(n, ORD, kap); p_bind <- Fh(ell, h2); p_emp <- mean(fit$lambda[h2] < ell)
  ess <- if (requireNamespace("coda", quietly = TRUE)) as.numeric(coda::effectiveSize(fit$lambda[post])) else NA
  say("TH1 | B_pilot | n %d m %d | P2 rate b %.6g | unfloored chain %d sweeps: acc %.2f, line_q %d, ESS lambda %.0f | median lambda (RB, first half) ell = %.6g (kappa %.6g) | untruncated P(lambda < ell) second half: RB %.4f, empirical %.4f",
      n, m, fx$b, ITER_BP, fit$acc_post, fit$line_q, ess, ell, kap, p_bind, p_emp)
  finish(list(fx = fx[c("n", "m", "y", "b", "grid", "line_q")], ell = ell, kap = kap, ell0 = ell0, p_bind = p_bind, p_emp = p_emp, ess = ess),
         list(gate("B-G0", "untruncated P(lambda < ell) >= 0.2 (second half of the unfloored pilot, RB)", sprintf("%.4f", p_bind), p_bind >= 0.2)))
}

statsB <- function(fit, iter, n) {
  post <- (BURN + 1):iter; L <- fit$lambda[post]; jj <- unique(as.integer(round(seq(1, n, length.out = 6))))
  X <- cbind(lambda = L, loglam = log(L), sigma = fit$sigma[post], fit$theta[, jj]); colnames(X)[-(1:3)] <- paste0("theta", jj)
  list(X = X, jj = jj) }
zB <- function(X1, X2, nb) {
  zm <- vapply(colnames(X1), function(k) { a <- zstat(X1[, k], nb); b <- zstat(X2[, k], nb); abs(a$m - b$m) / sqrt(a$se^2 + b$se^2) }, 0)
  a <- zstat(X1[, "lambda"], nb); b <- zstat(X2[, "lambda"], nb)
  c(setNames(zm, paste0("E_", colnames(X1))), sd_lambda = abs(a$s - b$s) / sqrt(a$se_s^2 + b$se_s^2)) }

if (part == "B_ref") {
  Bp <- readRDS(file.path(out, "TH1_B_pilot.rds")); fx <- fixture("B"); stopifnot(identical(fx$y, Bp$fx$y)); n <- fx$n; ell <- Bp$ell; cst <- ald_const(TAU)
  fit <- run_chain(fx, Bp$kap, ITER_BREF, asis = FALSE, line_q = 0L, line_c = 0, seed = 42201L, lambda_init = LAMMULT * ell)
  chk <- wiring(fit, fx, ITER_BREF, ell, "none", asis = FALSE, line = FALSE)
  sb <- statsB(fit, ITER_BREF, n); X <- sb$X
  ess <- if (requireNamespace("coda", quietly = TRUE)) apply(X, 2, function(v) as.numeric(coda::effectiveSize(v))) else NA
  say("TH1 | B_ref | reference chain (asis FALSE, line_q 0) %d sweeps: acc %.2f | delta %.3g | min lambda/ell %.8f | E lambda %.6g | E log lambda %.5f | E sigma %.5f | ESS %s | checks %s",
      ITER_BREF, fit$acc_post, fit$delta_final, min(fit$lambda) / ell, mean(X[, "lambda"]), mean(X[, "loglam"]), mean(X[, "sigma"]),
      paste(sprintf("%s %.0f", names(ess), ess), collapse = ", "), paste(names(chk), chk, sep = "=", collapse = ","))
  # reported only: one-step ASIS per q from thinned reference states (approximately exact; z ~ z | theta, sigma drawn fresh)
  post <- (BURN + 1):ITER_BREF; ti <- seq(THIN_B1, length(post), by = THIN_B1); one <- list()
  for (jq in seq_along(fx$Ps)) { Pq <- fx$Ps[[jq]]; set.seed(42301L + jq); Th0 <- fit$theta[ti, , drop = FALSE]; Th1 <- Th0
    L0 <- fit$lambda[post][ti]; S0 <- fit$sigma[post][ti]; L1 <- L0
    for (i in seq_along(ti)) { th <- Th0[i, ]; zz <- draw_z(fx$y - th, TAU, S0[i]); a_ <- 1 / (cst$t2 * S0[i] * zz); r_ <- fx$y - cst$psi * zz
      o <- asis_step(th, L0[i], a_, r_, A0, fx$b, Pq, ORD, eta_lo = log(ell)); Th1[i, ] <- o$theta; L1[i] <- o$lambda }
    z <- c(lambda = pz(L0, L1), loglam = pz(log(L0), log(L1)), U = pz(fx$Ufun(Th0), fx$Ufun(Th1)), setNames(vapply(1:n, function(j) pz(Th0[, j], Th1[, j]), 0), paste0("theta", 1:n)))
    one[[jq]] <- list(q = attr(Pq, "q"), z = z, min_lambda = min(L1))
    say("TH1 | B_ref | REPORTED one-step ASIS q = %d (spline, floored) on %d thinned reference states: max z %.2f (%s) | min lambda'/ell %.8f",
        attr(Pq, "q"), length(ti), max(z), names(which.max(z)), min(L1) / ell) }
  finish(list(ell = ell, X = X, ess = ess, checks = chk, min_lambda = min(fit$lambda), acc_post = fit$acc_post, one = one, jj = sb$jj),
         list(gate("B-ref", "reference chain: min lambda >= ell and its wiring checks", sprintf("min lambda/ell %.8f, checks %d/%d", min(fit$lambda) / ell, sum(chk), length(chk)),
                   min(fit$lambda) >= ell && all(chk))))
}

if (part %in% c("B_ok", "B_w1", "B_w2")) {
  Bp <- readRDS(file.path(out, "TH1_B_pilot.rds")); Br <- readRDS(file.path(out, "TH1_B_ref.rds")); fx <- fixture("B"); n <- fx$n; ell <- Bp$ell
  stopifnot(identical(fx$y, Bp$fx$y), Br$ell == ell)
  wrong <- switch(part, B_ok = "none", B_w1 = "w1", B_w2 = "w2")
  fit <- run_chain(fx, Bp$kap, ITER_B, wrong = wrong, seed = 42401L, lambda_init = LAMMULT * ell)
  chk <- wiring(fit, fx, ITER_B, ell, wrong); X <- statsB(fit, ITER_B, n)$X; minlam <- min(fit$lambda)
  z50 <- zB(X, Br$X, 50); z25 <- zB(X, Br$X, 25); z100 <- zB(X, Br$X, 100)
  ess <- if (requireNamespace("coda", quietly = TRUE)) apply(X, 2, function(v) as.numeric(coda::effectiveSize(v))) else NA
  say("TH1 | %s | chain (%s) %d sweeps: acc %.2f | delta %.3g | line_q burn %d -> %d (lambda~ %.4g) | sigma guard %d | min lambda/ell %.8f (share below %.4f) | ESS lambda %.0f | checks %s",
      part, wrong, ITER_B, fit$acc_post, fit$delta_final, fit$line_q_burn, fit$line_q, fit$line_lambda_tilde, fit$n_sigma_guard, minlam / ell,
      mean(X[, "lambda"] < ell), ess[["lambda"]], paste(names(chk), chk, sep = "=", collapse = ","))
  say("TH1 | %s | E lambda %.6g vs ref %.6g (z %.2f) | E log lambda %.5f vs %.5f (z %.2f) | E sigma %.5f vs %.5f (z %.2f) | sd lambda z %.2f | max |E theta z| %.2f | max z %.2f (%s) | nb 25/100: %.2f/%.2f",
      part, mean(X[, "lambda"]), mean(Br$X[, "lambda"]), z50[["E_lambda"]], mean(X[, "loglam"]), mean(Br$X[, "loglam"]), z50[["E_loglam"]],
      mean(X[, "sigma"]), mean(Br$X[, "sigma"]), z50[["E_sigma"]], z50[["sd_lambda"]], max(z50[grep("theta", names(z50))]), max(z50), names(which.max(z50)), max(z25), max(z100))
  res <- list(wrong = wrong, z50 = z50, z25 = z25, z100 = z100, checks = chk, min_lambda = minlam, ell = ell, ess = ess, acc_post = fit$acc_post,
              line_q = fit$line_q, line_lambda_tilde = fit$line_lambda_tilde, chain_mean = colMeans(X), cnt = fit$cnt[c("asis", "qtab", "qfirst", "poly", "etalo", "line", "lineq")])
  g <- switch(wrong,
    none = gate("B-G1", "chain correct vs reference: max z < 4, min lambda >= ell, wiring checks", sprintf("max z %.2f, min lambda/ell %.8f, checks %d/%d", max(z50), minlam / ell, sum(chk), length(chk)),
                max(z50) < 4 && minlam >= ell && all(chk) && Br$min_lambda >= ell),
    w1 = gate("B-G2", "chain WRONG 1 (test_asis_unfloored): max z > 8", sprintf("max z %.2f (min lambda/ell %.4f)", max(z50), minlam / ell), max(z50) > 8),
    w2 = gate("B-G3", "chain WRONG 2 (q_jac = q + 1): max z > 8", sprintf("max z %.2f", max(z50)), max(z50) > 8))
  finish(res, list(g))
}
