# E-21 runner: one fit of the individual sampler (branch e21-hier-lambda) on a Tier-1 design.
# Usage: Rscript e21_run.R CODE_DIR OUT_DIR TASK_INDEX [GRID] [SWEEPS BURN]
#   GRID = "cost" (step 2: 3 truths x 3 arms x n in {1000, 4000}, seed 1) | "diag" (zero truth, n = 1000, 3 arms: step-size directions)
#        | "tier1" | "tier1_c2_sub" | "tier1_c2_all" (step 3, after HQ approval; c2 = second chain, R-hat with chain 1)
# Data: x_i = i/n, y_i = theta*(x_i) + ALD(0, sigma*, tau) noise (theta* is the tau-quantile); sigma learned under IG(0.1, 0.1); k = 2.
e21_arms <- list(
  fixed    = list(hyper = "fixed",      a0 = 1, b0 = 1e-3, h_alpha = NA, h_beta = NA),    # current Gamma(1, 1e-3)
  hier_def = list(hyper = "gamma_rate", a0 = 1, b0 = 1e-3, h_alpha = 1,  h_beta = 1000),  # Theory default (1, 1, 1000), E b = 1e-3
  hier_alt = list(hyper = "gamma_rate", a0 = 1, b0 = 1e-3, h_alpha = 1,  h_beta = 1),     # Theory alternative (1, 1, 1)
  # P4 (Theory Cor A2L): pi(lambda) ∝ lambda^(-v/r-1) exp(-beta_n n lambda^(-1/r)) on lambda >= kappa n^(r-1/2), r = k+1, v = 1, beta_n = log n
  p4_km3 = list(hyper = "p4", a0 = 1, b0 = 1e-3, h_alpha = NA, h_beta = NA, p4v = 1, p4kappa = 1e-3),
  p4_km2 = list(hyper = "p4", a0 = 1, b0 = 1e-3, h_alpha = NA, h_beta = NA, p4v = 1, p4kappa = 1e-2),
  p4_km1 = list(hyper = "p4", a0 = 1, b0 = 1e-3, h_alpha = NA, h_beta = NA, p4v = 1, p4kappa = 1e-1),
  p4_k0  = list(hyper = "p4", a0 = 1, b0 = 1e-3, h_alpha = NA, h_beta = NA, p4v = 1, p4kappa = 1),
  # Effective P4 (Theory A2e, Felipe's shipped default): the P4 law on psi = lambda sigma (unit-free), K = n psi^(-1/r) ~ Exp(beta_n) on
  # psi >= 1e-6 n^(r-1/2), beta_n = max(1, log log max(3, n)); penalty psi / sigma; sigma ~ IG(0.1, 0.1)
  p4eff  = list(hyper = "p4eff", a0 = 1, b0 = 1e-3, h_alpha = NA, h_beta = NA, p4v = 1, p4kappa = 1e-6, prior_scale = "sigma"))
e21_truths <- list(
  zero  = function(x) 0 * x,                      # (v)
  kink2 = function(x) pmax(x - 0.5, 0)^2,         # (ii)
  sine  = function(x) sin(2 * pi * x),            # (i) = the paper's S
  VS    = function(x) 2 + sin(4 * x - 2) + 2 * exp(-30 * (4 * x - 2)^2))   # the paper's VS (simulate_data), x = i/n
sigma_star <- 0.1                                 # ALD scale (noise sd 2*sqrt(2)*0.1 = 0.28 at tau = 0.5)

