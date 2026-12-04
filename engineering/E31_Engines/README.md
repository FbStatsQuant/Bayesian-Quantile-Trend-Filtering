# E31 engines: decision-free plumbing for the Onizuka (Laplace, HS) and ADMM engines

ED, rule E31. Implements the decision-free items 1-6 of the readiness audit (`../E_T21_Harness/ENGINES_AUDIT_2026-12-04.md`) as **copies under new names**. The pinned originals under `experiments/extreme_quantiles/packages/` and `experiments/air_simulation/` are not edited, and neither is the authors' sampler `BQTF-function.R`.

**Status:** parse-checked only (`Rscript --vanilla -e 'parse(file=...)'`, all six R files pass). Nothing here has been run. No NOTS job, no SSH. The first run will be the pilot (audit item 2) and `validate_cycle_checks.R`, both on NOTS.

**Layout of a code snapshot.** These files are meant to sit in the snapshot as `CODE/E31_Engines/`, next to the unchanged pinned `CODE/Extreme_Onizuka/source/BQTF-function.R` and `CODE/Extreme_Individual/source/` (the PMALA source that holds `simulate_data`, used only by the check). `CODE/SHA256SUMS` is read by `run_cycle_task`, as before.

## Files

Line references are to the pinned originals under `experiments/extreme_quantiles/packages/`: CFG = `Extreme_Individual/config.R`, CE = `Extreme_Individual/common_extreme.R`, WO = `Extreme_Onizuka/worker_onizuka.R`, WA = `Extreme_admm/worker_admm.R`, LP = `Extreme_admm/qtf_lp_ebic.R`, VC = `Extreme_Individual/validate_checks.R`.

| File | Copy of | What changed |
|---|---|---|
| `config_cycle.R` | CFG | **Unpinned (item 1).** `taus` = 0.05, 0.25, 0.50, 0.75, 0.95 (CFG:10). `n` is a task-grid column (`ns` = 500, 1000, 2000; CFG:8 had a scalar `n = 500`). `noises` defaults to `"Normal"`, marked `PENDING FELIPE`, with `noise_decided = FALSE` (CFG:9 had all three). Methods are the three engine arms (PMALA dropped, CFG:11). `validate_config` rewritten for a cycle config (CFG:26-38 checked the extreme pins). `seeds` stays a config field. New fields: `onizuka$x_mode`, `onizuka$n_ess_coords`, `admm_ncal`, `admm_ncal_grid`, `admm_ncal_n_ref`. `task_grid` gains an `n` column and `task_root_of` an `n_NNNN` folder. `batch_table` is per (method, n) and **stops where a time limit is not set** (see below). |
| `common_cycle.R` | CE | `run_extreme_task` is renamed `run_cycle_task`. `cfg$n` replaced by the task's `row$n` (CE:79, 85, 144, 156). **Intervals (item 2):** the fit may return `lo` and `hi`; the result stores `lo`, `hi`, `coverage` (= mean(truth >= lo & truth <= hi)) and `MCIW` (= mean(hi - lo)), the conventions of `Individual_Sampler_PMALA_Augmented.R:566-573`; NA for a fit with no interval (ADMM). `schema_version` is 2. `task_diag_row`, `process_campaign`: key on n, add coverage, MCIW and ESS, recompute coverage and MCIW from the saved interval and truth when checking a task; PMALA and joint diagnostics removed. `simulate_extreme` (CE:23-45) is **verbatim**. |
| `worker_onizuka_cycle.R` | WO | n from the task (WO:37, 39, 43). **Intervals (item 2):** `fit_onizuka` returns the 0.025 and 0.975 quantiles of the retained draws (after `mcmc_burn`), pattern of the air worker `worker_onizuka_lap.R:47`. **ESS (item 3):** `coda::effectiveSize` of θ on 41 equally spaced coordinates of the retained draws, stored in `diag$ess` with `diag$ess_coords`. `x_mode` flag (default `"index"`, X = 1..n, the pinned behaviour). Sources `BQTF-function.R` from the pinned path; the sampler is not copied or changed. |
| `worker_admm_cycle.R` | WA | n from the task; settings via `admm_effective_params(cfg, row$n)`; the saved diagnostics also record the `df_tol`, grid range and flag used. |
| `qtf_lp_ebic_cycle.R` | LP | The pinned file line for line, plus `admm_effective_params` (item 4, flag `admm_ncal`, default `FALSE`): `FALSE` returns `cfg$admm` unchanged (grid exp(-6..10), 65 values; `df_tol = 1e-6`); `TRUE` gives `df_tol = 1e-6 (500/n)^2` and the grid `exp(seq(-6, 13, by = 0.25))` (77 values, a superset of the package grid). |
| `validate_cycle_checks.R` | VC | **Generator-identity check (item 5), not run.** Asserts that `simulate_extreme` and `simulate_data` give identical `y`, `baseline` and truth for n in {500, 1000, 2000}, the interior τ, baselines VS and S, all three noise families (the noise is undecided), seeds 1-3. Also checks the config, the task grid (n and noise columns, unique task roots), the `admm_ncal` flag, and reports package versions. The PMALA main-call and joint-sampler checks of VC:154-174 are dropped (not part of this cycle). Run it from a snapshot directory on NOTS. |
| `BANDED_ONIZUKA_SCOPE.md` | n/a | **Scoping note (item 6), no code.** Band structure, exact banded-Cholesky draw, per-sweep cost, other O(n²)+ steps, validation plan, effort. |

