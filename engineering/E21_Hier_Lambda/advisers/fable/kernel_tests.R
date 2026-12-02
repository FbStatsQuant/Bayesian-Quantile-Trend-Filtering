# E-21 adviser "fable": tests of the square-root-factor kernel (prox_fable_qr.cpp: pmala_move_qr, sqrt_factor_dense).
#   K1  the factor is the Cholesky factor: L L' = P and L = t(chol(P)) at moderate conditioning.
#   K2  pmala_move_qr reproduces the branch pmala_move (same T, proposal and Hastings terms) on run_tests' test-5 problem.
#   K3  extreme conditioning (n = 1000, c up to 1e16): the factor exists and keeps the data part of P on null(D) (u'LL'u = u'Au for
#       polynomial u) where the Cholesky of the assembled matrix breaks down or loses it.
#   K4  the branch's own run_tests() with pmala_move rebound to pmala_move_qr (every exact-reference test of the suite).
source("/home/fb31/bqtf-wt-e21/engineering/E21_Hier_Lambda/advisers/fable/fable_lib.R"); fb_load()
Rcpp::sourceCpp(file.path(WT, "engineering/E21_Hier_Lambda/advisers/fable/prox_fable_qr.cpp"), env = globalenv(), cacheDir = file.path(tempdir(), "fable_cpp"))
RNGkind("Mersenne-Twister", "Inversion", "Rejection")
cat("== K1: square-root factor = Cholesky factor (n = 200, k = 2, c = 50) ==\n")
set.seed(1); n <- 200; a <- rexp(n) * 20 + 0.1; D <- fb_Dmat(n, 2L); P <- diag(a) + 50 * crossprod(D); L <- sqrt_factor_dense(a, 50, 2L)
e1 <- max(abs(L %*% t(L) - P)) / max(abs(P)); e2 <- max(abs(L - t(chol(P)))) / max(abs(L))
cat(sprintf("   max |LL' - P| / max |P| = %.1e | max |L - chol(P)'| / max |L| = %.1e | bandwidth ok %s\n", e1, e2, all(L[abs(row(L) - col(L)) > 3] == 0)))
stopifnot(e1 < 1e-13, e2 < 1e-10)
cat("== K2: pmala_move_qr vs branch pmala_move (run_tests test-5 problem: n = 200, lambda = 300, kappa = 3) ==\n")
set.seed(12); nn <- 200; ord <- 2L; sg <- 0.3; tt <- 0.5; cst <- ald_const(tt); lam <- 300
yy <- sin(seq_len(nn) / 30) + rnorm(nn, 0, 0.2); zz <- rexp(nn, 1 / sg); th0 <- yy + rnorm(nn, 0, 0.05)
a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz; Mm <- metric_dc("curv", a, lam, 0, 3); delta <- 0.2; gam <- delta / 2
rho <- 0.1 * (mean(Mm$d) + Mm$c) / gam; xi <- rnorm(nn)
m1 <- pmala_move(th0, a, r, lam, gam, Mm$d, Mm$c, ord, rho, 150L, 0, xi, delta); m2 <- pmala_move_qr(th0, a, r, lam, gam, Mm$d, Mm$c, ord, rho, 150L, 0, xi, delta)
dd <- c(max(abs(m1$p - m2$p)), max(abs(m1$prop - m2$prop)), max(abs(m1$pstar - m2$pstar)), abs(m1$q_fwd - m2$q_fwd) / m1$q_fwd, abs(m1$q_rev - m2$q_rev) / m1$q_rev, abs(m2$q_fwd - delta * sum(xi^2)) / m2$q_fwd)
cat(sprintf("   |dT| %.1e | |dprop| %.1e | |dT*| %.1e | rel dq_fwd %.1e | rel dq_rev %.1e | q_fwd vs delta |xi|^2: %.1e\n", dd[1], dd[2], dd[3], dd[4], dd[5], dd[6]))
stopifnot(dd[1:3] < 1e-7, dd[4:6] < 1e-8)
cat("== K3: extreme conditioning (n = 1000, heavy-tailed a, c = kappa lambda^2 / 2) ==\n")
set.seed(3); n <- 1000; zz <- pmin(pmax(1 / rinvgauss(n, 1 / (0.25 * rexp(n, 5)), 20), 1e-8), 1e4); a <- 1 / (0.8 * zz); D <- fb_Dmat(n, 2L)
x <- (seq_len(n) - (n + 1) / 2) / n; Q <- qr.Q(qr(outer(x, 0:2, "^"))); ref <- crossprod(Q, a * Q)
for (lam in c(1e4, 1e6, 3e6, 1e7, 1e8)) { cc <- 3 * lam^2 / 2; L <- sqrt_factor_dense(a, cc, 2L)
  eq <- max(abs(crossprod(t(L) %*% Q) / ref - 1))
  ch <- tryCatch({ Lc <- t(chol(diag(a) + cc * crossprod(D))); sprintf("%.1e", max(abs(crossprod(t(Lc) %*% Q) / ref - 1))) }, error = function(e) "BREAKS DOWN")
  xi <- rnorm(n); zt <- backsolve(t(L), xi)                       # noise L^-T xi; its P-norm by the explicit formula must equal |xi|^2
  ef <- abs((sum(a * zt^2) + cc * sum((D %*% zt)^2)) / sum(xi^2) - 1)
  cat(sprintf("   lambda %.0e (c %.1e, range a [%.1e, %.1e]): rel. error of Q'PQ from the factor: square-root %.1e | assembled Cholesky (LAPACK) %s | noise norm by formula vs |xi|^2: %.1e\n",
              lam, cc, min(a), max(a), eq, ch, ef))
  stopifnot(eq < 1e-6) }
cat("== K4: branch run_tests() with pmala_move := pmala_move_qr ==\n")
fails <- character(0)
stopifnot <- function(...) { ok <- tryCatch(all(vapply(list(...), function(v) isTRUE(all(v)), TRUE)), error = function(e) FALSE)
  if (!ok) { fails <<- c(fails, paste(deparse(match.call())[1], collapse = " ")); cat("   *** CHECK FAILED:", fails[length(fails)], "\n") }; invisible(ok) }
pmala_move_branch <- pmala_move; pmala_move <- pmala_move_qr
run_tests()
cat(sprintf("K4: %d failed check(s)\n", length(fails))); if (length(fails)) print(fails)
