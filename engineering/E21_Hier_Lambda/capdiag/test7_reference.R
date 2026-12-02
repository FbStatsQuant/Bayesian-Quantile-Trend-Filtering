# E-21 test 7(b) reference check (2026-12-02). The long repeat of test 7(b) gave E lambda 3.0447 vs the grid reference 2.9985 (z 6.46)
# with theta and b moments matching. This computes an independent, sharper reference for the same target and data:
#   target  exp(-sum a (th - r)^2 / 2) * g(||D th||_1),   g(s) = int b^a (b + s)^-(m + a) Gamma(b; alpha, beta) db  (lambda integrated out)
#   E lambda = E[ h(S) / g(S) ],   h(s) = int (m + a) b^a (b + s)^-(m + a + 1) Gamma(b; alpha, beta) db,   E b = E[ k(S) / g(S) ], k = int b ...
# Importance sampling with the EXACT Gaussian factor as proposal (theta ~ N(r, 1/a)); weights g(S) are bounded because alpha > m, so
# the IS is well conditioned. g, h, k on a fine log grid in s (adaptive integrate() per node), interpolated in log s.
# It then reruns the test 7(b) correct chain (320,000 sweeps, seeds 23 and 24) against BOTH references.
lines <- readLines("Individual_Sampler_PMALA_Augmented.R"); main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv()); load_prox_cpp(cpp_src)
RNGkind("Mersenne-Twister", "Inversion", "Rejection")
bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
set.seed(22); nn <- 3; ord <- 0L; mm <- nn - 1; ah <- 2; al <- 5; be <- 5; sg <- 0.5; tt <- 0.3; cst <- ald_const(tt)
yy <- cumsum(rnorm(nn, 0, 0.3)); zz <- rexp(nn, 1 / sg); a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
# (1) the original grid reference, as in test 7(b)
ax <- lapply(seq_len(nn), function(i) seq(r[i] - 5 / sqrt(a[i]), r[i] + 5 / sqrt(a[i]), length.out = 45L)); G <- as.matrix(expand.grid(ax))
SDg <- rowSums(abs(G[, -1] - G[, -nn])); lth <- as.vector(-(G - rep(r, each = nrow(G)))^2 %*% (a / 2))
u <- seq(log(1e-6), log(60), length.out = 600); bg <- exp(u); lb <- ah * u + dgamma(bg, al, be, log = TRUE) + u
W <- exp(outer(lth, rep(1, length(u))) + rep(lb, each = length(lth)) - (mm + ah) * log(outer(SDg, bg, "+"))); W <- W / sum(W)
wt <- rowSums(W); wb <- colSums(W); m_grid <- colSums(G * wt); s_grid <- sqrt(colSums(G^2 * wt) - m_grid^2)
lam_grid <- sum(W * (mm + ah) / outer(SDg, bg, "+")); b_grid <- sum(wb * bg); rm(W, G, SDg, lth)
# (2) the sharper reference
gfun <- function(s, extra) vapply(s, function(si) integrate(function(b) exp(ah * log(b) - (mm + ah) * log(b + si) + dgamma(b, al, be, log = TRUE)) *
                                    switch(extra, g = 1, h = (mm + ah) / (b + si), k = b), 0, Inf, rel.tol = 1e-10, subdivisions = 2000L)$value, 0)
ls_grid <- seq(log(1e-8), log(50), length.out = 4001L); sg_nodes <- exp(ls_grid)
lg <- log(gfun(sg_nodes, "g")); lh <- log(gfun(sg_nodes, "h")); lk <- log(gfun(sg_nodes, "k"))
Nis <- 2e7; set.seed(31)
TH <- matrix(rnorm(Nis * nn), Nis, nn) * rep(1 / sqrt(a), each = Nis) + rep(r, each = Nis)
S <- pmax(rowSums(abs(TH[, -1] - TH[, -nn])), 1e-8); lS <- log(S)
w <- exp(approx(ls_grid, lg, lS, rule = 2)$y); hS <- exp(approx(ls_grid, lh, lS, rule = 2)$y); kS <- exp(approx(ls_grid, lk, lS, rule = 2)$y)
wn <- w / sum(w); lam_is <- sum(wn * hS / w); b_is <- sum(wn * kS / w); m_is <- colSums(TH * wn); s_is <- sqrt(colSums(TH^2 * wn) - m_is^2)
se_lam_is <- sqrt(sum(wn^2 * (hS / w - lam_is)^2)); ess_is <- 1 / sum(wn^2); rm(TH)
cat(sprintf("reference E lambda: grid %.4f | IS %.4f (se %.4f, IS ESS %.0f) || E b: grid %.4f | IS %.4f\n", lam_grid, lam_is, se_lam_is, ess_is, b_grid, b_is))
cat(sprintf("reference theta means grid %s | IS %s\n", paste(sprintf("%.4f", m_grid), collapse = "/"), paste(sprintf("%.4f", m_is), collapse = "/")))
# (3) the chain, as in test 7(b), 320,000 sweeps
P1 <- asis_projector(nn, ord + 1L, ord); M2 <- 320000L
for (sd_ in c(23L, 24L)) {
  set.seed(sd_); th <- r; lam <- 2; bb <- 1; L <- B <- numeric(M2)
  for (i in seq_len(M2)) {
    th <- pmala_step(th, yy, zz, lam, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3)$theta
    lam <- rgamma(1, ah + mm, bb + sum(abs(diff(th))))
    as_ <- asis_step(th, lam, a, r, ah, bb, P1, ord); lam <- as_$lambda; th <- as_$theta
    bb <- draw_b_hyper(lam, ah, al, be); L[i] <- lam; B[i] <- bb }
  L1 <- L[-(1:5000)]; B1 <- B[-(1:5000)]
  cat(sprintf("chain seed %d: E lambda %.4f (MCSE %.4f) | z vs grid %.2f | z vs IS %.2f || E b %.4f | z vs grid %.2f | z vs IS %.2f\n", sd_,
      mean(L1), bm_se(L1), abs(mean(L1) - lam_grid) / bm_se(L1), abs(mean(L1) - lam_is) / sqrt(bm_se(L1)^2 + se_lam_is^2),
      mean(B1), abs(mean(B1) - b_grid) / bm_se(B1), abs(mean(B1) - b_is) / bm_se(B1)))
}
cat("done\n")
