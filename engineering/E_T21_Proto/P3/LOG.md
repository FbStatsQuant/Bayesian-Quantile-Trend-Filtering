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
