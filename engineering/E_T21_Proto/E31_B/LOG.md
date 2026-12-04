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
