# E-21 reference check (2026-12-02). Tests 6, 7(b) and 11(b) all compare chains with a 45-point theta-grid reference and all show the
# chain's E lambda ABOVE the grid value (6: 3.300 vs 3.287; 7(b) long: 3.045 vs 2.999, z 6.5; 11(b): 5.17-5.19 vs 5.13, z 3-4.5), with
# theta moments matching. E lambda = E[(m + a0)/(b + ||D th||_1) ...] is convex and sensitive to small ||D th||_1, which a coarse grid
# resolves poorly. This computes a sharp independent reference and reruns the chains longer.
#   Reference: importance sampling with the EXACT Gaussian factor N(r, 1/a) as proposal; weight = the lambda-integrated factor g(U), U =
#   ||D th||_1. Test 6 / 11(b): g(U) = (b0 + U)^-A Q(A, (b0 + U) ell) (A = a0 + m; ell = 0 for test 6), E[lambda | th] =
#   A/(b0 + U) Q(A+1, (b0+U) ell)/Q(A, (b0+U) ell), both closed form. Test 7(b): g, h by 1-D quadrature over b on a fine log-U grid.
# Run from the sampler's method/individual folder.
lines <- readLines("Individual_Sampler_PMALA_Augmented.R"); main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv()); load_prox_cpp(cpp_src)
RNGkind("Mersenne-Twister", "Inversion", "Rejection")
bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
lQ <- function(s, x) pgamma(x, s, lower.tail = FALSE, log.p = TRUE)
Nis <- 2e7

## ---- tests 6 and 11(b): same data (seed 13), ell = 0 and ell = 3
set.seed(13); nn <- 4; ord <- 0L; mm <- nn - 1; a0_ <- 1; b0_ <- 0.5; sg <- 0.5; tt <- 0.3; cst <- ald_const(tt); A <- mm + a0_
yy <- cumsum(rnorm(nn, 0, 0.3)); zz <- rexp(nn, 1 / sg); a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
set.seed(31); TH <- matrix(rnorm(Nis * nn), Nis, nn) * rep(1 / sqrt(a), each = Nis) + rep(r, each = Nis)
U <- rowSums(abs(TH[, -1] - TH[, -nn]))
P1 <- asis_projector(nn, ord + 1L, ord)
for (ell in c(0, 3)) {
  lw <- -A * log(b0_ + U) + lQ(A, (b0_ + U) * ell); w <- exp(lw - max(lw)); wn <- w / sum(w)
  fl <- A / (b0_ + U) * exp(lQ(A + 1, (b0_ + U) * ell) - lQ(A, (b0_ + U) * ell))
  lam_is <- sum(wn * fl); se_is <- sqrt(sum(wn^2 * (fl - lam_is)^2)); m_is <- colSums(TH * wn)
  # untruncated posterior mass below ell (how strongly the floor binds)
  if (ell > 0) { lw0 <- -A * log(b0_ + U); w0 <- exp(lw0 - max(lw0)); w0 <- w0 / sum(w0); p_below <- sum(w0 * pgamma(ell, A, b0_ + U)) } else p_below <- 0
  cat(sprintf("[ell = %g] IS reference: E lambda %.4f (se %.4f, IS ESS %.0f) | theta means %s | untruncated P(lambda < ell) = %.3f\n",
              ell, lam_is, se_is, 1 / sum(wn^2), paste(sprintf("%.4f", m_is), collapse = "/"), p_below))
  variants <- if (ell == 0) "block + ASIS (test 6)" else c("block only", "ASIS only", "block + ASIS", "WRONG ASIS unfloored")
  for (v in variants) {
    set.seed(14); th <- r; lam <- if (ell > 0) ell * 1.5 else 2; M2 <- 320000L; L <- numeric(M2)
    use_blk <- v != "ASIS only"; use_asis <- v != "block only"; lo <- if (v == "WRONG ASIS unfloored" || ell == 0) -Inf else log(ell)
    for (i in seq_len(M2)) {
      th <- pmala_step(th, yy, zz, lam, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3)$theta
      if (use_blk) { Ui <- sum(abs(diff(th))); lam <- if (ell > 0) rtgamma_lower(A, b0_ + Ui, ell) else rgamma(1, A, b0_ + Ui) }
      if (use_asis) { as_ <- asis_step(th, lam, a, r, a0_, b0_, P1, ord, eta_lo = lo); lam <- as_$lambda; th <- as_$theta }
      L[i] <- lam }
    L1 <- L[-(1:5000)]
    cat(sprintf("   chain %-22s: E lambda %.4f (MCSE %.4f) | z vs IS %.2f | min lambda %.4f\n", v, mean(L1), bm_se(L1),
                abs(mean(L1) - lam_is) / sqrt(bm_se(L1)^2 + se_is^2), min(L1)))
  }
}
rm(TH, U)

