# E-21 cap diagnostic (HQ item 5, plan v3.1 step 1): the same published fit run with the 1e8 metric cap (cf = 0) and with the
# cap fix (cf = 1: uncapped square-root metric + collapsed line draws, q = 40). Both arms use the recovered sampler 73dd7d4, whose
# defaults are claimed to reproduce the pre-E-21 path; the cf = 0 arm is checked against the archived published chain.
#
# Usage, from the run snapshot's code/ folder:  Rscript capdiag_run.R CODE OUT CASE CF [SPOD_RDS]
#   CASE  spod_t01_s001 : E-18 Stage 2' SPod, tau = 0.01, a0 = 8640, b0 = 1e-2, chain A (seed 1, chain seed 1001)
#         S_Beta_t05_s001 : E-14 interior, S signal, Beta noise, tau = 0.05, data seed 1, b0 = 5e-4, chain seed 10001 + index
#         {VS,S}_Normal_t50_s001_n<N> : E-14 Normal tau = 0.5 seed 1 settings at n = N (b0 VS 1e-3, S 5e-4); n4000 VS is the cap cell
#         (spod_t01_s001 is CANCELLED under HQ rule E0, 12-02: testing uses the VS and S designs only)
#   CF    0 = current metric (cap 1e8), 1 = cap fix (uncapped square-root metric + line draws, q = 40),
#         2 = metric only (uncapped square-root metric, NO line draws; HQ 12-02, Adviser A finding 3: attribution of the two changes)
# The CODE snapshot holds method/ from 73dd7d4 and engineering/E14_Inner_Rerun/ from origin (e14_run.R loader, e14_data.R).
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) %in% 4:5)
code <- normalizePath(args[1], mustWork = TRUE); out <- args[2]; case <- args[3]; cfm <- as.integer(args[4]); stopifnot(cfm %in% 0:2)
cf <- cfm >= 1L; use_lines <- cfm == 1L
dir.create(out, showWarnings = FALSE, recursive = TRUE)
stopifnot(requireNamespace("coda", quietly = TRUE))
env <- new.env(parent = globalenv())
sys.source(file.path(code, "engineering", "E14_Inner_Rerun", "e14_run.R"), envir = env)
env$e14_load_sampler(code)                         # evaluates the sampler preamble (settings + functions) into globalenv
stopifnot(exists("pmala_move_sqrt"), exists("line_sweep_c"), "metric_sqrt" %in% names(formals(gibbs_pmala_aug)))

if (case == "spod_t01_s001") {
  spod <- args[5]; stopifnot(!is.na(spod), file.exists(spod))
  sha256 <- system2("sha256sum", spod, stdout = TRUE)
  stopifnot(startsWith(sha256, "7034864ae177b222d19d2df68347d1112f5491703fbeb5636adff05a07b76261"))
  y <- readRDS(spod)$standardized; stopifnot(length(y) == 8640L, all(is.finite(y)))
  tau <- 0.01; a0 <- 8640; b0 <- 1e-2; chain_seed <- 1001L; truth <- NULL
} else if (case == "S_Beta_t05_s001") {
  tasks <- env$e14_tasks(); task <- tasks[tasks$signal == "S" & tasks$noise == "Beta" & tasks$tau == 0.05 & tasks$seed == 1L, ]
  stopifnot(nrow(task) == 1L)
  denv <- new.env(parent = globalenv()); source(file.path(code, "engineering", "E14_Inner_Rerun", "e14_data.R"), local = denv)
  dat <- denv$e14_make_data("S", "Beta", 1L, 0.05); y <- dat$y; truth <- dat$truth
  tau <- 0.05; a0 <- 1; b0 <- 5e-4; chain_seed <- 10001L + task$index
} else if (grepl("^(VS|S)_Normal_t50_s001_n[0-9]+(_fix[0-9.e+]+)?$", case)) {   # HQ 12-02 (rule E0): VS/S cells at a given n, E-14 settings except n
  # Optional _fix<L> (HQ 12-02, R2): lambda held at L via a0 = 1e9, b0 = a0 / L. The Gamma(a0 + m, b0 + ||D theta||_1) draw and the ASIS
  # target then concentrate at L (relative sd ~3e-5), so only the theta kernel differs between the cap and the cap fix.
  fixlam <- if (grepl("_fix", case)) as.numeric(sub(".*_fix", "", case)) else NA_real_
  base <- sub("_fix.*", "", case)
  sig <- sub("_.*", "", base); nn <- as.integer(sub(".*_n", "", base)); stopifnot(nn >= 100L)
  tasks <- env$e14_tasks(); task <- tasks[tasks$signal == sig & tasks$noise == "Normal" & tasks$tau == 0.50 & tasks$seed == 1L, ]
  stopifnot(nrow(task) == 1L)
  denv <- new.env(parent = globalenv()); source(file.path(code, "engineering", "E14_Inner_Rerun", "e14_data.R"), local = denv)
  sim <- get("simulate_data", envir = environment(denv$e14_make_data))
  dat <- sim(seed = 1L, n = nn, tau = 0.50, baseline_id = sig, noise_id = "Normal"); y <- dat$y; truth <- dat$truth
  stopifnot(length(y) == nn, length(truth) == nn)
  tau <- 0.50; a0 <- 1; b0 <- c(VS = 1e-3, S = 5e-4)[[sig]]; chain_seed <- 10001L + task$index
  if (is.finite(fixlam)) { a0 <- 1e9; b0 <- a0 / fixlam; lambda_init <- fixlam }
} else stop("unknown CASE")

