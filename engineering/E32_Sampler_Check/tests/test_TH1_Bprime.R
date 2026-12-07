# E32 test T-H1 B' (test helper T2, 2026-12-07; ED ruling 13:0x CT after B-G2 FAILED AS REGISTERED). A NEW test, not an amendment of
# T-H1 part B: B's result (B-G2 FAIL, B-G3 not run) stays in the record. Same setting as T-H1 part B, with a STRONGER reference.
#
# Setting (identical to T-H1 part B): n = 24, k = 2, tau 0.3, sigma learned IG(5, 2), hyper "p2" with a0 = b0 = 1, the SAME data (fixture "B")
#   and the SAME floor ell (from TH1_B_pilot.rds, B-G0 PASS: unfloored median, untruncated P(lambda < ell) 0.499); the tested chain is
#   gibbs_pmala_aug with the spline-cycle ASIS (asis_q c(4, 5, 6), poly FALSE), the hard floor, and line_q 6 + the line rule c = 1.1.
#   The loader, fixture, run_chain (pass-through wiring counters; WRONG 2 wraps asis_step with q_jac = q + 1) and wiring checks are T-H1's own
#   code, evaluated from test_TH1.R (committed, unchanged) between "# ---- load H exactly" and the first "# ====" line. H is not edited.
# Why B failed: its reference (asis FALSE, line_q 0) mixes slowly (ESS log lambda 119 per 7e5 sweeps) and lambda is heavy-tailed (reference
#   E lambda 1023 vs ell 36), so the reference standard errors swamp the WRONG-1 shift.
# Stronger reference (this test): the floored sampler with the POLYNOMIAL ASIS (asis_q "poly": q = k + 1 = 3, D p = 0, the move test 11
#   (b)/(c) validated with the floor) and FIXED line draws (line_q 6, line_c 0: tests 10 and 11(c)), 1.4e6 sweeps. ASIS restores the lambda
#   mixing the no-ASIS reference lacked. It does not use the code path under test (spline projector, D p != 0) or the line rule.
# Statistics: the reviewer's set (E lambda, E log lambda, E sigma, sd lambda, E theta_i at the 6 coordinates round(seq(1, 24, length = 6)))
#   PLUS two BOUNDED lambda functionals, P(lambda < ell) and P(lambda < 2 ell) (as test 15B compares bounded functionals because lambda is
#   heavy-tailed). Note, stated openly: P(lambda < ell) is 0 under the target, so for WRONG 1 it is the reviewer's "min lambda < ell" clause in
#   z form; the max z WITHOUT the two indicators is REPORTED beside every gate so the ED can read it either way.
#   z = |m1 - m2| / sqrt(se1^2 + se2^2), batch means (50 batches; 25 and 100 reported) on both chains; 0 / 0 is z = 0.
#
# PRE-REGISTERED GATES (written before any B' run; same thresholds as T-H1; never loosened; a failure is reported, no further amendment):
#   B'-ref  reference chain: min lambda >= ell (all sweeps) and its wiring checks (every ASIS call polynomial, q = 3, eta_lo = log ell, one per
#           sweep after 200; line draws once per sweep after 200 with 6 directions; floor; prior rate; sigma moves; hooks restored).
#   B'-G1   correct chain vs reference: max z < 4, min lambda >= ell (all sweeps), T-H1 wiring checks all TRUE.
#   B'-G2   WRONG 1 (test_asis_unfloored = TRUE) vs reference: max z > 8.
#   B'-G3   WRONG 2 (asis_step q_jac = q + 1) vs reference: max z > 8.
# Usage (PC only, one R process per PART, <= 30 min):  Rscript --vanilla test_TH1_Bprime.R CODE OUT_DIR PART   (PART: Bp_ref | Bp_ok | Bp_w1 | Bp_w2)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 3L)
code <- normalizePath(args[1], mustWork = TRUE); out <- args[2]; part <- args[3]; stopifnot(part %in% c("Bp_ref", "Bp_ok", "Bp_w1", "Bp_w2"))
here <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))))
th1 <- file.path(here, "test_TH1.R"); src <- readLines(th1)
from <- grep("^# ---- load H exactly", src); to <- grep("^# =====", src)[1L] - 1L; stopifnot(length(from) == 1L, to > from)
eval(parse(text = src[from:to]), envir = globalenv())                            # T-H1's loader, constants and functions (sets t_start)
say("TH1 | %s | test_TH1.R md5 %s (lines %d-%d evaluated)", part, unname(tools::md5sum(th1)), from, to)
ITER_PREF <- 1400000L; ITER_PCH <- 600000L                                       # B' reference; B' chains

