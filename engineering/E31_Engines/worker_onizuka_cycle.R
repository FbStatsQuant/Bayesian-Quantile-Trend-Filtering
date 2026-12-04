# Onizuka BQTF MCMC worker for the E31 cycle (Laplace or horseshoe prior).
# Usage: Rscript --vanilla worker_onizuka_cycle.R RUN_DIR INDEX
# Copy of Extreme_Onizuka/worker_onizuka.R. It runs the original, unchanged BQTF-function.R from
# CODE/Extreme_Onizuka/source/ (hash-pinned; NOT copied or edited here). Changes against the pinned worker:
#   - config and common code come from CODE/E31_Engines/ (config_cycle.R, common_cycle.R);
#   - n is the task's (row$n), not cfg$n (was WO:37, 39, 43);
#   - fit_onizuka returns the pointwise 0.025 and 0.975 posterior quantiles of the retained draws
#     (pattern of the air-simulation worker, worker_onizuka_lap.R:47);
#   - ESS: coda::effectiveSize of theta on cfg$onizuka$n_ess_coords equally spaced coordinates (41), retained draws;
#   - cfg$onizuka$x_mode: "index" (X = 1..n, the pinned behaviour, default) or "unit" (X = i/n; PENDING FELIPE (d)).
# The pinned sampler returns only the theta draws (mc x n): it does not return sigma^2, w, v, tau^2 or gamma.
# So ESS and the floor share of w for those quantities are NOT available without editing the pinned file.
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 2L) stop("Usage: worker_onizuka_cycle.R RUN_DIR INDEX")
run_root <- normalizePath(args[1], mustWork = TRUE)
code_root <- file.path(run_root, "code")
source(file.path(code_root, "E31_Engines", "config_cycle.R"))
source(file.path(code_root, "E31_Engines", "common_cycle.R"))
validate_config(cfg)
grid <- task_grid(cfg)
index <- suppressWarnings(as.integer(args[2]))
stopifnot(!is.na(index), as.character(index) == args[2], index %in% grid$index)
row <- grid[index, , drop = FALSE]
stopifnot(row$method %in% c("onizuka_lap", "onizuka_hs"))

load_bqtf <- function(code_root) {
  env <- new.env(parent = globalenv())
  # The file opens with library(MASS, GIGrvg, invgamma, Bessel, MCMCpack). Bessel is used only by the
  # VB/CVB routines; it is skipped when absent (as in Onizuka_BQTF_Individual.R). Everything else must load.
  env$library <- function(package, ...) {
    pkg <- as.character(substitute(package))
    if (pkg == "Bessel" && !requireNamespace(pkg, quietly = TRUE)) return(invisible(NULL))
    suppressPackageStartupMessages(base::library(pkg, character.only = TRUE))
  }
  sys.source(file.path(code_root, "Extreme_Onizuka", "source", "BQTF-function.R"), envir = env)
  env
}

fit_onizuka <- function(dat, row) {
  n <- row$n
  stopifnot(length(dat$y) == n)
  env <- load_bqtf(code_root)
  fname <- c(onizuka_lap = "BQTF.MCMC.Lap.multi", onizuka_hs = "BQTF.MCMC.HS.multi")[[row$method]]
  Xloc <- if (identical(cfg$onizuka$x_mode, "unit")) seq_len(n) / n else seq_len(n)
  set.seed(row$seed + cfg$sampler_seed_offset)
  rng_before <- .Random.seed
  th <- env[[fname]](X = Xloc, Y = dat$y, TForder = cfg$order, pp = row$tau,
                     mc = cfg$mcmc_iter, sparse = cfg$onizuka$sparse, sig.init = cfg$onizuka$sig.init)
  stopifnot(is.matrix(th), identical(dim(th), c(cfg$mcmc_iter, n)))
  post <- th[seq.int(cfg$mcmc_burn + 1L, cfg$mcmc_iter), , drop = FALSE]
  stopifnot(all(is.finite(post)))
  q <- apply(post, 2, stats::quantile, probs = c(0.025, 0.975))   # 2 x n; type-7 quantiles, as in the interior harness
  ess_idx <- unique(as.integer(round(seq(1, n, length.out = cfg$onizuka$n_ess_coords))))
  ess <- as.numeric(coda::effectiveSize(coda::mcmc(post[, ess_idx, drop = FALSE])))
  stopifnot(length(ess) == length(ess_idx), all(is.finite(ess)))
  list(est = colMeans(post), lo = q[1, ], hi = q[2, ],
       diag = list(sampler = fname, rng_before = rng_before, theta_mid = th[, n %/% 2L],
                   sig_init = cfg$onizuka$sig.init, X = cfg$onizuka$x_mode,
                   ess = ess, ess_coords = ess_idx, n_retained = nrow(post),
                   not_returned_by_sampler = c("sigma2", "w", "v", "tau2", "gamma", "nu", "xi")))
}

run_cycle_task(run_root, code_root, row, task_root_of(run_root, row), cfg, cfg$taus, fit_onizuka, row$method)
