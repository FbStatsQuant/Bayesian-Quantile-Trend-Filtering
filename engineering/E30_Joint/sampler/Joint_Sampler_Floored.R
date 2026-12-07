# =============================================================================
# E30 (12-06): the FLOORED joint (multi-quantile, non-crossing) sampler. Spec: engineering/E30_Joint/DESIGN_SPEC.md (v1.3).
#
# Target: 1{theta_1 <= ... <= theta_J} prod_j pi_j(theta_j, z_j, lambda_j, sigma_j | y), each pi_j the E-T21 harness individual model at
# tau_j (raw lambda, prior_scale "none", k = 2), the SAME lambda prior at every level, independent across levels, taken from one
# harness_priors.R entry (P2 now: Gamma(1, n^-3) on [ell_n, Inf), ell_n = 1e-4 n^(5/2)); sigma_j ~ IG(0.1, 0.1) learned or fixed.
#
# Every ported piece is the harness sampler's OWN code: e30_setup() evaluates engineering/E_T21_Harness/sampler/
# Individual_Sampler_PMALA_Augmented_h.R up to "# ---- Main" (as harness_run.R does) into the global environment, so pilot_fit,
# warm_prox, rinvgauss, draw_z, draw_sigma, pmala_step, asis_step, asis_projector, asis_q_grid, line_basis, line_q_rule, rtgamma_lower,
# p4_* and rp_* are H's. This file adds only the box versions and the joint loop:
#   pmala_box_sqrt_step   box P-MALA, uncapped square-root metric (kernel pmala_box_move_sqrt, prox_box_sqrt.cpp)
#   line draws            line_sweep_box_c (prox_box_sqrt.cpp): per-direction [lo, hi] from the current trend
#   asis_box_step_f       floored ASIS on the spline cycle, restricted to the box, spline-rank Jacobian kept
#   draw_z_e30            z without the harness clamp; overflow guard stops the run (z_guard = "stop")
#   gibbs_joint_floored   the joint sweep (levels in order; per level H's block order, box held fixed for the whole level update)
# J = 1 dispatches to H's routines (bit-identical to gibbs_pmala_aug); force_box = TRUE sends J = 1 through the box code with +-Inf bounds.
# Regression mode (spec 3.5b): metric_sqrt = FALSE, line_q = 0, z_mode = "harness", adapt_all = TRUE, hyper "fixed" reproduces the old
# joint sampler method/joint/Joint_Sampler_PMALA_Augmented.R bit for bit.
# Exactness claim: retained phase only (spec section 5). Hard checks: ordering after every trend submove, the floor after both penalty
# moves; a violation stops the run (test hooks switch off only the check their WRONG control removes).
# =============================================================================

`%||%` <- function(a, b) if (is.null(a)) b else a

# ---- Setup: H's definitions, the kernels (H01 unbounded + box via H's loader), then the E30 box kernel -------------------------------
# code_dir layout (stage_code.sh): method/individual/{Individual_Sampler_PMALA_Augmented_h.R, prox_admm_metric.cpp (H01)},
#                                  method/joint/{prox_box_metric.cpp, prox_box_sqrt.cpp, Joint_Sampler_Floored.R, Joint_Sampler_PMALA_Augmented.R}
e30_setup <- function(code_dir) {
  code_dir <- normalizePath(code_dir, winslash = "/", mustWork = TRUE)
  sdir <- file.path(code_dir, "method", "individual"); jdir <- file.path(code_dir, "method", "joint")
  sfile <- file.path(sdir, "Individual_Sampler_PMALA_Augmented_h.R")
  lines <- readLines(sfile); main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
  old <- setwd(sdir); on.exit(setwd(old), add = TRUE)
  eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
  options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir()))
  stopifnot(identical(get("load_prox_cpp", globalenv())(file.path(sdir, "prox_admm_metric.cpp")), "sourceCpp"))   # MinGW fallback lacks sqrt/line kernels
  kern <- readLines(file.path(sdir, "prox_admm_metric.cpp")); stopifnot(any(grepl("E-T21 H01", kern, fixed = TRUE)))
  oldf <- Sys.getenv("PKG_CPPFLAGS", unset = NA)
  Sys.setenv(PKG_CPPFLAGS = sprintf('-I"%s" -I"%s"', jdir, sdir))
  on.exit(if (is.na(oldf)) Sys.unsetenv("PKG_CPPFLAGS") else Sys.setenv(PKG_CPPFLAGS = oldf), add = TRUE)
  bdir <- file.path(tempdir(), "e30_build"); dir.create(bdir, showWarnings = FALSE)   # build from its own folder: R CMD SHLIB would link
  file.copy(file.path(jdir, "prox_box_sqrt.cpp"), bdir, overwrite = TRUE)              # any stray .o objects left beside the other kernels
  Rcpp::sourceCpp(file.path(bdir, "prox_box_sqrt.cpp"), env = globalenv())
  invisible(list(sampler_md5 = unname(tools::md5sum(sfile)), kernel_md5 = unname(tools::md5sum(file.path(sdir, "prox_admm_metric.cpp"))),
                 box_md5 = unname(tools::md5sum(file.path(jdir, "prox_box_metric.cpp"))), e30_md5 = unname(tools::md5sum(file.path(jdir, "prox_box_sqrt.cpp")))))
}