Bp <- readRDS(file.path(out, "TH1_B_pilot.rds")); fx <- fixture("B"); n <- fx$n; ell <- Bp$ell
stopifnot(identical(fx$y, Bp$fx$y), isTRUE(Bp$gates[[1]]$pass), ell == p4_floor(n, ORD, Bp$kap))
jj <- unique(as.integer(round(seq(1, n, length.out = 6))))
statsX <- function(fit, iter) { post <- (BURN + 1):iter; L <- fit$lambda[post]
  X <- cbind(lambda = L, loglam = log(L), sigma = fit$sigma[post], fit$theta[, jj], below1 = as.numeric(L < ell), below2 = as.numeric(L < 2 * ell))
  colnames(X)[4:(3 + length(jj))] <- paste0("theta", jj); X }
summ <- function(X) lapply(c(nb25 = 25, nb50 = 50, nb100 = 100), function(nb) {
  s <- lapply(colnames(X), function(k) zstat(X[, k], nb)); names(s) <- colnames(X); s })
zcmp <- function(S1, S2) {                                                       # S = summ() for one nb
  zf <- function(d, se) if (se == 0) (if (d == 0) 0 else Inf) else abs(d) / se
  zm <- vapply(names(S1), function(k) zf(S1[[k]]$m - S2[[k]]$m, sqrt(S1[[k]]$se^2 + S2[[k]]$se^2)), 0)
  c(setNames(zm, paste0("E_", names(S1))), sd_lambda = zf(S1$lambda$s - S2$lambda$s, sqrt(S1$lambda$se_s^2 + S2$lambda$se_s^2))) }

if (part == "Bp_ref") {
  fxr <- fx; fxr$asis_q <- "poly"; fxr$grid <- 3L
  fit <- run_chain(fxr, Bp$kap, ITER_PREF, asis = TRUE, line_q = 6L, line_c = 0, seed = 43201L, lambda_init = LAMMULT * ell)
  chk <- c(asis_calls = fit$cnt$asis == ITER_PREF - WARM, asis_poly = fit$cnt$poly == ITER_PREF - WARM,
           asis_q3 = identical(which(fit$cnt$qtab > 0L), 3L), asis_eta_lo = identical(fit$cnt$etalo, log(ell)),
           line_calls = fit$cnt$line == ITER_PREF - WARM, line_q6 = identical(fit$cnt$lineq, 6L) && fit$line_q == 6L,
           floor = fit$p4_floor == ell, prior_rate = isTRUE(all.equal(fit$prior_rate, fx$b)), sigma_moves = sd(fit$sigma[(BURN + 1):ITER_PREF]) > 0,
           restored = identical(get("asis_step", envir = globalenv()), AS_ORIG) && identical(get("line_sweep_c", envir = globalenv()), LS_ORIG))
  X <- statsX(fit, ITER_PREF); S <- summ(X)
  ess <- if (requireNamespace("coda", quietly = TRUE)) apply(X[, 1:3], 2, function(v) as.numeric(coda::effectiveSize(v))) else NA
  say("TH1 | Bp_ref | reference (floored, ASIS poly q 3, line_q 6 fixed) %d sweeps: acc %.2f | min lambda/ell %.8f | E lambda %.6g (se %.3g) | E log lambda %.5f (se %.3g) | P(lambda < 2 ell) %.4f | E sigma %.5f | ESS %s | checks %s",
      ITER_PREF, fit$acc_post, min(fit$lambda) / ell, S$nb50$lambda$m, S$nb50$lambda$se, S$nb50$loglam$m, S$nb50$loglam$se, S$nb50$below2$m, S$nb50$sigma$m,
      paste(sprintf("%s %.0f", names(ess), ess), collapse = ", "), paste(names(chk), chk, sep = "=", collapse = ","))
  finish(list(ell = ell, S = S, ess = ess, checks = chk, min_lambda = min(fit$lambda), acc_post = fit$acc_post),
         list(gate("B'-ref", "reference chain: min lambda >= ell and its wiring checks", sprintf("min lambda/ell %.8f, checks %d/%d", min(fit$lambda) / ell, sum(chk), length(chk)),
                   min(fit$lambda) >= ell && all(chk))))
}

