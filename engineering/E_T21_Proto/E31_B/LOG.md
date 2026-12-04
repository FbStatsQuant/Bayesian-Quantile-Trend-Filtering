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
