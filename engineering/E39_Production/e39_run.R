# E39 production runner (HQ 12-11, P16 as amended 12-11c): ours (H+P2, kappa = 1e-3) on VS/S (Part 1) and ALL FOUR methods on the air
# simulation (Part 2), n in {500, 1000, 2000}, seeds 1-100, one fit of one method per call. Derived from E42's e42_run.R (759fc370; = E38's
# e38_run.R + the ADMM fix). Changes vs e42_run.R:
#   - DATA: read from the frozen data only (no regeneration): FREEZE/<baseline>/<noise>/n_NNNN.rds, whose sha256 must match FREEZE/FREEZE_SHA256SUMS.
#     VS/S: the cycle's existing data_freeze (copied, sha-checked; same format: y n x 100, truth n x 5). AIR: e39_air_freeze.R (y n x 100,
#     truth n x 100 x 3 per seed and tau, since the air truth is seed-specific).
#   - H: kappa is the runner constant E39_KAPPA = 1e-3 (P16); never the harness default. Asserted: ell_n(n) = 1e-3 n^2.5 before and after the fit.
#   - Onizuka: ONZ_HS and ONZ_LAP (fit_onizuka verbatim from worker_onizuka_cycle.R; the banded engine; also on AIR).
#   - ADMM: the production config as staged (config f6684a01: R1 + R2 + A2 in the engine), admm_effective_params(cfg, n); no overlay.
#   - Manifest: task,method,baseline,noise,n,tau,seed (no kappa column).
#   - (12-11, before any air task ran) every result also stores est (and lo, hi for the Bayesian methods), so the reader can compute the air
#     check loss and peak-detection CAA (e18_metrics; the peak signal is regenerated reader-side and its y asserted equal to the freeze).
# Usage:  Rscript --vanilla e39_run.R CODE MANIFEST OUT INDEX FREEZE
# (the e42_run.R header follows)
# E42 (Felipe 12-10 via HQ): n = 4000 confirmation (seed 2; seed-1 ADMM refit; n <= 2000 seed-1 ADMM check). = E38's e38_run.R (258ab31c) with ONE
# change: ADMM uses the E42 fix (engineering/E42_n4000_confirm/ADMM_FIX_RULE.md, config_overlay_admm_fix.R). H and ONZ_HS are unchanged.
# E38 (Felipe 12-10 via HQ): kappa = 1e-3 scaling, n = 2000 / 4000 (VS, S) and air n = 4000. Derived from the FIXED E37 runner (cdabf1ad).
# Changes vs e37_run.R: n in {500, 1000, 2000, 4000}; a data mode "air" (simulate_air(seed, n) + the sealed E-18 offset, as E35/E35b, with
# air_chain_seed for H, as E35b); ADMM at an n with no cycle grid (4000) uses the cycle's n >= 1000 grid (the 2000 entry), flagged
# admm_grid_extrapolated = TRUE. Everything else is e37_run.R. Original header follows.
# E37 (Felipe 12-10 via HQ): VS and S interior quantiles, one data seed, n = 500 and 1000; one fit of ONE method per call. Not production.
# Usage:  Rscript --vanilla e37_run.R CODE MANIFEST OUT INDEX
#   MANIFEST: task,method,baseline,noise,n,tau,seed,kappa   method "H" | "ONZ_HS" | "ADMM"
# DATA (paired across methods): the cycle's own generator simulate_extreme(seed, n, baseline, noise, cfg$taus) (E31 common_cycle.R, the paper's
#   simulate_data formulas); y is the same for every tau and method; truth = the tau column. y_sha is recorded for the pairing check.
# H: the frozen harness sampler H via E33 air_run.R's library (air_load_H / air_fit / air_summarise, sourced, not copied), prior P2 with the
#   per-task floor constant kappa (global KAPPA set right after loading H, as E35b; asserted ell_n = kappa n^2.5), 30k/10k, 1 chain (chain 0),
#   sigma learned IG(0.1, 0.1), line_c 1.1. Chain seed: harness_run.R's formula (40001 + 1000 seed + 7 cellcode + 100000 chain).
# ONZ_HS: the cycle's production horseshoe engine, BQTF.MCMC.HS.multi.banded (E31 BQTF-function_banded.R, cfg = config_cycle.R production:
#   8000/2000, IG(1,1), aux_shape 0.5, X = 1..n), seed = seed + cfg$sampler_seed_offset; load_sampler and fit_onizuka are copied verbatim
#   from E31 worker_onizuka_cycle.R (that file runs a task on load, so it cannot be sourced).
# ADMM: the cycle's production engine qtf_ebic_path (PIQP, eBIC, k = 2, admm_effective_params(cfg, n)); as E35.
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 5L)
FREEZE <- normalizePath(args[5], mustWork = TRUE); E39_KAPPA <- 1e-3
code <- normalizePath(args[1], mustWork = TRUE); man <- read.csv(args[2], stringsAsFactors = FALSE); out <- args[3]; idx <- as.integer(args[4])
stopifnot(idx >= 1L, idx <= nrow(man), !anyDuplicated(man$task)); task <- as.list(man[idx, ]); dir.create(out, showWarnings = FALSE, recursive = TRUE)
f_out <- file.path(out, paste0(task$task, ".rds")); if (file.exists(f_out)) quit(status = 0L)
stopifnot(task$method %in% c("H", "ONZ_HS", "ONZ_LAP", "ADMM"), task$baseline %in% c("VS", "S", "AIR"), task$noise %in% c("Normal", "Mixed", "Beta", "air"),
          task$n %in% c(500L, 1000L, 2000L), !nzchar(Sys.getenv("E31_CFG_OVERLAY")), (task$baseline == "AIR") == (task$noise == "air"),
          task$seed %in% 1:100, is.null(task$kappa))
