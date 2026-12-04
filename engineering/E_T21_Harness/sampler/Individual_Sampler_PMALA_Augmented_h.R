# =============================================================================
# Bayesian quantile trend filtering: proper P-MALA (Pereyra 2016) on the
# ALD posterior via the Kozumi-Kobayashi normal-exponential augmentation.
#
# Model (paper's notation, sigma = ALD scale, tau = quantile level)
#   y_i = theta_i + eps_i,   eps_i ~ ALD(0, sigma, tau)
#   eps_i = psi z_i + sqrt(t2 sigma z_i) u_i,  u_i ~ N(0,1),  z_i ~ Exp(mean sigma)
#   psi = (1 - 2 tau) / (tau (1 - tau)),   t2 = 2 / (tau (1 - tau))
#   p(theta | lambda, sigma) ∝ (lambda/sigma)^m exp(-(lambda/sigma) ||D theta||_1),  D = (k+1)-th differences
#   (prior_scale = "sigma": Park & Casella 2008 scaling -- the effective penalty lambda/sigma is on the scale of the
#    check loss, so the smoothing does not weaken when the ALD scale sigma shrinks at extreme tau;
#    prior_scale = "none": exp(-lambda ||D theta||_1), the paper's current prior)
#   lambda ~ Gamma(a0, b0),  sigma ~ IG(a_sigma, b_sigma)
#   E-21 (hyper_lambda = "gamma_rate"): lambda | b ~ Gamma(a0, b), b ~ Gamma(hyper_alpha, hyper_beta) (beta-prime marginal for lambda);
#            Block 3 then uses the current b in place of b0, and Block 3c draws b | lambda ~ Gamma(hyper_alpha + a0, hyper_beta + lambda)
#   E-T21 P3 (hyper = "p3"; WRITEUP tab:sampler row P3 and remark (ii)): the two-level Gamma with the floor on the JOINT density
#            ∝ b^(a0 + alpha - 1) e^(-b (beta + lambda)) lambda^(a0 - 1) 1{lambda >= ell_n}, ell_n = floor_kappa n^(r - 1/2), raw lambda
#            (prior scale "none"); the lambda marginal is the beta-prime law restricted to [ell_n, Inf). Block 3c is unchanged; Block 3 is
#            Gamma(a0 + m, b + ||D theta||_1) truncated to [ell_n, Inf) at the current b; ASIS is the conditional form (b held) on eta >= log ell_n.
#            (Truncating lambda | b instead would put 1 / P(Gamma(a0, b) >= ell_n) into b's conditional and break its conjugacy.)
#   E-T21 SF-RP (hyper = "rp"; Theory R2 merged.tex prop:v6 and fix X4, rulings menu row 6): the ramp-Pareto soft floor on raw lambda
#            (prior scale "none"), sigma FIXED (sigma_fixed required; no theory for a soft floor with sigma learned):
#              g(lambda) ∝ lambda^-1 min{(lambda/rho)^a_n, (lambda/rho)^-alpha},  rho = 2 ell_n, ell_n = floor_kappa n^(r - 1/2),
#              a_n = n log(e n), alpha = rp_alpha (default 1). No hard floor.
#            Block 3 is the two-kernel mixture (X4), U = ||D theta||_1:  k_- = rho^-a_n lambda^(m + a_n - 1) e^(-U lambda) on (0, rho),
#            k_+ = rho^alpha lambda^(m - alpha - 1) e^(-U lambda) on [rho, Inf), branch weights I_+-/(I_- + I_+) in logs (rp_lambda_draw).
#            ASIS: log prior of eta = log lambda incl. the Jacobian, a_n (eta - log rho) below log rho and -alpha (eta - log rho) above;
#            unrestricted support. Start lambda = rho unless lambda_init is given. M2 (rough = "m2") is refused.
#
# One Gibbs sweep
#   Block 1  theta | z, lambda, sigma   P-MALA in the curvature metric P = diag(a) + (lambda^2/2) D'D, gamma = delta/2:
#            (P = Gaussian data precision + Laplace-difference precision; a function of the current z, lambda, sigma only,
#             so the kernel is a valid MH move on theta | z, lambda, sigma.  delta is then on posterior scale, O(0.1-1).)
#            U(theta|z) = sum_i a_i/2 (theta_i - r_i)^2 + lambda ||D theta||_1,
#            a_i = 1/(t2 sigma z_i), r_i = y_i - psi z_i
#            T(x) = argmin U(theta) + (1/(2 gamma)) ||theta - x||_M^2   (ADMM, fixed iterations, cold start,
#                   so T is a deterministic map and the MH correction below is exact for any accuracy)
#            theta* = T(theta) + sqrt(delta) L^{-T} xi,  P = L L'   i.e.  theta* ~ N(T(theta), delta P^{-1})
#            log alpha = U(theta) - U(theta*) + [||theta* - T(theta)||_P^2 - ||theta - T(theta*)||_P^2] / (2 delta)
#            Why P: isotropic noise has (k+1)-th differences of sd sqrt(20 delta), and lambda*m*sqrt(20 delta)
#            kills acceptance; P^{-1}-noise steps every direction at its own posterior scale (rough: ~1/lambda).
#            metric = "iso" recovers plain P-MALA (P = I), metric = "fixed" uses P = I + c D'D.
#   Block 2  z_i | theta, sigma        1/z_i ~ InvGauss(mean 1/(tau(1-tau)|e_i|), shape 1/(2 tau(1-tau) sigma))
#   Block 3  lambda | theta, sigma     Gamma(a0 + m, b0 + ||D theta||_1 / sigma)          [ / sigma only if prior_scale = "sigma"]
#   Block 4  sigma | theta, z, lambda  IG(a_sigma + 3n/2 + m, b_sigma + sum (y-theta-psi z)^2/(2 t2 z) + sum z + lambda ||D theta||_1)
#                                      [ + m and + lambda||D theta||_1 only if prior_scale = "sigma"]
#
# Usage:  Rscript Individual_Sampler_PMALA_Augmented.R            (pilot run)
#         Rscript Individual_Sampler_PMALA_Augmented.R test       (unit tests only)
# =============================================================================

suppressPackageStartupMessages(library(glmgen))
`%||%` <- function(a, b) if (is.null(a)) b else a

# ---- C++ kernel (banded ADMM prox in the M-metric) ----------------------------
# Rtools present: Rcpp::sourceCpp.  No Rtools (this laptop): build a DLL with mingw g++ once and .Call it.
load_prox_cpp <- function(src) {
  if (!file.exists(src)) {   # script run via Rscript: locate next to the script file
    a <- commandArgs(FALSE); f <- sub("^--file=", "", a[grepl("^--file=", a)])
    if (length(f)) src <- file.path(dirname(normalizePath(f)), "prox_admm_metric.cpp")
  }
  stopifnot(file.exists(src))
  # E-13a: the warm start falls back to the interior-point solver of the joint kernel (method/joint/prox_box_metric.cpp, which
  # #includes this file); it is compiled first so that the exports of this file are the last ones bound.
  box <- file.path(dirname(dirname(normalizePath(src))), "joint", "prox_box_metric.cpp")
  old <- Sys.getenv("PKG_CPPFLAGS", unset = NA); Sys.setenv(PKG_CPPFLAGS = sprintf('-I"%s"', dirname(normalizePath(src))))
  ok <- tryCatch({ Rcpp::sourceCpp(box, env = globalenv()); Rcpp::sourceCpp(src, env = globalenv()); TRUE }, error = function(e) FALSE)
  if (is.na(old)) Sys.unsetenv("PKG_CPPFLAGS") else Sys.setenv(PKG_CPPFLAGS = old)
  if (ok) return(invisible("sourceCpp"))
  dll <- file.path(tempdir(), "prox_admm_metric.dll")
  gpp <- "C:/mingw64/bin/g++.exe"
  cmd <- sprintf('"%s" -std=gnu++17 -O2 -w -shared -static-libgcc -static-libstdc++ -I"%s/include" -I"%s" -o "%s" "%s" -L"%s/bin/x64" -lR',
                 gpp, R.home(), system.file("include", package = "Rcpp"), dll, src, R.home())
  if (system(cmd) != 0) stop("could not compile prox_admm_metric.cpp (neither Rtools nor mingw g++ worked)")
  dyn.load(dll)
  assign("prox_admm_metric", function(x, a, r, lambda, gamma, d, c, k, rho, max_iter, tol = 0)
    .Call("C_prox_admm_metric", as.numeric(x), as.numeric(a), as.numeric(r), as.numeric(lambda),
          as.numeric(gamma), as.numeric(d), as.numeric(c), as.integer(k), as.numeric(rho), as.integer(max_iter), as.numeric(tol)), envir = globalenv())
  assign("pmala_move", function(theta, a, r, lambda, gamma, d, c, k, rho, max_iter, tol, xi, delta)
    .Call("C_pmala_move", as.numeric(theta), as.numeric(a), as.numeric(r), as.numeric(lambda), as.numeric(gamma), as.numeric(d),
          as.numeric(c), as.integer(k), as.numeric(rho), as.integer(max_iter), as.numeric(tol), as.numeric(xi), as.numeric(delta)), envir = globalenv())
  assign("minv_sqrt_noise", function(xi, d, c, k) .Call("C_minv_sqrt_noise", as.numeric(xi), as.numeric(d), as.numeric(c), as.integer(k)), envir = globalenv())
  assign("mnorm2", function(v, d, c, k) .Call("C_mnorm2", as.numeric(v), as.numeric(d), as.numeric(c), as.integer(k)), envir = globalenv())
  assign("metric_logdet", function(d, c, k) .Call("C_metric_logdet", as.numeric(d), as.numeric(c), as.integer(k)), envir = globalenv())
  invisible("mingw")
}

# ---- Settings ---------------------------------------------------------------
# Adopted defaults (2026-09-25, 30 cells x seed 1, adoption rule: not worse on MSE in any cell beyond seed noise, better on the
# target efficiency metric): ASIS lambda step ON (lambda-ESS per hour 87 vs 50, half-chain lambda drift 0.10 vs 0.26, MSE geometric
# mean ratio 0.96); early exit OFF (no wall-time gain at a 150-iteration budget); K = 1 (K = 3, 5 raise theta-ESS 3-4x but cost
# 3.6-6x).  See variant_adoption_summary.csv.
seed        <- 1
n           <- 500L
tau         <- 0.5
baseline_id <- "VS"
noise_id    <- "Normal"
order       <- 2L          # k: piecewise quadratic; D = 3rd differences
prior_scale <- "none"      # "none": Laplace prior exp(-lambda ||D theta||_1) (the paper's prior) | "sigma": Park-Casella scale sigma/lambda.
                           # "sigma" gives the same MSE but has a runaway mode (lambda enters sigma's rate and sigma enters lambda's:
                           # sigma -> 1e5, lambda -> (a0+m)/b0, theta detaches from the data; seen in 1 of 60 cell-runs), so "none" is the default.
a0 <- 1;  b0 <- 1e-3      # Gamma prior on lambda: Gamma(1, 1e-3), the VS value of the paper's interior campaign (HQ 2026-11-26). Paper runners pass their own a0 and b0.
hyper_lambda <- "fixed"   # E-21: "fixed": lambda ~ Gamma(a0, b0) | "gamma_rate": lambda | b ~ Gamma(a0, b), b ~ Gamma(hyper_alpha, hyper_beta)
hyper_alpha <- 1; hyper_beta <- 1000   # E-21 Theory default (a0, alpha, beta) = (1, 1, 1000): E[b] = 1e-3; alternative (1, 1, 1)
b_init <- NULL            # E-21: starting value of b under "gamma_rate"; NULL -> b0
p4_v <- 1; p4_kappa <- 1e-2; p4_beta <- NULL   # E-21 P4 prior (Theory Cor A2L, hyper_lambda = "p4"): K = n lambda^(-1/r) ~ Gamma(v, beta_n)
                          # truncated to lambda >= ell_n = kappa n^(r - 1/2), r = order + 1; beta_n = log n when NULL
null_gibbs <- FALSE       # E-21 (HQ 12-01, branch test): exact Gibbs draw of the order+1 null-space (polynomial) coefficients of D given
                          # the rest of theta, z, sigma (Block 1c). FALSE = off: no extra RNG calls, draws identical to main
a_sigma <- 0.1; b_sigma <- 0.1     # IG prior on sigma (paper value; 0.01/0.01 gives identical results at n = 500)
gibbs_iter  <- 30000      # lambda equilibrates slowly for smooth truths (see notes); 30k/10k is the pilot setting
gibbs_burn  <- 10000
delta_init  <- 0.2        # posterior-scale step under metric = "curv"
adapt_target <- 0.50       # Robbins-Monro on log(delta) during burn-in
adapt_gain   <- 1.0
adapt_kappa  <- 0.6
delta_bounds <- c(1e-8, 100)
lambda_init  <- NULL       # NULL -> m (one unit of penalty per difference) under theta_init = "y"; a glmgen penalty under "tf"
metric       <- "curv"     # "curv": P = diag(a) + kappa (lambda_eff^2/2) D'D | "fixed": I + c_metric D'D | "iso": I
kappa_metric <- 3          # scale on the difference-precision term (3: delta ~ 0.1 at acceptance 0.5, ~2x the theta ESS of kappa = 1)
c_metric     <- 1e4        # only used by metric = "fixed"
theta_init   <- "data"     # "data" (E-13a): the data-only pilot fit (pilot_fit), sigma0 = its mean check loss, z0 ~ z | theta0, sigma0
                           # "y": start at the data with sigma = 1, z = 1 (pre-E-13a rule) | "tf": glmgen fit at lambda_init
mh_correct   <- TRUE       # FALSE: accept every proposal (proximal ULA; not exact, diagnostic only)
adapt_delta  <- TRUE       # FALSE: keep delta = delta_init throughout
adapt_all    <- FALSE      # DEFAULT FALSE since 2026-12-02 (HQ ruling, Theory C1'): delta frozen at the end of burn-in, so the retained chain
                           # is an exact fixed MH kernel. The published runs used TRUE; E-21 runs one TRUE sensitivity cell per arm.
                           # TRUE: diminishing Robbins-Monro adaptation for the whole run (gain it^-kappa_adapt -> 0, so the chain
                           #       remains ergodic; needed because lambda keeps drifting for smooth truths and the metric moves with it)
                           # FALSE: adapt during burn-in only, then freeze
warm_sweeps  <- 200L       # burn-in only: theta <- argmin U(theta | z, lambda, sigma) (prox with gamma_warm) for the first
gamma_warm   <- 1e4        # warm_sweeps sweeps, conjugate draws for the rest; the exact P-MALA kernel takes over afterwards
admm_iter    <- 150L       # ADMM iteration budget inside T(x)
admm_tol     <- 0          # residual-based early exit (relative primal and dual residuals); 0 = always run the full budget
K_theta      <- 1L         # P-MALA moves on theta per Gibbs sweep (all at the same z, lambda, sigma)
asis_lambda  <- TRUE       # ancillary-sufficient interweaving for lambda: after the conjugate draw, redraw lambda holding
                           # u~ = lambda * D theta and the polynomial part of theta fixed (theta rescales with lambda);
                           # 1-d slice sampler on log lambda, target p(lambda) * L(theta(lambda)).  Valid Gibbs variant (Yu & Meng 2011).
asis_q       <- "auto"     # subspace held fixed by the ASIS move (E-10): "auto" = the calibrated q grid, cycled one q per sweep
                           # (asis_q_grid); "poly" = polynomials of degree <= k only (the original move); or a numeric grid
block_theta  <- 0L         # E-10: spline-subspace block moves on theta per sweep (same basis as the ASIS move; see block_step); 0 = off
block_mode   <- "mala"     # "mala": MALA in the subspace coefficients, preconditioned by (B'AB)^-1 | "rw": random walk
admm_rho     <- NULL       # ADMM penalty; NULL -> 0.1 * (mean(d) + c) / gamma at call time
tf_control   <- trendfilter.control.list(max_iter = 2000L, obj_tol = 1e-8)   # init fit only

# ---- Locate this script's folder (prox_admm_metric.cpp lives beside it) -------
# Works under Rscript, source(), and select-all + Run in RStudio, whatever the working directory; never calls setwd().
.norm <- function(p) {
  if (is.null(p) || length(p) != 1L || is.na(p) || !nzchar(p)) return(NA_character_)
  tryCatch(normalizePath(p, winslash = "/", mustWork = FALSE), error = function(e) NA_character_)
}
.script_dir <- function(target = "prox_admm_metric.cpp") {
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)                                   # Rscript
  p <- if (length(a)) .norm(sub("^--file=", "", a[[1L]])) else NA_character_
  if (is.na(p)) p <- .norm(tryCatch(sys.frame(1)$ofile, error = function(e) NULL))          # source()
  if (is.na(p) && requireNamespace("rstudioapi", quietly = TRUE) &&                          # RStudio: Run / Ctrl+Enter
      isTRUE(tryCatch(rstudioapi::isAvailable(), error = function(e) FALSE)))
    p <- .norm(tryCatch(rstudioapi::getActiveDocumentContext()$path, error = function(e) NA_character_))
  if (!is.na(p) && file.exists(file.path(dirname(p), target))) return(dirname(p))
  rel <- file.path("method", "individual")                                             # fallback: search known roots
  up <- character(0); d <- .norm(getwd())
  while (!is.na(d) && !(d %in% up)) { up <- c(up, d); d <- dirname(d) }
  cand <- c(up, file.path(up, rel),
            file.path(c("~", "~/Documents", "~/OneDrive/Documents"), "Quantile Regression", rel))
  hit <- cand[file.exists(file.path(cand, target))]
  if (length(hit)) return(.norm(hit[[1L]]))
  stop("Could not find ", target, ". Open this script from method/individual, or setwd() there.")
}
script_dir   <- .script_dir()
cpp_src      <- file.path(script_dir, "prox_admm_metric.cpp")
out_dir      <- file.path(script_dir, "results_pmala_aug")   # pilot csv + plots

# ---- Data (same generator as the k2 campaign) --------------------------------
simulate_data <- function(seed, n, tau, baseline_id, noise_id) {
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  set.seed(seed)
  x <- seq_len(n); xs <- x / n; mm <- n / 100
  baseline <- switch(baseline_id,
    PC = 2.5 * (x <= mm * 20) + 1 * (x >= mm * 20 + 1 & x <= mm * 40) +
      3.5 * (x >= mm * 40 + 1 & x <= mm * 60) + 1.5 * (x >= mm * 60 + 1),
    VS = 2 + sin(4 * xs - 2) + 2 * exp(-30 * (4 * xs - 2)^2),
    S  = sin(2 * pi * x / n), stop("Unknown baseline"))
  if (noise_id == "Mixed") {
    noise <- vapply(xs, function(xi) if (runif(1) < xi) rnorm(1, -.2, sqrt(.5)) else rnorm(1, .2, sqrt(.5)), numeric(1))
    q <- vapply(xs, function(xi) uniroot(function(t) xi * pnorm(t, -.2, sqrt(.5)) +
                  (1 - xi) * pnorm(t, .2, sqrt(.5)) - tau, c(-10, 10))$root, numeric(1))
  } else if (noise_id == "Beta") {
    noise <- vapply(xs, function(xi) rbeta(1, 1, 11 - 10 * xi), numeric(1))
    q <- qbeta(tau, 1, 11 - 10 * xs)
  } else if (noise_id == "Normal") {
    s <- (1 + xs^2) / 4
    noise <- rnorm(n, 0, s); q <- qnorm(tau) * s
  } else stop("Unknown noise")
  list(x = x, y = baseline + noise, baseline = baseline, truth = baseline + q)
}

# ---- Model pieces ------------------------------------------------------------
ald_const <- function(tau) list(psi = (1 - 2 * tau) / (tau * (1 - tau)),
                                t2  = 2 / (tau * (1 - tau)))

Dtheta <- function(theta, order) diff(theta, differences = order + 1L)

rho_tau <- function(u, tau) u * (tau - (u < 0))

# U(theta | z): exact conditional negative log-posterior (constants dropped)
U_cond <- function(theta, a, r, lambda, order) {
  sum(a * (theta - r)^2) / 2 + lambda * sum(abs(Dtheta(theta, order)))
}

# T(x) = prox of U in the M-metric, M = I + c D'D, by banded ADMM (fixed iterations, cold start).
# c = 0 and glmgen available: the same problem is weighted trend filtering (kept for cross-checks).
prox_T <- function(x, a, r, lambda, gamma, d, c, order, rho = NULL, iters = 200L, tol = 0) {
  if (is.null(rho)) rho <- 0.1 * (mean(d) + c) / gamma   # ~1/10 of the metric curvature
  prox_admm_metric(x, a, r, lambda, gamma, d, c, order, rho, iters, tol)
}
# metric (d, c) for the theta block:  P = diag(d) + c D'D
metric_dc <- function(metric, a, lambda, c_fixed, kappa = 1, cap = 1e8) {
  switch(metric,
    curv  = list(d = a,                    c = min(kappa * lambda^2 / 2, cap)),   # E-21 cap fix: cap = Inf with the square-root kernel   # kappa: scale on the difference-precision term; cap keeps
                                                                                # cond(P) < ~1e14 given min(a) ~ 4e-5 (ADMM system also has a ridge retry)
    fixed = list(d = rep(1, length(a)),    c = c_fixed),
    iso   = list(d = rep(1, length(a)),    c = 0),
    stop("unknown metric"))
}
prox_U_glmgen <- function(x, a, r, lambda, gamma, order, control) {   # c = 0 reference (weighted TF)
  w  <- a + 1 / gamma
  zt <- (a * r + x / gamma) / w
  if (lambda <= 0) return(zt)
  fit <- glmgen::trendfilter(x = seq_along(x), y = zt, weights = w, k = order,
                             lambda = lambda, thinning = FALSE, control = control)
  as.numeric(fit$beta[, 1])
}

# Inverse Gaussian sampler (Michael, Schucany & Haas 1976); mean mu, shape lam.
# E-13a: the smaller root is computed as x = mu / (1 + w + sqrt(w (w + 2))), w = mu y / (2 lam).  This equals the textbook
# x = mu + mu^2 y/(2 lam) - (mu/(2 lam)) sqrt(4 mu lam y + mu^2 y^2) = mu (1 + w - sqrt(w^2 + 2w)) exactly (the two roots multiply to
# mu^2), so the law is the same; the textbook form cancels catastrophically for large w (tiny residuals: mu ~ 1/|e|) and returned
# x <= 0 (z at its 1e4 clamp) for 1% of draws at |e| = 1e-8 and 42% at 1e-10.  sqrt(w) sqrt(w + 2) avoids overflow of w^2.
rinvgauss <- function(n, mu, lam) {
  nu <- rnorm(n); yv <- nu^2
  w  <- mu * yv / (2 * lam)
  xv <- mu / (1 + w + sqrt(w) * sqrt(w + 2))
  u  <- runif(n)
  ifelse(u <= mu / (mu + xv), xv, mu^2 / xv)
}

# Block 2: z_i | theta, sigma  via 1/z_i ~ InvGauss(1/(tau(1-tau)|e_i|), 1/(2 tau(1-tau) sigma))
draw_z <- function(e, tau, sigma) {
  ae <- pmax(abs(e), 1e-100)                            # |e| = 0 only: the law at |e| = 1e-100 is the |e| -> 0 limit to double precision
  v  <- rinvgauss(length(e), mu = 1 / (tau * (1 - tau) * ae), lam = 1 / (2 * tau * (1 - tau) * sigma))
  pmin(pmax(1 / v, 1e-8), 1e4)                          # floor/cap keep a_i = 1/(t2 sigma z_i) in [~4e-5, ~1e8]: P = diag(a) + c D'D stays factorisable
                                                        # (z ~ Exp(sigma) with sigma < 1, so P(z > 1e4) is nil; the cap only removes degenerate draws)
}

# ---- Warm start helpers (E-13a phase 2; used in burn-in only, identical in the individual and joint scripts) ------------------
# pilot_fit: a data-only starting fit for every level: s = running median of y (window ~ n/20), theta0_j = s + the tau_j-quantile of
#   y - s (ordered in tau by construction), sigma0_j = mean check loss of theta0_j (the ALD maximum-likelihood scale given theta0_j:
#   E rho_tau(eps) = sigma under ALD(0, sigma, tau)).  No RNG, no truth.
pilot_fit <- function(y, tau_list) {
  n <- length(y); k <- max(5L, 2L * (n %/% 40L) + 1L); if (k > n) k <- n - (1L - n %% 2L)
  s <- as.numeric(stats::runmed(y, k, endrule = "median")); e <- y - s
  th <- vapply(tau_list, function(t) s + stats::quantile(e, t, names = FALSE, type = 7), numeric(n))
  if (!is.matrix(th)) th <- matrix(th, n, length(tau_list))
  list(theta = th, sigma = vapply(seq_along(tau_list), function(j) mean(rho_tau(y - th[, j], tau_list[j])), 0), window = k)
}
warm_admm_tol  <- 1e-6                     # warm start: ADMM must meet this relative primal/dual residual tolerance ...
warm_ipm_ctrl  <- c(1, 0, 200, 1e-8, 0)    # ... else the interior-point solver of prox_box_metric.cpp (IPM only, tol 1e-8) is used
sigma_guard    <- 10                       # burn-in only: if sigma_j > sigma_guard * sigma0_j it is reset to sigma0_j (logged)
warm_lambda    <- "hold"                   # "hold": lambda stays at its initial value during the warm sweeps (+ lambda_hold_extra exact
                                           # sweeps; burn-in only) | "draw": conjugate draw throughout (pre-E-13a)
lambda_hold_extra <- 0L                    # exact (P-MALA) sweeps after the warm start with lambda still held (0: released at the end of the
                                           # warm start; 200 was tried in E-13a and did nothing: theta does not move while delta adapts down)
lambda_hold_until <- function(warm, burn, warm_lam) if (identical(warm_lam, "hold") && warm > 0) min(warm + lambda_hold_extra, burn) else 0L
# Conditional MAP for the warm start: argmin sum a/2 (theta - r)^2 + lambda ||D theta||_1 + ||theta - x||_a^2 / (2 gamma) on [lower, upper].
warm_prox <- function(x, a, r, lambda, gamma, order, lower, upper, iters) {
  w <- prox_admm_metric_conv(x, a, r, lambda, gamma, a, 0, order, median(a), iters, warm_admm_tol)
  if (isTRUE(w$converged) && all(w$theta >= lower & w$theta <= upper)) return(list(theta = w$theta, fallback = FALSE, ipm_conv = NA))
  ip <- prox_box_metric(x, a, r, lambda, gamma, a, 0, order, median(a), rep(0, length(x)), iters, 0, lower, upper, warm_ipm_ctrl)
  list(theta = ip$theta, fallback = TRUE, ipm_conv = ip$diag$converged)
}

# Block 4: sigma | theta, z
draw_sigma <- function(y, theta, z, cst, a_sigma, b_sigma, lambda_SD = 0, m = 0) {
  n <- length(y)
  ss <- sum((y - theta - cst$psi * z)^2 / (2 * cst$t2 * z)) + sum(z)
  1 / rgamma(1, shape = a_sigma + 1.5 * n + m, rate = b_sigma + ss + lambda_SD)   # m, lambda_SD: sigma-scaled prior
}

# Block 1: one preconditioned P-MALA move on theta | z, lambda, sigma
# MAP polish by EM on the augmented model (Kozumi-Kobayashi / MM for the check loss) at FIXED hyperparameters:
#   E-step  E[z_i | theta, sigma] = sqrt(chi_i/psi) (1 + 1/sqrt(chi_i psi)),  chi_i = e_i^2/(t2 sigma), psi = psi_c^2/(t2 sigma) + 2/sigma
#   M-step  theta <- argmin sum_i (theta_i - r_i)^2 / (2 t2 sigma zbar_i) + lam_eff ||D theta||_1   (weighted TF, banded ADMM)
# Converges to argmin sum rho_tau(y - theta)/sigma + lam_eff ||D theta||_1, the quantile trend filter at (lam_eff, sigma).
map_em <- function(theta, y, tau, lam_eff, sigma, order, iters = 100L, admm_iters = 300L) {
  cst <- ald_const(tau); psi_g <- cst$psi^2 / (cst$t2 * sigma) + 2 / sigma
  for (k in seq_len(iters)) {
    e <- y - theta; chi <- pmax(e^2, 1e-12) / (cst$t2 * sigma); w <- sqrt(chi * psi_g)
    zbar <- pmax(sqrt(chi / psi_g) * (1 + 1 / w), 1e-8)              # GIG(1/2, chi, psi) mean
    a <- 1 / (cst$t2 * sigma * zbar); r <- y - cst$psi * zbar
    theta <- prox_T(theta, a, r, lam_eff, 1e6, a, 0, order, rho = median(a), iters = admm_iters)
  }
  theta
}

pmala_step <- function(theta, y, z, lambda, sigma, delta, cst, order, metric = "curv", c_fixed = 0,
                       rho = NULL, iters = 200L, mh = TRUE, kappa = 1, tol = 0, sqrtm = FALSE) {
  gamma <- delta / 2
  a <- 1 / (cst$t2 * sigma * z)
  r <- y - cst$psi * z
  M <- metric_dc(metric, a, lambda, c_fixed, kappa, cap = if (sqrtm) Inf else 1e8); d <- M$d; c <- M$c
  if (is.null(rho)) rho <- 0.1 * (mean(d) + c) / gamma
  if (!mh) {                                                                       # proximal ULA: no correction (diagnostic)
    p    <- prox_T(theta, a, r, lambda, gamma, d, c, order, rho, iters, tol)
    prop <- p + sqrt(delta) * minv_sqrt_noise(rnorm(length(theta)), d, c, order)
    return(list(theta = prop, accept = TRUE, log_alpha = 0))
  }
  mv <- (if (sqrtm) pmala_move_sqrt else pmala_move)(theta, a, r, lambda, gamma, d, c, order, rho, iters, tol, rnorm(length(theta)), delta)   # shared factorisation:
  prop <- mv$prop                                                                  # T(theta), theta* ~ N(T(theta), delta P^-1), T(theta*)
  log_alpha <- (U_cond(theta, a, r, lambda, order) - U_cond(prop, a, r, lambda, order)) + (mv$q_fwd - mv$q_rev) / (2 * delta)
  if (!is.finite(log_alpha)) log_alpha <- -Inf                                    # NaN/Inf (degenerate z or overflow): reject
  accept <- log(runif(1)) < log_alpha
  list(theta = if (accept) prop else theta, accept = accept,
       log_alpha = min(0, log_alpha))
}

