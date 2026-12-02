# E-21 follow-up tests (Theory sign-off, 2026-12-02), run from the sampler snapshot's method/individual folder:
#   (1) test 12 (sigma_fixed / lambda_fixed) of engineering/E21_Hier_Lambda/sampler;
#   (2) test 7(b) repeated with 4x the draws (320,000 sweeps) for two seeds, because its first E lambda z was 2.36 (borderline).
#       The code is test 7(b) of the sampler verbatim except M2 and the seeds; correct variant only (its WRONG control failed at z 1357).
lines <- readLines("Individual_Sampler_PMALA_Augmented.R"); main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
load_prox_cpp(cpp_src)
cat("defaults: adapt_all =", adapt_all, "| gibbs_pmala_aug adapt_all formal =", formals(gibbs_pmala_aug)$adapt_all, "\n")
test_fixed()

RNGkind("Mersenne-Twister", "Inversion", "Rejection")
bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
cat("== test 7(b), long: (theta, lambda, b) Gibbs + ASIS at the current b vs grid, 320,000 sweeps ==\n")
set.seed(22); nn <- 3; ord <- 0L; mm <- nn - 1; ah <- 2; al <- 5; be <- 5; sg <- 0.5; tt <- 0.3; cst <- ald_const(tt)
yy <- cumsum(rnorm(nn, 0, 0.3)); zz <- rexp(nn, 1 / sg); a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
ax <- lapply(seq_len(nn), function(i) seq(r[i] - 5 / sqrt(a[i]), r[i] + 5 / sqrt(a[i]), length.out = 45L)); G <- as.matrix(expand.grid(ax))
SDg <- rowSums(abs(G[, -1] - G[, -nn])); lth <- as.vector(-(G - rep(r, each = nrow(G)))^2 %*% (a / 2))
u <- seq(log(1e-6), log(60), length.out = 600); bg <- exp(u)
lb <- ah * u + dgamma(bg, al, be, log = TRUE) + u
W <- exp(outer(lth, rep(1, length(u))) + rep(lb, each = length(lth)) - (mm + ah) * log(outer(SDg, bg, "+")))
W <- W / sum(W); wt <- rowSums(W); wb <- colSums(W)
m_ex <- colSums(G * wt); s_ex <- sqrt(colSums(G^2 * wt) - m_ex^2)
lam_ex <- sum(W * (mm + ah) / outer(SDg, bg, "+")); b_ex <- sum(wb * bg); rm(W)
P1 <- asis_projector(nn, ord + 1L, ord); M2 <- 320000L
for (sd_ in c(23L, 24L)) {
  set.seed(sd_); th <- r; lam <- 2; bb <- 1; S <- matrix(NA, M2, nn); L <- B <- numeric(M2)
  for (i in seq_len(M2)) {
    th <- pmala_step(th, yy, zz, lam, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3)$theta
    lam <- rgamma(1, ah + mm, bb + sum(abs(diff(th))))
    as_ <- asis_step(th, lam, a, r, ah, bb, P1, ord); lam <- as_$lambda; th <- as_$theta
    bb <- draw_b_hyper(lam, ah, al, be)
    S[i, ] <- th; L[i] <- lam; B[i] <- bb
  }
  S1 <- S[-(1:5000), ]; L1 <- L[-(1:5000)]; B1 <- B[-(1:5000)]
  m1 <- colMeans(S1); se1 <- apply(S1, 2, bm_se); s1 <- apply(S1, 2, sd)
  se_s1 <- apply(S1, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
  zz_ <- c(max(abs(m1 - m_ex) / se1), max(abs(s1 - s_ex) / se_s1), abs(mean(L1) - lam_ex) / bm_se(L1), abs(mean(B1) - b_ex) / bm_se(B1))
  cat(sprintf("   seed %d | max |mean z| %.2f | max |sd z| %.2f | E lambda %.4f vs %.4f (z %.2f) | E b %.4f vs %.4f (z %.2f)\n",
              sd_, zz_[1], zz_[2], mean(L1), lam_ex, zz_[3], mean(B1), b_ex, zz_[4]))
  stopifnot(max(zz_) < 4)
}
cat("follow-up tests passed\n")
