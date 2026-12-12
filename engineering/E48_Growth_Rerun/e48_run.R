# E48 runner: one grouped H+P2 fit (one chain) of the growth application per call (one task = sex x tau).
# Usage: Rscript --vanilla e48_run.R CODE MANIFEST OUTDIR IDX
#   CODE     = run snapshot built by e48_stage.sh (H, the H01 kernel, harness_priors.R, E33 air_run.R, the E48 folder, fdgs.csv)
#   MANIFEST = CSV: task,sex,tau,chain,iter,burn,kappa,n_prior,scale,line_c
#              n_prior "G" (default: n = number of grid points in b0 n^-3 and ell_n) or "N" (number of children);
#              scale "cm" (heights as measured, the paper's fits) or "std" (standardised by mean/SD, mapped back)
#   IDX      = 1-based manifest row (= SLURM_ARRAY_TASK_ID)
# Sampler: gibbs_grp (gibbs_grp.R), the grouped port of H restricted to the H+P2 path; settings = E33 air_fit()'s base_args (prior_scale
# "none", k = 2, square-root metric, line draws 40 / c = 1.1 frozen at burn-in end, ASIS "fixed", warm 200, init "data", sigma ~ IG(.1, .1)
# learned), P2 = Gamma(1, b0 n^-3) on [ell_n, Inf), b0 = 1 (harness_priors.R), ell_n = kappa n^(5/2). Chain c starts at LAMBDA_MULT[c+1] ell_n.
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 4L)
code <- normalizePath(args[1], mustWork = TRUE); man <- read.csv(args[2], stringsAsFactors = FALSE); out <- args[3]; idx <- as.integer(args[4])
stopifnot(idx >= 1L, idx <= nrow(man), !anyDuplicated(man$task)); task <- as.list(man[idx, ]); dir.create(out, showWarnings = FALSE, recursive = TRUE)
f_out <- file.path(out, paste0(task$task, ".rds")); if (file.exists(f_out)) quit(status = 0L)
stopifnot(task$sex %in% c("boy", "girl"), task$n_prior %in% c("G", "N"), task$scale %in% c("cm", "std"), task$burn > 200L, task$iter > task$burn,
          requireNamespace("coda", quietly = TRUE))
t_start <- proc.time()[["elapsed"]]
e48 <- file.path(code, "engineering", "E48_Growth_Rerun")
source(file.path(e48, "gibbs_grp.R")); source(file.path(e48, "e48_common.R"))
md5 <- e48_load_H(code, kappa = as.numeric(task$kappa)); t_load <- proc.time()[["elapsed"]] - t_start
TAU <- as.numeric(task$tau); stopifnot(any(abs(E48_TAUS - TAU) < 1e-12))
csv <- file.path(code, "applications", "Growth", "data", "fdgs.csv")
dat <- e48_growth_data(csv, task$sex)
n <- dat$G; tau <- TAU; seed <- 0L; order <- 2L                              # loading H overwrote n, tau, seed, order (all passed explicitly below)
np <- if (task$n_prior == "G") dat$G else dat$N
run <- e48_fit_one(dat, TAU, as.integer(task$chain), as.integer(task$iter), as.integer(task$burn), as.numeric(task$line_c), task$n_prior, task$scale)
stopifnot("fit's ell_n is not kappa n^2.5" = isTRUE(all.equal(run$ell, as.numeric(task$kappa) * np^2.5)))
res <- list(task = task, sex = task$sex, tau = TAU, kappa = as.numeric(task$kappa), n_prior = task$n_prior, n_prior_value = np, scale = task$scale,
  N = dat$N, G = dat$G, x = dat$x, y = dat$y, age = dat$age, g = dat$g, data_sha256 = unname(tools::sha256sum(csv)),
  ell = run$ell, lambda_start = run$lambda_start, prior_args = run$prior_args, prior_rate = 1 * np^-3, chain_seed = run$chain_seed,
  alt_prior = list(G = c(rate = dat$G^-3, ell = as.numeric(task$kappa) * dat$G^2.5), N = c(rate = dat$N^-3, ell = as.numeric(task$kappa) * dat$N^2.5)),
  center = run$center, scale_sd = run$scale, md5 = md5, load_seconds = t_load,
  host = Sys.info()[["nodename"]], slurm_job = Sys.getenv("SLURM_JOB_ID"), R = R.version.string,
  cpu_model = tryCatch(sub("^[^:]*:[[:space:]]*", "", grep("^model name", readLines("/proc/cpuinfo"), value = TRUE)[1]), error = function(e) NA_character_),
  snapshot = tryCatch(readLines(file.path(code, "SNAPSHOT"))[1], error = function(e) NA_character_))
if (inherits(run$fit, "error")) {
  res$error <- conditionMessage(run$fit)
} else {
  S <- tryCatch(e48_summarise(run, dat, TAU, as.integer(task$iter), as.integer(task$burn), run$center, run$scale), error = function(e) e)
  if (inherits(S, "error")) {                                                  # never lose a long chain to a summary bug
    f <- run$fit; res <- c(res, list(error = paste("post-processing:", conditionMessage(S)),
      fallback = list(theta_thin = run$center + run$scale * f$theta[seq.int(THIN_E48, nrow(f$theta), by = THIN_E48), , drop = FALSE],
                      lambda = f$lambda, sigma = f$sigma, acc_post = f$acc_post, line_q = f$line_q)))
  } else res <- c(res, list(error = NA_character_), S)
  res$fit_seconds <- run$seconds
}
res$total_seconds <- proc.time()[["elapsed"]] - t_start
saveRDS(res, paste0(f_out, ".tmp")); file.rename(paste0(f_out, ".tmp"), f_out)
cat(sprintf("%s | %s tau %.1f kappa %g n_prior %s (%d) scale %s | %s\n", task$task, task$sex, TAU, res$kappa, task$n_prior, np, task$scale,
  if (!is.na(res$error)) paste("ERROR:", res$error) else sprintf(
    "total %.0f s (fit %.0f) | frac below %.4f | ell %.4g lam med %.4g = %.3g ell, floor share %.3f | sigma %.4g | acc %.3f | ESS log-lam %.0f | line_q %d",
    res$total_seconds, res$fit_seconds, res$frac_below, res$ell, res$lambda_median, res$lambda_median_over_ell, res$floor_share, res$sigma_mean,
    res$acc_post, res$ess_log_lambda, res$line_q)))
