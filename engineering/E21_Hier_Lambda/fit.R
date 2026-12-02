# E-21 prototype of the tuning-free entry point fit(X, y, tau, k) (branch e21-hier-lambda only; not main, not the paper sampler).
# Felipe's DONE_CRITERIA (f11880e, addenda 7a0b0e0, 781a3ae, 2e1066b): the user gives X, y, tau and optionally k; everything else is fixed here.
# Prior: Effective P4 (Theory A2e, provisional): psi = lambda sigma, K = n psi^(-1/r) ~ Exp(beta_n) on psi >= 1e-6 n^(r-1/2),
# beta_n = max(1, log log max(3, n)); sigma ~ IG(0.1, 0.1) on the internally rescaled response. Settings: FIT_DESIGN.md section 3.
# Requires the branch sampler loaded (e21_load_sampler in e21_run.R).

FIT_SETTINGS <- list(
  k_default = 2L, sweeps = 30000L, burn = 10000L, chains = 2L, max_doublings = 2L, rhat_max = 1.05, ess_min = 400, n_draws = 1000L,
  n_monitor = 50L, seed = 20261201L,
  # sampler (FIT_DESIGN.md section 3; algorithmic unless noted)
  a_sigma = 0.1, b_sigma = 0.1,                    # theorem (A2e)
  delta_init = 0.2, adapt_target = 0.5, adapt_gain = 1.0, adapt_kappa = 0.6, delta_bounds = c(1e-8, 100),
  metric = "curv", kappa_metric = 3, admm_iter = 150L, warm = 200L, gamma_warm = 1e4, asis_q = "fixed",
  metric_sqrt = TRUE, line_q = 40L)                # E-21 cap fix (12-02): uncapped square-root metric + collapsed exact line draws along the
                                                   # 40 smoothest directions (null(D) first); replaces the null-space Gibbs draw

# Fixed internal rescaling (Felipe 2e1066b): centre at median(y), scale by a robust noise scale MAD(diff(y)) / sqrt(2) (first differences remove
# the trend to first order; MAD resists outliers), falling back to MAD(y), then sd(y). Centring is exact (the prior is flat on polynomials of
# degree <= k); scaling makes the IG(0.1, 0.1) sigma prior independent of the units of y. psi is unit-free and needs no rescaling.
fit_scale <- function(y) {
  s <- stats::mad(diff(y)) / sqrt(2)
  if (!(is.finite(s) && s > 0)) s <- stats::mad(y)
  if (!(is.finite(s) && s > 0)) s <- stats::sd(y)
  if (!(is.finite(s) && s > 0)) stop("y is constant: there is no trend to fit")
  list(center = stats::median(y), scale = s)
}

fit <- function(X, y, tau, k = FIT_SETTINGS$k_default) fit_core(X, y, tau, k, rescale = TRUE)

