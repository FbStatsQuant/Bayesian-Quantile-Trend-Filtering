# E-21 adviser "fable": exact-reference tests of the collapsed line-draw block (style of run_tests 4b / 6 / 6d / 7).
#   L1  block alone, n = 3, k = 0: line draws over a full non-axis basis are a Gibbs sampler on the ALD posterior at fixed (lambda, sigma).
#       Reference = lattice integration (h = 0.04; y on the lattice, so every kink of the integrand lies on lattice planes).
#       Wrong variant (prior slope lambda instead of 2 lambda, i.e. the target at lambda / 2) must fail.
#   L1b block alone, n = 4, k = 1 (second differences, 2-d null space): reference = importance sampling from the ALD likelihood
#       (weight exp(-lambda ||D theta||_1) <= 1), its standard error included in the z-scores (as test 6d).
#   L2  inside the sweep, n = 4, k = 0: P-MALA (theta | z) -> collapsed line draws -> z -> lambda (conjugate) -> ASIS.
#       Reference = importance sampling of the (z, lambda)-marginalised target.  Wrong variant = wrong ORDER (collapsed draw placed
#       between the z draw and a block that conditions on z) must fail.
#   L3  truncation (joint-sampler use), n = 3, k = 0: line draws with a box on theta; reference = midpoint grid on the box.
#       Wrong variant (box widened by 0.5 in the line draw) must fail.
source("/home/fb31/bqtf-wt-e21/engineering/E21_Hier_Lambda/advisers/fable/fable_lib.R"); fb_load()
IMPL <- Sys.getenv("FB_IMPL", "R")                                   # FB_IMPL=cpp: the same tests on the C++ line draw (line_fable.cpp)
if (IMPL == "cpp") { fb_load_line()
  line_draw <- function(e, u, d, w, tau, sigma, lambda, lo = -Inf, hi = Inf, wrong = "") line_draw_c(e, u, d, w, tau, sigma, lambda, lo, hi, as.integer(identical(wrong, "slope")))
  cat("== L0: line_sweep_c (one C++ scan) = the R loop over line_draw_c, draw for draw ==\n")
  set.seed(5); n0 <- 60L; o0 <- 2L; y0 <- cumsum(rnorm(n0, 0, 0.3)); th0 <- y0 + rnorm(n0, 0, 0.2); md0 <- fb_modes(n0, o0, 12L); dmax <- 0
  for (rep in 1:200) { set.seed(100 + rep); t1 <- line_sweep_c(th0, y0, 0.3, 0.4, 50, o0, md0$U, md0$W); set.seed(100 + rep); t2 <- line_sweep(th0, y0, 0.3, 0.4, 50, o0, md0$U, md0$W)
    dmax <- max(dmax, abs(t1 - t2)); th0 <- t1 }
  cat(sprintf("   max |difference| over 200 scans of 12 directions: %.1e\n", dmax)); stopifnot(dmax < 1e-9) }
