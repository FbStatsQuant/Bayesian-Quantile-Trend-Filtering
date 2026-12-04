# E-T21 shared harness runner (E31, 12-04; ED head). One fit (one chain) per call, for any prior in harness_priors.R.
# Usage (from the run folder):  Rscript --vanilla harness_run.R CODE MANIFEST OUT INDEX
#   CODE     = run snapshot code/ (method/individual/ holds the harness sampler Individual_Sampler_PMALA_Augmented_h.R and the H01-patched
#              prox_admm_metric.cpp; experiments/... holds the paper's generator simulate_data)
#   MANIFEST = CSV, one row per task: task,prior,baseline,n,tau,noise,data_seed,chain,sigma_mode,rough,iter,burn
#              (noise: "Normal", "Beta" or "Mixed", the paper's simulate_data ids; sigma "fixed" is allowed for Normal only)
#   Selection run (SELECTION_SPEC v1.2): every result also carries the per-chain theta quantile grid (QGRID), near-floor lambda shares, and on
#   the validation seed the theta draws thinned by THIN_VALIDATION (harness_priors.R).
#              (sigma_mode / rough may be "default" = the prior table's value)
#   INDEX    = 1-based row of the manifest (= SLURM_ARRAY_TASK_ID)
# Settings common to every prior (PROTOTYPE1_SPEC lineage): prior_scale "none", k = order = 2 (O16), square-root metric + collapsed line
# draws with the E24 line rule (line_q 40 in burn-in, c = 1.1, frozen), delta frozen after burn-in, ASIS on (asis_q "fixed"), 200 warm
# sweeps, data-based start, dispersed lambda starts by chain (LAMBDA_MULT), paired chain seeds across priors.
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 4L)
code <- normalizePath(args[1], mustWork = TRUE); man <- read.csv(args[2], stringsAsFactors = FALSE); out <- args[3]; idx <- as.integer(args[4])
stopifnot(idx >= 1L, idx <= nrow(man)); task <- as.list(man[idx, ]); dir.create(out, showWarnings = FALSE, recursive = TRUE)
f_out <- file.path(out, paste0(task$task, ".rds")); if (file.exists(f_out)) quit(status = 0L)
here <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))))
source(file.path(here, "harness_priors.R"))
stopifnot(task$prior %in% names(harness_priors), requireNamespace("coda", quietly = TRUE)); pr <- harness_priors[[task$prior]]
sdir <- file.path(code, "method", "individual"); sfile <- file.path(sdir, "Individual_Sampler_PMALA_Augmented_h.R")
lines <- readLines(sfile); main_at <- grep("^# ---- Main", lines); stopifnot(length(main_at) == 1L)
old <- setwd(sdir); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
options(rcpp.cache.dir = Sys.getenv("R_USER_CACHE_DIR", unset = tempdir())); load_prox_cpp(file.path(sdir, "prox_admm_metric.cpp")); setwd(old)
kern <- readLines(file.path(sdir, "prox_admm_metric.cpp")); stopifnot(any(grepl("E-T21 H01", kern, fixed = TRUE)))   # the H01-patched kernel
kernel_md5 <- unname(tools::md5sum(file.path(sdir, "prox_admm_metric.cpp"))); sampler_md5 <- unname(tools::md5sum(sfile))
stopifnot(identical(eval(formals(gibbs_pmala_aug)$order), 2L))                                          # O16 default present
defs <- parse(file.path(code, "experiments", "interior_quantiles", "individual_nots_20261003", "source", "Individual_Sampler_PMALA_Augmented.R"), keep.source = FALSE)
gen <- Filter(function(e) is.call(e) && identical(e[[1L]], quote(`<-`)) && identical(e[[2L]], quote(simulate_data)), as.list(defs))
stopifnot(length(gen) == 1L); genv <- new.env(parent = globalenv()); eval(gen[[1L]], genv)
dat <- genv$simulate_data(seed = task$data_seed, n = task$n, tau = task$tau, baseline_id = task$baseline, noise_id = task$noise)
y <- dat$y; truth <- dat$truth; n <- length(y); order <- 2L; ell <- ell_n(n, order)
sig_mode <- if (identical(task$sigma_mode, "default")) pr$sigma else task$sigma_mode; stopifnot(sig_mode %in% c("learned", "fixed"))
rough <- if (identical(task$rough, "default")) pr$rough else task$rough
stopifnot(task$noise == "Normal" || sig_mode == "learned")                     # the oracle sigma formula is for the Gaussian designs
# E32 (HQ, Felipe 12-04): a soft-floor prior may learn sigma only after its sigma-learned exactness test passed (type-1 gap, logged).
# P5: FS-03s PASS, job 3082480, all 10 gates (Lead A, A-2 type 1). P6: test 15C PASS on its gated content (parts C and D), job 3082481
# (Lead B, B-8 type 1; part C's exit 1 came from the reported-only stale-theta control). Both soft-floor priors may now learn sigma.
sig_fix <- if (sig_mode == "fixed") sigma_oracle(n, task$tau) else NULL
lam0 <- LAMBDA_MULT[task$chain + 1L] * ell
cellcode <- match(task$baseline, c("VS", "S")) * 100L + match(task$n, c(500L, 1000L, 2000L, 4000L)) * 10L + match(round(task$tau, 2), c(.05, .25, .5, .75, .95, .1, .9))
stopifnot(!is.na(cellcode))
chain_seed <- 40001L + 1000L * task$data_seed + 7L * cellcode + 100000L * task$chain   # same for every prior (paired)
RNGkind("Mersenne-Twister", "Inversion", "Rejection"); set.seed(chain_seed)
base_args <- list(y, task$tau, order = order, a_sigma = .1, b_sigma = .1, gibbs_iter = as.integer(task$iter), gibbs_burn = as.integer(task$burn),
  delta_init = delta_init, lambda_init = lam0, adapt_target = adapt_target, adapt_gain = adapt_gain, adapt_kappa = adapt_kappa,
  delta_bounds = delta_bounds, control = tf_control, metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter, mh = mh_correct,
  adapt = TRUE, init = theta_init, warm = 200L, gamma_warm = gamma_warm, prior_scale = "none", cmap = FALSE, kappa = kappa_metric,
  adapt_all = FALSE, K = K_theta, asis = TRUE, tol = admm_tol, asis_q = "fixed", block = 0L, block_mode = block_mode, verbose = FALSE,
  metric_sqrt = TRUE, line_q = 40L, line_c = 1.1, sigma_fixed = sig_fix, rough = rough)