# rescale = FALSE exists only for the units diagnostic (HQ 2e1066b); it is not reachable from fit().
fit_core <- function(X, y, tau, k, rescale = TRUE) {
  S <- FIT_SETTINGS; msg <- character()
  stopifnot(length(X) == length(y), is.numeric(tau), length(tau) == 1L, tau > 0, tau < 1, k %in% 0:3)
  ok <- is.finite(X) & is.finite(y)
  if (any(!ok)) msg <- c(msg, sprintf("%d observation(s) with missing or infinite values were dropped.", sum(!ok)))
  X <- X[ok]; y <- y[ok]; o <- order(X); X <- X[o]; y <- y[o]; n <- length(y)
  if (n < 4L * (k + 1L)) stop(sprintf("too few observations (%d) for a trend of order %d", n, k))
  if (anyDuplicated(X)) stop("repeated X values are not supported yet (open item for Theory)")
  dx <- diff(X); if (max(abs(dx - mean(dx))) > 1e-6 * mean(dx))
    stop("X must be equally spaced (this version supports equally spaced designs only)")   # Felipe 12-02: even spacing only
  sc <- if (rescale) fit_scale(y) else list(center = 0, scale = 1)
  ys <- signif((y - sc$center) / sc$scale, 10)   # 10 significant digits: y and c*y then give the identical internal data (not just equal up to
                                                 # round-off), so the whole fit is exactly scale-equivariant; far below any real data precision
  run <- function(ch, iter, burn, init = "data", warm = S$warm, delta0 = S$delta_init) {
    set.seed(S$seed + 1000L * ch + iter)
    gibbs_pmala_aug(ys, tau, k, 1, 1e-3, S$a_sigma, S$b_sigma, iter, burn, delta0, NULL, S$adapt_target, S$adapt_gain, S$adapt_kappa,
                    S$delta_bounds, tf_control, metric = S$metric, c_fixed = 1e4, rho = NULL, iters = S$admm_iter, mh = TRUE, adapt = TRUE,
                    init = init, warm = warm, gamma_warm = S$gamma_warm, prior_scale = "sigma", cmap = FALSE, kappa = S$kappa_metric,
                    adapt_all = TRUE, K = 1L, asis = TRUE, tol = 0, asis_q = S$asis_q, block = 0L, verbose = FALSE,
                    hyper = "p4eff", null_gibbs = FALSE, metric_sqrt = S$metric_sqrt, line_q = min(S$line_q, n))
  }
  par_lapply <- function(X, f) if (.Platform$OS.type == "unix" && S$chains > 1L) parallel::mclapply(X, f, mc.cores = S$chains) else lapply(X, f)
  fits <- par_lapply(seq_len(S$chains), function(ch) run(ch, S$sweeps, S$burn))
  keep <- lapply(fits, function(f) list(theta = f$theta, psi = f$lambda[(S$burn + 1):S$sweeps], sigma = f$sigma[(S$burn + 1):S$sweeps],
                                         SD = f$SD[(S$burn + 1):S$sweeps], delta = f$delta_final, final = f$final))
  mon <- unique(round(seq(1, n, length.out = S$n_monitor)))
  diag <- function(keep) {
    pooled <- colMeans(do.call(rbind, lapply(keep, `[[`, "theta")))
    fun <- list(log_psi = lapply(keep, function(k) log(k$psi)), log_sigma = lapply(keep, function(k) log(k$sigma)),
                SD = lapply(keep, `[[`, "SD"), spread = lapply(keep, function(k) rowMeans((k$theta - rep(pooled, each = nrow(k$theta)))^2)))
    for (j in mon) fun[[paste0("theta_", j)]] <- lapply(keep, function(k) k$theta[, j])
    arr <- function(l) do.call(cbind, l)
    rh <- vapply(fun, function(l) posterior::rhat(arr(l)), 0); es <- vapply(fun, function(l) posterior::ess_bulk(arr(l)), 0)
    curve <- c("spread", grep("^theta_", names(fun), value = TRUE))
    list(rhat = rh, ess = es, pass = all(rh < S$rhat_max) && all(es[curve] >= S$ess_min))
  }
  d <- diag(keep); dbl <- 0L
  while (!d$pass && dbl < S$max_doublings) {                      # extend every chain by its current kept length, continuing its state
    dbl <- dbl + 1L; more <- nrow(keep[[1]]$theta)
    ext <- par_lapply(seq_len(S$chains), function(ch) {
      st <- keep[[ch]]$final; run(ch, more, 0L, init = list(theta = st$theta, sigma = st$sigma, lambda = st$lambda, z = st$z), warm = 0L,
                                 delta0 = keep[[ch]]$delta) })
    keep <- lapply(seq_len(S$chains), function(ch) { e <- ext[[ch]]; k0 <- keep[[ch]]
      list(theta = rbind(k0$theta, e$theta), psi = c(k0$psi, e$lambda), sigma = c(k0$sigma, e$sigma), SD = c(k0$SD, e$SD),
           delta = e$delta_final, final = e$final) })
    d <- diag(keep)
  }
  if (!d$pass) msg <- c(msg, paste("The sampler did not fully converge; the curve is usable but the bands may be too narrow or too wide.",
                                   "Rerunning will not help; please report this case."))
  TH <- do.call(rbind, lapply(keep, `[[`, "theta")) * sc$scale + sc$center   # back to the units of y
  q <- apply(TH, 2L, stats::quantile, probs = c(0.025, 0.975))
  idx <- unique(round(seq(1, nrow(TH), length.out = S$n_draws)))
  list(x = X, curve = colMeans(TH), lower = q[1, ], upper = q[2, ], draws = TH[idx, , drop = FALSE],
       message = paste(msg, collapse = " "),
       settings = list(tau = tau, k = k, n = n, prior = "Effective P4 (Theory A2e)", center = sc$center, scale = sc$scale, rescale = rescale,
                       sweeps_per_chain = S$burn + nrow(keep[[1]]$theta), burn = S$burn, chains = S$chains, doublings = dbl,
                       rhat_max = max(d$rhat), ess_min_curve = min(d$ess[c("spread", grep("^theta_", names(d$ess), value = TRUE))]),
                       psi_median = stats::median(unlist(lapply(keep, `[[`, "psi"))),
                       sigma_median = stats::median(unlist(lapply(keep, `[[`, "sigma"))) * sc$scale, fixed = S))
}
