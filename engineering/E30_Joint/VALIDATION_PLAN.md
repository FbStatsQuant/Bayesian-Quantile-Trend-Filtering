# E30 validation plan: the floored joint sampler at the paper's extreme designs (v1.1, 12-06; Sol review 3 folded in)

**Status:** draft. Nothing runs until Sol has reviewed this plan, HQ has approved it, and the ED has submitted it.
**Frozen:** the decision rule in §6 is frozen once Sol's review is folded in, before any task runs (as E31 §6 was).
**Inputs:**
- `DESIGN_SPEC.md` (v1.2) and the code at the commit named in §7;
- the tests in `tests/test_e30.R`, whose results are in `LOG.md`;
- HQ rulings R1–R6 (`E30_LEAD_BRIEF.md` §0b).

## 1. Questions

1. **Q1 (R5 gate).** Does the floored joint sampler (E30, prior P2) run at n = 500 with six levels and every move on, with no stop, an exact minimum gap ≥ 0 over every stored draw, and zero guard hits?
2. **Q2 (convergence).** Does it converge at the paper's extreme designs, using the E31 §6.1 standard?
3. **Q3 (accuracy).** Against the current paper joint (OLD, the published configuration), what are its MSE, MAD, coverage and MCIW, level by level?
4. **Q4 (R6 stress cell).** At VS, mixed-normal noise, τ = 0.99, does it degrade against the published row (joint MSE 0.1240, se 0.0041, 100 seeds, b₀ = 10⁻²)?
5. **Q5 (paper claim).** Does the joint fit still beat the individual fits at these levels? The paper's claim is 35 of 36 configurations.

## 2. Designs

- n = 500, k = 2, levels τ ∈ {0.90, 0.93, 0.96, 0.97, 0.98, 0.99}.
- Baselines VS and S × noises Normal, Beta and Mixed: the paper's extreme table (`paper/sections/simulations.tex` §sim:extreme), 6 designs.
- Data from the paper's generator `simulate_data`. `joint_run.R` asserts on every task that it equals the joint sampler's own generator (brief §6).
- **Seeds 1–5**, the first five of the paper's 100.

## 3. Arms (R3: hypers frozen; the arms differ only in the sampler and its options)

| Arm | Sampler | Prior | Settings | Chains |
|---|---|---|---|---|
| **E30** | `gibbs_joint_floored` | P2 (`harness_priors.R`): Gamma(1, n⁻³) on [ℓ_n, ∞), κ = 10⁻⁴, the same at every level | spec §2 (see the settings list below) | 4, with λ_j⁽⁰⁾ = μ_c ℓ_n, μ = (1.01, 10, 100, 1000) |
| **OLD** | `method/joint` `gibbs_joint_pmala` (the current paper joint) | Gamma(1, b₀), b₀ = 10⁻² (VS), 10⁻³ (S), the published October 7 values | capped metric, no line draws, δ adapted throughout, λ⁽⁰⁾ = m, pilot-fit start, 30k/10k | 4 (same chain seeds) |
| **IND** | `gibbs_joint_floored` with J = 1, one level at a time. This is bit-identical to the harness individual sampler (test a1). | P2 | the harness settings | 2 |

**E30 settings (spec §2):**
- 30,000 sweeps, 10,000 burn-in, 200 warm-up sweeps with λ held;
- uncapped square-root metric;
- line draws: 40 in burn-in, then the E24 rule frozen;
- ASIS with q ∈ {10, 20, 40};
- δ frozen after burn-in;
- z unclamped, with the guard set to stop.

