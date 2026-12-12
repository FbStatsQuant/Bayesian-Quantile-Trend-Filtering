# E48 (ED 12-11, Felipe: "re run [the growth application] but update our info, we have a different prior now").
# Minimal GROUPED port of the harness sampler H (engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R,
# gibbs_pmala_aug), restricted to the H+P2 path of E33 air_fit(): prior_scale "none", hyper "p2", sigma learned, rough "none",
# square-root metric, collapsed line draws, ASIS (asis_q "fixed"), warm start, init "data", no block / null-space / P4 / RP / P3 branches.
# H is NOT edited: this file is evaluated AFTER H (e48_load_H below) and only ADDS functions; every H helper it calls (draw_z, draw_sigma,
# warm_prox, asis_step, rtgamma_lower, line_basis, line_q_rule, asis_projector, pilot_fit, ...) is H's own, unchanged.
#
# Grouped data. Children i = 1..N sit at grid points g_i in 1..G (every grid point occupied); the trend theta has G coordinates.
#   * z_i stays per child (Block 2: e_i = y_i - theta[g_i]); sigma's conditional runs over all N children (shape a_sigma + 1.5 N).
#   * Given z, the Gaussian terms a_i/2 (theta_{g_i} - r_i)^2 (a_i = 1/(t2 sigma z_i), r_i = y_i - psi z_i) sum within a grid point to
#     A_s/2 (theta_s - R_s)^2 + const, A_s = sum a_i, R_s = sum (a_i / A_s) r_i (the A-weighted mean). Every theta-conditional step that
#     H feeds with (a, r) (P-MALA, warm_prox, ASIS, cmap) gets (A, R) instead. With one child per grid point A = a and R = r BITWISE
#     (a_i / a_i = 1 exactly), which is what makes T1 (identical draws) possible.
#   * The collapsed line draw needs per-child residuals: line_draw_c (the H01 kernel's exported line_core) is called per direction with
#     e (length N) and u = U[g, k] (length N), d = D theta and w = D U[, k] (length m); theta (G), e (N), d (m) are updated as line_sweep_c does.
#   * pilot_fit runs on the children sorted by age (the caller passes them in that order; g must be non-decreasing); theta0 at a grid point is
#     the mean of the pilot curve over its children and sigma0 is the mean check loss at theta0[g]. With one child per grid point this is
#     H's pilot fit bitwise.
#   * n: m = G - k - 1 and the line-count rule use G (structural). The prior rate b0 n^-(k+1) and the floor ell_n = kappa n^(k+1/2) use
#     n_prior (default G; Felipe may rule n_prior = N, the number of children).
# Every line that differs from H's gibbs_pmala_aug (other than deleted branches, listed at the top of gibbs_grp) is marked # [grp].

# ---- Loading H the E33 way (air_run.R's library: air_load_H, air_fit, air_prior_args ...) ---------------------------------------------
# Loading H overwrites the globals n, tau, seed, order (memory "H load clobbers globals"): callers pass everything explicitly.
e48_load_H <- function(code, kappa) {                                          # [grp] new helper (E45 pattern)
  ar <- file.path(code, "engineering", "E33_Air_Sampler", "air_run.R"); lines <- readLines(ar); main_at <- grep("^# ---- Main", lines)
  stopifnot(length(main_at) == 1L); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
  md5 <- air_load_H(code)                                                      # H + the H01 kernel (line_draw_c, line_sweep_c, pmala_move_sqrt)
  stopifnot(exists("line_draw_c"), exists("line_sweep_c"), exists("pmala_move_sqrt"))
  assign("KAPPA", kappa, envir = globalenv())                                  # harness_priors' P2 floor_kappa and ell_n() read KAPPA
  md5
}