cat("line-draw implementation under test:", IMPL, "\n")
bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
zs <- function(S, m_ex, s_ex, se_m = 0, se_s = 0) { m1 <- colMeans(S); se1 <- apply(S, 2, bm_se); s1 <- apply(S, 2, sd)
  se_s1 <- apply(S, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
  c(mean = max(abs(m1 - m_ex) / sqrt(se1^2 + se_m^2)), sd = max(abs(s1 - s_ex) / sqrt(se_s1^2 + se_s^2))) }
rald <- function(N, tau, sigma) sigma * (rexp(N) / tau - rexp(N) / (1 - tau))           # ALD(0, sigma, tau)
is_ref <- function(G, lw) { w <- exp(lw - max(lw)); w <- w / sum(w); m <- colSums(G * w); C <- G - rep(m, each = nrow(G)); v <- colSums(C^2 * w)
  list(m = m, s = sqrt(v), se_m = sqrt(colSums(w^2 * C^2)), se_s = sqrt(colSums(w^2 * (C^2 - rep(v, each = nrow(G)))^2)) / (2 * sqrt(v)), ess = 1 / sum(w^2), w = w) }
RNGkind("Mersenne-Twister", "Inversion", "Rejection")

cat("== L1: collapsed line draws alone vs lattice integration (n = 3, k = 0, tau = 0.3) ==\n")
nn <- 3; ord <- 0L; tt <- 0.3; sg <- 0.5; lam <- 2; h <- 0.04; yy <- c(0.2, -0.36, 0.84)                 # multiples of h
g <- seq(-9, 9, by = h); ng <- length(g); l1 <- function(i) -rho_tau(yy[i] - g, tt) / sg                   # tails beyond +-9 are < e^-10
lp <- outer(outer(l1(1), l1(2), "+"), l1(3), "+") - lam * (outer(outer(g, g, function(a, b) abs(b - a)), rep(0, ng), "+") +
                                                           outer(rep(0, ng), outer(g, g, function(a, b) abs(b - a)), "+"))
w <- exp(lp - max(lp)); w <- w / sum(w); mar <- list(apply(w, 1, sum), apply(w, 2, sum), apply(w, 3, sum)); rm(w, lp)
m_ex <- vapply(mar, function(p) sum(p * g), 0); s_ex <- sqrt(vapply(mar, function(p) sum(p * g^2), 0) - m_ex^2)
Dm <- fb_Dmat(nn, ord); set.seed(32); Ub <- cbind(1 / sqrt(nn), matrix(rnorm(nn * (nn - 1)), nn)); Ub <- qr.Q(qr(Ub)); Wb <- Dm %*% Ub; Wb[, 1] <- 0
for (wr in c("", "slope")) {
  set.seed(33); th <- yy; M <- 60000L; S <- matrix(NA, M, nn)
  for (i in seq_len(M)) { th <- line_sweep(th, yy, tt, sg, lam, ord, Ub, Wb, wrong = wr); S[i, ] <- th }
  z <- zs(S[-(1:2000), ], m_ex, s_ex)
  cat(sprintf("   %-7s | max |mean z| %.2f | max |sd z| %.2f | exact sd %s\n", if (wr == "") "correct" else "WRONG", z[1], z[2], paste(sprintf("%.3f", s_ex), collapse = "/")))
  if (wr == "") stopifnot(max(z) < 4) else stopifnot(max(z) > 8)
}

cat("== L1b: collapsed line draws alone vs importance sampling (n = 4, k = 1: second differences, 2-d null space) ==\n")
set.seed(34); nn <- 4; ord <- 1L; tt <- 0.3; sg <- 0.5; lam <- 1.5; yy <- cumsum(rnorm(nn, 0, 0.6)); Nis <- 4e6
G <- rep(yy, each = Nis) - matrix(rald(Nis * nn, tt, sg), Nis, nn); ref <- is_ref(G, -lam * rowSums(abs(G[, 3:nn] - 2 * G[, 2:(nn - 1)] + G[, 1:(nn - 2)]))); rm(G)
Dm <- fb_Dmat(nn, ord); x <- seq_len(nn) - (nn + 1) / 2; set.seed(35); Ub <- qr.Q(qr(cbind(1, x, matrix(rnorm(nn * 2), nn)))); Wb <- Dm %*% Ub; Wb[, 1:2] <- 0
for (wr in c("", "slope")) {
  set.seed(36); th <- yy; M <- 60000L; S <- matrix(NA, M, nn)
  for (i in seq_len(M)) { th <- line_sweep(th, yy, tt, sg, lam, ord, Ub, Wb, wrong = wr); S[i, ] <- th }
  z <- zs(S[-(1:2000), ], ref$m, ref$s, ref$se_m, ref$se_s)
  cat(sprintf("   %-7s | IS ESS %.0f | max |mean z| %.2f | max |sd z| %.2f\n", if (wr == "") "correct" else "WRONG", ref$ess, z[1], z[2]))
  if (wr == "") stopifnot(max(z) < 4) else stopifnot(max(z) > 8)
}

cat("== L2: P-MALA + collapsed line draws + z + lambda + ASIS vs importance sampling of the (z, lambda)-marginalised target (n = 4, k = 0) ==\n")
# target: exp(-sum rho_tau(y - th)/sigma) (b0 + ||D th||_1)^-(m + a0);  E lambda = E (m + a0)/(b0 + ||D th||_1)
set.seed(41); nn <- 4; ord <- 0L; mm <- nn - 1; a0_ <- 1; b0_ <- 0.5; tt <- 0.3; sg <- 0.5; cst <- ald_const(tt); yy <- cumsum(rnorm(nn, 0, 0.6))
G <- rep(yy, each = Nis) - matrix(rald(Nis * nn, tt, sg), Nis, nn); SDg <- rowSums(abs(G[, -1] - G[, -nn])); ref <- is_ref(G, -(mm + a0_) * log(b0_ + SDg))
fl <- (mm + a0_) / (b0_ + SDg); lam_ex <- sum(ref$w * fl); se_lam <- sqrt(sum(ref$w^2 * (fl - lam_ex)^2)); rm(G)
Dm <- fb_Dmat(nn, ord); set.seed(43); Ub <- qr.Q(qr(cbind(1 / sqrt(nn), matrix(rnorm(nn * (nn - 1)), nn)))); Wb <- Dm %*% Ub; Wb[, 1] <- 0
P1 <- asis_projector(nn, ord + 1L, ord); U2 <- Ub[, 1:2]; W2 <- Wb[, 1:2]     # line draws on the null direction and one other
for (wr in c("", "order")) {
  set.seed(42); th <- yy; lam <- 2; zz <- draw_z(yy - th + 0.1, tt, sg); M <- 250000L; S <- matrix(NA, M, nn); L <- numeric(M)
  for (i in seq_len(M)) {
    if (wr == "") {
      th <- pmala_step(th, yy, zz, lam, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3)$theta
      th <- line_sweep(th, yy, tt, sg, lam, ord, U2, W2)                       # collapsed: the z draw must come next
      zz <- draw_z(yy - th, tt, sg)
    } else {
      zz <- draw_z(yy - th, tt, sg)
      th <- line_sweep(th, yy, tt, sg, lam, ord, U2, W2)                       # WRONG: z is stale for the blocks below
      th <- pmala_step(th, yy, zz, lam, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3)$theta
    }
    a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
    lam <- rgamma(1, a0_ + mm, b0_ + sum(abs(diff(th))))
    as_ <- asis_step(th, lam, a, r, a0_, b0_, P1, ord); lam <- as_$lambda; th <- as_$theta
    S[i, ] <- th; L[i] <- lam
  }
  S1 <- S[-(1:5000), ]; L1 <- L[-(1:5000)]; z <- c(zs(S1, ref$m, ref$s, ref$se_m, ref$se_s), lam = abs(mean(L1) - lam_ex) / sqrt(bm_se(L1)^2 + se_lam^2))
  cat(sprintf("   %-11s | IS ESS %.0f | max |mean z| %.2f | max |sd z| %.2f | E lambda %.3f vs %.3f (z %.2f)\n",
              if (wr == "") "correct" else "WRONG order", ref$ess, z[1], z[2], mean(L1), lam_ex, z[3]))
  if (wr == "") stopifnot(max(z) < 4) else stopifnot(max(z) > 8)
}

cat("== L3: truncated line draws (box on theta) vs a midpoint grid on the box (n = 3, k = 0) ==\n")
set.seed(51); nn <- 3; ord <- 0L; tt <- 0.3; sg <- 0.5; lam <- 2; yy <- cumsum(rnorm(nn, 0, 0.6))
lower <- yy - c(0.3, 2, 0.1); upper <- yy + c(1, 0.2, 3)                        # cuts into the bulk
ngb <- 240L; ax <- lapply(seq_len(nn), function(i) { h <- (upper[i] - lower[i]) / ngb; seq(lower[i] + h / 2, upper[i] - h / 2, length.out = ngb) })
G <- as.matrix(expand.grid(ax)); lp <- -rowSums(rho_tau(rep(yy, each = nrow(G)) - G, tt)) / sg - lam * rowSums(abs(G[, -1] - G[, -nn]))
wgt <- exp(lp - max(lp)); wgt <- wgt / sum(wgt); m_ex <- colSums(G * wgt); s_ex <- sqrt(colSums(G^2 * wgt) - m_ex^2); rm(G, lp, wgt)
Dm <- fb_Dmat(nn, ord); set.seed(53); Ub <- qr.Q(qr(cbind(1 / sqrt(nn), matrix(rnorm(nn * (nn - 1)), nn)))); Wb <- Dm %*% Ub; Wb[, 1] <- 0
box_int <- function(th, u, lower, upper) { lo <- (ifelse(u > 0, lower, upper) - th) / u; hi <- (ifelse(u > 0, upper, lower) - th) / u
  c(max(lo[u != 0]), min(hi[u != 0])) }
for (wr in c("", "nobox")) {
  set.seed(52); th <- (lower + upper) / 2; M <- 60000L; S <- matrix(NA, M, nn)
  for (i in seq_len(M)) { e <- yy - th; d <- diff(th)
    for (k in seq_len(nn)) { bi <- if (wr == "") box_int(th, Ub[, k], lower, upper) else box_int(th, Ub[, k], lower - 0.5, upper + 0.5)
      t <- line_draw(e, Ub[, k], d, Wb[, k], tt, sg, lam, lo = bi[1], hi = bi[2]); th <- th + t * Ub[, k]; e <- e - t * Ub[, k]; d <- d + t * Wb[, k] }
    S[i, ] <- th }
  z <- zs(S[-(1:2000), ], m_ex, s_ex)
  cat(sprintf("   %-9s | max |mean z| %.2f | max |sd z| %.2f\n", if (wr == "") "correct" else "WRONG box", z[1], z[2]))
  if (wr == "") stopifnot(max(z) < 4) else stopifnot(max(z) > 8)
}
cat("all line-draw tests passed\n")
