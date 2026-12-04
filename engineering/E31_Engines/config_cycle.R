# E31 cycle config for the Onizuka (Laplace, HS) and ADMM engines. Copy of
# experiments/extreme_quantiles/packages/Extreme_Individual/config.R, unpinned for the 12-06/12-07 cycle:
# interior tau, n as a per-task column, noise taken from the task grid, cycle validate_config.
# The pinned original is untouched. PMALA is not part of this config (individual fits of the two
# engines only); the methods are the three engine arms.
cfg <- list(
  schema_version = 2L, campaign = "e31_engines_cycle", validation = FALSE,
  seeds = 1:100,
  ns = c(500L, 1000L, 2000L),                   # n is a task-grid column, not a scalar (audit item 1)
  baselines = c("VS", "S"),
  noises = "Normal",                            # PENDING FELIPE: placeholder only, the noise family is not decided
  noise_decided = FALSE,                        # set TRUE only after Felipe fixes cfg$noises; production checks require it
  taus = c(0.05, 0.25, 0.50, 0.75, 0.95),       # interior set
  methods = c("admm", "onizuka_lap", "onizuka_hs"),
  order = 2L,                                   # k = 2 (third differences)
  mcmc_iter = 10000L, mcmc_burn = 3000L,        # Onizuka: total sweeps, discarded burn-in. PENDING FELIPE (b): 8000/2000 or 10000/3000
  sampler_seed_offset = 1000L,                  # data RNG seed s, MCMC RNG seed s + 1000
  onizuka = list(sig.init = c(1, 1), sparse = FALSE,
                 x_mode = "index",              # "index": X = 1..n (pinned behaviour). "unit": X = i/n. PENDING FELIPE (d)
                 n_ess_coords = 41L),           # ESS is computed on this many equally spaced coordinates of theta
  admm = list(
    lambda_grid = exp(seq(-6, 10, by = 0.25)),  # package grid: 65 values, 0.0025 to 22026. PENDING FELIPE (c): or the paper's 25-point spec
    ebic_gamma = 1,
    df_tol = 1e-6,                              # package value, calibrated at n = 500
    piqp_tol = 1e-9, piqp_max_iter = 5000L, piqp_retry_max_iter = 50000L),
  admm_ncal = FALSE,                            # FALSE: package behaviour, unchanged. TRUE: df_tol = 1e-6 (500/n)^2 and the grid below
  admm_ncal_grid = exp(seq(-6, 13, by = 0.25)), # same start and step as the package grid, extended to exp(13): 77 values
  admm_ncal_n_ref = 500L,                       # n at which df_tol = 1e-6 was calibrated
  concurrency = 400L
)

# Cycle validation. production = TRUE additionally requires the noise decision to be recorded and the
# package settings (65-point grid, 10000/3000 sweeps unless ncal) to be intact; batch_table() calls it.
validate_config <- function(x, production = FALSE) {
  stopifnot(identical(x$taus, c(0.05, 0.25, 0.50, 0.75, 0.95)),
    length(x$ns) >= 1L, !anyDuplicated(x$ns), all(x$ns %in% c(500L, 1000L, 2000L)), is.integer(x$ns),
    length(x$baselines) >= 1L, all(x$baselines %in% c("VS", "S")), !anyDuplicated(x$baselines),
    length(x$noises) >= 1L, all(x$noises %in% c("Normal", "Beta", "Mixed")), !anyDuplicated(x$noises),
    length(x$methods) >= 1L, all(x$methods %in% c("admm", "onizuka_lap", "onizuka_hs")), !anyDuplicated(x$methods),
    x$order == 2L, x$mcmc_iter > x$mcmc_burn, x$mcmc_burn >= 1L, x$sampler_seed_offset == 1000L,
    length(x$seeds) >= 1L, !anyDuplicated(x$seeds), all(x$seeds >= 1L),
    all(x$admm$lambda_grid > 0), !is.unsorted(x$admm$lambda_grid, strictly = TRUE), x$admm$ebic_gamma == 1,
    is.logical(x$admm_ncal), length(x$admm_ncal) == 1L, !is.na(x$admm_ncal),
    all(x$admm_ncal_grid > 0), !is.unsorted(x$admm_ncal_grid, strictly = TRUE),
    isTRUE(max(x$admm_ncal_grid) >= exp(13) * (1 - 1e-12)), x$admm_ncal_n_ref == 500L,
    x$onizuka$x_mode %in% c("index", "unit"), x$onizuka$n_ess_coords >= 2L,
    is.logical(x$noise_decided), length(x$noise_decided) == 1L, x$concurrency == 400L)
  if (isTRUE(production)) stopifnot(
    "noise family is PENDING FELIPE: set cfg$noises and cfg$noise_decided = TRUE" = isTRUE(x$noise_decided),
    "production seeds are 1:100" = identical(x$seeds, 1:100),
    "production run needs the package grid when admm_ncal = FALSE" = isTRUE(x$admm_ncal) || length(x$admm$lambda_grid) == 65L,
    identical(x$onizuka$sig.init, c(1, 1)), !x$onizuka$sparse)
  invisible(TRUE)
}