# ---- Grouped pieces ---------------------------------------------------------------------------------------------------------------
agg_ar_grp <- function(y, z, sigma, cst, g, G) {                               # [grp] per-grid-point (A, R) of the per-child (a, r)
  a_i <- 1 / (cst$t2 * sigma * z); r_i <- y - cst$psi * z                      #       (same expressions as H's pmala_step)
  A <- as.numeric(rowsum(a_i, g, reorder = TRUE)); stopifnot(length(A) == G)
  list(a = A, r = as.numeric(rowsum((a_i / A[g]) * r_i, g, reorder = TRUE)))
}
pilot_grp <- function(y, g, tau, G) {                                          # [grp] pilot_fit on the age-sorted children, then per grid point
  pf <- pilot_fit(y, tau)
  th0 <- as.numeric(rowsum(pf$theta[, 1], g, reorder = TRUE)) / tabulate(g, G)
  list(theta = th0, sigma = mean(rho_tau(y - th0[g], tau)), window = pf$window)
}
pmala_step_grp <- function(theta, a, r, lambda, sigma, delta, cst, order, metric = "curv", c_fixed = 0,   # [grp] H's pmala_step with
                           rho = NULL, iters = 200L, mh = TRUE, kappa = 1, tol = 0, sqrtm = FALSE) {    # (a, r) passed in (aggregated)
  gamma <- delta / 2
  M <- metric_dc(metric, a, lambda, c_fixed, kappa, cap = if (sqrtm) Inf else 1e8); d <- M$d; c <- M$c
  if (is.null(rho)) rho <- 0.1 * (mean(d) + c) / gamma
  stopifnot(isTRUE(mh))                                                        # [grp] the ULA diagnostic branch is not ported
  mv <- (if (sqrtm) pmala_move_sqrt else pmala_move)(theta, a, r, lambda, gamma, d, c, order, rho, iters, tol, rnorm(length(theta)), delta)
  prop <- mv$prop
  log_alpha <- (U_cond(theta, a, r, lambda, order) - U_cond(prop, a, r, lambda, order)) + (mv$q_fwd - mv$q_rev) / (2 * delta)
  if (!is.finite(log_alpha)) log_alpha <- -Inf
  accept <- log(runif(1)) < log_alpha
  list(theta = if (accept) prop else theta, accept = accept, log_alpha = min(0, log_alpha))
}
# [grp] line_sweep_c with per-child residuals: one systematic scan over the columns of U, each an exact collapsed draw by line_draw_c.
# Same arithmetic as line_sweep_c (stencil sums in the same order, the same t * u updates), so with g = 1..n it returns line_sweep_c's theta.
line_stencil <- function(p) { st <- 1; for (k in seq_len(p)) { t <- numeric(length(st) + 1L)
  for (i in seq_along(st)) { t[i] <- t[i] - st[i]; t[i + 1L] <- t[i + 1L] + st[i] }; st <- t }; st }
line_sweep_grp <- function(theta, y, g, tau, sigma, lambda, order, U, W, Ug) {
  G <- length(theta); p <- order + 1L; m <- G - p; st <- line_stencil(p)
  th <- theta; e <- y - th[g]
  d <- numeric(m); for (l in 0:p) d <- d + st[l + 1L] * th[seq_len(m) + l]
  for (k in seq_len(ncol(U))) {
    t <- line_draw_c(e, Ug[, k], d, W[, k], tau, sigma, lambda, -Inf, Inf)
    th <- th + t * U[, k]; e <- e - t * Ug[, k]; d <- d + t * W[, k]
  }
  th
}

