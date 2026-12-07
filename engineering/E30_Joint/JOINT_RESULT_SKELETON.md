# E30 joint validation A/B: result (SKELETON, no real numbers)

**Status:** skeleton drafted 12-07 from `VALIDATION_PLAN.md` v1.1 (§6 frozen, amendment 1 D1b) and the outputs of `joint_read.R` as exercised by the synthetic read dry-run (`read_dryrun/DRYRUN.md`). Every value below is a placeholder: [to be filled from the real read].
**Read command (plan §7):**
```
Rscript --vanilla joint_read.R out manifests/val_A.csv,manifests/val_B.csv val [out_ext manifests/val_ext.csv | - -]     <repo>/experiments/extreme_quantiles/tables_4lev_20261023/inputs/joint6_oct7_per_task_metrics.csv
```
**Run:** `runs/E30-val-<date>/` [to be filled from the real read]; code commit [to be filled from the real read]; sha256 prefixes checked against plan §7: [to be filled from the real read].
**Files the reader writes (in `out/`):** `val_chains.csv`, `val_fits.csv`, `val_D2_cells.csv`. D0, D1 (incl. D1b), D3, D4 and the recommendation are printed to the console log only; keep the log as `val_read.log`.

## 1. Questions (plan §1)

- Q1 (R5 gate): no stop, exact minimum gap ≥ 0 over every stored draw, zero guard hits → D0. [to be filled from the real read]
- Q2 (convergence, E31 §6.1 standard) → D1 incl. D1b. [to be filled from the real read]
- Q3 (accuracy vs current-code OLD) → D2. [to be filled from the real read]
- Q4 (R6 stress cell VS Mixed τ = 0.99 vs published joint MSE 0.1240, se 0.0041) → D3. [to be filled from the real read]
- Q5 (paper claim, joint beats individual in 35 of 36) → D4. [to be filled from the real read]

## 2. Inputs reconciled against the manifests

A fit = (sampler, arm, baseline, noise, levels, data_seed); evaluable only if every expected chain is present once, with the manifest's settings, no error and finite results (never pooled over surviving chains).

| Batch | Manifest | Expected chains | ok | missing | settings differ | error | nonfinite |
|---|---|---|---|---|---|---|---|
| A (E30 + OLD) | val_A.csv | 240 | [to be filled from the real read] | | | | |
| B (IND) | val_B.csv | 360 | [to be filled from the real read] | | | | |
| Extension (if any) | val_ext.csv | [to be filled from the real read] | | | | | |

Per-chain table (`val_chains.csv`), columns as emitted:
`task, key, sampler, arm, baseline, noise, levels, data_seed, chain, status, min_gap_draws, min_gap_sweeps, n_z_guard, n_line_round, seconds, seconds_warm, seconds_burn, seconds_sampler`

Per-fit-level table (`val_fits.csv`), columns as emitted:
`key, sampler, arm, baseline, noise, levels, data_seed, expected, ok, evaluable, level, tau, mse, mad, coverage, mciw, proj_zmax, rhat_max, essb_U, essb_lambda, essb_loglik, esst_theta_min, essb_theta_med, essb_theta_per_s, lambda_med, acc_post, outside_post, cross_est_next, seconds_total`

## 3. Gates (plan §6, thresholds quoted)

### D0 — validity (R5)
> "Every expected E30 six-level chain (main run and any extension): status ok (no stop), n_z_guard = 0, and both minimum gaps (every stored draw; every sweep after the warm-up) finite and ≥ 0. n_line_round is reported; a non-zero count is printed as a TYPE-2 FLAG and goes to the ED. (OLD records only the gap over its stored draws.) **Any failure:** no horse; type 2 to the ED and HQ."

Reader line: `D0 (R5): PASS|FAIL | E30 joint chains N, failing N | line-rounding events N | warm-up / burn-in share of time x / x`

| E30 joint chains | failing | line-rounding events | TYPE-2 FLAG | warm-up share | burn-in share | D0 |
|---|---|---|---|---|---|---|
| [to be filled from the real read] | | | | | | |

### D1 — convergence (E31 §6.1 standard), with D1b
> "Per design, at **every seed and every level** (the manifest must hold exactly 5 seeds for the design): the fit is evaluable; max split-R̂ (log λ, U, loglik, σ and the 41 θ coordinates) ≤ 1.05; bulk ESS ≥ 400 for U, λ and loglik; tail ESS ≥ 400 at all 41 coordinates; and max split-R̂ ≤ 1.01 in at least 4 of the 5 seeds at each level. An undefined statistic (NA) fails. θ diagnostics use the stored traces thinned by 5."