# Step adaptation (HQ 12-02, Theory C1): CAPDIAG_ADAPT_ALL = FALSE freezes delta at the end of burn-in (the default here);
# TRUE reproduces the published runs (diminishing adaptation for the whole run). Recorded in the result.
adapt_all_run <- as.logical(Sys.getenv("CAPDIAG_ADAPT_ALL", "FALSE")); stopifnot(!is.na(adapt_all_run))
asis_q_run <- Sys.getenv("CAPDIAG_ASIS_Q", "fixed")   # Theory D0 (12-02): "n_prop" = q in n / {50, 25, 12.5}; default "fixed" = {10, 20, 40}
line_q_run <- as.integer(Sys.getenv("CAPDIAG_LINE_Q", "40")); stopifnot(!is.na(line_q_run))   # Theory D3 (12-02): number of line-draw directions
line_c_run <- as.numeric(Sys.getenv("CAPDIAG_LINE_C", "0")); stopifnot(is.finite(line_c_run), line_c_run >= 0)   # Theory 12-02 line rule:
# > 0 sets q = min(n - r - 1, ceil(c n lambda~^(-1/r))) once at the end of burn-in (CAPDIAG_LINE_Q is then the burn-in count); 0 = off
chain_off <- as.integer(Sys.getenv("CAPDIAG_CHAIN", "0")); stopifnot(!is.na(chain_off), chain_off >= 0L)   # extra chains: seed + 1e5 * chain (0 = the
chain_seed <- chain_seed + 100000L * chain_off                                                            # published chain; data unchanged)
rough_run <- Sys.getenv("CAPDIAG_ROUGH", "none"); stopifnot(rough_run %in% c("none", "m1", "m2"))   # E1 (HQ 12-02): Block 1d roughness move
RNGkind("Mersenne-Twister", "Inversion", "Rejection"); set.seed(chain_seed)
t0 <- proc.time()[["elapsed"]]
fit <- gibbs_pmala_aug(
  y, tau, order = 2L, a0 = a0, b0 = b0, a_sigma = .1, b_sigma = .1,
  gibbs_iter = 30000L, gibbs_burn = 10000L, delta_init = delta_init,
  lambda_init = lambda_init, adapt_target = adapt_target, adapt_gain = adapt_gain,
  adapt_kappa = adapt_kappa, delta_bounds = delta_bounds, control = tf_control,
  metric = metric, c_fixed = c_metric, rho = admm_rho, iters = admm_iter,
  mh = mh_correct, adapt = adapt_delta, init = theta_init, warm = 200L,
  gamma_warm = gamma_warm, prior_scale = prior_scale, cmap = FALSE,
  kappa = kappa_metric, adapt_all = adapt_all_run, K = K_theta, asis = TRUE,
  tol = admm_tol, asis_q = asis_q_run, block = 0L, block_mode = block_mode, verbose = FALSE,
  metric_sqrt = cf, line_q = if (use_lines) line_q_run else 0L, line_c = if (use_lines) line_c_run else 0, rough = rough_run)
secs <- proc.time()[["elapsed"]] - t0

