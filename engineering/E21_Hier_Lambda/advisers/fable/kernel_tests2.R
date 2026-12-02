# E-21 adviser "fable": K5, exact-reference test of the UNCAPPED curvature metric at a lambda where the branch cap binds.
#   n = 5, k = 2 (third differences: 2 penalised directions, 3-d null space), lambda = 2e4: kappa lambda^2/2 = 6e8 > cap 1e8.
#   P-MALA at fixed (z, lambda, sigma) with P = diag(a) + (kappa lambda^2/2) D'D through pmala_move_qr (square-root factor, Hastings
#   norms from the factor).  Reference: theta = Q c + B w (w = D theta); c | w is Gaussian and integrates out in closed form, the
#   marginal of w is integrated on a 2-d grid, so E theta, sd theta, E w, sd w are exact up to a grid error of ~1e-4 relative.
#   WRONG variant (must fail): the proposal uses the uncapped metric, the Hastings norms use the capped one (c = 1e8), i.e. a
#   ratio that does not belong to the proposal actually made.   Also run: the branch kernel pmala_move at the same uncapped c.
source("/home/fb31/bqtf-wt-e21/engineering/E21_Hier_Lambda/advisers/fable/fable_lib.R"); fb_load()
Rcpp::sourceCpp(file.path(WT, "engineering/E21_Hier_Lambda/advisers/fable/prox_fable_qr.cpp"), env = globalenv(), cacheDir = file.path(tempdir(), "fable_cpp"))
RNGkind("Mersenne-Twister", "Inversion", "Rejection")
bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
set.seed(21); n <- 5L; ord <- 2L; lam <- 2e4; sg <- 0.5; tt <- 0.3; cst <- ald_const(tt); kap <- 3; delta <- 1
yy <- cumsum(rnorm(n, 0, 0.3)); zz <- rexp(n, 1 / sg); a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
D <- fb_Dmat(n, ord); Q <- qr.Q(qr(outer(seq_len(n) - 3, 0:2, "^"))); B <- t(D) %*% solve(tcrossprod(D))
Mq <- crossprod(Q, a * Q); Pq <- Q %*% solve(Mq, t(Q * a)); th0 <- as.numeric(Pq %*% r); G <- (diag(n) - Pq) %*% B
R <- diag(a) - (a * Q) %*% solve(Mq, t(Q * a))
g1 <- seq(-40, 40, length.out = 1601L) / lam; W <- as.matrix(expand.grid(g1, g1)); E <- rep(r, each = nrow(W)) - W %*% t(B)
lp <- -lam * rowSums(abs(W)) - rowSums((E %*% R) * E) / 2; wg <- exp(lp - max(lp)); wg <- wg / sum(wg)
Ew <- colSums(W * wg); Cw <- crossprod(W * sqrt(wg)) - tcrossprod(Ew)
m_ex <- c(th0 + G %*% Ew, lam * Ew); s_ex <- c(sqrt(diag(Q %*% solve(Mq, t(Q)) + G %*% Cw %*% t(G))), lam * sqrt(diag(Cw)))
cc <- kap * lam^2 / 2; gam <- delta / 2; rho <- 0.1 * (mean(a) + cc) / gam
chain <- function(M, fun, wrong = FALSE) {
  th <- th0; S <- matrix(NA_real_, M, n + 2L); acc <- 0
  for (i in seq_len(M)) {
    mv <- fun(th, a, r, lam, gam, a, cc, ord, rho, 300L, 0, rnorm(n), delta)
    if (wrong) { v1 <- mv$prop - mv$p; v2 <- th - mv$pstar
      qf <- sum(a * v1^2) + 1e8 * sum((D %*% v1)^2); qr_ <- sum(a * v2^2) + 1e8 * sum((D %*% v2)^2) } else { qf <- mv$q_fwd; qr_ <- mv$q_rev }
    la <- U_cond(th, a, r, lam, ord) - U_cond(mv$prop, a, r, lam, ord) + (qf - qr_) / (2 * delta)
    if (is.finite(la) && log(runif(1)) < la) { th <- mv$prop; acc <- acc + 1 }
    S[i, ] <- c(th, lam * (D %*% th))
  }
  S <- S[-(1:5000), ]; m1 <- colMeans(S); se <- apply(S, 2, bm_se); s1 <- apply(S, 2, sd); ses <- apply(S, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
  list(acc = acc / M, zm = (m1 - m_ex) / se, zs = (s1 - s_ex) / ses, ratio = s1 / s_ex)
}
cat(sprintf("== K5: uncapped curvature metric at lambda = %.0e (kappa lambda^2/2 = %.1e, cap 1e8), n = 5, k = 2; exact sd of lambda * D theta: %.3f / %.3f ==\n", lam, cc, s_ex[6], s_ex[7]))
show <- function(lbl, o) cat(sprintf("   %-34s | acc %.2f | theta: max |mean z| %.2f, max |sd z| %.2f | D theta: max |mean z| %.2f, max |sd z| %.2f, sd ratio %.3f / %.3f\n",
  lbl, o$acc, max(abs(o$zm[1:n])), max(abs(o$zs[1:n])), max(abs(o$zm[n + 1:2])), max(abs(o$zs[n + 1:2])), o$ratio[n + 1], o$ratio[n + 2]))
M <- 200000L
set.seed(31); o1 <- chain(M, pmala_move_qr); show("square-root kernel (correct)", o1)
set.seed(31); o2 <- chain(M, pmala_move_qr, wrong = TRUE); show("WRONG: norms from the capped metric", o2)
set.seed(31); o3 <- chain(M, pmala_move); show("branch kernel at the same c", o3)
stopifnot(max(abs(c(o1$zm, o1$zs))) < 4, max(abs(c(o2$zm, o2$zs))) > 8)
cat("K5 passed (correct variant within 4 se of the exact reference; wrong variant rejected)\n")