t0 <- proc.time()[["elapsed"]]
fit <- tryCatch(do.call(gibbs_pmala_aug, c(base_args, pr$args(n, order))), error = function(e) e)
secs <- proc.time()[["elapsed"]] - t0
res <- list(task = task, prior = task$prior, chain = task$chain, chain_seed = chain_seed, sigma_mode = sig_mode, sigma_fixed = sig_fix,
  rough = rough, lambda_start = lam0, ell = ell, kernel_md5 = kernel_md5, sampler_md5 = sampler_md5, y = y, truth = truth, seconds = secs,
  host = Sys.info()[["nodename"]])
if (inherits(fit, "error")) {                                                 # a failure is a result: recorded, never silently dropped
  res$error <- conditionMessage(fit)
} else {
  post <- seq.int(as.integer(task$burn) + 1L, as.integer(task$iter)); th <- fit$theta
  est <- colMeans(th); band <- apply(th, 2L, quantile, probs = c(.025, .975), type = 7L)
  qgrid <- apply(th, 2L, quantile, probs = QGRID, names = FALSE, type = 7L)   # SELECTION_SPEC s5: per-chain tail grid -> pooled bands in the reader
  draws_val <- if (as.integer(task$data_seed) == VALIDATION_SEED) th[seq.int(THIN_VALIDATION, nrow(th), by = THIN_VALIDATION), , drop = FALSE] else NULL
  draws_val_long <- if (as.integer(task$data_seed) == VALIDATION_SEED && n <= LONG_REF_MAX_N)          # v1.3 reference bias check (n <= 500)
    th[seq.int(THIN_LONG_REF, nrow(th), by = THIN_LONG_REF), , drop = FALSE] else NULL
  ess_theta <- as.numeric(coda::effectiveSize(th)); tix <- unique(as.integer(round(seq(1, n, length.out = 41))))
  sg <- fit$sigma[post]; lam <- fit$lambda[post]
  chk <- apply(th, 1L, function(v) { u <- y - v; sum(u * (task$tau - (u < 0))) }); ll <- -chk / sg - n * log(sg)
  esz <- function(v) if (length(unique(v)) > 1L) as.numeric(coda::effectiveSize(v)) else NA_real_
  w0 <- max(200L, fit$lambda_hold_until); burn_w <- seq.int(w0 + (as.integer(task$burn) - w0) %/% 2L + 1L, as.integer(task$burn))   # q-setting window
  res <- c(res, list(error = NA_character_,
    mse = mean((est - truth)^2), coverage = mean(truth >= band[1, ] & truth <= band[2, ]), band_width = mean(band[2, ] - band[1, ]),
    est = est, lo = band[1, ], hi = band[2, ],
    lambda_median = median(lam), sigma_median = median(sg), line_q = fit$line_q, line_lambda_tilde = fit$line_lambda_tilde,
    burn_ratio = median(fit$lambda[burn_w]) / median(lam),
    share_below_ell = mean(lam < ell), share_below_1.01ell = mean(lam < 1.01 * ell),
    share_below_1.5ell = mean(lam < 1.5 * ell), min_lambda_over_ell = min(lam) / ell, ess_ind_1.5ell = esz(as.numeric(lam < 1.5 * ell)),
    qgrid = qgrid, qgrid_probs = QGRID, draws_val = draws_val, draws_val_long = draws_val_long,
    ess_U = esz(fit$SD[post]), ess_lambda = esz(lam), ess_loglik = esz(ll), ess_sigma = esz(sg),
    ess_theta = ess_theta, ess_theta_med = median(ess_theta), ess_theta_p05 = unname(quantile(ess_theta, .05)),
    acc_post = fit$acc_post, delta_final = fit$delta_final, n_sigma_guard = fit$n_sigma_guard, lambda_acc = fit$lambda_acc,
    nonfinite = !all(is.finite(c(est, lam, sg))),
    lambda_post = lam, U_post = fit$SD[post], loglik_post = ll, sigma_post = sg, theta_idx = tix,
    theta_trace = th[seq(1L, nrow(th), by = 10L), tix, drop = FALSE], lambda_burn = fit$lambda[seq(1L, as.integer(task$burn), by = 10L)]))
}
saveRDS(res, paste0(f_out, ".tmp")); file.rename(paste0(f_out, ".tmp"), f_out)
cat(sprintf("%s | %s %s n%d tau %.2f seed %d ch %d | sigma %s rough %s | %.0f s | %s\n", task$task, task$prior, task$baseline, n, task$tau,
  task$data_seed, task$chain, sig_mode, rough, secs,
  if (!is.na(res$error)) paste("ERROR:", res$error) else sprintf("mse %.4g cov %.3f lambda~ %.3g q %d burn ratio %.2f below ell %.3f ESS U/lam %.0f/%.0f",
    res$mse, res$coverage, res$lambda_median, res$line_q, res$burn_ratio, res$share_below_ell, res$ess_U, res$ess_lambda)))
