# E-21 adviser "fable": eigen-structure of the P-MALA metric against a Gaussian surrogate of the conditional posterior curvature,
# at the FINAL state (z, lambda, sigma) of a saved fit.   Usage: Rscript eigen_analysis2.R out/<tag>.rds
# Same quantities as eigen_analysis.R, but the generalised eigenvalues D'D u = mu A u come from the SINGULAR VALUES of D A^(-1/2)
# (mu = s^2).  eigen() on the assembled matrix cannot resolve mu below eps * ||D'D|| ~ 1e-14, which is exactly where the smooth
# modes live (the first non-zero mu is ~1e-13 at n = 1000); the SVD resolves them to eps * ||D|| ~ 1e-15 in s, i.e. ~1e-21 in mu.
#   H = A + (lambda^2/2) D'D   (Gaussian surrogate: A = diag(a) data precision given z; lambda^2/2 = precision of a Laplace(1/lambda))
#   P = A + min(kappa lambda^2/2, cap) D'D,  kappa = 3;   h_j = 1 + (lambda^2/2) mu_j,  p_j = 1 + c mu_j
#   rho_j = delta h_j / p_j = per-step proposal variance of direction j in units of its conditional posterior variance.
source("/home/fb31/bqtf-wt-e21/engineering/E21_Hier_Lambda/advisers/fable/fable_lib.R")
a_ <- commandArgs(TRUE); r <- readRDS(a_[1]); n <- r$n; ord <- 2L; cst <- list(t2 = 8, psi = 0)
z <- r$final$z; sg <- r$final$sigma; lam <- r$final$lambda; a <- 1 / (cst$t2 * sg * z); delta <- r$delta_final
D <- fb_Dmat(n, ord); Ah <- 1 / sqrt(a)
sv <- svd(D * rep(Ah, each = nrow(D)), nu = 0, nv = n)             # D A^(-1/2); right singular vectors, descending s, then the null space
mu <- c(0, 0, 0, rev(sv$d)^2); Vr <- sv$v[, c(n:(n - 2L), (n - 3L):1L)]   # ascending mu
cap <- r$cap; c_cap <- min(3 * lam^2 / 2, cap); c_unc <- 3 * lam^2 / 2
h <- 1 + (lam^2 / 2) * mu; p_cap <- 1 + c_cap * mu; p_unc <- 1 + c_unc * mu; rho_cap <- delta * h / p_cap
cat(sprintf("fit %s | n %d | final lambda %.3g sigma %.4f | a: median %.1f mean %.1f range [%.2g, %.2g] | delta %.2e | kappa lambda^2/2 = %.3g vs cap %.3g (ratio %.0f)\n",
            r$tag, n, lam, sg, median(a), mean(a), min(a), max(a), delta, c_unc, cap, c_unc / c_cap))
nd <- sum((lam^2 / 2) * mu < 1)
cat(sprintf("data-dominated directions ((lambda^2/2) mu_j < 1): %d (incl. the 3 null directions); < 10: %d\n", nd, sum((lam^2 / 2) * mu < 10)))
cat(sprintf("capped metric: rho_j ranges %.2e (null) ... %.2e (roughest); directions with rho_j < 1%% / 10%% / 50%% of the roughest: %d / %d / %d\n",
            rho_cap[1], rho_cap[n], sum(rho_cap < 0.01 * rho_cap[n]), sum(rho_cap < 0.1 * rho_cap[n]), sum(rho_cap < 0.5 * rho_cap[n])))
cat(sprintf("uncapped metric (same kappa): h_j / p_j ranges 1 (null) ... %.3f (roughest)\n", h[n] / p_unc[n]))
V <- Ah * Vr; vs <- colSums(V^2) / h                               # u_j = A^(-1/2) v_j; share of trace(H^-1)
j50 <- sum(rho_cap < 0.5 * rho_cap[n])
grp <- cut(seq_len(n), unique(c(0, 3, nd, j50, n)), labels = c("null (1-3)", "data-dominated, non-null", "transition (rho < half of roughest)", "rough")[seq_len(length(unique(c(0, 3, nd, j50, n))) - 1L)])
cat("share of trace(H^-1) (conditional posterior variance of theta under the surrogate):\n"); print(round(tapply(vs, grp, sum) / sum(vs), 4))
j <- c(1:3, 4:12, 15, 20, 25, 30, 40, 50, 60, 80, 100, 200, 500, n)
print(data.frame(j = j, mu = signif(mu[j], 3), prior_over_data = signif((lam^2 / 2) * mu[j], 3), rho_cap = signif(rho_cap[j], 3),
                 sweeps_per_sd_capped = signif(1 / (0.5 * rho_cap[j]), 3), h_over_p_uncapped = signif(h[j] / p_unc[j], 3)), row.names = FALSE)
# the same crossover for any lambda: j_c = first j with c_cap mu_j > 1 (metric matched beyond it)
cat(sprintf("capped metric is curvature-matched only beyond j_c = %d (c_cap mu_j > 1); with the cap, modes 4..%d are under-stepped\n", sum(c_cap * mu <= 1) + 1L, sum(c_cap * mu <= 1)))
# accuracy of eigen() on the assembled D'D (used for the direction basis of the experiments) against the SVD of D
s0 <- svd(D, nu = 0, nv = n); mu0 <- c(0, 0, 0, rev(s0$d)^2); V0 <- s0$v[, c(n:(n - 2L), (n - 3L):1L)]
md <- fb_modes(n, ord, n)
cat("plain D'D: mu_j by SVD of D vs eigen() of D'D, j = 4..12:\n"); print(rbind(svd = signif(mu0[4:12], 3), eigen = signif(md$mu[4:12], 3)))
Qn <- md$U[, 1:3]
for (q in c(5, 10, 40)) { Bq <- qr.Q(qr(md$U[, 1:q]))                 # orthonormalise: directions 4.. are not exactly orthogonal to the null basis
  cat(sprintf("   span of the first %2d experiment directions vs the first %2d true modes: largest principal angle %.1e rad\n", q, q,
    acos(min(1, min(svd(crossprod(Bq, V0[, 1:q]))$d))))) }
cat(sprintf("   share of experiment directions 4..8 lying in the null space (rounding of eigen() on the assembled D'D): %s\n",
    paste(sprintf("%.1e", colSums(crossprod(Qn, md$U[, 4:8])^2)), collapse = " ")))
Q <- md$U[, 1:3]; cond_sd <- sqrt(diag(solve(crossprod(Q, a * Q))))
cat(sprintf("null-space coords: conditional sd given z %s | sd over the kept draws of this fit %s\n",
            paste(sprintf("%.3f", cond_sd), collapse = "/"), paste(sprintf("%.3f", r$null_sd), collapse = "/")))
cat(sprintf("cond(P) = max/min generalised eigenvalue bound: capped %.2e | uncapped %.2e\n", (max(a) + c_cap * 64) / min(a), (max(a) + c_unc * 64) / min(a)))
