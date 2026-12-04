# E31 engines: the Onizuka (Laplace, HS) and ADMM engines for the 12-06/12-07 cycle

ED, rule E31. Copies under new names of the pinned engines, with the cycle spec filled in (HQ 12-04, P7b) and an exact banded Onizuka sampler (Stage A) with its validation. The pinned originals under `experiments/extreme_quantiles/packages/` and `experiments/air_simulation/`, and the authors' sampler `BQTF-function.R` (SHA-256 `58e073e2...3553`), are **not edited**.

**Status:** parse-checked only (`Rscript --vanilla -e 'parse(file=...)'`, every R file here passes). **Nothing has been run**: no NOTS job, no SSH, no R execution. The first runs are the three jobs listed under "NOTS jobs" below. The banded sampler is **not validated** until the pre-registered rule (below) passes; do not use it for production before that.

**Layout of a code snapshot.** These files sit in the snapshot as `CODE/E31_Engines/`, next to the unchanged pinned `CODE/Extreme_Onizuka/source/BQTF-function.R` and `CODE/Extreme_Individual/source/Individual_Sampler_PMALA_Augmented.R` (the latter only for the generator check). `CODE/SHA256SUMS` is read by `run_cycle_task`, as before.

## Spec carried by `config_cycle.R` (HQ 12-04, the paper's own design, `paper/sections/simulations.tex` l.14, l.19)

| Item | Setting |
|---|---|
| Noise | the three Onizuka families: Gaussian N(0, s(u)²) with s = (1 + u²)/4 (`"Normal"`), Beta(1, 11 − 10u) (`"Beta"`), mixed normal (`"Mixed"`). `noise_decided = TRUE` |
| Design | VS and S baselines, τ ∈ {0.05, 0.25, 0.50, 0.75, 0.95}, n ∈ {500, 1000, 2000} as a task-grid column, k = 2, individual fits |
| Replications | 100 per configuration (seeds 1:100), every method on the same data |
| Onizuka | 8,000 sweeps, 2,000 burn-in, IG(1, 1) on σ² (decision (b)); X = 1..n (`x_mode = "index"`, decision (d), to be decided after the pilot); `aux_shape = 0.5`, the published conditionals, as the headline comparator (decision (a); **no shape-1 production runs**, `validate_config(production = TRUE)` refuses `aux_shape = 1`) |
| ADMM (decision (c), final spec P7b) | eBIC as Brantley et al., term for term. Grid `exp(seq(0, 12, by = 0.5))`, 25 points, the same at every n. `df_tol = 1e-6 (500/n)²` (`df_tol_scaled`, a field separate from the grid). **Discard the replication if any grid point fails to converge** (`discard_on_failure`), as in the paper. The previous `admm_ncal` flag and the 77-point grid are gone |

**ADMM pilot flags (reported per task and summarised per cell by `process_campaign`):** `admm_top_pick_df_pos` is TRUE when the selected λ is the top of the grid with df > 0 (the adviser's trigger for the fallback grid `exp(seq(1, 13, by = 0.5))`; HQ decides whether to use it, so it is only stored, as `admm$lambda_log_grid_fallback`, and not used); `admm_df_sens_agree` is TRUE when df at tol/4, tol and 4·tol agree for the selected λ (the adviser's pilot check); the boundary flag and the failed-candidate count are kept; discarded replications are counted (`n_discarded`).

**Three df tolerances exist in the repo:** 1e-9 in Brantley's own code (`get_criteria.R`, exact LP vertex solutions); 1e-6 in the pinned engine (`Extreme_admm`, PIQP, calibrated at n = 500); and 1e-4 in `method/admm_qtf/ADMM_QTF_Individual.R` l.84 (the earlier interior NOTS campaign). **The cycle tables use only this spec** (the n-scaled 1e-6 with the 25-point grid); none of the other values enters them. The earlier package behaviour is recoverable from the config fields (`lambda_log_grid = seq(-6, 10, by = 0.25)`, `df_tol_scaled = FALSE`, `discard_on_failure = FALSE`) and is not used.

## Files

Line references are to the pinned originals under `experiments/extreme_quantiles/packages/`: CFG = `Extreme_Individual/config.R`, CE = `Extreme_Individual/common_extreme.R`, WO = `Extreme_Onizuka/worker_onizuka.R`, WA = `Extreme_admm/worker_admm.R`, LP = `Extreme_admm/qtf_lp_ebic.R`, VC = `Extreme_Individual/validate_checks.R`, BQTF = `Extreme_Onizuka/source/BQTF-function.R`.