# ASIS (ancillary-sufficient interweaving) step for lambda, generalised (E-10).  Sufficient parameterisation: lambda | theta ~ Gamma
# (conjugate, Block 3).  Interweaving move: hold p = P theta fixed, where P is the projection onto a fixed q-dimensional subspace S
# (q = k + 1: the polynomial null space of D, the original move; q > k + 1: cubic B-splines, which contain those polynomials), and
# rescale the remainder v = theta - p with lambda:
#   theta(lambda') = p + (lambda / lambda') v.
# This is a group move (Liu & Sabatti 2000) on t = log lambda' - log lambda with Jacobian e^t (lambda) * e^{-t (n - q)} (v).
# For the target  pi ∝ lambda^(a0 - 1 + m) e^{-b0 lambda - lambda ||D theta||_1} exp(-sum a (theta - r)^2 / 2),  m = n - k - 1,
# the slice density on eta = log lambda' is
#   log f(eta) = (a0 + q - k - 1) eta - b0 e^eta - ||e^eta D p + lambda D v||_1 - sum a (theta(eta) - r)^2 / 2.
# With q = k + 1, D p = 0 and this is the original move (a0 eta - b0 e^eta - data term).  The stepping-out/shrinkage slice sampler
# and its RNG call pattern are unchanged.  O(n) per density evaluation.  Returns the new lambda and the rescaled theta.
# P is an asis_projector (below); q_jac is a test hook only (a deliberately wrong Jacobian for the power check).
asis_step <- function(theta, lambda, a, r, a0, b0, P, order, w = 1, max_steps = 30L, q_jac = attr(P, "q"), lprior = NULL, eta_lo = -Inf) {
  # lprior(eta): log prior density of eta = log lambda incl. the d lambda/d eta Jacobian; NULL = Gamma(a0, b0): a0 eta - b0 e^eta (E-21 P4)
  th_par <- P(theta); th_perp <- theta - th_par; k <- order
  if (isTRUE(attr(P, "poly"))) { Dp <- 0; Dv <- 0 }      # D p = 0 exactly; lambda ||D v||_1 is then a constant in eta
  else { Dp <- diff(th_par, differences = k + 1L); Dv <- diff(th_perp, differences = k + 1L) }
  logf <- function(eta) { if (eta < eta_lo) return(-Inf); lam <- exp(eta); th <- th_par + (lambda / lam) * th_perp
    (if (is.null(lprior)) (a0 + q_jac - k - 1) * eta - b0 * lam else lprior(eta) + (q_jac - k - 1) * eta) -
      sum(abs(lam * Dp + lambda * Dv)) - sum(a * (th - r)^2) / 2 }                # NULL branch: the pre-E-21 expression, bit for bit
  eta0 <- log(lambda); y0 <- logf(eta0) - rexp(1)
  L <- eta0 - runif(1) * w; U <- L + w; j <- floor(runif(1) * max_steps); kk <- max_steps - 1 - j
  while (j > 0 && logf(L) > y0) { L <- L - w; j <- j - 1 }
  while (kk > 0 && logf(U) > y0) { U <- U + w; kk <- kk - 1 }
  repeat { eta1 <- L + runif(1) * (U - L)
    if (logf(eta1) > y0) break
    if (eta1 < eta0) L <- eta1 else U <- eta1
    if (U - L < 1e-10) { eta1 <- eta0; break } }
  lam1 <- exp(eta1)
  list(lambda = lam1, theta = as.numeric(th_par + (lambda / lam1) * th_perp))
}
# E-21 B1, Block 1d (Theory ROUGHNESS_MOVE_PROPOSAL v1 §3; HQ-approved 12-02): roughness-amplitude group moves (Liu & Sabatti 2000).
# P is a FIXED linear projection onto S (dim q, S contains null(D)); p = P theta, v = theta - p, theta(s) = p + e^s v. Conditional on
# (z, sigma): lik = sum a (theta - r)^2 / 2, W(s) = ||D p + e^s D v||_1. The map v -> e^s v on the (n - q)-dim complement has Jacobian
# e^(s (n - q)) under Haar measure ds.
#   M1 (mode "m1", lambda held):  log g1(s) = (n - q) s - lambda W(s) - lik(theta(s))
#   M2 (mode "m2", lambda learned, prior Gamma(a0, b*) truncated to [ell, Inf), A = a0 + m, the Block 3 shape and rate):
#        log g2(s) = (n - q) s - A log(b* + W(s)) + log Q(A, (b* + W(s)) ell) - lik(theta(s)),
#        then lambda' | s ~ Gamma(A, b* + W(s)) on [ell, Inf) (rtgamma_lower). lambda' is integrated out of g2, so (s, lambda') is one
#        exact joint draw; it contains ASIS (lambda' e^s fixed) and the conjugate draw (s = 0) as special cases.
# s: the stepping-out/shrinkage slice sampler of asis_step, started at s = 0. O(n) per density evaluation (lik is a quadratic in e^s).
# Both moves condition on z, so in the sweep they sit after Block 1 and BEFORE the collapsed line draws (which must be followed by z).
# Test hooks only (test 13 WRONG controls): q_jac (Jacobian n - q_jac; WRONG = q + 1), drop_logQ (M2 without log Q under a floor).
rough_step <- function(theta, lambda, a, r, P, order, mode = "m1", A = NULL, bstar = NULL, ell = 0, w = 1, max_steps = 30L,
                       q_jac = attr(P, "q"), drop_logQ = FALSE) {
  stopifnot(mode %in% c("m1", "m2"), mode == "m1" || (is.numeric(A) && is.numeric(bstar)))
  p <- P(theta); v <- theta - p; jac <- length(theta) - q_jac
  Dp <- if (isTRUE(attr(P, "poly"))) 0 else diff(p, differences = order + 1L); Dv <- diff(v, differences = order + 1L)
  c1 <- sum(a * (p - r) * v); c2 <- sum(a * v^2) / 2                 # lik(theta(s)) = const + c1 e^s + c2 e^(2s)
  useQ <- mode == "m2" && ell > 0 && !drop_logQ
  logf <- function(s) { es <- exp(s); if (!is.finite(es)) return(-Inf)
    W <- sum(abs(Dp + es * Dv))
    val <- jac * s - (c1 * es + c2 * es^2) - (if (mode == "m1") lambda * W else
             A * log(bstar + W) - (if (useQ) pgamma((bstar + W) * ell, A, lower.tail = FALSE, log.p = TRUE) else 0))
    if (is.finite(val)) val else -Inf }
  y0 <- logf(0) - rexp(1)
  L <- -runif(1) * w; U <- L + w; j <- floor(runif(1) * max_steps); kk <- max_steps - 1 - j
  while (j > 0 && logf(L) > y0) { L <- L - w; j <- j - 1 }
  while (kk > 0 && logf(U) > y0) { U <- U + w; kk <- kk - 1 }
  repeat { s1 <- L + runif(1) * (U - L)
    if (logf(s1) > y0) break
    if (s1 < 0) L <- s1 else U <- s1
    if (U - L < 1e-10) { s1 <- 0; break } }
  lam1 <- if (mode == "m2") rtgamma_lower(A, bstar + sum(abs(Dp + exp(s1) * Dv)), ell) else lambda
  list(theta = as.numeric(p + exp(s1) * v), lambda = lam1, s = s1)
}
null_basis <- function(n, order) qr.Q(qr(outer(seq_len(n) / n, 0:order, `^`)))   # orthonormal basis of degree-<=k polynomials

# Projector theta -> P theta onto the ASIS subspace, as a closure with attributes q (dimension) and poly (q = k + 1).
#   q = k + 1: the degree-<=k polynomials (orthonormal basis, n x (k+1)).
#   q > k + 1: B-splines of degree max(3, k) on equally spaced knots over x = i/n, which contain the degree-<=k polynomials.
#              B (n x q) has <= degree + 1 nonzeros per row, so B'B is banded (bandwidth = degree) and its Cholesky factor
#              (no permutation) has no fill: P theta = B (B'B)^{-1} B' theta costs O(n) per call.
#   basis = <matrix>: any fixed full-column-rank basis (tests).
asis_projector <- function(n, q, order, basis = NULL) {
  Dk <- Matrix::Diagonal(n); for (i in seq_len(order + 1L)) Dk <- Dk[-1L, , drop = FALSE] - Dk[-nrow(Dk), , drop = FALSE]   # sparse D
  if (is.null(basis) && q == order + 1L) {
    Q <- null_basis(n, order)
    return(structure(function(th) as.numeric(Q %*% crossprod(Q, th)), q = q, poly = TRUE,
                     B = Matrix::Matrix(Q, sparse = TRUE), DB = Matrix::Matrix(0, n - order - 1L, q, sparse = TRUE)))
  }
  if (is.null(basis)) {
    deg <- max(3L, order); x <- seq_len(n) / n; nin <- q - deg - 1L
    stopifnot(nin >= 0L, q <= n)
    inner <- if (nin > 0L) seq(x[1], x[n], length.out = nin + 2L)[-c(1L, nin + 2L)] else numeric(0)
    knots <- c(rep(x[1], deg + 1L), inner, rep(x[n], deg + 1L))
    basis <- splines::splineDesign(knots, x, ord = deg + 1L, sparse = TRUE)
  }
  B <- if (inherits(basis, "Matrix")) basis else Matrix::Matrix(basis, sparse = TRUE)
  ch <- Matrix::Cholesky(Matrix::crossprod(B), perm = FALSE, LDL = FALSE)
  structure(function(th) as.numeric(B %*% Matrix::solve(ch, Matrix::crossprod(B, th), system = "A")), q = ncol(B), poly = FALSE,
            B = B, DB = Dk %*% B)                  # B and D B are reused by the theta block move (block_step)
}

# Block 1b (E-10): spline-subspace block move on theta | z, lambda, sigma.  The ASIS lambda move holds p = P theta fixed; this move
# changes exactly that part: theta' = theta + B beta, B = the same n x q basis.  Target pi(theta) ∝ exp(-U), U = sum a (theta - r)^2 / 2
# + lambda ||D theta||_1.  Along the fibre theta + B beta the likelihood is exactly Gaussian in beta (precision H = B'AB, A = diag(a));
# the l1 term enters through its subgradient g(theta) = lambda (DB)' sign(D theta).  Proposal (preconditioned by H^-1):
#   mode "mala": beta ~ N((s^2 / 2) nu(theta), s^2 H^-1),  nu(theta) = H^-1 [B'A(r - theta) - g(theta)] = -H^-1 grad_beta U
#                (MALA in beta; s = sqrt(2) is the full Newton step of the linearised U, i.e. the exact fibre conditional when no
#                 sign of D theta changes along the move)
#   mode "rw"  : beta ~ N(0, s^2 H^-1)                                                          (symmetric random walk)
# Reverse move from theta' is beta_rev = -beta under the mean at theta'.  Exact MH:
#   log alpha = U(theta) - U(theta') + log N(-beta; m(theta'), s^2 H^-1) - log N(beta; m(theta), s^2 H^-1)
# (H does not depend on theta, so the normalising constants cancel).
# Cost per move: B'AB (O(n) banded), a q x q Cholesky, three O(n) products.  P must be an asis_projector (attributes B, DB).
# wrong = TRUE drops the l1 prior from the acceptance ratio (test hook: the power check must fail).
block_step <- function(theta, a, r, lambda, order, P, s, mode = "mala", wrong = FALSE) {
  B <- attr(P, "B"); DB <- attr(P, "DB"); q <- ncol(B)
  H <- as.matrix(Matrix::crossprod(B, a * B)); R <- chol(H)
  Ut <- function(th) sum(a * (th - r)^2) / 2 + if (wrong) 0 else lambda * sum(abs(Dtheta(th, order)))
  mfun <- function(th) if (mode == "rw") numeric(q) else {
    rhs <- as.numeric(Matrix::crossprod(B, a * (r - th))) - lambda * as.numeric(Matrix::crossprod(DB, sign(Dtheta(th, order))))
    (s^2 / 2) * backsolve(R, forwardsolve(t(R), rhs)) }
  m0 <- mfun(theta); beta <- m0 + s * backsolve(R, rnorm(q))
  prop <- theta + as.numeric(B %*% beta); m1 <- mfun(prop)
  qf <- function(v) sum((R %*% v)^2)
  log_alpha <- Ut(theta) - Ut(prop) + (qf(beta - m0) - qf(-beta - m1)) / (2 * s^2)
  if (!is.finite(log_alpha)) log_alpha <- -Inf
  accept <- log(runif(1)) < log_alpha
  list(theta = if (accept) prop else theta, accept = accept, log_alpha = min(0, log_alpha))
}
# The q schedule of the interweaving move: the projector cycles over a grid of q values, one per sweep (a fixed systematic scan of
# exact kernels, hence exact).  Grid entries are clamped to [k + 2, n / 4] (and >= degree + 1 of the splines) and deduplicated.
#   rule = "poly"  : q = k + 1 only (the original move)
#   rule = "auto"  : the default rule (calibrated in E-10, see engineering/E10_Lambda_Mixing)
#   rule = "n_prop": {n/50, n/25, n/12.5}           rule = "fixed": {10, 20, 40}
#   rule = "n16"   : {10, 20, 40} (n/500)^(1/6)      rule = "geo"  : {10, 20, 40, ...} doubling up to n/12.5
#   rule = <numeric vector>: that grid (clamped)
asis_q_grid <- function(n, order, rule = "auto") {
  if (identical(rule, "auto")) rule <- asis_q_default
  if (identical(rule, "poly")) return(order + 1L)
  g <- if (is.numeric(rule)) rule else switch(rule,
    n_prop = n / c(50, 25, 12.5),
    fixed  = c(10, 20, 40),
    n16    = c(10, 20, 40) * (n / 500)^(1 / 6),
    geo    = 10 * 2^(0:max(0, floor(log2(n / 12.5 / 10)))),
    stop("unknown asis q rule: ", rule))
  lo <- max(order + 2L, max(3L, order) + 1L); hi <- max(lo, floor(n / 4))
  unique(pmin(pmax(as.integer(round(g)), lo), hi))
}
asis_q_default <- "fixed"    # E-10 rule; placeholder until the calibration is read (engineering/E10_Lambda_Mixing/README.md)

# E-21 Block 3c: b | lambda ~ Gamma(hyper_alpha + a0, hyper_beta + lambda)  (conjugate; lambda | b ~ Gamma(a0, b), b ~ Gamma(alpha, beta))
draw_b_hyper <- function(lambda, a0, h_alpha, h_beta) rgamma(1, shape = h_alpha + a0, rate = h_beta + lambda)
# E-21 Block 1c. Orthonormal basis Q of null(D), D = (order+1)-th differences: polynomials of degree <= order in the index.
null_basis <- function(n, order) { x <- (seq_len(n) - (n + 1) / 2) / n; qr.Q(qr(outer(x, 0:order, "^"))) }
# theta = Q c + v with v = (I - QQ')theta held fixed. ||D theta||_1 = ||D v||_1 does not involve c and the prior is flat in c, so
# c | v, z, sigma, lambda ~ N(S Q'A(r - v), S), S = (Q'AQ)^-1, A = diag(a), a = 1/(t2 sigma z), r = y - psi z. Exact draw, no MH.
null_gibbs_step <- function(theta, a, r, Q) {
  v <- theta - as.numeric(Q %*% crossprod(Q, theta))
  R <- chol(crossprod(Q, a * Q))
  mu <- backsolve(R, forwardsolve(t(R), crossprod(Q, a * (r - v))))
  as.numeric(v + Q %*% (mu + backsolve(R, rnorm(ncol(Q)))))
}
# E-21 cap fix, Block 1c alternative (Fable adviser, fix L): q FIXED directions for the collapsed exact line draws (line_sweep_c).
# Columns: the orthonormal polynomial basis of null(D) (W = 0 exactly), then the next smoothest eigenvectors of D'D.  Any fixed
# (state-independent) directions keep the draw exact; these only decide which directions get the fast moves.  Built once per (n, k, q).
.line_basis_cache <- new.env()
line_basis <- function(n, order, q) {
  key <- paste(n, order, q); if (!is.null(.line_basis_cache[[key]])) return(.line_basis_cache[[key]])
  D <- diff(diag(n), differences = order + 1L)
  ekey <- paste("eigen", n, order); ev <- .line_basis_cache[[ekey]]           # the decomposition does not depend on q: built once per (n, k)
  if (is.null(ev)) { ev <- eigen(crossprod(D), symmetric = TRUE); assign(ekey, ev, envir = .line_basis_cache) }
  V <- ev$vectors[, rev(seq_len(n))[seq_len(q)], drop = FALSE]
  V[, seq_len(order + 1L)] <- null_basis(n, order)
  W <- D %*% V; W[, seq_len(order + 1L)] <- 0
  out <- list(U = V, W = W); assign(key, out, envir = .line_basis_cache); out
}
# E-21 line-count rule (Theory 12-02, after D3): q = min(n - r - 1, ceil(c K(lambda))), K(lambda) = n lambda^(-1/r), r = order + 1, floored
# at order + 2 (the sampler's lower limit). Exactness (Theory ruling): q is set ONCE (from a fixed lambda, or at the end of burn-in) and then
# frozen, so the sampling phase is a fixed composition of pi-invariant kernels; never recompute it from the current lambda each sweep.
line_q_rule <- function(n, order, lambda, c) {
  r <- order + 1L; as.integer(min(n - r - 1L, max(order + 2L, ceiling(c * n * lambda^(-1 / r)))))
}
# E-21 P4 prior: pi(lambda) ∝ lambda^(-v/r - 1) exp(-beta n lambda^(-1/r)) on lambda >= ell = kappa n^(r - 1/2), r = order + 1.
p4_floor <- function(n, order, kappa) kappa * n^(order + 0.5)
p4_logw  <- function(lambda, n, order, beta) -beta * n * lambda^(-1 / (order + 1))
p4_lprior_eta <- function(n, order, v, beta) { r <- order + 1; function(eta) -(v / r) * eta - beta * n * exp(-eta / r) }
rtgamma_lower <- function(sh, rate, ell) {        # one draw of Gamma(sh, rate) truncated to [ell, Inf), exact
  if (sh > 1 && rate * ell - (sh - 1) >= sqrt(sh - 1)) {   # E31 (Lead A S4): envelope only when ell is >= ~1 sd past the mode; nearer the mode
                                                 # the tangent rate s -> 0 and the rejection loop stalls; the inverse-CDF branch below is exact there (rule of rtgamma_lower_rp)
    s <- rate - (sh - 1) / ell
    repeat { x <- ell + rexp(1, s); if (log(runif(1)) < (sh - 1) * (log(x) - log(ell)) - (sh - 1) / ell * (x - ell)) return(x) }
  }
  lp <- pgamma(ell, sh, rate, lower.tail = FALSE, log.p = TRUE)       # inverse CDF on the log upper tail: S(x) = U S(ell)
  x <- qgamma(lp + log(runif(1)), sh, rate, lower.tail = FALSE, log.p = TRUE)
  if (!is.finite(x) || x < ell) {                 # Theory 12-02: nudge a rounding miss only while the tail mass is representable; else fail
    if (lp > -700) x <- ell * (1 + 1e-12) else stop(sprintf("rtgamma_lower: tail draw failed (log S(ell) = %.1f)", lp))
  }
  x
}
# lambda | theta under P4: ∝ lambda^(m - v/r - 1) e^(-lambda S) w(lambda) on [ell, Inf), w = exp(-beta n lambda^(-1/r)).
# Independence MH, no tuning: propose Gamma(m - v/r, S) truncated to [ell, Inf), accept w(new)/w(old). wrong_w: test control only.
p4_lambda_step <- function(lambda, m, S, n, order, v, beta, ell, wrong_w = FALSE) {
  if (!(S > 0)) stop("P4: ||D theta||_1 = 0, so lambda's full conditional is improper (Theory audit F8); theta must not be a degree-k polynomial")
  lam1 <- rtgamma_lower(m - v / (order + 1), S, ell)
  la <- if (wrong_w) 0 else p4_logw(lam1, n, order, beta) - p4_logw(lambda, n, order, beta)
  acc <- log(runif(1)) < la
  list(lambda = if (acc) lam1 else lambda, accept = acc)
}
# Theory audit F8: under P4 lambda's conditional is improper when theta is exactly a degree-k polynomial (D theta = 0). Start and leave the
# warm-up with ||D theta||_1 > 0: if theta is a polynomial (up to round-off: ||D theta||_1 <= 1e-9 ||theta||_1), move it 1e-3 of the way to the data (D theta becomes 1e-3 D y, nonzero unless the
# data are themselves a degree-k polynomial, which is refused). The null-space draw never changes D theta (test 8a), P-MALA adds a continuous
# perturbation, and ASIS rescales the non-polynomial part, so ||D theta||_1 > 0 then holds for the rest of the chain (p4_lambda_step checks).
is_poly_k <- function(v, order) sum(abs(Dtheta(v, order))) <= 1e-9 * sum(abs(v))   # polynomial up to round-off (unit-free tolerance)
p4_init_guard <- function(theta, y, order) {
  if (!is_poly_k(theta, order)) return(theta)
  if (is_poly_k(y, order)) stop("the data lie exactly on a polynomial of degree k: there is no trend to fit")
  theta + 1e-3 * (y - theta) }
p4_beta_eff <- function(n) max(1, log(log(max(3, n))))                       # Effective P4 rate beta_n (Theory A2e)
# Effective P4 ASIS (Theory A2e): hold sigma, P theta and (psi / sigma) D theta; theta -> P theta + (psi / psi')(theta - P theta). This is the
# raw move in the effective penalty lambda_e = psi / sigma with the psi-prior shifted by log sigma: eta_psi = eta_e + log sigma, floor psi >= ell.
asis_psi_step <- function(theta, psi, sigma, a, r, P, order, lprior_psi, ell) {
  ls <- log(sigma)
  as_ <- asis_step(theta, psi / sigma, a, r, 0, 0, P, order, lprior = function(eta) lprior_psi(eta + ls), eta_lo = log(ell) - ls)
  list(lambda = as_$lambda * sigma, theta = as_$theta) }
draw_p4_prior <- function(N, n, order, v, beta, ell) {   # direct: K = n lambda^(-1/r) ~ Gamma(v, beta) truncated to K <= n ell^(-1/r)
  r <- order + 1; K <- qgamma(runif(N) * pgamma(n * ell^(-1 / r), v, beta), v, beta); (n / K)^r }

# ---- E-T21 SF-RP: ramp-Pareto soft floor (Theory R2 merged.tex prop:v6, fix X4; rulings menu row 6) ---------------------------------
# Prior on raw lambda: g(lambda) = a_n alpha / (a_n + alpha) lambda^-1 min{(lambda/rho)^a_n, (lambda/rho)^-alpha}, lambda > 0,
# knee rho = 2 ell_n (ell_n = kappa n^(r - 1/2), r = order + 1), ramp a_n = n log(e n), tail index alpha (R2 default 1).
rp_knee <- function(n, order, kappa) 2 * p4_floor(n, order, kappa)     # rho_n = 2 ell_n
rp_ramp <- function(n) n * log(exp(1) * n)                             # a_n = n log(e n)
# ASIS term: log density of eta = log lambda INCLUDING the d lambda / d eta Jacobian, i.e. log g(e^eta) + eta up to a constant:
# a_n (eta - log rho) below log rho, -alpha (eta - log rho) above. jac = FALSE (TEST HOOK ONLY, test 15 WRONG control) drops the Jacobian.
rp_lprior_eta <- function(rho, an, alpha, jac = TRUE) { lr <- log(rho)
  function(eta) { d <- eta - lr; (if (d < 0) an * d else -alpha * d) - (if (jac) 0 else eta) } }
rtgamma_upper <- function(sh, rate, u) {        # one draw of Gamma(sh, rate) truncated to (0, u], exact
  if (sh > 1 && (sh - 1) - rate * u >= sqrt(sh - 1)) {   # log-concave, u at least ~1 sd below the mode: exponential envelope = tangent at u
    s <- (sh - 1) / u - rate                    # (rejection is exact; a proposal x <= 0 is outside the support and rejected)
    repeat { x <- u - rexp(1, s); if (x > 0 && log(runif(1)) < (sh - 1) * (log(x / u) - (x - u) / u)) return(x) }
  }
  lp <- pgamma(u, sh, rate, log.p = TRUE)       # inverse CDF on the log lower tail: F(x) = V F(u)
  x <- qgamma(lp + log(runif(1)), sh, rate, log.p = TRUE)
  if (is.finite(x) && x > u && x <= u * (1 + 1e-10)) x <- u * (1 - 1e-12)   # a rounding miss just past u: nudge inside
  if (!is.finite(x) || x > u || !(x > 0))        # anything else fails loudly (never a fabricated draw)
    stop(sprintf("rtgamma_upper: draw failed (shape %g, rate %g, u %g, log F(u) = %.1f, x = %g)", sh, rate, u, lp, x))
  x
}
# RP's lower-truncated draw (Sol review 12-03): rtgamma_lower's envelope stalls when ell is only just past the mode (proposal rate -> 0).
# Mirror of rtgamma_upper: the tangent envelope only when ell is at least ~1 sd past the mode, else inverse CDF on the log upper tail.
# rtgamma_lower itself is unchanged, so its existing callers (P1, P2, P4, M2) keep their RNG path.
rtgamma_lower_rp <- function(sh, rate, ell) {    # one draw of Gamma(sh, rate) truncated to [ell, Inf), exact
  if (sh > 1 && rate * ell - (sh - 1) >= sqrt(sh - 1)) {
    s <- rate - (sh - 1) / ell
    repeat { x <- ell + rexp(1, s); if (log(runif(1)) < (sh - 1) * (log(x) - log(ell)) - (sh - 1) / ell * (x - ell)) return(x) }
  }
  lp <- pgamma(ell, sh, rate, lower.tail = FALSE, log.p = TRUE)
  x <- qgamma(lp + log(runif(1)), sh, rate, lower.tail = FALSE, log.p = TRUE)
  if (is.finite(x) && x < ell && x >= ell * (1 - 1e-10)) x <- ell * (1 + 1e-12)
  if (!is.finite(x) || x < ell)
    stop(sprintf("rtgamma_lower_rp: draw failed (shape %g, rate %g, ell %g, log S(ell) = %.1f, x = %g)", sh, rate, ell, lp, x))
  x
}
# k_+ when m - alpha = s <= 0 (not a Gamma kernel): on eta = log(lambda / rho) >= 0 the density is ∝ exp(s eta - x0 (e^eta - 1)),
# x0 = U rho > 0 (log-concave). Z is its integral; the draw is a numerical inverse CDF (the "scalar draw" of X4). Never used when m > alpha.
rp_tail_Z <- function(s, x0) integrate(function(e) exp(s * e - x0 * expm1(e)), 0, log1p(800 / x0), rel.tol = 1e-10, subdivisions = 2000L)$value
rp_plus_scalar <- function(s, x0, rho) {
  f <- function(e) exp(s * e - x0 * expm1(e)); E <- log1p(800 / x0); Z <- rp_tail_Z(s, x0); u <- runif(1) * Z
  e1 <- uniroot(function(e) integrate(f, 0, e, rel.tol = 1e-10, subdivisions = 2000L)$value - u, c(0, E), tol = min(1e-12, 1e-10 * E))$root
  rho * exp(e1) }
# log I_-, log I_+ (X4) for U > 0:  I_- = rho^-a_n Gamma(m + a_n) U^-(m + a_n) P(m + a_n, U rho),
#                                   I_+ = rho^alpha Gamma(m - alpha) U^-(m - alpha) Q(m - alpha, U rho)   (m > alpha),
#                                   I_+ = rho^(m) e^(-U rho) Z(m - alpha, U rho)                           (m <= alpha; Z = rp_tail_Z)
# P, Q = lower / upper regularised incomplete Gamma, in logs (pgamma log.p).
rp_log_I <- function(m, U, rho, an, alpha) {
  Am <- m + an; Ap <- m - alpha; x0 <- U * rho; lr <- log(rho)
  lm <- -an * lr + lgamma(Am) - Am * log(U) + pgamma(x0, Am, log.p = TRUE)
  lp <- if (Ap > 0) alpha * lr + lgamma(Ap) - Ap * log(U) + pgamma(x0, Ap, lower.tail = FALSE, log.p = TRUE) else
          m * lr - x0 + log(rp_tail_Z(Ap, x0))
  c(minus = lm, plus = lp)
}
# Block 3 under RP: one exact draw of lambda | theta from k_- + k_+ (X4). Branch - with probability I_- / (I_- + I_+) = plogis(log I_- - log I_+),
# then lambda from k_- / I_- = Gamma(m + a_n, U) on (0, rho] (rtgamma_upper) or from k_+ / I_+ = Gamma(m - alpha, U) on [rho, Inf)
# (rtgamma_lower_rp; the scalar draw when m <= alpha). U = 0: k_- ∝ lambda^(m + a_n - 1) and k_+ ∝ lambda^(m - alpha - 1), I_- = rho^m / (m + a_n),
# I_+ = rho^m / (alpha - m), proper only when m < alpha; otherwise the conditional is improper and the call stops.
# wrong: TEST HOOK ONLY (test 15 WRONG controls): "weights" drops the rho factors of I_- and I_+; "plus_only" always draws from k_+.
rp_lambda_draw <- function(m, U, rho, an, alpha, wrong = "none") {
  Am <- m + an; Ap <- m - alpha
  if (U > 0) {
    lI <- rp_log_I(m, U, rho, an, alpha)
    if (wrong == "weights") lI <- lI + c(an, -alpha) * log(rho)
    wm <- if (wrong == "plus_only") 0 else plogis(lI[[1L]] - lI[[2L]])
    if (runif(1) < wm) return(rtgamma_upper(Am, U, rho))
    return(if (Ap > 0) rtgamma_lower_rp(Ap, U, rho) else rp_plus_scalar(Ap, U * rho, rho))
  }
  if (!(Ap < 0)) stop("RP: ||D theta||_1 = 0 and m >= alpha, so lambda's full conditional is improper (k_+ is not integrable)")
  wm <- if (wrong == "plus_only") 0 else plogis(log(alpha - m) - log(Am))
  if (runif(1) < wm) rho * runif(1)^(1 / Am) else rho * runif(1)^(-1 / (alpha - m))
}

