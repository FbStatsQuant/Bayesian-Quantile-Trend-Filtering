# E-T21 P3 lead: run log (two-level Gamma, floor on the joint law)

NOTS run folder: `~/BQTF/runs/E-T21-P3-20261203/`. Job-name prefix `bqtf-t21-p3`. Slot cap 200.

## 2026-12-03: code (b1dc6ea)

- `sampler/Individual_Sampler_PMALA_Augmented_p3.R`: a copy of the shared sampler at 9f2476f with `hyper = "p3"` added.
  - `hier <- hyper %in% c("gamma_rate", "p3")`, `flr <- hyper %in% c("p1", "p2", "p3")`: the λ draw is `rtgamma_lower(a0 + m, b + U, ℓ_n)` at the
    current b, Block 3c is unchanged, ASIS holds b on η ≥ log ℓ_n, the start is clamped to ≥ 1.01ℓ_n. `rough = "m2"` is refused under P3 (no test).
  - Test 14 `test_p3()` (added to `run_tests()` after test 11): (a) prior-only Gibbs vs the truncated Beta; (b) (θ, λ, b) Gibbs + ASIS vs IS;
    (c) `gibbs_pmala_aug(hyper = "p3")`, σ learned, vs IS. WRONG controls: λ untruncated, ASIS unfloored, the "truncate λ | b" law.
    Binding and free regimes.
