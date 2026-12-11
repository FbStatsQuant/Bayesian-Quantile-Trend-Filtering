# E31 cycle config for the Onizuka (Laplace, HS) and ADMM engines. Copy of
# experiments/extreme_quantiles/packages/Extreme_Individual/config.R, unpinned for the 12-06/12-07 cycle:
# interior tau, n as a per-task column, noise taken from the task grid, cycle validate_config.
# The pinned original is untouched. PMALA is not part of this config (individual fits of the two
# engines only); the methods are the three engine arms.
# Spec (HQ 12-04, the paper's own design, paper/sections/simulations.tex l.14 and l.19): the three Onizuka noise families,
# 100 replications per configuration with every method on the same data, Onizuka samplers 8,000 sweeps / 2,000 burn-in /
# IG(1,1) on sigma^2, ADMM eBIC over a 25-point log grid with the replication discarded when any grid point fails.
cfg <- list(
  schema_version = 3L, campaign = "e31_engines_cycle", validation = FALSE,
  seeds = 1:100,                                # 100 replications; every method fits the same data (data seed s)
  ns = c(500L, 1000L, 2000L),                   # n is a task-grid column, not a scalar (audit item 1)
  baselines = c("VS", "S"),
  noises = c("Normal", "Beta", "Mixed"),        # DECIDED, HQ 12-04: Gaussian N(0, s(u)^2), s = (1+u^2)/4; Beta(1, 11-10u); mixed normal
  noise_decided = TRUE,                         # HQ 12-04
  taus = c(0.05, 0.25, 0.50, 0.75, 0.95),       # interior set
  methods = c("admm", "onizuka_lap", "onizuka_hs"),
  order = 2L,                                   # k = 2 (third differences)
  mcmc_iter = 8000L, mcmc_burn = 2000L,         # DECIDED, HQ 12-04 (b): paper's 8,000 sweeps, 2,000 burn-in
  sampler_seed_offset = 1000L,                  # data RNG seed s, MCMC RNG seed s + 1000
  onizuka_impl = "banded",                      # HQ P7b: the banded engine is adopted (see VALIDATION_BASIS.md). "pinned": the authors' dense sampler, switchable with this one field (or the overlay config_overlay_pinned.R)
  onizuka = list(sig.init = c(1, 1), sparse = FALSE,   # sig.init = IG(1, 1) on sigma^2, as in the paper
                 x_mode = "index",              # "index": X = 1..n (pinned behaviour; HQ 12-04 (d): stays, decided after the pilot). "unit": X = i/n
                 n_ess_coords = 41L,            # ESS is computed on this many equally spaced coordinates of theta
                 aux_shape = 0.5,               # banded sampler only: shape of the nu_i, xi, nu updates; 0.5 = pinned; decision (a) is 0.5 -> 1
                 banded_draw = "chol"),         # banded sampler only: "chol" (default) or "perturb" (fallback)
  # ADMM: HQ's final spec (P7b, 12-04), which follows Brantley's eBIC term for term (adviser memo
  # hq/T21_menu/advisers/ONIZUKA_BRANTLEY_CHECK_2026-12-04.md): 25-point log grids; df_tol = 1e-6 (500/n)^2; the replication is discarded
  # if any grid point fails. The new tables use only this spec. Grid by n, fixed a priori (HQ O17/E34 ruling, after the E33 pilot):
  # n = 500 exp(seq(0, 12, by = 0.5)); n >= 1000 exp(seq(1, 13, by = 0.5)) for ALL replications (no pick at the bottom at n >= 1000 in the pilot).
  # Three df tolerances exist in the repo: 1e-9 in Brantley's own code (exact LP vertex solutions), 1e-6 in the pinned engine
  # (PIQP, calibrated at n = 500) and 1e-4 in method/admm_qtf/ADMM_QTF_Individual.R l.84 (the earlier interior NOTS campaign).
  # None of the older values is used for the cycle tables; the n-scaled 1e-6 is.
  # The earlier package behaviour is recoverable by setting every lambda_log_grid_by_n entry to seq(-6, 10, by = 0.25), df_tol_scaled = FALSE and
  # discard_on_failure = FALSE (the pinned engine drops a failed lambda instead).
  admm = list(
    lambda_log_grid_by_n = list(`500`  = seq(0, 12, by = 0.5),   # 25 points, lambda 1 .. 162,755 (HQ P7b)
                                `1000` = seq(1, 13, by = 0.5),   # 25 points, lambda e .. 442,413 (HQ O17/E34: the shifted grid at n >= 1000)
                                `2000` = seq(1, 13, by = 0.5)),  # admm_effective_params(cfg, n) picks the task's grid
    df_tol_base = 1e-6,                         # absolute tolerance at n = df_tol_n_ref
    df_tol_n_ref = 500L,                        # n at which df_tol_base was calibrated
    df_tol_scaled = TRUE,                       # df_tol(n) = df_tol_base (df_tol_n_ref / n)^2: a knot jump scales like n^-2. Separate from the grid
    # HQ O17/E34 (after the E33 solver test, results/e33_admm_solver_test_3087764): variant (i) = retry cap 300,000 at eps 1e-9, no cost
    # scaling (qtf_lp_solve sets no preconditioner option: PIQP default). NEVER DISCARD AT RUN TIME: every fit runs to completion and picks by
    # eBIC over the converged grid points; the worker records every point's status, the margin and paper_discard (= any point failed), and
    # cycle_tables_read.R derives both rules from the same fits: primary (i+B) all replications kept; secondary (i+D) the paper's discard.
    discard_on_failure = FALSE,                 # FALSE in production: the paper's discard is applied reader-side only (diag$paper_discard)
    ebic_gamma = 1,
    piqp_tol = 1e-9, piqp_max_iter = 5000L, piqp_retry_max_iter = 300000L,
    # HQ 12-11 (E42, Felipe "fix admm if it needs fixing"; supersedes the O17/E34 pin "no cost scaling"): the fix of
    # engineering/E42_n4000_confirm/ADMM_FIX_RULE.md (Amendment A1, step 4, tested and not adopted: it rescued 0 of 3). R1: a grid point failing both
    # attempts above gets a third, PIQP preconditioner_scale_cost = TRUE at eps 1e-9, 50,000 iterations (points the two attempts solve are unchanged). R2: the per-n grid above
    # is extended by 0.5 in log lambda upward while the eBIC pick is the highest solved point with df > 0 (cap 20), downward while it is the
    # lowest (cap -6). Residual failures are recorded per fit (n_failed_points, margin, failed_adjacent_to_pick); the paper's discard stays reader-side.
    rescue_scale_cost = TRUE, piqp_rescue_max_iter = 50000L,
    grid_extend = TRUE, grid_extend_max_log = 20, grid_extend_min_log = -6),
  # Frozen data (HQ O17): "required" = run_cycle_task takes y and truth from RUN_DIR/data_freeze/<baseline>/<noise>/n_NNNN.rds (data_freeze.R),
  # asserts they equal the regenerated values, records the file's sha256, and STOPS if the file is absent (no silent regeneration).
  # "off" = regenerate only (pilots run before the freeze exists): config_overlay_nofreeze.R. Production requires "required".
  data_freeze = "required",
  concurrency = 400L
)
# Optional overlay (sealed runs and pilots): if E31_CFG_OVERLAY names an R file, it is sourced here and may change fields of cfg, e.g.
# config_overlay_xunit.R (X = i/n, decision (d) pilot) or config_overlay_pinned.R (switch to the pinned sampler). The saved result of every
# task carries the resulting cfg, and the reader requires it to equal the config it is given, so an overlay cannot go unrecorded.
# Several overlays may be given, separated by ":" (applied in order), e.g. config_overlay_xunit.R:config_overlay_nofreeze.R.
if (nzchar(Sys.getenv("E31_CFG_OVERLAY"))) for (ov in strsplit(Sys.getenv("E31_CFG_OVERLAY"), ":", fixed = TRUE)[[1]]) source(ov)

