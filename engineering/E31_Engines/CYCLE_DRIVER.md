# Onizuka cycle on the banded engine: pilot, batches, seed map, reader (driver note for the ED head)

**Engine** (HQ P7b wording): "Onizuka et al.'s published sampler with an exact Cholesky θ update, retaining its auxiliary updates and numerical clamps." Basis: `VALIDATION_BASIS.md`. The default is `cfg$onizuka_impl = "banded"` in `config_cycle.R`; **one field switches to the pinned sampler** (`cfg$onizuka_impl = "pinned"`, or export `E31_CFG_OVERLAY=code/E31_Engines/config_overlay_pinned.R`). The batch files carry `E31_EXPECT_IMPL`, and the worker refuses to run if the config disagrees, because the time limits assume one implementation. Nothing here has been run: no production Onizuka run before HQ's go and the pilot.

**Spec** (from `config_cycle.R`): Laplace and HS × VS and S × 5 τ (0.05, 0.25, 0.50, 0.75, 0.95) × 3 n (500, 1000, 2000) × 3 noises (Normal, Beta, Mixed) × 100 replications = **18,000 fits, one per task**; 8,000 sweeps, 2,000 burn-in, IG(1, 1) on σ², `aux_shape = 0.5`, `x_mode = "index"` (changed only by decision (d) after the pilot).

## 1. Pilot (runs first, once HQ rules)

72 tasks: Laplace and HS × VS and S × n ∈ {500, 1000, 2000} × τ ∈ {0.05, 0.50, 0.95} × seeds 1 and 2, Normal noise (`cycle_pilot_indices.txt`, `cycle_pilot.slurm`, array 1-72, 6 GB, 2 h). It records the wall time per fit, the share of w² draws at the 1e-6 floor (mean and maximum over the retained sweeps), the ESS of θ at 41 coordinates and of σ².

**Cost: about 3.5 core-hours per run** (n = 500: 24 fits × about 1 min, measured 43-74 s per 8,000 sweeps in job 3078464; n = 1000: 24 × about 2.5 min; n = 2000: 24 × about 5.5 min; the last two are extrapolated). **Run it twice** for decision (d), in two run folders so the results do not collide: about **7 core-hours in total**.

```
# run folders share the code snapshot through a symlink
mkdir pilot_index pilot_unit; ln -s ../code pilot_index/code; ln -s ../code pilot_unit/code
sbatch cycle_pilot.slurm pilot_index                                  # X = 1..n
E31_CFG_OVERLAY=code/E31_Engines/config_overlay_xunit.R sbatch cycle_pilot.slurm pilot_unit   # X = i/n
```

Read each with the same overlay exported: `Rscript --vanilla code/E31_Engines/cycle_onizuka_read.R pilot_index pilot_index_summary cycle_pilot_indices.txt` (and `pilot_unit` with `E31_CFG_OVERLAY` exported). `aggregate_report.txt` gives, by method, baseline, n and x_mode, the mean and maximum seconds per sweep and minutes per fit, the w² floor share and the ESS. **Decision (d):** the floor share is the hazard; compare it between the two x_modes (it can only be measured with the banded sampler, the pinned one does not return w). The pilot also sets the time limits: tighten the n = 1000 and 2000 limits in `make_cycle_batches.sh` from the maximum minutes per fit, then regenerate.

## 2. Production batches

**36 batches of 500 tasks** (`cycle_batches/banded/`, 36 Slurm files, `batches.tsv`): each batch is one (method, baseline, noise, n) block, all 5 τ × 100 seeds, **one array 1-500 with the E29 cap in the file** (guard exits above 500). Order: n = 500 (batches 1-12), n = 1000 (13-24), n = 2000 (25-36); within an n: Laplace then HS, VS then S, Normal, Beta, Mixed. Global index of a task: 1 + (seed−1) + 100(τ_i−1) + 500(noise_i−1) + 1500(n_i−1) + 4500(base_i−1) + 9000(method_i−1) with methods admm, onizuka_lap, onizuka_hs (so the ADMM cycle uses indices 1-9000 of the same grid and these batches use 9001-27000).

