# Onizuka BQTF MCMC worker for the E31 cycle (Laplace or horseshoe prior).
# Engine description (HQ P7b wording, ASCII theta, for onizuka_impl = "banded"): "Onizuka et al.'s published sampler with an exact Cholesky theta update, retaining its auxiliary updates and numerical clamps."
# Usage: Rscript --vanilla worker_onizuka_cycle.R RUN_DIR INDEX
# Copy of Extreme_Onizuka/worker_onizuka.R. With cfg$onizuka_impl = "pinned" (default) it runs the original, unchanged
# BQTF-function.R from CODE/Extreme_Onizuka/source/ (hash-pinned; NOT copied or edited here). Changes against the pinned worker:
#   - config and common code come from CODE/E31_Engines/ (config_cycle.R, common_cycle.R);
#   - n is the task's (row$n), not cfg$n (was WO:37, 39, 43);
#   - fit_onizuka returns the pointwise 0.025 and 0.975 posterior quantiles of the retained draws
#     (pattern of the air-simulation worker, worker_onizuka_lap.R:47);
#   - ESS: coda::effectiveSize of theta on cfg$onizuka$n_ess_coords equally spaced coordinates (41), retained draws;
#   - cfg$onizuka$x_mode: "index" (X = 1..n, the pinned behaviour, default) or "unit" (X = i/n; decided after the pilot);
#   - cfg$onizuka_impl = "banded": CODE/E31_Engines/BQTF-function_banded.R (Stage A, exact banded theta draw, the same
#     conditionals; aux_shape and banded_draw from cfg$onizuka). It also returns sigma^2 and the share of w at its floor, which
#     are saved in diag. Adopted by HQ (P7b) on the basis in VALIDATION_BASIS.md; no production run before HQ's go.
# The pinned sampler returns only the theta draws (mc x n): sigma^2, w, v, tau^2, gamma are not available from it.
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 2L) stop("Usage: worker_onizuka_cycle.R RUN_DIR INDEX")
run_root <- normalizePath(args[1], mustWork = TRUE)
code_root <- file.path(run_root, "code")
source(file.path(code_root, "E31_Engines", "config_cycle.R"))
source(file.path(code_root, "E31_Engines", "common_cycle.R"))
validate_config(cfg)
# Safety for batch files whose time limits assume one implementation: E31_EXPECT_IMPL (set in the Slurm file) must match the config.
if (nzchar(Sys.getenv("E31_EXPECT_IMPL"))) stopifnot("config onizuka_impl differs from the batch file's E31_EXPECT_IMPL" = identical(Sys.getenv("E31_EXPECT_IMPL"), cfg$onizuka_impl))
grid <- task_grid(cfg)
index <- suppressWarnings(as.integer(args[2]))
stopifnot(!is.na(index), as.character(index) == args[2], index %in% grid$index)
row <- grid[index, , drop = FALSE]
stopifnot(row$method %in% c("onizuka_lap", "onizuka_hs"))

# Sources a sampler file into a fresh environment. The files open with library(MASS, GIGrvg, invgamma, [Bessel,] MCMCpack).
# Bessel is used only by the VB/CVB routines; it is skipped when absent (as in Onizuka_BQTF_Individual.R). Everything else must load.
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
  q <- apply(post, 2, stats::quantile, probs = c(0.025, 0.975))   # 2 x n; type-7 quantiles, as in the interior harness
  ess_idx <- unique(as.integer(round(seq(1, n, length.out = cfg$onizuka$n_ess_coords))))
  ess <- as.numeric(coda::effectiveSize(coda::mcmc(post[, ess_idx, drop = FALSE])))
  stopifnot(length(ess) == length(ess_idx), all(is.finite(ess)))
  d <- list(sampler = fname, impl = cfg$onizuka_impl, rng_before = rng_before, theta_mid = th[, n %/% 2L],
            sig_init = cfg$onizuka$sig.init, X = cfg$onizuka$x_mode,
            ess = ess, ess_coords = ess_idx, n_retained = nrow(post))
  if (banded) {
    d$aux_shape <- cfg$onizuka$aux_shape; d$banded_draw <- cfg$onizuka$banded_draw
    d$sigma2 <- extra$sigma2[keep]; d$sigma2_mean <- mean(d$sigma2)
    d$sigma2_ess <- as.numeric(coda::effectiveSize(coda::mcmc(d$sigma2)))
    d$w_floor_mean <- mean(extra$w_floor[keep]); d$w_floor_max <- max(extra$w_floor[keep])
    d$w_ceil_mean <- mean(extra$w_ceil[keep]); d$v_floor_mean <- mean(extra$v_floor[keep])
    # HS only: share of retained sweeps with the global scale tau^2 at its clamp [1e-5, 1e5] (the other smoothing cap; decision (d))
    if (!is.null(extra$tau2)) { d$tau2_floor_share <- mean(extra$tau2[keep] <= 1e-5 * (1 + 1e-9)); d$tau2_ceil_share <- mean(extra$tau2[keep] >= 1e5 * (1 - 1e-9)) }
    d$not_returned_by_sampler <- character(0)
  } else d$not_returned_by_sampler <- c("sigma2", "w", "v", "tau2", "gamma", "nu", "xi")
  list(est = colMeans(post), lo = q[1, ], hi = q[2, ], diag = d)
}

run_cycle_task(run_root, code_root, row, task_root_of(run_root, row), cfg, cfg$taus, fit_onizuka, row$method)