box_ctrl_e30 <- c(method = 1, try_unbounded = 1, ipm_max_iter = 100, ipm_tol = 1e-8, trace = 0)   # the old joint's box_ctrl (J:135)
in_box <- function(theta, lower, upper) all(theta >= lower & theta <= upper)

# ---- z without the harness clamp (spec 3.6) -------------------------------------------------------------------------------------
# Same law and the same RNG calls as H draw_z (rinvgauss: n normals, n uniforms); no [1e-8, 1e4] clamp. Overflow guard: a non-finite or
# non-positive z, or a non-finite a_i = 1/(t2 sigma z_i), stops the run (z_guard "stop"); "log" substitutes the smallest z with finite a
# and counts it (production only, HQ approval). Returns z with attributes n_out (draws the harness clamp would have changed) and n_guard.
draw_z_e30 <- function(e, tau, sigma, z_guard = "stop") {
  ae <- pmax(abs(e), 1e-100)
  v  <- rinvgauss(length(e), mu = 1 / (tau * (1 - tau) * ae), lam = 1 / (2 * tau * (1 - tau) * sigma))
  z  <- 1 / v; t2s <- 2 / (tau * (1 - tau)) * sigma
  bad <- !(is.finite(z) & z > 0 & is.finite(1 / (t2s * z)))
  ng <- sum(bad)
  if (ng > 0L) {
    if (!identical(z_guard, "log")) stop(sprintf("draw_z_e30: overflow guard hit (%d draws; min |e| %.3g, sigma %.3g): run fails exactness", ng, min(abs(e)), sigma))
    z[bad] <- max(.Machine$double.xmin, 4 / (t2s * .Machine$double.xmax))
  }
  structure(z, n_out = sum(z < 1e-8 | z > 1e4), n_guard = ng)
}