### Engine plumbing (audit items 1-6)

| File | Copy of | What changed |
|---|---|---|
| `config_cycle.R` | CFG | Interior τ (CFG:10); n a task-grid column (CFG:8 had a scalar); the three noises and `noise_decided = TRUE` (CFG:9); the three engine arms as methods (CFG:11); 8,000/2,000 sweeps; `onizuka_impl`, `onizuka$aux_shape`, `onizuka$banded_draw`, `onizuka$x_mode`, `onizuka$n_ess_coords`; the ADMM block above. `validate_config(cfg, production = FALSE)` is rewritten for a cycle config (CFG:26-38 checked the extreme pins); `production = TRUE` also requires the HQ spec (noise decided, final grid or its fallback, scaled df_tol, discard, seeds 1:100, 8000/2000, shape 1/2). `task_grid` has an `n` column; `task_root_of` an `n_NNNN` folder; `batch_table` is per (method, n) and stops where a time limit is not set (`time_limits` has NA for n = 1000 and 2000 until a pilot sets them; the n = 2000 budget remains Felipe's/HQ's). Seeds stay a config field |
| `common_cycle.R` | CE | `run_extreme_task` is renamed `run_cycle_task`; `cfg$n` replaced by `row$n` (CE:79, 85, 144, 156). Stores `lo`, `hi`, `coverage` and `MCIW` (conventions of `Individual_Sampler_PMALA_Augmented.R:566-573`), NA for ADMM. A **discarded** replication is stored as a completed task with `discarded = TRUE` and an all-NA estimate; `process_campaign` excludes it from every average and reports `n_valid`, `n_discarded`. Per-task and per-cell columns: coverage, MCIW, ESS, ADMM pilot flags, `w2_floor_mean`/`w2_floor_max`. `simulate_extreme` is verbatim. PMALA and joint diagnostics removed |
| `worker_onizuka_cycle.R` | WO | n from the task. `fit_onizuka` returns the 0.025 and 0.975 posterior quantiles of the retained draws; `coda::effectiveSize` of θ on 41 equally spaced coordinates. `cfg$onizuka_impl = "pinned"` (default) runs the unchanged authors' file; `"banded"` runs `BQTF-function_banded.R` and also stores σ² (retained draws, mean, ESS) and **the share of w² draws at the 1e-6 floor** (`w_floor_mean` and `w_floor_max` over the retained sweeps; also `w_ceil_mean`, `v_floor_mean`). The pinned sampler does not return σ² or w, so the floor share is available only with `onizuka_impl = "banded"` |
| `worker_admm_cycle.R`, `qtf_lp_ebic_cycle.R` | WA, LP | LP is the pinned file line for line, plus `admm_effective_params` (n-scaled df_tol), a marked discard block (a failed grid point after the retry returns `discarded = TRUE` when `discard_on_failure`), and the pilot fields (`df_selected`, `at_grid_top`, `at_grid_top_df_pos`, `df_tol_sensitivity`). The worker passes the effective settings and stores the discard |
| `validate_cycle_checks.R` | VC | Generator identity: `simulate_extreme` against `simulate_data` for n ∈ {500, 1000, 2000}, the interior τ, VS and S, all three noises, seeds 1-3. Also the config (including the production check), the task grid, and the ADMM spec (grid, scaled df_tol, discard). Dropped from VC: the PMALA main-call and joint-sampler checks |
| `BANDED_ONIZUKA_SCOPE.md` | n/a | Scoping note: band structure, the exact draw, cost, other O(n²)+ steps, validation plan, effort |

### Banded Onizuka sampler, Stage A