t_start <- proc.time()[["elapsed"]]
code_root <- file.path(code, "engineering")                                   # E31 layout: code_root/E31_Engines/...
e31 <- file.path(code_root, "E31_Engines")
source(file.path(e31, "config_cycle.R")); source(file.path(e31, "common_cycle.R")); validate_config(cfg, production = TRUE)
seed <- as.integer(task$seed); NN <- as.integer(task$n); tau <- as.numeric(task$tau)
is_air <- task$baseline == "AIR"
# E39: frozen data only. The freeze file's sha256 must equal its line in FREEZE/FREEZE_SHA256SUMS (written when the freeze was sealed).
fz_rel <- file.path(task$baseline, task$noise, sprintf("n_%04d.rds", NN)); fz_file <- file.path(FREEZE, fz_rel)
sums <- readLines(file.path(FREEZE, "FREEZE_SHA256SUMS")); spath <- sub("^[.]/", "", sub("^[*]", "", sub("^[0-9a-f]+ +", "", sums))); want <- sub(" .*", "", sums[spath == fz_rel])
fz_sha <- unname(tools::sha256sum(fz_file)); stopifnot("freeze file not listed in FREEZE_SHA256SUMS" = length(want) == 1L, "freeze file sha256 differs from FREEZE_SHA256SUMS" = identical(fz_sha, want))
fz <- readRDS(fz_file); scol <- sprintf("seed_%03d", seed); stopifnot(scol %in% colnames(fz$y), nrow(fz$y) == NN)
y <- unname(fz$y[, scol])
if (!is_air) {
  stopifnot(any(abs(cfg$taus - tau) < 1e-12))
  truth <- unname(fz$truth[, tau_label(tau)]); dat <- list(y = y)
} else {
  stopifnot(any(abs(c(.01, .05, .10) - tau) < 1e-12), identical(dim(fz$truth), c(NN, 100L, 3L)))
  truth <- unname(fz$truth[, scol, sprintf("%.2f", tau)]); dat <- list(y = y, air_df = fz$air_df[[scol]], air_n_peaks = fz$air_n_peaks[[scol]])
}
stopifnot(length(y) == NN, length(truth) == NN)
sha <- function(v) { f <- tempfile(); on.exit(unlink(f)); con <- file(f, "wb"); writeBin(as.numeric(v), con); close(con); unname(tools::md5sum(f)) }
res <- list(task = task, method = task$method, n = NN, y_md5 = sha(y), truth_md5 = sha(truth), host = Sys.info()[["nodename"]],
            freeze = list(file = fz_rel, sha256 = fz_sha),
            # HQ 12-11: node and CPU model per fit (H is reproducible in distribution, not bitwise, across node types)
            slurm_nodelist = Sys.getenv("SLURM_JOB_NODELIST"), cpu_model = tryCatch(sub("^[^:]*:[[:space:]]*", "", grep("^model name", readLines("/proc/cpuinfo"), value = TRUE)[1]), error = function(e) NA_character_),
            R = R.version.string)
metr <- function(est, lo = NULL, hi = NULL) c(MSE = mean((est - truth)^2), MAD = mean(abs(est - truth)),
  coverage = if (!is.null(lo)) mean(truth >= lo & truth <= hi) else NA_real_, MCIW = if (!is.null(lo)) mean(hi - lo) else NA_real_)

