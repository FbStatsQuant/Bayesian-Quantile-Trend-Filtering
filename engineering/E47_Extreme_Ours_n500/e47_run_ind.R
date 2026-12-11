# E47 (Felipe 12-11 via HQ): extreme upper quantiles, OUR individual sampler only, n = 500, k = 2, tau in {.90,.93,.96,.97,.98,.99}, seeds 1-100,
# VS/S x Normal/Mixed/Beta, at kappa = 1e-3 (P16) and 1e-4. One H+P2 fit per call, exactly as E39's H branch (e39_run.R, e2ced038):
# E33 air_run.R library (air_load_H / air_fit / air_summarise), prior P2 with the floor constant kappa (global KAPPA, set after loading H; asserted
# ell_n = kappa n^2.5 before and after), 30k/10k, 1 chain, sigma learned, line_c 1.1. Changes vs e39_run.R's H branch:
#   - kappa comes from the manifest (1e-3 or 1e-4), not a runner constant;
#   - DATA: the published extreme-campaign data, regenerated with the generator joint_run.R uses (interior Individual_Sampler_PMALA_Augmented.R
#     simulate_data); on every task y and truth are also checked identical() to the published individual campaign generator
#     (experiments/extreme_quantiles/packages/Extreme_Individual/common_extreme.R simulate_extreme). e47_ycheck.R verified all 3,600 cells;
#   - chain seed: 60001 + 1000 seed + 7 cellcode (cellcode = 100 baseline + 10 noise + level index), the same at both kappa (paired);
#   - stores est, lo, hi (crossings across the 6 individual fits are counted reader-side).
# Usage:  Rscript --vanilla e47_run_ind.R CODE MANIFEST OUT INDEX       MANIFEST: task,kappa,baseline,noise,tau,seed
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 4L)
code <- normalizePath(args[1], mustWork = TRUE); man <- read.csv(args[2], stringsAsFactors = FALSE); out <- args[3]; idx <- as.integer(args[4])
stopifnot(idx >= 1L, idx <= nrow(man), !anyDuplicated(man$task)); task <- as.list(man[idx, ]); dir.create(out, showWarnings = FALSE, recursive = TRUE)
f_out <- file.path(out, paste0(task$task, ".rds")); if (file.exists(f_out)) quit(status = 0L)
TAUS <- c(.90, .93, .96, .97, .98, .99); NN <- 500L
stopifnot(task$kappa %in% c(1e-3, 1e-4), task$baseline %in% c("VS", "S"), task$noise %in% c("Normal", "Mixed", "Beta"), task$seed %in% 1:100,
          sum(abs(TAUS - task$tau) < 1e-12) == 1L)
t_start <- proc.time()[["elapsed"]]
seed <- as.integer(task$seed); tau <- TAUS[abs(TAUS - task$tau) < 1e-12]; kap <- as.numeric(task$kappa)
# ---- data (published extreme campaign) ----
gen_from <- function(path) { ex <- Filter(function(e) is.call(e) && identical(e[[1L]], quote(`<-`)) && identical(e[[2L]], quote(simulate_data)),
  as.list(parse(path, keep.source = FALSE))); stopifnot(length(ex) == 1L); env <- new.env(parent = globalenv()); eval(ex[[1L]], env); env$simulate_data }
genA <- gen_from(file.path(code, "experiments/interior_quantiles/individual_nots_20261003/source/Individual_Sampler_PMALA_Augmented.R"))
dA <- genA(seed = seed, n = NN, tau = tau, baseline_id = task$baseline, noise_id = task$noise)
envB <- new.env(parent = globalenv()); sys.source(file.path(code, "experiments/extreme_quantiles/packages/Extreme_Individual/common_extreme.R"), envir = envB)
dB <- envB$simulate_extreme(seed, NN, task$baseline, task$noise, tau)
y <- dA$y; truth <- unname(dA$truth)
stopifnot("y differs from the published individual campaign" = identical(y, dB$y), "truth differs from the published individual campaign" = identical(truth, unname(dB$truth[, 1L])),
          length(y) == NN, length(truth) == NN)