# ---- Grouped Gibbs sampler (H's gibbs_pmala_aug, H+P2 path) ---------------------------------------------------------------------------
# Deleted branches of H (refused by the stopifnot below): hyper other than "p2" (fixed, gamma_rate, p1, p3, p4, p4eff, rp) and their
# init guards, rough "m1"/"m2", block moves, null_gibbs, lambda_fixed, sigma_fixed, init other than "data", prior_scale "sigma", mh FALSE,
# metric_sqrt FALSE with line draws, and the test hooks. The retained code is H's, line for line, with the [grp] changes.
gibbs_grp <- function(y, tau, order = 2L, a0, b0, a_sigma, b_sigma,
                      gibbs_iter, gibbs_burn, delta_init, lambda_init,
                      adapt_target, adapt_gain, adapt_kappa, delta_bounds,
                      control, metric = "curv", c_fixed = 0, rho = NULL, iters = 200L,
                      mh = TRUE, adapt = TRUE, init = "y", warm = 0L, gamma_warm = 1e3,
                      prior_scale = "sigma", cmap = FALSE, kappa = 1, adapt_all = FALSE, K = 1L, asis = FALSE,
                      tol = 0, asis_q = "auto", block = 0L, block_mode = "mala",
                      verbose = TRUE, warm_lam = warm_lambda, guard = sigma_guard,
                      hyper = "fixed", metric_sqrt = FALSE, line_q = 0L, line_c = 0, floor_kappa = 1e-4,
                      sigma_fixed = NULL, rough = "none",
                      g = NULL, n_prior = NULL) {                                # [grp] g: grid point of each child; n_prior: n in the prior
  N <- length(y); if (is.null(g)) g <- seq_len(N)                              # [grp]
  g <- as.integer(g); G <- max(g)                                              # [grp]
  stopifnot(length(g) == N, all(g >= 1L), all(tabulate(g, G) > 0L), !is.unsorted(g))   # [grp] every grid point occupied; children in g order
  n_prior <- n_prior %||% G                                                    # [grp]
  stopifnot(hyper == "p2", prior_scale == "none", identical(init, "data"), is.null(sigma_fixed), rough == "none", block == 0L,   # [grp]
            isTRUE(mh), is.numeric(floor_kappa), floor_kappa >= 0, isTRUE(metric_sqrt) || line_q == 0L)                         # [grp] H+P2 only
  flr <- TRUE                                                                  # [grp] hyper "p2" (H: flr <- hyper %in% c("p1", "p2", "p3"))
  p4ell <- p4_floor(n_prior, order, floor_kappa)                               # [grp] n_prior (H: length(y))
  b <- b0 * n_prior^(-(order + 1))                                             # [grp] n_prior (H: b0 * length(y)^(-(order + 1)) under p2)
  stopifnot(line_q == 0L || (line_q > order + 1L && line_q <= G), !isTRUE(metric_sqrt) || metric == "curv",   # [grp] G (H: length(y))
            !isTRUE(metric_sqrt) || (isTRUE(mh) && exists("pmala_move_sqrt")), line_q == 0L || exists("line_draw_c"))    # [grp] line_draw_c
  stopifnot(is.numeric(line_c), length(line_c) == 1L, is.finite(line_c), line_c >= 0, line_c == 0 || line_q > 0L)
  line_q_burn <- as.integer(line_q); line_lam_tilde <- NA_real_; line_sig_tilde <- NA_real_
  LB <- if (line_q > 0L) line_basis(G, order, as.integer(line_q)) else NULL    # [grp] G
  Ug <- if (!is.null(LB)) LB$U[g, , drop = FALSE] else NULL                    # [grp] per-child directions u[g_i]
  q_grid <- asis_q_grid(G, order, asis_q)                                      # [grp] G
  Ps <- if (asis) lapply(q_grid, function(q) asis_projector(G, q, order)) else NULL   # [grp] G
  n <- G; m <- n - order - 1L                                                  # [grp] n = G: m = G - k - 1
  cst <- ald_const(tau)
  pf <- pilot_grp(y, g, tau, G); sigma0 <- pf$sigma                            # [grp] pilot on the age-sorted children
  theta  <- pf$theta                                                           # [grp] (H: pf$theta[, 1])
  sigma  <- sigma0
  z      <- draw_z(y - theta[g], tau, sigma)                                   # [grp] per child
  lambda <- if (is.null(lambda_init)) m else lambda_init
  if (flr) lambda <- max(lambda, 1.01 * p4ell)
  delta  <- delta_init
  keep <- gibbs_iter - gibbs_burn
  lam_acc_s <- rep(NA, gibbs_iter)
  theta_s  <- matrix(NA_real_, keep, n); cmap_sum <- numeric(n)
  lambda_s <- sigma_s <- delta_s <- acc_s <- SD_s <- b_s <- numeric(gibbs_iter)
  n_acc <- 0L
  warm_fb <- warm_ipm_bad <- guard_s <- integer(gibbs_iter)
  hold <- lambda_hold_until(warm, gibbs_burn, warm_lam)
  t0 <- proc.time()[["elapsed"]]
  for (it in seq_len(gibbs_iter)) {
    lam_eff <- lambda                                                          # [grp] prior_scale "none"
    if (it <= warm) {
      ar <- agg_ar_grp(y, z, sigma, cst, g, G); a <- ar$a; r <- ar$r           # [grp] aggregated (a, r)
      wp <- warm_prox(theta, a, r, lam_eff, gamma_warm, order, rep(-Inf, n), rep(Inf, n), 2L * iters)
      theta <- wp$theta; warm_fb[it] <- wp$fallback; warm_ipm_bad[it] <- isTRUE(wp$ipm_conv == 0)
      st <- list(theta = theta, accept = NA, log_alpha = NA)
    } else {
      acc_k <- la_k <- numeric(K)
      ar <- agg_ar_grp(y, z, sigma, cst, g, G)                                 # [grp] (z, sigma) fixed over the K moves
      for (kk in seq_len(K)) {
        st <- pmala_step_grp(theta, ar$a, ar$r, lam_eff, sigma, delta, cst, order, metric, c_fixed, rho, iters, mh, kappa, tol,   # [grp]
                             sqrtm = isTRUE(metric_sqrt))
        theta <- st$theta; acc_k[kk] <- st$accept; la_k[kk] <- exp(st$log_alpha)
      }
      st <- list(theta = theta, accept = mean(acc_k), log_alpha = log(mean(la_k)))
    }
    if (!is.null(LB) && it > warm)
      theta <- line_sweep_grp(theta, y, g, tau, sigma, lam_eff, order, LB$U, LB$W, Ug)   # [grp] per-child residuals
    n_acc <- n_acc + if (is.na(st$accept)) 0 else st$accept
    z      <- draw_z(y - theta[g], tau, sigma)                                 # [grp] Block 2, per child
    SD     <- sum(abs(Dtheta(theta, order)))
    if (it > hold)
      lambda <- rtgamma_lower(a0 + m, b + SD, p4ell)                           # Block 3 under P2: exact truncated Gamma
    if (asis && it > max(warm, hold)) {
      ar <- agg_ar_grp(y, z, sigma, cst, g, G); Pq <- Ps[[(it - 1L) %% length(Ps) + 1L]]   # [grp] aggregated (a, r)
      as_ <- asis_step(theta, lambda, ar$a, ar$r, a0, b, Pq, order, lprior = NULL, eta_lo = log(p4ell))   # [grp] ar$a, ar$r
      lambda <- as_$lambda; theta <- as_$theta
      SD <- sum(abs(Dtheta(theta, order)))
    }
    sigma  <- draw_sigma(y, theta[g], z, cst, a_sigma, b_sigma, lambda_SD = 0, m = 0)   # [grp] Block 4 over the N children
    if (it <= gibbs_burn && is.finite(guard) && is.finite(sigma) && sigma > guard * sigma0) {
      sigma <- sigma0; guard_s[it] <- 1L }
    if (adapt && it > warm && (adapt_all || it <= gibbs_burn)) {
      delta <- exp(log(delta) + adapt_gain * it^(-adapt_kappa) * (exp(st$log_alpha) - adapt_target))
      delta <- min(max(delta, delta_bounds[1]), delta_bounds[2])
    }
    if (!is.finite(sigma) || !is.finite(lambda) || !all(is.finite(theta)))
      stop(sprintf("non-finite state at sweep %d: sigma %g lambda %g theta finite %d", it, sigma, lambda, all(is.finite(theta))))
    lambda_s[it] <- lambda; b_s[it] <- b; sigma_s[it] <- sigma; delta_s[it] <- delta; acc_s[it] <- st$accept; SD_s[it] <- SD
    if (it > gibbs_burn) {
      theta_s[it - gibbs_burn, ] <- theta
      if (cmap) { ar <- agg_ar_grp(y, z, sigma, cst, g, G); a <- ar$a; r <- ar$r   # [grp] aggregated (a, r)
        cmap_sum <- cmap_sum + prox_T(theta, a, r, lam_eff, gamma_warm, a, 0, order, rho = median(a), iters = 2L * iters) }
    }
    if (line_c > 0 && it == gibbs_burn) {
      w0 <- max(warm, hold); w <- seq.int(w0 + (gibbs_burn - w0) %/% 2L + 1L, gibbs_burn)
      stopifnot(gibbs_burn > w0)
      line_lam_tilde <- median(lambda_s[w])
      line_q <- line_q_rule(n, order, line_lam_tilde, line_c); LB <- line_basis(n, order, line_q)   # n = G
      Ug <- LB$U[g, , drop = FALSE]                                            # [grp]
      line_sig_tilde <- median(sigma_s[w])
    }
    if (verbose && it %% 500 == 0)
      cat(sprintf("it %5d | acc %.3f | delta %.2e | lambda %8.2f | sigma %.4f | %.0fs\n",
                  it, n_acc / it, delta, lambda, sigma, proc.time()[["elapsed"]] - t0))
  }
  list(theta = theta_s, theta_cmap = if (cmap) cmap_sum / keep else NULL,
       lambda = lambda_s, b = b_s, hyper = hyper, null_gibbs = FALSE, metric_sqrt = isTRUE(metric_sqrt), line_q = as.integer(line_q),
       line_c = line_c, line_q_burn = line_q_burn, line_lambda_tilde = line_lam_tilde, line_sigma_tilde = line_sig_tilde,
       lambda_acc = mean(lam_acc_s[(gibbs_burn + 1):gibbs_iter]),
       p4_floor = p4ell, p4_beta = NA_real_, prior_rate = b, sigma = sigma_s, delta = delta_s, acc = acc_s, SD = SD_s,
       acc_post = mean(acc_s[(gibbs_burn + 1):gibbs_iter]), delta_final = delta, adapt = adapt, adapt_all = adapt_all,
       sigma_fixed = NULL, lambda_fixed = NULL, floor_kappa = floor_kappa,
       asis_q_grid = if (asis) q_grid else NULL, rough = rough,
       acc_block = rep(NA_real_, gibbs_iter), acc_block_post = NA, s_block = rep(1, length(q_grid)),
       final = list(theta = theta, z = z, sigma = sigma, lambda = lambda, b = b), seconds = proc.time()[["elapsed"]] - t0,
       warm_fallback = warm_fb, warm_ipm_unconverged = warm_ipm_bad, sigma_guard = guard_s, sigma0 = sigma0, lambda_hold_until = hold,
       n_ipm_fallback = sum(warm_fb), n_sigma_guard = sum(guard_s),
       G = G, N = N, n_prior = n_prior)                                         # [grp]
}

