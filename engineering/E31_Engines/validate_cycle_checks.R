# Static equivalence checks for the E31 engine cycle. NOT YET RUN: a check script for NOTS, run from a code snapshot
# directory that holds E31_Engines/ (this folder) and Extreme_Individual/source/ (the pinned PMALA source file, from which only
# the simulate_data definition is parsed out; its .cpp sibling is not needed). Extension of Extreme_Individual/validate_checks.R:
# 1. simulate_extreme() (verbatim copy in common_cycle.R) reproduces simulate_data() exactly, same response and
#    same truth, at n in {500, 1000, 2000}, the interior tau set, baselines VS and S, all three noise families
#    (HQ 12-04: all three are in the cycle), seeds 1-3. The pinned check covered n = 500 and the extreme tau only.
# 2. The cycle config validates, and the task grid carries n and noise as columns with the expected size.
# 3. admm_effective_params(): the final spec: 25-point grids, exp(0..12) at n = 500 and exp(1..13) at n >= 1000 (HQ O17/E34), df_tol = 1e-6 (500/n)^2 (a separate
#    switch from the grid), no run-time discard, retry cap 300,000 (HQ O17/E34).
# 4. Reports the solver and sampler package versions.
# Cost: dominated by the Mixed noise at n = 2000 (simulate_data solves n root problems per tau); a few minutes.
options(warn = 1)
source("E31_Engines/config_cycle.R"); source("E31_Engines/common_cycle.R"); source("E31_Engines/qtf_lp_ebic_cycle.R")
# The reference generator: simulate_data() is extracted from the pinned PMALA source by parsing the file (nothing is executed
# except that one function definition), as the E-T21 harness runner does. Sourcing or evaluating the whole file is not possible
# here: its preamble calls .script_dir() and needs prox_admm_metric.cpp next to it, which this check does not use.
gen_src <- file.path("Extreme_Individual", "source", "Individual_Sampler_PMALA_Augmented.R")
defs <- parse(gen_src, keep.source = FALSE)
gen <- Filter(function(e) is.call(e) && identical(e[[1L]], quote(`<-`)) && identical(e[[2L]], quote(simulate_data)), as.list(defs))
stopifnot(length(gen) == 1L)
ref_env <- new.env(parent = globalenv()); eval(gen[[1L]], ref_env)
ind <- list(env = ref_env)

# 1. Generator identity.
ns_check <- c(500L, 1000L, 2000L); taus_check <- c(0.05, 0.25, 0.50, 0.75, 0.95)
stopifnot(identical(cfg$taus, taus_check), identical(cfg$ns, ns_check))
n_cases <- 0L
for (b in c("VS", "S")) for (nz in c("Normal", "Beta", "Mixed")) for (n in ns_check) for (s in 1:3) {
  mine <- simulate_extreme(s, n, b, nz, taus_check)
  for (t in taus_check) {
    ref <- ind$env$simulate_data(s, n, t, b, nz)
    stopifnot(identical(mine$y, ref$y), identical(unname(mine$truth[, tau_label(t)]), ref$truth),
              identical(mine$baseline, ref$baseline))
    n_cases <- n_cases + 1L
  }
}
cat("CHECK_OK simulate_extreme == Individual simulate_data (y, baseline and truth),", n_cases,
    "cases = 2 baselines x 3 noises x 3 n x 3 seeds x 5 taus\n")

# 2. Config and task grid.
validate_config(cfg)
g <- task_grid(cfg)
stopifnot(c("n", "noise", "tau", "seed", "method", "baseline", "index") %in% names(g), is.integer(g$n),
          nrow(g) == length(cfg$seeds) * length(cfg$taus) * length(cfg$noises) * length(cfg$ns) *
                     length(cfg$baselines) * length(cfg$methods), identical(g$index, seq_len(nrow(g))),
          identical(sort(unique(g$n)), sort(cfg$ns)), !anyDuplicated(g[c("method", "baseline", "noise", "n", "tau", "seed")]))
stopifnot(!anyDuplicated(vapply(seq_len(nrow(g)), function(i) task_root_of("R", g[i, ]), character(1))))
validate_config(cfg, production = TRUE)          # the HQ 12-04 / P7b spec is the production default
stopifnot(identical(cfg$noises, c("Normal", "Beta", "Mixed")), isTRUE(cfg$noise_decided), cfg$mcmc_iter == 8000L, cfg$mcmc_burn == 2000L,
          identical(cfg$onizuka$sig.init, c(1, 1)), identical(cfg$seeds, 1:100), identical(cfg$onizuka$x_mode, "index"),
          identical(cfg$onizuka_impl, "banded"), cfg$onizuka$aux_shape == 0.5,
          isTRUE(cfg$admm$df_tol_scaled), identical(cfg$admm$discard_on_failure, FALSE), cfg$admm$piqp_retry_max_iter == 300000L,
          isTRUE(cfg$admm$rescue_scale_cost), cfg$admm$piqp_rescue_max_iter == 50000L, isTRUE(cfg$admm$grid_extend))   # HQ 12-11 (E42 fix)
stopifnot(inherits(try(validate_config(modifyList(cfg, list(onizuka_impl = "banded", onizuka = modifyList(cfg$onizuka, list(aux_shape = 1)))), production = TRUE), silent = TRUE), "try-error"))
cat("CHECK_OK cycle config valid and carries the HQ spec; task grid", nrow(g), "rows with n and noise columns; production refuses shape-1 Onizuka\n")

# 3. ADMM: final spec (25-point grid exp(0..12), df_tol scaled by (500/n)^2, no run-time discard, retry cap 300,000).
for (n in ns_check) {
  p1 <- admm_effective_params(cfg, n)
  lg <- if (n == 500L) seq(0, 12, by = 0.5) else seq(1, 13, by = 0.5)       # HQ O17/E34: the grid by n
  stopifnot(isTRUE(all.equal(p1$df_tol, 1e-6 * (500 / n)^2)), isTRUE(all.equal(p1$lambda_grid, exp(lg))),
            length(p1$lambda_grid) == 25L, identical(p1$discard_on_failure, FALSE), p1$ebic_gamma == 1)
}
cfg_old <- cfg; cfg_old$admm$df_tol_scaled <- FALSE
stopifnot(isTRUE(all.equal(admm_effective_params(cfg_old, 2000L)$df_tol, 1e-6)))     # scaling is a separate switch from the grid
cat("CHECK_OK ADMM df_tol = 1e-6 (500/n)^2, 25-point grids exp(0..12) at n = 500 and exp(1..13) at n >= 1000, no run-time discard, retry cap 300,000; the scaling is independent of the grid\n")

# 4. Versions.
cat("VERSIONS piqp", as.character(packageVersion("piqp")), "| GIGrvg", as.character(packageVersion("GIGrvg")),
    "| invgamma", as.character(packageVersion("invgamma")), "| MCMCpack", as.character(packageVersion("MCMCpack")),
    "| coda", as.character(packageVersion("coda")), "\n")
cat("VALIDATE_CYCLE_CHECKS_SUCCESS\n")
