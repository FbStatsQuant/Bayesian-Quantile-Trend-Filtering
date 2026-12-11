# E-T21 shared harness (E31, 12-04): the prior table. One entry per prior; each returns the extra gibbs_pmala_aug arguments for a cell.
# Ruled defaults (T21 R1 H3 / R2): raw lambda (prior_scale "none"), kappa = 1e-4, ell_n = kappa n^(r - 1/2), r = order + 1 = 3.
# Leads own their priors' entries (Lead A: G-family P1, P2, P5; Lead B: P3, P4, P6); changes go through the ED head's review.
# sigma: the hard-floor priors (G, P1-P4) are covered by Theorem I / cor:A1L with sigma learned; the soft-floor priors (P5, P6) have
# theory at FIXED sigma only (Theorem II), so their default sigma_mode is "fixed". A manifest row may override sigma_mode for any prior
# (e.g. all priors at fixed sigma for a like-for-like comparison).
KAPPA <- 1e-3   # E41 (Felipe 12-10, P16): kappa 1e-3; copy of engineering/E_T21_Harness/harness_priors.R with ONLY this line changed
ell_n <- function(n, order = 2L) KAPPA * n^(order + 1 - 0.5)
harness_priors <- list(
  G  = list(lead = "A", sigma = "learned", rough = "none", args = function(n, order) list(hyper = "fixed", a0 = 1, b0 = 1e-3)),
  # G5: the paper's comparator rate on S (Gamma(1, 5e-4)); SELECTION_SPEC: the comparator is G5 on S and G on VS; G on S = "G3" (secondary)
  G5 = list(lead = "A", sigma = "learned", rough = "none", args = function(n, order) list(hyper = "fixed", a0 = 1, b0 = 5e-4)),
  P1 = list(lead = "A", sigma = "learned", rough = "none", args = function(n, order) list(hyper = "p1", a0 = 1, b0 = 1e-3, floor_kappa = KAPPA)),
  P2 = list(lead = "A", sigma = "learned", rough = "none", args = function(n, order) list(hyper = "p2", a0 = 1, b0 = 1, floor_kappa = KAPPA)),
  P5 = list(lead = "A", sigma = "fixed", rough = "m1",                                 # growing-shape Gamma, no truncation (R2 item 5)
            args = function(n, order) { an <- n * log(exp(1) * n); list(hyper = "fixed", a0 = an, b0 = an / (2 * ell_n(n, order))) },
            lambda_center = function(n, order) 2 * ell_n(n, order)),
  P3 = list(lead = "B", sigma = "learned", rough = "none",
            args = function(n, order) list(hyper = "p3", a0 = 1, b0 = 1e-3, h_alpha = 1, h_beta = 1000, floor_kappa = KAPPA)),
  P4 = list(lead = "B", sigma = "learned", rough = "none",
            args = function(n, order) list(hyper = "p4", p4v = 1, p4beta = 1, p4kappa = KAPPA, a0 = 1, b0 = 1e-3)),
  P6 = list(lead = "B", sigma = "fixed", rough = "m1",                                 # ramp-Pareto, knee 2 ell_n, alpha = 1 (R2 item 6, X4)
            args = function(n, order) list(hyper = "rp", rp_alpha = 1, floor_kappa = KAPPA, a0 = 1, b0 = 1e-3),
            lambda_center = function(n, order) 2 * ell_n(n, order)))
# Oracle fixed scale for the Gaussian designs (labelled ORACLE PILOT SETTING, not a product default): the design's mean check loss at the
# truth, sigma_or = mean_i E rho_tau(eps_i - q_tau(u_i)) = mean_i s(u_i) phi(z_tau), s(u) = (1 + u^2) / 4 (simulate_data, noise "Normal").
sigma_oracle <- function(n, tau) mean((1 + (seq_len(n) / n)^2) / 4) * dnorm(qnorm(tau))
# Dispersed lambda starts (R12, HQ 12-04): chain c starts at LAMBDA_MULT[c + 1] * ell_n, the same absolute value for every prior (the floored
# priors clamp to >= 1.01 ell_n in the sampler); spans under- and over-smoothing on both designs.
LAMBDA_MULT <- c(1.01, 10, 100, 1000, 3, 30, 300, 3000)
# Selection run (SELECTION_SPEC v1.1 section 5): per-chain theta quantile grid (for pooled bands by mixture-CDF inversion) and the band-
# validation seed, on which each chain also saves its theta draws thinned by THIN_VALIDATION.
QGRID <- c(seq(.0025, .05, by = .0025), .5, seq(.95, .9975, by = .0025))
VALIDATION_SEED <- 101L; THIN_VALIDATION <- 20L
# v1.3 (Sol): longer reference for the bias / stability check of the 1,000-per-chain reference, on validation-seed tasks with n <= 500 only
THIN_LONG_REF <- 5L; LONG_REF_MAX_N <- 500L