R <- readRDS(file.path(out, "TH1_Bp_ref.rds")); stopifnot(R$ell == ell, isTRUE(R$gates[[1]]$pass))
wrong <- switch(part, Bp_ok = "none", Bp_w1 = "w1", Bp_w2 = "w2")
fit <- run_chain(fx, Bp$kap, ITER_PCH, wrong = wrong, seed = 43401L, lambda_init = LAMMULT * ell)
chk <- wiring(fit, fx, ITER_PCH, ell, wrong); X <- statsX(fit, ITER_PCH); S <- summ(X); minlam <- min(fit$lambda)
z <- lapply(names(S), function(k) zcmp(S[[k]], R$S[[k]])); names(z) <- names(S); z50 <- z$nb50
noind <- !(names(z50) %in% c("E_below1", "E_below2"))
ess <- if (requireNamespace("coda", quietly = TRUE)) apply(X[, 1:3], 2, function(v) as.numeric(coda::effectiveSize(v))) else NA
say("TH1 | %s | chain (%s) %d sweeps: acc %.2f | line_q burn %d -> %d (lambda~ %.4g) | min lambda/ell %.8f | ESS lambda %.0f log lambda %.0f | checks %s",
    part, wrong, ITER_PCH, fit$acc_post, fit$line_q_burn, fit$line_q, fit$line_lambda_tilde, minlam / ell, ess[["lambda"]], ess[["loglam"]],
    paste(names(chk), chk, sep = "=", collapse = ","))
say("TH1 | %s | E lambda %.6g vs %.6g (z %.2f) | E log lambda %.5f vs %.5f (z %.2f) | E sigma z %.2f | sd lambda z %.2f | P(lambda < ell) %.4f vs %.4f (z %.2f) | P(lambda < 2 ell) %.4f vs %.4f (z %.2f) | max |E theta z| %.2f | max z %.2f (%s) | REPORTED max z without the indicators %.2f | nb 25/100: %.2f/%.2f",
    part, S$nb50$lambda$m, R$S$nb50$lambda$m, z50[["E_lambda"]], S$nb50$loglam$m, R$S$nb50$loglam$m, z50[["E_loglam"]], z50[["E_sigma"]], z50[["sd_lambda"]],
    S$nb50$below1$m, R$S$nb50$below1$m, z50[["E_below1"]], S$nb50$below2$m, R$S$nb50$below2$m, z50[["E_below2"]], max(z50[grep("theta", names(z50))]),
    max(z50), names(which.max(z50)), max(z50[noind]), max(z$nb25), max(z$nb100))
res <- list(wrong = wrong, z = z, z_noind = max(z50[noind]), checks = chk, min_lambda = minlam, ell = ell, ess = ess, acc_post = fit$acc_post,
            line_q = fit$line_q, S50 = S$nb50)
g <- switch(wrong,
  none = gate("B'-G1", "chain correct vs strong reference: max z < 4, min lambda >= ell, wiring checks",
              sprintf("max z %.2f (no indicators %.2f), min lambda/ell %.8f, checks %d/%d", max(z50), max(z50[noind]), minlam / ell, sum(chk), length(chk)),
              max(z50) < 4 && minlam >= ell && all(chk)),
  w1 = gate("B'-G2", "chain WRONG 1 (test_asis_unfloored): max z > 8", sprintf("max z %.2f (no indicators %.2f; min lambda/ell %.4f)", max(z50), max(z50[noind]), minlam / ell), max(z50) > 8),
  w2 = gate("B'-G3", "chain WRONG 2 (q_jac = q + 1): max z > 8", sprintf("max z %.2f (no indicators %.2f)", max(z50), max(z50[noind])), max(z50) > 8))
finish(res, list(g))