e21_tasks <- function(grid = "cost") {
  a3 <- c("fixed", "hier_def", "hier_alt"); t3 <- c("zero", "kink2", "sine")                  # the pre-P4 arms and truths (grids below unchanged)
  t1 <- function(chain) expand.grid(arm = a3, truth = t3, n = c(500L, 1000L, 2000L, 4000L), seed = 1:20,
                                    tau = 0.5, chain = chain, KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE)
  t <- switch(grid,
    cost  = expand.grid(arm = a3, truth = t3, n = c(1000L, 4000L), seed = 1L, tau = 0.5, chain = 1L,
                        KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE),
    diag  = expand.grid(arm = a3, truth = "zero", n = 1000L, seed = 1L, tau = 0.5, chain = 1L,
                        KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE),          # HQ 12-01 (b): step-size direction diagnostic
    diag_ng = expand.grid(arm = a3, truth = "zero", n = 1000L, seed = 1L, tau = 0.5, chain = 1L, ng = TRUE,
                        KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE),          # HQ 12-01: same, Block 1c (null-space Gibbs) on
    quick = expand.grid(arm = c("fixed", "p4_km3", "p4_k0"), truth = c("sine", "VS"), n = 1000L, seed = 1L, tau = 0.5, chain = 1L, ng = TRUE,
                        noise = "normal", KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE),   # HQ 12-01 P4 quick look (paper S / VS, Normal noise)
    quick_eff = expand.grid(arm = "p4eff", truth = c("sine", "VS"), n = 1000L, seed = 1L, tau = 0.5, chain = 1L, ng = TRUE,
                        noise = "normal", KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE),   # same, Effective P4 (same data as quick)
    units = expand.grid(arm = c("fixed", "p4_km3", "p4eff"), truth = "VS", n = 1000L, seed = 1L, tau = 0.5, chain = 1L, ng = TRUE,
                        noise = "normal", yscale = 1000, KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE),   # HQ 12-01 units check: y -> 1000 y
    p4floor = expand.grid(arm = c("p4_km3", "p4_km2", "p4_km1", "p4_k0"), truth = c("zero", "sine"), n = 1000L, seed = 1L, tau = 0.5, chain = 1L,
                        ng = TRUE, KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE),           # HQ 12-01 P4 step 2: does the floor bind (ALD noise)
    # E-21 cap fix (12-02): uncapped square-root metric + collapsed line draws (q = 40), null-space Gibbs off (line basis contains null(D))
    nots_cf = rbind(
      expand.grid(arm = c("fixed", "p4eff"), truth = c("sine", "VS"), n = 1000L, seed = 1L, tau = 0.5, chain = 1L, ng = FALSE, cf = TRUE,
                  noise = "normal", KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE),       # Effective P4 quick look vs current Gamma
      expand.grid(arm = c("hier_def", "hier_alt"), truth = "zero", n = 1000L, seed = 1L, tau = 0.5, chain = 1L, ng = FALSE, cf = TRUE,
                  noise = "ald", KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE),          # hier-arm zero-truth check
      expand.grid(arm = "p4eff", truth = "VS", n = c(500L, 2000L), seed = 1L, tau = 0.5, chain = 1L, ng = FALSE, cf = TRUE,
                  noise = "normal", KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE)),      # pilot cost n = 500 / 2000 (n = 1000 above)
    tier1 = t1(1L),                                                                 # 720 fits, chain 1
    tier1_c2_sub = subset(t1(2L), n == 4000L | truth == "zero"),                    # HQ 12-01 (a): 2nd chain, n = 4000 and zero truth (360)
    tier1_c2_all = t1(2L),                                                          # 2nd chain everywhere (720)
    stop("unknown grid ", grid))
  rownames(t) <- NULL
  if (is.null(t$ng)) t$ng <- FALSE                                                  # Block 1c switch (sampler default off)
  if (is.null(t$cf)) t$cf <- FALSE                                                  # cap fix switches (metric_sqrt, line_q = 40)
  if (is.null(t$noise)) t$noise <- "ald"
  if (is.null(t$yscale)) t$yscale <- 1
  t$index <- seq_len(nrow(t)) - 1L
  t$id <- sprintf("%s_%s_n%04d_t%02d_s%03d_c%d", t$truth, t$arm, t$n, round(100 * t$tau), t$seed, t$chain)
  t$id[t$noise == "normal"] <- paste0(t$id[t$noise == "normal"], "_N")
  t$id[t$yscale != 1] <- paste0(t$id[t$yscale != 1], sprintf("_y%g", t$yscale[t$yscale != 1]))
  t$id[t$ng] <- paste0(t$id[t$ng], "_ng")
  t$id[t$cf] <- paste0(t$id[t$cf], "_cf")
  t
}

