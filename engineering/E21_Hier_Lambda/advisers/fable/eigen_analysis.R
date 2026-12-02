# E-21 adviser "fable": eigen-structure of the P-MALA metric against a Gaussian surrogate of the conditional posterior curvature,
# at the FINAL state (z, lambda, sigma) of a saved fit.   Usage: Rscript eigen_analysis.R out/<tag>.rds [delta_uncapped]
#   H = A + (lambda^2/2) D'D      (A = diag(a): data precision given z; lambda^2/2 = precision of a Laplace(1/lambda) difference)
#   P = A + min(kappa lambda^2/2, cap) D'D,  kappa = 3
# Generalised eigenpairs D'D u = mu A u (u'Au = 1) diagonalise both: h_j = 1 + (lambda^2/2) mu_j, p_j = 1 + c mu_j.
# One accepted P-MALA step moves direction j by noise of variance delta / p_j; its conditional posterior variance is 1 / h_j.
# rho_j = delta h_j / p_j is the step variance in posterior-variance units (the quantity a single delta has to serve for all j).
source("/home/fb31/bqtf-wt-e21/engineering/E21_Hier_Lambda/advisers/fable/fable_lib.R")
a_ <- commandArgs(TRUE); r <- readRDS(a_[1]); n <- r$n; ord <- 2L; cst <- list(t2 = 8, psi = 0)
z <- r$final$z; sg <- r$final$sigma; lam <- r$final$lambda; a <- 1 / (cst$t2 * sg * z); delta <- r$delta_final
D <- fb_Dmat(n, ord); G <- crossprod(D); Ah <- 1 / sqrt(a)
ev <- eigen(Ah * t(Ah * G), symmetric = TRUE); mu <- pmax(rev(ev$values), 0); mu[1:3] <- 0
cap <- r$cap; c_cap <- min(3 * lam^2 / 2, cap); c_unc <- 3 * lam^2 / 2
h <- 1 + (lam^2 / 2) * mu; p_cap <- 1 + c_cap * mu; p_unc <- 1 + c_unc * mu
rho_cap <- delta * h / p_cap
cat(sprintf("fit %s | n %d | final lambda %.3g sigma %.4f | a: median %.1f mean %.1f range [%.2g, %.2g] | delta %.2e | kappa lambda^2/2 = %.3g vs cap %.3g (ratio %.0f)\n",
            r$tag, n, lam, sg, median(a), mean(a), min(a), max(a), delta, c_unc, cap, c_unc / c_cap))
cat(sprintf("data-dominated directions (prior precision < data precision, (lambda^2/2) mu_j < 1): %d (incl. the 3 null directions); < 10: %d\n",
            sum((lam^2 / 2) * mu < 1), sum((lam^2 / 2) * mu < 10)))
cat(sprintf("capped metric: rho_j = delta h_j / p_j ranges %.2e (null) ... %.2e (roughest); directions with rho_j < 1%% / 10%% / 50%% of the roughest: %d / %d / %d\n",
            rho_cap[1], rho_cap[n], sum(rho_cap < 0.01 * rho_cap[n]), sum(rho_cap < 0.1 * rho_cap[n]), sum(rho_cap < 0.5 * rho_cap[n])))
cat(sprintf("uncapped metric (same kappa): h_j / p_j ranges 1 (null) ... %.3f (roughest), i.e. within a factor kappa = 3 for every direction\n", h[n] / p_unc[n]))
# share of the conditional posterior variance of theta (trace of H^-1) carried by each group of directions
V <- Ah * ev$vectors[, n:1]                                    # columns u_j (A-orthonormal), ascending mu
vs <- colSums(V^2) / h; grp <- cut(seq_len(n), c(0, 3, sum((lam^2 / 2) * mu < 1), sum(rho_cap < 0.5 * rho_cap[n]), n), labels = c("null (1-3)", "data-dominated, non-null", "transition (rho < half of roughest)", "rough"))
print(round(tapply(vs, grp, sum) / sum(vs), 4))
j <- c(1:3, 4:12, 15, 20, 25, 30, 40, 50, 60, 80, 100, 200, 500, n)
print(data.frame(j = j, mu = signif(mu[j], 3), prior_over_data = signif((lam^2 / 2) * mu[j], 3), rho_cap = signif(rho_cap[j], 3),
                 sweeps_per_sd_capped = signif(1 / (0.5 * rho_cap[j]), 3), h_over_p_uncapped = signif(h[j] / p_unc[j], 3)), row.names = FALSE)
# null-space conditional sd given z (Candidate 1 draws from this) against the marginal posterior sd of the same coordinates
Q <- fb_modes(n, ord, 3)$U; cond_sd <- sqrt(diag(solve(crossprod(Q, a * Q))))
cat(sprintf("null-space coords: conditional sd given z %s | sd over the kept draws of this fit %s\n",
            paste(sprintf("%.3f", cond_sd), collapse = "/"), paste(sprintf("%.3f", r$null_sd), collapse = "/")))
cat(sprintf("cond(P): capped %.2e | uncapped %.2e   (largest eigenvalue of D'D = %.1f)\n",
            max(eigen(diag(a) + c_cap * G, symmetric = TRUE, only.values = TRUE)$values) / min(eigen(diag(a) + c_cap * G, symmetric = TRUE, only.values = TRUE)$values),
            (c_unc * max(eigen(G, symmetric = TRUE, only.values = TRUE)$values)) / min(eigen(crossprod(Q, a * Q), symmetric = TRUE, only.values = TRUE)$values), max(eigen(G, symmetric = TRUE, only.values = TRUE)$values)))