**Notes on the arms (v1.1, Sol review 3 #2):**
- **E30 is the only joint candidate** for the running horse. No other sampler-option variant is proposed; the extension in §6 D1 is not a variant.
- **OLD is the *current-code* paper joint** (`method/joint` today), rerun on the same data seeds and chain seeds, so E30 vs OLD is paired. It is NOT the published October 7 sampler, which differed in four ways: null-space ASIS, the older inverse-Gaussian arithmetic, λ drawn during the warm-up, and the y-plus-offsets start.
- **ARCH** = the published October 7 per-seed joint MSEs (`experiments/extreme_quantiles/tables_4lev_20261023/inputs/joint6_oct7_per_task_metrics.csv`, levels 0.96–0.99) is kept as a separate, archived comparator, used in D3 (paired by data seed) and reported elsewhere; the 100-seed published means are reported as the benchmark.
- **IND** = `gibbs_joint_floored` with J = 1 (unclamped z; identical to the harness individual sampler whenever no z leaves the harness clamp, test a4), 2 chains, the first two chain seeds of the joint arms. It serves only Q5 (D4); an IND fit counts in D4 only if its max split-R̂ ≤ 1.05, otherwise its cell is reported as unevaluable.

## 4. Tasks, cost and batches

PC pilot (12-06; 8-core Windows PC, one core per task; NOTS cores are similar or faster), measured through `joint_run.R` on VS Mixed n = 500, data seed 1, 700 sweeps, 400 of them burn-in:

| Task | Seconds per sweep after the warm-up | 30k sweeps (core-h) |
|---|---|---|
| E30, J = 6 | 0.109 (76 s / 700 sweeps) | 0.91 |
| OLD, J = 6 | 0.38 (266 s / 700 sweeps; the capped-metric IPM path) | 3.2 |
| IND, J = 1 (τ = 0.99) | 0.029 (20 s / 700 sweeps) | 0.24 |

| Batch | Tasks | Core-h (pilot × 1.0) | Wall request per task |
|---|---|---|---|
| A: E30 + OLD, 6 designs × 5 seeds × 4 chains × 2 arms | 240 | 120 × 0.91 + 120 × 3.2 ≈ 490 | E30 2 h, OLD 5 h |
| B: IND, 6 designs × 5 seeds × 6 levels × 2 chains | 360 | ≈ 86 | 1 h |
| Reserve: the D1 extension (E30, 60k/20k) for failing designs only | ≤ 120 | ≤ 220 | 4 h |

- **Production staging BLOCKER (E32 review 2 R3):** `joint_run.R` copies the full draw array (about 10–15 GB at n = 4000, J = 6). No joint production at n ≥ 2000 is staged before that memory fix. n = 500 (this plan) is not affected.
- **Production staging BLOCKER (HQ 12-07, E32 kernel R1):** no joint production at n ≥ 1000 (including S at n = 4000) before an n ≥ 1000 joint validation passes with the interior-point path exercised and gated. Its size and cost are proposed after A. (Validation A stays at λ ≤ 5.6·10⁵, below the ~3·10⁶ regime where the pre-fix kernel failed, so A does not exercise the fix there.)
- Order: batch A (240) first, then B (360), then the reserve only if D1 triggers it. One batch in flight at a time (E29); each ≤ 500 tasks. A + B = 600 tasks; with the full reserve the plan totals ≤ 720 tasks, so the reserve is a separate later batch inside the shared cap as the ED schedules it.
- Before production requests are fixed, the E30 phase timing (warm-up, burn-in and retained sweeps, from `seconds_warm`, `seconds_burn` and `seconds_sampler`, all on the sampler's own clock; `seconds` adds the setup) and the peak memory (Slurm accounting) are read from the first completed batch-A tasks. OLD records only its total time.
- Memory: the retained draws are 20,000 × 500 × 6 doubles (0.48 GB) plus the summaries' copies, so request 4 GB per joint task and 2 GB per IND task.
- Caveats on the pilot:
  - the PC also carried other departments' R jobs;
  - 200 of the 700 pilot sweeps are warm-up;
  - the OLD acceptance was still collapsing at the top levels by sweep 700 (0.00–0.16 at τ ≥ 0.93), so its IPM share, and with it its cost, may fall later.
  The wall requests are ×1.5 the pilot estimate, rounded up.

## 5. Metrics (`joint_read.R`)

Per fit (the chains pooled) and per level:
- MSE, MAD, coverage and MCIW. Bands: the mixture of the chains' empirical CDFs on the full 0.25% quantile grid, inverted per index.
- Crossings of the pooled estimate.
- Minimum gap over every stored draw and every sweep after the warm-up.
- Split-R̂, rank-normalised: the maximum of the bulk and folded versions, on log λ_j, U_j = ‖Dθ_j‖₁, loglik_j, σ_j and the worst of 41 θ_j coordinates.
- Bulk ESS for U, λ and loglik. Tail ESS on 1{θ ≤ q₀.₀₂₅} and 1{θ ≥ q₀.₉₇₅} at the 41 coordinates.
- ESS per second.
- Acceptance, support-rejection share, IPM share and line counts.
- Counters: line rounding, line singletons, z guard, z values outside the harness clamp, σ guard.
- Errors are reported as results, never dropped.

## 6. Decision rule (v1.1; FROZEN after Sol's review; computed by `joint_read.R`, nothing else is looked at)

Inputs are reconciled against the manifests: a fit is evaluable only if every expected chain is present once, with the manifest's settings, no error and finite results (no pooling over surviving chains). An unevaluable fit fails every gate that needs it.
- **D0 (validity, R5).** Every expected E30 six-level chain (main run and any extension): status ok (no stop), n_z_guard = 0, and both minimum gaps (every stored draw; every sweep after the warm-up) finite and ≥ 0. n_line_round is reported; a non-zero count is printed as a TYPE-2 FLAG and goes to the ED. (OLD records only the gap over its stored draws.) **Any failure:** no horse; type 2 to the ED and HQ.
- **D1 (convergence, the E31 §6.1 standard).** Per design, at **every seed and every level** (the manifest must hold exactly 5 seeds for the design): the fit is evaluable; max split-R̂ (log λ, U, loglik, σ and the 41 θ coordinates) ≤ 1.05; bulk ESS ≥ 400 for U, λ and loglik; tail ESS ≥ 400 at all 41 coordinates; and max split-R̂ ≤ 1.01 in at least 4 of the 5 seeds at each level. An undefined statistic (NA) fails. θ diagnostics use the stored traces thinned by 5.
  - **D1b, projection mixing gate (amendment 1, 12-07; HQ ruling on E32 review 2 R2; written before any batch-A draw exists).** The line draws move θ_j along at most q_L directions (null space plus the smoothest eigenvectors of DᵀD; at n = 500, q_L ≤ min(n − 4, ⌈1.1 n ℓ_n^{−1/3}⌉) = 67 because λ ≥ ℓ_n = 559), and δ_j is throttled by box rejections, so the rough part of the trends could mix slowly without showing in λ, U or loglik. D1b checks it directly:
    - **Projections:** 8 FIXED unit vectors v_1..v_8 = the eigenvectors of DᵀD at smoothness ranks 80, 100, 150, 200, 250, 300, 400, 490 (rank 1 = smallest eigenvalue), computed ONCE on the lead's PC and stored in `projections/proj_n500.csv` (content digest e462cde6… = md5 of the values as %.17g, one per line, LF, independent of the file's line endings; orthonormal to 1.6e-15, null-space component 1.6e-13). Ranks ≥ 80 > 67 make them orthogonal to every possible line span, and they cover the rough spectrum from moderate (rank 80) to the roughest (490). The runner reads the file, checks its shape and content digest and stores the digest with the traces (it never re-decomposes: H-2, eigenvectors are BLAS-dependent) and saves, per chain and level, the traces vᵀθ_j over all retained sweeps (`proj_post`, keep × 8 × J). Other n stop until a file is registered.
    - **Statistic:** per fit (design, seed, level) and projection k, for each chain c, z_c,k = |m_c − mean_{c′≠c} m_c′| / √(se_c² + Σ_{c′≠c} se_c′² / (C − 1)²), with m the chain mean and se its batch-means standard error (50 batches); the fit's statistic is max over c and k (4 × 8 = 32 comparisons).
    - **Gate:** max z < 4 at every seed and level of the design; a missing, non-finite, misshapen (not retained sweeps × 8 × J) or unregistered (wrong digest) trace fails D1 only (it does not make the chain fail D0). Failing it is failing D1: the design gets the one 60k/20k extension, then "not converged". Under exact mixing the nominal false-alarm rate is about 32 × 6·10⁻⁵ ≈ 0.2% per fit and about 6% over a design's 30 fits (union bounds, normal approximation; estimated standard errors and dependence make these nominal); the extension is the second chance. The threshold is not tuned.
    - Applies to the E30 six-level fits (D1); computed and reported for OLD and IND, not gated there.
  - **Extension:** triggered by D1 alone. Each failing design gets one run of E30 at 60k/20k on the same seeds, chain seeds, levels, arm, n and thinning (the reader refuses any other extension manifest), written to its own folder (`out_ext/`); its chains must pass D0. For an extended design the extension's fits replace the main ones in D1–D4. Failing again: reported as not converged (HQ), never tuned.
- **D2 (accuracy against current-code OLD).** For each of the 36 (design, level) cells, r = the geometric mean over the 5 seeds of MSE_E30 / MSE_OLD (paired by data seed). PASS: all 36 cells evaluable, every r ≤ 1.25, the geometric mean of the 36 r ≤ 1.05, and E30's mean coverage ≥ 0.80 in every cell. An unevaluable OLD fit makes its cell unevaluable, so D2 fails and HQ decides.
  - *Reading note (E32 R2; wording only, no gate change):* the OLD arm (`method/joint`) carries a finite-precision mismatch: its proposal noise comes from chol(P) and its Hastings norms from P directly (about 1e-9 in log α normally, larger inside σ spikes). E30-vs-OLD comparisons must not be read as exact on the OLD side. E30 uses one square-root factor for the noise and both norms (`prox_box_sqrt.cpp:87–107`).
- **D3 (R6 stress cell, VS Mixed, τ = 0.99).** Two paired ratios over seeds 1–5: r_OLD = geometric mean of MSE_E30 / MSE_OLD, and r_ARCH = geometric mean of MSE_E30 / MSE_ARCH (the published October 7 per-seed values; exactly one finite, positive archived MSE per seed 1–5, else the stress cell is unevaluable). No degradation: both ≤ 1.25. Reported with them: the E30 5-seed mean and the 100-seed published 0.1240 (se 0.0041). A degradation (or an unevaluable stress cell) goes to HQ as a prior-choice result, and the recommendation is held for HQ even if D0–D2 pass. No tuning.
- **D4 (paper claim, reported, not gating).** The number of cells where E30's joint mean MSE (over seeds) is below IND's; fewer than 30 of 36 is flagged to HQ and Writing.

**Recommendation:**
- D0, D1, D2 and D3 pass: E30 with these settings is the joint running horse for the 12-12 refit.
- D0 passes and anything else fails: `JOINT_RESULT.md` lists the failing items and HQ decides.
- D0 fails: no horse.
- **Staged production manifest:** promoted only when (i) every E30 correctness gate in `LOG.md` has passed, (ii) the E31 `RESULT.md` names the prior (if not P2, the manifest is regenerated with that arm: a config change), and (iii) HQ approves.

**Deliverables:**
- `JOINT_RESULT.md`;
- `JOINT_LAMBDA_SPEC.md`, updated with the verified results;
- a staged production manifest for the 12-12 refit: 6 designs × 100 seeds × 4 chains = 2,400 E30 tasks, about 2,200 core-h (0.91 each), in 5 files of ≤ 480 tasks.

## 7. Job spec (for the ED; submitted only after HQ approves this plan)

- **Run folder:** `runs/E30-val-<date>/`. It holds:
  - `code/`, built by `bash engineering/E30_Joint/sampler/stage_code.sh <repo> runs/E30-val-<date>/code`;
  - `joint_run.R`, `joint_read.R` and `harness_priors.R`, copied beside each other, with `projections/proj_n500.csv` in a `projections/` folder beside them (shape and content digest checked by the runner);
  - the manifests;
  - `out/`, plus `out_ext/` for the D1 extension only.
- **sha256 (prefixes)** at the final commit ab33d2c3 (or the commit named in the go message); hashes are of the committed blobs (LF). `stage_code.sh` prints the full values; check them before submission.

  | File | sha256 prefix |
  |---|---|
  | `Individual_Sampler_PMALA_Augmented_h.R` | 0f6cc26d |
  | H01 `prox_admm_metric.cpp` | ce4cf22c |
  | `prox_box_metric.cpp` | e42e541e |
  | `Joint_Sampler_PMALA_Augmented.R` (OLD) | 339a1660 |
  | `Joint_Sampler_Floored.R` | c1135ef6 |
  | `prox_box_sqrt.cpp` | d6a5d591 |
  | generator source | 300d2b66 |
  | `joint_run.R` | 117960bd |
  | `joint_read.R` | 6c6e8b66 |
  | `harness_priors.R` | 9bee99e3 |
  | `val_A.csv` | ef20694b (committed blob, LF) |
  | `val_B.csv` | 30d1eca5 (committed blob, LF) |
  | `projections/proj_n500.csv` | 427ea5e9 (committed blob, LF); content digest e462cde6… (checked by the runner) |

- **Batch A:** `Rscript --vanilla joint_run.R code manifests/val_A.csv out $SLURM_ARRAY_TASK_ID`.
  - 240 tasks, 1 core each, about 490 core-h.
  - Wall time: E30 rows 2 h, OLD rows 5 h. If the Slurm file takes one wall time per array, use 5 h for all 240 tasks.
  - 4 GB per task.
- **Batch B:** `val_B.csv`, 360 tasks, about 86 core-h, 1 h wall, 2 GB per task.
- **Reserve:** the D1 extension, built only if D1 fails: E30 at 60k/20k for the failing designs; ≤ 120 tasks, ≤ 220 core-h, 4 h, 4 GB, written to `out_ext/`.
- **Read:**
  ```
  Rscript --vanilla joint_read.R out manifests/val_A.csv,manifests/val_B.csv val [out_ext manifests/val_ext.csv | - -]     <repo>/experiments/extreme_quantiles/tables_4lev_20261023/inputs/joint6_oct7_per_task_metrics.csv
  ```
