# Onizuka BQTF MCMC, Laplace and horseshoe priors: Stage A banded-theta copy (E31, 12-04).
# Engine description (HQ P7b wording, ASCII theta): "Onizuka et al.'s published sampler with an exact Cholesky theta update, retaining its auxiliary updates and numerical clamps."
# Derived from experiments/extreme_quantiles/packages/Extreme_Onizuka/source/BQTF-function.R (SHA-256 58e073e2...3553,
# hash-pinned, NOT edited). Only the MCMC samplers BQTF.MCMC.HS.multi (pinned lines 17-156) and BQTF.MCMC.Lap.multi
# (161-292) are carried over, under the names BQTF.MCMC.HS.multi.banded and BQTF.MCMC.Lap.multi.banded.
#
# What is identical to the pinned file: every conditional of the sweep except the theta draw, in the same order (sigma^2,
# v, w, nu, tau^2, xi for HS; sigma^2, v, w, gamma, nu for Laplace), the same clamps (v >= 1e-6, w in [1e-6, 1e6],
# tau^2 in [1e-5, 1e5]), the same starts, the same R-level draws (the same rgig and rinvgamma, resolved by the same library
# order), the same multiple-observation machinery (split by X, num), and one theta draw per sweep that consumes n standard
# normals, as mvrnorm does.
#
# What differs (and only this):
#   1. theta | . is drawn EXACTLY from N(Q^-1 B, sigma^2 Q^-1), Q = D' W^-1 D + diag(cc), with a sparse Cholesky of the
#      banded Q (half-bandwidth TForder + 1 = 3 for k = 2) instead of the dense solve + symmetrise + mvrnorm (eigen). The
#      draw is mu + sigma L^-T z, z ~ N(0, I_n). The values of theta differ from the pinned file for the same seed
#      (Cholesky and eigen map the same z differently); the law is the same.
#   2. D is built sparse and directly (O(n)); it is the same operator as the pinned dense D, entry for entry
#      (bqtf_banded_D; the unit checks compare them).
#   3. aux_shape (default 0.5 = the pinned file): the shape of the auxiliary inverse-gamma updates nu_i and xi (HS) and nu
#      (Laplace), pinned at 1/2 (BQTF:139, 148, 283). The audit's derivation gives 1. Decision (a) is a one-line change of
#      this argument; nothing else depends on it.
#   4. Optional extras = TRUE: also return sigma^2, diagnostics and the final state (sig2, vv, ww, nu, xi, tau2 / gam). With extras = FALSE (default) the return value
#      is the mc x n matrix of theta draws, exactly like the pinned functions. Recording diagnostics uses no random numbers.
#
# Stage B (vectorised loops, inverse-Gaussian draws) is NOT done here: the O(N) R loops of the pinned file remain.
#
# Needs: Matrix (a recommended package shipped with R), GIGrvg, invgamma, MCMCpack. Same attach order as the pinned file
# (MCMCpack last, so its rinvgamma is the one found), except that Bessel (VB/CVB only) and the unused MASS::mvrnorm are not
# needed; MASS is still attached to keep the search path the same.
library(MASS)
library(GIGrvg)
library(invgamma)
library(MCMCpack)

# ---- Building blocks (exported for the unit checks) ---------------------------------------------------------------

# The pinned D (BQTF:44-71) as a sparse n x n matrix: TForder + 1 initial-value rows followed by the difference rows, with
# the pinned scaling TForder / diff(location) (lag 1) and TForder / diff(location, lag = 2). Built from the entries of the
# product of the bidiagonal factors, not by dense matrix products.
#   row r of D2 (TForder = 1 uses it as the difference block):  f1[r] (e_r - e_{r+1}) - f1[r+1] (e_{r+1} - e_{r+2}) form
bqtf_banded_D <- function(location, TForder) {
  n <- length(location)
  if (!TForder %in% c(0, 1, 2)) stop("TForder must be 0, 1 or 2 (as in the pinned file)")
  ii <- jj <- xx <- numeric(0)
  add <- function(i, j, x) { ii <<- c(ii, i); jj <<- c(jj, j); xx <<- c(xx, x) }
  add(seq_len(TForder + 1L), seq_len(TForder + 1L), rep(1, TForder + 1L))                      # initial-value rows: e_1, ..., e_{TForder+1}
  if (TForder == 0) {
    r <- seq_len(n - 1L)                                                     # D1 rows: e_r - e_{r+1}
    add(1L + r, r, rep(1, length(r))); add(1L + r, r + 1L, rep(-1, length(r)))
  } else if (TForder == 1) {
    f1 <- TForder / diff(location)                                           # length n - 1
    r <- seq_len(n - 2L)                                                     # D2 rows
    add(2L + r, r, f1[r]); add(2L + r, r + 1L, -f1[r] - f1[r + 1L]); add(2L + r, r + 2L, f1[r + 1L])
  } else {
    f1 <- TForder / diff(location)                                           # length n - 1
    f2 <- TForder / diff(location, lag = 2)                                  # length n - 2
    r <- seq_len(n - 3L)                                                     # DD rows
    add(3L + r, r,      f2[r] * f1[r])
    add(3L + r, r + 1L, f2[r] * (-f1[r] - f1[r + 1L]) - f2[r + 1L] * f1[r + 1L])
    add(3L + r, r + 2L, f2[r] * f1[r + 1L] - f2[r + 1L] * (-f1[r + 1L] - f1[r + 2L]))
    add(3L + r, r + 3L, -f2[r + 1L] * f1[r + 2L])
  }
  Matrix::sparseMatrix(i = as.integer(ii), j = as.integer(jj), x = xx, dims = c(n, n))
}