post <- 10001:30000
thin <- seq.int(1L, 30000L, by = 30L); thin <- thin[thin > 10000L]; stopifnot(length(thin) == 666L)   # E-18 convention: 666 draws
th_thin <- fit$theta[thin - 10000L, , drop = FALSE]
ess_thin <- coda::effectiveSize(th_thin)
ess_full <- coda::effectiveSize(fit$theta)
band <- apply(fit$theta, 2L, quantile, probs = c(.025, .975), type = 7L)
rho_chk <- function(u) u * (tau - (u < 0))
chk <- apply(fit$theta, 1L, function(th) sum(rho_chk(y - th)))            # check loss per retained draw
sg <- fit$sigma[post]; ll <- -chk / sg - length(y) * log(sg)                # ALD working log-likelihood per draw (constants dropped)
res <- list(case = case, cf = cf, cf_mode = cfm, line_q = fit$line_q, line_q_burn = fit$line_q_burn, line_c = fit$line_c,
            line_lambda_tilde = fit$line_lambda_tilde, line_sigma_tilde = if (is.null(fit$line_sigma_tilde)) NA_real_ else fit$line_sigma_tilde,
            sigma_median = median(sg), sigma_post = sg, chain_seed = chain_seed, tau = tau, a0 = a0, b0 = b0, n = length(y),
  lambda_median = median(fit$lambda[post]), lambda_q = quantile(fit$lambda[post], c(.025, .975)),
  ess_log_lambda_thin = as.numeric(coda::effectiveSize(log(fit$lambda[thin]))),
  ess_lambda_full = as.numeric(coda::effectiveSize(fit$lambda[post])),
  ess_theta_thin = summary(ess_thin), ess_theta_thin_p05 = unname(quantile(ess_thin, .05)),
  ess_theta_full = summary(ess_full), ess_theta_full_p05 = unname(quantile(ess_full, .05)),
  ess_SD_full = as.numeric(coda::effectiveSize(fit$SD[post])),
  ess_checkloss_full = as.numeric(coda::effectiveSize(chk)), ess_loglik_full = as.numeric(coda::effectiveSize(ll)),
  fixed_lambda = if (exists("fixlam")) fixlam else NA_real_,
  adapt_all = adapt_all_run, asis_q = asis_q_run, rough = rough_run,
  acc_post = fit$acc_post, delta_final = fit$delta_final, n_sigma_guard = fit$n_sigma_guard,
  est = colMeans(fit$theta), lo = band[1, ], hi = band[2, ], truth = truth,
  mse = if (!is.null(truth)) mean((colMeans(fit$theta) - truth)^2) else NA_real_,
  lambda_post = fit$lambda[post], SD_post = fit$SD[post], loglik_post = ll, chain = chain_off,   # traces for split-R-hat across chains (Theory 12-02)
  seconds = secs, host = Sys.info()[["nodename"]],
  peak_rss_mb = tryCatch(as.numeric(gsub("[^0-9]+", "", grep("VmHWM", readLines("/proc/self/status"), value = TRUE))) / 1024, error = function(e) NA))
f <- file.path(out, sprintf("%s_cf%d%s.rds", case, cfm, if (chain_off > 0L) sprintf("_ch%d", chain_off) else ""))   # chain 0 keeps the old name
saveRDS(res, paste0(f, ".tmp")); file.rename(paste0(f, ".tmp"), f)
cat(sprintf("%s cf=%d adapt_all=%s asis_q=%s rough=%s lines=%d (burn %d, c %.2g, lambda~burn %.3g, sigma~burn %.3g) | %.0f s | acc %.3f | delta %.3g | lambda~ %.3g | sigma~ %.3g | theta ESS thin med %.1f p05 %.1f | full med %.0f p05 %.0f | ||Dth|| ESS %.0f | loglik ESS %.0f | lambda ESS %.0f | mse %.3g\n",
  case, cfm, adapt_all_run, asis_q_run, rough_run, res$line_q, res$line_q_burn, res$line_c, res$line_lambda_tilde, res$line_sigma_tilde, secs, res$acc_post, res$delta_final, res$lambda_median, res$sigma_median, median(ess_thin), res$ess_theta_thin_p05,
  median(ess_full), res$ess_theta_full_p05, res$ess_SD_full, res$ess_loglik_full, res$ess_lambda_full, res$mse))