# ---- Box P-MALA, square-root metric (spec 3.1) ------------------------------------------------------------------------------------
# Same R-side arithmetic and RNG order as H pmala_step(sqrtm = TRUE): xi = rnorm(n) inside the kernel call, then runif(1) only if the
# proposal is inside the box (support rejection consumes no uniform, as J pmala_box_step).
pmala_box_sqrt_step <- function(theta, y, z, lambda, sigma, delta, cst, order, lower, upper, c_fixed = 0, rho = NULL, iters = 150L,
                                kappa = 3, tol = 0, ctrl = box_ctrl_e30) {
  gamma <- delta / 2
  a <- 1 / (cst$t2 * sigma * z)
  r <- y - cst$psi * z
  M <- metric_dc("curv", a, lambda, c_fixed, kappa, cap = Inf); d <- M$d; c <- M$c
  if (is.null(rho)) rho <- 0.1 * (mean(d) + c) / gamma
  mv <- pmala_box_move_sqrt(theta, a, r, lambda, gamma, d, c, order, rho, iters, tol, rnorm(length(theta)), delta, lower, upper, ctrl)
  if (mv$outside) return(list(theta = theta, accept = FALSE, log_alpha = -Inf, outside = TRUE, ipm = mv$diag_fwd$outer))
  prop <- mv$prop
  log_alpha <- (U_cond(theta, a, r, lambda, order) - U_cond(prop, a, r, lambda, order)) + (mv$q_fwd - mv$q_rev) / (2 * delta)
  if (!is.finite(log_alpha)) log_alpha <- -Inf
  accept <- log(runif(1)) < log_alpha
  list(theta = if (accept) prop else theta, accept = accept, log_alpha = min(0, log_alpha), outside = FALSE,
       ipm = max(mv$diag_fwd$outer, mv$diag_rev$outer))
}
# Regression mode only: the old joint's capped box move (J pmala_box_step, verbatim arithmetic; B's pmala_box_move, zeta as J).
pmala_box_capped_step <- function(theta, y, z, lambda, sigma, delta, cst, order, lower, upper, c_fixed = 0, rho = NULL, iters = 150L,
                                  kappa = 3, tol = 0, zeta_scale = 1, ctrl = box_ctrl_e30) {
  gamma <- delta / 2
  a <- 1 / (cst$t2 * sigma * z); r <- y - cst$psi * z
  M <- metric_dc("curv", a, lambda, c_fixed, kappa, cap = 1e8); d <- M$d; c <- M$c
  rho_ <- if (is.null(rho)) 0.1 * (mean(d) + c) / gamma else rho; zeta <- zeta_scale * (a + d / gamma)
  mv <- pmala_box_move(theta, a, r, lambda, gamma, d, c, order, rho_, zeta, iters, tol, rnorm(length(theta)), delta, lower, upper, ctrl)
  if (mv$outside) return(list(theta = theta, accept = FALSE, log_alpha = -Inf, outside = TRUE, ipm = mv$diag_fwd$outer))
  prop <- mv$prop
  log_alpha <- (U_cond(theta, a, r, lambda, order) - U_cond(prop, a, r, lambda, order)) + (mv$q_fwd - mv$q_rev) / (2 * delta)
  if (!is.finite(log_alpha)) log_alpha <- -Inf
  accept <- log(runif(1)) < log_alpha
  list(theta = if (accept) prop else theta, accept = accept, log_alpha = min(0, log_alpha), outside = FALSE,
       ipm = max(mv$diag_fwd$outer, mv$diag_rev$outer))
}

# ---- Floored ASIS in the box (spec 3.3) -----------------------------------------------------------------------------------------
# phi = lambda / lambda' with lower <= p + phi v <= upper: an interval [phi_lo, phi_hi] in (0, Inf) (vectorised J asis_scale_domain;
# max / min are exact, so the endpoints equal J's loop).
asis_phi_domain <- function(p, v, lower, upper) {
  z0 <- v == 0
  if (any(z0 & (p < lower | p > upper))) return(c(Inf, -Inf))
  nz <- !z0; e1 <- (lower[nz] - p[nz]) / v[nz]; e2 <- (upper[nz] - p[nz]) / v[nz]
  c(max(0, pmin(e1, e2)), min(Inf, pmax(e1, e2)))
}
# Slice target on eta = log lambda' (H asis_step:343-345, bit for bit in the density expression): lprior NULL = Gamma(a0, b0) term, else
# lprior(eta) (incl. the d lambda / d eta Jacobian), plus the spline-rank Jacobian (q - k - 1) eta and ||e^eta D p + lambda D v||_1;
# range: the box interval in eta intersected with eta >= eta_floor, and lambda' = e^eta itself checked against ell (floor) so rounding
# cannot put lambda' below it; the reconstructed trend is checked against the box (never clipped). Empty / degenerate interval or a
# non-finite current density: unchanged (moved = FALSE). Same RNG call pattern as asis_step.
# Test hooks: ignore_box (WRONG control: the box is not imposed), ell = 0 with eta_floor = -Inf (WRONG control: the floor is not imposed).
asis_box_step_f <- function(theta, lambda, a, r, a0, b0, P, order, lower, upper, lprior = NULL, eta_floor = -Inf, ell = 0,
                            w = 1, max_steps = 30L, q_jac = attr(P, "q"), ignore_box = FALSE) {
  th_par <- P(theta); th_perp <- theta - th_par; k <- order
  if (isTRUE(attr(P, "poly"))) { Dp <- 0; Dv <- 0 } else { Dp <- diff(th_par, differences = k + 1L); Dv <- diff(th_perp, differences = k + 1L) }
  unchanged <- list(lambda = lambda, theta = theta, moved = FALSE)
  if (ignore_box) { lower <- rep(-Inf, length(theta)); upper <- rep(Inf, length(theta)) }
  dom <- asis_phi_domain(th_par, th_perp, lower, upper)
  if (!(dom[1] < dom[2]) || dom[2] <= 0) return(unchanged)
  eta0 <- log(lambda); eta_lo <- max(eta0 - log(dom[2]), eta_floor); eta_hi <- eta0 - log(dom[1])
  logf <- function(eta) {
    if (eta < eta_lo || eta > eta_hi) return(-Inf)
    lam <- exp(eta); if (lam < ell) return(-Inf)
    th <- th_par + (lambda / lam) * th_perp
    if (!in_box(th, lower, upper)) return(-Inf)
    (if (is.null(lprior)) (a0 + q_jac - k - 1) * eta - b0 * lam else lprior(eta) + (q_jac - k - 1) * eta) -
      sum(abs(lam * Dp + lambda * Dv)) - sum(a * (th - r)^2) / 2
  }
  y0 <- logf(eta0) - rexp(1)
  if (!is.finite(y0)) return(unchanged)
  L <- eta0 - runif(1) * w; U <- L + w; j <- floor(runif(1) * max_steps); kk <- max_steps - 1 - j
  while (j > 0 && logf(L) > y0) { L <- L - w; j <- j - 1 }
  while (kk > 0 && logf(U) > y0) { U <- U + w; kk <- kk - 1 }
  repeat { eta1 <- L + runif(1) * (U - L)
    if (logf(eta1) > y0) break
    if (eta1 < eta0) L <- eta1 else U <- eta1
    if (U - L < 1e-10) return(unchanged) }
  lam1 <- exp(eta1)
  list(lambda = lam1, theta = as.numeric(th_par + (lambda / lam1) * th_perp), moved = TRUE)
}

