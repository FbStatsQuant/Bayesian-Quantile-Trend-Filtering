# E-21 reference check 2 (Theory 12-02): independent confirmation of the sharp E lambda references of refcheck.R (job 3037870) for the
# test 6 / 11(b) data (seed 13, n = 4, k = 0; z and sigma held fixed as in the chains, so the theta target is the Gaussian factor
# N(r, 1/a) times the lambda-integrated weight g(U) = (b0 + U)^-A Q(A, (b0 + U) ell)).
#   Method A: IS with proposal = the exact Gaussian factor (as in refcheck.R); report IS ESS and the largest normalised weight.
#   Method B: IS with an independent proposal, multivariate t_3 centred at r with scale diag(1/a) + 0.25 * 1 1' (heavier tails).
#   Method C: the theta grid refined from 45 to 80 points per axis (same +-5 sd box), to show the grid bias shrinking toward A/B.
# Run from the sampler's method/individual folder. Settings: ell = 0 (test 6) and ell = 3 (test 11(b)).
lines <- readLines("Individual_Sampler_PMALA_Augmented.R"); main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
RNGkind("Mersenne-Twister", "Inversion", "Rejection")
lQ <- function(s, x) pgamma(x, s, lower.tail = FALSE, log.p = TRUE)
set.seed(13); nn <- 4; mm <- nn - 1; a0_ <- 1; b0_ <- 0.5; sg <- 0.5; tt <- 0.3; cst <- ald_const(tt); A <- mm + a0_
yy <- cumsum(rnorm(nn, 0, 0.3)); zz <- rexp(nn, 1 / sg); a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
Elam <- function(U, ell) A / (b0_ + U) * exp(lQ(A + 1, (b0_ + U) * ell) - lQ(A, (b0_ + U) * ell))
lg <- function(U, ell) -A * log(b0_ + U) + lQ(A, (b0_ + U) * ell)
for (ell in c(0, 3)) {
  # Method A
  N <- 2e7; set.seed(41); TH <- matrix(rnorm(N * nn), N, nn) * rep(1 / sqrt(a), each = N) + rep(r, each = N)
  U <- rowSums(abs(TH[, -1] - TH[, -nn])); rm(TH); lw <- lg(U, ell); w <- exp(lw - max(lw)); w <- w / sum(w)
  fA <- Elam(U, ell); eA <- sum(w * fA); seA <- sqrt(sum(w^2 * (fA - eA)^2)); essA <- 1 / sum(w^2); wmaxA <- max(w) * N; rm(U, lw, w, fA)
  # Method B
  nu <- 3; Sig <- diag(1 / a) + 0.25; Rs <- chol(Sig); Si <- chol2inv(Rs); set.seed(42)
  Tn <- (matrix(rnorm(N * nn), N, nn) %*% Rs) / sqrt(rchisq(N, nu) / nu); TH <- Tn + rep(r, each = N)
  lq <- -((nu + nn) / 2) * log1p(rowSums((Tn %*% Si) * Tn) / nu); rm(Tn)
  U <- rowSums(abs(TH[, -1] - TH[, -nn])); lt <- as.vector(-(TH - rep(r, each = N))^2 %*% (a / 2)); rm(TH)
  lw <- lt + lg(U, ell) - lq; w <- exp(lw - max(lw)); w <- w / sum(w)
  fB <- Elam(U, ell); eB <- sum(w * fB); seB <- sqrt(sum(w^2 * (fB - eB)^2)); essB <- 1 / sum(w^2); wmaxB <- max(w) * N; rm(U, lt, lw, w, fB, lq)
  # Method C: grids of 45 and 80 points per axis
  gr <- vapply(c(45L, 80L), function(K) {
    ax <- lapply(seq_len(nn), function(i) seq(r[i] - 5 / sqrt(a[i]), r[i] + 5 / sqrt(a[i]), length.out = K)); G <- as.matrix(expand.grid(ax))
    U <- rowSums(abs(G[, -1] - G[, -nn])); lp <- as.vector(-(G - rep(r, each = nrow(G)))^2 %*% (a / 2)) + lg(U, ell); rm(G)
    w <- exp(lp - max(lp)); w <- w / sum(w); sum(w * Elam(U, ell)) }, 0)
  cat(sprintf("[ell = %g] E lambda | A (Gaussian proposal): %.4f (se %.4f; IS ESS %.0f of %.0e; max weight x N %.1f) | B (multivariate t3): %.4f (se %.4f; IS ESS %.0f; max weight x N %.1f) | A - B z %.2f | grid 45: %.4f | grid 80: %.4f\n",
              ell, eA, seA, essA, N, wmaxA, eB, seB, essB, wmaxB, (eA - eB) / sqrt(seA^2 + seB^2), gr[1], gr[2]))
}
cat("refcheck2 done\n")
