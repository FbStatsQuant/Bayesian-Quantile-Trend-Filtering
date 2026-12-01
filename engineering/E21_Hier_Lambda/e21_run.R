# E-21 runner: one fit of the individual sampler (branch e21-hier-lambda) on a Tier-1 design.
# Usage: Rscript e21_run.R CODE_DIR OUT_DIR TASK_INDEX [GRID] [SWEEPS BURN]
#   GRID = "cost" (step 2: 3 truths x 3 arms x n in {1000, 4000}, seed 1) | "tier1" (step 3, after HQ approval)
# Data: x_i = i/n, y_i = theta*(x_i) + ALD(0, sigma*, tau) noise (theta* is the tau-quantile); sigma learned under IG(0.1, 0.1); k = 2.
e21_arms <- list(
  fixed    = list(hyper = "fixed",      a0 = 1, b0 = 1e-3, h_alpha = NA, h_beta = NA),    # current Gamma(1, 1e-3)
  hier_def = list(hyper = "gamma_rate", a0 = 1, b0 = 1e-3, h_alpha = 1,  h_beta = 1000),  # Theory default (1, 1, 1000), E b = 1e-3
  hier_alt = list(hyper = "gamma_rate", a0 = 1, b0 = 1e-3, h_alpha = 1,  h_beta = 1))     # Theory alternative (1, 1, 1)
e21_truths <- list(
  zero  = function(x) 0 * x,                      # (v)
  kink2 = function(x) pmax(x - 0.5, 0)^2,         # (ii)
  sine  = function(x) sin(2 * pi * x))            # (i)
sigma_star <- 0.1                                 # ALD scale (noise sd 2*sqrt(2)*0.1 = 0.28 at tau = 0.5)

e21_tasks <- function(grid = "cost") {
  t <- switch(grid,
    cost  = expand.grid(arm = names(e21_arms), truth = names(e21_truths), n = c(1000L, 4000L), seed = 1L, tau = 0.5,
                        KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE),
    tier1 = expand.grid(arm = names(e21_arms), truth = names(e21_truths), n = c(500L, 1000L, 2000L, 4000L), seed = 1:20, tau = 0.5,
                        KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE),
    stop("unknown grid ", grid))
  t$index <- seq_len(nrow(t)) - 1L
  t$id <- sprintf("%s_%s_n%04d_t%02d_s%03d", t$truth, t$arm, t$n, round(100 * t$tau), t$seed)
  t
}

e21_make_data <- function(truth, n, seed, tau, sigma = sigma_star) {
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  set.seed(100000L + 1000L * match(truth, names(e21_truths)) + seed + 7L * n)  # same data across arms (paired)
  x <- seq_len(n) / n; th <- e21_truths[[truth]](x)
  u <- sigma * (rexp(n) / tau - rexp(n) / (1 - tau))                            # ALD(0, sigma, tau): P(u < 0) = tau
  list(x = x, y = th + u, truth = th)
}

e21_load_sampler <- function(code) {
  dir <- file.path(code, "method", "individual")
  lines <- readLines(file.path(dir, "Individual_Sampler_PMALA_Augmented.R")); main_at <- grep("^# ---- Main", lines)
  stopifnot(length(main_at) == 1L)
  old <- setwd(dir); on.exit(setwd(old), add = TRUE)
  eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
  options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir()))
  load_prox_cpp(file.path(dir, "prox_admm_metric.cpp"))
}