e21_make_data <- function(truth, n, seed, tau, sigma = sigma_star, noise = "ald") {
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  set.seed(100000L + 1000L * match(truth, names(e21_truths)) + seed + 7L * n + if (noise == "normal") 1000000L else 0L)  # same data across arms (paired)
  x <- seq_len(n) / n; th <- e21_truths[[truth]](x)
  if (noise == "normal") { s <- (1 + x^2) / 4; return(list(x = x, y = th + rnorm(n, 0, s), truth = th + qnorm(tau) * s)) }   # the paper's Normal noise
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
  arm <- e21_arms[[task$arm]]; noise <- if (is.null(task$noise)) "ald" else task$noise
  dat <- e21_make_data(task$truth, task$n, task$seed, task$tau, noise = noise)
  ysc <- if (is.null(task$yscale)) 1 else task$yscale; dat$y <- ysc * dat$y; dat$truth <- ysc * dat$truth   # units check (same data, other units)
  RNGkind("Mersenne-Twister", "Inversion", "Rejection"); set.seed(20001L + task$seed + 13L * task$n + 7919L * (task$chain - 1L))   # same chain seed across arms; chain 2 differs
  fit <- gibbs_pmala_aug(
    dat$y, task$tau, order = 2L, a0 = arm$a0, b0 = arm$b0, a_sigma = 0.1, b_sigma = 0.1,
    gibbs_iter = sweeps, gibbs_burn = burn, delta_init = delta_init, lambda_init = lambda_init,
    adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa, delta_bounds = delta_bounds,
    control = tf_control, metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter,
    mh = mh_correct, adapt = adapt_delta, init = theta_init, warm = 200L, gamma_warm = gamma_warm,
    prior_scale = if (is.null(arm$prior_scale)) prior_scale else arm$prior_scale, cmap = FALSE, kappa = kappa_metric, adapt_all = TRUE, K = K_theta, asis = TRUE,
    tol = admm_tol, asis_q = "fixed", block = 0L, block_mode = block_mode, verbose = FALSE,
    hyper = arm$hyper, h_alpha = if (is.na(arm$h_alpha)) 1 else arm$h_alpha, h_beta = if (is.na(arm$h_beta)) 1000 else arm$h_beta,
    null_gibbs = isTRUE(task$ng), metric_sqrt = isTRUE(task$cf), line_q = if (isTRUE(task$cf)) 40L else 0L, p4v = if (is.null(arm$p4v)) 1 else arm$p4v, p4kappa = if (is.null(arm$p4kappa)) 1e-2 else arm$p4kappa,
    p4beta = if (identical(arm$hyper, "p4")) log(length(dat$y)) else NULL)   # pinned 12-03 (HQ P8, merge item M3): the value these
    # P4 arms ran with (beta_n = log n), so the planned change of the sampler's p4 default to the ruled beta = 1 leaves them unchanged
  post <- seq.int(burn + 1L, sweeps); th <- fit$theta
  est <- colMeans(th); q <- apply(th, 2L, quantile, probs = c(0.025, 0.975)); lo <- q[1, ]; hi <- q[2, ]
  d2_draw <- rowMeans((th - rep(dat$truth, each = nrow(th)))^2)              # Delta^2_n(theta - theta*) per kept draw
  ess <- function(v) as.numeric(coda::effectiveSize(v))
  cols <- unique(round(seq(1, task$n, length.out = 50)))
  th_ess <- vapply(cols, function(j) ess(th[, j]), 0)
  # HQ 12-01 (b): which directions limit the step? null space of D (k = 2: quadratics) vs its complement
  Q <- qr.Q(qr(cbind(1, dat$x - 0.5, (dat$x - 0.5)^2)))
  cn <- th %*% Q                                                             # draws x 3 null-space coordinates
  move <- function(v) mean(abs(diff(v))) / sd(v)                             # mean per-sweep move in posterior sd units
  res_c <- th[, cols, drop = FALSE] - cn %*% t(Q[cols, , drop = FALSE])     # complement part at the 50 coordinates
  ess_all <- as.numeric(coda::effectiveSize(th)); worst <- which.min(ess_all)
  dirdiag <- list(null_trace = cn, null_ess = apply(cn, 2L, ess), null_move = apply(cn, 2L, move), null_sd = apply(cn, 2L, sd),
                  comp_ess_median = median(apply(res_c, 2L, ess)), comp_ess_min = min(apply(res_c, 2L, ess)),
                  comp_move_median = median(apply(res_c, 2L, move)), SD_ess = ess(fit$SD[post]), SD_move = move(fit$SD[post]),
                  theta_ess_all_min = ess_all[worst], theta_worst_index = worst, theta_ess_all_p05 = unname(quantile(ess_all, 0.05)))
  rm(res_c)
  s_post <- fit$sigma[post]; sq <- quantile(s_post, c(0.025, 0.5, 0.975))
  guard_burn <- sum(fit$sigma_guard[seq_len(burn)]); guard_post <- sum(fit$sigma_guard[post])
  thin <- seq.int(1L, sweeps, by = 10L)
  list(task = task, arm = arm, sigma_star = sigma_star, sweeps = sweeps, burn = burn,
       d2_postmean = mean((est - dat$truth)^2), d2_post_expected = mean(d2_draw), d2_ess = ess(d2_draw),
       coverage = mean(dat$truth >= lo & dat$truth <= hi), band_width = mean(hi - lo),
       lambda_median = median(fit$lambda[post]),
       K_median = if (arm$hyper == "p4eff") median(task$n * fit$lambda[post]^(-1 / 3)) else NA_real_,      # p4eff: fit$lambda is psi; K = n psi^(-1/r), r = 3
       K_q = if (arm$hyper == "p4eff") quantile(task$n * fit$lambda[post]^(-1 / 3), c(0.025, 0.975)) else c(NA_real_, NA_real_),
       psi_or_lameff_median = median(if (arm$hyper == "p4eff") fit$lambda[post] else fit$lambda[post] * fit$sigma[post]),   # unit-free psi = lambda sigma (fixed/hier: lambda is the raw coefficient of ||D theta||_1) lambda_q = quantile(fit$lambda[post], c(0.025, 0.975)),
       b_median = median(fit$b[post]), b_q = quantile(fit$b[post], c(0.025, 0.975)),
       sigma_median = sq[[2]], sigma_ci = sq[c(1, 3)], sigma_covered = if (noise == "ald") sq[[1]] <= sigma_star && sigma_star <= sq[[3]] else NA,
       noise = noise, lambda_acc = fit$lambda_acc, p4_floor = fit$p4_floor, y = dat$y,
       lambda_ess = ess(fit$lambda[post]), b_ess = if (arm$hyper == "gamma_rate") ess(fit$b[post]) else NA_real_, sigma_ess = ess(s_post),
       theta_ess_min = min(th_ess), theta_ess_median = median(th_ess),
       acc_post = fit$acc_post, guard_burn = guard_burn, guard_post = guard_post,
       n_ipm_fallback = fit$n_ipm_fallback, seconds = fit$seconds,
       est = est, lo = lo, hi = hi, truth = dat$truth, y_sha = digest_sha(dat$y), d2_trace = d2_draw, dirdiag = dirdiag,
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
  st <- tryCatch(readLines("/proc/self/status"), error = function(e) character())
  r$peak_rss_mb <- suppressWarnings(as.numeric(sub("^VmHWM:\\s+([0-9]+) kB$", "\\1", grep("^VmHWM:", st, value = TRUE))) / 1024)
  f <- file.path(out, paste0(task$id, ".rds")); tmp <- paste0(f, ".tmp"); saveRDS(r, tmp); stopifnot(file.rename(tmp, f))
  cat(sprintf("%s | %.0f s | acc %.3f | d2 %.2e | lam_med %.3g | b_med %.3g | sigma %.4f [%.4f, %.4f] vs %.2f | ESS lam %.0f sig %.0f th_min %.0f\n",
              task$id, r$seconds, r$acc_post, r$d2_postmean, r$lambda_median, r$b_median, r$sigma_median, r$sigma_ci[1], r$sigma_ci[2],
              sigma_star, r$lambda_ess, r$sigma_ess, r$theta_ess_min))
  cat(sprintf("  peak RSS %.0f MB | wall %.0f s | lambda acc %.3f | P4 floor %.3g | cov %.3f | width %.4f\n", r$peak_rss_mb, r$wall_seconds,
              r$lambda_acc, r$p4_floor, r$coverage, r$band_width))
  cat(sprintf("  psi (= lambda sigma) median %.3g | K median %.3g [%.3g, %.3g] | cap fix %s\n", r$psi_or_lameff_median, r$K_median, r$K_q[1], r$K_q[2],
              isTRUE(task$cf)))
}
if (sys.nframe() == 0L) with(r$dirdiag, cat(sprintf(
  "  dir: null ESS %s | null move/sd %s | comp ESS med %.0f min %.0f | comp move/sd %.3f | ||D th||_1 ESS %.0f move/sd %.3f | worst theta[%d] ESS %.1f | delta %.2e\n",
  paste(sprintf("%.0f", null_ess), collapse = "/"), paste(sprintf("%.3f", null_move), collapse = "/"), comp_ess_median, comp_ess_min,
  comp_move_median, SD_ess, SD_move, theta_worst_index, theta_ess_all_min, r$delta_final)))
