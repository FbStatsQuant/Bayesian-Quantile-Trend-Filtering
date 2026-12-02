# E-21 adviser "fable": shared code for the experiments in this folder. Nothing here edits the branch sampler: the sampler is
# loaded as in e21_run.R (e21_load_sampler) and two of its R-level functions are REDEFINED IN THIS SESSION ONLY:
#   metric_dc        -> same metric, cap on c = kappa lambda^2 / 2 taken from the global FB_CAP (branch value 1e8)
#   null_gibbs_step  -> Block 1c dispatcher (global FB_BLOCK): "null_z" = the branch's Gaussian null-space draw given z (Candidate 1),
#                       "line" = collapsed exact line draws (z integrated out) along the columns of FB_U (this proposal)
WT <- "/home/fb31/bqtf-wt-e21"
source(file.path(WT, "engineering/E21_Hier_Lambda/e21_run.R"))     # sys.nframe() > 0 here: defines functions only, runs nothing
fb_load <- function() {
  e21_load_sampler(WT)
  assign("null_gibbs_step_branch", null_gibbs_step, envir = globalenv())
  assign("metric_dc", function(metric, a, lambda, c_fixed, kappa = 1) switch(metric,
    curv  = list(d = a, c = min(kappa * lambda^2 / 2, FB_CAP)),
    fixed = list(d = rep(1, length(a)), c = c_fixed),
    iso   = list(d = rep(1, length(a)), c = 0), stop("unknown metric")), envir = globalenv())
  assign("null_gibbs_step", function(theta, a, r, Q) {
    if (identical(FB_BLOCK, "null_z")) return(null_gibbs_step_branch(theta, a, r, Q))
    f <- parent.frame()                                             # the gibbs_pmala_aug frame: y, tau, sigma, lam_eff, order
    line_sweep(theta, f$y, f$tau, f$sigma, f$lam_eff, f$order, FB_U, FB_W)
  }, envir = globalenv())
}
FB_CAP <- 1e8; FB_BLOCK <- "null_z"; FB_U <- NULL; FB_W <- NULL