| n | time limit | memory | est. minutes per fit | batches | est. core-hours |
|---|---|---|---|---|---|
| 500 | 00:15:00 | 4G | at most 0.97 (E33 pilot, measured) | 12 | at most about 100 |
| 1000 | 00:20:00 | 4G | at most 2.06 (E33 pilot, measured) | 12 | at most about 210 |
| 2000 | 00:30:00 | 6G | at most 3.09 (E33 pilot, measured) | 12 | at most about 310 |

**Total: at most about 620 core-hours** (6,000 fits per n at the pilot's maximum minutes per fit; E33 pilot jobs 3086638/3086639, read 3087081; peak memory 602 MB); about 2-3 GB of results. **Time limits (HQ-approved after E33: 00:15, 00:20, 00:30 at 4G, 4G, 6G; batch files regenerated):** set ONLY in the marked block `TIME_N500`, `TIME_N1000`, `TIME_N2000` at the top of `make_cycle_batches.sh` (or as environment variables), from the pilot's maximum minutes per fit, then regenerate (`bash make_cycle_batches.sh banded cycle_batches/banded`). Until then the committed batch files carry `--time=SET_FROM_PILOT` (sbatch rejects it) and `cycle_driver.sh next` and `cycle_batches_check.R` refuse. For the pinned fallback: `make_cycle_batches.sh pinned DIR` (n = 500 2 h, n = 1000 4 h, n = 2000 refused until `PINNED_N2000_TIME` is set: the extrapolated 9-11 h per fit exceeds the standard 8 h; decision (e)); the pinned HS draw is not exact (VALIDATION_BASIS.md).

**Driver (one batch in flight, the next only after the previous finishes):** from the run folder,
```
bash code/E31_Engines/cycle_driver.sh code/E31_Engines/cycle_batches/banded list     # batches in order, tasks done, state
bash code/E31_Engines/cycle_driver.sh code/E31_Engines/cycle_batches/banded next     # submits the next batch if none is in flight and all earlier ones are complete (500 SUCCESS markers)
```
Each `next` is the E28 hand-off point with SMC. Failed or missing tasks: `cycle_onizuka_read.R` writes `retry_indices.txt`; resubmit with `sbatch --array=1-N cycle_retry.slurm RUN_DIR retry_indices.txt` (N ≤ 500).

## 3. Checks before submitting (no compute)

`cd code && Rscript --vanilla E31_Engines/cycle_batches_check.R E31_Engines/cycle_batches/banded/batches.tsv ../cycle_pilot_indices.txt [HARNESS_MANIFEST]` verifies that the grid index matches the closed form, that the 36 batches are 500-task blocks of one (method, baseline, noise, n) each and cover the 18,000 Onizuka tasks exactly once, that the production config is valid, that the pilot is the intended 72 tasks, and (with a harness manifest) that the candidate cycle uses the same data seeds.

## 4. Data freeze and seed map

Every method fits the same replications: replication s (1 to 100) is data seed s for each baseline (VS, S), noise (Normal, Beta, Mixed) and n (500, 1000, 2000). The data are `simulate_extreme(s, n, baseline, noise, taus)`, which equals `simulate_data(seed = s, n, tau, baseline, noise)` of the interior harness (identity checked by `validate_cycle_checks.R`: y, baseline and truth, n ∈ {500, 1000, 2000}, the interior τ, VS and S, three noises). The Onizuka MCMC seed is s + 1000 (`sampler_seed_offset`); the ADMM fit uses no random numbers. The ADMM cycle comes from the same `task_grid`, so its tasks cover exactly the same (baseline, noise, n, seed) set (`cycle_batches_check.R` asserts it); the candidate's harness manifests must use `data_seed` 1:100 on the same cells (the optional manifest argument checks it). `process`-time check: `cycle_onizuka_read.R` requires identical y and truth across Laplace and HS on each replication, and the full campaign processing script checks the same across all methods.

## 5. Reader

`cycle_onizuka_read.R RUN_ROOT OUTDIR [INDICES]` writes `cell_summary.csv` (one row per method × baseline × noise × n × τ, 180 rows for the cycle: MSE against the true quantile curve with its standard error, coverage, MCIW, ESS of θ (mean minimum and median over 41 coordinates) and of σ², mean and maximum seconds, w² floor share, impl, x_mode, **ok and failed counts**), `per_task.csv.gz`, `failures.csv`, `retry_indices.txt` and `aggregate_report.txt`; every task is hash-verified and checked against the config. The summary CSV is far below 5 MB.

## 6. ADMM pilot and data freeze (E33; prepared, not run)

**Staging prerequisite (both jobs, and the Onizuka pilot):** `code/SHA256SUMS` must exist before any worker runs (`run_cycle_task` reads it and stores it in every result). Make it once, after all code is staged, and do not change it during the cycle: `cd code && find . -type f ! -name SHA256SUMS -print0 | sort -z | xargs -0 sha256sum > SHA256SUMS`. The data freeze also needs the paper's generator file staged as `code/interior_source/Individual_Sampler_PMALA_Augmented.R` (from `experiments/interior_quantiles/individual_nots_20261003/source/`; its sha256 is pinned in `data_freeze.slurm`).

**ADMM pilot** (`admm_pilot.slurm`, `admm_pilot_indices.txt`, reader `admm_pilot_read.R`): 270 tasks = n ∈ {500, 1000, 2000} × VS, S × three noises × five τ × seeds 1-3, ADMM arm of the cycle grid (indices 1-9000), HQ P7b spec unchanged (`config_cycle.R`). 2 GB, 2 h limit (generous: no ADMM time is measured above n = 500). Run in its own folder so that its tasks do not occupy the cycle's task folders:
```
mkdir -p admm_pilot logs && ln -s ../code admm_pilot/code
sbatch admm_pilot.slurm admm_pilot
Rscript --vanilla code/E31_Engines/admm_pilot_read.R admm_pilot admm_pilot_summary admm_pilot_indices.txt
```
`pilot_report.txt` (also printed) gives, by n: finished, failed (no valid result) and discarded (a grid point failed after the retry) counts and rates; seconds per fit (mean, median, p95, max) and a suggested cycle time limit (3 × the slowest fit, rounded up to 15 min); the share of picks at the top of the grid with df > 0 (the fallback-grid trigger; HQ decides, nothing switches automatically), at the top at all, at the bottom; the df-tolerance agreement (tol/4, tol, 4 tol); fits with a retried grid point. Then the top-of-grid share by n × τ and the list of top-of-grid picks with df > 0. `failures.csv` and `retry_indices.txt` as for Onizuka.

**Data freeze** (`data_freeze.slurm`, `data_freeze.R`, check `data_freeze_check.R`): 18 tasks, one per (baseline, noise, n); 9,000 datasets (3 noises × 5 τ × 3 n × 2 baselines × seeds 1:100), seed convention of the cycle (data seed s). y does not depend on τ and the truth does not depend on s (asserted), so they are stored as 1,800 responses and 90 truth curves in `data_freeze/<baseline>/<noise>/n_NNNN.rds`, about 17 MB. Each task checks, for every (seed, τ), that the paper's `simulate_data` and the workers' `simulate_extreme` give identical y, baseline and truth.
```
sbatch data_freeze.slurm $PWD
Rscript --vanilla code/E31_Engines/data_freeze_check.R . [admm_pilot ...]   # optional run folders: finished tasks' saved y and truth vs the freeze
```
**How the workers use it (HQ O17, from the commit after E33):** `cfg$data_freeze = "required"` (the default, and the only value production accepts). `run_cycle_task` regenerates the replication with `simulate_extreme`, reads `data_freeze/<baseline>/<noise>/n_NNNN.rds` of the run folder, asserts that y, truth and baseline are identical, fits the frozen y, and stores `data_freeze = list(mode, file, sha256)` in the task result; `process_campaign` requires one sha256 per (baseline, noise, n). **If the file is absent the task stops**; nothing is regenerated silently. Pilots run before the freeze (or in a folder without `data_freeze/`) use `E31_CFG_OVERLAY=code/E31_Engines/config_overlay_nofreeze.R` (overlays can be chained with `:`, e.g. `...xunit.R:...nofreeze.R`). The E33 pilots ran on the earlier code and are read with it. Methods outside these workers read `readRDS(f)$y[, sprintf("seed_%03d", s)]` and `$truth[, sprintf("%.2f", tau)]`.

## 7. ADMM production batches (day 2; prepared, not run)

`cycle_batches/admm/` (18 Slurm files and `batches.tsv`, from `make_admm_batches.sh` and `cycle_batch_admm.slurm.tmpl`): one (baseline, noise, n) block of 500 consecutive indices each, indices 1-9000, **n = 500 (a01-a06), 1000 (a07-a12), 2000 (a13-a18)**, within an n VS then S, Normal, Beta, Mixed. 2 GB, E29 guard in each, submitted from the run folder (`sbatch cycle_batches/admm/aNN_....slurm`), data freeze required. **Time limits (HQ O17/E34):** 00:30:00 at n = 500, 00:45:00 at n = 1000, 01:00:00 at n = 2000, the one marked parameter block at the top of `make_admm_batches.sh` (also settable from the environment); regenerate with `bash make_admm_batches.sh cycle_batches/admm`. Check: `cd code && Rscript --vanilla E31_Engines/admm_batches_check.R ../cycle_batches/admm/batches.tsv` (in a job). `cycle_driver.sh` drives Onizuka batches only (job prefix `e31_onz`); the ADMM batches are submitted by hand, one at a time or together within the E29 rule.

**Outputs for the cycle tables:** every task result (ADMM and Onizuka) carries `est`, `truth` (the frozen truth), `y`, `MSE`, `MAD` (mean |est − truth|, simulations.tex l.21), `coverage` and `MCIW` (NA for ADMM, which has no interval; `lo`/`hi` NULL), `discarded` (always FALSE for production ADMM, which never discards at run time; see section 8), `task`, `config`, `data_freeze`, `seconds`, `diag`. `process_campaign` now also reports `mean_MAD` and `se_MAD`.

## 6. Cycle tables (all methods)

`cycle_tables_read.R OUTDIR RUN_ROOT [RUN_ROOT ...]` (the Onizuka and the ADMM run folders; the first root's config) writes the paper-format LaTeX tables per signal and n under `OUTDIR/tables/`: MSE (layout of `tab:vs_int_mse`, 6 decimals), MAD and MCIW (layout of `tab:vs_int_mad_mciw`, 4 decimals, -- for ADMM) and coverage (MSE layout, 3 decimals, -- for ADMM), plus `cell_summary.csv` (means and SEs over valid replications, discarded and failed counts), `per_task.csv.gz`, `failures.csv`, `retry_indices.txt` and `tables_report.txt`. It reads task outputs only, hash-verified, and checks y and truth are identical across all methods per replication. The Bayesian-PMALA row of the paper's tables is not a cycle method and is not produced.

## 8. Disclosed engine properties (HQ rulings on E33)

Decision (d) is final: **X = 1..n** (`x_mode = "index"`). The properties below belong to the authors' samplers as published (the banded copy keeps every conditional, auxiliary update and clamp); they are **disclosed, not changed**. Pilot numbers (E33, index mode, 72/72 fits OK: Laplace and HS × VS and S × n 500, 1000, 2000 × τ 0.05, 0.50, 0.95 × seeds 1, 2, Normal noise):

- **Clamps of the published samplers:** local scales w ∈ [1e-6, 1e6] (Laplace and HS); HS global scale τ² ∈ [1e-5, 1e5].
- **HS τ² at its lower clamp** (share of retained sweeps, mean over fits, VS / S): n = 500: 0.29 / 0.41; n = 1000: 0.51 / 0.53; n = 2000: 0.69 / 0.68; up to 0.79 in one fit (n = 2000, τ = 0.50). It grows with n.
- **w at its lower clamp:** Laplace 0.02-0.07 by cell (up to 0.20 in one fit); HS about 0.08.
- **Tail-τ coverage gap:** coverage of the pointwise 95% intervals about 0.70-0.73 at τ = 0.05 and 0.95, against 0.92-0.93 at τ = 0.50, for both priors. HS coverage tracks Laplace (which has no τ² clamp) within 0.012 in every (method, baseline, n) cell, so the gap is not attributable to the τ² clamp.
- **X = i/n is not usable with the published starts and clamps:** 70 of 72 unit-mode pilot fits stopped on the first sweep (κ(Q) of order 256 n⁴ with w = 1; at n = 2000 not numerically positive definite). With no clamp binding it is the same model as X = 1..n with the clamps and the start of w rescaled by n⁴.

The production values of the shares are written by `cycle_tables_read.R` in the footnote under every Onizuka table and in `tables_report.txt` (worker diag `tau2_floor_share`, `w_floor_mean`).

## 8. ADMM rules for the cycle tables (HQ O17/E34)

**Solver: variant (i), adopted.** PIQP at eps 1e-9 (absolute, relative and duality gap), a first try capped at 5,000 iterations and **one retry capped at 300,000**, with no cost scaling. The grid is per n, fixed a priori: `exp(seq(0, 12, 0.5))` at n = 500 and `exp(seq(1, 13, 0.5))` at n = 1000 and 2000, 25 points each. `validate_config(production = TRUE)` asserts all of this, together with `discard_on_failure = FALSE`.

**Evidence** (E33 solver test, job 3087764, `results/e33_admm_solver_test_3087764/`, pre-registered rule in `ADMM_SOLVER_TEST_README.md`):
- (i) rescued **124 of the 156** grid points that failed in the pilot. The pilot's discards fell from **108 to 30** of 270 fits.
- (i) leaves the converged solutions unchanged: the `ref` solve reproduced the pilot exactly, and (i) has 0 new failures.
- No variant passed the pre-registered rule.
  - (i) fails only the 95% rescue line.
  - (ii) (tol 1e-8, 148 rescued) and (iii) (cost scaling, 155 rescued) changed the selected point in 2 and 3 of the 30 agreement fits.
- In the 108 discarded fits there is no provisional pick at log λ 0 or 0.5 at n ≥ 1000.
- Cost of (i) at n = 2000: a rescued point takes a median of 105 s and at most 253 s.

**Run time: never discard.** Every ADMM fit runs to completion. The worker saves, per fit:
- (a) the status of **every** grid point (`diag$path`: status, iterations, `iterations_total`, df at tol and eBIC where it converged);
- (b) `pick_converged`: the eBIC argmin over the converged points (k, λ, log λ, df, eBIC); its θ is `est`, from which `MSE` and `MAD` are computed;
- (c) `n_failed_points` and the **margin**:
  - for each failed point, take the nearest converged point on each side;
  - the margin is the minimum of those points' eBIC, minus the pick's eBIC;
  - it is 0 if a failed point is next to the pick, and NA if no point failed;
  - `margin_lt2` and `margin_lt10` flag margins below 2 and 10;
- (d) `at_grid_top_df_pos`;
- (e) `paper_discard = n_failed_points > 0`.

**Tables** (`cycle_tables_read.R`): two ADMM rules from the same fits.
- **Primary (i+B):** the ADMM rows of the MSE, MAD/MCIW and coverage tables.
  - eBIC over the converged grid points; every replication is kept.
  - Per cell (`cell_summary.csv`): the share of fits with at least one excluded λ; the share where an excluded λ was within eBIC margin < 10 of the pick, and < 2 as well; and the share of picks at the top of the grid with df > 0.
  - An ADMM footnote under each table states the rule and these shares for the signal and n of the table. The Onizuka rows and footnote are unchanged.
- **Secondary (i+D):** the paper's rule as a sensitivity table, `tables/<sig>_int_admm_rules_n<N>.tex`, reader-side only.
  - ADMM's mean MSE and MAD over the non-discarded fits (`paper_discard` FALSE), next to the primary means.
  - The discard rate per cell, and the primary shares above.
  - A footnote states both rules.

The paper's wording is WD's, later.

## 9. Where the cycle runs: scratch (HQ O17, 2026-12-04)

**Why:** the ml75 group quota on `/projects` was full (99,998 of 100,000 MB, shared with SMC). Selection batch b05 lost 170 tasks to "Disk quota exceeded".

**The run roots, on scratch:**
- `/scratch/fb31/BQTF/runs/E-T21-CYCLE-20261206/` (Onizuka);
- `/scratch/fb31/BQTF/runs/E-T21-CYCLE-ADMM-20261207/` (ADMM);
- `/scratch/fb31/BQTF/runs/E-T21-H-20261204/` (the E31 selection, with `out_sel` moved there).

Job temp and Rcpp cache are `/scratch/$USER/BQTF/tmp`. Slurm logs are relative to these roots. Nothing writes to `$HOME` or `/projects`.

**Authoritative on `/projects`:**
- the frozen data (tree hash 2b45f140…);
- the pinned code snapshots, sealed identically on both sides (Onizuka `SHA256SUMS` dfba46df…, ADMM b6023f0b…);
- all summaries.

**Purge window:** no published purge policy was found for NOTS `/scratch` on 2026-12-04. Treat it as unknown and possibly short. Every summary is copied back to `/projects` and the repo **the same day** it is produced. Scratch holds working data only.

**Never** write to or touch `/projects/ml75/fb31/BVS`.

## Fixed rules for failures and configuration (HQ ruling, 12-07, after the E32 Onizuka review)

These rules were fixed before any cycle result was read.

### Deterministic failures
- A fit that fails again on its same-seed retry is **reported as failed**. It stays in the counts, flagged, and is **never reseeded**. This matches the E-18 and the joint rerun rules (E30 `JOINT_LAMBDA_SPEC.md` §8).
- Every table shows **n_success / n_planned** per cell.
  - `cycle_tables_read.R` prints this for every cell.
  - `cell_summary.csv` carries `n_valid`, `n_tasks`, `n_failed` and `n_discarded`.
- Any **paired comparison** between methods uses the **common successful seeds** of the two methods, and that count is reported with it.

### Configuration enforcement
- **The readers** (`cycle_tables_read.R`, `cycle_onizuka_read.R`) refuse to run if `E31_CFG_OVERLAY` is set. They then require:
  - `code/E31_Engines/config_cycle.R` to equal the production file (sha256 d108d297…, as staged in both cycle runs);
  - `validate_config(cfg, production = TRUE)` to pass.
  - They print "production config verified".
  - Each task's saved config must still equal `cfg`, as before.
- **The ED orchestrator** refuses to submit a cycle batch, stopping on a BREAK, if `E31_CFG_OVERLAY` is set in the submitting shell or appears in the batch's Slurm file.
- **Workers already submitted are not changed.**
- **One-time check, 12-07:** no cycle production task has been submitted yet. There are no `tasks/` folders under either cycle run, and no `overlay=` lines in any cycle log on NOTS. The NOTS submit shell has `E31_CFG_OVERLAY` unset, and none of the batch Slurm files set it.
