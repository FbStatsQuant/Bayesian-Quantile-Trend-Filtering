# E31 Lead B: test 15C. P6 (hyper = "rp") with sigma LEARNED (E32, Felipe 12-04: a type-1 gap, as P1/P2), on the harness sampler at 6dffccb
# (sha256 0f6cc26d..., md5 a8b888f01fd3f8ac2ff89a15229d663b), in its actual configuration: alpha = 1, the X4 Block 3 draw, ASIS, M1, the
# collapsed line draws, sigma ~ IG(a_sigma, b_sigma) = IG(0.1, 0.1) (the harness value), prior scale "none" (raw lambda).
# The 15B harness (b_test15b.R) with sigma added to the exact accept-reject reference.
#
# TARGET (the sampler's z-marginal law): IG(sigma; a_s, b_s) sigma^-n exp(-sum_i rho_tau(y_i - theta_i) / sigma) g(lambda) lambda^m e^(-lambda U),
#   U = ||D theta||_1, g the ramp-Pareto prior (knee rho, a_n = n log(en), alpha = 1).
# REFERENCE (exact iid draws; written from the target, not from the sampler's helpers): lambda ~ g; sigma ~ IG(a_s + n - |S|, b_s) (it
# absorbs sigma^-(n - |S|) of the observations outside S); theta_S = y_S - eps, eps ~ ALD(0, sigma, tau) (normalised: it carries
# sigma^-|S| and exp(-rho_tau / sigma) of the observations in S); D theta iid Laplace(lambda); theta = A^-1 (theta_S, D theta), A = [E_S; D]
# (constant Jacobian); accept with exp(-sum_{i not in S} rho_tau(y_i - theta_i) / sigma) <= 1. (As P3 test 14(c) and P4 G1 v2 did.)
# The data are on a small scale (noise sd 0.05 at n = 4, 0.015 at n = 8) so that the production prior IG(0.1, 0.1) and the data put sigma
# on the same scale (otherwise the sigma proposal misses the posterior and the acceptance collapses); the kernel is scale-equivariant.
#
# PRE-REGISTERED GATES (written before any run; not changed after results are seen):
#   statistics, from the retained sweeps: the mean and sd of every theta_i and of log sigma (z against the reference, batch-means se of
#   the chain + iid se of the reference), E log lambda, and P(lambda < rho) (with the binomial variance floor of 15B).
#   CORRECT runs (must PASS): max |z| < 4.
#     C1/D1  all production moves: Block 3 (X4) + ASIS + M1 + line draws, sigma learned.
#     C2/D2  ASIS alone (Block 3 held by the 15B test-local hook) + M1, sigma learned.
#   WRONG runs (must FAIL, max |z| > 8), each asserted, none skipped:
#     C3/D3  sigma-lambda COUPLING error: the sigma update (Block 4) uses the current lambda as if the penalty were on the sigma scale,
#            i.e. shape + m and rate + lambda U (the Park-Casella form) while the theta prior is on raw lambda. A test-local wrapper of
#            draw_sigma reads lambda, U and m from the sweep's frame; all other moves exact. Required by the ED head (12-04).
#     C4/D4  ASIS without the Jacobian (test_rp_wrong = "asis_jac"), ASIS alone (Block 3 held). Required.
#     C5/D5  X4 from k+ only (test_rp_wrong = "plus_only"), Block 3 alone (ASIS off): the X4 draw with sigma learned. Power asserted on
#            the fixture: reference P(lambda < rho) >= 0.005.
#   REPORTED, not gated (its power is not guaranteed; listed so nothing is silent):
#     C6     STALE value: the sigma update uses the previous sweep's theta (wrapper keeps it), all other moves exact.
#   Also asserted: the hooks are restored after every run (identical() to the originals); M1 ran in every post-warm sweep and moved theta;
#   sigma was actually learned (it varies, and fit$sigma is not constant); the knee fixture gives the "weights"-type branch odds factor
#   |(a_n + alpha) log rho| >= 3 and P(lambda < rho) in [0.005, 0.95] (else the test stops: no silent loss of power).
# Part C: n = 4, k = 0, asis_q "poly", line_q 3 (rule c = 1.1). Part D: n = 8, k = 2, the PRODUCTION flags (asis_q "fixed" -> the cubic
# B-spline projector q = 4, M1, line rule, delta adapted in burn-in then frozen, 200 warm sweeps with lambda held, ADMM budget admm_iter).
# Loaded after the sampler preamble (needs gibbs_pmala_aug, rp_ramp, rp_lambda_draw, rough_step, draw_sigma, rho_tau, asis_q_grid).