# ---- Gibbs sampler -----------------------------------------------------------
gibbs_pmala_aug <- function(y, tau, order = 2L, a0, b0, a_sigma, b_sigma,   # order = 2L: O16 default (k = 2)
                            gibbs_iter, gibbs_burn, delta_init, lambda_init,
                            adapt_target, adapt_gain, adapt_kappa, delta_bounds,
                            control, metric = "curv", c_fixed = 0, rho = NULL, iters = 200L,
                            mh = TRUE, adapt = TRUE, init = "y", warm = 0L, gamma_warm = 1e3,
                            prior_scale = "sigma", cmap = FALSE, kappa = 1, adapt_all = FALSE, K = 1L, asis = FALSE,
                            tol = 0, asis_q = "auto", block = 0L, block_mode = "mala",
                            verbose = TRUE, warm_lam = warm_lambda, guard = sigma_guard,
                            hyper = "fixed", h_alpha = 1, h_beta = 1000, b_init = NULL, null_gibbs = FALSE,
                            p4v = 1, p4kappa = NULL, p4beta = NULL, metric_sqrt = FALSE, line_q = 0L, line_c = 0, floor_kappa = 1e-4,
                            sigma_fixed = NULL, lambda_fixed = NULL, test_asis_unfloored = FALSE,
                            rough = "none", test_rough_wrong = "none", rp_alpha = 1, test_rp_wrong = "none") {
  # E-T21 SF-RP: hyper = "rp" (ramp-Pareto, knee 2 floor_kappa n^(r - 1/2), ramp n log(en), tail index rp_alpha; sigma_fixed required).
  # test_rp_wrong: TEST HOOK ONLY (test 15 WRONG controls): "weights" (Block 3 without the rho factors), "plus_only" (Block 3 from k_+ only),
  # "asis_jac" (ASIS prior term without the Jacobian). Never set it in a run.
  # rough (E-21 B1, Block 1d): "none" (default, the sweep is unchanged), "m1" (amplitude move at fixed lambda; any arm) or "m2" (collapsed
  # amplitude-lambda move; sampled lambda with a closed-form marginal: hyper fixed / gamma_rate / p1 / p2, prior scale "none"). The
  # projector cycles with the ASIS q grid (asis_q). test_rough_wrong: TEST HOOK ONLY (test 13): "qjac" (Jacobian n - q - 1) or "logQ".
  stopifnot(rough %in% c("none", "m1", "m2"), test_rough_wrong %in% c("none", "qjac", "logQ"))
  # test_asis_unfloored: TEST HOOK ONLY (test 11(c) WRONG control): the ASIS move ignores the floor. Never set it in a run.
  # E-21 (Theory plan v4/v4.2): sigma_fixed holds sigma at that value (Blocks 4 and the sigma guard off; arms DET and V-a'), and
  # lambda_fixed holds lambda (Blocks 3, 3b, 3c off; arm DET, lambda = c n^(r - 1/2)). NULL = sampled, the default.
  stopifnot(is.null(sigma_fixed) || (is.numeric(sigma_fixed) && sigma_fixed > 0),
            is.null(lambda_fixed) || (is.numeric(lambda_fixed) && lambda_fixed > 0))
  hier <- hyper %in% c("gamma_rate", "p3")                                     # E-21: learned rate b of the lambda prior (E-T21: also P3)
  p4eff <- identical(hyper, "p4eff")                                           # E-21 Effective P4 (Theory A2e): the P4 law on psi = lambda sigma
  p4 <- identical(hyper, "p4") || p4eff                                        # E-21 P4 prior (Theory Cor A2L) on raw lambda, or on psi
  # E-21 floored Gamma priors (Theory WRITEUP tab:sampler P1, P2; HQ 12-02): raw lambda ~ Gamma(a0, b0) [p1] or Gamma(a0, b0 n^-r) [p2],
  # r = order + 1, truncated to lambda >= ell_n = floor_kappa n^(r - 1/2). Block 3 is the exact truncated-Gamma conditional
  # Gamma(a0 + m, b + ||D theta||_1) on [ell_n, Inf) (rtgamma_lower); the ASIS term is unchanged on eta >= log ell_n and -Inf below.
  # E-T21 P3 (WRITEUP tab:sampler P3, remark (ii)): hier AND flr. The floor is on the JOINT law of (b, lambda), so Block 3c (b | lambda) is
  # the unchanged conjugate draw, Block 3 is the truncated draw above at the CURRENT b, ASIS holds b on eta >= log ell_n, and the start is
  # clamped to >= 1.01 ell_n as for P1/P2. b starts at b_init, else b0. M2 (rough = "m2") is refused under P3: it has no test there.
  flr <- hyper %in% c("p1", "p2", "p3")
  stopifnot(!identical(hyper, "p3") || rough != "m2")
  rp <- identical(hyper, "rp")                                                 # E-T21 SF-RP: ramp-Pareto soft floor (raw lambda, sigma fixed)
  stopifnot(hier || p4 || flr || rp || identical(hyper, "fixed"), !p4eff || prior_scale == "sigma",
            !flr || prior_scale == "none", !flr || (is.numeric(floor_kappa) && floor_kappa >= 0))   # floors are stated for the raw lambda
  # floor_kappa = 0 relaxes the floor (HQ 12-02, Large Prior template): p1 is then the plain Gamma(a0, b0) and p2 the rescaled Gamma
  # Gamma(a0, b0 n^-r); the draw is an ordinary Gamma (rtgamma_lower with ell = 0 reduces to qgamma(log U)) and ASIS is unrestricted.
  if (p4) { p4kappa <- p4kappa %||% (if (p4eff) 1e-6 else 1e-2)
            p4beta <- p4beta %||% (if (p4eff) p4_beta_eff(length(y)) else log(length(y))); p4ell <- p4_floor(length(y), order, p4kappa)
            p4lp <- p4_lprior_eta(length(y), order, p4v, p4beta) } else { p4ell <- 0; p4lp <- NULL }
  stopifnot(test_rp_wrong %in% c("none", "weights", "plus_only", "asis_jac"), rp || test_rp_wrong == "none")
  if (rp) {                                                                    # E-T21 SF-RP constants (merged.tex prop:v6, X4)
    pos1 <- function(v) is.numeric(v) && length(v) == 1L && is.finite(v) && v > 0   # a finite positive scalar
    stopifnot(prior_scale == "none", is.null(sigma_fixed) || pos1(sigma_fixed), pos1(floor_kappa), pos1(rp_alpha),
              rough != "m2")                                                   # E32 (Felipe 12-04): sigma learned allowed as a type-1 gap, pending the sigma-learned exactness test; M2 has no RP test
    rp_ell <- p4_floor(length(y), order, floor_kappa); rp_rho <- rp_knee(length(y), order, floor_kappa); rp_an <- rp_ramp(length(y))
    stopifnot(pos1(rp_rho), pos1(rp_an))
    p4lp <- rp_lprior_eta(rp_rho, rp_an, rp_alpha, jac = test_rp_wrong != "asis_jac")   # ASIS term; p4ell stays 0, so ASIS is unrestricted
    rp_blk_wrong <- if (test_rp_wrong %in% c("weights", "plus_only")) test_rp_wrong else "none"
  }
  if (flr) p4ell <- p4_floor(length(y), order, floor_kappa)                    # the floor (p4ell is the generic floor variable below)
  stopifnot(rough != "m2" || (!p4 && prior_scale == "none" && is.null(lambda_fixed)))   # M2 needs the closed-form lambda marginal
  b <- if (hier) (b_init %||% b0) else if (identical(hyper, "p2")) b0 * length(y)^(-(order + 1)) else b0   # rate of the lambda prior
  Qnull <- if (isTRUE(null_gibbs)) null_basis(length(y), order) else NULL      # E-21 Block 1c basis (built once)
  stopifnot(line_q == 0L || (!isTRUE(null_gibbs) && line_q > order + 1L && line_q <= length(y)), !isTRUE(metric_sqrt) || metric == "curv",
            !isTRUE(metric_sqrt) || (isTRUE(mh) && exists("pmala_move_sqrt")), line_q == 0L || exists("line_sweep_c"))   # Astra 12-02 F5: the
            # ULA diagnostic and the MinGW fallback build do not have the square-root kernel / line draws
  # line_c > 0 (E-21, Theory 12-02): the line count follows line_q_rule, on the penalty scale the theta conditional sees (lambda under
  # prior_scale "none", lambda / sigma under "sigma"). With lambda fixed it is set here, once. Otherwise line_q is the burn-in count, and
  # the rule sets the count once at the end of burn-in from the median penalty over the second half of the post-hold burn-in; frozen after.
  stopifnot(is.numeric(line_c), length(line_c) == 1L, is.finite(line_c), line_c >= 0, line_c == 0 || line_q > 0L,
            line_c == 0 || is.null(lambda_fixed) || prior_scale != "sigma" || !is.null(sigma_fixed))
  line_q_burn <- as.integer(line_q); line_lam_tilde <- NA_real_; line_sig_tilde <- NA_real_   # sigma~ is logged only (Theory 3e3a880)
  if (line_c > 0 && !is.null(lambda_fixed)) {
    line_lam_tilde <- if (prior_scale == "sigma") lambda_fixed / sigma_fixed else lambda_fixed
    line_q <- line_q_rule(length(y), order, line_lam_tilde, line_c); line_q_burn <- line_q
  }
  LB <- if (line_q > 0L) line_basis(length(y), order, as.integer(line_q)) else NULL   # E-21 cap fix: line-draw directions (built once)
  q_grid <- asis_q_grid(length(y), order, asis_q)
  Ps <- if (asis || block > 0L || rough != "none") lapply(q_grid, function(q) asis_projector(length(y), q, order)) else NULL   # built once; cycled one per sweep
  s_blk <- rep(1, length(q_grid)); acc_blk <- rep(NA_real_, gibbs_iter)        # block move: scale per q (adapted in burn-in), acceptance
  blk_target <- if (block_mode == "rw") 0.25 else 0.574
  ps <- prior_scale == "sigma"
  # cmap: alongside the posterior mean of the theta samples, accumulate the mean over post-burn-in sweeps of the
  # CONDITIONAL MODE  argmin_theta U(theta | z, lambda, sigma)  (one weighted trend-filtering solve per sweep, banded ADMM).
  # Each conditional mode is sparse in D theta; averaging it over exact posterior draws of (z, lambda, sigma) gives a
  # smooth point estimate that does not carry the sample-level roughness of an l1 posterior.
  n <- length(y); m <- n - order - 1L
  cst <- ald_const(tau)
  # init (init = "y"): theta at the data; hyperparameters at data-free defaults, NOT at their conditionals
  # given theta = y -- those (sigma -> 0, z -> 0, lambda -> (a0+m)/||D y||_1) are a degenerate self-consistent
  # mode of the joint posterior (interpolate the data, scale -> 0) that a Gibbs chain never leaves.
  # sigma0 = 1, z0 = sigma0 (prior mean), lambda0 = (a0+m)/b0 (conjugate mean at zero roughness).
  # E-13a: sigma0 from the data-only pilot fit sets the burn-in sigma guard (and the "data" init)
  pf <- pilot_fit(y, tau); sigma0 <- pf$sigma[1]
  if (identical(init, "data")) {                                               # data-based start (E-13a, default)
    theta  <- pf$theta[, 1]
    sigma  <- sigma0
    z      <- draw_z(y - theta, tau, sigma)                                    # z0 ~ its conditional given (theta0, sigma0)
    lambda <- if (is.null(lambda_init)) m else lambda_init
  } else if (is.list(init)) {                                                  # explicit state (diagnostics: cross-initialisation)
    theta <- init$theta; sigma <- init$sigma; lambda <- init$lambda; z <- init$z %||% draw_z(y - theta, tau, sigma)
  } else if (init == "y") {
    theta  <- y
    sigma  <- 1
    z      <- rep(sigma, n)
    lambda <- if (is.null(lambda_init)) m else lambda_init      # one unit of penalty per difference
  } else {
    theta  <- as.numeric(glmgen::trendfilter(seq_len(n), y, k = order, lambda = lambda_init,
                                             thinning = FALSE, control = control)$beta[, 1])
    sigma  <- sum(rho_tau(y - theta, tau)) / n
    z      <- draw_z(y - theta, tau, sigma)
    lambda <- rgamma(1, shape = a0 + m, rate = b + sum(abs(Dtheta(theta, order))) / (if (ps) sigma else 1))
  }
  if (p4) { lambda <- max(lambda, p4ell); theta <- p4_init_guard(theta, y, order) }   # P4: start on the support, ||D theta||_1 > 0 (F8)
  if (flr) lambda <- max(lambda, 1.01 * p4ell)                                 # P1/P2/P3: start inside the support (Theory 12-02; held there through the warm-up)
  rp_guard <- rp && is.null(lambda_fixed) && m >= rp_alpha                    # RP: at U = 0 lambda's conditional is improper iff m >= alpha
  if (rp) { if (!is.list(init)) lambda <- if (is.null(lambda_init)) rp_rho else lambda_init   # RP: start at the knee unless lambda_init is given
            stopifnot(is.numeric(lambda), length(lambda) == 1L, is.finite(lambda), lambda > 0)
            if (rp_guard) theta <- p4_init_guard(theta, y, order) }          # ||D theta||_1 > 0 at the start
  if (!is.null(sigma_fixed)) { sigma <- sigma_fixed; z <- draw_z(y - theta, tau, sigma) }   # fixed sigma: z0 from its conditional at it
  if (!is.null(lambda_fixed)) lambda <- lambda_fixed
  delta  <- delta_init
  keep <- gibbs_iter - gibbs_burn
  lam_acc_s <- rep(NA, gibbs_iter)
  theta_s  <- matrix(NA_real_, keep, n); cmap_sum <- numeric(n)
  lambda_s <- sigma_s <- delta_s <- acc_s <- SD_s <- b_s <- numeric(gibbs_iter)
  n_acc <- 0L
  warm_fb <- warm_ipm_bad <- guard_s <- integer(gibbs_iter)                     # E-13a logs: warm IPM fallback, IPM not converged, sigma guard
  hold <- lambda_hold_until(warm, gibbs_burn, warm_lam)
  t0 <- proc.time()[["elapsed"]]
  for (it in seq_len(gibbs_iter)) {
    lam_eff <- if (ps) lambda / sigma else lambda                               # penalty on the check-loss scale
    if (it <= warm) {                                                          # warm start: optimisation step only
      a <- 1 / (cst$t2 * sigma * z); r <- y - cst$psi * z                        # conditional MAP = weighted TF (Euclidean-in-a prox, gamma large)
      wp <- warm_prox(theta, a, r, lam_eff, gamma_warm, order, rep(-Inf, n), rep(Inf, n), 2L * iters)   # ADMM to tolerance, else IPM
      theta <- wp$theta; warm_fb[it] <- wp$fallback; warm_ipm_bad[it] <- isTRUE(wp$ipm_conv == 0)
      st <- list(theta = theta, accept = NA, log_alpha = NA)
    } else {                                                                   # Block 1: K P-MALA moves at fixed (z, lambda, sigma)
      acc_k <- la_k <- numeric(K)
      for (kk in seq_len(K)) {
        st <- pmala_step(theta, y, z, lam_eff, sigma, delta, cst, order, metric, c_fixed, rho, iters, mh, kappa, tol, sqrtm = isTRUE(metric_sqrt))
        theta <- st$theta; acc_k[kk] <- st$accept; la_k[kk] <- exp(st$log_alpha)
      }
      st <- list(theta = theta, accept = mean(acc_k), log_alpha = log(mean(la_k)))
      if (block > 0L) {                                                        # Block 1b: spline-subspace block move(s), same (z, lambda, sigma)
        jq <- (it - 1L) %% length(Ps) + 1L; a_ <- 1 / (cst$t2 * sigma * z); r_ <- y - cst$psi * z; ab <- 0
        for (bb in seq_len(block)) {
          bs <- block_step(theta, a_, r_, lam_eff, order, Ps[[jq]], s_blk[jq], block_mode); theta <- bs$theta; ab <- ab + bs$accept / block
          if (adapt && it <= gibbs_burn) s_blk[jq] <- min(max(exp(log(s_blk[jq]) + adapt_gain * it^(-adapt_kappa) * (exp(bs$log_alpha) - blk_target)), 1e-4), 10)
        }                                                                      # s: adapted in burn-in only, then frozen
        acc_blk[it] <- ab
      }
    }
    if (rough != "none" && it > warm && (rough == "m1" || it > hold)) {        # Block 1d (E-21 B1): roughness-amplitude move given z
      a_ <- 1 / (cst$t2 * sigma * z); r_ <- y - cst$psi * z; Pq <- Ps[[(it - 1L) %% length(Ps) + 1L]]   # M2 waits out the lambda hold
      rs_ <- rough_step(theta, lam_eff, a_, r_, Pq, order, rough, A = a0 + m, bstar = b, ell = p4ell,
                        q_jac = attr(Pq, "q") + (test_rough_wrong == "qjac"), drop_logQ = test_rough_wrong == "logQ")
      theta <- rs_$theta
      if (rough == "m2") { lambda <- rs_$lambda; lam_eff <- lambda }            # prior scale "none": the line draws below use the new lambda
    }
    if ((p4 || rp_guard) && it == warm) theta <- p4_init_guard(theta, y, order)  # F8: the warm-up MAP can be exactly polynomial at a large penalty
    if (!is.null(Qnull) && it > warm)                                          # Block 1c (E-21, off by default): exact null-space draw
      theta <- null_gibbs_step(theta, 1 / (cst$t2 * sigma * z), y - cst$psi * z, Qnull)
    if (!is.null(LB) && it > warm)                                             # Block 1c' (E-21 cap fix): collapsed exact line draws, z
      theta <- line_sweep_c(theta, y, tau, sigma, lam_eff, order, LB$U, LB$W)   # integrated out; must sit between Block 1 and Block 2 (z redraw)
    n_acc <- n_acc + if (is.na(st$accept)) 0 else st$accept
    z      <- draw_z(y - theta, tau, sigma)                                     # Block 2
    SD     <- sum(abs(Dtheta(theta, order)))
    if (it > hold && is.null(lambda_fixed))                                     # E-13a: lambda held at its start until sweep `hold`
      if (p4) { s3 <- p4_lambda_step(lambda, m, if (ps) SD / sigma else SD, length(y), order, p4v, p4beta, p4ell)   # Block 3 under P4
                lambda <- s3$lambda; lam_acc_s[it] <- s3$accept
      } else if (flr) {
        lambda <- rtgamma_lower(a0 + m, b + SD, p4ell)                          # Block 3 under P1/P2/P3: exact truncated Gamma (P3: at the current b)
      } else if (rp) {
        lambda <- rp_lambda_draw(m, SD, rp_rho, rp_an, rp_alpha, rp_blk_wrong)  # Block 3 under RP: exact two-kernel mixture (X4)
      } else
      lambda <- rgamma(1, shape = a0 + m, rate = b + if (ps) SD / sigma else SD)   # Block 3 (sufficient parameterisation); b = b0 unless E-21
    if (asis && it > max(warm, hold) && (!ps || p4eff) && is.null(lambda_fixed)) {          # Block 3b: ancillary redraw, theta rescales
      a_ <- 1 / (cst$t2 * sigma * z); r_ <- y - cst$psi * z; Pq <- Ps[[(it - 1L) %% length(Ps) + 1L]]
      as_ <- if (p4eff) asis_psi_step(theta, lambda, sigma, a_, r_, Pq, order, p4lp, p4ell) else
             asis_step(theta, lambda, a_, r_, a0, b, Pq, order, lprior = p4lp, eta_lo = if (isTRUE(test_asis_unfloored)) -Inf else log(p4ell))
      lambda <- as_$lambda; theta <- as_$theta
      SD <- sum(abs(Dtheta(theta, order)))                                       # ASIS target: prior Gamma(a0, b) at the CURRENT b
    }
    if (hier && it > hold && is.null(lambda_fixed)) b <- draw_b_hyper(lambda, a0, h_alpha, h_beta)   # Block 3c (E-21): b | lambda; held with lambda
    if (is.null(sigma_fixed)) {
      sigma  <- draw_sigma(y, theta, z, cst, a_sigma, b_sigma,                  # Block 4
                           lambda_SD = if (ps) lambda * SD else 0, m = if (ps) m else 0)
      if (it <= gibbs_burn && is.finite(guard) && is.finite(sigma) && sigma > guard * sigma0) {   # E-13a: burn-in sigma-runaway guard
        sigma <- sigma0; guard_s[it] <- 1L }
    }
    if (adapt && it > warm && (adapt_all || it <= gibbs_burn)) {                # adapt delta (diminishing gain)
      delta <- exp(log(delta) + adapt_gain * it^(-adapt_kappa) * (exp(st$log_alpha) - adapt_target))
      delta <- min(max(delta, delta_bounds[1]), delta_bounds[2])
    }
    if (!is.finite(sigma) || !is.finite(lambda) || !all(is.finite(theta)))
      stop(sprintf("non-finite state at sweep %d: sigma %g lambda %g theta finite %d", it, sigma, lambda, all(is.finite(theta))))
    lambda_s[it] <- lambda; b_s[it] <- b; sigma_s[it] <- sigma; delta_s[it] <- delta; acc_s[it] <- st$accept; SD_s[it] <- SD
    if (it > gibbs_burn) {
      theta_s[it - gibbs_burn, ] <- theta
      if (cmap) { a <- 1 / (cst$t2 * sigma * z); r <- y - cst$psi * z
        cmap_sum <- cmap_sum + prox_T(theta, a, r, lam_eff, gamma_warm, a, 0, order, rho = median(a), iters = 2L * iters) }
    }
    if (line_c > 0 && is.null(lambda_fixed) && it == gibbs_burn) {              # E-21 line rule: set q once, frozen for sampling
      w0 <- max(warm, hold); w <- seq.int(w0 + (gibbs_burn - w0) %/% 2L + 1L, gibbs_burn)
      stopifnot(gibbs_burn > w0)
      line_lam_tilde <- median(if (ps) lambda_s[w] / sigma_s[w] else lambda_s[w])
      line_q <- line_q_rule(n, order, line_lam_tilde, line_c); LB <- line_basis(n, order, line_q)
    }
    if (line_c > 0 && it == gibbs_burn) {     # log sigma~ at burn-in end over the same window (c was calibrated at sigma ~ .13-.15); no effect on the chain
      w0 <- max(warm, hold); line_sig_tilde <- median(sigma_s[seq.int(w0 + (gibbs_burn - w0) %/% 2L + 1L, gibbs_burn)])
    }
    if (verbose && it %% 500 == 0)
      cat(sprintf("it %5d | acc %.3f | delta %.2e | lambda %8.2f | sigma %.4f | %.0fs\n",
                  it, n_acc / it, delta, lambda, sigma, proc.time()[["elapsed"]] - t0))
  }
  out <- list(theta = theta_s, theta_cmap = if (cmap) cmap_sum / keep else NULL,
       lambda = lambda_s, b = b_s, hyper = hyper, null_gibbs = isTRUE(null_gibbs), metric_sqrt = isTRUE(metric_sqrt), line_q = as.integer(line_q),
       line_c = line_c, line_q_burn = line_q_burn, line_lambda_tilde = line_lam_tilde, line_sigma_tilde = line_sig_tilde, lambda_acc = mean(lam_acc_s[(gibbs_burn + 1):gibbs_iter]),
       p4_floor = if (p4 || flr) p4ell else NA_real_, p4_beta = if (p4) p4beta else NA_real_, prior_rate = b, sigma = sigma_s, delta = delta_s, acc = acc_s, SD = SD_s,
       acc_post = mean(acc_s[(gibbs_burn + 1):gibbs_iter]), delta_final = delta, adapt = adapt, adapt_all = adapt_all,
       sigma_fixed = sigma_fixed, lambda_fixed = lambda_fixed, floor_kappa = if (flr) floor_kappa else NA_real_,
       asis_q_grid = if (asis || rough != "none") q_grid else NULL, rough = rough,
       acc_block = acc_blk, acc_block_post = if (block > 0L) mean(acc_blk[(gibbs_burn + 1):gibbs_iter]) else NA, s_block = s_blk,
       final = list(theta = theta, z = z, sigma = sigma, lambda = lambda, b = b), seconds = proc.time()[["elapsed"]] - t0,
       warm_fallback = warm_fb, warm_ipm_unconverged = warm_ipm_bad, sigma_guard = guard_s, sigma0 = sigma0, lambda_hold_until = hold,
       n_ipm_fallback = sum(warm_fb), n_sigma_guard = sum(guard_s))           # E-13a counters: warm sweeps solved by the IPM; sigma-guard firings
  if (rp) out$rp <- list(rho = rp_rho, ell = rp_ell, a_n = rp_an, alpha = rp_alpha, kappa = floor_kappa, test_rp_wrong = test_rp_wrong)   # RP only:
  out                                                                          # the other hypers return the 9f2476f list unchanged
}