# Factor the precision Q = D' diag(1/wvec) D + diag(cc). Natural ordering (perm = FALSE) keeps the factor banded and makes
# the permutation the identity. Returns the sparse Q, its Cholesky factor (LL' form) and, for the perturbation backend,
# W^-1/2 D. Stops with a clear message if Q is not numerically positive definite.
bqtf_banded_factor <- function(D, wvec, cc) {
  Dw <- Matrix::Diagonal(x = 1 / sqrt(wvec)) %*% D
  Q <- Matrix::forceSymmetric(Matrix::crossprod(Dw) + Matrix::Diagonal(x = cc))
  ch <- tryCatch(Matrix::Cholesky(Q, perm = FALSE, LDL = FALSE, super = FALSE),
                 error = function(e) stop("banded Cholesky of the theta precision failed (not positive definite?): ",
                                          conditionMessage(e), call. = FALSE))
  list(Q = Q, ch = ch, Dw = Dw, cc = cc)
}

.bqtf_vec <- function(m) as.numeric(as.matrix(m))

# One exact draw from N(Q^-1 B, sig2 Q^-1).
#   draw = "chol":    theta = mu + sqrt(sig2) x with L' x = z, z ~ N(0, I_n)  (n normals, as mvrnorm), i.e. x = L^-T z, Cov(x) = Q^-1.
#                     The first call with check = TRUE verifies, without any permutation assumption, that the "Lt" solve returns
#                     an x with x'Qx = z'z. That holds iff the solve inverts a factor M' of Q = M M' (for the unpermuted L'),
#                     which is exactly what exactness needs; a permuted or otherwise different factor fails it. (The earlier
#                     check read ch@perm, whose representation differs across Matrix versions: it was removed.)
#                     If it fails, stop and use draw = "perturb".
#   draw = "perturb": theta = Q^-1 (B + sqrt(sig2) (Dw' z1 + sqrt(cc) z2)), z1, z2 ~ N(0, I_n): exact too
#                     (Dw' z1 + sqrt(cc) z2 ~ N(0, Q)); uses only the "A" solve; 2n normals. A fallback, not the default.
bqtf_banded_draw <- function(fac, B, sig2, draw = "chol", check = FALSE) {
  n <- length(B); ch <- fac$ch
  mu <- .bqtf_vec(Matrix::solve(ch, matrix(B, ncol = 1L)))
  if (identical(draw, "chol")) {
    z <- rnorm(n)
    x <- .bqtf_vec(Matrix::solve(ch, matrix(z, ncol = 1L), system = "Lt"))
    if (isTRUE(check)) {
      xQx <- sum(x * .bqtf_vec(fac$Q %*% x)); zz <- sum(z^2)
      if (!is.finite(xQx) || abs(xQx - zz) > 1e-6 * zz)
        stop("Matrix solve(system = 'Lt') does not invert a Cholesky factor of Q (x'Qx = ", format(xQx), " vs z'z = ", format(zz),
             "); use draw = 'perturb'")
    }
    mu + sqrt(sig2) * x
  } else if (identical(draw, "perturb")) {
    rough <- .bqtf_vec(Matrix::crossprod(fac$Dw, rnorm(n))) + sqrt(fac$cc) * rnorm(n)
    .bqtf_vec(Matrix::solve(ch, matrix(B + sqrt(sig2) * rough, ncol = 1L)))
  } else stop("draw must be 'chol' or 'perturb'")
}

# ---- Setup shared by both samplers (pinned lines 19-37, 41-77, with D built sparse) ----------------------------------
.bqtf_banded_setup <- function(X, Y, TForder, pp) {
  Data <- data.frame(cbind(X, Y))
  colnames(Data) <- c("X", "Y")
  Data <- Data[order(Data$X), ]
  X <- Data$X
  Y <- Data$Y
  location <- unique(Data$X)
  n <- length(location)
  N <- length(Y)
  num <- c(0, cumsum(tabulate(match(X, location), nbins = n)))   # pinned: num[i+1] <- num[i] + Ni[i], Ni from subset(Data, X == location[i])
  list(X = X, Y = Y, location = location, n = n, N = N, num = num,
       psi = (1 - 2 * pp) / (pp * (1 - pp)), t2 = 2 / (pp * (1 - pp)),
       D = bqtf_banded_D(location, TForder))
}

