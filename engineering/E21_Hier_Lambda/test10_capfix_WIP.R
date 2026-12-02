# WIP, NOT RUN (E-21 stop order 2026-12-02): draft of test 10 for the cap fix; to be moved into Individual_Sampler_PMALA_Augmented.R and called from run_tests().
# E-21 test 10: cap fix (Fable adviser, advisers/fable/PROPOSAL.md): fix U = uncapped metric in square-root form (pmala_move_sqrt,
# metric_sqrt = TRUE), fix L = collapsed exact line draws (line_sweep_c / line_draw_c, line_q > 0).  Ported from the adviser's K1, K3, K5,
# L1, L2, plus (g), the whole branch sampler with both switches on against an exact reference.  Pass: correct variants within 4 batch-means
# standard errors on every checked moment; every wrong control beyond 8.  Self-contained like test_p4().
test_capfix <- function() {
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
  zs <- function(S, m_ex, s_ex, se_m = 0, se_s = 0) { m1 <- colMeans(S); se1 <- apply(S, 2, bm_se); s1 <- apply(S, 2, sd)
    se_s1 <- apply(S, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
    c(mean = max(abs(m1 - m_ex) / sqrt(se1^2 + se_m^2)), sd = max(abs(s1 - s_ex) / sqrt(se_s1^2 + se_s^2))) }
  rald <- function(N, tau, sigma) sigma * (rexp(N) / tau - rexp(N) / (1 - tau))
  is_ref <- function(G, lw) { w <- exp(lw - max(lw)); w <- w / sum(w); m <- colSums(G * w); C <- G - rep(m, each = nrow(G)); v <- colSums(C^2 * w)
    list(m = m, s = sqrt(v), se_m = sqrt(colSums(w^2 * C^2)), se_s = sqrt(colSums(w^2 * (C^2 - rep(v, each = nrow(G)))^2)) / (2 * sqrt(v)), ess = 1 / sum(w^2), w = w) }
  Dmat <- function(n, order) diff(diag(n), differences = order + 1L)
  cat("== test 10: cap fix (square-root metric, collapsed line draws) ==\n")

  # (a) K1: the square-root factor is the Cholesky factor at moderate conditioning
  set.seed(1); n <- 200; a <- rexp(n) * 20 + 0.1; D <- Dmat(n, 2L); P <- diag(a) + 50 * crossprod(D); L <- sqrt_factor_dense(a, 50, 2L)
  e1 <- max(abs(L %*% t(L) - P)) / max(abs(P)); e2 <- max(abs(L - t(chol(P)))) / max(abs(L))
  cat(sprintf("   (a) LL' = P: %.1e, L = chol(P)': %.1e\n", e1, e2)); stopifnot(e1 < 1e-13, e2 < 1e-10)

  # (b) K3: extreme conditioning (c up to 1.5e16): the factor keeps the data part of P on null(D), u'LL'u = u'Au for polynomial u
  set.seed(3); n <- 1000; a <- 1 / (0.8 * pmin(pmax(rexp(n, 0.5)^3, 1e-6), 1e4)); Q <- null_basis(n, 2L); ref <- crossprod(Q, a * Q)
  for (lam in c(1e4, 1e6, 1e8)) { L <- sqrt_factor_dense(a, 3 * lam^2 / 2, 2L); eq <- max(abs(crossprod(t(L) %*% Q) / ref - 1))
    cat(sprintf("   (b) lambda %.0e (c %.1e): null-space block relative error %.1e\n", lam, 3 * lam^2 / 2, eq)); stopifnot(eq < 1e-6) }

  # (c) pmala_move_sqrt = pmala_move where both are accurate (n = 200, lambda = 300, kappa = 3): same T, proposal, Hastings norms
  set.seed(12); n <- 200; ord <- 2L; sg <- 0.3; tt <- 0.5; cst <- ald_const(tt); lam <- 300
  yy <- sin(seq(0, 3, length.out = n)) + rnorm(n, 0, 0.1); zz <- rexp(n, 1 / sg); a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
  M <- metric_dc("curv", a, lam, 0, 3); gam <- 0.05; rho <- 0.1 * (mean(M$d) + M$c) / gam; xi <- rnorm(n); th <- yy
  m1 <- pmala_move(th, a, r, lam, gam, M$d, M$c, ord, rho, 300L, 0, xi, 0.1); m2 <- pmala_move_sqrt(th, a, r, lam, gam, M$d, M$c, ord, rho, 300L, 0, xi, 0.1)
  dd <- c(max(abs(m1$p - m2$p)), max(abs(m1$prop - m2$prop)), abs(m1$q_fwd - m2$q_fwd) / m1$q_fwd, abs(m1$q_rev - m2$q_rev) / m1$q_rev)
  cat(sprintf("   (c) sqrt vs branch kernel: |T| %.1e, |prop| %.1e, rel q_fwd %.1e, rel q_rev %.1e\n", dd[1], dd[2], dd[3], dd[4])); stopifnot(all(dd < 1e-6))

  # (d) K5: uncapped metric where the cap binds (n = 5, k = 2, lambda = 2e4, kappa lambda^2/2 = 6e8), through pmala_step(sqrtm = TRUE).
  #     Reference: theta = Q c + B w (w = D theta); c | w Gaussian, integrated in closed form; w on a 2-d grid.  WRONG: proposal from the
  #     uncapped metric, Hastings norms from the capped one (a ratio that does not belong to the proposal made).
  set.seed(21); n <- 5L; ord <- 2L; lam <- 2e4; sg <- 0.5; tt <- 0.3; cst <- ald_const(tt); kap <- 3; delta <- 1
  yy <- cumsum(rnorm(n, 0, 0.3)); zz <- rexp(n, 1 / sg); a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
  D <- Dmat(n, ord); Q <- qr.Q(qr(outer(seq_len(n) - 3, 0:2, "^"))); B <- t(D) %*% solve(tcrossprod(D))
  Mq <- crossprod(Q, a * Q); Pq <- Q %*% solve(Mq, t(Q * a)); th0 <- as.numeric(Pq %*% r); G <- (diag(n) - Pq) %*% B
  R <- diag(a) - (a * Q) %*% solve(Mq, t(Q * a))
  g1 <- seq(-40, 40, length.out = 1601L) / lam; W <- as.matrix(expand.grid(g1, g1)); E <- rep(r, each = nrow(W)) - W %*% t(B)
  lp <- -lam * rowSums(abs(W)) - rowSums((E %*% R) * E) / 2; wg <- exp(lp - max(lp)); wg <- wg / sum(wg); rm(E)
  Ew <- colSums(W * wg); Cw <- crossprod(W * sqrt(wg)) - tcrossprod(Ew)
  m_ex <- c(th0 + G %*% Ew, lam * Ew); s_ex <- c(sqrt(diag(Q %*% solve(Mq, t(Q)) + G %*% Cw %*% t(G))), lam * sqrt(diag(Cw)))
  for (wrong in c(FALSE, TRUE)) {
    set.seed(31); th <- th0; M5 <- 200000L; S <- matrix(NA_real_, M5, n + 2L); acc <- 0
    for (i in seq_len(M5)) {
      if (!wrong) { st <- pmala_step(th, yy, zz, lam, sg, delta, cst, ord, "curv", 0, iters = 300L, kappa = kap, sqrtm = TRUE); th <- st$theta; acc <- acc + st$accept
      } else {
        cc <- kap * lam^2 / 2; gam <- delta / 2; rho <- 0.1 * (mean(a) + cc) / gam
        mv <- pmala_move_sqrt(th, a, r, lam, gam, a, cc, ord, rho, 300L, 0, rnorm(n), delta); v1 <- mv$prop - mv$p; v2 <- th - mv$pstar
        qf <- sum(a * v1^2) + 1e8 * sum((D %*% v1)^2); qr_ <- sum(a * v2^2) + 1e8 * sum((D %*% v2)^2)
        la <- U_cond(th, a, r, lam, ord) - U_cond(mv$prop, a, r, lam, ord) + (qf - qr_) / (2 * delta)
        if (is.finite(la) && log(runif(1)) < la) { th <- mv$prop; acc <- acc + 1 } }
      S[i, ] <- c(th, lam * (D %*% th)) }
    z <- zs(S[-(1:5000), ], m_ex, s_ex)
    cat(sprintf("   (d) uncapped metric, n = 5, lambda = 2e4: %-7s | acc %.2f | max |mean z| %.2f | max |sd z| %.2f\n", if (wrong) "WRONG" else "correct", acc / M5, z[1], z[2]))
    if (!wrong) stopifnot(max(z) < 4) else stopifnot(max(z) > 8) }

  # (e) L1: line draws alone are a Gibbs sampler on the z-marginal ALD posterior at fixed (lambda, sigma). n = 3, k = 0, lattice reference
  #     (h = 0.04, y on the lattice). WRONG: prior slope drop lambda |w| instead of 2 lambda |w| (the target at lambda / 2).
  nn <- 3; ord <- 0L; tt <- 0.3; sg <- 0.5; lam <- 2; h <- 0.04; yy <- c(0.2, -0.36, 0.84)
  g <- seq(-9, 9, by = h); ng <- length(g); l1 <- function(i) -rho_tau(yy[i] - g, tt) / sg
  lp <- outer(outer(l1(1), l1(2), "+"), l1(3), "+") - lam * (outer(outer(g, g, function(a, b) abs(b - a)), rep(0, ng), "+") +
                                                             outer(rep(0, ng), outer(g, g, function(a, b) abs(b - a)), "+"))
  w <- exp(lp - max(lp)); w <- w / sum(w); mar <- list(apply(w, 1, sum), apply(w, 2, sum), apply(w, 3, sum)); rm(w, lp)
  m_ex <- vapply(mar, function(p) sum(p * g), 0); s_ex <- sqrt(vapply(mar, function(p) sum(p * g^2), 0) - m_ex^2)
  Dm <- Dmat(nn, ord); set.seed(32); Ub <- qr.Q(qr(cbind(1 / sqrt(nn), matrix(rnorm(nn * (nn - 1)), nn)))); Wb <- Dm %*% Ub; Wb[, 1] <- 0
  for (wrong in c(FALSE, TRUE)) {
    set.seed(33); th <- yy; M1 <- 60000L; S <- matrix(NA, M1, nn)
    for (i in seq_len(M1)) {
      if (!wrong) th <- line_sweep_c(th, yy, tt, sg, lam, ord, Ub, Wb) else
        for (k in seq_len(nn)) th <- th + line_draw_c(yy - th, Ub[, k], diff(th), Wb[, k], tt, sg, lam, -Inf, Inf, 1L) * Ub[, k]
      S[i, ] <- th }
    z <- zs(S[-(1:2000), ], m_ex, s_ex)
    cat(sprintf("   (e) line draws alone, n = 3: %-7s | max |mean z| %.2f | max |sd z| %.2f\n", if (wrong) "WRONG" else "correct", z[1], z[2]))
    if (!wrong) stopifnot(max(z) < 4) else stopifnot(max(z) > 8) }

  # (f) L2: one sweep in the sampler's order, P-MALA (uncapped, given z) -> line draws (z integrated out) -> z -> lambda -> ASIS, n = 4,
  #     k = 0, sigma fixed. Reference: importance sampling of the (z, lambda)-marginal. WRONG: z drawn before the line draws, so P-MALA
  #     then conditions on a z that does not match theta.
  set.seed(41); nn <- 4; ord <- 0L; mm <- nn - 1; a0_ <- 1; b0_ <- 0.5; tt <- 0.3; sg <- 0.5; cst <- ald_const(tt); yy <- cumsum(rnorm(nn, 0, 0.6)); Nis <- 4e6
  G <- rep(yy, each = Nis) - matrix(rald(Nis * nn, tt, sg), Nis, nn); SDg <- rowSums(abs(G[, -1] - G[, -nn])); ref <- is_ref(G, -(mm + a0_) * log(b0_ + SDg))
  fl <- (mm + a0_) / (b0_ + SDg); lam_ex <- sum(ref$w * fl); se_lam <- sqrt(sum(ref$w^2 * (fl - lam_ex)^2)); rm(G, SDg, fl)
  Dm <- Dmat(nn, ord); set.seed(43); Ub <- qr.Q(qr(cbind(1 / sqrt(nn), matrix(rnorm(nn * (nn - 1)), nn)))); Wb <- Dm %*% Ub; Wb[, 1] <- 0
  P1 <- asis_projector(nn, ord + 1L, ord); U2 <- Ub[, 1:2]; W2 <- Wb[, 1:2, drop = FALSE]
  for (wrong in c(FALSE, TRUE)) {
    set.seed(42); th <- yy; lam <- 2; zz <- draw_z(yy - th + 0.1, tt, sg); M2 <- 250000L; S <- matrix(NA, M2, nn); L <- numeric(M2)
    for (i in seq_len(M2)) {
      if (!wrong) { th <- pmala_step(th, yy, zz, lam, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3, sqrtm = TRUE)$theta
                    th <- line_sweep_c(th, yy, tt, sg, lam, ord, U2, W2); zz <- draw_z(yy - th, tt, sg)
      } else { zz <- draw_z(yy - th, tt, sg); th <- line_sweep_c(th, yy, tt, sg, lam, ord, U2, W2)
               th <- pmala_step(th, yy, zz, lam, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3, sqrtm = TRUE)$theta }
      a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
      lam <- rgamma(1, a0_ + mm, b0_ + sum(abs(diff(th)))); as_ <- asis_step(th, lam, a, r, a0_, b0_, P1, ord); lam <- as_$lambda; th <- as_$theta
      S[i, ] <- th; L[i] <- lam }
    S1 <- S[-(1:5000), ]; L1 <- L[-(1:5000)]
    z <- c(zs(S1, ref$m, ref$s, ref$se_m, ref$se_s), lam = abs(mean(L1) - lam_ex) / sqrt(bm_se(L1)^2 + se_lam^2))
    cat(sprintf("   (f) sweep order, n = 4: %-11s | IS ESS %.0f | max |mean z| %.2f | max |sd z| %.2f | E lambda %.3f vs %.3f (z %.2f)\n",
                if (wrong) "WRONG order" else "correct", ref$ess, z[1], z[2], mean(L1), lam_ex, z[3]))
    if (!wrong) stopifnot(max(z) < 4) else stopifnot(max(z) > 8) }

  # (g) the branch sampler itself, gibbs_pmala_aug(metric_sqrt = TRUE, line_q = 3), n = 4, k = 0, sigma sampled (IG(5, 2)), lambda ~ Gamma(1, 0.5),
  #     prior_scale "none", ASIS on (q "poly").  With z, sigma and lambda integrated out the theta-marginal is
  #     (b_sigma + sum rho_tau(y - theta))^-(n + a_sigma) (b0 + ||D theta||_1)^-(m + a0);  E sigma = E (b_sigma + sum rho)/(n + a_sigma - 1),
  #     E lambda = E (m + a0)/(b0 + ||D theta||_1).  Reference: importance sampling from y + 0.7 t_3 noise.  Correct variant only (the order
  #     inside the sampler is what (f) tests; here the switches, the basis and the placement in the real loop are checked).
  set.seed(61); nn <- 4; ord <- 0L; mm <- nn - 1; tt <- 0.3; as_s <- 5; bs_s <- 2; a0_ <- 1; b0_ <- 0.5; yy <- cumsum(rnorm(nn, 0, 0.5))
  Nis <- 4e6; sc <- 0.7; Tn <- matrix(rt(Nis * nn, 3), Nis, nn); G <- rep(yy, each = Nis) + sc * Tn
  rs <- rowSums(rho_tau(rep(yy, each = Nis) - G, tt)); SDg <- rowSums(abs(G[, -1] - G[, -nn]))
  lw <- -(nn + as_s) * log(bs_s + rs) - (mm + a0_) * log(b0_ + SDg) - rowSums(dt(Tn, 3, log = TRUE)); ref <- is_ref(G, lw)
  fs <- (bs_s + rs) / (nn + as_s - 1); fl <- (mm + a0_) / (b0_ + SDg)
  sig_ex <- sum(ref$w * fs); lam_ex <- sum(ref$w * fl); se_sig <- sqrt(sum(ref$w^2 * (fs - sig_ex)^2)); se_lam <- sqrt(sum(ref$w^2 * (fl - lam_ex)^2)); rm(G, Tn, rs, SDg, lw, fs, fl)
  set.seed(62); Mg <- 200000L
  fit <- gibbs_pmala_aug(yy, tt, ord, a0_, b0_, as_s, bs_s, Mg, 5000L, delta_init, NULL, adapt_target, adapt_gain, adapt_kappa, delta_bounds, tf_control,
                         metric = "curv", iters = 300L, init = "y", warm = 0L, prior_scale = "none", kappa = 3, asis = TRUE, asis_q = "poly",
                         verbose = FALSE, metric_sqrt = TRUE, line_q = 3L)
  stopifnot(isTRUE(fit$metric_sqrt), fit$line_q == 3L)
  post <- 5001:Mg; Lg <- fit$lambda[post]; Sg <- fit$sigma[post]
  z <- c(zs(fit$theta, ref$m, ref$s, ref$se_m, ref$se_s), lam = abs(mean(Lg) - lam_ex) / sqrt(bm_se(Lg)^2 + se_lam^2),
         sig = abs(mean(Sg) - sig_ex) / sqrt(bm_se(Sg)^2 + se_sig^2))
  cat(sprintf("   (g) gibbs_pmala_aug(metric_sqrt, line_q = 3), n = 4 | IS ESS %.0f | acc %.2f | max |mean z| %.2f | max |sd z| %.2f | E lambda %.3f vs %.3f (z %.2f) | E sigma %.4f vs %.4f (z %.2f)\n",
              ref$ess, fit$acc_post, z[1], z[2], mean(Lg), lam_ex, z[3], mean(Sg), sig_ex, z[4]))
  stopifnot(max(z) < 4)
  cat("test 10 passed\n")
}