md5v <- function(v) { f <- tempfile(); on.exit(unlink(f)); con <- file(f, "wb"); writeBin(as.numeric(v), con); close(con); unname(tools::md5sum(f)) }
res <- list(task = task, method = "H", n = NN, kappa = kap, y_md5 = md5v(y), truth_md5 = md5v(truth), host = Sys.info()[["nodename"]],
            slurm_nodelist = Sys.getenv("SLURM_JOB_NODELIST"), cpu_model = tryCatch(sub("^[^:]*:[[:space:]]*", "", grep("^model name", readLines("/proc/cpuinfo"), value = TRUE)[1]), error = function(e) NA_character_),
            R = R.version.string)
metr <- function(est, lo, hi) c(MSE = mean((est - truth)^2), MAD = mean(abs(est - truth)), coverage = mean(truth >= lo & truth <= hi), MCIW = mean(hi - lo))
# ---- H (verbatim logic of e39_run.R's H branch, kappa from the manifest) ----
ar <- file.path(code, "engineering", "E33_Air_Sampler", "air_run.R"); lines <- readLines(ar); main_at <- grep("^# ---- Main", lines)
stopifnot(length(main_at) == 1L); eval(parse(text = lines[seq_len(main_at - 1L)]), envir = globalenv())
md5 <- air_load_H(code); instrument_H(); t_load <- proc.time()[["elapsed"]] - t_start
assign("KAPPA", kap, envir = globalenv())
# loading H overwrites the globals n, tau, seed, order (FIX 12-10): restore them; tau is passed explicitly
n <- NN; tau <- TAUS[abs(TAUS - task$tau) < 1e-12]; seed <- as.integer(task$seed); order <- 2L
stopifnot(identical(n, NN), identical(seed, as.integer(task$seed)), isTRUE(all.equal(tau, as.numeric(task$tau))))
stopifnot(isTRUE(all.equal(ell_n(NN, 2L), kap * NN^2.5)), isTRUE(all.equal(air_prior_args("P2", NN, 2L)$floor_kappa, kap)))
cellcode <- match(task$baseline, c("VS", "S")) * 100L + match(task$noise, c("Normal", "Mixed", "Beta")) * 10L + match(tau, TAUS)
chain_seed <- 60001L + 1000L * seed + 7L * cellcode
run <- air_fit(y, tau, "P2", 0L, 30000L, 10000L, chain_seed, 1.1)
stopifnot("fit's ell_n is not kappa n^2.5" = isTRUE(all.equal(run$ell, kap * NN^2.5)))
res <- c(res, list(tau_fitted = tau, chain_seed = chain_seed, ell = run$ell, lambda_start = run$lambda_start, prior_args = run$prior_args,
                   md5 = md5, load_seconds = t_load, timing = run$timing, fit_seconds = run$timing$call_seconds))
if (inherits(run$fit, "error")) res$error <- conditionMessage(run$fit) else {
  S <- tryCatch(air_summarise(run, y, tau, "sim", 30000L, 10000L), error = function(e) e)
  if (inherits(S, "error")) res$error <- paste("post-processing:", conditionMessage(S)) else {
    res <- c(res, list(error = NA_character_, metrics = metr(S$est, S$lo, S$hi), est = S$est, lo = S$lo, hi = S$hi, acc_post = S$acc_post, ess_theta_full_med = S$ess_theta_full_med,
      ess_log_lambda = S$ess_log_lambda, lambda_median = S$lambda_median, lambda_median_over_ell = S$lambda_median_over_ell,
      floor_share = S$floor_share, line_q = S$line_q, sigma_median = S$sigma_median, n_sigma_guard = S$n_sigma_guard))
  }
}
res$total_seconds <- proc.time()[["elapsed"]] - t_start
saveRDS(res, paste0(f_out, ".tmp")); file.rename(paste0(f_out, ".tmp"), f_out)
m <- res$metrics
cat(sprintf("%s | H k%.0e %s %s tau %.2f s%d | %s\n", task$task, kap, task$baseline, task$noise, tau, seed,
  if (!is.na(res$error)) paste("ERROR:", res$error) else sprintf("MSE %.4g cov %.3f | fit %.0f s | acc %.3f lam/ell %.3g floor %.3f ESS th %.0f loglam %.0f",
    m[["MSE"]], m[["coverage"]], res$fit_seconds, res$acc_post, res$lambda_median_over_ell, res$floor_share, res$ess_theta_full_med, res$ess_log_lambda)))