# One global index per task. Seed varies fastest, then tau, noise, n, baseline, method. The noise and n
# columns come from cfg; nothing downstream reads a scalar n or a hard-wired noise.
task_grid <- function(x) {
  g <- expand.grid(seed = x$seeds, tau = x$taus, noise = x$noises, n = x$ns, baseline = x$baselines,
                   method = x$methods, stringsAsFactors = FALSE)
  g$n <- as.integer(g$n)
  g$index <- seq_len(nrow(g))
  g[c("index", "method", "baseline", "noise", "n", "tau", "seed")]
}
method_folder <- c(admm = "Extreme_admm", onizuka_lap = "Extreme_Onizuka", onizuka_hs = "Extreme_Onizuka")
task_root_of <- function(run_root, row) file.path(run_root, "tasks", row$method, row$baseline, row$noise,
  sprintf("n_%04d", row$n), sprintf("tau_%.2f", row$tau), sprintf("seed_%03d", row$seed))

# Slurm time limits by method and n. n = 500 are the values of the pinned package (CFG:60). The larger n have no
# measured run time yet: NA until a pilot sets them (audit item 2; n = 2000 budget is PENDING FELIPE (e)).
time_limits <- list(
  admm        = c(`500` = "01:00:00", `1000` = NA_character_, `2000` = NA_character_),
  onizuka_lap = c(`500` = "08:00:00", `1000` = NA_character_, `2000` = NA_character_),
  onizuka_hs  = c(`500` = "08:00:00", `1000` = NA_character_, `2000` = NA_character_))
mem_limits <- c(admm = "2G", onizuka_lap = "4G", onizuka_hs = "4G")   # n = 2000 Onizuka: th matrix 160 MB plus dense copies; confirm in the pilot

# One batch per (method, n). The method is the slowest grid factor, then baseline, then n, so one (method, n)
# pair spans one index range per baseline; "ranges" lists them as "a-b,c-d".
batch_table <- function(x, production = TRUE) {
  validate_config(x, production = production)
  g <- task_grid(x)
  rows <- list()
  for (m in x$methods) for (n in x$ns) {
    tl <- time_limits[[m]][[as.character(n)]]
    if (is.na(tl)) stop("Time limit for ", m, " at n = ", n, " is not set: needs a pilot (audit item 2); n = 2000 budget PENDING FELIPE (e)")
    idx <- g$index[g$method == m & g$n == n]
    brk <- c(0L, which(diff(idx) != 1L), length(idx))
    ranges <- paste(vapply(seq_len(length(brk) - 1L), function(i) {
      a <- idx[brk[i] + 1L]; b <- idx[brk[i + 1L]]; if (a == b) as.character(a) else paste0(a, "-", b)
    }, character(1)), collapse = ",")
    rows[[length(rows) + 1L]] <- data.frame(batch = length(rows) + 1L, method = m, n = n, tasks = length(idx),
      ranges = ranges, time = tl, mem = mem_limits[[m]], job_name = paste0("e31_", m, "_n", n))
  }
  do.call(rbind, rows)
}
