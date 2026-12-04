# E31 Lead B: test 15B. The ramp-Pareto soft floor (hyper = "rp") on the MERGED harness sampler, at the RUNTIME alpha = 1, at sampler
# level, against an EXACT accept-reject reference. Test 15 (test_rp, in the sampler file) stays as it is and runs alongside; 15B adds what
# the SF reviews found missing (engineering/E_T21_Proto/SF/ALIGNMENT_REGISTER_SF.md):
#   FG-3 / FS-03 / RP-4  M1 (rough = "m1") with lambda sampled, in the pilot configuration (HQ: OK conditional on this test, PLAN_FINAL 4c);
#   FG-4 / RP-1          a sampler-level ASIS control that MUST fail: ASIS alone moves lambda (Block 3 held, see below), Jacobian dropped;
#   FG-5 / RP-2          no silent skip: every WRONG control is asserted, and its power condition is a stopifnot on the fixture;
#   FS-04 / RP-3         the runtime alpha = 1 at chain level. No importance weights: at alpha = 1 the posterior keeps the prior's
#                        lambda^-2 tail, E[lambda | y] is infinite, and an IS reference has no finite-variance error estimate. The
#                        compared lambda functionals are bounded or light-tailed: E[log lambda] and P(lambda < rho).
# Reference (exact iid draws): lambda ~ g (the normalised prior: below the knee w.p. alpha / (a_n + alpha), lambda = rho U^(1/a_n); above,
# lambda = rho U^(-1/alpha)); the k + 1 free coordinates theta_S = y_S - eps, eps ~ ALD(0, sigma0, tau) (density ∝ exp(-rho_tau / sigma0),
# so the S part of the likelihood is the proposal); d = D theta iid Laplace(lambda) (the prior's lambda^m e^(-lambda ||D theta||_1) up to
# a constant); theta = A^-1 (theta_S, d) with A = [E_S; D] (a fixed linear bijection, constant Jacobian); accept with
# exp(-sum_{i not in S} rho_tau(y_i - theta_i) / sigma0) <= 1. The target is the sampler's z-marginal law at sigma fixed:
# g(lambda) lambda^m e^(-lambda U) exp(-sum_i rho_tau(y_i - theta_i) / sigma0).
# ASIS alone: rp_lambda_draw is replaced, for that run only, by a function that returns the sweep's current lambda (read from the calling
# frame of gibbs_pmala_aug), so Block 3 is the identity and only ASIS (Block 3b) moves lambda. The sampler file is NOT edited; the original
# function is restored on exit and a hook self-check runs first (with ASIS off and the hook on, lambda never moves).
# Part A: n = 4, k = 0 (the test-15(d) fixture class), asis_q "poly", line_q 3 with the line rule c = 1.1. Part B: n = 8, k = 2 (the
# runtime order), the PRODUCTION flags: asis_q "fixed" (here q = 4: the cubic B-spline projector, not the polynomial one), M1, line rule,
# delta adapted in burn-in then frozen, 200 warm sweeps with lambda held, ADMM budget admm_iter.
# Gates: correct runs max |z| < 4 over the theta means and sds, E log lambda and P(lambda < rho); WRONG runs max |z| > 8.
# Loaded after the sampler preamble (needs gibbs_pmala_aug, rp_ramp, rp_lambda_draw, rho_tau, asis_q_grid and the preamble settings).