if (task$method == "H") {
  ar <- file.path(code, "engineering", "E33_Air_Sampler", "air_run.R"); lines <- readLines(ar); main_at <- grep("^# ---- Main", lines)
  stopifnot(length(main_at) == 1L); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
  md5 <- air_load_H(code); instrument_H(); t_load <- proc.time()[["elapsed"]] - t_start
  kap <- E39_KAPPA                                                             # P16: kappa = 1e-3 for n <= 2000 (runner constant)
  assign("KAPPA", kap, envir = globalenv())
  # FIX 12-10 (E37 bug): loading H overwrites the globals n, tau, seed, order with its config defaults (500, 0.5, 1, 2L); restore
  # every task value used below and pass task$tau explicitly. The first E37 H rows (job 3177964) all ran at tau = 0.5.
  n <- NN; tau <- as.numeric(task$tau); seed <- as.integer(task$seed); order <- 2L
  stopifnot(identical(tau, as.numeric(task$tau)), identical(n, NN), identical(seed, as.integer(task$seed)))
  stopifnot(isTRUE(all.equal(ell_n(NN, 2L), kap * NN^2.5)), isTRUE(all.equal(air_prior_args("P2", NN, 2L)$floor_kappa, kap)))
  chain_seed <- if (is_air) air_chain_seed("sim", seed, tau, 0L) else {     # air: E35b's formula; VS/S: harness_run.R:79, chain 0
    cellcode <- match(task$baseline, c("VS", "S")) * 100L + match(NN, c(500L, 1000L, 2000L, 4000L)) * 10L + match(round(tau, 2), c(.05, .25, .5, .75, .95, .1, .9))
    40001L + 1000L * seed + 7L * cellcode + 100000L * 0L }
  stopifnot(length(chain_seed) == 1L, !is.na(chain_seed))
  run <- air_fit(y, as.numeric(task$tau), "P2", 0L, 30000L, 10000L, chain_seed, 1.1)
  stopifnot("fit's ell_n is not 1e-3 n^2.5" = isTRUE(all.equal(run$ell, 1e-3 * NN^2.5)))
  res <- c(res, list(kappa = kap, tau_fitted = as.numeric(task$tau), chain_seed = chain_seed, ell = run$ell, lambda_start = run$lambda_start, prior_args = run$prior_args,
                     md5 = md5, load_seconds = t_load, timing = run$timing, fit_seconds = run$timing$call_seconds))
  if (inherits(run$fit, "error")) res$error <- conditionMessage(run$fit) else {
    S <- tryCatch(air_summarise(run, y, as.numeric(task$tau), "sim", 30000L, 10000L), error = function(e) e)
    if (inherits(S, "error")) res$error <- paste("post-processing:", conditionMessage(S)) else {
      res <- c(res, list(error = NA_character_, metrics = metr(S$est, S$lo, S$hi), est = S$est, lo = S$lo, hi = S$hi, acc_post = S$acc_post, ess_theta_full_med = S$ess_theta_full_med,
        ess_log_lambda = S$ess_log_lambda, lambda_median = S$lambda_median, lambda_median_over_ell = S$lambda_median_over_ell,
        floor_share = S$floor_share, line_q = S$line_q, sigma_median = S$sigma_median, n_sigma_guard = S$n_sigma_guard))
    }
  }
} else if (task$method %in% c("ONZ_HS", "ONZ_LAP")) {
  row <- data.frame(method = c(ONZ_HS = "onizuka_hs", ONZ_LAP = "onizuka_lap")[[task$method]], n = NN, tau = tau, seed = seed, stringsAsFactors = FALSE)
  # ---- verbatim from E31 worker_onizuka_cycle.R (load_sampler, fit_onizuka) ----
  load_sampler <- function(path) {
    env <- new.env(parent = globalenv())
    env$library <- function(package, ...) {
      pkg <- as.character(substitute(package))
      if (pkg == "Bessel" && !requireNamespace(pkg, quietly = TRUE)) return(invisible(NULL))
      suppressPackageStartupMessages(base::library(pkg, character.only = TRUE))
    }
    sys.source(path, envir = env)
    env
  }
  fit_onizuka <- function(dat, row) {
    n <- row$n
    stopifnot(length(dat$y) == n)
    fname <- c(onizuka_lap = "BQTF.MCMC.Lap.multi", onizuka_hs = "BQTF.MCMC.HS.multi")[[row$method]]
    Xloc <- if (identical(cfg$onizuka$x_mode, "unit")) seq_len(n) / n else seq_len(n)
    banded <- identical(cfg$onizuka_impl, "banded")
    sampler_file <- if (banded) file.path(code_root, "E31_Engines", "BQTF-function_banded.R") else
      file.path(code_root, "Extreme_Onizuka", "source", "BQTF-function.R")
    env <- load_sampler(sampler_file)
    set.seed(row$seed + cfg$sampler_seed_offset)
    rng_before <- .Random.seed
    extra <- NULL
    if (banded) {
      res <- env[[paste0(fname, ".banded")]](X = Xloc, Y = dat$y, TForder = cfg$order, pp = row$tau,
               mc = cfg$mcmc_iter, sparse = cfg$onizuka$sparse, sig.init = cfg$onizuka$sig.init,
               aux_shape = cfg$onizuka$aux_shape, draw = cfg$onizuka$banded_draw, extras = TRUE)
      th <- res$theta; extra <- res
    } else {
      th <- env[[fname]](X = Xloc, Y = dat$y, TForder = cfg$order, pp = row$tau,
                         mc = cfg$mcmc_iter, sparse = cfg$onizuka$sparse, sig.init = cfg$onizuka$sig.init)
    }
    stopifnot(is.matrix(th), identical(dim(th), c(cfg$mcmc_iter, n)))
    keep <- seq.int(cfg$mcmc_burn + 1L, cfg$mcmc_iter)
    post <- th[keep, , drop = FALSE]
    stopifnot(all(is.finite(post)))
    q <- apply(post, 2, stats::quantile, probs = c(0.025, 0.975))
    ess_idx <- unique(as.integer(round(seq(1, n, length.out = cfg$onizuka$n_ess_coords))))
    ess <- as.numeric(coda::effectiveSize(coda::mcmc(post[, ess_idx, drop = FALSE])))
    d <- list(sampler = fname, impl = cfg$onizuka_impl, ess = ess, n_retained = nrow(post))
    if (banded && !is.null(extra$tau2)) { d$tau2_floor_share <- mean(extra$tau2[keep] <= 1e-5 * (1 + 1e-9)); d$tau2_ceil_share <- mean(extra$tau2[keep] >= 1e5 * (1 - 1e-9)) }
    if (banded) { d$w_floor_mean <- mean(extra$w_floor[keep]); d$sigma2_mean <- mean(extra$sigma2[keep]) }
    list(est = colMeans(post), lo = q[1, ], hi = q[2, ], diag = d)
  }
  # ---- end verbatim ----
  stopifnot(identical(cfg$onizuka_impl, "banded"))
  t0 <- proc.time()[["elapsed"]]; f <- tryCatch(fit_onizuka(dat, row), error = function(e) e); secs <- proc.time()[["elapsed"]] - t0
  res$fit_seconds <- secs
  if (inherits(f, "error")) res$error <- conditionMessage(f) else
    res <- c(res, list(error = NA_character_, metrics = metr(f$est, f$lo, f$hi), est = f$est, lo = f$lo, hi = f$hi, onz_diag = f$diag, ess_theta_med = median(f$diag$ess)))
} else {
  source(file.path(e31, "qtf_lp_ebic_cycle.R")); stopifnot(requireNamespace("piqp", quietly = TRUE))
  # E39: the production ADMM as staged (config f6684a01: R1 cost-scaled rescue + R2 grid extension + A2 in the engine); no overlay.
  grid_ext <- FALSE; p <- admm_effective_params(cfg, NN)
  stopifnot(isTRUE(p$rescue_scale_cost), identical(p$piqp_rescue_max_iter, 50000L), isTRUE(p$grid_extend))
  t0 <- proc.time()[["elapsed"]]; f <- tryCatch(qtf_ebic_path(y, tau, cfg$order, p), error = function(e) e); secs <- proc.time()[["elapsed"]] - t0
  res <- c(res, list(fit_seconds = secs, admm_log_grid = p$lambda_log_grid, admm_grid_extrapolated = grid_ext, admm_df_tol = p$df_tol))
  if (inherits(f, "error")) res$error <- conditionMessage(f)
  else if (isTRUE(f$discarded)) { res$error <- "discarded"; res$admm <- f[setdiff(names(f), "est")] }
  else res <- c(res, list(error = NA_character_, metrics = metr(f$est), est = f$est, admm = f[setdiff(names(f), "est")]))
}
res$total_seconds <- proc.time()[["elapsed"]] - t_start
saveRDS(res, paste0(f_out, ".tmp")); file.rename(paste0(f_out, ".tmp"), f_out)
m <- res$metrics
cat(sprintf("%s | %s %s %s n %d tau %.2f | %s\n", task$task, task$method, task$baseline, task$noise, NN, tau,
  if (!is.na(res$error)) paste("ERROR:", res$error) else sprintf("MSE %.4g cov %s | fit %.0f s%s", m[["MSE"]], format(round(m[["coverage"]], 3)),
    res$fit_seconds, if (task$method == "H") sprintf(" | acc %.3f lam/ell %.3g floor %.3f ESS th %.0f loglam %.0f", res$acc_post,
    res$lambda_median_over_ell, res$floor_share, res$ess_theta_full_med, res$ess_log_lambda) else "")))