# ---- Horseshoe sampler (pinned BQTF.MCMC.HS.multi, lines 17-156) ----------------------------------------------------
BQTF.MCMC.HS.multi.banded <- function(X, Y, TForder, pp=0.5, mc=1000, sparse=F, sig.init=c(1,1),
                                      aux_shape = 0.5, draw = "chol", extras = FALSE, theta_hook = NULL){
  S <- .bqtf_banded_setup(X, Y, TForder, pp)
  X <- S$X; Y <- S$Y; n <- S$n; N <- S$N; num <- S$num; psi <- S$psi; t2 <- S$t2; D <- S$D

  ## MCMC box
  th.pos <- matrix(NA, mc, n)
  sig.pos <- c()
  if (extras) { w_floor <- w_ceil <- v_floor <- tau2_pos <- rep(NA_real_, mc) }

  ## initial value
  sig2 <- 1
  IGa_w <- rep(1, TForder+1)
  IGb_w <- rep(1, TForder+1)
  ww <- rep(1, n)   # local parameter in HS
  lower <- 10^(-6)   # lower bound
  upper <- 10^6   # upper bound
  tau2 <- 1   # global parameter in HS
  tau2vec <- rep(1,n)
  nu <- rep(1, n-TForder-1)   # latent parameter in HS
  xi <- 1   # latent parameter in HS
  vv <- rep(1, N)   # latent parameter in asymmetric Laplace,Exp(sig2)
  IGa <- sig.init[1]   # parameter of sig2 prior
  IGb <- sig.init[2]   # parameter of sig2 prior

  ## MCMC replications
  for(k in 1:mc){

    # theta  (exact banded draw; pinned: dense solve + mvrnorm)
    cc <- as.vector(sapply(split(vv^(-1), X), sum))/t2
    B <- as.vector(sapply(split((Y-psi*vv)/vv, X), sum))/t2
    if (is.null(theta_hook)) {
      fac <- bqtf_banded_factor(D, ww*tau2vec, cc)
      th <- bqtf_banded_draw(fac, B, sig2, draw = draw, check = (k == 1L))
    } else th <- theta_hook(k)   # test hook only (banded_diagnose.R): a fixed theta replaces the draw
    th.pos[k,] <- th

    ## asymmetric Laplace
    # sig2
    eta <- .bqtf_vec(D %*% th)
    bb <- rep(0, N)
    for (i in 2:(n+1)) {
      bb[(num[i-1]+1):num[i]] <- Y[(num[i-1]+1):num[i]]-th[i-1]
    }
    cc <- sum(((bb-psi*vv)^2)/vv)/(2*t2) + sum(eta^2/(ww*tau2vec))/2 + sum(vv) + IGb
    sig2 <- rinvgamma(1, (n+3*N)/2+IGa, cc)
    sig.pos[k] <- sig2

    # vv
    bb2 <- bb^2/(t2*sig2)
    cc <- 2/sig2 + psi^2/(t2*sig2)
    vv <- tapply(bb2, 1:N, rgig, n=1, lambda=1/2, psi=cc)
    if (extras) v_floor[k] <- mean(vv < lower)
    vv[vv<lower] <- lower

    ## HS latent variables
    # ww
    bb <- eta^2/(2*tau2vec*sig2)
    ww[1:(TForder+1)] <- rinvgamma(TForder+1, 1/2+IGa_w, bb[1:(TForder+1)]+IGb_w)
    ww[(TForder+2):n] <- rinvgamma(n-TForder-1, 1, bb[(TForder+2):n]+1/nu)
    ww[ww<lower] <- lower
    ww[ww>upper] <- upper
    if (extras) { w_floor[k] <- mean(ww[(TForder+2):n] <= lower); w_ceil[k] <- mean(ww[(TForder+2):n] >= upper) }

    # nu
    nu <- rinvgamma(n-TForder-1, aux_shape, 1+1/ww[(TForder+2):n])   # pinned: shape 1/2 (BQTF:139)

    # tau2
    bbb <- sum(eta[(TForder+2):n]^2/(ww[(TForder+2):n]*sig2))/2 + 1/xi
    tau2 <- min(max(rinvgamma(1, (n-TForder)/2, bbb), 10^(-5)), 10^5)
    tau2vec <- c(rep(1,TForder+1), rep(tau2, n-TForder-1))
    if (extras) tau2_pos[k] <- tau2

    # xi
    xi <- rinvgamma(1, aux_shape, 1+1/tau2)   # pinned: shape 1/2 (BQTF:148)
  }

  # output
  if (extras) return(list(theta = th.pos, sigma2 = sig.pos, w_floor = w_floor, w_ceil = w_ceil, v_floor = v_floor, tau2 = tau2_pos,
                                  state = list(sig2 = sig2, vv = vv, ww = ww, nu = nu, xi = xi, tau2 = tau2)))
  return(th.pos)
}

