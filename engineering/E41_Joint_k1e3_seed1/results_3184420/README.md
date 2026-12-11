# E41 results: the E30 floored joint sampler at κ = 10⁻³, seed 1 (job 3184420)

**Order:** Felipe, 2026-12-10, via HQ: "run joint sampler to see how the MSE compares wrt the existing table just one seed for now". HQ ruled that mixing is information only: no R̂, ESS or D1 criterion gates this report.

**Run.**
- Sampler: E30 `Joint_Sampler_Floored.R` (c1135ef6), run through E30's `joint_run.R` (ab33d2c3), unchanged. The `harness_priors.R` beside it is the E41 copy with `KAPPA <- 1e-3` (P16), giving ℓ_n = 5590.2.
- Designs: VS and S × Normal, Mixed and Beta; n = 500; J = 6 at τ = .90/.93/.96/.97/.98/.99; data seed 1; 30k sweeps with 10k burn-in, thinned by 5; chains 0 and 1, pooled.
- Run folder: `/scratch/fb31/BQTF/runs/E41-joint-k1e3-s1-20261210`. Readers: 3184700 (E41) and 3184638 (validation A seed 1). Data-identity check: 3184804.

**Validity.**
- 12/12 tasks exited 0, and every chain has status `ok`.
- `n_z_guard` = 0 everywhere. Every minimum gap is finite and > 0: the smallest is 8.4·10⁻¹⁰ over draws and 8.4·10⁻¹⁰ over sweeps.
- Point estimates show 0 crossings between neighbouring levels.
- Each chain ran 15–22 minutes, with peak RSS 1.90–2.02 GB (sacct MaxRSS).

**Files.**
- `summary/`: the E41 per-chain and per-(design, level) fits from `e41_read.R`, which reuses E30's `read_run` unchanged.
- `summary_valA_2ch/` and `summary_valA_4ch/`: validation A's seed-1 E30 fits at κ = 10⁻⁴ (job 3131081), read under HQ's seed-1 waiver. These use the same y and truth; `e41_ycheck.R` shows `identical()` holds for all 6 designs.
- `e41_comparison.csv`, `e41_summary_by_design.csv`, `e41_diagnostics.csv`: from `../e41_compare.R`, a clerical merge with no model compute.

**What each comparison is.**
- **Seed 1 against seed 1:**
  - against the published joint's own seed-1 fit (October 7, 30k/10k, `joint6_oct7_per_task_metrics.csv`), at τ .96–.99 only, since no per-seed archive in the repo covers .90/.93. The data are the same seed of the same generator, the pairing VALIDATION_PLAN D3 uses;
  - against E30 at κ = 10⁻⁴ (validation A), on the same y, verified.
- **Seed 1 against a 100-seed mean:** the paper's rows (joint, individual, Onizuka HS/Laplace, ADMM). Seed 1 is a hard seed for VS Normal: the published joint's seed-1 MSE is 1.4–1.9× its 100-seed mean. These ratios are therefore indicative only.
- **Not available:** per-seed archives of the individual, Onizuka and ADMM extreme runs. The PC copy of `legacy-quant-reg-20261122` is not at the path recorded in E09, and a search did not find it.

**Headline (geometric-mean MSE ratios).**

| design | E41 / published joint, seed 1, τ .96–.99 | E41 (κ 10⁻³) / κ 10⁻⁴, seed 1 | E41 s1 / paper joint 100-seed mean | E41 s1 / best competitor 100-seed mean |
|---|---|---|---|---|
| VS Normal | 0.994 (3/4 wins) | 1.118 (0/6 wins) | 1.818 | 1.642 |
| VS Mixed | 0.906 (3/4) | 1.006 (3/6) | 0.994 | 0.810 |
| VS Beta | 0.744 (4/4) | 1.616 (0/6) | 1.137 | 1.295 |
| S Normal | 0.806 (4/4) | 0.993 (4/6) | 1.686 | 2.314 |
| S Mixed | 0.895 (4/4) | 0.799 (6/6) | 0.763 | 0.695 |
| S Beta | 0.847 (4/4) | 0.970 (6/6) | 0.828 | 1.038 |
| all | 0.862 (22/24) | 1.058 | 1.139 | 1.192 |

**Floor and κ.**
- On VS the floor binds at κ = 10⁻³:
  - λ/ℓ_n is 1.02–1.40, with floor share 8–29% (VS Normal, VS Beta) and 2–16% (VS Mixed).
  - At κ = 10⁻⁴ the VS posterior λ sat at 0.37–0.72 × the κ = 10⁻³ floor.
  - The larger floor over-smooths VS, most of all VS Beta (×1.6 MSE).
- On S the floor never binds (S Normal, S Beta) or barely does (S Mixed at high τ: share ≤ 9%). There κ = 10⁻³ is equal to or better than 10⁻⁴.

**Coverage and mixing (information only).**
- Pointwise 95% band coverage is 0.22–0.93. It falls with τ (0.2–0.5 at τ ≥ 0.96) and is about the same at κ = 10⁻⁴.
- Max split-R̂ is 1.00–1.23, except VS Beta at 1.13–1.91.
- Median θ bulk ESS is 93–2234.
- Acceptance is 0.48–0.51 at every level.