| File | Purpose |
|---|---|
| `BQTF-function_banded.R` | `BQTF.MCMC.HS.multi.banded` and `BQTF.MCMC.Lap.multi.banded`. **Every conditional of the pinned sweep, in the same order, with the same clamps, starts and R-level draws** (same `rgig` and `rinvgamma`, same attach order). The θ draw is exact from N(Q⁻¹B, σ²Q⁻¹): sparse banded Cholesky of Q = D′W⁻¹D + diag(cc) (`Matrix::Cholesky(perm = FALSE)`), μ = Q⁻¹B by a solve, θ = μ + σ L⁻ᵀ z with n standard normals (the same count as `mvrnorm`, so the RNG stream position is preserved at that point; values of θ differ). The first sweep verifies that the `"L"`/`"Lt"` solves are the triangular pair of the factor and stops with a clear message if not; the fallback `draw = "perturb"` (exact, uses only the plain solve) is available. `D` is built sparse and directly (`bqtf_banded_D`; the unit checks compare it with the pinned dense `D`). **One switch: `aux_shape = 0.5`** (default = pinned; the shape of the ν_i, ξ, ν updates at BQTF:139, 148, 283); decision (a) is one line. `extras = TRUE` also returns σ² and per-sweep w² floor and ceiling shares, v floor share, τ² or γ (no random numbers used). Default return is the θ matrix, like the pinned functions. **Not done (Stage B):** the O(N) R loops (`split`, the `bb` loop, the `tapply(rgig)` draws) are as pinned |
| `banded_unit_checks.R`, `banded_unit_checks.slurm` | Layers 0-1 and timing: (i) band checks (sparse D equals the pinned dense D for TForder 0-2 and X = 1..n, i/n, irregular; banded Q equals dense Q and has half-bandwidth 3; banded solve equals dense solve at n = 50, 500, 2000); (ii) conditional-draw test at n = 500 (below); (iii) smoke at n = 60 for both priors, both draw backends, both `aux_shape` values; (iv) seconds per sweep, banded and pinned, n = 500, 1000, 2000 (measured, replaces the estimates in the scope note) |
| `banded_validate_run.R`, `make_banded_manifest.sh`, `banded_validate_manifest.csv`, `banded_validate_batch.slurm`, `banded_validate_read.R` | Layer 2, below. The runner takes one manifest row; for the pinned arm it evaluates the pinned file's text with one in-memory change (the final `return(th.pos)` of the two MCMC samplers returns σ² as an attribute), after checking the file's SHA-256; no random number or conditional is touched, the file on disk is not modified |
| `validate_cycle_checks.slurm` | Slurm wrapper for `validate_cycle_checks.R` |

## Pre-registered agreement rule (written before any validation run)

The banded sampler is accepted as equivalent to the pinned file **only if** every layer below passes. A single violation means "not accepted": investigate, do not reinterpret. The rule is evaluated by `banded_unit_checks.R` (layers 0-1) and `banded_validate_read.R` (layer 2); thresholds in the code are the ones written here.

**Layer 0, band checks (`banded_unit_checks.R` (i)).** Sparse `D` equals the pinned dense `D` to relative 1e-12 for TForder 0, 1, 2 and X = 1..n, i/n and an irregular grid; banded `Q` equals dense `Q` to relative 1e-10, is symmetric and has no entry beyond half-bandwidth 3; the banded solve equals the dense solve to relative 1e-8 for the benign state (all weights 1), and for the wide-range state (weights over six decades) has backward error ≤ 1e-10 and relative difference ≤ 1e-5; at n = 50, 500, 2000. The `L`/`Lt` guard passes.

**Layer 1, the θ conditional (`banded_unit_checks.R` (ii)).** n = 500, two fixed states (all-ones, and a wide-range random state), M = 20,000 banded draws against the dense conditional N(Q⁻¹B, σ²Q⁻¹): maximum |z| of the 500 coordinate means ≤ 4.5 and at most 10% of them with |z| > 2; the Mahalanobis statistic σ⁻²(θ − μ)′Q(θ − μ) has mean within 4 Monte-Carlo standard errors of n and variance ratio var/(2n) within 1 ± 0.06; the 41 × 41 covariance block has maximum standardised entry error ≤ 5. The pinned dense `mvrnorm` is run through the same statistics as a control (reported; a control outside the rule means the thresholds, not the sampler, are suspect).

