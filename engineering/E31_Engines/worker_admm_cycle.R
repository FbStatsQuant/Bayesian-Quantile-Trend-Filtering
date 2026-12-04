# ADMM/QTF worker (Brantley et al. 2020, eBIC) for the E31 cycle. Usage: Rscript --vanilla worker_admm_cycle.R RUN_DIR INDEX
# Copy of Extreme_admm/worker_admm.R. Changes: config and common code from CODE/E31_Engines/; the solver file is
# qtf_lp_ebic_cycle.R; n is the task's (row$n); the eBIC settings pass through admm_effective_params(cfg, n), which
# applies the n-scaled df_tol of the final spec. The ADMM fit has no posterior interval: lo, hi, coverage and MCIW are NA.
# With cfg$admm$discard_on_failure (HQ 12-04 (c), the paper) a fit with any non-converged grid point is stored as a
# discarded replication (discarded = TRUE, estimate NA) and excluded from every average by the processing script.
options(warn = 1)
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 2L) stop("Usage: worker_admm_cycle.R RUN_DIR INDEX")
run_root <- normalizePath(args[1], mustWork = TRUE)
code_root <- file.path(run_root, "code")
source(file.path(code_root, "E31_Engines", "config_cycle.R"))
source(file.path(code_root, "E31_Engines", "common_cycle.R"))
source(file.path(code_root, "E31_Engines", "qtf_lp_ebic_cycle.R"))
validate_config(cfg)
grid <- task_grid(cfg)
index <- suppressWarnings(as.integer(args[2]))
stopifnot(!is.na(index), as.character(index) == args[2], index %in% grid$index)
row <- grid[index, , drop = FALSE]
stopifnot(row$method == "admm")

fit_admm <- function(dat, row) {
  stopifnot(length(dat$y) == row$n)
  p <- admm_effective_params(cfg, row$n)
  f <- qtf_ebic_path(dat$y, row$tau, cfg$order, p)
  settings <- list(df_tol = p$df_tol, df_tol_scaled = isTRUE(p$df_tol_scaled), lambda_min = min(p$lambda_grid),
                   lambda_max = max(p$lambda_grid), n_grid = length(p$lambda_grid),
                   discard_on_failure = isTRUE(p$discard_on_failure))
  if (isTRUE(f$discarded))
    return(list(discarded = TRUE, diag = c(f[c("path", "n_failed", "n_retried", "piqp_version")], settings)))
  list(est = f$est,
       diag = c(f[c("path", "selected", "lambda", "boundary", "n_failed", "n_retried", "piqp_version", "df_selected",
                    "at_grid_top", "at_grid_top_df_pos", "df_tol_sensitivity")], settings))
}

run_cycle_task(run_root, code_root, row, task_root_of(run_root, row), cfg, cfg$taus, fit_admm, "admm")