> **D1b (amendment 1, 12-07).** "**Gate:** max z < 4 at every seed and level of the design; a missing, non-finite, misshapen (not retained sweeps × 8 × J) or unregistered (wrong digest) trace fails D1 only (it does not make the chain fail D0). Failing it is failing D1: the design gets the one 60k/20k extension, then "not converged". Under exact mixing the nominal false-alarm rate is about 32 × 6·10⁻⁵ ≈ 0.2% per fit and about 6% over a design's 30 fits (union bounds, normal approximation; estimated standard errors and dependence make these nominal); the extension is the second chance. The threshold is not tuned." Statistic: "z_c,k = |m_c − mean_{c′≠c} m_c′| / √(se_c² + Σ_{c′≠c} se_c′² / (C − 1)²), with m the chain mean and se its batch-means standard error (50 batches); the fit's statistic is max over c and k (4 × 8 = 32 comparisons)." "Applies to the E30 six-level fits (D1); computed and reported for OLD and IND, not gated there."

> **Extension.** "triggered by D1 alone. Each failing design gets one run of E30 at 60k/20k on the same seeds, chain seeds, levels, arm, n and thinning (the reader refuses any other extension manifest), written to its own folder (`out_ext/`); its chains must pass D0. For an extended design the extension's fits replace the main ones in D1–D4. Failing again: reported as not converged (HQ), never tuned."

Reader table (printed; columns as emitted): `design, seeds, D1` — printed once for the main run and again "after the extension:".

| design | seeds | max rhat_max | min bulk ESS (U, λ, loglik) | min esst_theta_min | max proj_zmax (D1b) | seeds with rhat_max ≤ 1.01 (min over levels) | D1 main | D1 after extension |
|---|---|---|---|---|---|---|---|---|
| VS Normal | [to be filled from the real read] | | | | | | | |
| VS Beta | | | | | | | | |
| VS Mixed | | | | | | | | |
| S Normal | | | | | | | | |
| S Beta | | | | | | | | |
| S Mixed | | | | | | | | |

(The per-criterion columns are derived from `val_fits.csv` rows with sampler = e30 and six levels; the reader itself prints only `design, seeds, D1`.)

D1b reported, not gated, for OLD and IND: max proj_zmax [to be filled from the real read].

### D2 — accuracy against current-code OLD
> "For each of the 36 (design, level) cells, r = the geometric mean over the 5 seeds of MSE_E30 / MSE_OLD (paired by data seed). PASS: all 36 cells evaluable, every r ≤ 1.25, the geometric mean of the 36 r ≤ 1.05, and E30's mean coverage ≥ 0.80 in every cell. An unevaluable OLD fit makes its cell unevaluable, so D2 fails and HQ decides."

> *Reading note (E32 R2; wording only, no gate change):* "the OLD arm (`method/joint`) carries a finite-precision mismatch: its proposal noise comes from chol(P) and its Hastings norms from P directly (about 1e-9 in log α normally, larger inside σ spikes). E30-vs-OLD comparisons must not be read as exact on the OLD side. E30 uses one square-root factor for the noise and both norms (`prox_box_sqrt.cpp:87–107`)."

Reader line: `D2: PASS|FAIL | cells N (evaluable N), max r x, geometric mean r x, min coverage x`

`val_D2_cells.csv`, columns as emitted: `cell, seeds, evaluable, r, coverage_e30` (cell = "baseline noise τ", 36 rows)

| cell | seeds | evaluable | r | coverage_e30 | coverage_IND (context only, not part of the D2 gate) |
|---|---|---|---|---|---|
| [36 rows: to be filled from the real read] | | | | | |