# ---- Collapsed exact line draw ------------------------------------------------------------------------------------------------
# Target (z integrated out; lambda, sigma fixed):  pi(theta) ∝ exp{ -(1/sigma) sum_i rho_tau(y_i - theta_i) - lambda ||D theta||_1 }.
# Along the line theta + t u (u a FIXED direction), with e = y - theta, d = D theta, w = D u,
#   log f(t) = -(1/sigma) sum_i rho_tau(e_i - t u_i) - lambda sum_j |d_j + t w_j|
# is concave and piecewise linear in t, with breakpoints e_i/u_i (slope drops by |u_i|/sigma) and -d_j/w_j (drops by 2 lambda |w_j|).
# So f is piecewise exponential and is sampled exactly: segment masses in closed form, then inversion inside the segment. No MH,
# no tuning constant.  A box constraint on theta (joint sampler) only truncates t to an interval [lo, hi].
# wrong = "slope": test hook, the prior drop is taken as lambda |w_j| instead of 2 lambda |w_j| (must fail).
line_draw <- function(e, u, d, w, tau, sigma, lambda, lo = -Inf, hi = Inf, wrong = "") {
  iu <- u != 0; iw <- w != 0
  bp <- c(e[iu] / u[iu], -d[iw] / w[iw])
  pf <- if (identical(wrong, "slope")) 1 else 2
  dr <- c(abs(u[iu]) / sigma, pf * lambda * abs(w[iw]))
  S0 <- sum(ifelse(u[iu] > 0, tau, 1 - tau) * abs(u[iu])) / sigma + (pf / 2) * lambda * sum(abs(w[iw]))   # slope at t -> -Inf
  o <- order(bp); bp <- bp[o]; dr <- dr[o]
  sL <- S0 - sum(dr[bp <= lo]); keep <- bp > lo & bp < hi
  bk <- bp[keep]; nb <- length(bk); sl <- c(sL, sL - cumsum(dr[keep]))          # slopes of the nb + 1 intervals cut by the kept breakpoints
  xs <- c(lo, bk, hi)                                                         # interval i = (xs[i], xs[i + 1]), i = 1..nb + 1
  x0 <- xs[-(nb + 2L)]; x1 <- xs[-1L]; fin0 <- is.finite(x0); fin1 <- is.finite(x1); both <- fin0 & fin1
  dx <- ifelse(both, x1 - x0, 0)
  f0 <- c(0, cumsum(sl * dx))[seq_len(nb + 1L)]                                # log f at the left end of interval i (at the right end if the left is -Inf)
  sd_ <- sl * dx
  lm <- ifelse(both,
          ifelse(abs(sd_) < 1e-12, f0 + log(dx), f0 + pmax(sd_, 0) + log(-expm1(-abs(sd_))) - log(abs(sl))),
          f0 - log(abs(sl)))                                                    # tails: slope > 0 on the left, < 0 on the right
  if (nb == 0L && !fin0[1] && !fin1[1]) stop("line_draw: improper line conditional (u = 0 and D u = 0?)")
  if (any(is.nan(lm) | lm == Inf) || any((!fin0 & sl <= 0) | (fin0 & !fin1 & sl >= 0))) stop("line_draw: non-integrable tail")
  i <- sample.int(nb + 1L, 1L, prob = exp(lm - max(lm)))
  U <- runif(1); s <- sl[i]
  if (both[i]) {
    if (abs(sd_[i]) < 1e-12) x0[i] + U * dx[i]
    else if (s > 0) x1[i] + log1p(U * expm1(-sd_[i])) / s                      # distance back from the right end ~ truncated Exp(s)
    else x0[i] - log1p(U * expm1(sd_[i])) / (-s)
  } else if (!fin0[i]) x1[i] + log(U) / s else x0[i] + log(U) / s
}
# One systematic scan of collapsed line draws over the columns of U (W = D U, with exact zeros for null-space columns).
line_sweep <- function(theta, y, tau, sigma, lambda, order, U, W, wrong = "") {
  e <- y - theta; d <- diff(theta, differences = order + 1L)
  for (k in seq_len(ncol(U))) {
    t <- line_draw(e, U[, k], d, W[, k], tau, sigma, lambda, wrong = wrong)
    theta <- theta + t * U[, k]; e <- e - t * U[, k]; d <- d + t * W[, k]
  }
  theta
}
# Directions: the q smoothest eigenvectors of D'D (ascending eigenvalue). The first order + 1 are replaced by the orthonormal
# polynomial basis of null(D), with W = 0 exactly.  Dense eigen, once per n (experiments only; see PROPOSAL for the O(n q) rule).
fb_Dmat <- function(n, order) diff(diag(n), differences = order + 1L)
fb_modes <- function(n, order, q = n) {
  D <- fb_Dmat(n, order); ev <- eigen(crossprod(D), symmetric = TRUE)
  idx <- rev(seq_len(n)); V <- ev$vectors[, idx, drop = FALSE]; mu <- pmax(ev$values[idx], 0)
  x <- (seq_len(n) - (n + 1) / 2) / n; Q <- qr.Q(qr(outer(x, 0:order, "^")))
  V[, seq_len(order + 1L)] <- Q; mu[seq_len(order + 1L)] <- 0
  V <- V[, seq_len(q), drop = FALSE]; W <- D %*% V; W[, seq_len(order + 1L)] <- 0
  list(U = V, W = W, mu = mu[seq_len(q)])
}
ess <- function(v) as.numeric(coda::effectiveSize(v))
# Stable-numerics variant of the fused move (prox_fable.cpp in this folder; a copy of the branch kernel with two changes: the ADMM
# system is first factorised WITHOUT a ridge, and the Hastings norms are ||L'v||^2 with the factor L used for the noise).
# fb_use_stable() rebinds pmala_move in this session only.
fb_use_stable <- function() {
  Rcpp::sourceCpp(file.path(WT, "engineering/E21_Hier_Lambda/advisers/fable/prox_fable.cpp"), env = globalenv(),
                  cacheDir = file.path(tempdir(), "fable_cpp"))
  assign("pmala_move", pmala_move_fable, envir = globalenv())
}
# C++ line draw (line_fable.cpp): line_draw_c, line_sweep_c.  FB_LINE_CPP = TRUE makes Block 1c use line_sweep_c.
fb_load_line <- function() Rcpp::sourceCpp(file.path(WT, "engineering/E21_Hier_Lambda/advisers/fable/line_fable.cpp"), env = globalenv(),
                                           cacheDir = file.path(tempdir(), "fable_line"))