## ---- test 7(b): beta-prime, n = 3 (seed 22)
set.seed(22); nn <- 3; ord <- 0L; mm <- nn - 1; ah <- 2; al <- 5; be <- 5; sg <- 0.5; tt <- 0.3; cst <- ald_const(tt)
yy <- cumsum(rnorm(nn, 0, 0.3)); zz <- rexp(nn, 1 / sg); a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
gq <- function(s, extra) vapply(s, function(si) integrate(function(b) exp(ah * log(b) - (mm + ah) * log(b + si) + dgamma(b, al, be, log = TRUE)) *
                                switch(extra, g = 1, h = (mm + ah) / (b + si), k = b), 0, Inf, rel.tol = 1e-10, subdivisions = 2000L)$value, 0)
lsn <- seq(log(1e-8), log(50), length.out = 4001L); sn <- exp(lsn); lg <- log(gq(sn, "g")); lh <- log(gq(sn, "h")); lk <- log(gq(sn, "k"))
set.seed(32); TH <- matrix(rnorm(Nis * nn), Nis, nn) * rep(1 / sqrt(a), each = Nis) + rep(r, each = Nis)
lU <- log(pmax(rowSums(abs(TH[, -1] - TH[, -nn])), 1e-8)); rm(TH)
w <- exp(approx(lsn, lg, lU, rule = 2)$y); wn <- w / sum(w)
fl <- exp(approx(lsn, lh, lU, rule = 2)$y) / w; fb <- exp(approx(lsn, lk, lU, rule = 2)$y) / w
lam_is <- sum(wn * fl); se_is <- sqrt(sum(wn^2 * (fl - lam_is)^2)); b_is <- sum(wn * fb)
cat(sprintf("[test 7(b)] IS reference: E lambda %.4f (se %.4f, IS ESS %.0f) | E b %.4f (grid reference was E lambda 2.9985, E b 0.9364)\n",
            lam_is, se_is, 1 / sum(wn^2), b_is))
P1 <- asis_projector(nn, ord + 1L, ord); M2 <- 320000L
for (sd_ in c(23L, 24L)) {
  set.seed(sd_); th <- r; lam <- 2; bb <- 1; L <- B <- numeric(M2)
  for (i in seq_len(M2)) {
    th <- pmala_step(th, yy, zz, lam, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3)$theta
    lam <- rgamma(1, ah + mm, bb + sum(abs(diff(th))))
    as_ <- asis_step(th, lam, a, r, ah, bb, P1, ord); lam <- as_$lambda; th <- as_$theta
    bb <- draw_b_hyper(lam, ah, al, be); L[i] <- lam; B[i] <- bb }
  L1 <- L[-(1:5000)]; B1 <- B[-(1:5000)]
  cat(sprintf("   chain seed %d: E lambda %.4f (MCSE %.4f) | z vs IS %.2f || E b %.4f | z vs IS %.2f\n", sd_, mean(L1), bm_se(L1),
              abs(mean(L1) - lam_is) / sqrt(bm_se(L1)^2 + se_is^2), mean(B1), abs(mean(B1) - b_is) / bm_se(B1)))
}
cat("refcheck done\n")