**Layer 2, full chains (`banded_validate_read.R`).** 12 cells (prior {Laplace, HS} × baseline {VS, S} × τ:noise {0.05:Beta, 0.50:Normal, 0.95:Mixed}), data seed 1, n = 500, K = 4 chains per arm, 8,000 sweeps with 2,000 burn-in, independent seeds for every chain and both arms. Coordinates are the 41 equally spaced ones.
- **A. Posterior means of θ at the 41 coordinates.** z = difference / √(sd²/ESS_pinned + sd²/ESS_banded), ESS pooled over the arm's chains. Per cell: max |z| ≤ 4.5 and share(|z| > 2) ≤ 0.15. Over all cells: share(|z| > 2) ≤ 0.10.
- **B. Posterior sd and the 2.5% and 97.5% pointwise quantiles at the 41 coordinates.** Welch t over the 4 chains per arm. Per cell: no p < 1e-5 and share(p < 0.05) ≤ 0.15. Over all cells: share(p < 0.05) ≤ 0.10.
- **C. Run-level metrics**: posterior-mean MSE, coverage, MCIW, ESS (minimum and median over the 41 coordinates), σ² posterior mean, σ² posterior sd, σ² ESS, in each cell (8 × 12 = 96 tests), Welch t over chains: none with p < 1e-4 and at most 12 with p < 0.05.
- Informational only, not in the rule: seconds per chain and the speedup, and the share of w² draws at the floor in the banded arm.

The reader ends with `AGREEMENT_RULE_PASS` or `AGREEMENT_RULE_FAIL` and the list of violations. The extreme clauses (|z| > 4.5, p < 1e-5 for coordinate statistics, p < 1e-4 for run-level metrics) are gross-failure guards with about a 1% chance of a false alarm in total under the null; the share clauses carry the power against systematic differences (they sit above the nominal 5% because coordinates are correlated). A mean bias of a few Monte-Carlo errors across the coordinates, or a variance error of a few percent, fails.

## NOTS jobs to submit (in this order; each from the run folder)