# ---- The E33 sampler call, grouped ----------------------------------------------------------------------------------------------------
# air_fit()'s base_args verbatim (E33 air_run.R), plus g and n_prior. P2's prior args come from harness_priors via air_prior_args with
# n = n_prior (b0 = 1, floor_kappa = KAPPA). Chain c starts at LAMBDA_MULT[c + 1] * ell_n(n_prior).
grp_fit <- function(y, g, tau, chain, iter, burn, chain_seed, line_c = 1.1, n_prior = max(g), fun = gibbs_grp, lambda_start = NULL) {   # [grp]
  order <- 2L; ell <- ell_n(n_prior, order); lam0 <- lambda_start %||% (LAMBDA_MULT[chain + 1L] * ell)   # [grp] n_prior; lambda_start: T2 (kappa 0)
  pargs <- air_prior_args("P2", n_prior, order)                                # [grp] n_prior
  invisible(line_basis(max(g), order, 40L))                                    # cache H's basis (as air_fit; no RNG)
  RNGkind("Mersenne-Twister", "Inversion", "Rejection"); set.seed(chain_seed)
  base_args <- list(y, tau, order = order, a_sigma = .1, b_sigma = .1, gibbs_iter = as.integer(iter), gibbs_burn = as.integer(burn),
    delta_init = delta_init, lambda_init = lam0, adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa,
    delta_bounds = delta_bounds, control = tf_control, metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter, mh = mh_correct,
    adapt = TRUE, init = theta_init, warm = 200L, gamma_warm = gamma_warm, prior_scale = "none", cmap = FALSE, kappa = kappa_metric,
    adapt_all = FALSE, K = K_theta, asis = TRUE, tol = admm_tol, asis_q = "fixed", block = 0L, block_mode = block_mode, verbose = FALSE,
    metric_sqrt = TRUE, line_q = 40L, line_c = line_c, sigma_fixed = NULL, rough = "none")
  if (identical(fun, gibbs_grp)) base_args <- c(base_args, list(g = g, n_prior = n_prior))   # [grp]
  t0 <- proc.time()[["elapsed"]]
  fit <- tryCatch(do.call(fun, c(base_args, pargs)), error = function(e) e)
  list(fit = fit, seconds = proc.time()[["elapsed"]] - t0, lambda_start = lam0, ell = ell, prior_args = pargs, chain_seed = chain_seed,
       n_prior = n_prior)
}