test_rp_b <- function(part = c("A", "B")) {
  part <- match.arg(part)
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  genv <- environment(gibbs_pmala_aug); rp_draw_orig <- get("rp_lambda_draw", envir = genv)
  bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
  zsf <- function(S, ref) { m1 <- colMeans(S); se1 <- apply(S, 2, bm_se); s1 <- apply(S, 2, sd)
    se_s1 <- apply(S, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
    c(mean = max(abs(m1 - ref$m) / sqrt(se1^2 + ref$se_m^2)), sd = max(abs(s1 - ref$s) / sqrt(se_s1^2 + ref$se_s^2))) }
  zsc <- function(v, mu_se) abs(mean(v) - mu_se[1]) / sqrt(bm_se(v)^2 + mu_se[2]^2)
  zsb <- function(ind, mu_se) abs(mean(ind) - mu_se[1]) / sqrt(bm_se(ind)^2 + mu_se[2]^2 + mu_se[1] * (1 - mu_se[1]) / length(ind))
  ar_ref <- function(gen, need, batch = 1000000L, max_prop = 1e9) {             # accept-reject: iid draws from the target (as test 14, H02)
    out <- list(); nacc <- 0; nprop <- 0
    while (nacc < need) { x <- gen(batch); keep <- log(runif(batch)) < x$logacc
      out[[length(out) + 1L]] <- x$draws[keep, , drop = FALSE]; nacc <- nacc + sum(keep); nprop <- nprop + batch
      if (nprop >= max_prop) stop(sprintf("test 15B: accept-reject acceptance too low (%d of %.0f)", nacc, nprop)) }
    D <- do.call(rbind, out); m <- colMeans(D); C <- D - rep(m, each = nrow(D)); s <- sqrt(colMeans(C^2))
    list(D = D, acc = nacc / nprop, N = nrow(D), m = m, s = s, se_m = s / sqrt(nrow(D)), se_s = sqrt(apply(C^2, 2, var) / nrow(D)) / (2 * s)) }
  sub_ref <- function(ref, j) list(m = ref$m[j], s = ref$s[j], se_m = ref$se_m[j], se_s = ref$se_s[j])
  rprior <- function(N, rho, an, al) { lo <- runif(N) < al / (an + al); u <- runif(N); ifelse(lo, rho * u^(1 / an), rho * u^(-1 / al)) }
  gen_rp <- function(yy, ord, S, sg, tt, rho, an, al) {
    nn <- length(yy); mm <- nn - ord - 1L; nS <- setdiff(seq_len(nn), S)
    A <- rbind(diag(nn)[S, , drop = FALSE], diff(diag(nn), differences = ord + 1L)); stopifnot(nrow(A) == nn, abs(det(A)) > 1e-8); tMi <- t(solve(A))
    function(N) { lam <- rprior(N, rho, an, al)
      TS <- matrix(rep(yy[S], each = N), N) - sg * (matrix(rexp(N * length(S)), N) / tt - matrix(rexp(N * length(S)), N) / (1 - tt))
      Dd <- matrix(rexp(N * mm), N) / lam * ifelse(matrix(runif(N * mm), N) < 0.5, -1, 1)   # row i: iid Laplace(lam[i])
      TH <- cbind(TS, Dd) %*% tMi
      list(draws = cbind(TH, log(lam), as.numeric(lam < rho)),
           logacc = -rowSums(rho_tau(rep(yy[nS], each = N) - TH[, nS, drop = FALSE], tt)) / sg) } }
  hold_draw <- function(m, U, rho, an, alpha, wrong = "none") get("lambda", envir = parent.frame(), inherits = FALSE)   # Block 3 = identity
  rough_orig <- get("rough_step", envir = genv); m1_cnt <- new.env()
  rough_count <- function(...) { r <- rough_orig(...); m1_cnt$calls <- m1_cnt$calls + 1L; m1_cnt$moved <- m1_cnt$moved + (r$s != 0); r }

  fit_rp <- function(fx, rho, asis, rough, wrong = "none", rough_wrong = "none", asis_only = FALSE, Mg = 200000L, seed = 171L) {
    if (asis_only) { assign("rp_lambda_draw", hold_draw, envir = genv); on.exit(assign("rp_lambda_draw", rp_draw_orig, envir = genv), add = TRUE) }
    if (rough == "m1") { m1_cnt$calls <- 0L; m1_cnt$moved <- 0L                 # (Sol 5) count M1 calls and moves; behaviour and RNG unchanged
      assign("rough_step", rough_count, envir = genv); on.exit(assign("rough_step", rough_orig, envir = genv), add = TRUE) }
    nn <- length(fx$y); set.seed(seed)
    gibbs_pmala_aug(fx$y, fx$tau, order = fx$ord, a0 = 1, b0 = 1, a_sigma = .1, b_sigma = .1, gibbs_iter = Mg, gibbs_burn = fx$burn,
      delta_init = delta_init, lambda_init = NULL, adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa,
      delta_bounds = delta_bounds, control = tf_control, metric = "curv", c_fixed = c_metric, rho = admm_rho, iters = fx$iters, mh = TRUE,
      adapt = fx$prod, init = "y", warm = fx$warm, gamma_warm = gamma_warm, prior_scale = "none", cmap = FALSE, kappa = kappa_metric,
      adapt_all = FALSE, K = 1L, asis = asis, tol = admm_tol, asis_q = fx$asis_q, block = 0L, verbose = FALSE, metric_sqrt = TRUE,
      line_q = fx$line_q, line_c = 1.1, hyper = "rp", floor_kappa = rho / (2 * nn^(fx$ord + 0.5)), rp_alpha = 1, sigma_fixed = fx$sg,
      test_rp_wrong = wrong, rough = rough, test_rough_wrong = rough_wrong)
  }

  if (part == "A") {
    set.seed(161); fx <- list(y = cumsum(rnorm(4, 0, 0.5)), ord = 0L, S = 1L, tau = 0.3, sg = 0.4, burn = 5000L, iters = 300L, warm = 0L,
                              asis_q = "poly", line_q = 3L, prod = FALSE)
  } else {
    set.seed(162); fx <- list(y = 2 * (seq_len(8) / 8)^2 + rnorm(8, 0, 0.3), ord = 2L, S = c(1L, 4L, 8L), tau = 0.3, sg = 0.6, burn = 10000L,
                              iters = admm_iter, warm = 200L, asis_q = "fixed", line_q = 4L, prod = TRUE)
    qg <- asis_q_grid(8L, 2L, "fixed"); stopifnot(length(qg) == 1L, qg == 4)   # (Sol 2: the grid is a double)           # the B-spline projector (q = 4 > k + 1), not the polynomial one
  }
  nn <- length(fx$y); mm <- nn - fx$ord - 1L; al <- 1; an <- rp_ramp(nn)
  cat(sprintf("== test 15B part %s (E31 Lead B): hyper \"rp\" at alpha = 1, sigma fixed %.2f, n = %d, k = %d, tau %.2f, a_n = %.4f | asis_q %s, line_q %d (rule c = 1.1), adapt %s, warm %d | exact accept-reject reference ==\n",
              part, fx$sg, nn, fx$ord, fx$tau, an, fx$asis_q, fx$line_q, fx$prod, fx$warm))

  # knee: a fixed grid around the Pareto-only posterior scale (m - alpha) / ||D y||_1; keep the knees where the rho-free weight factor
  # exp((a_n + alpha) log rho) is at least e^3 away from 1 (power of the "weights" control) and P(lambda < rho) is in [0.005, 0.95] (power of
  # the "k+ only" control, and both kernels active); take the one with P(lambda < rho) nearest 0.3. A fixture without power stops the test.
  # (Sol 1, 12-04: the first grid 2^(-3:3) with P in [0.1, 0.6] had no admissible knee. Power is set by the separation instead: "k+ only"
  # puts zero mass below the knee, so with N ~ 2e5 retained draws its z is about sqrt(P N), > 30 already at P = 0.005; "weights" moves the
  # branch odds by e^(+-3) or more. The grid is extended upward, where the ramp holds more of the mass.)
  lam0 <- (mm - al) / sum(abs(diff(fx$y, differences = fx$ord + 1L))); cands <- lam0 * 2^(-3:8)
  cal <- t(vapply(cands, function(rh) { set.seed(163)
    r <- tryCatch(ar_ref(gen_rp(fx$y, fx$ord, fx$S, fx$sg, fx$tau, rh, an, al), need = 20000L, batch = 200000L, max_prop = 2e8), error = function(e) NULL)
    if (is.null(r)) c(rh, NA, NA) else c(rh, r$m[nn + 2L], r$acc) }, numeric(3)))
  for (i in seq_len(nrow(cal))) cat(sprintf("   knee candidate rho = %.5g | (a_n + alpha) log rho = %6.2f | pilot P(lambda < rho) = %.4f | acceptance %.4g\n",
                                            cal[i, 1], (an + al) * log(cal[i, 1]), cal[i, 2], cal[i, 3]))
  ok <- which(abs((an + al) * log(cal[, 1])) >= 3 & !is.na(cal[, 2]) & cal[, 2] >= 0.005 & cal[, 2] <= 0.95)
  if (!length(ok)) stop("test 15B: no knee candidate gives the WRONG controls power (FG-5: no silent skip)")
  rho <- cal[ok[which.min(abs(cal[ok, 2] - 0.3))], 1]
  set.seed(164); ref <- ar_ref(gen_rp(fx$y, fx$ord, fx$S, fx$sg, fx$tau, rho, an, al), need = if (part == "A") 400000L else 200000L)
  pb <- ref$m[nn + 2L]; fac <- (an + al) * log(rho)
  cat(sprintf("   knee rho = %.6g (kappa %.6g) | rho-free weight factor exp(%.2f) | reference: %d iid draws, acceptance %.4g | E log lambda %.5f (se %.5f) | P(lambda < rho) %.5f (se %.5f)\n",
              rho, rho / (2 * nn^(fx$ord + 0.5)), fac, ref$N, ref$acc, ref$m[nn + 1L], ref$se_m[nn + 1L], pb, ref$se_m[nn + 2L]))
  stopifnot(abs(fac) >= 3, pb >= 0.005, pb <= 0.95)                             # FG-5: the WRONG controls below are powered, asserted

  # hook self-check: with ASIS off and Block 3 held, lambda never moves; the original draw is restored afterwards
  fh <- fit_rp(fx, rho, asis = FALSE, rough = "none", asis_only = TRUE, Mg = fx$burn + 50L)
  stopifnot(all(fh$lambda == fh$lambda[1L]), identical(get("rp_lambda_draw", envir = genv), rp_draw_orig))
  cat(sprintf("   hook self-check: Block 3 held, ASIS off: lambda constant at %.6g over %d sweeps; rp_lambda_draw restored\n", fh$lambda[1L], length(fh$lambda)))

  runs <- if (part == "A") list(
    list(lab = "correct: Block 3 + ASIS + M1 (pilot moves)", asis = TRUE,  rough = "m1",   gate = "pass"),
    list(lab = "correct: Block 3 + ASIS, no M1",             asis = TRUE,  rough = "none", gate = "pass"),
    list(lab = "correct: ASIS alone + M1",                   asis = TRUE,  rough = "m1",   asis_only = TRUE, gate = "pass"),
    list(lab = "WRONG asis_jac, ASIS alone",                 asis = TRUE,  rough = "none", asis_only = TRUE, wrong = "asis_jac", gate = "fail"),
    list(lab = "WRONG weights, Block 3 alone",               asis = FALSE, rough = "none", wrong = "weights",   gate = "fail"),
    list(lab = "WRONG plus_only, Block 3 alone",             asis = FALSE, rough = "none", wrong = "plus_only", gate = "fail"),
    list(lab = "WRONG M1 Jacobian (qjac), all moves",        asis = TRUE,  rough = "m1",   rough_wrong = "qjac", gate = "report")
  ) else list(
    list(lab = "correct: production moves (B3+ASIS q4+M1+lines)", asis = TRUE, rough = "m1", gate = "pass"),
    list(lab = "correct: ASIS alone (q 4) + M1",             asis = TRUE,  rough = "m1",   asis_only = TRUE, gate = "pass"),
    list(lab = "WRONG asis_jac, ASIS alone (q 4)",           asis = TRUE,  rough = "m1",   asis_only = TRUE, wrong = "asis_jac", gate = "fail"),
    list(lab = "WRONG plus_only, Block 3 alone",             asis = FALSE, rough = "m1",   wrong = "plus_only", gate = "fail"))
  res <- character()
  for (k in seq_along(runs)) { cs <- runs[[k]]
    fit <- fit_rp(fx, rho, cs$asis, cs$rough, cs$wrong %||% "none", cs$rough_wrong %||% "none", isTRUE(cs$asis_only), seed = 170L + k)
    stopifnot(fit$hyper == "rp", isTRUE(all.equal(fit$rp$rho, rho)), fit$rp$alpha == 1, isTRUE(all.equal(fit$rp$a_n, an)), all(fit$sigma == fx$sg),
              identical(get("rough_step", envir = genv), rough_orig), identical(get("rp_lambda_draw", envir = genv), rp_draw_orig))
    if (cs$rough == "m1") { stopifnot(m1_cnt$calls == 200000L - fx$warm, m1_cnt$moved > 0L)   # M1 ran every post-warm sweep and moved theta
      cat(sprintf("   (%s%d) M1 executed in %d sweeps, moved theta in %d\n", part, k, m1_cnt$calls, m1_cnt$moved)) }
    post <- seq.int(fx$burn + 1L, length(fit$lambda)); L <- fit$lambda[post]
    z <- c(zsf(fit$theta, sub_ref(ref, seq_len(nn))), loglam = zsc(log(L), c(ref$m[nn + 1L], ref$se_m[nn + 1L])),
           below = zsb(as.numeric(L < rho), c(pb, ref$se_m[nn + 2L])))
    verdict <- switch(cs$gate, pass = if (max(z) < 4) "PASS" else "FAIL", fail = if (max(z) > 8) "FAILS AS REQUIRED" else "NO POWER (test fails)",
                      report = "REPORTED, not gated (the exact theta moves attenuate an M1 error)")
    cat(sprintf("   (%s%d) %-50s | acc %.2f | line q %d | max |mean z| %5.2f | max |sd z| %5.2f | E log lambda %.4f vs %.4f (z %6.2f) | P(lambda < rho) %.4f vs %.4f (z %6.2f) | %s\n",
                part, k, cs$lab, fit$acc_post, fit$line_q, z[1], z[2], mean(log(L)), ref$m[nn + 1L], z[3], mean(L < rho), pb, z[4], verdict))
    res[k] <- verdict }
  gated <- vapply(runs, `[[`, "", "gate") != "report"
  if (!all(res[gated] %in% c("PASS", "FAILS AS REQUIRED"))) stop(sprintf("test 15B part %s FAILED: %s", part, paste(which(gated & !(res %in% c("PASS", "FAILS AS REQUIRED"))), collapse = ", ")))
  cat(sprintf("test 15B part %s passed\n", part))
}
test_rp_b_A <- function() test_rp_b("A")
test_rp_b_B <- function() test_rp_b("B")