| # | Job | Tasks | Est. core-h |
|---|---|---|---|
| 1 | `sbatch validate_cycle_checks.slurm`: generator identity (n ∈ {500, 1000, 2000}, interior τ, VS and S, three noises) and config checks | 1 | 0.1-0.2 |
| 2 | `sbatch banded_unit_checks.slurm`: layers 0-1, smoke and timing. Must end with `BANDED_UNIT_CHECKS_SUCCESS` before job 3 | 1 | 0.3-0.5 |
| 3 | `sbatch banded_validate_batch.slurm`: layer 2, array 1-96 (48 pinned + 48 banded chains at n = 500); the file carries the E29 cap (array ≤ 500, guard in the script). E28 hand-off with SMC | 96 | 6-10 (pinned about 7-9 min per chain by the audit's measurement; banded estimated 1-4 min) |

Then read: `Rscript --vanilla code/E31_Engines/banded_validate_read.R out_banded_validate banded_validate_manifest.csv summary_banded_validate`.

**Run folder staging.**
- `code/E31_Engines/`: `common_cycle.R`, `BQTF-function_banded.R`, `banded_unit_checks.R`, `banded_validate_run.R`, `banded_validate_read.R`, and for job 1 `config_cycle.R`, `qtf_lp_ebic_cycle.R`, `validate_cycle_checks.R`.
- `code/Extreme_Onizuka/source/BQTF-function.R`: the pinned file, SHA-256 `58e073e2...3553` (the runner checks it).
- `code/Extreme_Individual/source/Individual_Sampler_PMALA_Augmented.R` (job 1 only, for `simulate_data`).
- At the folder root: `banded_validate_manifest.csv`, `banded_validate_batch.slurm`, `banded_unit_checks.slurm`, `validate_cycle_checks.slurm`, and an empty `logs/`.
- R packages on `R_LIBS_USER` (`$HOME/BQTF/ops/Rlib:$HOME/R/library`): `Matrix` (a recommended package shipped with R), `MASS`, `GIGrvg`, `invgamma`, `MCMCpack`, `coda`; job 1 also `piqp`. Not assumed: check with `Rscript -e 'for (p in c("Matrix","MASS","GIGrvg","invgamma","MCMCpack","coda","piqp")) cat(p, requireNamespace(p, quietly = TRUE), "\n")'`. `spam` and a compiler are not needed.
- The modules and library path in the Slurm files are those of the E-T21 harness batch (`GCC/14.3.0`, `R/4.5.2`).

## What is not available, and what stays pending

- The **pinned** sampler returns only θ draws: no σ² and no w. The share of w² at the floor (the memo's hazard) is therefore measured only through the banded sampler (`onizuka_impl = "banded"`, pilot) or through the in-memory-instrumented pinned arm of the validation (σ² only).
- **Time limits for n = 1000 and 2000** are `NA` in `time_limits` until a pilot sets them; `batch_table` refuses to build a batch with an `NA`. The n = 2000 budget is not decided here.
- **Decision (a)** is held at the published shape 1/2; the shape-1 switch exists only in the banded sampler and is refused in production. **Decision (d)** (X = i/n) stays `"index"`.
- Production use of the banded sampler (a derived engine rather than the authors' file) needs the validation to pass and an explicit go.

## Layer-2 result (job 3078464) and the follow-up diagnostics

**Result.** `AGREEMENT_RULE_FAIL` (`results/banded_validate_3078464/`): the Laplace cells agree except one coordinate (lap|S|0.50|Normal, max |z| 4.9 against 4.5, at the left-boundary coordinate j = 1); all six HS cells fail on every clause. The rule is **unchanged** (HQ is to be told before any change). Speed-up of the banded sampler end to end at n = 500: about 7-10x (HS), 8-17x (Laplace).

**Static findings (nothing run).**
- A line-by-line diff of the pinned HS and Laplace samplers (BQTF:85-152, 228-292) against the banded ones shows the non-theta blocks are text-identical: the updates of w, nu, tau², xi (HS), gamma, nu (Laplace), sigma², v, the clamps, the starts, the update order and the product `ww*tau2vec` entering the precision. The differences are the theta draw, `eta` computed from the sparse `D`, the `aux_shape` argument (default 0.5, the pinned literal), recording lines that use no random numbers, and the return. The in-memory edit of the pinned arm in `banded_validate_run.R` changes only the final `return(th.pos)`.
- In the HS cells the **pinned** sigma² has posterior sd 0.018-0.021 and ESS 530-750, against 0.006 and about 2,000 for the banded HS sampler **and for both Laplace arms** (which agree, sd 0.006, ESS about 1,900). The banded HS sigma² behaves like the Laplace one; the pinned HS sigma² is higher (0.152 against 0.137) and much noisier. The four pinned chains agree among themselves (the differences are 25-35 between-chain standard errors), so this is not a within-chain Monte Carlo error that a different seed would remove, unless all chains share a slow region from the common start.
- **Leading hypothesis (not shown):** the dense theta draw of the pinned file is numerically inaccurate on ill-conditioned HS states. The HS precision weights are 1/(w tau²), up to about 1e11 (8% of the w² draws sit at the 1e-6 floor); the Laplace weights stop at 1e6. A dense `solve` followed by an `eigen` draw with clipped negative eigenvalues loses the small-variance (stiff) directions at that conditioning, which adds roughness noise to theta, inflates sigma² and widens the intervals, as observed. The banded Cholesky is backward stable for this structure. `banded_diagnose.R` Part 2 tests this directly on realistic states.
- **Laplace 4.9:** at 492 z tests it is not plausible as pure chance if the ESS-based errors were exact (p about 1e-6 per test), but the within-chain ESS error at the boundary coordinate with K = 4 is itself uncertain; and two Laplace S cells (lap|S|0.50, 0.95) have 10% of the w draws at the floor and elevated shares of |z| > 2 (0.12, 0.15), so a milder version of the same numerical mechanism is possible. The A/A control on the Laplace cells separates the two.

**Diagnostics to run (new files; nothing changed in the pre-registered rule).**
- `banded_diagnose.R`, `banded_diagnose.slurm`: Part 1 is the deterministic block check (same fixed theta replaces the theta draw in the pristine pinned, the instrumented pinned and the banded sampler, 20 sweeps, both priors, two configurations; every other block compared; also shows the in-memory edit changes nothing). Part 2 measures kappa(Q), the dense-inverse error, the negative eigenvalues that `mvrnorm` clips, and the Mahalanobis statistic of 2,000 pinned and 2,000 banded draws on realistic HS and Laplace states harvested from a 1500-sweep banded run. The banded sampler gained a `theta_hook` argument (tests only) and returns its final state with `extras = TRUE`.
- `make_aa_manifest.sh`, `banded_aa_manifest.csv`, `banded_aa_batch.slurm`: a second independent set of **pinned** chains (chains 4-7, seeds different from set A), the same 12 cells, 48 tasks (HS first: rows 1-24).
- `banded_aa_read.R`: compares pinned A with pinned B (the A/A control), pinned A with banded, pinned B with banded and pinned A+B with banded, under the layer-2 statistics, with the pre-registered rule applied unchanged. It also reports, for information only, statistic A' (Welch t between independent chains on the posterior means, 4 + 4 chains), next to statistic A (within-chain ESS z). If the A/A comparison fails, the rule is miscalibrated for HS and the code is not necessarily wrong; if it passes while the banded comparison fails, there is a real difference between the samplers.
