# E31 Lead B (P3, P4, P6): log

Lead B, Opus 5.5 on Claude Third (OWNER_RULES E31). Reports to the ED head. Harness: `engineering/E_T21_Harness/` at a745240 (read only).

## 2026-12-04: merge check and code ↔ definition check (by reading)

- **Merge: CLEAN.** `git merge-file p3 base rp` gives exactly the 4 conflicts; each resolution keeps both sides; the only other change is
  `order = 2L`. `_h.R` = rp copy + exactly P3's code edits + `order = 2L` (and = p3 copy + exactly RP's edits + `order = 2L`); every edit is
  gated by its own hyper. Details: `MERGE_CHECK.md` §1.
- **P3, P4, P6 entries match the stated laws and the signed-off configurations** (P3 = G2's (1, 1, 1000), joint floor, κ 1e-4; P4 = G1's v 1,
  β 1, κ 1e-4, prior scale "none"; P6 = SF-RP's reviewed rp code, knee 2ℓ_n, a_n = n log(en), α 1, σ fixed, M1). `MERGE_CHECK.md` §2.
- **Gaps: no type 2.** Type 1: B-1 to B-5 (`MERGE_CHECK.md` §3). Advisory for the reader: log-λ diagnostics for P6 (FS-06, §4).

## 2026-12-04: readiness checks written (not run)

- `b_repro.R`: merged vs 9f2476f (fixed, gamma_rate, p1, p2, p4 at the harness P4 settings; fixed and p2 at σ fixed), vs the p3 copy (p3 at
  the harness settings), vs the rp copy (rp at the harness settings, with and without M1), and `order` omitted vs 2L. `identical()` on all fields.
- `b_tests.R`: tests 11, 14, 15 from the merged file, plus test 15B (`b_test15b.R`), new:
  - exact accept–reject reference at the runtime α = 1 (FS-04 / RP-3); bounded λ functionals (E log λ, P(λ < ϱ));
  - FG-3 / RP-4: M1 with λ sampled, in sampler runs; part B at n = 8, k = 2 with the production flags (B-spline ASIS q = 4, M1, line rule,
    δ adapted in burn-in, warm 200);
  - FG-4 / RP-1: ASIS alone (Block 3 held by a test-local override of `rp_lambda_draw`; the sampler file is not edited; a hook self-check
    runs first) correct must pass, Jacobian dropped must fail;
  - FG-5 / RP-2: every WRONG control asserted; the knee is chosen from a fixed grid so the controls have power, asserted by `stopifnot`.
    One control (M1 Jacobian with all moves on) is printed as REPORTED, not gated, with its reason.
- `b_check.slurm`: one array of 6 tasks (repro, test 11, 14, 15, 15B-A, 15B-B), ≈ 1.5 core-h. `STAGING.md`: what to copy and the md5s.

## 2026-12-04: ED design update (HQ like-for-like ruling; 5632718, 9d49428)

- P3 and P4 now also run at the oracle fixed σ. B-2's comparability note is resolved.
- P6 with σ learned: refused by the sampler, and not accepted by HQ as a type-1 gap. What it would take to lift that: `MERGE_CHECK.md` §3,
  "P6 cannot run with σ learned". In short: theory or a type-2 approval first, then a one-line code change and a σ-learned exactness test.

## 2026-12-04: Sol readiness review (codex gpt-6.2-sol, high; read only; scope: the 4 merge hunks, the P6 kernel, Lead B's scripts)

Verdicts: (1) merge **clean** (all 4 conflicts reproduced; only other edit `order = 2L`; p4ell/p4lp order, return list and RNG paths
preserved). (2) P6 kernel **correct for the runtime configuration** (branch masses, truncated draws, ASIS term log g(e^η) + η).
(3) test 15B **blocked** (findings 1, 2); accept–reject target exact; hook valid; gated statistics finite-variance; repro meaningful.

| # | Sol finding | Severity | Decision |
|---|---|---|---|
| 1 | 15B knee calibration: no candidate reaches P(λ < ϱ) ≥ 0.1 (Sol replay: best 0.091 in A, ~0.037 in B), so the test stops | BLOCKER | **Fixed.** Grid extended to λ₀·2^(−3:8); admissible P ∈ [0.005, 0.95], power argued from the separation (k₊-only: z ≈ √(P N) > 30 at P = 0.005; weights: odds × e^{±3}); final assert P ≥ 0.005 |
| 2 | `identical(asis_q_grid(8, 2, "fixed"), 4L)` is FALSE (the grid is a double) | BLOCKER | **Fixed:** `length(qg) == 1L, qg == 4` |
| 3 | Harness sampler `rp_tail_Z` / `rp_plus_scalar` (scalar k₊ branch, m ≤ α only) can underflow and drop the k₊ mass at extreme α (e.g. α = 10997, Uϱ = 1e-30) | MAJOR (in the harness file) | **Not a deployment issue; routed to the ED head.** The branch needs m ≤ α; at α = 1 and n ≥ 500, m ≥ 497, so it is unreachable in every E31 configuration. Type 1 numerical (FS-05/SF-11 class). Fix (rescale by the local decay, fail on a zero normaliser) before any use with α ≥ m |
| 4 | RP start guard stops on data that are exactly a degree-k polynomial (posterior still proper) | MAJOR (in the harness file) | **Accepted as a known limitation; routed to the ED head.** Same behaviour as P4's F8 guard; simulated and real data are never exactly polynomial. Type 1 |
| 5 | M1 could be silently bypassed and the correct runs still pass | MINOR | **Fixed:** test-local counting wrapper on `rough_step` (behaviour and RNG unchanged, restored on exit); every M1 run asserts M1 ran in all post-warm sweeps and moved θ at least once |
| 6 | `b_tests.R` with an empty selector prints PASSED | MINOR | **Fixed:** `length(tests) > 0L` |
| – | Test 15 (in the sampler) still skips some WRONG assertions conditionally | (note) | Kept as is (shared file). Its log prints the ϱ-free factor per case; Lead B will list every skipped control when reading (FG-1). 15B gates its own controls hard |

## 2026-12-04: readiness job 3075263 (6 tasks, submitted by the ED head; `~/BQTF/runs/E-T21-E31B-20261204/`): ALL PASS

All tasks COMPLETED, exit 0. md5 of the merged sampler (`e69388fe…`), the H01 kernel (`408cf0b5…`) and the three `ref/` files matched.
Cost: elapsed 5:13 + 3:08 + 6:20 + 10:28 + 6:26 + 5:20 = 36.9 min on 1 core each ≈ **0.62 core-h** (sacct TotalCPU is not populated for
these array tasks; elapsed × 1 CPU used).

| Task | Check | Result |
|---|---|---|
| 1 | repro | **REPRO PASS.** 11 comparisons, all `identical()` on every field (40, or 41 under rp): vs 9f2476f fixed, gamma_rate, p1, p2, p4 (v 1, β 1, κ 1e-4), fixed and p2 at σ fixed; vs the p3 copy (p3 at (1, 1, 1000)); vs the rp copy (rp with M1 and without); `order` omitted = 2L |
| 2 | test 11 | **PASSED** (174 s) |
| 3 | test 14 | **PASSED** (366 s): (b) correct max \|z\| within gates; binding-regime WRONG untruncated z 93, unfloored ASIS z 56, "truncate λ\|b" z 40/37; (c) WRONG unfloored ASIS z 90 |
| 4 | test 15 | **PASSED** (613 s); details below |
| 5 | test 15B A | **PASSED** (371 s) |
| 6 | test 15B B | **PASSED** (305 s) |

**FG-1, test 15 (shared, unchanged) — controls not asserted, by its own guards:**
- (a) `WRONG untruncated` at "no truncation" (the target is untruncated there); `WRONG naive inverse` wherever F(u) is representable (it is
  exact there). It is asserted where F(u) underflows (far tail, n = 1000 k₋ deep: 200,000 bad draws, fails as required).
- (b) `WRONG weights` not asserted at n = 4 deep ramp and n = 1000 deep ramp (both weights are 1: no power); `WRONG k+ only` not asserted at
  n = 1000 "k₊ mode at knee" (weight 0.0032, between the 1e-5 and 0.02 thresholds; KS p 0.21). All other (b) controls asserted and failed (KS p = 0).
- (c) free regime: WRONG controls reported, not gated; they fail anyway (z 15.7, 15.7, 33.0). Ramp regime: all gated (weights factor
  exp(−38.7)): weights z 59.6, k₊ only z 59.6, ASIS without Jacobian z 109.5.
- (d) weights (factor exp(−31.5), gated) z 95.4; plus_only z 95.4; **sampler-level `asis_jac` with Block 3 on: z 67.95 (reported, not gated).**
  Correct runs: max z 1.74 / 2.19 / 0.51.

**Test 15B (closes FG-3, FG-4, FG-5 and FS-04 on the merged sampler at α = 1, exact reference):**
- A (n = 4, k = 0, σ₀ 0.4): knee ϱ = 219.9 (factor exp(56.9)); reference 458,211 iid draws, P(λ < ϱ) 0.0953. Correct: Block 3 + ASIS + M1
  max z 0.52; without M1 0.98; **ASIS alone + M1 0.96**. WRONG, gated: **ASIS alone without Jacobian z 254.9**; weights z 1139.7; k₊ only
  z 120.0. Reported: M1 Jacobian (qjac) with all moves z 36.2 (it is detected even through the exact θ moves). M1 ran in all 200,000 sweeps.
- B (n = 8, k = 2, production flags: B-spline ASIS q 4, M1, line rule q 4, δ adapted in burn-in, warm 200; σ₀ 0.6): ϱ = 25.39 (factor
  exp(82.9)); reference 201,972 iid draws, P(λ < ϱ) 0.0391. Correct production moves max z 2.50; **ASIS alone (q 4) + M1 1.68**. WRONG,
  gated: **ASIS alone without Jacobian z 169.6**; k₊ only z 63.1. M1 ran in all 199,800 post-warm sweeps.
- No silent skips in 15B: every gated control asserted; the fixture power conditions held.

**Status: P3, P4 and P6 are ready on the merged harness sampler.** P6's open gate is only FG-6 (TD statement-level sign-off; TD paused).

## 2026-12-04: E32 (Felipe: P6 may learn σ, type 1): test 15C written (not run)

- Harness sampler 6dffccb (sha256 0f6cc26d…) relaxes the rp guard (ED). Also new since round 1: 563a700 (Lead A S4) changes `rtgamma_lower`'s
  envelope rule: same law, a different RNG path for P3's Block 3 and P4's proposal. So round 2 reruns test 14 (P3) and test 9 (P4) on it.
- `b_test15c.R`: P6 with σ learned ~ IG(0.1, 0.1) (the harness value, kept; the ED head allowed IG(5, 1.25) as in Lead A's test, but the
  production value is used, with data on a small scale so the prior and the data agree on σ's scale and the accept–reject proposal fits).
  Exact accept–reject reference now includes σ. **Gates pre-registered in the file header** before any run: correct runs max |z| < 4 (θ means
  and sds, log σ mean and sd, E log λ, P(λ < ϱ)); WRONG must have max |z| > 8: σ–λ coupling in Block 4 (σ update with shape + m, rate + λU,
  the sigma-scale form), ASIS without the Jacobian (ASIS alone), X4 from k₊ only (Block 3 alone); reported only: σ update with the previous
  sweep's θ (stale value). Part C n = 4, k = 0; part D n = 8, k = 2 with the production flags.
- `b2_repro.R`: a745240 vs 6dffccb identical for fixed, gamma_rate, rp σ fixed (M1 and not); p3/p4 reported; one rp σ-learned chain runs.
- `b2_check.slurm`: 5 tasks, ≈ 0.6 core-h. (A stray `python -` in a local shell command waited on stdin and was stopped; it ran nothing.)