# ---- Laplace sampler (pinned BQTF.MCMC.Lap.multi, lines 161-292) -----------------------------------------------------
BQTF.MCMC.Lap.multi.banded <- function(X, Y, TForder, pp=0.5, mc=1000, sparse=F, sig.init=c(1,1),
                                       aux_shape = 0.5, draw = "chol", extras = FALSE, theta_hook = NULL){
  S <- .bqtf_banded_setup(X, Y, TForder, pp)
  X <- S$X; Y <- S$Y; n <- S$n; N <- S$N; num <- S$num; psi <- S$psi; t2 <- S$t2; D <- S$D

  ## MCMC box
  th.pos <- matrix(NA, mc, n)
  sig.pos <- c()
  if (extras) { w_floor <- w_ceil <- v_floor <- gam_pos <- rep(NA_real_, mc) }

  ## initial value
  sig2 <- 1
  IGa_w <- rep(1, TForder+1)
  IGb_w <- rep(1, TForder+1)
  ww <- rep(1, n)   # local parameter in Lap
  gam <- 1
  nu <- 1
  lower <- 10^(-6)   # lower bound
  upper <- 10^6   # upper bound
  vv <- rep(1, N)   # latent parameter in asymmetric Laplace,Exp(sig2)
  IGa <- sig.init[1]   # parameter of sig2 prior
  IGb <- sig.init[2]   # parameter of sig2 prior

  ## MCMC replications
  for(k in 1:mc){

    # theta  (exact banded draw; pinned: dense solve + mvrnorm)
    cc <- as.vector(sapply(split(vv^(-1), X), sum))/t2
    B <- as.vector(sapply(split((Y-psi*vv)/vv, X), sum))/t2
    if (is.null(theta_hook)) {
      fac <- bqtf_banded_factor(D, ww, cc)
      th <- bqtf_banded_draw(fac, B, sig2, draw = draw, check = (k == 1L))
    } else th <- theta_hook(k)   # test hook only (banded_diagnose.R): a fixed theta replaces the draw
    th.pos[k,] <- th

    ## asymmetric Laplace
    # sig2
    eta <- .bqtf_vec(D %*% th)
    bb <- rep(0, N)
    for (i in 2:(n+1)) {
      bb[(num[i-1]+1):num[i]] <- Y[(num[i-1]+1):num[i]]-th[i-1]
    }
    cc <- sum(((bb-psi*vv)^2)/vv)/(2*t2) + sum(eta^2/(ww))/2 + sum(vv) + IGb
    sig2 <- rinvgamma(1, (n+3*N)/2+IGa, cc)
    sig.pos[k] <- sig2

    # vv
    bb2 <- bb^2/(t2*sig2)
    cc <- 2/sig2 + psi^2/(t2*sig2)
    vv <- tapply(bb2, 1:N, rgig, n=1, lambda=1/2, psi=cc)
    if (extras) v_floor[k] <- mean(vv < lower)
    vv[vv<lower] <- lower

    # ww
    bb <- eta^2/sig2
    ww[1:(TForder+1)] <- rinvgamma(TForder+1, 1/2+IGa_w, bb[1:(TForder+1)]/2+IGb_w)
    ww[(TForder+2):n] <- tapply(bb[(TForder+2):n], 1:(n-TForder-1), rgig, n=1, lambda=1/2, psi=gam)
    ww[ww<lower] <- lower
    ww[ww>upper] <- upper
    if (extras) { w_floor[k] <- mean(ww[(TForder+2):n] <= lower); w_ceil[k] <- mean(ww[(TForder+2):n] >= upper) }

    # gam
    gam <- rgig(1, lambda=n-TForder-3/2, chi=2/nu, psi=sum(ww[(TForder+2):n]))
    if (extras) gam_pos[k] <- gam

    # nu
    nu <- rinvgamma(1, aux_shape, 1+1/gam)   # pinned: shape 1/2 (BQTF:283)
  }

  # output
  if (extras) return(list(theta = th.pos, sigma2 = sig.pos, w_floor = w_floor, w_ceil = w_ceil, v_floor = v_floor, gamma = gam_pos,
                                  state = list(sig2 = sig2, vv = vv, ww = ww, gam = gam, nu = nu)))
  return(th.pos)
}
