# Two independent diagnostic calculations for the E-21 proposal.
# Run on Owls with the invocation recorded in PROPOSAL.md.
set.seed(2112)
n <- 1000L
D <- diff(diag(n), differences = 3L)
sigma <- 0.1
z <- rexp(n, rate = 1 / sigma)
a <- 1 / (8 * sigma * z)
h <- c(rep(0, 3L), rev(svd(sweep(D, 2L, sqrt(a), "/"), nu = 0, nv = 0)$d)^2)
cat("Synthetic augmented weights (single Exp draw), range and median\n")
print(c(min = min(a), median = median(a), max = max(a)))
for (arm in list(c(17600, .012), c(1230000, 2.8e-6), c(1230000, 2e-6))) {
  lam <- arm[1]; delta <- arm[2]
  C <- 1e8; Cstar <- 1.5 * lam^2
  noise <- sqrt(delta * (1 + Cstar * h) / (1 + C * h))
  cat("lambda, delta, nominal/cap, lambda sqrt(delta/cap), counts with c*h<1 (cap, nominal)\n")
  print(c(lam, delta, Cstar / C, lam * sqrt(delta / C), sum(C*h < 1), sum(Cstar*h < 1)))
  ix <- c(1L, 4L, 7L, 12L, 23L, 43L, 100L, 500L, 1000L)
  print(data.frame(rank = ix, h = signif(h[ix], 4), nominal_sd_units = signif(noise[ix], 4)))
}
# n=12, fibre spanned by an orthonormal cubic polynomial basis. Only the
# fourth coefficient has nonzero third differences. Its marginal has a
# one-dimensional quadrature reference after integrating the null coordinates.
n <- 12L; x <- seq(-1, 1, length.out = n)
B <- qr.Q(qr(outer(x, 0:3, "^"))); Q <- B[, 1:3]; b <- B[, 4L]
D <- diff(diag(n), differences = 3L); F <- D %*% B; F[, 1:3] <- 0
a <- seq(0.6, 4, length.out = n); lam <- 20
v <- sin(seq_len(n) * 1.1) * .05; v <- drop(v - B %*% crossprod(B, v))
dv <- drop(D %*% v); r <- drop(v + B %*% c(-.2, .5, .1, 1.5)) + cos(seq_len(n)) * .1
H <- crossprod(B, a * B); mu <- drop(solve(H, crossprod(B, a*(r-v))))
s <- sqrt(solve(H)[4, 4])
f <- function(t) vapply(t, function(ti) dnorm(ti, mu[4], s) * exp(-lam * sum(abs(dv + F[, 4]*ti))), 0)
# Split at each kink and use wider bounds as a quadrature cross-check.
ref <- function(width) {
  bounds <- mu[4] + c(-1, 1)*width*s
  kinks <- -dv / F[, 4]; knot <- sort(unique(c(bounds, kinks[kinks > bounds[1] & kinks < bounds[2]])))
  integral <- function(j) sum(vapply(seq_len(length(knot)-1L), function(i)
    integrate(function(t) t^j*f(t), knot[i], knot[i+1L], rel.tol = 1e-11, abs.tol = 1e-15)$value, 0))
  c(integral(1)/integral(0), integral(2)/integral(0))
}
target <- ref(14)
stopifnot(max(abs(ref(11) - target)) < 1e-8)
omega_given_u <- function(u) {
  g <- rchisq(length(u), 1); s <- abs(u)
  large <- s + g/2 + sqrt(g*(s + g/4))
  ifelse(runif(length(u)) < large / (large+s), large, s*(s/large))
}
for (wrong in c(FALSE, TRUE)) {
  set.seed(2105); coef <- rep(0, 4L); M <- 24000L; tr <- numeric(M)
  for (i in seq_len(M)) {
    w <- lam^2 / omega_given_u(lam * drop(dv + F %*% coef))
    Hstar <- H + crossprod(F, w * F)
    rhs <- drop(crossprod(B, a * (r-v)) - crossprod(F, w * dv))
    R <- chol(Hstar)
    avg <- backsolve(R, forwardsolve(t(R), rhs))
    coef <- avg + backsolve(R, rnorm(4L)) * if (wrong) 0.5 else 1
    tr[i] <- coef[4L]
  }
  tr <- tail(tr, 20000L)
  moments <- cbind(tr, tr^2)
  batch <- apply(moments, 2, function(values) colMeans(matrix(values, nrow=200L)))
  se <- apply(batch, 2, sd)/sqrt(nrow(batch))
  score <- (colMeans(moments)-target)/se
  print(data.frame(wrong_noise = wrong, moment = 1:2, estimate = colMeans(moments), quadrature = target, batch_z = score))
  if (wrong) stopifnot(max(abs(score)) > 8) else stopifnot(max(abs(score)) < 4)
}