test_rp_c <- function(part = c("C", "D")) {
  part <- match.arg(part)
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  genv <- environment(gibbs_pmala_aug)
  rp_draw_orig <- get("rp_lambda_draw", envir = genv); rough_orig <- get("rough_step", envir = genv); sig_orig <- get("draw_sigma", envir = genv)
  bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
  zsf <- function(S, ref) { m1 <- colMeans(S); se1 <- apply(S, 2, bm_se); s1 <- apply(S, 2, sd)
    se_s1 <- apply(S, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
    c(mean = max(abs(m1 - ref$m) / sqrt(se1^2 + ref$se_m^2)), sd = max(abs(s1 - ref$s) / sqrt(se_s1^2 + ref$se_s^2))) }
  zsc <- function(v, mu_se) abs(mean(v) - mu_se[1]) / sqrt(bm_se(v)^2 + mu_se[2]^2)
  zsb <- function(ind, mu_se) abs(mean(ind) - mu_se[1]) / sqrt(bm_se(ind)^2 + mu_se[2]^2 + mu_se[1] * (1 - mu_se[1]) / length(ind))
  ar_ref <- function(gen, need, batch = 1000000L, max_prop = 1e9) {
    out <- list(); nacc <- 0; nprop <- 0
    while (nacc < need) { x <- gen(batch); keep <- log(runif(batch)) < x$logacc
      out[[length(out) + 1L]] <- x$draws[keep, , drop = FALSE]; nacc <- nacc + sum(keep); nprop <- nprop + batch
      if (nprop >= max_prop) stop(sprintf("test 15C: accept-reject acceptance too low (%d of %.0f)", nacc, nprop)) }
    D <- do.call(rbind, out); m <- colMeans(D); C <- D - rep(m, each = nrow(D)); s <- sqrt(colMeans(C^2))
    list(D = D, acc = nacc / nprop, N = nrow(D), m = m, s = s, se_m = s / sqrt(nrow(D)), se_s = sqrt(apply(C^2, 2, var) / nrow(D)) / (2 * s)) }
  sub_ref <- function(ref, j) list(m = ref$m[j], s = ref$s[j], se_m = ref$se_m[j], se_s = ref$se_s[j])
  rprior <- function(N, rho, an, al) { lo <- runif(N) < al / (an + al); u <- runif(N); ifelse(lo, rho * u^(1 / an), rho * u^(-1 / al)) }
  gen_rp <- function(yy, ord, S, as_, bs_, tt, rho, an, al) {
    nn <- length(yy); mm <- nn - ord - 1L; nS <- setdiff(seq_len(nn), S); nS_ <- length(S)
    A <- rbind(diag(nn)[S, , drop = FALSE], diff(diag(nn), differences = ord + 1L)); stopifnot(nrow(A) == nn, abs(det(A)) > 1e-8); tMi <- t(solve(A))
    function(N) { lam <- rprior(N, rho, an, al); sig <- 1 / rgamma(N, as_ + nn - nS_, bs_)
      TS <- matrix(rep(yy[S], each = N), N) - sig * (matrix(rexp(N * nS_), N) / tt - matrix(rexp(N * nS_), N) / (1 - tt))   # row i: ALD(0, sig[i])
      Dd <- matrix(rexp(N * mm), N) / lam * ifelse(matrix(runif(N * mm), N) < 0.5, -1, 1)
      TH <- cbind(TS, Dd) %*% tMi
      list(draws = cbind(TH, log(lam), as.numeric(lam < rho), log(sig)),
           logacc = -rowSums(rho_tau(rep(yy[nS], each = N) - TH[, nS, drop = FALSE], tt)) / sig) } }
  hold_draw <- function(m, U, rho, an, alpha, wrong = "none") get("lambda", envir = parent.frame(), inherits = FALSE)   # Block 3 = identity
  m1_cnt <- new.env()
  rough_count <- function(...) { r <- rough_orig(...); m1_cnt$calls <- m1_cnt$calls + 1L; m1_cnt$moved <- m1_cnt$moved + (r$s != 0); r }
  sig_coupled <- function(y, theta, z, cst, a_sigma, b_sigma, lambda_SD = 0, m = 0) {          # WRONG C3/D3: sigma update sees lambda
    pf <- parent.frame(); sig_orig(y, theta, z, cst, a_sigma, b_sigma, lambda_SD = get("lambda", envir = pf) * get("SD", envir = pf), m = get("m", envir = pf)) }
  stale <- new.env()
  sig_stale <- function(y, theta, z, cst, a_sigma, b_sigma, lambda_SD = 0, m = 0) {            # WRONG C6: the previous sweep's theta
    th <- if (is.null(stale$theta)) theta else stale$theta; stale$theta <- theta; sig_orig(y, th, z, cst, a_sigma, b_sigma, lambda_SD, m) }

  fit_rp <- function(fx, rho, asis, rough, wrong = "none", asis_only = FALSE, sig_hook = "none", Mg = 200000L, seed = 181L) {
    if (asis_only) { assign("rp_lambda_draw", hold_draw, envir = genv); on.exit(assign("rp_lambda_draw", rp_draw_orig, envir = genv), add = TRUE) }
    if (rough == "m1") { m1_cnt$calls <- 0L; m1_cnt$moved <- 0L
      assign("rough_step", rough_count, envir = genv); on.exit(assign("rough_step", rough_orig, envir = genv), add = TRUE) }
    if (sig_hook != "none") { stale$theta <- NULL
      assign("draw_sigma", switch(sig_hook, coupled = sig_coupled, stale = sig_stale), envir = genv)
      on.exit(assign("draw_sigma", sig_orig, envir = genv), add = TRUE) }
    nn <- length(fx$y); set.seed(seed)
    gibbs_pmala_aug(fx$y, fx$tau, order = fx$ord, a0 = 1, b0 = 1, a_sigma = fx$as, b_sigma = fx$bs, gibbs_iter = Mg, gibbs_burn = fx$burn,
      delta_init = delta_init, lambda_init = NULL, adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa,
      delta_bounds = delta_bounds, control = tf_control, metric = "curv", c_fixed = c_metric, rho = admm_rho, iters = fx$iters, mh = TRUE,
      adapt = fx$prod, init = "y", warm = fx$warm, gamma_warm = gamma_warm, prior_scale = "none", cmap = FALSE, kappa = kappa_metric,
      adapt_all = FALSE, K = 1L, asis = asis, tol = admm_tol, asis_q = fx$asis_q, block = 0L, verbose = FALSE, metric_sqrt = TRUE,
      line_q = fx$line_q, line_c = 1.1, hyper = "rp", floor_kappa = rho / (2 * nn^(fx$ord + 0.5)), rp_alpha = 1, sigma_fixed = NULL,
      test_rp_wrong = wrong, rough = rough)
  }

  if (part == "C") {
    set.seed(191); fx <- list(y = cumsum(rnorm(4, 0, 0.05)), ord = 0L, S = 1L, tau = 0.3, as = 0.1, bs = 0.1, burn = 5000L, iters = 300L,
                              warm = 0L, asis_q = "poly", line_q = 3L, prod = FALSE)
  } else {
    set.seed(192); fx <- list(y = 0.2 * (seq_len(8) / 8)^2 + rnorm(8, 0, 0.015), ord = 2L, S = c(1L, 4L, 8L), tau = 0.3, as = 0.1, bs = 0.1,
                              burn = 10000L, iters = admm_iter, warm = 200L, asis_q = "fixed", line_q = 4L, prod = TRUE)
    qg <- asis_q_grid(8L, 2L, "fixed"); stopifnot(length(qg) == 1L, qg == 4)
  }
  nn <- length(fx$y); mm <- nn - fx$ord - 1L; al <- 1; an <- rp_ramp(nn); jS <- nn + 3L
  cat(sprintf("== test 15C part %s (E31 Lead B, E32): hyper \"rp\", alpha = 1, SIGMA LEARNED ~ IG(%g, %g), n = %d, k = %d, tau %.2f, a_n = %.4f | asis_q %s, line_q %d (rule c = 1.1), adapt %s, warm %d | exact accept-reject reference incl. sigma ==\n",
              part, fx$as, fx$bs, nn, fx$ord, fx$tau, an, fx$asis_q, fx$line_q, fx$prod, fx$warm))
  lam0 <- (mm - al) / sum(abs(diff(fx$y, differences = fx$ord + 1L))); cands <- lam0 * 2^(-3:8)
  cal <- t(vapply(cands, function(rh) { set.seed(193)
    r <- tryCatch(ar_ref(gen_rp(fx$y, fx$ord, fx$S, fx$as, fx$bs, fx$tau, rh, an, al), need = 20000L, batch = 200000L, max_prop = 2e8), error = function(e) NULL)
    if (is.null(r)) c(rh, NA, NA) else c(rh, r$m[nn + 2L], r$acc) }, numeric(3)))
  for (i in seq_len(nrow(cal))) cat(sprintf("   knee candidate rho = %.5g | (a_n + alpha) log rho = %6.2f | pilot P(lambda < rho) = %.4f | acceptance %.4g\n",
                                            cal[i, 1], (an + al) * log(cal[i, 1]), cal[i, 2], cal[i, 3]))
  ok <- which(abs((an + al) * log(cal[, 1])) >= 3 & !is.na(cal[, 2]) & cal[, 2] >= 0.005 & cal[, 2] <= 0.95)
  if (!length(ok)) stop("test 15C: no knee candidate gives the WRONG controls power (no silent skip)")
  rho <- cal[ok[which.min(abs(cal[ok, 2] - 0.3))], 1]
  set.seed(194); ref <- ar_ref(gen_rp(fx$y, fx$ord, fx$S, fx$as, fx$bs, fx$tau, rho, an, al), need = if (part == "C") 400000L else 200000L)
  pb <- ref$m[nn + 2L]
  cat(sprintf("   knee rho = %.6g | factor exp(%.2f) | reference: %d iid draws, acceptance %.4g | E log lambda %.5f (se %.5f) | P(lambda < rho) %.5f (se %.5f) | E log sigma %.5f (se %.5f), sd %.5f\n",
              rho, (an + al) * log(rho), ref$N, ref$acc, ref$m[nn + 1L], ref$se_m[nn + 1L], pb, ref$se_m[nn + 2L], ref$m[jS], ref$se_m[jS], ref$s[jS]))
  stopifnot(abs((an + al) * log(rho)) >= 3, pb >= 0.005, pb <= 0.95)

  runs <- list(
    list(lab = "correct: all moves (B3 X4 + ASIS + M1 + lines)", asis = TRUE,  rough = "m1",   gate = "pass"),
    list(lab = "correct: ASIS alone + M1",                       asis = TRUE,  rough = "m1",   asis_only = TRUE, gate = "pass"),
    list(lab = "WRONG sigma-lambda coupling in Block 4",         asis = TRUE,  rough = "m1",   sig_hook = "coupled", gate = "fail"),
    list(lab = "WRONG asis_jac, ASIS alone",                     asis = TRUE,  rough = "m1",   asis_only = TRUE, wrong = "asis_jac", gate = "fail"),
    list(lab = "WRONG plus_only, Block 3 alone",                 asis = FALSE, rough = "m1",   wrong = "plus_only", gate = "fail"))
  if (part == "C") runs[[6]] <- list(lab = "WRONG stale theta in Block 4", asis = TRUE, rough = "m1", sig_hook = "stale", gate = "report")
  res <- character()
  for (k in seq_along(runs)) { cs <- runs[[k]]
    fit <- tryCatch(fit_rp(fx, rho, cs$asis, cs$rough, cs$wrong %||% "none", isTRUE(cs$asis_only), cs$sig_hook %||% "none", seed = 180L + k),
                    error = function(e) e)
    stopifnot(identical(get("draw_sigma", envir = genv), sig_orig), identical(get("rp_lambda_draw", envir = genv), rp_draw_orig))
    if (inherits(fit, "error")) {                                                # a WRONG kernel that stops the chain is detected; a correct one must not stop
      cat(sprintf("   (%s%d) %-48s | STOPPED: %s\n", part, k, cs$lab, conditionMessage(fit)))
      if (cs$gate != "fail") stop("test 15C: a correct or reported run stopped: ", conditionMessage(fit))
      res[k] <- "FAILS AS REQUIRED"; next }
    stopifnot(fit$hyper == "rp", isTRUE(all.equal(fit$rp$rho, rho)), fit$rp$alpha == 1, isTRUE(all.equal(fit$rp$a_n, an)),
              identical(get("rough_step", envir = genv), rough_orig), identical(get("rp_lambda_draw", envir = genv), rp_draw_orig),
              identical(get("draw_sigma", envir = genv), sig_orig))
    post <- seq.int(fx$burn + 1L, length(fit$lambda)); L <- fit$lambda[post]; Sg <- fit$sigma[post]
    stopifnot(length(unique(Sg)) > 1000L, all(is.finite(Sg)), all(Sg > 0))                     # sigma is learned
    if (cs$rough == "m1") stopifnot(m1_cnt$calls == 200000L - fx$warm, m1_cnt$moved > 0L)
    z <- c(zsf(cbind(fit$theta, log(Sg)), sub_ref(ref, c(seq_len(nn), jS))), loglam = zsc(log(L), c(ref$m[nn + 1L], ref$se_m[nn + 1L])),
           below = zsb(as.numeric(L < rho), c(pb, ref$se_m[nn + 2L])))
    verdict <- switch(cs$gate, pass = if (max(z) < 4) "PASS" else "FAIL", fail = if (max(z) > 8) "FAILS AS REQUIRED" else "NO POWER (test fails)",
                      report = "REPORTED, not gated (pre-registered)")
    cat(sprintf("   (%s%d) %-48s | acc %.2f | q %d | M1 %d/%d | max |mean z| %6.2f | max |sd z| %6.2f (theta, log sigma) | E log sigma %.4f vs %.4f | E log lambda %.4f vs %.4f (z %6.2f) | P(lambda < rho) %.4f vs %.4f (z %6.2f) | sigma guard %d | %s\n",
                part, k, cs$lab, fit$acc_post, fit$line_q, if (cs$rough == "m1") m1_cnt$moved else 0L, if (cs$rough == "m1") m1_cnt$calls else 0L,
                z[1], z[2], mean(log(Sg)), ref$m[jS], mean(log(L)), ref$m[nn + 1L], z[3], mean(L < rho), pb, z[4], sum(fit$sigma_guard), verdict))
    res[k] <- verdict }
  gated <- vapply(runs, `[[`, "", "gate") != "report"
  if (!all(res[gated] %in% c("PASS", "FAILS AS REQUIRED"))) stop(sprintf("test 15C part %s FAILED: runs %s", part, paste(which(gated & !(res %in% c("PASS", "FAILS AS REQUIRED"))), collapse = ", ")))
  cat(sprintf("test 15C part %s passed\n", part))
}
test_rp_c_C <- function() test_rp_c("C")
test_rp_c_D <- function() test_rp_c("D")
