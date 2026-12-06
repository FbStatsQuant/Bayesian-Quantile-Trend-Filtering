# E30 validation plan: the floored joint sampler at the paper's extreme designs (v1 DRAFT, 12-06, for Sol's review)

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

**Notes on the arms:**
- **E30 is the only joint candidate** for the running horse. No other sampler-option variant is proposed; the extension in §6 D1 is not a variant.
- **OLD** reruns the published configuration on the same seeds, so the comparison with E30 is paired. One difference from the published runs: the published October 7 package started from y plus offsets, and OLD starts from the E-13a pilot fit. The published 100-seed means are reported alongside as a reference.
- **IND** uses 2 chains, because its convergence is E31's question. Here it serves only Q5.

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

- Batch A runs first. B can follow A or interleave, as the ED schedules within the 600-task cap. Each batch is ≤ 500 tasks, as the E29 rule requires.
- Memory: the retained draws are 20,000 × 500 × 6 doubles (0.48 GB) plus the summaries' copies, so request 4 GB per joint task and 2 GB per IND task.
- Caveats on the pilot:
  - the PC also carried other departments' R jobs;
  - 200 of the 700 pilot sweeps are warm-up;
  - the OLD acceptance was still collapsing at the top levels by sweep 700 (0.00–0.16 at τ ≥ 0.93), so its IPM share, and with it its cost, may fall later.
  The wall requests are ×1.5 the pilot estimate, rounded up.

## 5. Metrics (`joint_read.R`)

Per fit (the chains pooled) and per level:
- MSE, MAD, coverage and MCIW. Bands are pooled by mixture-CDF inversion of the per-chain tail grids.
- Crossings of the pooled estimate.
- Minimum gap over every stored draw and every sweep after the warm-up.
- Split-R̂, rank-normalised: the maximum of the bulk and folded versions, on log λ_j, U_j = ‖Dθ_j‖₁, loglik_j, σ_j and the worst of 41 θ_j coordinates.
- Bulk ESS for U, λ and loglik. Tail ESS on 1{θ ≤ q₀.₀₂₅} and 1{θ ≥ q₀.₉₇₅} at the 41 coordinates.
- ESS per second.
- Acceptance, support-rejection share, IPM share and line counts.
- Counters: line rounding, line singletons, z guard, z values outside the harness clamp, σ guard.
- Errors are reported as results, never dropped.

## 6. Decision rule (FROZEN after Sol's review; applied by `joint_read.R` output, without looking at anything else)

- **D0 (validity, R5).** Every E30 chain must show all of the following:
  - no stop;
  - n_z_guard = 0;
  - an exact minimum gap ≥ 0 over every stored draw and every sweep after the warm-up.

  n_line_round is reported; a non-zero count is flagged to the ED as a type-2 item.

  **Any failure:** E30 is not recommended, and the case goes to the ED and HQ as type 2.
- **D1 (convergence, the E31 §6.1 standard).** Per design, at every level:
  - max split-R̂ ≤ 1.01 in at least 4 of the 5 seeds, and ≤ 1.05 in all 5;
  - pooled bulk ESS ≥ 400 for U, λ and loglik;
  - pooled tail ESS ≥ 400 at all 41 coordinates, in every seed.

  **A failing design** gets one pre-registered extension: E30 at 60k/20k, on the same seeds, for that design only. If it fails again, the design is reported as not converged. That is a finding for HQ, not a tuning target.
- **D2 (accuracy against OLD).**
  - For each of the 36 (design, level) cells, r = the geometric mean over the 5 seeds of MSE_E30 / MSE_OLD (paired).
  - **Non-inferior:** no cell has r > 1.25, and the geometric mean of r over the 36 cells is ≤ 1.05.
  - **Coverage:** E30's mean coverage is ≥ 0.80 in every cell. (Reported against OLD's, which is usually lower.)
- **D3 (R6 stress cell, VS Mixed, τ = 0.99).**
  - Reported: r for this cell, E30's 5-seed mean MSE, and the published 0.1240.
  - **Degradation** means r > 1.25, or E30's 5-seed mean MSE > 1.25 × 0.1240 = 0.155.
  - A degradation goes to HQ as a prior-choice result. No tuning.
- **D4 (paper claim, reported, not gating).** Count the cells where E30's joint MSE is below IND's (the mean over seeds). Fewer than 30 of 36 is flagged to HQ and Writing.

**Recommendation:**
- If D0, D1 and D2 pass, E30 with these settings is the joint running horse for the 12-12 refit.
- If D0 passes but D1 or D2 fails, `JOINT_RESULT.md` states which cells failed, and HQ decides.
- If D0 fails, there is no horse.

**Deliverables:**
- `JOINT_RESULT.md`;
- a staged production manifest for the 12-12 refit: 6 designs × 100 seeds × 4 chains = 2,400 E30 tasks, about 2,200 core-h (0.91 each), in 5 files of ≤ 480 tasks.

## 7. Job spec (for the ED; filled in after Sol's review)

- **Files:** `engineering/E30_Joint/{joint_run.R, joint_read.R}`, `engineering/E_T21_Harness/harness_priors.R` (copied beside the runner), and the code snapshot built by `engineering/E30_Joint/sampler/stage_code.sh` at commit [hash].
- **sha256:** listed by `stage_code.sh`.
- **Manifests:** `engineering/E30_Joint/manifests/val_A.csv` (240) and `val_B.csv` (360), built by `engineering/E30_Joint/make_val_manifests.R`.
- **Output:** `runs/E30-val-<date>/out/`. One `.rds` per task; the reader writes `joint_fits.csv` and `joint_cells.csv`.