# ---- Unit tests --------------------------------------------------------------
run_tests <- function() {
  cat("== test 1: augmentation reproduces the ALD(0, sigma, tau) ==\n")
  set.seed(7); tt <- 0.3; sg <- 0.7; cst <- ald_const(tt); N <- 2e5
  zz <- rexp(N, rate = 1 / sg)
  ee <- cst$psi * zz + sqrt(cst$t2 * sg * zz) * rnorm(N)
  F_ald <- function(u) ifelse(u < 0, tt * exp((1 - tt) * u / sg), 1 - (1 - tt) * exp(-tt * u / sg))
  grid <- c(-2, -1, -0.3, 0, 0.3, 1, 2, 4)
  dev <- max(abs(ecdf(ee)(grid) - F_ald(grid)))
  cat(sprintf("   max |ecdf - F_ALD| = %.4f  (MC sd ~ %.4f)  P(eps<0) = %.4f vs tau = %.2f\n",
              dev, 0.5 / sqrt(N), mean(ee < 0), tt))
  stopifnot(dev < 0.01)

  cat("== test 2: z conditional (InvGauss on 1/z) matches the GIG kernel ==\n")
  set.seed(8); e0 <- 0.4; sg <- 0.7; tt <- 0.3; cst <- ald_const(tt)
  zs <- draw_z(rep(e0, 2e5), tt, sg)
  chi <- e0^2 / (cst$t2 * sg); psi_g <- cst$psi^2 / (cst$t2 * sg) + 2 / sg
  # GIG(1/2, chi, psi) moments via Bessel K: E z = sqrt(chi/psi) K_{3/2}(w)/K_{1/2}(w), w = sqrt(chi psi)
  w <- sqrt(chi * psi_g)
  Ez <- sqrt(chi / psi_g) * besselK(w, 1.5) / besselK(w, 0.5)
  cat(sprintf("   E z: sample %.5f vs GIG %.5f\n", mean(zs), Ez))
  stopifnot(abs(mean(zs) - Ez) / Ez < 0.01)

  cat("== test 3: prox_U returns the minimiser of the weighted objective ==\n")
  set.seed(9); nn <- 120; ord <- 2L; lam <- 3; gam <- 0.05
  a <- rexp(nn) * 20 + 1; r <- sin(seq_len(nn) / 15) + rnorm(nn, 0, 0.2); x <- r + rnorm(nn, 0, 0.3)
  p_g <- prox_U_glmgen(x, a, r, lam, gam, ord, trendfilter.control.list(max_iter = 5000L, obj_tol = 1e-10))
  p_c <- prox_T(x, a, r, lam, gam, rep(1, nn), 0, ord, iters = 5000L)
  obj <- function(th) U_cond(th, a, r, lam, ord) + sum((th - x)^2) / (2 * gam)
  worse <- replicate(300, obj(p_c + rnorm(nn, 0, 1e-3)) > obj(p_c))
  cat(sprintf("   perturbations with larger objective: %d / 300 | ||ADMM - glmgen|| = %.2e\n", sum(worse), sqrt(sum((p_c - p_g)^2))))
  stopifnot(all(worse), sqrt(sum((p_c - p_g)^2)) < 1e-4)
  cat("== test 3b: metric prox (c > 0) is the minimiser of U + ||.||_M^2/(2 gamma) ==\n")
  cc <- 50; Dm <- diff(diag(nn), differences = ord + 1); Mm <- diag(nn) + cc * crossprod(Dm)
  p_m <- prox_T(x, a, r, lam, gam, rep(1, nn), cc, ord, iters = 5000L)
  objm <- function(th) U_cond(th, a, r, lam, ord) + as.numeric(t(th - x) %*% Mm %*% (th - x)) / (2 * gam)
  worse <- replicate(300, objm(p_m + rnorm(nn, 0, 1e-4)) > objm(p_m))
  cat(sprintf("   perturbations with larger objective: %d / 300\n", sum(worse)))
  stopifnot(all(worse))

  # batch-means standard error of a column mean
  bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
  run_pmala <- function(M, th, yy, zz, lam, sg, delta, cst, ord, cc, iters = 300L, metric = "fixed", step = pmala_step) {
    S <- matrix(NA, M, length(th)); acc <- 0
    for (i in seq_len(M)) {
      st <- step(th, yy, zz, lam, sg, delta, cst, ord, metric, cc, iters = iters); th <- st$theta; acc <- acc + st$accept
      S[i, ] <- th
    }
    list(S = S, acc = acc / M)
  }

  cat("== test 4a: lambda = 0, c = 20 -> conditional is N(r_i, 1/a_i) exactly; prox and metric non-trivial ==\n")
  set.seed(10); nn <- 8; ord <- 1L; sg <- 0.5; tt <- 0.3; cst <- ald_const(tt)
  yy <- cumsum(rnorm(nn, 0, 0.3)); zz <- rexp(nn, 1 / sg)
  a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
  M <- 60000L; out <- run_pmala(M, r, yy, zz, 0, sg, 1.0, cst, ord, cc = 20); S1 <- out$S[-(1:5000), ]
  m1 <- colMeans(S1); se1 <- apply(S1, 2, bm_se); s1 <- apply(S1, 2, sd)
  se_s1 <- apply(S1, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)   # delta-method se of sd
  zsc <- (m1 - r) / se1; zsd <- (s1 - 1 / sqrt(a)) / se_s1
  cat(sprintf("   acc %.2f | max |mean z| = %.2f | max |sd z| = %.2f | max |sd ratio - 1| = %.3f\n",
              out$acc, max(abs(zsc)), max(abs(zsd)), max(abs(s1 * sqrt(a) - 1))))
  stopifnot(max(abs(zsc)) < 4, max(abs(zsd)) < 4)

  cat("== test 4b: lambda > 0, c = 5, n = 4, first differences -> P-MALA vs exact grid integration of U ==\n")
  set.seed(11); nn <- 4; ord <- 0L; lam <- 2; sg <- 0.5; tt <- 0.3; cst <- ald_const(tt)
  yy <- cumsum(rnorm(nn, 0, 0.3)); zz <- rexp(nn, 1 / sg)
  a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
  # exact reference: 4-d grid, r_i +/- 5 posterior-sd-scale, 45 points per axis
  ax <- lapply(seq_len(nn), function(i) seq(r[i] - 5 / sqrt(a[i]), r[i] + 5 / sqrt(a[i]), length.out = 45L))
  G <- as.matrix(expand.grid(ax))
  lp <- -(G - rep(r, each = nrow(G)))^2 %*% (a / 2) - lam * rowSums(abs(G[, -1] - G[, -nn]))
  wgt <- exp(lp - max(lp)); wgt <- wgt / sum(wgt)
  m_ex <- colSums(G * as.vector(wgt)); s_ex <- sqrt(colSums(G^2 * as.vector(wgt)) - m_ex^2)
  out <- run_pmala(M, r, yy, zz, lam, sg, 0.6, cst, ord, cc = 5); S1 <- out$S[-(1:5000), ]
  m1 <- colMeans(S1); se1 <- apply(S1, 2, bm_se); s1 <- apply(S1, 2, sd)
  se_s1 <- apply(S1, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)   # delta-method se of sd
  cat(sprintf("   P-MALA acc %.2f | max |mean z| = %.2f | max |sd z| = %.2f | exact sd ~ %.3f | max |sd ratio - 1| = %.3f\n",
              out$acc, max(abs(m1 - m_ex) / se1), max(abs(s1 - s_ex) / se_s1), mean(s_ex), max(abs(s1 / s_ex - 1))))
  stopifnot(max(abs(m1 - m_ex) / se1) < 4, max(abs(s1 - s_ex) / se_s1) < 4)

  cat("== test 4c: same target, curvature metric P = diag(a) + 3 lambda^2/2 D'D (kappa = 3), delta = 1 ==\n")
  pm_k3 <- function(...) pmala_step(..., kappa = 3)
  out <- run_pmala(M, r, yy, zz, lam, sg, 1.0, cst, ord, 0, metric = "curv", step = pm_k3); S1 <- out$S[-(1:5000), ]
  m1 <- colMeans(S1); se1 <- apply(S1, 2, bm_se); s1 <- apply(S1, 2, sd)
  se_s1 <- apply(S1, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
  cat(sprintf("   P-MALA acc %.2f | max |mean z| = %.2f | max |sd z| = %.2f | max |sd ratio - 1| = %.3f\n",
              out$acc, max(abs(m1 - m_ex) / se1), max(abs(s1 - s_ex) / se_s1), max(abs(s1 / s_ex - 1))))

  cat("== test 5: fused pmala_move reproduces the separate proxes (tol = 0) and the early exit matches to 1e-6 ==\n")
  set.seed(12); nn <- 200; ord <- 2L; sg <- 0.3; tt <- 0.5; cst <- ald_const(tt); lam <- 300
  yy <- sin(seq_len(nn) / 30) + rnorm(nn, 0, 0.2); zz <- rexp(nn, 1 / sg); th0 <- yy + rnorm(nn, 0, 0.05)
  a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz; Mm <- metric_dc("curv", a, lam, 0, 3); delta <- 0.2; gam <- delta / 2
  rho <- 0.1 * (mean(Mm$d) + Mm$c) / gam; xi <- rnorm(nn)
  mv <- pmala_move(th0, a, r, lam, gam, Mm$d, Mm$c, ord, rho, 150L, 0, xi, delta)
  p1 <- prox_T(th0, a, r, lam, gam, Mm$d, Mm$c, ord, rho, 150L); prop <- p1 + sqrt(delta) * minv_sqrt_noise(xi, Mm$d, Mm$c, ord)
  p2 <- prox_T(prop, a, r, lam, gam, Mm$d, Mm$c, ord, rho, 150L)
  d1 <- max(abs(mv$p - p1)); d2 <- max(abs(mv$prop - prop)); d3 <- max(abs(mv$pstar - p2))
  d4 <- abs(mv$q_fwd - mnorm2(prop - p1, Mm$d, Mm$c, ord)); d5 <- abs(mv$q_rev - mnorm2(th0 - p2, Mm$d, Mm$c, ord))
  mv2 <- pmala_move(th0, a, r, lam, gam, Mm$d, Mm$c, ord, rho, 2000L, 1e-8, xi, delta)
  ref <- prox_T(th0, a, r, lam, gam, Mm$d, Mm$c, ord, rho, 20000L)
  cat(sprintf("   fused vs separate: %.1e %.1e %.1e %.1e %.1e | early exit at %d/%d its, ||T - T_ref(20k)|| = %.1e (150 its: %.1e)\n",
              d1, d2, d3, d4, d5, mv2$iters[1], mv2$iters[2], max(abs(mv2$p - ref)), max(abs(p1 - ref))))
  stopifnot(max(d1, d2, d3) < 1e-10, max(d4, d5) < 1e-6, max(abs(mv2$p - ref)) < 1e-6)

  cat("== test 6: ASIS-interwoven (theta, lambda) Gibbs vs grid integration of the lambda-marginalised target, n = 4 ==\n")
  # joint: exp(-sum a (th-r)^2/2) lam^m e^{-lam ||D th||_1} lam^{a0-1} e^{-b0 lam};  marginal over lambda: (b0 + ||D th||_1)^{-(m+a0)}
  set.seed(13); nn <- 4; ord <- 0L; mm <- nn - 1; a0_ <- 1; b0_ <- 0.5; sg <- 0.5; tt <- 0.3; cst <- ald_const(tt)
  yy <- cumsum(rnorm(nn, 0, 0.3)); zz <- rexp(nn, 1 / sg); a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
  ax <- lapply(seq_len(nn), function(i) seq(r[i] - 5 / sqrt(a[i]), r[i] + 5 / sqrt(a[i]), length.out = 45L)); G <- as.matrix(expand.grid(ax))
  SDg <- rowSums(abs(G[, -1] - G[, -nn]))
  lp <- -(G - rep(r, each = nrow(G)))^2 %*% (a / 2) - (mm + a0_) * log(b0_ + SDg)
  wgt <- exp(lp - max(lp)); wgt <- as.vector(wgt / sum(wgt))
  m_ex <- colSums(G * wgt); s_ex <- sqrt(colSums(G^2 * wgt) - m_ex^2); lam_ex <- sum(wgt * (mm + a0_) / (b0_ + SDg))
  P1 <- asis_projector(nn, ord + 1L, ord); th <- r; lam <- 2; M2 <- 80000L; S <- matrix(NA, M2, nn); L <- numeric(M2); acc <- 0
  for (i in seq_len(M2)) {
    st <- pmala_step(th, yy, zz, lam, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3); th <- st$theta; acc <- acc + st$accept
    lam <- rgamma(1, a0_ + mm, b0_ + sum(abs(diff(th))))
    as_ <- asis_step(th, lam, a, r, a0_, b0_, P1, ord); lam <- as_$lambda; th <- as_$theta
    S[i, ] <- th; L[i] <- lam
  }
  S1 <- S[-(1:5000), ]; L1 <- L[-(1:5000)]
  m1 <- colMeans(S1); se1 <- apply(S1, 2, bm_se); s1 <- apply(S1, 2, sd)
  se_s1 <- apply(S1, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
  cat(sprintf("   acc %.2f | max |mean z| = %.2f | max |sd z| = %.2f | E lambda: chain %.3f (se %.3f) vs exact %.3f\n",
              acc / M2, max(abs(m1 - m_ex) / se1), max(abs(s1 - s_ex) / se_s1), mean(L1), bm_se(L1), lam_ex))
  stopifnot(max(abs(m1 - m_ex) / se1) < 4, max(abs(s1 - s_ex) / se_s1) < 4, abs(mean(L1) - lam_ex) / bm_se(L1) < 4)

  cat("== test 6b: generalised ASIS (enlarged held-fixed subspace) vs the same grid reference; a wrong Jacobian must fail ==\n")
  # Subspaces of R^4 that strictly contain the constants (null(D) for k = 0): q = 2 linear, q = 3 a non-polynomial basis (constants +
  # two fixed bumps), each with its true Jacobian (must pass), then the q = 3 subspace with the q = 1 Jacobian (power check: must fail).
  xs4 <- seq_len(nn) / nn
  bases <- list(lin = cbind(1, xs4), bump = cbind(1, c(0, 1, 0.5, 0), c(0.2, 0, 1, 0.3)))
  cases <- list(list(b = "lin", qj = 2), list(b = "bump", qj = 3), list(b = "bump", qj = 1))
  for (cs in cases) {
    Pg <- asis_projector(nn, NA, ord, basis = bases[[cs$b]])
    set.seed(100 + cs$qj); th <- r; lam <- 2; S <- matrix(NA, M2, nn); L <- numeric(M2)
    for (i in seq_len(M2)) {
      st <- pmala_step(th, yy, zz, lam, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3); th <- st$theta
      lam <- rgamma(1, a0_ + mm, b0_ + sum(abs(diff(th))))
      as_ <- asis_step(th, lam, a, r, a0_, b0_, Pg, ord, q_jac = cs$qj); lam <- as_$lambda; th <- as_$theta
      S[i, ] <- th; L[i] <- lam
    }
    S1 <- S[-(1:5000), ]; L1 <- L[-(1:5000)]
    m1 <- colMeans(S1); se1 <- apply(S1, 2, bm_se); s1 <- apply(S1, 2, sd)
    se_s1 <- apply(S1, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
    zz_ <- c(max(abs(m1 - m_ex) / se1), max(abs(s1 - s_ex) / se_s1), abs(mean(L1) - lam_ex) / bm_se(L1))
    right <- cs$qj == attr(Pg, "q")
    cat(sprintf("   subspace %-4s q = %d, Jacobian q = %d (%s) | max |mean z| %.2f | max |sd z| %.2f | E lambda z %.2f\n",
                cs$b, attr(Pg, "q"), cs$qj, if (right) "correct" else "WRONG", zz_[1], zz_[2], zz_[3]))
    if (right) stopifnot(max(zz_) < 4) else stopifnot(max(zz_) > 8)     # power check: the wrong Jacobian is detected decisively
  }

  cat("== test 6c: banded B-spline projector = dense projection, reproduces quadratics, O(n) cost ==\n")
  set.seed(14); nb <- 500; Pb <- asis_projector(nb, 20L, 2L); xb <- seq_len(nb) / nb
  Bd <- splines::bs(xb, knots = seq(xb[1], xb[nb], length.out = 18)[-c(1, 18)], degree = 3, intercept = TRUE,
                    Boundary.knots = range(xb)); Qd <- qr.Q(qr(Bd)); tv <- cumsum(rnorm(nb))
  d_dense <- max(abs(Pb(tv) - Qd %*% crossprod(Qd, tv))); quad <- 3 - 2 * xb + 5 * xb^2; d_quad <- max(abs(Pb(quad) - quad))
  tm <- sapply(c(2000L, 20000L), function(nt) { Pt <- asis_projector(nt, as.integer(nt / 25), 2L); v <- rnorm(nt)
    system.time(for (i in 1:50) Pt(v))[["elapsed"]] / 50 })
  cat(sprintf("   |P - dense| = %.1e | |P quad - quad| = %.1e | per call: n = 2000 %.2f ms, n = 20000 %.2f ms (ratio %.1f for 10x n, q = n/25)\n",
              d_dense, d_quad, 1e3 * tm[1], 1e3 * tm[2], tm[2] / tm[1]))
  stopifnot(d_dense < 1e-8, d_quad < 1e-8, attr(Pb, "q") == 20L, tm[2] / tm[1] < 25)

  cat("== test 6d: theta block move (spline subspace, q = 5, n = 7, k = 1) + P-MALA vs importance sampling; a wrong ratio must fail ==\n")
  # target theta | z, lambda, sigma: exp(-sum a (theta - r)^2 / 2 - lambda ||D theta||_1).  IS reference: proposal N(r, A^-1) (the
  # likelihood factor, exact), weight exp(-lambda ||D theta||_1) <= 1; its standard error enters the z-scores.
  set.seed(15); nn <- 7; ord <- 1L; lam <- 3; sg <- 0.5; tt <- 0.3; cst <- ald_const(tt)
  yy <- cumsum(rnorm(nn, 0, 0.3)); zz <- rexp(nn, 1 / sg); a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
  Nis <- 2e6; G <- matrix(rnorm(Nis * nn), Nis, nn) / rep(sqrt(a), each = Nis) + rep(r, each = Nis)
  lw <- -lam * rowSums(abs(G[, 3:nn] - 2 * G[, 2:(nn - 1)] + G[, 1:(nn - 2)])); w <- exp(lw - max(lw)); w <- w / sum(w)
  m_ex <- colSums(G * w); C <- G - rep(m_ex, each = Nis); v_ex <- colSums(C^2 * w); s_ex <- sqrt(v_ex)
  se_m_is <- sqrt(colSums(w^2 * C^2)); se_s_is <- sqrt(colSums(w^2 * (C^2 - rep(v_ex, each = Nis))^2)) / (2 * s_ex)
  ess_is <- 1 / sum(w^2); rm(G, C)
  P5 <- asis_projector(nn, 5L, ord); M3 <- 60000L
  for (cs in list(list(mode = "mala", wrong = FALSE), list(mode = "rw", wrong = FALSE), list(mode = "rw", wrong = TRUE))) {
    set.seed(200 + cs$wrong); th <- r; S <- matrix(NA, M3, nn); accb <- 0; s_b <- 0.2   # s = 0.2: block acceptance ~0.5 (mala) / ~0.4 (rw) here
    for (i in seq_len(M3)) {
      st <- pmala_step(th, yy, zz, lam, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3); th <- st$theta
      bs <- block_step(th, a, r, lam, ord, P5, s_b, cs$mode, wrong = cs$wrong); th <- bs$theta; accb <- accb + bs$accept
      S[i, ] <- th
    }
    S1 <- S[-(1:5000), ]; m1 <- colMeans(S1); se1 <- apply(S1, 2, bm_se); s1 <- apply(S1, 2, sd)
    se_s1 <- apply(S1, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
    zm <- max(abs(m1 - m_ex) / sqrt(se1^2 + se_m_is^2)); zs <- max(abs(s1 - s_ex) / sqrt(se_s1^2 + se_s_is^2))
    cat(sprintf("   block %-4s %-7s | block acc %.2f | IS ESS %.0f | max |mean z| %.2f | max |sd z| %.2f | max |sd ratio - 1| %.3f\n",
                cs$mode, if (cs$wrong) "WRONG" else "correct", accb / M3, ess_is, zm, zs, max(abs(s1 / s_ex - 1))))
    if (!cs$wrong) stopifnot(max(zm, zs) < 4) else stopifnot(max(zm, zs) > 8)
  }
  cat("== test 7 (E-21): learned prior rate b -- prior-only beta-prime check; (theta, lambda, b) Gibbs + ASIS at the current b vs grid ==\n")
  # (a) no data, no differences: lambda | b ~ Gamma(a, b), b | lambda ~ Gamma(alpha + a, beta + lambda)  =>  lambda / (beta + lambda) ~ Beta(a, alpha)
  set.seed(21); ah <- 2; al <- 3; be <- 5; lam <- 1; bb <- 1; M7 <- 40000L; U7 <- numeric(M7)
  for (i in seq_len(M7)) { lam <- rgamma(1, ah, bb); bb <- draw_b_hyper(lam, ah, al, be); U7[i] <- lam / (be + lam) }
  U7 <- U7[seq(1001, M7, by = 10)]; ks <- suppressWarnings(ks.test(U7, "pbeta", ah, al))
  cat(sprintf("   prior-only: KS D = %.4f, p = %.3f (n = %d thinned draws) vs Beta(%g, %g)\n", ks$statistic, ks$p.value, length(U7), ah, al))
  stopifnot(ks$p.value > 0.001)
  # (b) n = 3, k = 0: target exp(-sum a (th-r)^2/2) lam^m e^{-lam ||D th||_1} Gamma(lam; a, b) Gamma(b; alpha, beta).
  #     Exact reference: integrate lambda in closed form, b on a log grid:  w(th, b) ∝ exp(-...) b^a (b + SD)^-(m+a) Gamma(b; alpha, beta).
  #     The chain must match; the same chain with the ASIS step at a FIXED wrong rate (b = 20) must fail (power check).
  #     (a, alpha, beta) = (2, 5, 5) keeps E lambda finite: with alpha <= m + 1 the n = 3 posterior has an integrable singularity at
  #     ||D th||_1 -> 0, b -> 0 and E lambda = Inf, which no grid resolves.
  set.seed(22); nn <- 3; ord <- 0L; mm <- nn - 1; ah <- 2; al <- 5; be <- 5; sg <- 0.5; tt <- 0.3; cst <- ald_const(tt)
  yy <- cumsum(rnorm(nn, 0, 0.3)); zz <- rexp(nn, 1 / sg); a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
  ax <- lapply(seq_len(nn), function(i) seq(r[i] - 5 / sqrt(a[i]), r[i] + 5 / sqrt(a[i]), length.out = 45L)); G <- as.matrix(expand.grid(ax))
  SDg <- rowSums(abs(G[, -1] - G[, -nn])); lth <- as.vector(-(G - rep(r, each = nrow(G)))^2 %*% (a / 2))
  u <- seq(log(1e-6), log(60), length.out = 600); bg <- exp(u)               # b nodes; du-weights constant
  lb <- ah * u + dgamma(bg, al, be, log = TRUE) + u                            # b^a * Gamma(b; alpha, beta) * db/du
  W <- exp(outer(lth, rep(1, length(u))) + rep(lb, each = length(lth)) - (mm + ah) * log(outer(SDg, bg, "+")))
  W <- W / sum(W); wt <- rowSums(W); wb <- colSums(W)
  m_ex <- colSums(G * wt); s_ex <- sqrt(colSums(G^2 * wt) - m_ex^2)
  lam_ex <- sum(W * (mm + ah) / outer(SDg, bg, "+")); b_ex <- sum(wb * bg); rm(W)
  P1 <- asis_projector(nn, ord + 1L, ord); M2 <- 80000L
  for (wrong in c(FALSE, TRUE)) {
    set.seed(23); th <- r; lam <- 2; bb <- 1; S <- matrix(NA, M2, nn); L <- B <- numeric(M2)
    for (i in seq_len(M2)) {
      st <- pmala_step(th, yy, zz, lam, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3); th <- st$theta
      lam <- rgamma(1, ah + mm, bb + sum(abs(diff(th))))
      as_ <- asis_step(th, lam, a, r, ah, if (wrong) 20 else bb, P1, ord); lam <- as_$lambda; th <- as_$theta
      bb <- draw_b_hyper(lam, ah, al, be)
      S[i, ] <- th; L[i] <- lam; B[i] <- bb
    }
    S1 <- S[-(1:5000), ]; L1 <- L[-(1:5000)]; B1 <- B[-(1:5000)]
    m1 <- colMeans(S1); se1 <- apply(S1, 2, bm_se); s1 <- apply(S1, 2, sd)
    se_s1 <- apply(S1, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
    zz_ <- c(max(abs(m1 - m_ex) / se1), max(abs(s1 - s_ex) / se_s1), abs(mean(L1) - lam_ex) / bm_se(L1), abs(mean(B1) - b_ex) / bm_se(B1))
    cat(sprintf("   ASIS at %-13s | max |mean z| %.2f | max |sd z| %.2f | E lambda %.3f vs %.3f (z %.2f) | E b %.3f vs %.3f (z %.2f)\n",
                if (wrong) "fixed b = 20" else "current b", zz_[1], zz_[2], mean(L1), lam_ex, zz_[3], mean(B1), b_ex, zz_[4]))
    if (!wrong) stopifnot(max(zz_) < 4) else stopifnot(max(zz_) > 8)
  }
  cat("== test 8 (E-21, Block 1c): exact null-space draw -- block vs its Gaussian conditional; joint (theta, lambda, b) chain vs grid ==\n")
  # (a) block only: n = 40, order 2, fixed theta. Every draw must keep D theta, and c = Q'theta must be N(mu, S) with mu, S from a
  #     separate weighted least-squares solve. Power: the same draw with unit weights (ignoring a) must fail.
  set.seed(81); n8 <- 40L; o8 <- 2L; a8 <- rexp(n8) + 0.2; r8 <- cumsum(rnorm(n8)); th8 <- r8 + rnorm(n8); Q8 <- null_basis(n8, o8)
  v8 <- th8 - Q8 %*% (t(Q8) %*% th8); S8 <- solve(t(Q8) %*% diag(a8) %*% Q8); mu8 <- as.numeric(S8 %*% t(Q8) %*% (a8 * (r8 - v8)))
  M8 <- 40000L
  for (wrong in c(FALSE, TRUE)) {
    C8 <- matrix(NA, M8, o8 + 1L); dD <- 0
    for (i in seq_len(M8)) { t1 <- null_gibbs_step(th8, if (wrong) rep(mean(a8), n8) else a8, r8, Q8); C8[i, ] <- crossprod(Q8, t1)
                             if (i <= 200L) dD <- max(dD, abs(Dtheta(t1, o8) - Dtheta(th8, o8))) }
    zm <- max(abs(colMeans(C8) - mu8) / sqrt(diag(S8) / M8)); zv <- max(abs(apply(C8, 2, var) / diag(S8) - 1) / sqrt(2 / M8))
    zc <- abs(cov(C8)[1, 2] - S8[1, 2]) / sqrt((S8[1, 1] * S8[2, 2] + S8[1, 2]^2) / M8)
    cat(sprintf("   block %-7s | max |D theta change| %.1e | max |mean z| %.2f | max |var z| %.2f | cov(1,2) z %.2f\n",
                if (wrong) "WRONG" else "correct", dD, zm, zv, zc))
    stopifnot(dD < 1e-9)
    if (!wrong) stopifnot(max(zm, zv, zc) < 4) else stopifnot(max(zm, zv, zc) > 8)
  }
  # (b) the test-7 (b) chain (n = 3, k = 0, (a, alpha, beta) = (2, 5, 5), same exact grid reference) with Block 1c added after P-MALA
  Q1 <- null_basis(nn, ord); set.seed(24); th <- r; lam <- 2; bb <- 1; S <- matrix(NA, M2, nn); L <- B <- numeric(M2)
  for (i in seq_len(M2)) {
    st <- pmala_step(th, yy, zz, lam, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3); th <- st$theta
    th <- null_gibbs_step(th, a, r, Q1)
    lam <- rgamma(1, ah + mm, bb + sum(abs(diff(th))))
    as_ <- asis_step(th, lam, a, r, ah, bb, P1, ord); lam <- as_$lambda; th <- as_$theta
    bb <- draw_b_hyper(lam, ah, al, be)
    S[i, ] <- th; L[i] <- lam; B[i] <- bb
  }
  S1 <- S[-(1:5000), ]; L1 <- L[-(1:5000)]; B1 <- B[-(1:5000)]
  m1 <- colMeans(S1); se1 <- apply(S1, 2, bm_se); s1 <- apply(S1, 2, sd)
  se_s1 <- apply(S1, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
  zm8 <- abs(m1 - m_ex) / se1; zs8 <- abs(s1 - s_ex) / se_s1
  zl8 <- abs(mean(L1) - lam_ex) / bm_se(L1); zb8 <- abs(mean(B1) - b_ex) / bm_se(B1)
  cat(sprintf("   joint + 1c | mean z %s | sd z %s | E lambda %.3f vs %.3f (z %.2f) | E b %.3f vs %.3f (z %.2f)\n",
              paste(sprintf("%.2f", zm8), collapse = "/"), paste(sprintf("%.2f", zs8), collapse = "/"), mean(L1), lam_ex, zl8, mean(B1), b_ex, zb8))
  stopifnot(max(zm8, zs8, zl8, zb8) < 4)
  test_p4()
  test_capfix()
  test_floor()
  test_p3()
  test_fixed()
  test_rough()
  test_rp()
  cat("all tests passed\n")
}

# E-21 test 9: P4 prior (Theory Cor A2L). Self-contained so it can run alone: load the preamble, load_prox_cpp(), test_p4().
test_p4 <- function() {
  bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
  cat("== test 9 (E-21): P4 lambda prior -- direct prior vs density; lambda kernel vs density (free / floor binding); n = 3 joint chain vs grid ==\n")
  gcdf <- function(logf, lo, hi, N = 200001L) {            # CDF in lambda from a log-density in eta = log lambda on [lo, hi]
    e <- seq(lo, hi, length.out = N); l <- logf(e); w <- exp(l - max(l)); cw <- cumsum((w[-1] + w[-N]) / 2); cw <- c(0, cw / cw[N - 1])
    f <- approxfun(e, cw, yleft = 0, yright = 1); function(x) f(log(x)) }
  # (a) direct prior draws vs the stated density lambda^(-v/r - 1) exp(-beta n lambda^(-1/r)) on [ell, Inf)
  set.seed(91); n9 <- 1000; o9 <- 2L; r9 <- o9 + 1; v9 <- 1; be9 <- log(n9); el9 <- p4_floor(n9, o9, 1e-2)
  X <- draw_p4_prior(20000, n9, o9, v9, be9, el9); lp9 <- p4_lprior_eta(n9, o9, v9, be9)
  F <- gcdf(lp9, log(el9), log(el9) + 40 * r9); ks <- suppressWarnings(ks.test(X, F))
  cat(sprintf("   prior: ell = %.3g, min draw / ell = %.4f, KS p = %.3f\n", el9, min(X) / el9, ks$p.value))
  stopifnot(min(X) >= el9, ks$p.value > 1e-3)
  # (b) lambda kernel at fixed (m, S): target eta-density (m - v/r) eta - S e^eta - beta n e^(-eta/r), eta >= log ell
  m9 <- 997
  for (cs in list(list(S = m9 / 1e5, kap = 1e-4, lab = "floor free", w = 8), list(S = m9 / 1e5, kap = 1e-2, lab = "floor binds", w = 0.01))) {
    el <- p4_floor(n9, o9, cs$kap); lt <- function(e) (m9 - v9 / r9) * e - cs$S * exp(e) - be9 * n9 * exp(-e / r9)
    F <- gcdf(lt, log(el), log(el) + cs$w); res <- c()
    for (wrong in c(FALSE, TRUE)) {
      lam <- rtgamma_lower(m9 - v9 / r9, cs$S, el); M <- 60000L; L <- numeric(M); A <- logical(M)   # start inside the target (a start far in the w-tail strands an independence MH)
      for (i in seq_len(M)) { st <- p4_lambda_step(lam, m9, cs$S, n9, o9, v9, be9, el, wrong_w = wrong); lam <- st$lambda; L[i] <- lam; A[i] <- st$accept }
      ks <- suppressWarnings(ks.test(L[seq(2001, M, by = 20)], F))
      cat(sprintf("   kernel %-11s %-7s | ell %.3g | median %.3g | acc %.2f | KS p = %.2g\n", cs$lab, if (wrong) "WRONG" else "correct", el, median(L), mean(A), ks$p.value))
      if (!wrong) stopifnot(min(L) >= el, ks$p.value > 1e-3) else if (cs$kap < 1e-3) stopifnot(ks$p.value < 1e-8)
      # floor binds: w varies ~1.6% over the target's support, so the unweighted proposal is nearly exact there and no wrong control can fail
    }
  }
  # (c) n = 3, k = 0 (r = 1), m = 2, v = 1.9, kappa = 0.5: target exp(-sum a (th-r)^2/2) (lam/sp)^m e^(-lam ||D th||_1 / sp) pi_P4(lam).
  #     The theta-marginal behaves like ||D th||_1^-(m - v/r) near 0 and E[lambda | theta] like 1/||D th||_1; v = 1.9 (proposal shape 0.1) keeps
  #     the spike mild. Chain: P-MALA + Block 1c + P4 lambda MH + P4 ASIS; wrong control: lambda MH without the weight w.
  set.seed(22); nn <- 3; ord <- 0L; mm <- nn - 1; sg <- 0.5; tt <- 0.3; cst <- ald_const(tt)
  yy <- cumsum(rnorm(nn, 0, 0.3)); zz <- rexp(nn, 1 / sg); a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
  vv <- 1.9; ell <- p4_floor(nn, ord, 0.5)
  # two configurations: raw lambda (asis_step with the P4 prior directly; prior scale 1) and Effective P4 (psi = lambda sigma at sigma = 0.5:
  # penalty psi / sigma, lambda kernel at U / sigma, asis_psi_step; beta = p4_beta_eff(3) = 1)
  for (cfg in list(list(lab = "raw", sp = 1, beta = log(nn)), list(lab = "eff", sp = sg, beta = p4_beta_eff(nn)))) {
  bb3 <- cfg$beta; sp <- cfg$sp; lp3 <- p4_lprior_eta(nn, ord, vv, bb3)
  # Reference: theta = c 1 + (0, d1, d1 + d2). Given d the level c is Gaussian (precision A = sum a), so it is integrated out exactly;
  # (d1, d2) on a midpoint grid in t with d = s t^3, which clusters nodes at the ||D th||_1 = d -> 0 spike (where e^(-lambda ||d||_1) is
  # far narrower than any uniform grid) and never puts a node at 0; the t^2 Jacobian makes the integrands bounded there.
  Tn <- 400L; tg <- (seq_len(Tn) - (Tn + 1) / 2) / ((Tn - 1) / 2); dg <- 8 * max(1 / sqrt(a)) * tg^3; jg <- tg^2
  D1 <- rep(dg, Tn); D2 <- rep(dg, each = Tn); Jd <- rep(jg, Tn) * rep(jg, each = Tn)
  O <- cbind(0, D1, D1 + D2); A <- sum(a); mu <- as.vector((rep(r, each = nrow(O)) - O) %*% a) / A
  lth <- -(as.vector((rep(r, each = nrow(O)) - O)^2 %*% a) - A * mu^2) / 2; SDg <- abs(D1) + abs(D2)
  u <- seq(log(ell), log(1e9), length.out = 3000L); Z <- ZL <- ZE <- ZI <- ZP <- numeric(nrow(O))
  for (uj in u) { w <- exp(mm * (uj - log(sp)) - exp(uj) * SDg / sp + lp3(uj)); Z <- Z + w; ZL <- ZL + w * exp(uj); ZE <- ZE + w * uj; ZI <- ZI + w * exp(-uj); ZP <- ZP + w * (uj < log(2)) }
  wt <- exp(lth - max(lth)) * Z * Jd; wt <- wt / sum(wt)
  TH <- mu + O; m_ex <- colSums(TH * wt); s_ex <- sqrt(colSums(TH^2 * wt) + 1 / A - m_ex^2)
  ref <- c(lam = sum(wt * ZL / Z), llam = sum(wt * ZE / Z), ilam = sum(wt * ZI / Z), p2 = sum(wt * ZP / Z))
  P1 <- asis_projector(nn, ord + 1L, ord); Q1 <- null_basis(nn, ord); M2 <- 80000L
  for (wrong in c(FALSE, TRUE)) {
    set.seed(93); th <- r; lam <- 2 * ell; S <- matrix(NA, M2, nn); L <- numeric(M2); acc <- 0
    for (i in seq_len(M2)) {
      st <- pmala_step(th, yy, zz, lam / sp, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3); th <- st$theta
      th <- null_gibbs_step(th, a, r, Q1)
      s3 <- p4_lambda_step(lam, mm, sum(abs(diff(th))) / sp, nn, ord, vv, bb3, ell, wrong_w = wrong); lam <- s3$lambda; acc <- acc + s3$accept
      as_ <- if (cfg$lab == "raw") asis_step(th, lam, a, r, 0, 0, P1, ord, lprior = lp3, eta_lo = log(ell)) else
             asis_psi_step(th, lam, sp, a, r, P1, ord, lp3, ell)
      lam <- as_$lambda; th <- as_$theta
      S[i, ] <- th; L[i] <- lam
    }
    S1 <- S[-(1:5000), ]; L1 <- L[-(1:5000)]
    m1 <- colMeans(S1); se1 <- apply(S1, 2, bm_se); s1 <- apply(S1, 2, sd); se_s1 <- apply(S1, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
    fs <- list(lam = L1, llam = log(L1), ilam = 1 / L1, p2 = as.numeric(L1 < 2)); zl <- sapply(names(fs), function(f) abs(mean(fs[[f]]) - ref[[f]]) / bm_se(fs[[f]]))
    zz_ <- c(max(abs(m1 - m_ex) / se1), max(abs(s1 - s_ex) / se_s1), zl)
    cat(sprintf("   joint %-3s %-7s | lambda acc %.2f | max |mean z| %.2f | max |sd z| %.2f | E lam %.3f vs %.3f, E log lam %.4f vs %.4f, E 1/lam %.4f vs %.4f, P(lam<2) %.4f vs %.4f | lambda z %s\n",
                cfg$lab, if (wrong) "WRONG" else "correct", acc / M2, zz_[1], zz_[2], mean(L1), ref[["lam"]], mean(log(L1)), ref[["llam"]], mean(1 / L1), ref[["ilam"]],
                mean(L1 < 2), ref[["p2"]], paste(sprintf("%.2f", zl), collapse = "/")))
    if (!wrong) stopifnot(max(zz_) < 4) else stopifnot(max(zz_) > 8)
  }
  }
  # (d) Effective P4 prior at its named defaults (n = 1000, k = 2, v = 1, beta_n = max(1, log log n), kappa = 1e-6)
  set.seed(94); bE <- p4_beta_eff(1000); elE <- p4_floor(1000, 2L, 1e-6); XE <- draw_p4_prior(20000, 1000, 2L, 1, bE, elE)
  ks <- suppressWarnings(ks.test(XE, gcdf(p4_lprior_eta(1000, 2L, 1, bE), log(elE), log(elE) + 60, N = 400001L)))
  cat(sprintf("   Effective P4 prior: beta_n = %.3f, ell = %.3g, median psi %.3g, KS p = %.3f\n", bE, elE, median(XE), ks$p.value))
  stopifnot(min(XE) >= elE, ks$p.value > 1e-3)
  # (e) Theory audit F8: never start at, or leave the warm-up at, a degree-k polynomial; refuse lambda's step at ||D theta||_1 = 0
  set.seed(95); ne <- 60L; xe <- seq_len(ne) / ne; ye <- sin(2 * pi * xe) + rnorm(ne, 0, 0.2); pe <- 1 + 2 * xe - 3 * xe^2
  g1 <- p4_init_guard(pe, ye, 2L); g2 <- p4_init_guard(ye, ye, 2L)
  er1 <- tryCatch({ p4_lambda_step(100, ne - 3L, 0, ne, 2L, 1, 1, 1); FALSE }, error = function(e) TRUE)
  er2 <- tryCatch({ p4_init_guard(pe, pe, 2L); FALSE }, error = function(e) TRUE)
  Qe <- null_basis(ne, 2L); th_ng <- null_gibbs_step(g1, rep(1, ne), ye, Qe)
  fe <- gibbs_pmala_aug(ye, 0.5, 2L, 1, 1e-3, 0.1, 0.1, 400L, 200L, 0.2, NULL, 0.5, 1.0, 0.6, c(1e-8, 100), tf_control, metric = "curv",
                        iters = 150L, init = list(theta = pe, sigma = 0.2, lambda = 50), warm = 20L, gamma_warm = 1e4, prior_scale = "sigma",
                        kappa = 3, asis = TRUE, asis_q = "fixed", verbose = FALSE, hyper = "p4eff", null_gibbs = TRUE)
  cat(sprintf("   F8 guard: ||D th||_1 polynomial -> %.2e (unchanged non-poly: %s) | lambda step at 0 refused: %s | polynomial data refused: %s | null draw keeps ||D th||_1: %s | p4eff chain from a polynomial start: min ||D th||_1 %.2e over the %d post-warm-up sweeps\n",
              sum(abs(Dtheta(g1, 2L))), identical(g2, ye), er1, er2, isTRUE(all.equal(sum(abs(Dtheta(th_ng, 2L))), sum(abs(Dtheta(g1, 2L))))), min(fe$SD[-(1:20)]), length(fe$SD) - 20L))
  stopifnot(sum(abs(Dtheta(g1, 2L))) > 0, identical(g2, ye), er1, er2, isTRUE(all.equal(sum(abs(Dtheta(th_ng, 2L))), sum(abs(Dtheta(g1, 2L))))), min(fe$SD[-(1:20)]) > 0)
  invisible(TRUE)
}

# E-21 test 10: cap fix (Fable adviser, advisers/fable/PROPOSAL.md): fix U = uncapped metric in square-root form (pmala_move_sqrt,
# metric_sqrt = TRUE), fix L = collapsed exact line draws (line_sweep_c / line_draw_c, line_q > 0).  Ported from the adviser's K1, K3, K5,
# L1, L2, plus (g), the whole branch sampler with both switches on against an exact reference.  Pass: correct variants within 4 batch-means
# standard errors on every checked moment; every wrong control beyond 8.  Self-contained like test_p4().
test_capfix <- function() {
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
  zs <- function(S, m_ex, s_ex, se_m = 0, se_s = 0) { m1 <- colMeans(S); se1 <- apply(S, 2, bm_se); s1 <- apply(S, 2, sd)
    se_s1 <- apply(S, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
    c(mean = max(abs(m1 - m_ex) / sqrt(se1^2 + se_m^2)), sd = max(abs(s1 - s_ex) / sqrt(se_s1^2 + se_s^2))) }
  rald <- function(N, tau, sigma) sigma * (rexp(N) / tau - rexp(N) / (1 - tau))
  is_ref <- function(G, lw) { w <- exp(lw - max(lw)); w <- w / sum(w); m <- colSums(G * w); C <- G - rep(m, each = nrow(G)); v <- colSums(C^2 * w)
    list(m = m, s = sqrt(v), se_m = sqrt(colSums(w^2 * C^2)), se_s = sqrt(colSums(w^2 * (C^2 - rep(v, each = nrow(G)))^2)) / (2 * sqrt(v)), ess = 1 / sum(w^2), w = w) }
  Dmat <- function(n, order) diff(diag(n), differences = order + 1L)
  cat("== test 10: cap fix (square-root metric, collapsed line draws) ==\n")

  # (a) K1: the square-root factor is the Cholesky factor at moderate conditioning
  set.seed(1); n <- 200; a <- rexp(n) * 20 + 0.1; D <- Dmat(n, 2L); P <- diag(a) + 50 * crossprod(D); L <- sqrt_factor_dense(a, 50, 2L)
  e1 <- max(abs(L %*% t(L) - P)) / max(abs(P)); e2 <- max(abs(L - t(chol(P)))) / max(abs(L))
  cat(sprintf("   (a) LL' = P: %.1e, L = chol(P)': %.1e\n", e1, e2)); stopifnot(e1 < 1e-13, e2 < 1e-10)

  # (b) K3: extreme conditioning (c up to 1.5e16): the factor keeps the data part of P on null(D), u'LL'u = u'Au for polynomial u
  set.seed(3); n <- 1000; a <- 1 / (0.8 * pmin(pmax(rexp(n, 0.5)^3, 1e-6), 1e4)); Q <- null_basis(n, 2L); ref <- crossprod(Q, a * Q)
  for (lam in c(1e4, 1e6, 1e8)) { L <- sqrt_factor_dense(a, 3 * lam^2 / 2, 2L); eq <- max(abs(crossprod(t(L) %*% Q) / ref - 1))
    cat(sprintf("   (b) lambda %.0e (c %.1e): null-space block relative error %.1e\n", lam, 3 * lam^2 / 2, eq)); stopifnot(eq < 1e-6) }

  # (c) pmala_move_sqrt = pmala_move where both are accurate (n = 200, lambda = 300, kappa = 3): same T, proposal, Hastings norms
  set.seed(12); n <- 200; ord <- 2L; sg <- 0.3; tt <- 0.5; cst <- ald_const(tt); lam <- 300
  yy <- sin(seq(0, 3, length.out = n)) + rnorm(n, 0, 0.1); zz <- rexp(n, 1 / sg); a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
  M <- metric_dc("curv", a, lam, 0, 3); gam <- 0.05; rho <- 0.1 * (mean(M$d) + M$c) / gam; xi <- rnorm(n); th <- yy
  m1 <- pmala_move(th, a, r, lam, gam, M$d, M$c, ord, rho, 300L, 0, xi, 0.1); m2 <- pmala_move_sqrt(th, a, r, lam, gam, M$d, M$c, ord, rho, 300L, 0, xi, 0.1)
  dd <- c(max(abs(m1$p - m2$p)), max(abs(m1$prop - m2$prop)), abs(m1$q_fwd - m2$q_fwd) / m1$q_fwd, abs(m1$q_rev - m2$q_rev) / m1$q_rev)
  cat(sprintf("   (c) sqrt vs branch kernel: |T| %.1e, |prop| %.1e, rel q_fwd %.1e, rel q_rev %.1e\n", dd[1], dd[2], dd[3], dd[4])); stopifnot(all(dd < 1e-6))

  # (d) K5: uncapped metric where the cap binds (n = 5, k = 2, lambda = 2e4, kappa lambda^2/2 = 6e8), through pmala_step(sqrtm = TRUE).
  #     Reference: theta = Q c + B w (w = D theta); c | w Gaussian, integrated in closed form; w on a 2-d grid.  WRONG: proposal from the
  #     uncapped metric, Hastings norms from the capped one (a ratio that does not belong to the proposal made).
  set.seed(21); n <- 5L; ord <- 2L; lam <- 2e4; sg <- 0.5; tt <- 0.3; cst <- ald_const(tt); kap <- 3; delta <- 1
  yy <- cumsum(rnorm(n, 0, 0.3)); zz <- rexp(n, 1 / sg); a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
  D <- Dmat(n, ord); Q <- qr.Q(qr(outer(seq_len(n) - 3, 0:2, "^"))); B <- t(D) %*% solve(tcrossprod(D))
  Mq <- crossprod(Q, a * Q); Pq <- Q %*% solve(Mq, t(Q * a)); th0 <- as.numeric(Pq %*% r); G <- (diag(n) - Pq) %*% B
  R <- diag(a) - (a * Q) %*% solve(Mq, t(Q * a))
  g1 <- seq(-40, 40, length.out = 1601L) / lam; W <- as.matrix(expand.grid(g1, g1)); E <- rep(r, each = nrow(W)) - W %*% t(B)
  lp <- -lam * rowSums(abs(W)) - rowSums((E %*% R) * E) / 2; wg <- exp(lp - max(lp)); wg <- wg / sum(wg); rm(E)
  Ew <- colSums(W * wg); Cw <- crossprod(W * sqrt(wg)) - tcrossprod(Ew)
  m_ex <- c(th0 + G %*% Ew, lam * Ew); s_ex <- c(sqrt(diag(Q %*% solve(Mq, t(Q)) + G %*% Cw %*% t(G))), lam * sqrt(diag(Cw)))
  for (wrong in c(FALSE, TRUE)) {
    set.seed(31); th <- th0; M5 <- 200000L; S <- matrix(NA_real_, M5, n + 2L); acc <- 0
    for (i in seq_len(M5)) {
      if (!wrong) { st <- pmala_step(th, yy, zz, lam, sg, delta, cst, ord, "curv", 0, iters = 300L, kappa = kap, sqrtm = TRUE); th <- st$theta; acc <- acc + st$accept
      } else {
        cc <- kap * lam^2 / 2; gam <- delta / 2; rho <- 0.1 * (mean(a) + cc) / gam
        mv <- pmala_move_sqrt(th, a, r, lam, gam, a, cc, ord, rho, 300L, 0, rnorm(n), delta); v1 <- mv$prop - mv$p; v2 <- th - mv$pstar
        qf <- sum(a * v1^2) + 1e8 * sum((D %*% v1)^2); qr_ <- sum(a * v2^2) + 1e8 * sum((D %*% v2)^2)
        la <- U_cond(th, a, r, lam, ord) - U_cond(mv$prop, a, r, lam, ord) + (qf - qr_) / (2 * delta)
        if (is.finite(la) && log(runif(1)) < la) { th <- mv$prop; acc <- acc + 1 } }
      S[i, ] <- c(th, lam * (D %*% th)) }
    z <- zs(S[-(1:5000), ], m_ex, s_ex)
    cat(sprintf("   (d) uncapped metric, n = 5, lambda = 2e4: %-7s | acc %.2f | max |mean z| %.2f | max |sd z| %.2f\n", if (wrong) "WRONG" else "correct", acc / M5, z[1], z[2]))
    if (!wrong) stopifnot(max(z) < 4) else stopifnot(max(z) > 8) }

  # (e) L1: line draws alone are a Gibbs sampler on the z-marginal ALD posterior at fixed (lambda, sigma). n = 3, k = 0, lattice reference
  #     (h = 0.04, y on the lattice). WRONG: prior slope drop lambda |w| instead of 2 lambda |w| (the target at lambda / 2).
  nn <- 3; ord <- 0L; tt <- 0.3; sg <- 0.5; lam <- 2; h <- 0.04; yy <- c(0.2, -0.36, 0.84)
  g <- seq(-9, 9, by = h); ng <- length(g); l1 <- function(i) -rho_tau(yy[i] - g, tt) / sg
  lp <- outer(outer(l1(1), l1(2), "+"), l1(3), "+") - lam * (outer(outer(g, g, function(a, b) abs(b - a)), rep(0, ng), "+") +
                                                             outer(rep(0, ng), outer(g, g, function(a, b) abs(b - a)), "+"))
  w <- exp(lp - max(lp)); w <- w / sum(w); mar <- list(apply(w, 1, sum), apply(w, 2, sum), apply(w, 3, sum)); rm(w, lp)
  m_ex <- vapply(mar, function(p) sum(p * g), 0); s_ex <- sqrt(vapply(mar, function(p) sum(p * g^2), 0) - m_ex^2)
  Dm <- Dmat(nn, ord); set.seed(32); Ub <- qr.Q(qr(cbind(1 / sqrt(nn), matrix(rnorm(nn * (nn - 1)), nn)))); Wb <- Dm %*% Ub; Wb[, 1] <- 0
  for (wrong in c(FALSE, TRUE)) {
    set.seed(33); th <- yy; M1 <- 60000L; S <- matrix(NA, M1, nn)
    for (i in seq_len(M1)) {
      if (!wrong) th <- line_sweep_c(th, yy, tt, sg, lam, ord, Ub, Wb) else
        for (k in seq_len(nn)) th <- th + line_draw_c(yy - th, Ub[, k], diff(th), Wb[, k], tt, sg, lam, -Inf, Inf, 1L) * Ub[, k]
      S[i, ] <- th }
    z <- zs(S[-(1:2000), ], m_ex, s_ex)
    cat(sprintf("   (e) line draws alone, n = 3: %-7s | max |mean z| %.2f | max |sd z| %.2f\n", if (wrong) "WRONG" else "correct", z[1], z[2]))
    if (!wrong) stopifnot(max(z) < 4) else stopifnot(max(z) > 8) }

  # (f) L2: one sweep in the sampler's order, P-MALA (uncapped, given z) -> line draws (z integrated out) -> z -> lambda -> ASIS, n = 4,
  #     k = 0, sigma fixed. Reference: importance sampling of the (z, lambda)-marginal. WRONG: z drawn before the line draws, so P-MALA
  #     then conditions on a z that does not match theta.
  set.seed(41); nn <- 4; ord <- 0L; mm <- nn - 1; a0_ <- 1; b0_ <- 0.5; tt <- 0.3; sg <- 0.5; cst <- ald_const(tt); yy <- cumsum(rnorm(nn, 0, 0.6)); Nis <- 4e6
  G <- rep(yy, each = Nis) - matrix(rald(Nis * nn, tt, sg), Nis, nn); SDg <- rowSums(abs(G[, -1] - G[, -nn])); ref <- is_ref(G, -(mm + a0_) * log(b0_ + SDg))
  fl <- (mm + a0_) / (b0_ + SDg); lam_ex <- sum(ref$w * fl); se_lam <- sqrt(sum(ref$w^2 * (fl - lam_ex)^2)); rm(G, SDg, fl)
  Dm <- Dmat(nn, ord); set.seed(43); Ub <- qr.Q(qr(cbind(1 / sqrt(nn), matrix(rnorm(nn * (nn - 1)), nn)))); Wb <- Dm %*% Ub; Wb[, 1] <- 0
  P1 <- asis_projector(nn, ord + 1L, ord); U2 <- Ub[, 1:2]; W2 <- Wb[, 1:2, drop = FALSE]
  for (wrong in c(FALSE, TRUE)) {
    set.seed(42); th <- yy; lam <- 2; zz <- draw_z(yy - th + 0.1, tt, sg); M2 <- 250000L; S <- matrix(NA, M2, nn); L <- numeric(M2)
    for (i in seq_len(M2)) {
      if (!wrong) { th <- pmala_step(th, yy, zz, lam, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3, sqrtm = TRUE)$theta
                    th <- line_sweep_c(th, yy, tt, sg, lam, ord, U2, W2); zz <- draw_z(yy - th, tt, sg)
      } else { zz <- draw_z(yy - th, tt, sg); th <- line_sweep_c(th, yy, tt, sg, lam, ord, U2, W2)
               th <- pmala_step(th, yy, zz, lam, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3, sqrtm = TRUE)$theta }
      a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
      lam <- rgamma(1, a0_ + mm, b0_ + sum(abs(diff(th)))); as_ <- asis_step(th, lam, a, r, a0_, b0_, P1, ord); lam <- as_$lambda; th <- as_$theta
      S[i, ] <- th; L[i] <- lam }
    S1 <- S[-(1:5000), ]; L1 <- L[-(1:5000)]
    z <- c(zs(S1, ref$m, ref$s, ref$se_m, ref$se_s), lam = abs(mean(L1) - lam_ex) / sqrt(bm_se(L1)^2 + se_lam^2))
    cat(sprintf("   (f) sweep order, n = 4: %-11s | IS ESS %.0f | max |mean z| %.2f | max |sd z| %.2f | E lambda %.3f vs %.3f (z %.2f)\n",
                if (wrong) "WRONG order" else "correct", ref$ess, z[1], z[2], mean(L1), lam_ex, z[3]))
    if (!wrong) stopifnot(max(z) < 4) else stopifnot(max(z) > 8) }

  # (g) the branch sampler itself, gibbs_pmala_aug(metric_sqrt = TRUE, line_q = 3), n = 4, k = 0, sigma sampled (IG(5, 2)), lambda ~ Gamma(1, 0.5),
  #     prior_scale "none", ASIS on (q "poly").  With z, sigma and lambda integrated out the theta-marginal is
  #     (b_sigma + sum rho_tau(y - theta))^-(n + a_sigma) (b0 + ||D theta||_1)^-(m + a0);  E sigma = E (b_sigma + sum rho)/(n + a_sigma - 1),
  #     E lambda = E (m + a0)/(b0 + ||D theta||_1).  Reference: importance sampling from y + multivariate t_3 (see below).  Correct variant only (the order
  #     inside the sampler is what (f) tests; here the switches, the basis and the placement in the real loop are checked).
  set.seed(61); nn <- 4; ord <- 0L; mm <- nn - 1; tt <- 0.3; as_s <- 5; bs_s <- 2; a0_ <- 1; b0_ <- 0.5; yy <- cumsum(rnorm(nn, 0, 0.5))
  # Proposal (Astra audit 12-02, finding 3): multivariate t_3 with scale 0.49 I + 1 1' (a shared heavy location component). Along theta = t 1
  # (D theta = 0) the target decays only as |t|^-9; independent t_3 coordinates decay as |t|^-16 there, so the weights had infinite variance.
  # The multivariate t_3 decays as |t|^-7 in every direction: pi^2 / q x t^4 is integrable, so the IS standard errors below are calibrated.
  Nis <- 4e6; nu <- 3; Sig <- 0.49 * diag(nn) + 1; Rs <- chol(Sig); Si <- chol2inv(Rs)
  Tn <- (matrix(rnorm(Nis * nn), Nis, nn) %*% Rs) / sqrt(rchisq(Nis, nu) / nu); G <- rep(yy, each = Nis) + Tn
  lq <- -((nu + nn) / 2) * log1p(rowSums((Tn %*% Si) * Tn) / nu)
  rs <- rowSums(rho_tau(rep(yy, each = Nis) - G, tt)); SDg <- rowSums(abs(G[, -1] - G[, -nn]))
  lw <- -(nn + as_s) * log(bs_s + rs) - (mm + a0_) * log(b0_ + SDg) - lq; ref <- is_ref(G, lw)
  fs <- (bs_s + rs) / (nn + as_s - 1); fl <- (mm + a0_) / (b0_ + SDg)
  sig_ex <- sum(ref$w * fs); lam_ex <- sum(ref$w * fl); se_sig <- sqrt(sum(ref$w^2 * (fs - sig_ex)^2)); se_lam <- sqrt(sum(ref$w^2 * (fl - lam_ex)^2)); rm(G, Tn, rs, SDg, lw, fs, fl, lq)
  set.seed(62); Mg <- 200000L
  fit <- gibbs_pmala_aug(yy, tt, ord, a0_, b0_, as_s, bs_s, Mg, 5000L, delta_init, NULL, adapt_target, adapt_gain, adapt_kappa, delta_bounds, tf_control,
                         metric = "curv", iters = 300L, init = "y", warm = 0L, prior_scale = "none", kappa = 3, asis = TRUE, asis_q = "poly",
                         verbose = FALSE, metric_sqrt = TRUE, line_q = 3L)
  stopifnot(isTRUE(fit$metric_sqrt), fit$line_q == 3L)
  post <- 5001:Mg; Lg <- fit$lambda[post]; Sg <- fit$sigma[post]
  z <- c(zs(fit$theta, ref$m, ref$s, ref$se_m, ref$se_s), lam = abs(mean(Lg) - lam_ex) / sqrt(bm_se(Lg)^2 + se_lam^2),
         sig = abs(mean(Sg) - sig_ex) / sqrt(bm_se(Sg)^2 + se_sig^2))
  cat(sprintf("   (g) gibbs_pmala_aug(metric_sqrt, line_q = 3), n = 4 | IS ESS %.0f | acc %.2f | max |mean z| %.2f | max |sd z| %.2f | E lambda %.3f vs %.3f (z %.2f) | E sigma %.4f vs %.4f (z %.2f)\n",
              ref$ess, fit$acc_post, z[1], z[2], mean(Lg), lam_ex, z[3], mean(Sg), sig_ex, z[4]))
  stopifnot(max(z) < 4)

  # (h) Astra audit 12-02, finding 1 (regression): a near-zero direction entry puts a breakpoint at ~ -6e16; the masses near the mode must
  #     survive (the first version, accumulating the log density from the leftmost breakpoint, gave P(-1 < t < 1) = 1/3).
  u <- null_basis(5, 2)[, 2]; e <- u * c(-1, -1, 0, 1, 1); e[3] <- 1; lf <- function(t) -vapply(t, function(s) sum(rho_tau(e - s * u, 0.5)), 0)
  g <- seq(-60, 60, by = 1e-3); pg <- exp(lf(g) - max(lf(g))); p_ex <- sum(pg[abs(g) < 1]) / sum(pg)
  set.seed(71); tt_ <- replicate(2e5, line_draw_c(e, u, numeric(2), numeric(2), 0.5, 1, 1, -Inf, Inf)); p_mc <- mean(abs(tt_) < 1)
  zh <- abs(p_mc - p_ex) / sqrt(p_ex * (1 - p_ex) / 2e5)
  cat(sprintf("   (h) far breakpoint (u_3 = %.1e): P(-1 < t < 1) %.4f vs quadrature %.4f (z %.2f)\n", u[3], p_mc, p_ex, zh)); stopifnot(zh < 4)

  # (i) truncation [lo, hi] (joint sampler): two-sided and one-sided, k = 2, tau = 0.2, sigma = 0.3, lambda = 4: mean and sd against quadrature
  set.seed(72); nn <- 8; u <- rnorm(nn); e <- rnorm(nn, 0, 0.5); Dm <- Dmat(nn, 2L); d <- as.numeric(Dm %*% rnorm(nn, 0, 0.3)); w <- as.numeric(Dm %*% u)
  lf <- function(t) -vapply(t, function(s) sum(rho_tau(e - s * u, 0.2)) / 0.3 + 4 * sum(abs(d + s * w)), 0)
  for (b in list(c(-0.3, 0.4), c(-Inf, 0.1), c(-0.2, Inf))) {
    g <- seq(max(b[1], -30), min(b[2], 30), length.out = 2e5); pg <- exp(lf(g) - max(lf(g))); pg <- pg / sum(pg)
    m_ex <- sum(pg * g); s_ex <- sqrt(sum(pg * g^2) - m_ex^2)
    tt_ <- replicate(1e5, line_draw_c(e, u, d, w, 0.2, 0.3, 4, b[1], b[2]))
    zi <- c(abs(mean(tt_) - m_ex) / (s_ex / sqrt(1e5)), abs(sd(tt_) - s_ex) / (s_ex / sqrt(2e5) * 1.5))
    cat(sprintf("   (i) truncation [%g, %g]: mean %.4f vs %.4f, sd %.4f vs %.4f | z %.2f / %.2f | out of range %d\n", b[1], b[2], mean(tt_), m_ex, sd(tt_), s_ex,
                zi[1], zi[2], sum(tt_ < b[1] | tt_ > b[2])))
    stopifnot(max(zi) < 4, all(tt_ >= b[1] & tt_ <= b[2])) }

  # (j) Astra finding 4: the switches are live in the production loop. Count the line-sweep calls and record the metric coefficient c the
  #     square-root kernel receives, on a k = 2, Effective P4, n = 60 run where kappa lambda^2 / 2 exceeds the old cap.
  cnt <- new.env(); cnt$line <- 0L; cnt$cmax <- 0; ls0 <- line_sweep_c; pm0 <- pmala_move_sqrt
  assign("line_sweep_c", function(...) { cnt$line <- cnt$line + 1L; ls0(...) }, envir = globalenv())
  assign("pmala_move_sqrt", function(theta, a, r, lambda, gamma, d, c, ...) { cnt$cmax <- max(cnt$cmax, c); pm0(theta, a, r, lambda, gamma, d, c, ...) }, envir = globalenv())
  on.exit({ assign("line_sweep_c", ls0, envir = globalenv()); assign("pmala_move_sqrt", pm0, envir = globalenv()) }, add = TRUE)
  set.seed(73); nn <- 60; yy <- sin(seq_len(nn) / 10) + rnorm(nn, 0, 0.01)
  fj <- gibbs_pmala_aug(yy, 0.5, 2L, 1, 1e-3, 0.1, 0.1, 300L, 100L, delta_init, NULL, adapt_target, adapt_gain, adapt_kappa, delta_bounds, tf_control,
                        metric = "curv", iters = 150L, init = "data", warm = 20L, gamma_warm = 1e4, prior_scale = "sigma", kappa = 3, asis = TRUE,
                        asis_q = "fixed", verbose = FALSE, hyper = "p4eff", metric_sqrt = TRUE, line_q = 10L)
  cat(sprintf("   (j) production loop: line sweeps %d (expected %d) | max metric c %.2e (old cap 1e8) | median psi/sigma %.3g\n",
              cnt$line, 300L - 20L, cnt$cmax, median(fj$lambda / fj$sigma)))
  stopifnot(cnt$line == 280L, cnt$cmax > 1e8)
  cat("test 10 passed\n")
}

# E-21 test 11 (HQ 12-02): floored Gamma priors P1 / P2 (Theory WRITEUP tab:sampler). Self-contained like test_p4().
#   (a) the truncated-Gamma lambda block rtgamma_lower against the exact truncated law: floor below the mode, floor in the bulk, and a far
#       tail (floor 30 sd above the mode, envelope branch); WRONG = untruncated draw.
#   (b) (theta, lambda) Gibbs + ASIS under P1 (lambda block truncated, ASIS with eta_lo = log ell), n = 4, k = 0, fixed (z, sigma), against
#       grid integration of the lambda-marginalised target  exp(-sum a (th - r)^2 / 2) Q(a0 + m, (b0 + U) ell) (b0 + U)^-(a0 + m),
#       U = ||D theta||_1, Q = upper regularised incomplete Gamma; E lambda = (a0 + m)/(b0 + U) Q(a0 + m + 1, (b0 + U) ell) / Q(a0 + m, ...).
#       WRONG = untruncated lambda block and ASIS without the floor (the Gamma(a0, b0) posterior).
#   (c) the sampler itself, gibbs_pmala_aug(hyper = "p2", cap fix on, delta frozen), n = 4, k = 0, sigma learned (IG(5, 2)), against the
#       importance-sampling reference of test 10(g) with the truncated factor; the P2 rate is b0 n^-r and the floor floor_kappa n^(r - 1/2).
test_floor <- function() {
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
  is_ref <- function(G, lw) { w <- exp(lw - max(lw)); w <- w / sum(w); m <- colSums(G * w); C <- G - rep(m, each = nrow(G)); v <- colSums(C^2 * w)
    list(m = m, s = sqrt(v), se_m = sqrt(colSums(w^2 * C^2)), se_s = sqrt(colSums(w^2 * (C^2 - rep(v, each = nrow(G)))^2)) / (2 * sqrt(v)), ess = 1 / sum(w^2), w = w) }
  lQ <- function(s, x) pgamma(x, s, lower.tail = FALSE, log.p = TRUE)          # log upper regularised incomplete Gamma
  cat("== test 11 (E-21): floored Gamma priors P1 / P2 -- truncated-Gamma block; (theta, lambda) Gibbs + ASIS vs grid; sampler (p2) vs IS ==\n")

  # (a) block law
  for (cs in list(list(sh = 4, rt = 2, ell = 0, lab = "no floor (k=0)"),
                  list(sh = 4, rt = 2, ell = 0.5, lab = "floor below mode"), list(sh = 4, rt = 2, ell = 2.5, lab = "floor in bulk"),
                  list(sh = 501, rt = 1, ell = 501 + 30 * sqrt(501), lab = "far tail"))) {
    # WRONG 1: untruncated draw. WRONG 2 (Theory 12-02, (iii)): naive inverse CDF on the LOWER tail without logs, U ~ Unif(F(ell), 1);
    # at an extreme floor F(ell) rounds to 1 and the draw is non-finite or degenerate, which must be refused or fail.
    for (variant in c("correct", "WRONG untruncated", "WRONG lower-tail")) {
      set.seed(111)
      x <- switch(variant, correct = replicate(2e5, rtgamma_lower(cs$sh, cs$rt, cs$ell)), `WRONG untruncated` = rgamma(2e5, cs$sh, cs$rt),
                  `WRONG lower-tail` = qgamma(runif(2e5, pgamma(cs$ell, cs$sh, cs$rt), 1), cs$sh, cs$rt))
      F_ex <- function(q) 1 - exp(lQ(cs$sh, cs$rt * pmax(q, cs$ell)) - lQ(cs$sh, cs$rt * cs$ell))
      fin <- all(is.finite(x)); m_ex <- cs$sh / cs$rt * exp(lQ(cs$sh + 1, cs$rt * cs$ell) - lQ(cs$sh, cs$rt * cs$ell))
      kp <- if (fin) suppressWarnings(ks.test(x, F_ex))$p.value else NA_real_
      cat(sprintf("   (a) %-16s %-18s | non-finite %d | below floor %d | mean %.4f vs %.4f | KS p = %.3g\n", cs$lab, variant,
                  sum(!is.finite(x)), sum(x < cs$ell, na.rm = TRUE), mean(x[is.finite(x)]), m_ex, kp))
      if (variant == "correct") stopifnot(fin, all(x >= cs$ell), kp > 1e-3)
      else if (variant == "WRONG untruncated") { if (cs$ell > 0) stopifnot(kp < 1e-6) }   # at ell = 0 the "untruncated" law is the correct one
      else if (cs$lab == "far tail") stopifnot(!fin || kp < 1e-6) } }   # the naive lower-tail form only breaks at an extreme floor

  # (b) (theta, lambda) chain under P1, test-6 setting with a floor that binds for part of the posterior
  set.seed(13); nn <- 4; ord <- 0L; mm <- nn - 1; a0_ <- 1; b0_ <- 0.5; sg <- 0.5; tt <- 0.3; cst <- ald_const(tt); ell <- 3
  yy <- cumsum(rnorm(nn, 0, 0.3)); zz <- rexp(nn, 1 / sg); a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
  # Reference (2026-12-02 refcheck, job 3037870): importance sampling with the EXACT Gaussian factor N(r, 1/a) as proposal and the
  # closed-form lambda-integrated weight. The earlier 45-point theta grid biased E lambda low by ~0.6% (5.130 vs 5.162 here), enough to
  # fail long chains; see engineering/E21_Hier_Lambda/results/refcheck_job3037870.log.
  sh <- mm + a0_; Nis <- 4e6; set.seed(31)
  G <- matrix(rnorm(Nis * nn), Nis, nn) * rep(1 / sqrt(a), each = Nis) + rep(r, each = Nis); SDg <- rowSums(abs(G[, -1] - G[, -nn]))
  lw <- -sh * log(b0_ + SDg) + lQ(sh, (b0_ + SDg) * ell); wgt <- exp(lw - max(lw)); wgt <- wgt / sum(wgt)
  m_ex <- colSums(G * wgt); s_ex <- sqrt(colSums(G^2 * wgt) - m_ex^2)
  fl <- sh / (b0_ + SDg) * exp(lQ(sh + 1, (b0_ + SDg) * ell) - lQ(sh, (b0_ + SDg) * ell))
  lam_ex <- sum(wgt * fl); se_lam_ex <- sqrt(sum(wgt^2 * (fl - lam_ex)^2))
  se_m_ex <- sqrt(colSums(wgt^2 * (G - rep(m_ex, each = Nis))^2))
  w0 <- exp(-sh * log(b0_ + SDg) - max(-sh * log(b0_ + SDg))); w0 <- w0 / sum(w0); p_bind <- sum(w0 * pgamma(ell, sh, b0_ + SDg))
  cat(sprintf("   (b) reference: E lambda %.4f (IS se %.4f) | the floor binds: untruncated P(lambda < ell) = %.3f\n", lam_ex, se_lam_ex, p_bind))
  rm(G, SDg, lw, fl, w0)
  P1 <- asis_projector(nn, ord + 1L, ord)
  # Variants (Theory 12-02, (i)-(ii)): the conjugate block alone, the ASIS move alone (lambda moves only through ASIS), both; then WRONG
  # with the ASIS floor removed (block still truncated) and WRONG with both truncations removed. A WRONG variant "fails" when its moments
  # miss the reference (z > 8) or it leaves the support (min lambda < ell).
  for (variant in c("block only", "ASIS only", "block + ASIS", "WRONG ASIS unfloored", "WRONG untruncated")) {
    set.seed(14); th <- r; lam <- ell * 1.5; M2 <- 80000L; S <- matrix(NA, M2, nn); L <- numeric(M2)
    use_blk <- variant != "ASIS only"; use_asis <- variant != "block only"
    blk_trunc <- variant != "WRONG untruncated"; asis_lo <- if (variant %in% c("WRONG ASIS unfloored", "WRONG untruncated")) -Inf else log(ell)
    for (i in seq_len(M2)) {
      th <- pmala_step(th, yy, zz, lam, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3)$theta
      if (use_blk) { U <- sum(abs(diff(th))); lam <- if (blk_trunc) rtgamma_lower(sh, b0_ + U, ell) else rgamma(1, sh, b0_ + U) }
      if (use_asis) { as_ <- asis_step(th, lam, a, r, a0_, b0_, P1, ord, eta_lo = asis_lo); lam <- as_$lambda; th <- as_$theta }
      S[i, ] <- th; L[i] <- lam }
    S1 <- S[-(1:5000), ]; L1 <- L[-(1:5000)]
    zm <- max(abs(colMeans(S1) - m_ex) / sqrt(apply(S1, 2, bm_se)^2 + se_m_ex^2)); s1 <- apply(S1, 2, sd)
    zsd <- max(abs(s1 - s_ex) / (apply(S1, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)))
    zl <- abs(mean(L1) - lam_ex) / sqrt(bm_se(L1)^2 + se_lam_ex^2)
    cat(sprintf("   (b) P1, n = 4, ell = %g: %-21s | min lambda %.3f | at-floor share %.3f | max |mean z| %.2f | max |sd z| %.2f | E lambda %.3f vs %.3f (z %.2f)\n",
                ell, variant, min(L1), mean(L1 < ell * 1.01), zm, zsd, mean(L1), lam_ex, zl))
    if (!startsWith(variant, "WRONG")) stopifnot(min(L1) >= ell, max(zm, zsd, zl) < 4)
    else stopifnot(max(zm, zsd, zl) > 8 || min(L1) < ell) }

  # (c) the sampler, hyper = "p2" (rate b0 n^-r, r = 1 here), sigma learned, cap fix on, delta frozen
  # The floor is placed at the posterior MEDIAN of lambda under the UNtruncated P2 law (HQ 12-02: the floor must bite ~50%, so the WRONG
  # control has power). Given theta, lambda | theta ~ Gamma(A, bp2 + U) (prior scale "none": independent of sigma), so the untruncated
  # P(lambda < ell) is the IS average of pgamma(ell, A, bp2 + U) under the untruncated weights; ell solves P = 1/2.
  set.seed(61); nn <- 4; ord <- 0L; mm <- nn - 1; tt <- 0.3; as_s <- 5; bs_s <- 2; a0_ <- 1; b0_ <- 0.5; yy <- cumsum(rnorm(nn, 0, 0.5))
  bp2 <- b0_ * nn^(-(ord + 1)); sh <- mm + a0_
  Nis <- 4e6; nu <- 3; Sig <- 0.49 * diag(nn) + 1; Rs <- chol(Sig); Si <- chol2inv(Rs)
  Tn <- (matrix(rnorm(Nis * nn), Nis, nn) %*% Rs) / sqrt(rchisq(Nis, nu) / nu); G <- rep(yy, each = Nis) + Tn
  lq <- -((nu + nn) / 2) * log1p(rowSums((Tn %*% Si) * Tn) / nu)
  rs <- rowSums(rho_tau(rep(yy, each = Nis) - G, tt)); SDg <- rowSums(abs(G[, -1] - G[, -nn]))
  lw0 <- -(nn + as_s) * log(bs_s + rs) - sh * log(bp2 + SDg) - lq; w0 <- exp(lw0 - max(lw0)); w0 <- w0 / sum(w0)
  ell <- uniroot(function(l) sum(w0 * pgamma(l, sh, bp2 + SDg)) - 0.5, c(1e-6, 1e4), tol = 1e-8)$root
  p_bite <- sum(w0 * pgamma(ell, sh, bp2 + SDg)); kap <- ell / nn^(ord + 0.5); rm(w0, lw0)
  lw <- -(nn + as_s) * log(bs_s + rs) - sh * log(bp2 + SDg) + lQ(sh, (bp2 + SDg) * ell) - lq; ref <- is_ref(G, lw)
  fs <- (bs_s + rs) / (nn + as_s - 1); fl <- sh / (bp2 + SDg) * exp(lQ(sh + 1, (bp2 + SDg) * ell) - lQ(sh, (bp2 + SDg) * ell))
  sig_ex <- sum(ref$w * fs); lam_ex <- sum(ref$w * fl); se_sig <- sqrt(sum(ref$w^2 * (fs - sig_ex)^2)); se_lam <- sqrt(sum(ref$w^2 * (fl - lam_ex)^2)); rm(G, Tn, rs, SDg, lw, fs, fl, lq)
  cat(sprintf("   (c) floor at the untruncated posterior median of lambda: ell = %.4f (kappa %.4f) | untruncated P(lambda < ell) = %.3f\n", ell, kap, p_bite))
  zsf <- function(S, m_ex, s_ex, se_m, se_s) { m1 <- colMeans(S); se1 <- apply(S, 2, bm_se); s1 <- apply(S, 2, sd)
    se_s1 <- apply(S, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
    c(mean = max(abs(m1 - m_ex) / sqrt(se1^2 + se_m^2)), sd = max(abs(s1 - s_ex) / sqrt(se_s1^2 + se_s^2))) }
  for (wrong in c(FALSE, TRUE)) {
    set.seed(62); Mg <- 200000L
    fit <- gibbs_pmala_aug(yy, tt, ord, a0_, b0_, as_s, bs_s, Mg, 5000L, delta_init, NULL, adapt_target, adapt_gain, adapt_kappa, delta_bounds, tf_control,
                           metric = "curv", iters = 300L, init = "y", warm = 0L, prior_scale = "none", kappa = 3, asis = TRUE, asis_q = "poly",
                           adapt = FALSE, adapt_all = FALSE, verbose = FALSE, metric_sqrt = TRUE, line_q = 3L, hyper = "p2", floor_kappa = kap,
                           test_asis_unfloored = wrong)
    stopifnot(isTRUE(all.equal(fit$p4_floor, ell)), isTRUE(all.equal(fit$prior_rate, bp2)))
    post <- 5001:Mg; Lg <- fit$lambda[post]; Sg <- fit$sigma[post]
    z <- c(zsf(fit$theta, ref$m, ref$s, ref$se_m, ref$se_s), lam = abs(mean(Lg) - lam_ex) / sqrt(bm_se(Lg)^2 + se_lam^2),
           sig = abs(mean(Sg) - sig_ex) / sqrt(bm_se(Sg)^2 + se_sig^2))
    cat(sprintf("   (c) gibbs_pmala_aug(hyper = \"p2\", cap fix, delta frozen), n = 4: %-22s | IS ESS %.0f | acc %.2f | min lambda %.4f (ell %.4f) | max |mean z| %.2f | max |sd z| %.2f | E lambda %.4f vs %.4f (z %.2f, p %.2g) | E sigma %.4f vs %.4f (z %.2f)\n",
                if (wrong) "WRONG ASIS unfloored" else "correct", ref$ess, fit$acc_post, min(Lg), ell, z[1], z[2], mean(Lg), lam_ex, z[3], 2 * pnorm(-z[3]),
                mean(Sg), sig_ex, z[4]))
    if (!wrong) stopifnot(min(fit$lambda) >= ell, max(z) < 4) else stopifnot(max(z) > 8 || min(Lg) < ell) }
  cat("test 11 passed\n")
}

# E-T21 test 14 (P3 lead, 12-03; v2 reference after Astra-H H02): the two-level Gamma with the floor on the JOINT law (WRITEUP tab:sampler
# row P3, remark (ii)):
#   p(b, lambda) ∝ b^(a + alpha - 1) e^(-b (beta + lambda)) lambda^(a - 1) 1{lambda >= ell}, so b | lambda ~ Gamma(a + alpha, beta + lambda)
#   (unchanged) and lambda | b, theta ~ Gamma(a + m, b + U) on [ell, Inf), U = ||D theta||_1; the lambda marginal is beta-prime on [ell, Inf).
# WRONG controls (each must fail where the floor binds): (1) the lambda block untruncated; (2) the ASIS move ignoring the floor; (3) the
# "truncate lambda | b" law, i.e. b ~ Gamma(alpha, beta) and lambda | b ~ Gamma(a, b) on [ell, Inf): it shares lambda | b with the correct
# law, but its b | lambda carries the factor 1 / Q(a, b ell) (Q = upper regularised incomplete Gamma); drawn here EXACTLY by independence
# MH from Gamma(a + alpha, beta + lambda) with acceptance Q(a, b ell) / Q(a, b' ell). Where the floor is free (P(lambda < ell) ~ 0) the
# three laws coincide, so the controls must PASS there: that shows their failure where it binds is the floor's doing.
#   (a) prior only (no data): (lambda, b) Gibbs; lambda / (beta + lambda) must be Beta(a, alpha) truncated to [ell / (beta + ell), 1]. KS.
#   (b) (theta, lambda, b) Gibbs + ASIS (b held, eta >= log ell), n = 4, k = 0, fixed (z, sigma), against an EXACT accept-reject reference
#       (Astra-H H02; replaces the importance-sampling reference, whose weights have infinite variance near b + U = 0): propose (lambda, b)
#       from the jointly floored prior (lambda / (beta + lambda) from the truncated Beta by inverse CDF on the log upper tail, then
#       b | lambda), the n - 1 differences iid Laplace(lambda) (k = 0: lambda^m e^(-lambda U) is their joint density up to 2^m), theta_1 from
#       its own Gaussian factor N(r_1, 1 / a_1); accept with prob exp(-sum_{i >= 2} a_i (theta_i - r_i)^2 / 2) <= 1. Accepted draws are iid
#       from the target, so the reference standard errors are sd / sqrt(N) (sd of the sd from the 4th central moment).
#       Binding regime: ell at the posterior median of lambda under the UNfloored law (from an unfloored accept-reject run). Free: 1e-3 of it.
#   (c) the sampler itself, gibbs_pmala_aug(hyper = "p3", cap fix on, delta frozen), n = 4, k = 0, sigma learned (IG(as, bs)), against the
#       accept-reject reference of the z-marginal (ALD) target: sigma ~ IG(as + n - 1, bs), theta_1 = y_1 - eps with eps ~ ALD(0, sigma, tau),
#       (lambda, b) and the differences as in (b); accept with prob exp(-sum_{i >= 2} rho_tau(y_i - theta_i) / sigma) <= 1 (the sigma^-(n-1)
#       of the remaining ALD normalisers is absorbed by the IG proposal). Binding and free regimes; WRONG = test_asis_unfloored (binding).
test_p3 <- function() {
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
  lQ <- function(s, x) pgamma(x, s, lower.tail = FALSE, log.p = TRUE)          # log Q(s, x)
  b_wrong <- function(b, lam, a, al, be, ell) {                                  # WRONG 3: b | lambda under the "truncate lambda | b" law
    b1 <- rgamma(1, a + al, be + lam); if (log(runif(1)) < lQ(a, b * ell) - lQ(a, b1 * ell)) b1 else b }
  rbp_floor <- function(N, a, al, be, ell) {                                      # (lambda, b) from the jointly floored prior, exact
    lp0 <- pbeta(ell / (be + ell), a, al, lower.tail = FALSE, log.p = TRUE)
    u <- qbeta(lp0 + log(runif(N)), a, al, lower.tail = FALSE, log.p = TRUE); lam <- be * u / (1 - u)
    list(lam = lam, b = rgamma(N, a + al, be + lam)) }
  rtheta <- function(N, th1, lam, nn) {                                           # k = 0: theta_1, then iid Laplace(lambda) differences
    TH <- matrix(th1, N, nn)
    for (j in 2:nn) TH[, j] <- TH[, j - 1] + rexp(N, lam) * ifelse(runif(N) < 0.5, -1, 1)
    TH }
  ar_ref <- function(gen, need = 200000L, batch = 1000000L, max_prop = 3e8) {    # accept-reject: iid draws from the target
    out <- list(); nacc <- 0; nprop <- 0
    while (nacc < need) { x <- gen(batch); keep <- log(runif(batch)) < x$logacc
      out[[length(out) + 1L]] <- x$draws[keep, , drop = FALSE]; nacc <- nacc + sum(keep); nprop <- nprop + batch
      if (nprop >= max_prop) stop(sprintf("test 14: accept-reject acceptance too low (%d of %.0f)", nacc, nprop)) }
    D <- do.call(rbind, out); m <- colMeans(D); C <- D - rep(m, each = nrow(D)); s <- sqrt(colMeans(C^2))
    list(D = D, acc = nacc / nprop, N = nrow(D), m = m, s = s, se_m = s / sqrt(nrow(D)),
         se_s = sqrt(apply(C^2, 2, var) / nrow(D)) / (2 * s)) }
  sub_ref <- function(ref, j) list(m = ref$m[j], s = ref$s[j], se_m = ref$se_m[j], se_s = ref$se_s[j])
  zsf <- function(S, ref) { m1 <- colMeans(S); se1 <- apply(S, 2, bm_se); s1 <- apply(S, 2, sd)
    se_s1 <- apply(S, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
    c(mean = max(abs(m1 - ref$m) / sqrt(se1^2 + ref$se_m^2)), sd = max(abs(s1 - ref$s) / sqrt(se_s1^2 + ref$se_s^2))) }
  zsc <- function(v, mu_se) abs(mean(v) - mu_se[1]) / sqrt(bm_se(v)^2 + mu_se[2]^2)
  cat("== test 14 (E-T21 P3): two-level Gamma, floor on the JOINT law -- prior-only Gibbs vs truncated Beta; (theta, lambda, b) Gibbs + ASIS vs an exact accept-reject reference; sampler (p3) vs accept-reject ==\n")

  # (a) prior only: (a, alpha, beta) = (2, 3, 5); binding ell at the unfloored prior median of lambda, free ell at 1e-3 of it
  ah <- 2; al <- 3; be <- 5; u_med <- qbeta(0.5, ah, al); ell_b <- be * u_med / (1 - u_med)
  for (rg in list(list(lab = "binding", ell = ell_b), list(lab = "free", ell = 1e-3 * ell_b))) {
    u0 <- rg$ell / (be + rg$ell); F_ex <- function(u) pmax(0, pbeta(u, ah, al) - pbeta(u0, ah, al)) / pbeta(u0, ah, al, lower.tail = FALSE)
    for (variant in c("correct", "WRONG untruncated lambda", "WRONG truncate lambda | b")) {
      set.seed(141); M <- 200000L; lam <- 2 * rg$ell; bb <- 1; Lp <- numeric(M)
      for (i in seq_len(M)) {
        lam <- if (variant == "WRONG untruncated lambda") rgamma(1, ah, bb) else rtgamma_lower(ah, bb, rg$ell)
        bb <- if (variant == "WRONG truncate lambda | b") b_wrong(bb, lam, ah, al, be, rg$ell) else draw_b_hyper(lam, ah, al, be)
        Lp[i] <- lam }
      Lp <- Lp[seq(2001L, M, by = 10L)]; uu <- Lp / (be + Lp); kp <- suppressWarnings(ks.test(uu, F_ex))$p.value
      cat(sprintf("   (a) prior only, %-7s ell = %.4g: %-26s | min lambda / ell %.4f | KS p = %.3g (n = %d thinned)\n",
                  rg$lab, rg$ell, variant, min(Lp) / rg$ell, kp, length(uu)))
      if (variant == "correct" || rg$lab == "free") stopifnot(min(Lp) >= rg$ell || rg$lab == "free", kp > 1e-3)
      else stopifnot(kp < 1e-6) } }

  # (b) (theta, lambda, b) chain, n = 4, k = 0, fixed (z, sigma); (a, alpha, beta) = (2, 5, 5) as test 7(b) (E lambda finite)
  set.seed(142); nn <- 4; ord <- 0L; mm <- nn - 1; a0_ <- 2; al <- 5; be <- 5; sg <- 0.5; tt <- 0.3; cst <- ald_const(tt); sh <- mm + a0_
  yy <- cumsum(rnorm(nn, 0, 0.3)); zz <- rexp(nn, 1 / sg); a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
  gen_b <- function(ell) function(N) { pr <- rbp_floor(N, a0_, al, be, ell); TH <- rtheta(N, r[1] + rnorm(N) / sqrt(a[1]), pr$lam, nn)
    list(draws = cbind(TH, pr$lam, pr$b), logacc = -colSums(t((TH[, -1, drop = FALSE] - rep(r[-1], each = N))^2) * a[-1]) / 2) }
  set.seed(143); ref0 <- ar_ref(gen_b(0)); ell_med <- median(ref0$D[, nn + 1L])    # UNfloored posterior median of lambda
  P1 <- asis_projector(nn, ord + 1L, ord); M2 <- 80000L
  for (rg in list(list(lab = "binding", ell = ell_med), list(lab = "free", ell = 1e-3 * ell_med))) {
    ell <- rg$ell; p_bind <- mean(ref0$D[, nn + 1L] < ell); set.seed(143 + (rg$lab == "free")); ref <- ar_ref(gen_b(ell))
    lam_ex <- c(ref$m[nn + 1L], ref$se_m[nn + 1L]); b_ex <- c(ref$m[nn + 2L], ref$se_m[nn + 2L]); rth <- sub_ref(ref, 1:nn)
    stopifnot(min(ref$D[, nn + 1L]) >= ell)
    cat(sprintf("   (b) %-7s ell = %.4g | unfloored P(lambda < ell) = %.3g | accept-reject: %d iid draws, acceptance %.3f | reference E lambda %.4f (se %.4f), E b %.4f (se %.4f)\n",
                rg$lab, ell, p_bind, ref$N, ref$acc, lam_ex[1], lam_ex[2], b_ex[1], b_ex[2]))
    for (variant in c("block only", "ASIS only", "block + ASIS", "WRONG untruncated lambda", "WRONG ASIS unfloored", "WRONG truncate lambda | b")) {
      set.seed(144); th <- r; lam <- ell * 1.5; bb <- 1; S <- matrix(NA, M2, nn); L <- B <- Lb <- numeric(M2)
      use_blk <- variant != "ASIS only"; use_asis <- variant != "block only"; blk_trunc <- variant != "WRONG untruncated lambda"
      asis_lo <- if (variant == "WRONG ASIS unfloored") -Inf else log(ell); wrong_b <- variant == "WRONG truncate lambda | b"
      for (i in seq_len(M2)) {
        th <- pmala_step(th, yy, zz, lam, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3)$theta
        if (use_blk) { U <- sum(abs(diff(th))); lam <- if (blk_trunc) rtgamma_lower(sh, bb + U, ell) else rgamma(1, sh, bb + U) }
        Lb[i] <- lam                                                           # lambda after the block (support check of WRONG 1)
        if (use_asis) { as_ <- asis_step(th, lam, a, r, a0_, bb, P1, ord, eta_lo = asis_lo); lam <- as_$lambda; th <- as_$theta }
        bb <- if (wrong_b) b_wrong(bb, lam, a0_, al, be, ell) else draw_b_hyper(lam, a0_, al, be)
        S[i, ] <- th; L[i] <- lam; B[i] <- bb }
      keep <- -(1:5000); L1 <- L[keep]; B1 <- B[keep]; mn <- min(L1, Lb[keep])
      z <- c(zsf(S[keep, ], rth), lam = zsc(L1, lam_ex), b = zsc(B1, b_ex))
      cat(sprintf("   (b) %-7s %-26s | min lambda / ell %.4f | at-floor share %.3f | max |mean z| %.2f | max |sd z| %.2f | E lambda %.4f vs %.4f (z %.2f) | E b %.4f vs %.4f (z %.2f)\n",
                  rg$lab, variant, mn / ell, mean(L1 < ell * 1.01), z[1], z[2], mean(L1), lam_ex[1], z[3], mean(B1), b_ex[1], z[4]))
      if (!startsWith(variant, "WRONG") || rg$lab == "free") stopifnot(mn >= ell || rg$lab == "free", max(z) < 4)
      else stopifnot(max(z) > 8 || mn < ell) } }

  # (c) the sampler, hyper = "p3", sigma learned (IG(as_s, bs_s)), cap fix on, delta frozen; (a0, alpha, beta) = (2, 5, 5), b starts at b0 = 1
  set.seed(145); nn <- 4; ord <- 0L; mm <- nn - 1; tt <- 0.3; as_s <- 5; bs_s <- 2; a0_ <- 2; al <- 5; be <- 5; sh <- mm + a0_
  yy <- cumsum(rnorm(nn, 0, 0.5))
  gen_c <- function(ell) function(N) { pr <- rbp_floor(N, a0_, al, be, ell); sig <- 1 / rgamma(N, as_s + nn - 1, bs_s)
    eps <- sig * (rexp(N) / tt - rexp(N) / (1 - tt)); TH <- rtheta(N, yy[1] - eps, pr$lam, nn)   # eps ~ ALD(0, sigma, tau)
    list(draws = cbind(TH, pr$lam, pr$b, sig), logacc = -rowSums(rho_tau(rep(yy[-1], each = N) - TH[, -1, drop = FALSE], tt)) / sig) }
  set.seed(146); ref0 <- ar_ref(gen_c(0)); ell_med <- median(ref0$D[, nn + 1L])
  for (cs in list(list(lab = "binding", ell = ell_med, wrong = FALSE), list(lab = "binding", ell = ell_med, wrong = TRUE),
                  list(lab = "free", ell = 1e-3 * ell_med, wrong = FALSE))) {
    ell <- cs$ell; kap <- ell / nn^(ord + 0.5); p_bind <- mean(ref0$D[, nn + 1L] < ell)
    set.seed(146 + (cs$lab == "free")); ref <- ar_ref(gen_c(ell)); stopifnot(min(ref$D[, nn + 1L]) >= ell)
    lam_ex <- c(ref$m[nn + 1L], ref$se_m[nn + 1L]); b_ex <- c(ref$m[nn + 2L], ref$se_m[nn + 2L]); sig_ex <- c(ref$m[nn + 3L], ref$se_m[nn + 3L])
    set.seed(147); Mg <- 200000L
    fit <- gibbs_pmala_aug(yy, tt, ord, a0_, 1, as_s, bs_s, Mg, 5000L, delta_init, NULL, adapt_target, adapt_gain, adapt_kappa, delta_bounds, tf_control,
                           metric = "curv", iters = 300L, init = "y", warm = 0L, prior_scale = "none", kappa = 3, asis = TRUE, asis_q = "poly",
                           adapt = FALSE, adapt_all = FALSE, verbose = FALSE, metric_sqrt = TRUE, line_q = 3L, hyper = "p3", h_alpha = al, h_beta = be,
                           floor_kappa = kap, test_asis_unfloored = cs$wrong)
    stopifnot(isTRUE(all.equal(fit$p4_floor, ell)), isTRUE(all.equal(fit$floor_kappa, kap)), fit$hyper == "p3")
    post <- 5001:Mg; Lg <- fit$lambda[post]; Bgc <- fit$b[post]; Sgc <- fit$sigma[post]
    z <- c(zsf(fit$theta, sub_ref(ref, 1:nn)), lam = zsc(Lg, lam_ex), b = zsc(Bgc, b_ex), sig = zsc(Sgc, sig_ex))
    cat(sprintf("   (c) gibbs_pmala_aug(hyper = \"p3\"), n = 4, %-7s ell = %.4g (unfloored P(lambda < ell) %.3g): %-20s | accept-reject %d iid, acceptance %.3f | acc %.2f | min lambda / ell %.4f | at-floor %.3f | max |mean z| %.2f | max |sd z| %.2f | E lambda %.4f vs %.4f (z %.2f) | E b %.4f vs %.4f (z %.2f) | E sigma %.4f vs %.4f (z %.2f)\n",
                cs$lab, ell, p_bind, if (cs$wrong) "WRONG ASIS unfloored" else "correct", ref$N, ref$acc, fit$acc_post, min(Lg) / ell, mean(Lg < 1.01 * ell),
                z[1], z[2], mean(Lg), lam_ex[1], z[3], mean(Bgc), b_ex[1], z[4], mean(Sgc), sig_ex[1], z[5]))
    if (!cs$wrong) stopifnot(cs$lab == "free" || min(fit$lambda) >= ell, max(z) < 4) else stopifnot(max(z) > 8 || min(Lg) < ell) }
  cat("test 14 passed\n")
}

# E-21 test 12 (Theory plan v4/v4.2: arms DET and V-a'): sigma_fixed and lambda_fixed. The sampler with both held (cap fix on, delta
# frozen), n = 4, k = 0, against importance sampling of the z-marginal target exp(-sum rho_tau(y - theta) / sigma - lambda ||D theta||_1).
# Checks: the sigma and lambda traces are constant at the given values; theta moments match the IS reference. WRONG = the chain run at 2 lambda
# against the lambda reference (must fail).
test_fixed <- function() {
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
  cat("== test 12 (E-21): sigma_fixed / lambda_fixed -- sampler with both held vs IS of the z-marginal target ==\n")
  # Reference: importance sampling from y + multivariate t_3 (scale 0.49 I + 1 1'), as in test 10(g); calibrated IS standard errors.
  is_ref <- function(G, lw) { w <- exp(lw - max(lw)); w <- w / sum(w); m <- colSums(G * w); C <- G - rep(m, each = nrow(G)); v <- colSums(C^2 * w)
    list(m = m, s = sqrt(v), se_m = sqrt(colSums(w^2 * C^2)), se_s = sqrt(colSums(w^2 * (C^2 - rep(v, each = nrow(G)))^2)) / (2 * sqrt(v)), ess = 1 / sum(w^2)) }
  set.seed(121); nn <- 4; ord <- 0L; tt <- 0.3; sg <- 0.4; lam <- 2; yy <- cumsum(rnorm(nn, 0, 0.5))
  Nis <- 4e6; nu <- 3; Sig <- 0.49 * diag(nn) + 1; Rs <- chol(Sig); Si <- chol2inv(Rs)
  Tn <- (matrix(rnorm(Nis * nn), Nis, nn) %*% Rs) / sqrt(rchisq(Nis, nu) / nu); G <- rep(yy, each = Nis) + Tn
  lq <- -((nu + nn) / 2) * log1p(rowSums((Tn %*% Si) * Tn) / nu)
  lw <- -rowSums(rho_tau(rep(yy, each = Nis) - G, tt)) / sg - lam * rowSums(abs(G[, -1] - G[, -nn])) - lq
  ref <- is_ref(G, lw); m_ex <- ref$m; s_ex <- ref$s; rm(G, Tn, lq, lw)
  for (wrong in c(FALSE, TRUE)) {
    set.seed(122); Mg <- 150000L
    fit <- gibbs_pmala_aug(yy, tt, ord, 1, 0.5, 0.1, 0.1, Mg, 5000L, delta_init, NULL, adapt_target, adapt_gain, adapt_kappa, delta_bounds, tf_control,
                           metric = "curv", iters = 300L, init = "y", warm = 0L, prior_scale = "none", kappa = 3, asis = TRUE, asis_q = "poly",
                           adapt = FALSE, adapt_all = FALSE, verbose = FALSE, metric_sqrt = TRUE, line_q = 3L,
                           sigma_fixed = sg, lambda_fixed = if (wrong) 2 * lam else lam)
    S <- fit$theta; m1 <- colMeans(S); se1 <- apply(S, 2, bm_se); s1 <- apply(S, 2, sd)
    se_s1 <- apply(S, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
    zm <- max(abs(m1 - m_ex) / sqrt(se1^2 + ref$se_m^2)); zsd <- max(abs(s1 - s_ex) / sqrt(se_s1^2 + ref$se_s^2))
    held <- all(fit$sigma == sg) && all(fit$lambda == (if (wrong) 2 * lam else lam)) && sum(fit$sigma_guard) == 0L
    cat(sprintf("   %-7s | sigma and lambda held: %s | acc %.2f | max |mean z| %.2f | max |sd z| %.2f\n",
                if (wrong) "WRONG (2 lambda)" else "correct", held, fit$acc_post, zm, zsd))
    stopifnot(held)
    if (!wrong) stopifnot(max(zm, zsd) < 4) else stopifnot(max(zm, zsd) > 8) }

  # (b) Theory 12-02, arm V-a': sigma_fixed ALONE with the P2 prior (lambda sampled by Blocks 3/3b, floored). Target at fixed sigma0, z and
  #     lambda integrated: exp(-sum rho_tau(y - theta) / sigma0) (b + U)^-A Q(A, (b + U) ell), U = ||D theta||_1, A = a0 + m, b = b0 n^-r;
  #     E[lambda | theta] = A / (b + U) Q(A + 1, (b + U) ell) / Q(A, (b + U) ell). IS reference as above; the floor at the untruncated
  #     posterior median of lambda (bites 50%). WRONG = the chain run at sigma_fixed = 2 sigma0 against the sigma0 reference (must fail).
  lQ <- function(s, x) pgamma(x, s, lower.tail = FALSE, log.p = TRUE)
  set.seed(123); nn <- 4; ord <- 0L; mm <- nn - 1; tt <- 0.3; sg0 <- 0.4; a0_ <- 1; b0_ <- 0.5; A <- mm + a0_; bp2 <- b0_ * nn^(-(ord + 1))
  yy <- cumsum(rnorm(nn, 0, 0.5))
  Nis <- 4e6; nu <- 3; Sig <- 0.49 * diag(nn) + 1; Rs <- chol(Sig); Si <- chol2inv(Rs)
  Tn <- (matrix(rnorm(Nis * nn), Nis, nn) %*% Rs) / sqrt(rchisq(Nis, nu) / nu); G <- rep(yy, each = Nis) + Tn
  lq <- -((nu + nn) / 2) * log1p(rowSums((Tn %*% Si) * Tn) / nu)
  ll <- -rowSums(rho_tau(rep(yy, each = Nis) - G, tt)) / sg0; U <- rowSums(abs(G[, -1] - G[, -nn]))
  lw0 <- ll - A * log(bp2 + U) - lq; w0 <- exp(lw0 - max(lw0)); w0 <- w0 / sum(w0)
  ell <- uniroot(function(l) sum(w0 * pgamma(l, A, bp2 + U)) - 0.5, c(1e-6, 1e4), tol = 1e-8)$root
  p_bite <- sum(w0 * pgamma(ell, A, bp2 + U)); kap <- ell / nn^(ord + 0.5); rm(w0, lw0)
  ref <- is_ref(G, ll - A * log(bp2 + U) + lQ(A, (bp2 + U) * ell) - lq)
  fl <- A / (bp2 + U) * exp(lQ(A + 1, (bp2 + U) * ell) - lQ(A, (bp2 + U) * ell))
  wn <- exp(ll - A * log(bp2 + U) + lQ(A, (bp2 + U) * ell) - lq); wn <- wn / sum(wn)
  lam_ex <- sum(wn * fl); se_lam <- sqrt(sum(wn^2 * (fl - lam_ex)^2)); rm(G, Tn, lq, ll, U, fl, wn)
  cat(sprintf("   (b) V-a': P2, sigma fixed at %.2f, n = 4 | floor ell = %.4f at the untruncated posterior median (P(lambda < ell) = %.3f) | E lambda ref %.4f (IS se %.4f)\n",
              sg0, ell, p_bite, lam_ex, se_lam))
  for (wrong in c(FALSE, TRUE)) {
    set.seed(124); Mg <- 200000L
    fit <- gibbs_pmala_aug(yy, tt, ord, a0_, b0_, 0.1, 0.1, Mg, 5000L, delta_init, NULL, adapt_target, adapt_gain, adapt_kappa, delta_bounds, tf_control,
                           metric = "curv", iters = 300L, init = "y", warm = 0L, prior_scale = "none", kappa = 3, asis = TRUE, asis_q = "poly",
                           adapt = FALSE, adapt_all = FALSE, verbose = FALSE, metric_sqrt = TRUE, line_q = 3L, hyper = "p2", floor_kappa = kap,
                           sigma_fixed = if (wrong) 2 * sg0 else sg0)
    post <- 5001:Mg; Lg <- fit$lambda[post]; S <- fit$theta
    m1 <- colMeans(S); se1 <- apply(S, 2, bm_se); s1 <- apply(S, 2, sd); se_s1 <- apply(S, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
    zm <- max(abs(m1 - ref$m) / sqrt(se1^2 + ref$se_m^2)); zsd <- max(abs(s1 - ref$s) / sqrt(se_s1^2 + ref$se_s^2))
    zl <- abs(mean(Lg) - lam_ex) / sqrt(bm_se(Lg)^2 + se_lam^2)
    held <- all(fit$sigma == (if (wrong) 2 * sg0 else sg0)) && sum(fit$sigma_guard) == 0L
    cat(sprintf("   (b) %-18s | sigma held: %s | acc %.2f | min lambda %.4f (ell %.4f) | max |mean z| %.2f | max |sd z| %.2f | E lambda %.4f vs %.4f (z %.2f, p %.2g)\n",
                if (wrong) "WRONG (2 sigma0)" else "correct", held, fit$acc_post, min(Lg), ell, zm, zsd, mean(Lg), lam_ex, zl, 2 * pnorm(-zl)))
    stopifnot(held, min(fit$lambda) >= ell)
    if (!wrong) stopifnot(max(zm, zsd, zl) < 4) else stopifnot(max(zm, zsd, zl) > 8) }
  cat("test 12 passed\n")
}

# E-21 test 13 (B1; Theory ROUGHNESS_MOVE_PROPOSAL v1 §4): exactness of the roughness-amplitude moves M1 and M2 (rough_step).
# Setting: n = 7, k = 1 (m = 5), fixed (z, sigma), so the target is pi(theta, lambda | z, sigma) with the Gaussian factor N(r, 1/a).
# Fixed basis S = span{1, x, x^2} (q = 3; the asis_projector(basis = ...) hook), so the complement has dimension n - q = 4.
# Reference (refcheck form, job 3037870): importance sampling with the EXACT Gaussian factor as proposal, lambda in closed form.
#  (a) M1 at fixed lambda: weight exp(-lambda U), U = ||D theta||_1. Chain: P-MALA + 3 M1 moves per sweep. WRONG: Jacobian n - q - 1.
#  (b) M2 with prior Gamma(a0, b0) truncated at ell = the untruncated posterior median of lambda (the floor binds ~50%): weight
#      (b0 + U)^-A Q(A, (b0 + U) ell), E[lambda | theta] in closed form. Chains: P-MALA + M2 (lambda moves only through M2); P-MALA +
#      truncated conjugate block + M2. WRONG: Jacobian n - q - 1; M2 with log Q dropped (the floor binds).
#  (c) the sampler: gibbs_pmala_aug(hyper = "p2", rough = "m2", asis_q = 4, cap fix, delta frozen, sigma learned), n = 7, k = 1, against IS
#      of the z-marginal target; floor at the untruncated posterior median. WRONG: the same run with M2's log Q dropped.
# Statistics: theta means and sds, E U and (b, c) E lambda, as z-scores with batch-means and IS standard errors. Correct: all |z| < 4;
# WRONG: some |z| > 8 (or lambda below the floor).
test_rough <- function() {
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
  lQ <- function(s, x) pgamma(x, s, lower.tail = FALSE, log.p = TRUE)
  is_ref <- function(G, lw) { w <- exp(lw - max(lw)); w <- w / sum(w); m <- colSums(G * w); C <- G - rep(m, each = nrow(G)); v <- colSums(C^2 * w)
    list(m = m, s = sqrt(v), se_m = sqrt(colSums(w^2 * C^2)), se_s = sqrt(colSums(w^2 * (C^2 - rep(v, each = nrow(G)))^2)) / (2 * sqrt(v)), ess = 1 / sum(w^2), w = w) }
  wmean <- function(w, f) { mu <- sum(w * f); c(mu, sqrt(sum(w^2 * (f - mu)^2))) }       # IS mean and its standard error
  Ufun <- function(G) { n_ <- ncol(G); rowSums(abs(G[, 3:n_] - 2 * G[, 2:(n_ - 1)] + G[, 1:(n_ - 2)])) }
  nu <- 3                                          # t_3 proposal for the two-stage IS references of (b) and (c); lq = its log density up to a constant
  tprop <- function(mu, Sig, N) { nn_ <- length(mu); Rs <- chol(Sig); Si <- chol2inv(Rs)
    Tn <- (matrix(rnorm(N * nn_), N, nn_) %*% Rs) / sqrt(rchisq(N, nu) / nu)
    list(G = rep(mu, each = N) + Tn, lq = -((nu + nn_) / 2) * log1p(rowSums((Tn %*% Si) * Tn) / nu)) }
  zchk <- function(S, ref, extra) {               # extra: list of c(chain values..., reference mean, reference se) as list(v, mu, se)
    m1 <- colMeans(S); se1 <- apply(S, 2, bm_se); s1 <- apply(S, 2, sd); se_s1 <- apply(S, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
    c(mean = max(abs(m1 - ref$m) / sqrt(se1^2 + ref$se_m^2)), sd = max(abs(s1 - ref$s) / sqrt(se_s1^2 + ref$se_s^2)),
      vapply(extra, function(e) abs(mean(e$v) - e$mu) / sqrt(bm_se(e$v)^2 + e$se^2), 0)) }
  cat("== test 13 (E-21 B1): roughness-amplitude moves M1 / M2 -- chains vs the sharp IS reference, n = 7, k = 1, q = 3 ==\n")
  set.seed(131); nn <- 7L; ord <- 1L; mm <- nn - ord - 1L; tt <- 0.3; sg <- 0.5; cst <- ald_const(tt); a0_ <- 1; b0_ <- 0.5; A <- a0_ + mm
  yy <- cumsum(cumsum(rnorm(nn, 0, 0.4))); zz <- rexp(nn, 1 / sg); a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
  xx <- seq_len(nn) / nn; P3 <- asis_projector(nn, 3L, ord, basis = cbind(1, xx, xx^2)); stopifnot(attr(P3, "q") == 3L)
  Nis <- 4e6; G <- matrix(rnorm(Nis * nn), Nis, nn) * rep(1 / sqrt(a), each = Nis) + rep(r, each = Nis); Ug <- Ufun(G)

  # (a) M1 at fixed lambda
  lam <- 0.4; refa <- is_ref(G, -lam * Ug); Ua <- wmean(refa$w, Ug)
  cat(sprintf("   (a) reference: lambda %.2f | IS ESS %.0f | E U %.4f (IS se %.4f)\n", lam, refa$ess, Ua[1], Ua[2]))
  for (variant in c("P-MALA + M1", "WRONG Jacobian n - q - 1")) {
    set.seed(132); th <- r; M <- 60000L; S <- matrix(NA, M, nn); Uc <- numeric(M); qj <- 3L + (variant != "P-MALA + M1")
    for (i in seq_len(M)) {
      th <- pmala_step(th, yy, zz, lam, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3)$theta
      for (jj in 1:3) th <- rough_step(th, lam, a, r, P3, ord, "m1", q_jac = qj)$theta
      S[i, ] <- th; Uc[i] <- sum(abs(diff(th, differences = 2L))) }
    keep <- -(1:5000); z <- zchk(S[keep, ], refa, list(U = list(v = Uc[keep], mu = Ua[1], se = Ua[2])))
    cat(sprintf("   (a) %-26s | max |mean z| %.2f | max |sd z| %.2f | E U %.4f vs %.4f (z %.2f)\n", variant, z[1], z[2], mean(Uc[keep]), Ua[1], z[3]))
    if (variant == "P-MALA + M1") stopifnot(max(z) < 4) else stopifnot(max(z) > 8) }

  # (b) M2 under a binding floor. The lambda-integrated posterior sits far from the Gaussian factor (job 3039264: IS ESS 115 of 4e6 with
  #     that proposal), so the reference is two-stage: the Gaussian-factor draws set the location and scale of a t_3 proposal (4e6 draws).
  w1 <- exp(-A * log(b0_ + Ug) - max(-A * log(b0_ + Ug))); w1 <- w1 / sum(w1); mu1 <- colSums(G * w1)
  C1 <- crossprod(G - rep(mu1, each = Nis), (G - rep(mu1, each = Nis)) * w1); rm(G, Ug, w1)
  pr <- tprop(mu1, C1, 4e6L); G <- pr$G; Ug <- Ufun(G)
  lgb <- -colSums(a * (t(G) - r)^2) / 2 - A * log(b0_ + Ug) - pr$lq; rm(pr)         # untruncated target / t_3 proposal
  w0 <- exp(lgb - max(lgb)); w0 <- w0 / sum(w0)
  ell <- uniroot(function(l) sum(w0 * pgamma(l, A, b0_ + Ug)) - 0.5, c(1e-6, 1e4), tol = 1e-8)$root; rm(w0)
  refb <- is_ref(G, lgb + lQ(A, (b0_ + Ug) * ell)); Ub <- wmean(refb$w, Ug); rm(lgb)
  Lb <- wmean(refb$w, A / (b0_ + Ug) * exp(lQ(A + 1, (b0_ + Ug) * ell) - lQ(A, (b0_ + Ug) * ell)))
  cat(sprintf("   (b) reference: floor ell = %.4f at the untruncated posterior median | IS ESS %.0f | E U %.4f (se %.4f) | E lambda %.4f (se %.4f)\n",
              ell, refb$ess, Ub[1], Ub[2], Lb[1], Lb[2]))
  rm(G, Ug)
  for (variant in c("P-MALA + M2", "P-MALA + block + M2", "WRONG Jacobian n - q - 1", "WRONG log Q dropped")) {
    set.seed(133); th <- r; lm_ <- 1.5 * ell; M <- 60000L; S <- matrix(NA, M, nn); Uc <- Lc <- numeric(M)
    qj <- 3L + (variant == "WRONG Jacobian n - q - 1"); dq <- variant == "WRONG log Q dropped"
    for (i in seq_len(M)) {
      th <- pmala_step(th, yy, zz, lm_, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3)$theta
      if (variant == "P-MALA + block + M2") lm_ <- rtgamma_lower(A, b0_ + sum(abs(diff(th, differences = 2L))), ell)
      rs <- rough_step(th, lm_, a, r, P3, ord, "m2", A = A, bstar = b0_, ell = ell, q_jac = qj, drop_logQ = dq); th <- rs$theta; lm_ <- rs$lambda
      S[i, ] <- th; Uc[i] <- sum(abs(diff(th, differences = 2L))); Lc[i] <- lm_ }
    keep <- -(1:5000); z <- zchk(S[keep, ], refb, list(U = list(v = Uc[keep], mu = Ub[1], se = Ub[2]), lam = list(v = Lc[keep], mu = Lb[1], se = Lb[2])))
    cat(sprintf("   (b) %-26s | min lambda %.4f (ell %.4f) | max |mean z| %.2f | max |sd z| %.2f | E U %.4f vs %.4f (z %.2f) | E lambda %.4f vs %.4f (z %.2f)\n",
                variant, min(Lc), ell, z[1], z[2], mean(Uc[keep]), Ub[1], z[3], mean(Lc[keep]), Lb[1], z[4]))
    if (!startsWith(variant, "WRONG")) stopifnot(min(Lc) >= ell, max(z) < 4) else stopifnot(max(z) > 8 || min(Lc) < ell) }

  # (c) the sampler, hyper = "p2", rough = "m2", sigma learned (IG(as_s, bs_s)); reference: IS of the z-marginal target from y + t_3
  # Prior rate: b0c = 0.5 n^r, so the P2 rate b0c n^-r = 0.5 as in (b). (Job 3039421: with b0 = 0.5 the rate 0.01 let lambda run to ~175
  # and theta collapse onto the linear fit, IS ESS 15.) IS in three stages: two pilot t_3 proposals (4e5 draws each) set the location and
  # scale of the final t_3 proposal (4e6 independent draws).
  set.seed(134); as_s <- 5; bs_s <- 2; b0c <- 0.5 * nn^(ord + 1); bp2 <- b0c * nn^(-(ord + 1)); yc <- cumsum(cumsum(rnorm(nn, 0, 0.3)))
  lw_untr <- function(pr) -(nn + as_s) * log(bs_s + rowSums(rho_tau(rep(yc, each = nrow(pr$G)) - pr$G, tt))) - A * log(bp2 + Ufun(pr$G)) - pr$lq
  xc <- xx - mean(xx); mu1 <- yc; C1 <- diag(nn) + 1 + 4 * tcrossprod(xc)
  for (stage in 1:2) { pr <- tprop(mu1, C1, 4e5L); lw1 <- lw_untr(pr); w1 <- exp(lw1 - max(lw1)); w1 <- w1 / sum(w1)
    mu1 <- colSums(pr$G * w1); C1 <- crossprod(pr$G - rep(mu1, each = nrow(pr$G)), (pr$G - rep(mu1, each = nrow(pr$G))) * w1) }
  pr <- tprop(mu1, C1, 4e6L); G <- pr$G; lq <- pr$lq; rs_ <- rowSums(rho_tau(rep(yc, each = nrow(G)) - G, tt)); Ug <- Ufun(G); rm(pr, w1, lw1)
  w0 <- -(nn + as_s) * log(bs_s + rs_) - A * log(bp2 + Ug) - lq; w0 <- exp(w0 - max(w0)); w0 <- w0 / sum(w0)
  ellc <- uniroot(function(l) sum(w0 * pgamma(l, A, bp2 + Ug)) - 0.5, c(1e-6, 1e4), tol = 1e-8)$root; kap <- ellc / nn^(ord + 0.5); rm(w0)
  refc <- is_ref(G, -(nn + as_s) * log(bs_s + rs_) - A * log(bp2 + Ug) + lQ(A, (bp2 + Ug) * ellc) - lq)
  Uc_ <- wmean(refc$w, Ug); Lc_ <- wmean(refc$w, A / (bp2 + Ug) * exp(lQ(A + 1, (bp2 + Ug) * ellc) - lQ(A, (bp2 + Ug) * ellc)))
  rm(G, lq, rs_, Ug)
  cat(sprintf("   (c) reference: floor ell = %.4f (kappa %.4f) | IS ESS %.0f | E U %.4f (se %.4f) | E lambda %.4f (se %.4f)\n",
              ellc, kap, refc$ess, Uc_[1], Uc_[2], Lc_[1], Lc_[2]))
  for (wrong in c(FALSE, TRUE)) {
    set.seed(135); Mg <- 100000L
    fit <- gibbs_pmala_aug(yc, tt, ord, a0_, b0c, as_s, bs_s, Mg, 5000L, delta_init, NULL, adapt_target, adapt_gain, adapt_kappa, delta_bounds, tf_control,
                           metric = "curv", iters = 300L, init = "y", warm = 0L, prior_scale = "none", kappa = 3, asis = TRUE, asis_q = 4,
                           adapt = FALSE, adapt_all = FALSE, verbose = FALSE, metric_sqrt = TRUE, line_q = 5L, hyper = "p2", floor_kappa = kap,
                           rough = "m2", test_rough_wrong = if (wrong) "logQ" else "none")
    stopifnot(isTRUE(all.equal(fit$p4_floor, ellc)), isTRUE(all.equal(fit$prior_rate, bp2)), identical(fit$rough, "m2"), length(fit$asis_q_grid) == 1L, fit$asis_q_grid == 4)
    post <- 5001:Mg; Lg <- fit$lambda[post]; Ugc <- fit$SD[post]
    z <- zchk(fit$theta, refc, list(U = list(v = Ugc, mu = Uc_[1], se = Uc_[2]), lam = list(v = Lg, mu = Lc_[1], se = Lc_[2])))
    cat(sprintf("   (c) gibbs_pmala_aug(p2, rough m2): %-19s | acc %.2f | min lambda %.4f (ell %.4f) | max |mean z| %.2f | max |sd z| %.2f | E U %.4f vs %.4f (z %.2f) | E lambda %.4f vs %.4f (z %.2f)\n",
                if (wrong) "WRONG log Q dropped" else "correct", fit$acc_post, min(Lg), ellc, z[1], z[2], mean(Ugc), Uc_[1], z[3], mean(Lg), Lc_[1], z[4]))
    if (!wrong) stopifnot(min(fit$lambda) >= ellc, max(z) < 4) else stopifnot(max(z) > 8 || min(Lg) < ellc) }
  cat("test 13 passed\n")
}

# E-T21 test 15 (lead SF-RP, 12-03): the ramp-Pareto soft floor, hyper = "rp" (Theory R2 merged.tex prop:v6, fix X4; rulings menu row 6), on
# raw lambda with sigma fixed:  g(lambda) ∝ lambda^-1 min{(lambda/rho)^a, (lambda/rho)^-alpha}. lambda | theta is the two-kernel mixture
#   k_- = rho^-a lambda^(m + a - 1) e^(-U lambda) on (0, rho),  k_+ = rho^alpha lambda^(m - alpha - 1) e^(-U lambda) on [rho, Inf),  U = ||D theta||_1,
# with branch weights I_-/(I_- + I_+). The references are written in this test from g itself, not from the sampler's kernels.
#   (a) rtgamma_upper against the exact upper-truncated Gamma law (KS): no truncation, u in the bulk, u just below the mode (inverse CDF),
#       u below the mode (envelope), shape < 1, a far tail, and the n = 1000 k_- draw. WRONG: the untruncated draw; the naive inverse CDF
#       without logs, U ~ Unif(0, F(u)), which must break where F(u) underflows.
#   (b) rp_lambda_draw at fixed U against the CDF of g(lambda) lambda^m e^(-U lambda) by trapezoid quadrature in log lambda (KS), and the
#       closed-form weight I_-/(I_- + I_+) against the quadrature mass below rho: n = 4 and n = 1000 constants (a = n log(en); the n = 1000
#       knee 2e-4 * 1000^2.5, m = 997, alpha = 1), U from ramp-free to deep in the ramp; alpha = 2.5; the scalar path (m <= alpha); U = 0.
#       WRONG: weights without the rho factors (must fail where that moves the weight by > 0.02); k_+ only (must fail where I_- carries
#       > 2% of the mass, and must pass where it carries < 1e-5).
#   (c) (theta, lambda) Gibbs + ASIS, n = 4, k = 0, fixed (z, sigma), against IS with the exact Gaussian factor N(r, 1/a) for theta and the
#       lambda-integrated weight I_-(U) + I_+(U) (its closed form is the one checked in (b)). alpha = 2.75 here: at alpha = 1 and m >= 2 the
#       posterior of lambda keeps the lambda^(-alpha - 1) tail (the likelihood is positive at polynomial theta), E[lambda | y] is infinite
#       and the IS weight has infinite variance. Near U = 0 (volume U^(m-1) dU) the weight behaves as U^-(m - alpha) and E[lambda | U] as
#       U^-1, so the weight has finite variance iff m < 2 alpha and the IS estimate of E lambda iff 2 alpha > m + 2 (Astra-SF SF-13: alpha =
#       2.5 is the boundary case, int dU / U); alpha = 2.75 < m keeps the k_+ branch a Gamma (shape 0.25). alpha = 1 itself is covered by (b)
#       and is the runtime default. Ramp regime: knee at the 0.75 posterior quantile of lambda under the Pareto-only prior lambda^(-alpha - 1);
#       free regime: knee at 1e-3 of it. P(lambda < rho) is also gated (a bounded summary). The k_+-only control is required to fail in the
#       ramp regime and reported in the free one (with m - alpha = 0.25 the mass below the knee falls only as (U rho)^0.25; the coincidence
#       of the two laws where that mass is negligible is shown in (b)). Compared: theta mean and sd, E lambda, P(lambda < rho).
#       WRONG: Block 3 with rho-free weights and Block 3 from k_+ only (lambda moved by Block 3 only); ASIS without the Jacobian (lambda
#       moved by ASIS only). Each WRONG kernel is run alone, so that a correct companion move cannot attenuate it.
#   (d) the sampler, gibbs_pmala_aug(hyper = "rp", sigma_fixed, rp_alpha = 2.75, cap fix on, delta frozen), n = 4, k = 0, against IS of the
#       z-marginal target exp(-sum rho_tau(y - theta) / sigma0) (I_- + I_+)(U) from y + t_3; ramp and free regimes, with ASIS on and off.
#       WRONG (ramp regime) through test_rp_wrong: "weights" and "plus_only" with ASIS off (Block 3 alone moves lambda; must fail);
#       "asis_jac" with ASIS on (Block 3 is exact and attenuates it; reported, and gated in (c), where the ASIS move runs alone).
test_rp <- function() {
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  bm_se <- function(v, nb = 50) { b <- floor(length(v) / nb); sd(colMeans(matrix(v[1:(b * nb)], b, nb))) / sqrt(nb) }
  is_ref <- function(G, lw) { w <- exp(lw - max(lw)); w <- w / sum(w); m <- colSums(G * w); C <- G - rep(m, each = nrow(G)); v <- colSums(C^2 * w)
    list(m = m, s = sqrt(v), se_m = sqrt(colSums(w^2 * C^2)), se_s = sqrt(colSums(w^2 * (C^2 - rep(v, each = nrow(G)))^2)) / (2 * sqrt(v)), ess = 1 / sum(w^2), w = w) }
  wmean <- function(w, f) { mu <- sum(w * f); c(mu, sqrt(sum(w^2 * (f - mu)^2))) }  # IS mean and its standard error
  zsf <- function(S, ref) { m1 <- colMeans(S); se1 <- apply(S, 2, bm_se); s1 <- apply(S, 2, sd)
    se_s1 <- apply(S, 2, function(v) bm_se((v - mean(v))^2)) / (2 * s1)
    c(mean = max(abs(m1 - ref$m) / sqrt(se1^2 + ref$se_m^2)), sd = max(abs(s1 - ref$s) / sqrt(se_s1^2 + ref$se_s^2))) }
  zsc <- function(v, mu_se) abs(mean(v) - mu_se[1]) / sqrt(bm_se(v)^2 + mu_se[2]^2)
  zsb <- function(ind, mu_se) abs(mean(ind) - mu_se[1]) / sqrt(bm_se(ind)^2 + mu_se[2]^2 + mu_se[1] * (1 - mu_se[1]) / length(ind))   # a share:
  # the iid binomial variance is added so that a rare event (no hits in the chain) does not give a zero standard error
  # From prop:v6 directly: log g up to its constant
  lg <- function(lam, rho, an, al) { d <- log(lam / rho); -log(lam) + ifelse(d < 0, an * d, -al * d) }
  # lambda-integral of g(lambda) lambda^m e^(-U lambda) for U > 0, m > alpha (vectorised in U): log, share below rho, E[lambda | U]
  marg <- function(U, m, rho, an, al) { x <- U * rho; s1 <- m + an; s2 <- m - al
    l1 <- -an * log(rho) + lgamma(s1) - s1 * log(U) + pgamma(x, s1, log.p = TRUE)
    l2 <- al * log(rho) + lgamma(s2) - s2 * log(U) + pgamma(x, s2, lower.tail = FALSE, log.p = TRUE)
    mx <- pmax(l1, l2); w1 <- 1 / (1 + exp(l2 - l1))
    e1 <- s1 / U * exp(pgamma(x, s1 + 1, log.p = TRUE) - pgamma(x, s1, log.p = TRUE))
    e2 <- s2 / U * exp(pgamma(x, s2 + 1, lower.tail = FALSE, log.p = TRUE) - pgamma(x, s2, lower.tail = FALSE, log.p = TRUE))
    list(l = mx + log(exp(l1 - mx) + exp(l2 - mx)), w1 = w1, e = w1 * e1 + (1 - w1) * e2) }
  cat("== test 15 (E-T21 SF-RP): ramp-Pareto soft floor -- rtgamma_upper; lambda | U mixture vs quadrature; (theta, lambda) Gibbs + ASIS vs IS; sampler (rp, sigma fixed) vs IS ==\n")

  # (a) rtgamma_upper
  sh_p <- 997 + rp_ramp(1000); u_p <- rp_knee(1000, 2L, 1e-4)
  for (cs in list(list(sh = 4, rt = 2, u = 20, lab = "no truncation"), list(sh = 4, rt = 2, u = 2.5, lab = "u in bulk"),
                  list(sh = 4, rt = 2, u = 1.2, lab = "below mode (inv CDF)"), list(sh = 4, rt = 2, u = 0.6, lab = "below mode (envelope)"),
                  list(sh = 0.5, rt = 2, u = 0.1, lab = "shape < 1"), list(sh = 5001, rt = 1, u = 800, lab = "far tail"),
                  list(sh = sh_p, rt = (sh_p - 1 - 0.5 * sqrt(sh_p - 1)) / u_p, u = u_p, lab = "n=1000 near mode"),
                  list(sh = sh_p, rt = 0.1, u = u_p, lab = "n=1000 k_- deep"))) {
    lFu <- pgamma(cs$u, cs$sh, cs$rt, log.p = TRUE)
    F_ex <- function(q) ifelse(q <= 0, 0, exp(pgamma(pmin(q, cs$u), cs$sh, cs$rt, log.p = TRUE) - lFu))
    m_ex <- cs$sh / cs$rt * exp(pgamma(cs$u, cs$sh + 1, cs$rt, log.p = TRUE) - lFu)
    for (variant in c("correct", "WRONG untruncated", "WRONG naive inverse")) {
      set.seed(151)
      x <- switch(variant, correct = replicate(2e5, rtgamma_upper(cs$sh, cs$rt, cs$u)), `WRONG untruncated` = rgamma(2e5, cs$sh, cs$rt),
                  `WRONG naive inverse` = qgamma(runif(2e5, 0, pgamma(cs$u, cs$sh, cs$rt)), cs$sh, cs$rt))
      fin <- all(is.finite(x) & x > 0); kp <- if (fin) suppressWarnings(ks.test(x, F_ex))$p.value else NA_real_
      cat(sprintf("   (a) %-22s %-20s | log F(u) %9.1f | bad %d | above u %d | mean %.6g vs %.6g | KS p = %.3g\n", cs$lab, variant, lFu,
                  sum(!(is.finite(x) & x > 0)), sum(x > cs$u, na.rm = TRUE), mean(x[is.finite(x)]), m_ex, kp))
      if (variant == "correct") stopifnot(fin, all(x <= cs$u), kp > 1e-3)
      else if (variant == "WRONG untruncated") { if (lFu < log(0.99)) stopifnot(kp < 1e-6) }   # no truncation: the untruncated law is the target
      else if (lFu < -745) stopifnot(!fin || kp < 1e-6) } }                                   # the naive form breaks once F(u) underflows
  # rtgamma_lower_rp (RP's k_+ draw): ell below the mode, just past the mode (inverse CDF), 1.5 sd past (envelope), shape < 1, far tail
  for (cs in list(list(sh = 4, rt = 2, ell = 0.5, lab = "below mode"), list(sh = 996, rt = 1, ell = 995 + 1e-6, lab = "just past mode"),
                  list(sh = 996, rt = 1, ell = 995 + 1.5 * sqrt(995), lab = "1.5 sd past mode"), list(sh = 0.25, rt = 1, ell = 0.3, lab = "shape < 1"),
                  list(sh = 996, rt = 1, ell = u_p, lab = "n=1000 k_+ far tail"))) {
    lSl <- pgamma(cs$ell, cs$sh, cs$rt, lower.tail = FALSE, log.p = TRUE)
    F_ex <- function(q) ifelse(q <= cs$ell, 0, 1 - exp(pgamma(q, cs$sh, cs$rt, lower.tail = FALSE, log.p = TRUE) - lSl))
    set.seed(151); x <- replicate(2e5, rtgamma_lower_rp(cs$sh, cs$rt, cs$ell))
    kp <- suppressWarnings(ks.test(x, F_ex))$p.value
    cat(sprintf("   (a) rtgamma_lower_rp %-18s | log S(ell) %9.1f | below ell %d | KS p = %.3g\n", cs$lab, lSl, sum(x < cs$ell), kp))
    stopifnot(all(is.finite(x)), all(x >= cs$ell), kp > 1e-3) }

  # (b) the lambda | U mixture draw against quadrature of g(lambda) lambda^m e^(-U lambda)
  quad <- function(m, U, rho, an, al, N = 100001L) {    # trapezoid in eta = log lambda; h is concave (slope drops by a + alpha at log rho)
    h <- function(e) lg(exp(e), rho, an, al) + e + m * e - U * exp(e)    # log density of eta (+ e: d lambda / d eta)
    lr <- log(rho)
    em <- if (U > 0 && log((m + an) / U) < lr) log((m + an) / U) else if (U > 0 && m > al && log((m - al) / U) > lr) log((m - al) / U) else lr
    hm <- h(em)
    bnd <- function(dir) { st <- 1e-3; while (h(em + dir * st) > hm - 60) st <- 2 * st
      uniroot(function(e) h(e) - (hm - 60), sort(c(em, em + dir * st)), tol = 1e-13)$root }
    eL <- bnd(-1); eR <- bnd(1)
    pcs <- if (eL < lr && lr < eR) list(c(eL, lr), c(lr, eR)) else list(c(eL, eR))
    G <- lapply(pcs, function(p) { e <- seq(p[1], p[2], length.out = N); f <- exp(h(e) - hm); list(e = e, c = c(0, cumsum((f[-1] + f[-N]) / 2 * diff(e)))) })
    tot <- G[[1]]$c[N] + if (length(G) == 2L) G[[2]]$c[N] else 0
    E <- G[[1]]$e; C <- G[[1]]$c
    if (length(G) == 2L) { E <- c(E, G[[2]]$e[-1]); C <- c(C, G[[1]]$c[N] + G[[2]]$c[-1]) }
    m1 <- sum(vapply(pcs, function(p) { e <- seq(p[1], p[2], length.out = N); f <- exp(h(e) + e - hm); sum((f[-1] + f[-N]) / 2 * diff(e)) }, 0))
    list(F = function(x) approx(E, C / tot, xout = log(x), yleft = 0, yright = 1)$y,
         below = if (length(G) == 2L) G[[1]]$c[N] / tot else as.numeric(eR <= lr), lmass = log(tot) + hm, mean = m1 / tot) }
  aS <- rp_ramp(4); aP <- rp_ramp(1000); rP <- rp_knee(1000, 2L, 1e-4)
  cases_b <- list(
    list(lab = "n=4 ramp-free",          m = 3, an = aS, al = 1, rho = 3, x0 = 0.003),
    list(lab = "n=4 both",               m = 3, an = aS, al = 1, rho = 3, x0 = 3),
    list(lab = "n=4 ramp",               m = 3, an = aS, al = 1, rho = 3, x0 = 12),
    list(lab = "n=4 deep ramp",          m = 3, an = aS, al = 1, rho = 3, x0 = 40),
    list(lab = "n=4 alpha 2.5 both",     m = 3, an = aS, al = 2.5, rho = 3, x0 = 3),
    list(lab = "n=1000 ramp-free",       m = 997, an = aP, al = 1, rho = rP, x0 = 300),
    list(lab = "n=1000 k+ mode at knee", m = 997, an = aP, al = 1, rho = rP, x0 = 996),
    list(lab = "n=1000 both",            m = 997, an = aP, al = 1, rho = rP, x0 = 3000),
    list(lab = "n=1000 k- mode at knee", m = 997, an = aP, al = 1, rho = rP, x0 = 8905),
    list(lab = "n=1000 deep ramp",       m = 997, an = aP, al = 1, rho = rP, x0 = 20000),
    list(lab = "scalar m=alpha=1",       m = 1, an = aS, al = 1, rho = 3, x0 = 0.5, N = 10000L),
    list(lab = "scalar m=alpha=1 ramp",  m = 1, an = aS, al = 1, rho = 3, x0 = 5, N = 10000L),
    list(lab = "scalar m=1 alpha=2.5",   m = 1, an = aS, al = 2.5, rho = 3, x0 = 2, N = 10000L),
    list(lab = "U=0 m=1 alpha=2.5",      m = 1, an = aS, al = 2.5, rho = 3, x0 = 0))
  for (cs in cases_b) {
    U <- cs$x0 / cs$rho; qd <- quad(cs$m, U, cs$rho, cs$an, cs$al); N <- cs$N %||% 100000L
    if (U > 0) { lI <- rp_log_I(cs$m, U, cs$rho, cs$an, cs$al); wc <- plogis(lI[[1]] - lI[[2]])
                 ww <- plogis(lI[[1]] - lI[[2]] + (cs$an + cs$al) * log(cs$rho)) } else { wc <- (cs$al - cs$m) / (cs$al - cs$m + cs$m + cs$an); ww <- wc }
    mgb <- if (U > 0 && cs$m > cs$al) marg(U, cs$m, cs$rho, cs$an, cs$al) else NULL   # the test's own closed form, used in (c) and (d)
    wt <- if (is.null(mgb)) wc else mgb$w1
    cat(sprintf("   (b) %-23s x0 = U rho = %-6g | weight below rho: closed form %.6g, quadrature %.6g, test form %.6g | rho-free weight %.4g%s\n",
                cs$lab, cs$x0, wc, qd$below, wt, ww,
                if (is.null(mgb)) "" else sprintf(" | log mass %.8g vs quadrature %.8g | E lambda %.8g vs %.8g", mgb$l, qd$lmass, mgb$e, qd$mean)))
    stopifnot(abs(wc - qd$below) < 1e-6, abs(wt - wc) < 1e-9)
    if (!is.null(mgb)) stopifnot(abs(mgb$l - qd$lmass) < 1e-6, abs(mgb$e / qd$mean - 1) < 1e-6)
    vars <- if (U > 0 && cs$m > cs$al) c("correct", "WRONG weights", "WRONG k+ only") else "correct"
    for (variant in vars) {
      set.seed(152)
      wr <- switch(variant, correct = "none", `WRONG weights` = "weights", `WRONG k+ only` = "plus_only")
      x <- replicate(N, rp_lambda_draw(cs$m, U, cs$rho, cs$an, cs$al, wr))
      kp <- suppressWarnings(ks.test(x, qd$F))$p.value
      cat(sprintf("   (b)     %-14s | N %6d | share below rho %.4g | KS p = %.3g\n", variant, N, mean(x < cs$rho), kp))
      if (variant == "correct") stopifnot(all(is.finite(x) & x > 0), kp > 1e-3)
      else if (variant == "WRONG weights") { if (abs(ww - wc) > 0.02) stopifnot(kp < 1e-6) }
      else { if (wc > 0.02) stopifnot(kp < 1e-6); if (wc < 1e-5) stopifnot(kp > 1e-3) } } }

  # (c) (theta, lambda) Gibbs + ASIS, n = 4, k = 0, fixed (z, sigma), alpha = 2.75
  set.seed(153); nn <- 4; ord <- 0L; mm <- nn - 1; an <- rp_ramp(nn); al <- 2.75; sg <- 0.5; tt <- 0.3; cst <- ald_const(tt)
  yy <- cumsum(rnorm(nn, 0, 0.3)); zz <- rexp(nn, 1 / sg); a <- 1 / (cst$t2 * sg * zz); r <- yy - cst$psi * zz
  Nis <- 4e6; set.seed(154)
  G <- matrix(rnorm(Nis * nn), Nis, nn) * rep(1 / sqrt(a), each = Nis) + rep(r, each = Nis); SDg <- rowSums(abs(G[, -1] - G[, -nn]))
  lw0 <- -(mm - al) * log(SDg); w0 <- exp(lw0 - max(lw0)); w0 <- w0 / sum(w0); rm(lw0)     # Pareto-only prior: lambda | U ~ Gamma(m - alpha, U)
  rho_q <- uniroot(function(l) sum(w0 * pgamma(l, mm - al, SDg)) - 0.75, c(1e-8, 1e6), tol = 1e-10)$root; rm(w0)
  P1 <- asis_projector(nn, ord + 1L, ord); M2 <- 80000L
  for (rg in list(list(lab = "ramp", rho = rho_q), list(lab = "free", rho = 1e-3 * rho_q))) {
    mg <- marg(SDg, mm, rg$rho, an, al); ref <- is_ref(G, mg$l); lam_ex <- wmean(ref$w, mg$e); bel_ex <- wmean(ref$w, mg$w1)
    cat(sprintf("   (c) %-4s knee rho = %.4g (rho-free weight factor exp(%.1f)) | reference E lambda %.4f (se %.4f), P(lambda < rho) %.4f (se %.4f), IS ESS %.0f\n",
                rg$lab, rg$rho, (an + al) * log(rg$rho), lam_ex[1], lam_ex[2], bel_ex[1], bel_ex[2], ref$ess))
    for (variant in c("block only", "ASIS only", "block + ASIS", "WRONG weights", "WRONG k+ only", "WRONG ASIS no Jacobian")) {
      set.seed(155); th <- r; lam <- rg$rho; S <- matrix(NA, M2, nn); L <- numeric(M2)
      use_blk <- !(variant %in% c("ASIS only", "WRONG ASIS no Jacobian")); use_asis <- !(variant %in% c("block only", "WRONG weights", "WRONG k+ only"))
      bw <- switch(variant, `WRONG weights` = "weights", `WRONG k+ only` = "plus_only", "none")
      lp <- rp_lprior_eta(rg$rho, an, al, jac = variant != "WRONG ASIS no Jacobian")
      for (i in seq_len(M2)) {
        th <- pmala_step(th, yy, zz, lam, sg, 1.0, cst, ord, "curv", 0, iters = 300L, kappa = 3)$theta
        if (use_blk) lam <- rp_lambda_draw(mm, sum(abs(diff(th))), rg$rho, an, al, bw)
        if (use_asis) { as_ <- asis_step(th, lam, a, r, 0, 0, P1, ord, lprior = lp); lam <- as_$lambda; th <- as_$theta }
        S[i, ] <- th; L[i] <- lam }
      keep <- -(1:5000); L1 <- L[keep]
      z <- c(zsf(S[keep, ], ref), lam = zsc(L1, lam_ex), below = zsb(as.numeric(L1 < rg$rho), bel_ex))
      cat(sprintf("   (c) %-4s %-22s | max |mean z| %.2f | max |sd z| %.2f | E lambda %.4f vs %.4f (z %.2f) | P(lambda < rho) %.4f vs %.4f (z %.2f)\n",
                  rg$lab, variant, z[1], z[2], mean(L1), lam_ex[1], z[3], mean(L1 < rg$rho), bel_ex[1], z[4]))
      if (!startsWith(variant, "WRONG")) stopifnot(max(z) < 4)
      else if (rg$lab == "ramp" && (variant != "WRONG weights" || abs((an + al) * log(rg$rho)) > 2)) stopifnot(max(z) > 8) } }
  rm(G, SDg, mg)

  # (d) the sampler, hyper = "rp", sigma fixed at sigma0, rp_alpha = 2.75, cap fix on, delta frozen
  set.seed(156); nn <- 4; ord <- 0L; mm <- nn - 1; tt <- 0.3; sg0 <- 0.4; al <- 2.75; an <- rp_ramp(nn); yy <- cumsum(rnorm(nn, 0, 0.5))
  Nis <- 4e6; nu <- 3; Sig <- 0.49 * diag(nn) + 1; Rs <- chol(Sig); Si <- chol2inv(Rs); set.seed(157)
  Tn <- (matrix(rnorm(Nis * nn), Nis, nn) %*% Rs) / sqrt(rchisq(Nis, nu) / nu); G <- rep(yy, each = Nis) + Tn
  lq <- -((nu + nn) / 2) * log1p(rowSums((Tn %*% Si) * Tn) / nu); rm(Tn)
  ll <- -rowSums(rho_tau(rep(yy, each = Nis) - G, tt)) / sg0; U <- rowSums(abs(G[, -1] - G[, -nn]))
  lw0 <- ll - (mm - al) * log(U) - lq; w0 <- exp(lw0 - max(lw0)); w0 <- w0 / sum(w0); rm(lw0)
  rho_q <- uniroot(function(l) sum(w0 * pgamma(l, mm - al, U)) - 0.75, c(1e-8, 1e6), tol = 1e-10)$root; rm(w0)
  for (cs in list(list(lab = "ramp", rho = rho_q, wrong = "none", asis = TRUE), list(lab = "free", rho = 1e-3 * rho_q, wrong = "none", asis = TRUE),
                  list(lab = "ramp", rho = rho_q, wrong = "none", asis = FALSE),
                  list(lab = "ramp", rho = rho_q, wrong = "weights", asis = FALSE), list(lab = "ramp", rho = rho_q, wrong = "plus_only", asis = FALSE),
                  list(lab = "ramp", rho = rho_q, wrong = "asis_jac", asis = TRUE))) {
    kap <- cs$rho / (2 * nn^(ord + 0.5)); mg <- marg(U, mm, cs$rho, an, al)
    ref <- is_ref(G, ll + mg$l - lq); lam_ex <- wmean(ref$w, mg$e); bel_ex <- wmean(ref$w, mg$w1); rm(mg)
    set.seed(158); Mg <- 200000L
    fit <- gibbs_pmala_aug(yy, tt, ord, 1, 1, 0.1, 0.1, Mg, 5000L, delta_init, NULL, adapt_target, adapt_gain, adapt_kappa, delta_bounds, tf_control,
                           metric = "curv", iters = 300L, init = "y", warm = 0L, prior_scale = "none", kappa = 3, asis = cs$asis, asis_q = "poly",
                           adapt = FALSE, adapt_all = FALSE, verbose = FALSE, metric_sqrt = TRUE, line_q = 3L, hyper = "rp", floor_kappa = kap,
                           rp_alpha = al, sigma_fixed = sg0, test_rp_wrong = cs$wrong)
    stopifnot(fit$hyper == "rp", isTRUE(all.equal(fit$rp$rho, cs$rho)), isTRUE(all.equal(fit$rp$ell, cs$rho / 2)), isTRUE(all.equal(fit$rp$a_n, an)),
              fit$rp$alpha == al, all(fit$sigma == sg0), sum(fit$sigma_guard) == 0L, fit$lambda_hold_until == 0L)
    post <- 5001:Mg; Lg <- fit$lambda[post]
    z <- c(zsf(fit$theta, ref), lam = zsc(Lg, lam_ex), below = zsb(as.numeric(Lg < cs$rho), bel_ex))
    cat(sprintf("   (d) sampler hyper = \"rp\", n = 4, %-4s rho = %.4g (rho-free factor exp(%.1f)), ASIS %-5s: %-10s | IS ESS %.0f | acc %.2f | max |mean z| %.2f | max |sd z| %.2f | E lambda %.4f vs %.4f (z %.2f) | P(lambda < rho) %.4f vs %.4f (z %.2f)\n",
                cs$lab, cs$rho, (an + al) * log(cs$rho), cs$asis, if (cs$wrong == "none") "correct" else paste("WRONG", cs$wrong), ref$ess, fit$acc_post,
                z[1], z[2], mean(Lg), lam_ex[1], z[3], mean(Lg < cs$rho), bel_ex[1], z[4]))
    if (cs$wrong == "none") stopifnot(max(z) < 4)
    else if (cs$wrong == "plus_only" || (cs$wrong == "weights" && abs((an + al) * log(cs$rho)) > 2)) stopifnot(max(z) > 8) }
  rm(G, U, ll, lq)
  # guards: M2 and learned sigma are refused under "rp"; U = 0 with m >= alpha stops
  e0 <- try(rp_lambda_draw(3, 0, 1, 5, 1), silent = TRUE)
  e1 <- try(gibbs_pmala_aug(yy, tt, ord, 1, 1, 0.1, 0.1, 10L, 5L, delta_init, NULL, adapt_target, adapt_gain, adapt_kappa, delta_bounds,
                            tf_control, init = "y", prior_scale = "none", verbose = FALSE, hyper = "rp", rough = "m2", sigma_fixed = sg0), silent = TRUE)
  e2 <- try(gibbs_pmala_aug(yy, tt, ord, 1, 1, 0.1, 0.1, 10L, 5L, delta_init, NULL, adapt_target, adapt_gain, adapt_kappa, delta_bounds,
                            tf_control, init = "y", prior_scale = "none", verbose = FALSE, hyper = "rp"), silent = TRUE)
  stopifnot(inherits(e0, "try-error"), grepl("improper", e0), inherits(e1, "try-error"), grepl("m2", e1, fixed = TRUE),
            inherits(e2, "try-error"), grepl("sigma_fixed", e2, fixed = TRUE))
  cat("   guards: U = 0 with m >= alpha stops; rough = \"m2\" and sigma learned are refused under hyper = \"rp\"\n")
  cat("test 15 passed\n")
}

# ---- Main --------------------------------------------------------------------
args <- commandArgs(trailingOnly = TRUE)
if (length(args) && args[1] == "test") { load_prox_cpp(cpp_src); run_tests(); quit(save = "no") }

load_prox_cpp(cpp_src)
dat <- simulate_data(seed, n, tau, baseline_id, noise_id)
set.seed(seed + 1000)
fit <- gibbs_pmala_aug(dat$y, tau, order, a0, b0, a_sigma, b_sigma,
                       gibbs_iter, gibbs_burn, delta_init, lambda_init,
                       adapt_target, adapt_gain, adapt_kappa, delta_bounds, tf_control,
                       metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter,
                       mh = mh_correct, adapt = adapt_delta, init = theta_init, warm = warm_sweeps, gamma_warm = gamma_warm,
                       K = K_theta, asis = asis_lambda, tol = admm_tol,
                       prior_scale = prior_scale, cmap = FALSE, kappa = kappa_metric, adapt_all = adapt_all, asis_q = asis_q, block = block_theta, block_mode = block_mode,
                       hyper = hyper_lambda, h_alpha = hyper_alpha, h_beta = hyper_beta, b_init = b_init, null_gibbs = null_gibbs,
                       p4v = p4_v, p4kappa = p4_kappa, p4beta = p4_beta)

est  <- colMeans(fit$theta)
lo   <- apply(fit$theta, 2, quantile, 0.025); hi <- apply(fit$theta, 2, quantile, 0.975)
post <- (gibbs_burn + 1):gibbs_iter
res <- data.frame(
  baseline = baseline_id, noise = noise_id, tau = tau, n = n, seed = seed, metric = metric, kappa = kappa_metric, prior_scale = prior_scale, a0 = a0, b0 = b0,
  hyper_lambda = hyper_lambda, hyper_alpha = hyper_alpha, hyper_beta = hyper_beta, null_gibbs = null_gibbs,
  p4_v = p4_v, p4_kappa = p4_kappa, p4_floor = fit$p4_floor %||% NA, p4_beta = fit$p4_beta %||% NA, lambda_acc = fit$lambda_acc %||% NA,
  theta_init = theta_init, warm_sweeps = warm_sweeps, admm_iter = admm_iter,
  mh_correct = mh_correct, adapt_delta = adapt_delta,
  mse = mean((est - dat$truth)^2), mad = mean(abs(est - dat$truth)),
  mciw = mean(hi - lo), coverage = mean(dat$truth >= lo & dat$truth <= hi),
  acc_post = fit$acc_post, delta_final = fit$delta_final,
  lambda_mean = mean(fit$lambda[post]), lambda_median = median(fit$lambda[post]), b_median = median(fit$b[post]), sigma_mean = mean(fit$sigma[post]),
  seconds = fit$seconds)
print(t(res))
dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)
write.csv(res, file.path(out_dir, "pmala_aug_pilot.csv"), row.names = FALSE)

png(file.path(out_dir, "pmala_aug_fit.png"), width = 1400, height = 700, res = 130)
plot(dat$x, dat$y, pch = 16, cex = 0.4, col = "grey70", xlab = "index", ylab = "y",
     main = sprintf("Augmented P-MALA, metric %s, b0 = %g | %s | %s | tau = %.2f | MSE = %.5f | cov = %.3f",
                    metric, b0, baseline_id, noise_id, tau, res$mse, res$coverage))
polygon(c(dat$x, rev(dat$x)), c(lo, rev(hi)), col = adjustcolor("firebrick", 0.2), border = NA)
lines(dat$x, dat$truth, lwd = 2); lines(dat$x, est, col = "firebrick", lwd = 2, lty = 2)
dev.off()

png(file.path(out_dir, "pmala_aug_traces.png"), width = 1400, height = 900, res = 130)
par(mfrow = c(2, 2))
plot(fit$lambda, type = "l", main = "lambda", xlab = "sweep"); abline(v = gibbs_burn, lty = 3)
plot(fit$sigma,  type = "l", main = "sigma",  xlab = "sweep"); abline(v = gibbs_burn, lty = 3)
plot(fit$delta,  type = "l", log = "y", main = "delta (adapted in burn-in)", xlab = "sweep"); abline(v = gibbs_burn, lty = 3)
plot(fit$theta[, n %/% 2], type = "l", main = sprintf("theta[%d] (post burn-in)", n %/% 2), xlab = "kept sweep")
dev.off()