coverage_IND (HQ ruling 12-07): **context only, not part of the D2 gate.** `joint_read.R` does not emit a per-cell IND coverage; it emits IND coverage per fit (pooled over the fit's 2 chains) in `val_fits.csv` (rows with sampler = e30 and a single level). The column is the mean of `coverage` over the 5 seeds of those rows in the same (baseline, noise, τ) cell, derived from `val_fits.csv`; a cell with any unevaluable IND fit is shown as unevaluable. [to be filled from the real read]

Summary: cells [ ], evaluable [ ], max r [ ], geometric mean r [ ], min coverage [ ], D2 [to be filled from the real read].

### D3 — R6 stress cell (VS Mixed, τ = 0.99)
> "Two paired ratios over seeds 1–5: r_OLD = geometric mean of MSE_E30 / MSE_OLD, and r_ARCH = geometric mean of MSE_E30 / MSE_ARCH (the published October 7 per-seed values; exactly one finite, positive archived MSE per seed 1–5, else the stress cell is unevaluable). No degradation: both ≤ 1.25. Reported with them: the E30 5-seed mean and the 100-seed published 0.1240 (se 0.0041). A degradation (or an unevaluable stress cell) goes to HQ as a prior-choice result, and the recommendation is held for HQ even if D0–D2 pass. No tuning."

Reader line: `D3 (stress cell VS Mixed 0.99): no degradation | DEGRADATION or unevaluable: to HQ, recommendation held | paired r vs current OLD x, vs archived Oct 7 seeds 1-5 x | E30 5-seed mean x (published 100-seed 0.1240, se 0.0041)`

| r_OLD | r_ARCH | E30 5-seed mean MSE | published 100-seed | D3 |
|---|---|---|---|---|
| [to be filled from the real read] | | | 0.1240 (se 0.0041) | |

### D4 — paper claim (reported, not gating)
> "The number of cells where E30's joint mean MSE (over seeds) is below IND's; fewer than 30 of 36 is flagged to HQ and Writing." (Plan §3: "an IND fit counts in D4 only if its max split-R̂ ≤ 1.05, otherwise its cell is reported as unevaluable.")

Reader line: `D4 (reported): joint < individual in N of 36 cells (N unevaluable)[ -> flag to HQ / Writing]`

| joint < individual | cells | unevaluable | flag |
|---|---|---|---|
| [to be filled from the real read] | 36 | | |

## 4. Recommendation (plan §6)

> "D0, D1, D2 and D3 pass: E30 with these settings is the joint running horse for the 12-12 refit. D0 passes and anything else fails: `JOINT_RESULT.md` lists the failing items and HQ decides. D0 fails: no horse."

Reader line: `RECOMMENDATION: E30-P2 is the joint running horse | HQ decides (D0 passed; failing items listed above) | NO HORSE (D0 failed: type 2 to ED and HQ)`

RECOMMENDATION: [to be filled from the real read]
Failing items (if any): [to be filled from the real read]

**Staged production manifest:** "promoted only when (i) every E30 correctness gate in `LOG.md` has passed, (ii) the E31 `RESULT.md` names the prior (if not P2, the manifest is regenerated with that arm: a config change), and (iii) HQ approves." Status: [to be filled from the real read].

## 5. Timing and cost (plan §4, read from the first completed batch-A tasks)

| Arm | seconds (median) | seconds_warm | seconds_burn | seconds_sampler | peak memory (Slurm) |
|---|---|---|---|---|---|
| E30 J = 6 | [to be filled from the real read] | | | | |
| OLD J = 6 | | (not recorded) | (not recorded) | (not recorded) | |
| IND J = 1 | | | | | |

## 6. Reading notes (quoted from the plan)

- OLD is the *current-code* paper joint: "rerun on the same data seeds and chain seeds, so E30 vs OLD is paired. It is NOT the published October 7 sampler, which differed in four ways: null-space ASIS, the older inverse-Gaussian arithmetic, λ drawn during the warm-up, and the y-plus-offsets start."
- OLD arm R2 note (E32 R2): see the quoted note under D2; E30-vs-OLD comparisons "must not be read as exact on the OLD side".
- D1b amendment (12-07): written before any batch-A draw existed; the 8 projections are FIXED eigenvectors of DᵀD at smoothness ranks 80–490 from `projections/proj_n500.csv` (content digest e462cde6…), orthogonal to every possible line span; nominal false-alarm rate ≈ 0.2% per fit, ≈ 6% per design; the threshold is not tuned.
- ARCH (the published Oct 7 per-seed joint MSEs) is used only in D3 (paired by data seed); "the 100-seed published means are reported as the benchmark".
- IND serves only Q5 (D4).
- Validation A stays at λ ≤ 5.6·10⁵, below the ~3·10⁶ regime of the pre-fix kernel failure, so A does not exercise that fix (plan §4); no n ≥ 1000 joint production before an n ≥ 1000 joint validation passes.