- `proto_p3_run.R` (24 tasks: the proto1 grid's P2 rows relabelled P3; same cells, data seeds, chain seeds), `proto_p3_read.R`
  (comparison arm a parameter; G read from lead P2's folder), `p3_tests.R`, `p3_repro.R`, `p3_task.sh`, Slurm scripts.

## 2026-12-03: staging

- `code/` copied from `~/BQTF/runs/E21-E1-20261202/code/`; `sha256sum -c SHA256SUMS` passes (7 files). The sampler sha256 `2d179ae9…fa63`
  (9f2476f) is kept as `orig/Individual_Sampler_PMALA_Augmented_9f2476f.R`.
- `code/method/individual/Individual_Sampler_PMALA_Augmented.R` replaced by the patched copy, sha256 `6c588d59…97cb`.
- `proto_p3_run.R` staged as `proto_p3_run_v1.R` (`c474e91f…d98b`); all staged files equal their b1dc6ea blobs.

## Units and coordinates (alignment register R2)

- y is used in its native units: the paper's generator output, with **no rescaling** anywhere in the sampler or the runner.
- The prior is on **raw λ**, independent of σ (D4 learned-σ clause): (a, α, β) = (1, 1, 1000) and κ = 1e-4, both on raw λ.
- **This default is not unit-equivariant.** If y → cy, the equivalent raw penalty is λ/c, but ℓ_n = κn^{r−1/2} and β stay where they are. With σ learned, the unit-scale floor is σκ, which moves with σ (σ̃ ≈ 0.139 here). In unit scale, β is σ₀β ≈ 139.

## Note on the rulings' "at the pilot sizes ℓ_n < β" (alignment register R17)

- That remark (rulings §4.4, Q3 note) describes the earlier **n = 250** pilots (ℓ_n = 98.8 < β = 1000). It does **not** carry over to these runs.
- At the E26 sizes, ℓ_n = 3162 (n = 1000) and 1.01e5 (n = 4000), both ≥ β = 1000. So the β-free window bound of prop:tlg(b) applies at both pilot sizes.

## Slot use

| Job | Script | Indices | Tasks | Purpose |
|---|---|---|---|---|
| 3051497 | p3_check.slurm tests | – | 1 | test 11 + test 14 on the patched sampler |
| 3051498 | p3_check.slurm repro | – | 1 | fixed / gamma_rate / p1 / p2 identical to 9f2476f (n = 250) |
| 3051499 | p3_n1000.slurm | 0 | 1 | smoke: P3 VS n1000 chain 0 |
| 3051596 | p3_n1000.slurm | 1-3, 8-11, 16-23 | 15 | rest of n1000 (Block A + B), after the ED head's GO (diff approved; smoke 0.75x quote) |
| 3051597 | p3_n4000.slurm | 4-7, 12-15 | 8 | n4000 Block A |

## 2026-12-03: results of the checks and the smoke (all on node bb2u16c1)

- **3051497 tests: PASS.** Test 11 on the patched copy passes, with the same lines as signed off. Test 14 passes, and every WRONG control fails where the floor binds:
  - (a) prior only: WRONG untruncated KS p = 0; WRONG "truncate λ | b" KS p = 1e-277.
  - (b) WRONG untruncated: max z 36, min λ/ℓ 0.07. WRONG ASIS unfloored: z 38, min λ/ℓ 0.08. WRONG "truncate λ | b": E b z 26.3.
  - (c) WRONG ASIS unfloored: z 33, min λ/ℓ 0.04.
  - Where the floor is free, all variants pass, the WRONG ones included. Correct variants: max z ≤ 2.12 in (b) and ≤ 0.94 in (c); KS p ≥ 0.32 in (a).
  - 6.8 min TotalCPU, peak RSS 1.6 GB.
- **3051498 repro: PASS.** fixed, gamma_rate, p1 and p2 at n = 250 (3000 sweeps, production settings) give `identical()` results on all 40 fit fields
  (everything except seconds) to 9f2476f. The p3 short chain stays ≥ the floor; floor share 0. 1.8 min.
- **3051499_0 smoke, P3 VS n1000 ch0:** TotalCPU 486.7 s = **0.135 core-h** (0.75 × the 0.18 quote). q = 46, λ̃ = 1.39e4 (ℓ_n = 3162), σ̃ = 0.139,
  b̃ = 1.14e-4, floor share 0. MSE 0.00327, coverage 0.936. ESS: U 553, λ 558, loglik 3186, θ p05 1345. Peak RSS 1.07 GB.

## 2026-12-03: gate G2 closed

- The TD head signed off `hyper = "p3"` (b1dc6ea) at statement level against prop:tlg(b): theory/T21_Natural_Prior/SIGNOFFS.md, c711fcc.
  P3 results can be quoted as a kernel-tested arm.
- TD's note, which is not a gap: the window bound needs ℓ_n ≥ β. That holds from n ≈ 631 at κ = 1e-4 and β = 1000, so it holds at n = 1000 and 4000.

## 2026-12-03: CW Fable advisory items (register §6, 87092ea): decisions

- **A4 (store y; assert identical y across arms): ADOPTED.**
  - The reader asserts identical `y` whenever both arms stored it. Otherwise it prints a NOTE and falls back to the truth-only check.
  - The v1 result files (mine and P2's G/G5) do not store `y`, so v1 is read with the truth-only check. Same generator, data seed and code snapshot: this is register R2/R10's pairing by construction.
  - The v2 runner will store `y`.
- **I1 (burn-in λ diagnostic): ADOPTED.**
  - The reader prints, per arm and chain, the burn-in median λ (`line_lambda_tilde`, the window that sets q) over the retained median. That works on the v1 files already, since both fields are saved.
  - The v2 runner will also save a thinned burn-in λ trace and the ratio itself.
  - v1 shows the reason: at VS n4000 the ratio is about 1.6 (λ̃ at burn-in end 6.7–7.7e5, retained median 4.1–4.5e5).
- **I2 (dispersed starts) and I3 (longer n = 4000 burn-in):** these come through P2's common v2 spec.
- **I6 (P3 parity row in the test-13(c) style), I7 (ASIS clamp at the floor), I9 (one parameterised runner and reader):** deferred to the merge, as the ED head ruled.

## 2026-12-03: Astra-H alignment review (ALIGNMENT_REVIEW_ASTRA.md, a42a2a8): decisions (MISALIGNMENTs are mandatory)

The v1 read was held until these were fixed. The frozen rule is unchanged; only its implementation in `proto_p3_read.R` is fixed.

- **H07 (exact roster): FIXED.** For P3 and G, all 8 cases must be present. Each must hold exactly chains 0–3 (Block A) or 0–1 (Block B), once each,
  with chain_seed = 30001 + 10·cell + 100000·chain and the expected cell label. Anything else, or any unexpected case, stops the read.
  A G5 S-case that is present must be exact; a missing one is printed, not gating. Spreads compare only exact, identical rosters.
- **H08 (floor sanity): FIXED.** Check 4 now requires, in every P3 chain, a finite floor > 0, the same in every chain and equal to
  floor_kappa·n^{2.5}, and finite floor shares in [0, 1]. A positive share is allowed. G and G5 have no floor and are not checked.
- **H09 (comparator gating): FIXED.** Only a missing G fit or a non-finite or non-positive G MSE fails check 4. A non-finite G mixing
  diagnostic prints a FLAG and does not veto P3. Every P3 summary must still be finite.
- **H10: FIXED.** Coverage and width are labelled "chain-average (exploratory)": they average the per-chain intervals.
- **H11: FIXED.** ESS per core-h is printed for U, loglik, λ, σ, θ median and θ p05. Unavailable comparator timing is labelled as such.
- **H12: FIXED** in `proto_p3_run.R`, comments only. b0 = 1e-3 is a valid start and is E b of the UNfloored hierarchy. Under the joint
  floor at a = α = 1, b's marginal is Exp(β + ℓ_n), with mean 1/(1000 + ℓ_n). The start is unchanged.
  The staged `proto_p3_run_v1.R` (b1dc6ea) differs from the repo file only in these comment lines, so the v1 runs are unaffected.
- **H01 (shared `line_core` endpoint): with HQ and the ED head.** The reader now prints max |θ| per cell, over the saved draws (41 indices,
  all retained sweeps) and the band endpoints, against the range of the truth. This is reported with the v1 read.
- **H02 (test 14(b, c) IS weights may have infinite variance): held**, pending the ED head's reconciliation with the CW Fable. If it
  stands: a heavier-tailed IS proposal and a rerun (< 0.1 core-h).

## 2026-12-03: H28, H01 snapshot, H02 rerun setup

- **H28 (read job exit status): FIXED (3da7fed).** `p3_read.slurm` runs under `set -euo pipefail`, checks that every output is non-empty,
  and writes to a fresh per-job folder `read_<jobid>/`. It cannot read an earlier CPU file, and any failing step exits non-zero.
  - The pre-H28 read (job 3051861) is kept as `read_3051861_preH28/`.
  - The H28 rerun (job 3051901, exit 0) gives byte-identical `read_result.txt`.
- **H01:** the v1 snapshot `code/` is untouched. A fresh snapshot `code_h01/` = `code/` + `prox_admm_metric.cpp` from 73256b9
  (sha256 `ce4cf22c…`) + the P3 sampler from 1faca4d (sha256 `209e012a…`; only `test_p3` changed, the sampler code is as at b1dc6ea).
  The H02 rerun and v2 use `code_h01/`, or a successor of it.
- **H02 (HQ: approved): FIXED in the test (1faca4d).** Test 14(b, c) now uses an exact accept–reject reference instead of IS:
  - (λ, b) from the jointly floored prior; the k = 0 differences iid Laplace(λ);
  - (b): θ₁ from its Gaussian factor, accept with prob ∏_{i≥2} exp(−aᵢ(θᵢ − rᵢ)²/2);
  - (c): σ ~ IG(a_σ + n − 1, b_σ), θ₁ = y₁ − ALD(σ, τ), accept with prob exp(−Σ_{i≥2} ρ_τ(yᵢ − θᵢ)/σ);
  - iid accepted draws (≥ 2e5), so the SEs are sd/√N. ℓ_med comes from an unfloored accept–reject run.
  - The chains, chain seeds and WRONG controls are unchanged, and so is part (a).
  - Job 3051907 on `code_h01/`.

## 2026-12-03: v1 read (job 3051901; frozen rule, as it stands, no re-cut)

| Block A cell | MSE P3/G | split-R̂ max (P3) | pooled ESS min (P3) | Verdict |
|---|---|---|---|---|
| VS n1000 | 1.095 (rule 1 FAIL) | 1.0028 | U 2124 | **FAIL** (accuracy) |
| VS n4000 | 0.659 | λ 1.2495, U 1.2248 | λ 270, U 361 | **FAIL** (R̂, ESS) |
| S n1000 | 0.557 | 1.0031 | λ 2563 | **PASS** |
| S n4000 | 0.259 | λ 1.0124, U 1.0103 | λ 1312 | **FAIL** (R̂) |

- **Decision: P3 passes 1 of 4 Block A cells. P3 does NOT meet the pre-registered rule.**
- Spread lines:
  - VS n1000: seeds 1.095 / 1.027 / 1.041 (mean 1.055).
  - S n1000: 0.557 / 0.146 / 0.432 (mean 0.378); against G5: 0.596 / 0.171 / 0.510.
  - VS n4000, per chain: 0.656–0.666.
  - S n4000, per chain: 0.252–0.264; against G5: 0.285–0.304.
- Burn-in λ̃ / retained median λ (I1): VS n4000 1.62–1.69, S n4000 0.83–0.93; about 1 elsewhere. Both n4000 failures go with λ not at
  equilibrium when q was frozen (q 49–51 at VS n4000, 17–18 at S n4000).
- Floor share 0 everywhere. H01 scan: max |θ| ≤ 4.15 (VS, truth range [1, 4.0]) and ≤ 1.29 (S, truth range [−1, 1]). No outlier.
- Core-h: P3 total 6.251 (smoke 0.135, n1000 0.105–0.136 per chain, n4000 0.51–0.57 per chain).

## 2026-12-03: H02 reconciled (register §7, 8255184); H09 note

- **H02 is real** (the CW Fable and Astra-H agree). Of the two acceptable fixes, I chose **Astra-H's exact accept–reject reference**
  (1faca4d), not the defensive Gamma-mixture IS proposal. Accept–reject gives iid draws, so the reference SEs are sd/√N with no
  weight-moment condition at all.
  - The rerun is job 3051907: test 14 (a, b, c) with every WRONG control, on `code_h01/` (H01-patched kernel, fresh snapshot).
  - Until it passes, P3 is quoted as kernel-tested with that qualification.
- **H09:** no v1 verdict depends on the loosened check 4. In read job 3051901, every G summary that `finite_ok` covers was finite in
  all four Block A cells: no FLAG or SANITY line was printed. So the old rule (G must be finite) gives the same check 4 in every cell.

## 2026-12-03: ED wind-down status (11:00 CT; NOTS SSH paused)

- **Ran:** smoke and 24 v1 tasks (3051499, 3051596, 3051597); tests and repro (3051497, 3051498); v1 read (3051861 pre-H28, 3051901).
  v1 verdict: 1 of 4 Block A cells.
- **Pending on NOTS, unread:** 3051907, the H02 test-14 rerun on `code_h01/`. Read it after the all-clear; it goes to TD for G2.
- **Not built or launched:** the P3 arm of VS pilot v2. It waits for P2's spec; A4 and I1 are adopted for its runner.
- **Merge items:** I6, I7, I9.

## 2026-12-03: H02 rerun read (job 3051907, after the NOTS all-clear): PASS

- Test 14 passes with the accept–reject reference on `code_h01/` (H01-patched kernel). 0.083 core-h.
- Correct variants: max |z| ≤ 2.43 in (b) and ≤ 2.14 in (c); KS p ≥ 0.32 in (a).
- Every WRONG control fails where the floor binds (z 37–93, or a draw below the floor). Every variant passes where the floor is free.
- The result is appended to TEST14_RESULT.md, for TD (G2 qualification).
- H01: the ED head reports the kernel fix passed (740032f), and none of 23,100 paired draws at the v1 states differed. v1 is unaffected.
