# Static equivalence checks for the E31 engine cycle. NOT YET RUN: a check script for NOTS, run from a code snapshot
# directory that holds E31_Engines/ (this folder) and Extreme_Individual/source/ (the pinned PMALA source, which
# defines simulate_data). Extension of Extreme_Individual/validate_checks.R:
# 1. simulate_extreme() (verbatim copy in common_cycle.R) reproduces simulate_data() exactly, same response and
#    same truth, at n in {500, 1000, 2000}, the interior tau set, baselines VS and S, all three noise families
#    (the cycle noise is not decided), seeds 1-3. The pinned check covered n = 500 and the extreme tau only.
# 2. The cycle config validates, and the task grid carries n and noise as columns with the expected size.
# 3. admm_effective_params(): flag FALSE gives the package settings, flag TRUE gives df_tol = 1e-6 (500/n)^2 and a
#    grid reaching exp(13).
# 4. Reports the solver and sampler package versions.
# Cost: dominated by the Mixed noise at n = 2000 (simulate_data solves n root problems per tau); a few minutes.
options(warn = 1)
source("E31_Engines/config_cycle.R"); source("E31_Engines/common_cycle.R"); source("E31_Engines/qtf_lp_ebic_cycle.R")
load_defs <- function(dir, file) {
  old <- setwd(dir); on.exit(setwd(old))
  lines <- readLines(file, warn = FALSE); main <- grep("^# ---- Main", lines); stopifnot(length(main) == 1L)
  env <- new.env(parent = globalenv()); eval(parse(text = lines[seq_len(main - 1L)]), envir = env)
  list(env = env)
}
ind <- load_defs("Extreme_Individual/source", "Individual_Sampler_PMALA_Augmented.R")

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
stopifnot(inherits(try(validate_config(cfg, production = TRUE), silent = TRUE), "try-error"))   # noise is PENDING FELIPE
cat("CHECK_OK cycle config valid; task grid", nrow(g), "rows with n and noise columns; production check refuses the undecided noise\n")

# 3. ADMM calibration flag.
p0 <- admm_effective_params(cfg, 2000L)
stopifnot(identical(p0, cfg$admm))
cfg_on <- modifyList(cfg, list(admm_ncal = TRUE))
for (n in ns_check) {
  p1 <- admm_effective_params(cfg_on, n)
  stopifnot(isTRUE(all.equal(p1$df_tol, 1e-6 * (500 / n)^2)), isTRUE(all.equal(max(p1$lambda_grid), exp(13))),
            all(cfg$admm$lambda_grid %in% p1$lambda_grid), p1$ebic_gamma == cfg$admm$ebic_gamma)
}
cat("CHECK_OK admm_ncal = FALSE keeps the package settings; TRUE gives df_tol = 1e-6 (500/n)^2 and a grid to exp(13)\n")

# 4. Versions.
cat("VERSIONS piqp", as.character(packageVersion("piqp")), "| GIGrvg", as.character(packageVersion("GIGrvg")),
    "| invgamma", as.character(packageVersion("invgamma")), "| MCMCpack", as.character(packageVersion("MCMCpack")),
    "| coda", as.character(packageVersion("coda")), "\n")
cat("VALIDATE_CYCLE_CHECKS_SUCCESS\n")