## What is not available, and why

- **σ² and the other sampler states.** The pinned `BQTF.MCMC.*.multi` returns only `th.pos` (mc × n). It computes `sig.pos` but does not return it, and the draws of w, v, τ², γ are not kept. So the ESS is for θ only, and the share of w at the floor (the audit's Q4 hazard, an unconfirmed pilot item) **cannot be measured** without a change to the pinned file (Felipe's decision) or a derived copy. The worker records this under `diag$not_returned_by_sampler`.
- **Time limits for n = 1000 and 2000** are `NA` in `time_limits` (config_cycle.R): there is no measured run time. `batch_table` refuses to build a batch with an `NA` limit. The values for n = 500 are the pinned package's (8 h Onizuka, 1 h ADMM). Set the rest after the pilot (audit item 2).

## Pending Felipe's decisions

Each is held at the pinned behaviour here, so nothing below is decided by these files.

- **Noise family.** `noises = "Normal"` is a placeholder; `noise_decided = FALSE`. `validate_config(cfg, production = TRUE)` and `batch_table` refuse until it is set to `TRUE`.
- **(a) The shape-1/2 updates** (ν_i and ξ, HS; ν, Laplace; BQTF:139, 148, 283). Keep and disclose, or patch to 1. The authors' file is untouched; nothing in these files changes the sampler.
- **(b) The sweep count.** `mcmc_iter = 10000`, `mcmc_burn = 3000` (the pinned package). The paper's interior text says 8000/2000.
- **(c) The ADMM specification.** The paper's (a 25-point grid, discard a replication on failure) or the 65-point package grid. The package behaviour is the default; `admm_ncal` (n-scaled `df_tol` and a grid to exp(13)) is off. Whether to turn it on is part of this decision.
- **(d) X = i/n** instead of 1..n. `onizuka$x_mode = "index"` (the pinned behaviour); `"unit"` switches the worker to X = i/n. Only worth deciding if the pilot shows the w floor binding, which this plumbing cannot measure (see above).
- **(e) The n = 2000 budget.** `time_limits` and `mem_limits` for n = 1000 and 2000, and whether to use a faster sampler; `BANDED_ONIZUKA_SCOPE.md` estimates that an exact banded sampler brings n = 2000 from about 11 hours per fit to minutes, for about 17-23 working hours (an estimate).