# P4 / RP start guard for the joint (spec 6c): if ANY level is a degree-k polynomial, move ALL levels 1e-3 of the way to y (order kept).
# J = 1: identical to H p4_init_guard.
joint_poly_guard <- function(theta, y, order) {
  if (!any(apply(theta, 2L, is_poly_k, order = order))) return(theta)
  if (is_poly_k(y, order)) stop("the data lie exactly on a polynomial of degree k: there is no trend to fit")
  theta + 1e-3 * (y - theta)
}

E30_HOOKS <- c("none", "asis_unfloored", "asis_unboxed", "lambda_untrunc", "line_unboxed", "line_wrong1")

# ---- The joint sampler ------------------------------------------------------------------------------------------------------------
gibbs_joint_floored <- function(y, tau_list, order = 2L, a0, b0, a_sigma = 0.1, b_sigma = 0.1, gibbs_iter, gibbs_burn,
                                delta_init = 0.2, lambda_init = NULL, adapt_target = 0.5, adapt_gain = 1, adapt_kappa = 0.6,
                                delta_bounds = c(1e-8, 100), c_fixed = 0, rho = NULL, iters = 150L, adapt = TRUE, warm = 200L,
                                gamma_warm = 1e4, kappa = 3, adapt_all = FALSE, K = 1L, asis = TRUE, tol = 0, asis_q = "fixed",
                                verbose = FALSE, warm_lam = "hold", guard = 10,
                                hyper = "p2", h_alpha = 1, h_beta = 1000, b_init = NULL, p4v = 1, p4kappa = NULL, p4beta = NULL,
                                floor_kappa = 1e-4, rp_alpha = 1, rough = "none", prior_scale = "none",
                                metric_sqrt = TRUE, line_q = 40L, line_c = 1.1, sigma_fixed = NULL,
                                z_mode = "noclamp", z_guard = "stop", ctrl = box_ctrl_e30, zeta_scale = 1, force_box = FALSE,
                                keep_every = 1L, keep_z = FALSE, test_hook = "none") {
  # ---- refusals and arms (spec 3.5)
  if (!identical(prior_scale, "none")) stop("E30: only prior_scale = 'none' (raw lambda) is supported")
  if (!identical(rough, "none")) stop("E30: rough moves (M1/M2) in the box are deferred (HQ R2); this arm needs rough = 'none'")
  if (!(hyper %in% c("fixed", "p1", "p2", "p3", "p4", "rp"))) stop("E30: hyper '", hyper, "' is not supported in the joint sampler (p4eff, gamma_rate refused)")
  stopifnot(test_hook %in% E30_HOOKS, z_mode %in% c("noclamp", "harness"), z_guard %in% c("stop", "log"),
            length(tau_list) >= 1L, all(diff(tau_list) > 0), all(tau_list > 0 & tau_list < 1), warm <= gibbs_burn, gibbs_burn < gibbs_iter,
            K >= 1L, keep_every >= 1L)
  n <- length(y); m <- n - order - 1L; J <- length(tau_list)
  hier <- hyper == "p3"; p4 <- hyper == "p4"; flr <- hyper %in% c("p1", "p2", "p3"); rp <- hyper == "rp"
  stopifnot(!flr || (is.numeric(floor_kappa) && floor_kappa >= 0))
  if (p4) { p4kappa <- p4kappa %||% 1e-2; p4beta <- p4beta %||% log(n); ell <- p4_floor(n, order, p4kappa); lp <- p4_lprior_eta(n, order, p4v, p4beta)
  } else { ell <- 0; lp <- NULL }
  if (rp) { rp_rho <- rp_knee(n, order, floor_kappa); rp_an <- rp_ramp(n); lp <- rp_lprior_eta(rp_rho, rp_an, rp_alpha) }
  if (flr) ell <- p4_floor(n, order, floor_kappa)
  hard_floor <- (flr || p4) && ell > 0
  b <- rep(if (hier) (b_init %||% b0) else if (hyper == "p2") b0 * n^(-(order + 1)) else b0, J)   # prior rate per level (H:675)
  # ---- hooks: which constraint a WRONG control removes (and which hard check is then off)
  hk_asis_floor <- test_hook != "asis_unfloored"; hk_asis_box <- test_hook != "asis_unboxed"
  hk_lam_trunc <- test_hook != "lambda_untrunc"; hk_line_box <- test_hook != "line_unboxed"; hk_line_wrong <- as.integer(test_hook == "line_wrong1")
  check_order <- hk_asis_box && hk_line_box; check_floor <- hard_floor && hk_asis_floor && hk_lam_trunc
  # ---- fixed pieces
  stopifnot(line_q == 0L || (line_q > order + 1L && line_q <= n), is.numeric(line_c), length(line_c) == 1L, line_c >= 0, line_c == 0 || line_q > 0L)
  q_grid <- asis_q_grid(n, order, asis_q)
  Ps <- if (asis) lapply(q_grid, function(q) asis_projector(n, q, order)) else NULL
  LB <- rep(list(if (line_q > 0L) line_basis(n, order, as.integer(line_q)) else NULL), J)
  line_q_j <- rep(as.integer(line_q), J); line_lam_tilde <- rep(NA_real_, J)
  cst <- lapply(tau_list, ald_const)
  dz <- if (z_mode == "harness") function(e, tau, sigma) draw_z(e, tau, sigma) else function(e, tau, sigma) draw_z_e30(e, tau, sigma, z_guard)
  n_z_out <- 0; n_z_guard <- 0
  zcount <- function(zz) { if (!is.null(attr(zz, "n_out"))) { n_z_out <<- n_z_out + attr(zz, "n_out"); n_z_guard <<- n_z_guard + attr(zz, "n_guard") }
                           as.numeric(zz) }
  # ---- init (H:707-734 per level, z drawn j = 1..J)
  pf <- pilot_fit(y, tau_list); sigma0 <- pf$sigma
  theta <- pf$theta; sigma <- sigma0
  z <- matrix(NA_real_, n, J); for (j in seq_len(J)) z[, j] <- zcount(dz(y - theta[, j], tau_list[j], sigma[j]))
  lambda <- rep_len(if (is.null(lambda_init)) m else lambda_init, J)
  if (p4) { lambda <- pmax(lambda, ell); theta <- joint_poly_guard(theta, y, order) }
  if (flr) lambda <- pmax(lambda, 1.01 * ell)
  rp_guard <- rp && m >= rp_alpha
  if (rp) { if (is.null(lambda_init)) lambda <- rep(rp_rho, J); stopifnot(all(is.finite(lambda) & lambda > 0)); if (rp_guard) theta <- joint_poly_guard(theta, y, order) }
  if (!is.null(sigma_fixed)) { sigma <- rep_len(sigma_fixed, J); stopifnot(all(sigma > 0))
    for (j in seq_len(J)) z[, j] <- zcount(dz(y - theta[, j], tau_list[j], sigma[j])) }
  stopifnot(all(theta[, -1] >= theta[, -J]))                                   # the pilot fit is ordered by construction
  delta <- rep(delta_init, J)
  keep <- length(seq(gibbs_burn + 1L, gibbs_iter, by = keep_every))
  theta_s <- array(NA_real_, c(keep, n, J)); kept <- 0L; z_s <- if (keep_z) array(NA_real_, c(keep, n, J)) else NULL
  lambda_s <- sigma_s <- delta_s <- acc_s <- SD_s <- out_s <- ipm_s <- asis_s <- b_s <- matrix(NA_real_, gibbs_iter, J)
  gap_s <- rep(NA_real_, gibbs_iter); n_line_single <- n_line_round <- integer(J); n_cross <- 0L; n_below_floor <- 0L
  warm_fb <- warm_ipm_bad <- guard_s <- matrix(0L, gibbs_iter, J)
  hold <- lambda_hold_until(warm, gibbs_burn, warm_lam)
  ninf <- rep(-Inf, n); pinf <- rep(Inf, n)
  chk_box <- function(th, lower, upper, it, j, what) {
    if (check_order) { if (!in_box(th, lower, upper)) stop(sprintf("ordering violated after %s at sweep %d, level %d (max violation %.3e)", what, it, j, max(lower - th, th - upper))) }
    else if (!in_box(th, lower, upper)) n_cross <<- n_cross + 1L }
  chk_floor <- function(lam, it, j, what) {
    if (hard_floor && lam < ell) { if (check_floor) stop(sprintf("floor violated after %s at sweep %d, level %d: lambda %.6g < ell %.6g", what, it, j, lam, ell))
                                   n_below_floor <<- n_below_floor + 1L } }
  t0 <- proc.time()[["elapsed"]]; t_warm <- t_burn <- NA_real_            # elapsed seconds at the end of the warm-up and of burn-in (phase timing only)
  for (it in seq_len(gibbs_iter)) {
    for (j in seq_len(J)) {
      lower <- if (j > 1L) theta[, j - 1L] else ninf                          # this sweep
      upper <- if (j < J) theta[, j + 1L] else pinf                           # previous sweep; [lower, upper] held for level j's update
      free <- (J == 1L) && !force_box
      th <- theta[, j]; zj <- z[, j]; sg <- sigma[j]; lam <- lambda[j]; dl <- delta[j]; cs <- cst[[j]]
      if (it <= warm) {                                                        # warm-up: conditional MAP in the box (burn-in device)
        a <- 1 / (cs$t2 * sg * zj); r <- y - cs$psi * zj
        wp <- warm_prox(th, a, r, lam, gamma_warm, order, lower, upper, 2L * iters)
        th <- wp$theta; warm_fb[it, j] <- wp$fallback; warm_ipm_bad[it, j] <- isTRUE(wp$ipm_conv == 0)
        st <- list(theta = th, accept = NA, log_alpha = NA, outside = NA, ipm = NA)
        chk_box(th, lower, upper, it, j, "warm-up step")
      } else {                                                                 # Block 1: K P-MALA moves at fixed (z, lambda, sigma, box)
        acc_k <- la_k <- out_k <- ipm_k <- numeric(K)
        for (kk in seq_len(K)) {
          st <- if (free) c(pmala_step(th, y, zj, lam, sg, dl, cs, order, "curv", c_fixed, rho, iters, TRUE, kappa, tol, sqrtm = isTRUE(metric_sqrt)), list(outside = FALSE, ipm = 0))
                else if (isTRUE(metric_sqrt)) pmala_box_sqrt_step(th, y, zj, lam, sg, dl, cs, order, lower, upper, c_fixed, rho, iters, kappa, tol, ctrl)
                else pmala_box_capped_step(th, y, zj, lam, sg, dl, cs, order, lower, upper, c_fixed, rho, iters, kappa, tol, zeta_scale, ctrl)
          th <- st$theta; acc_k[kk] <- st$accept; la_k[kk] <- exp(st$log_alpha); out_k[kk] <- st$outside; ipm_k[kk] <- st$ipm
        }
        st <- list(theta = th, accept = mean(acc_k), log_alpha = log(mean(la_k)), outside = mean(out_k), ipm = mean(ipm_k))
        chk_box(th, lower, upper, it, j, "P-MALA")
      }
      if ((p4 || rp_guard) && it == warm && j == J) {                         # P4 / RP: leave the warm-up non-polynomial, all levels at once
        theta[, j] <- th; theta <- joint_poly_guard(theta, y, order); th <- theta[, j]
        if (J > 1L) { lower <- theta[, J - 1L]                                 # E32 R1 fix (F1): the guard moved every level; refresh J's bound
                      if (!all(theta[, -1L] >= theta[, -J])) stop(sprintf("ordering violated by the polynomial guard at sweep %d", it)) } }
      if (!is.null(LB[[j]]) && it > warm) {                                    # Block 1c': collapsed exact line draws (z_j integrated out)
        if (free) th <- line_sweep_c(th, y, tau_list[j], sg, lam, order, LB[[j]]$U, LB[[j]]$W)
        else { ls <- line_sweep_box_c(th, y, tau_list[j], sg, lam, order, LB[[j]]$U, LB[[j]]$W, lower, upper, hk_line_wrong, as.integer(!hk_line_box))
               th <- ls$theta; n_line_single[j] <- n_line_single[j] + ls$n_single; n_line_round[j] <- n_line_round[j] + ls$n_round }
        chk_box(th, lower, upper, it, j, "line draws")
      }
      zj <- zcount(dz(y - th, tau_list[j], sg))                                # Block 2: z_j refreshed right after the line draws
      SD <- sum(abs(Dtheta(th, order)))
      if (it > hold) {                                                         # Block 3 (lambda held at its start until sweep `hold`)
        if (p4) { lam <- p4_lambda_step(lam, m, SD, n, order, p4v, p4beta, ell)$lambda
        } else if (flr) { lam <- if (hk_lam_trunc) rtgamma_lower(a0 + m, b[j] + SD, ell) else rgamma(1, shape = a0 + m, rate = b[j] + SD)
        } else if (rp) { lam <- rp_lambda_draw(m, SD, rp_rho, rp_an, rp_alpha)
        } else lam <- rgamma(1, shape = a0 + m, rate = b[j] + SD)
        chk_floor(lam, it, j, "the lambda block")
      }
      moved <- NA
      if (asis && it > max(warm, hold)) {                                      # Block 3b: floored ASIS in the box (new z_j, current sigma_j)
        a_ <- 1 / (cs$t2 * sg * zj); r_ <- y - cs$psi * zj; Pq <- Ps[[(it - 1L) %% length(Ps) + 1L]]
        eta_fl <- if (hk_asis_floor) log(ell) else -Inf
        as_ <- if (free) c(asis_step(th, lam, a_, r_, a0, b[j], Pq, order, lprior = lp, eta_lo = eta_fl), list(moved = TRUE))
               else asis_box_step_f(th, lam, a_, r_, a0, b[j], Pq, order, lower, upper, lprior = lp, eta_floor = eta_fl,
                                    ell = if (hk_asis_floor) ell else 0, ignore_box = !hk_asis_box)
        moved <- as_$moved; lam <- as_$lambda; th <- as_$theta; SD <- sum(abs(Dtheta(th, order)))
        chk_box(th, lower, upper, it, j, "ASIS"); chk_floor(lam, it, j, "ASIS")
      }
      if (hier && it > hold) b[j] <- draw_b_hyper(lam, a0, h_alpha, h_beta)  # Block 3c (P3)
      if (is.null(sigma_fixed)) {                                              # Block 4
        sg <- draw_sigma(y, th, zj, cs, a_sigma, b_sigma, lambda_SD = 0, m = 0)
        if (it <= gibbs_burn && is.finite(guard) && is.finite(sg) && sg > guard * sigma0[j]) { sg <- sigma0[j]; guard_s[it, j] <- 1L }
      }
      if (adapt && it > warm && (adapt_all || it <= gibbs_burn)) {             # delta_j: burn-in only (frozen after) unless adapt_all
        dl <- exp(log(dl) + adapt_gain * it^(-adapt_kappa) * (exp(st$log_alpha) - adapt_target))
        dl <- min(max(dl, delta_bounds[1]), delta_bounds[2])
      }
      if (!is.finite(sg) || !is.finite(lam) || !all(is.finite(th)))
        stop(sprintf("non-finite state at sweep %d, level %d: sigma %g lambda %g", it, j, sg, lam))
      chk_box(th, lower, upper, it, j, "the level update")                     # sweep-level stop (R5)
      theta[, j] <- th; z[, j] <- zj; sigma[j] <- sg; lambda[j] <- lam; delta[j] <- dl
      lambda_s[it, j] <- lam; sigma_s[it, j] <- sg; delta_s[it, j] <- dl; acc_s[it, j] <- st$accept; SD_s[it, j] <- SD; b_s[it, j] <- b[j]
      out_s[it, j] <- st$outside; ipm_s[it, j] <- st$ipm; asis_s[it, j] <- moved
    }
    if (it == warm) t_warm <- proc.time()[["elapsed"]] - t0
    if (it == gibbs_burn) t_burn <- proc.time()[["elapsed"]] - t0
    if (J > 1L) gap_s[it] <- min(theta[, -1L, drop = FALSE] - theta[, -J, drop = FALSE])
    if (it > gibbs_burn && (it - gibbs_burn - 1L) %% keep_every == 0L) { kept <- kept + 1L; theta_s[kept, , ] <- theta; if (keep_z) z_s[kept, , ] <- z }
    if (line_c > 0 && it == gibbs_burn) {                                      # E24 line rule, once per level, frozen (H:817-822)
      w0 <- max(warm, hold); w <- seq.int(w0 + (gibbs_burn - w0) %/% 2L + 1L, gibbs_burn); stopifnot(gibbs_burn > w0)
      for (j in seq_len(J)) { line_lam_tilde[j] <- median(lambda_s[w, j]); line_q_j[j] <- line_q_rule(n, order, line_lam_tilde[j], line_c)
                              LB[[j]] <- line_basis(n, order, line_q_j[j]) }
    }
    if (verbose && it %% 500 == 0)
      cat(sprintf("it %5d | acc %s | out %s | lambda %s | sigma %s | min gap %.3g | %.0fs\n", it,
                  paste(sprintf("%.2f", colMeans(acc_s[seq_len(it), , drop = FALSE], na.rm = TRUE)), collapse = "/"),
                  paste(sprintf("%.2f", colMeans(out_s[seq_len(it), , drop = FALSE], na.rm = TRUE)), collapse = "/"),
                  paste(sprintf("%.3g", lambda), collapse = "/"), paste(sprintf("%.3g", sigma), collapse = "/"), gap_s[it], proc.time()[["elapsed"]] - t0))
  }
  post <- (gibbs_burn + 1L):gibbs_iter
  list(tau = tau_list, theta = theta_s, z = z_s, lambda = lambda_s, sigma = sigma_s, delta = delta_s, acc = acc_s, SD = SD_s, b = b_s,
       outside = out_s, ipm = ipm_s, asis_moved = asis_s, min_gap = gap_s, min_gap_post = if (J > 1L) min(gap_s[post]) else NA_real_,
       acc_post = colMeans(acc_s[post, , drop = FALSE]), outside_post = colMeans(out_s[post, , drop = FALSE]),
       ipm_post = colMeans(ipm_s[post, , drop = FALSE], na.rm = TRUE), asis_moved_post = colMeans(asis_s[post, , drop = FALSE], na.rm = TRUE),
       delta_final = delta, line_q = line_q_j, line_q_burn = as.integer(line_q), line_c = line_c, line_lambda_tilde = line_lam_tilde,
       hyper = hyper, ell = ell, prior_rate = b, floor_kappa = if (flr) floor_kappa else NA_real_, asis_q_grid = if (asis) q_grid else NULL,
       n_line_single = n_line_single, n_line_round = n_line_round, n_z_outside_harness_clamp = n_z_out, n_z_guard = n_z_guard,
       n_cross_hooked = n_cross, n_below_floor_hooked = n_below_floor, test_hook = test_hook, z_mode = z_mode, metric_sqrt = isTRUE(metric_sqrt),
       final = list(theta = theta, z = z, sigma = sigma, lambda = lambda, b = b, delta = delta), seconds = proc.time()[["elapsed"]] - t0, seconds_warm = t_warm, seconds_burn = t_burn,
       warm_fallback = warm_fb, warm_ipm_unconverged = warm_ipm_bad, sigma_guard = guard_s, sigma0 = sigma0, lambda_hold_until = hold,
       n_ipm_fallback = colSums(warm_fb), n_sigma_guard = colSums(guard_s), keep_every = keep_every)
}

# ---- Crossing metrics (as J crossing_metrics): est n x J; draws keep x n x J -------------------------------------------------------
crossing_metrics_e30 <- function(est, draws = NULL) {
  J <- ncol(est); if (J < 2L) return(data.frame())
  do.call(rbind, lapply(seq_len(J - 1L), function(j) {
    v <- est[, j] - est[, j + 1L]
    row <- data.frame(j1 = j, j2 = j + 1L, n_cross = sum(v > 0), max_violation = max(0, max(v)), min_gap_est = min(-v))
    if (!is.null(draws)) { dv <- draws[, , j + 1L] - draws[, , j]; row$draws_any_cross <- mean(apply(dv < 0, 1L, any)); row$draws_min_gap <- min(dv) }
    row }))
}