e21_fit <- function(task, sweeps = 30000L, burn = 10000L) {
  arm <- e21_arms[[task$arm]]; dat <- e21_make_data(task$truth, task$n, task$seed, task$tau)
  RNGkind("Mersenne-Twister", "Inversion", "Rejection"); set.seed(20001L + task$seed + 13L * task$n)   # same chain seed across arms
  fit <- gibbs_pmala_aug(
    dat$y, task$tau, order = 2L, a0 = arm$a0, b0 = arm$b0, a_sigma = 0.1, b_sigma = 0.1,
    gibbs_iter = sweeps, gibbs_burn = burn, delta_init = delta_init, lambda_init = lambda_init,
    adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa, delta_bounds = delta_bounds,
    control = tf_control, metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter,
    mh = mh_correct, adapt = adapt_delta, init = theta_init, warm = 200L, gamma_warm = gamma_warm,
    prior_scale = prior_scale, cmap = FALSE, kappa = kappa_metric, adapt_all = TRUE, K = K_theta, asis = TRUE,
    tol = admm_tol, asis_q = "fixed", block = 0L, block_mode = block_mode, verbose = FALSE,
    hyper = arm$hyper, h_alpha = if (is.na(arm$h_alpha)) 1 else arm$h_alpha, h_beta = if (is.na(arm$h_beta)) 1000 else arm$h_beta)
  post <- seq.int(burn + 1L, sweeps); th <- fit$theta
  est <- colMeans(th); q <- apply(th, 2L, quantile, probs = c(0.025, 0.975)); lo <- q[1, ]; hi <- q[2, ]
  d2_draw <- rowMeans((th - rep(dat$truth, each = nrow(th)))^2)              # Delta^2_n(theta - theta*) per kept draw
  ess <- function(v) as.numeric(coda::effectiveSize(v))
  cols <- unique(round(seq(1, task$n, length.out = 50)))
  th_ess <- vapply(cols, function(j) ess(th[, j]), 0)
  s_post <- fit$sigma[post]; sq <- quantile(s_post, c(0.025, 0.5, 0.975))
  guard_burn <- sum(fit$sigma_guard[seq_len(burn)]); guard_post <- sum(fit$sigma_guard[post])
  thin <- seq.int(1L, sweeps, by = 10L)
  list(task = task, arm = arm, sigma_star = sigma_star, sweeps = sweeps, burn = burn,
       d2_postmean = mean((est - dat$truth)^2), d2_post_expected = mean(d2_draw), d2_ess = ess(d2_draw),
       coverage = mean(dat$truth >= lo & dat$truth <= hi), band_width = mean(hi - lo),
       lambda_median = median(fit$lambda[post]), lambda_q = quantile(fit$lambda[post], c(0.025, 0.975)),
       b_median = median(fit$b[post]), b_q = quantile(fit$b[post], c(0.025, 0.975)),
       sigma_median = sq[[2]], sigma_ci = sq[c(1, 3)], sigma_covered = sq[[1]] <= sigma_star && sigma_star <= sq[[3]],
       lambda_ess = ess(fit$lambda[post]), b_ess = if (arm$hyper == "fixed") NA_real_ else ess(fit$b[post]), sigma_ess = ess(s_post),
       theta_ess_min = min(th_ess), theta_ess_median = median(th_ess),
       acc_post = fit$acc_post, guard_burn = guard_burn, guard_post = guard_post,
       n_ipm_fallback = fit$n_ipm_fallback, seconds = fit$seconds,
       est = est, lo = lo, hi = hi, truth = dat$truth, y_sha = digest_sha(dat$y),
       trace = list(sweep = thin, lambda = fit$lambda[thin], b = fit$b[thin], sigma = fit$sigma[thin], acc = fit$acc[thin], delta = fit$delta[thin]),
       acc_last5k = mean(fit$acc[seq.int(sweeps - min(5000L, sweeps - burn) + 1L, sweeps)]), delta_final = fit$delta_final)
}
digest_sha <- function(v) { f <- tempfile(); on.exit(unlink(f)); writeBin(as.numeric(v), f); unname(tools::md5sum(f)) }   # md5 of the y bytes

if (sys.nframe() == 0L) {
  a <- commandArgs(TRUE); code <- normalizePath(a[1]); out <- a[2]; idx <- as.integer(a[3]); grid <- if (length(a) >= 4) a[4] else "cost"
  sweeps <- if (length(a) >= 6) as.integer(a[5]) else 30000L; burn <- if (length(a) >= 6) as.integer(a[6]) else 10000L
  tasks <- e21_tasks(grid); task <- tasks[tasks$index == idx, ]; stopifnot(nrow(task) == 1L)
  dir.create(out, showWarnings = FALSE, recursive = TRUE)
  e21_load_sampler(code)
  t0 <- Sys.time(); r <- e21_fit(task, sweeps, burn); r$wall_seconds <- as.numeric(difftime(Sys.time(), t0, units = "secs"))
  r$host <- Sys.info()[["nodename"]]
  f <- file.path(out, paste0(task$id, ".rds")); tmp <- paste0(f, ".tmp"); saveRDS(r, tmp); stopifnot(file.rename(tmp, f))
  cat(sprintf("%s | %.0f s | acc %.3f | d2 %.2e | lam_med %.3g | b_med %.3g | sigma %.4f [%.4f, %.4f] vs %.2f | ESS lam %.0f sig %.0f th_min %.0f\n",
              task$id, r$seconds, r$acc_post, r$d2_postmean, r$lambda_median, r$b_median, r$sigma_median, r$sigma_ci[1], r$sigma_ci[2],
              sigma_star, r$lambda_ess, r$sigma_ess, r$theta_ess_min))
}