# Cycle validation. production = TRUE additionally requires the HQ Brantley check of the ADMM range and df tolerance, the
# paper's Onizuka settings and the paper's replication count; batch_table() calls it.
validate_config <- function(x, production = FALSE) {
  stopifnot(identical(x$taus, c(0.05, 0.25, 0.50, 0.75, 0.95)),
    length(x$ns) >= 1L, !anyDuplicated(x$ns), all(x$ns %in% c(500L, 1000L, 2000L)), is.integer(x$ns),
    length(x$baselines) >= 1L, all(x$baselines %in% c("VS", "S")), !anyDuplicated(x$baselines),
    length(x$noises) >= 1L, all(x$noises %in% c("Normal", "Beta", "Mixed")), !anyDuplicated(x$noises),
    length(x$methods) >= 1L, all(x$methods %in% c("admm", "onizuka_lap", "onizuka_hs")), !anyDuplicated(x$methods),
    x$order == 2L, x$mcmc_iter > x$mcmc_burn, x$mcmc_burn >= 1L, x$sampler_seed_offset == 1000L,
    length(x$seeds) >= 1L, !anyDuplicated(x$seeds), all(x$seeds >= 1L),
    x$onizuka_impl %in% c("pinned", "banded"), x$onizuka$aux_shape %in% c(0.5, 1),
    "the pinned sampler has no aux_shape switch: aux_shape must be 0.5 with onizuka_impl = 'pinned'" =
      identical(x$onizuka_impl, "banded") || x$onizuka$aux_shape == 0.5,
    x$onizuka$banded_draw %in% c("chol", "perturb"),
    "cfg$admm$lambda_log_grid_by_n needs one grid per n of cfg$ns" = is.list(x$admm$lambda_log_grid_by_n) &&
      all(as.character(x$ns) %in% names(x$admm$lambda_log_grid_by_n)),
    all(vapply(x$admm$lambda_log_grid_by_n, function(g) length(g) >= 2L && all(is.finite(g)) && !is.unsorted(g, strictly = TRUE), logical(1))),
    is.null(x$admm[["lambda_log_grid"]]), is.null(x$admm[["lambda_grid"]]),   # the single-grid fields are gone (exact [[ ]]: $ would partial-match lambda_log_grid_by_n)
    x$admm$df_tol_base > 0, x$admm$df_tol_n_ref == 500L, is.logical(x$admm$df_tol_scaled), length(x$admm$df_tol_scaled) == 1L,
    !is.na(x$admm$df_tol_scaled), is.logical(x$admm$discard_on_failure), x$admm$ebic_gamma == 1,
    x$onizuka$x_mode %in% c("index", "unit"), x$onizuka$n_ess_coords >= 2L,
    is.logical(x$noise_decided), length(x$noise_decided) == 1L, x$concurrency == 400L,
    length(x$data_freeze) == 1L, x$data_freeze %in% c("required", "off"))
  if (isTRUE(production)) stopifnot(
    "noise family not decided: set cfg$noises and cfg$noise_decided = TRUE" = isTRUE(x$noise_decided),
    "production ADMM grid by n (HQ O17/E34): n = 500 exp(seq(0, 12, by = 0.5)); n = 1000 and 2000 exp(seq(1, 13, by = 0.5)); 25 points each" =
      identical(sort(names(x$admm$lambda_log_grid_by_n)), sort(c("500", "1000", "2000"))) &&
      isTRUE(all.equal(x$admm$lambda_log_grid_by_n[["500"]], seq(0, 12, by = 0.5))) &&
      isTRUE(all.equal(x$admm$lambda_log_grid_by_n[["1000"]], seq(1, 13, by = 0.5))) &&
      isTRUE(all.equal(x$admm$lambda_log_grid_by_n[["2000"]], seq(1, 13, by = 0.5))),
    "production ADMM df_tol is 1e-6 (500/n)^2" = isTRUE(x$admm$df_tol_scaled) && x$admm$df_tol_base == 1e-6,
    "production ADMM never discards at run time (HQ O17/E34; the paper's discard is reader-side)" = identical(x$admm$discard_on_failure, FALSE),
    "production ADMM solver (HQ 12-11, E42 fix; supersedes O17/E34 'no cost scaling'): eps 1e-9, caps 5,000 / 300,000, then a cost-scaled rescue at 50,000" =
      x$admm$piqp_tol == 1e-9 && x$admm$piqp_max_iter == 5000L && x$admm$piqp_retry_max_iter == 300000L &&
      isTRUE(x$admm$rescue_scale_cost) && identical(x$admm$piqp_rescue_max_iter, 50000L),
    "production ADMM grid extension (HQ 12-11, E42 fix R2): on, caps log lambda 20 (top) and -6 (bottom)" =
      isTRUE(x$admm$grid_extend) && identical(x$admm$grid_extend_max_log, 20) && identical(x$admm$grid_extend_min_log, -6),
    "production seeds are 1:100" = identical(x$seeds, 1:100),
    "production Onizuka sweeps are 8000 with 2000 burn-in (paper)" = x$mcmc_iter == 8000L && x$mcmc_burn == 2000L,
    "production Onizuka keeps the published shape 1/2 (HQ P7b: no shape-1 production runs)" = x$onizuka$aux_shape == 0.5,
    identical(x$onizuka$sig.init, c(1, 1)), !x$onizuka$sparse,
    "production reads the frozen data (HQ O17): cfg$data_freeze must be 'required'" = identical(x$data_freeze, "required"))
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
