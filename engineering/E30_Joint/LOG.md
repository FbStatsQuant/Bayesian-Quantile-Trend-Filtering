# E30 log

- 12-06: E30 started (P9; ED order). Read brief §0/§0b, LAMBDA_SPEC, H, K (H01, = repo copy engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp, sha256 ce4cf22c), B, J, paper joint text.
- 12-06: binding inputs received from ED: Astra review items 1-4; z clamp ruling (drop the lower clamp, overflow guard only); HQ R1-R6.
- 12-06: DESIGN_SPEC.md v1 written (milestone 1).
- 12-06: spec v1.2 (Sol review 1: 2 blocking, 5 important, all folded; Astra conditions 1-4 via ED). Code built: sampler/Joint_Sampler_Floored.R, sampler/prox_box_sqrt.cpp (new kernel: pmala_box_move_sqrt, line_sweep_box_c, line_draw_box_c), sampler/stage_code.sh. Smoke (PC, n=100, J=3, P2, 600 sweeps): 4.6 s, min gap > 0, no guard hits. Build note: the E30 cpp is compiled from its own temp folder (sourceCpp linked stray .o files beside the box kernel).
- 12-06: test runs on the PC (≤4 cores; each section ≤30 min). Tooling fix before the first run: coda is not on the PC, so the tests use coda's effectiveSize formula (AR spectral at 0) defined in the test file; no gate changed.
  - (a) 7/7 PASS: J=1 vs harness bit-identical (P2, G), force_box ±Inf bit-identical, noclamp identical (0 z outside the clamp), kernels with ±Inf bounds 0 mismatches.
  - (r) 3/3 PASS: old-joint regression bit-for-bit at J = 1, 2, 3.
  - (k) 18/18 PASS (rtgamma both branches vs quadrature, WRONG untruncated z 17-949; boxed line draws 5 interval types + singleton, wrong=1 hook z 112; k3 norms).
  - k3 history (fixtures only changed; no gate was loosened; every norm matched):
    - k3 (pre-registered): PASS, but the reverse norm was checked 0 times (c = 50, 300/300 proposals outside) and 2 times (c = 1e10, 298/300 outside); max rel err 8.1e-16 / 2.0e-12.
    - k3b (amendment 1, delta 2e-4): FAIL on its coverage clause: reverse IPM 0 / ADMM 283 (c = 50), 0 / 447 (c = 1e10); max rel err 8.7e-16 / 3.5e-12.
    - k3c (amendment 2, one active coordinate, gamma 1e-4): FAIL on coverage: reverse IPM 0 / ADMM 452, 0 / 520; max rel err 8.5e-16 / 3.5e-12.
    - k3d (amendment 3, gamma 0.05 in the one-coordinate half): PASS: reverse IPM 51 / ADMM 251 (c = 50), 20 / 391 (c = 1e10); max rel err 8.6e-16 / 3.5e-12.
    - ED (12-06): no further k3 amendment after a failure without the ED's OK. k3d had already run when that order arrived; k3e (Astra condition 1 identity clause) added after k3d, before k3e runs.
  - (d) 3/3 PASS: n = 200, J = 6, P2, all moves: no stop, min gap 1.2e-6 ≥ 0 over every sweep after the warm-up, line round 0, z guard 0, 0.040 s/sweep. Note: P-MALA support rejections 37-52% per level.
- 12-06: k3e (pre-registered at cd4a9e9, run unchanged) PASS: reverse map identical() to a fresh T_B call in 304 (c = 50; reverse IPM 46 / ADMM 258) and 419 (c = 1e10; 27 / 392) moves, 0 differ. Sol review 2 (independent): CONFIRMED for Astra condition 1 (history-free reverse solve; blind spot: a reuse that leaves the mean unchanged). Sol notes k3b-k3d dropped only the repeat-call determinism check, which k3 keeps.
- 12-06: (b2) sigma fixed PASS (max |z| 1.93 over 41 stats; floor binds 0.204; box binds 0.346; counters 0; min gap 1.0e-7); chain 523 s.
- 12-06: PC pilot via joint_run.R (VS Mixed n = 500 seed 1, 700 sweeps, 400 burn, PC shared with other jobs): E30 J=6 76 s (0.109 s/sweep, 30k ≈ 0.91 core-h); OLD J=6 266 s (0.38 s/sweep, ≈ 3.2 core-h); IND J=1 20 s (0.029 s/sweep, ≈ 0.24 core-h). joint_read.R runs on the pilot outputs. joint_run.R: coda check removed (not used).
- 12-06: VALIDATION_PLAN.md v1 draft, JOINT_LAMBDA_SPEC.md, make_val_manifests.R and manifests/ (val_A 240, val_B 360, prod 2400 staged).
- 12-06: (b2) 11/11 PASS (σ fixed max |z| 1.93; σ learned 2.22; J = 1 noclamp 1.72; floor binds 0.20; box binds 0.34; counters 0); section time 29.4 min. (c) 9/9 PASS: correct ASIS 2.63, λ 1.16, line 1.97, P-MALA 2.31; WRONG ASIS floor omitted 253.8, ASIS box omitted 154.1, untruncated λ 428.0, line box omitted 723.8, line wrong=1 33.5.
- 12-06: Sol review 3 (code, tests, plan): A consistent on static review; B revise. Folded: reader rewritten (manifest reconciliation, complete fits only, NA fails D1, per-chain D0, frozen D0-D4 computed in the reader), runner full quantile grid and pair-wise gap, VALIDATION_PLAN v1.1 (current-code OLD + archived ARCH comparator, paired D3 vs archived seeds 1-5, extension/unevaluable/promotion rules, cap arithmetic), spec v1.3 §8 (bit-identity scope; J = 1 floor path type 1), test c2 pre-registered (Sol #7).
- 12-06: c2 first run crashed before any gate (test-code bug: psi is a scalar in rgig_half and was indexed as psi[todo] -> NA rate). Fixed (psi / 2); no gate or design change; rerun.
- 12-06: Sol review 4 (plan v1.1 re-check): NOT APPROVED on reader details (duplicate chain ids, nonfinite coverage, extension manifest validation, 4-of-5 from observed seeds, D2/D3/D4 completeness on expected grids, phase timing). Fixed: reader rewritten (expected grids from the manifests, every gate NA-safe, extension must equal the pre-registered one), sampler records seconds_warm (timing only; no RNG change), runner stores it. Re-confirmed on the new sampler sha: (a) 7/7, (r) 3/3 bit-identical.
- 12-06: (b3) stopped by the lead at its 30-min PC limit (13:43-14:13) while still generating the J = 3 reference (exact per-level draws kept when ordered; P(ordered) at tau 0.15/0.5/0.85 is small). No gate result. Moved to NOTS (job spec in the milestone message); not re-designed.
- 12-06: c2 second run crashed before any gate (test-code bug: the paired-statistic matrix had 4n+2 columns, the statistic vector 3n+2). Fixed; no gate or design change. Sol review 5: NOT APPROVED (OLD has no per-sweep gap so the reader rejected every OLD fit; finite check missed truth/probs; extension config check; exactly-5-seeds rule; burn-in timestamp; type-2 print for line rounding). All fixed; sampler records seconds_burn (timing only).
- 12-06: Sol review 6: (a)-(c), (e), (f) resolved; (d) clock mix and a new D3 archive-MSE validity check fixed (runner saves seconds_sampler; D3 needs finite positive archived MSEs).
- 12-06: (c2) 9/9 PASS (14:25-14:54): line sweep + z refresh on the joint (θ, z) state with independent GIG z, max z 2.09; WRONG stale z 37.9; own-indicator WRONG: ASIS floor omitted 126.8, ASIS box omitted 76.7, untruncated λ 213.3, line box omitted 362.5; correct ASIS / λ / line: 0 violations.
- 12-06: Sol review 7: plan + reader APPROVED (b9988a6). Gate CSVs of the final runs saved in tests/results/ (a, r on the final sampler sha; k3b, k3c hold the 4 documented coverage FAILs; all other gates TRUE).
- Open: b3 (J = 3 reference) on NOTS, approved by HQ (test_e30.R @92259d7). Validation A/B approved in principle by HQ; release needs b3 PASS and HQ go.
- 12-07: E32 review (engineering/E32_Sampler_Check/REVIEW_E30.md, Fable): works-with-fixes, no correctness defect. ED order: fix R1, add tests P1/P3/R1, one-liner nits.
  - Tests pre-registered before any run: e8aa00f (r1_before/after, rg_save/compare incl. the b3 configuration, p3, p1k0/p1k2). Machine for every bit-for-bit comparison: the lead's Windows PC (R 4.6.1, reference BLAS).
  - On 78e7300d (before the fix): r1_before PASS (the run stops "ordering violated after the level update at sweep 20": R1 reproduced, primary fixture tau 0.90/0.95; no fallback needed); rg_save done.
  - Fix commit: F1 (JF: refresh level J's lower bound after the polynomial guard and assert the order), F2 (JK: the line kernels also stop when [lo, hi] excludes 0), F3 (runner refuses chain > 3), F4 (JOINT_LAMBDA_SPEC "Refused" row; JF header v1.3); VALIDATION_PLAN D2 reading note on the OLD arm's E32 R2 mismatch (wording only). The sampler and kernel sha change: validation A/B must run on the new sha.
  - Logged, not changed (E32 nits): R3 (z guard checks the weight at the σ of the draw; a later σ could overflow only for z near 1e-308, and the kernel would stop); T4 rounding rejection still unexercised (counter 0 in all runs); IPM branch uses the assembled ridge Cholesky (map accuracy only).
- 12-07: HQ rulings on E32 review 2: (R1) kernel fix gated by tr2 + tk1/tk2 + the n = 500 case; (R2) projection mixing gate D1b (amendment 1 to VALIDATION_PLAN, before any A draw): 8 fixed DᵀD eigenvectors (ranks 80-490) in projections/proj_n500.csv (sha256 854a7eef…, md5 401c6961…), runner saves proj_post, reader gates max between-chain z < 4 as part of D1; (R3) production staging BLOCKER logged in the plan: no joint production at n ≥ 2000 before the runner's memory fix (full draw array copy, 10-15 GB at n = 4000, J = 6); (R4) = the guard fix.
- 12-07: kernel fix commit a28e9c6: T_B's own IPM (box_ipm_e30, plain Newton factorisation first, ridge only on failure) and a deterministic never-worse-than-clip(T(x)) fallback; runner refuses metric_sqrt = FALSE. R2 of the kernel review (centring y) is not one line: logged, not changed.
- 12-07: kernel-fix gates on sampler c1135ef6 / kernel d6a5d591: tr2 PASS (gates 1-2 in all 500 instances, n 500/4000, c 1e8-1e16, fallback 0); tk1 new kernel PASS (G <= 0, max|out - comp| <= 0.044, all 28 cells incl. n = 500 at lambda 5.6e5 and 3e6); tk1 WRONG control FAILED AS REGISTERED (HQ ruling): the pre-fix kernel gives G > 1e4 in 13 of 14 cells with lambda >= 3e6 (3.66e5, 4.21e6, 5.99e7, 8.3e5, 1.83e7, 3.55e4, 8.64e6, 2.9e6, 5.94e4, 1.91e6, 1.37e6, 2.06e7, 7.58e5); the 14th (n = 200, lambda 1e8, delta 0.01) gives G = +4.3e3: still positive (vs <= 0 for the new kernel) but below the registered 1e4 bar. The control detects the pre-fix error in all 14; it does not gate the kernel. At n = 500 the pre-fix kernel is fine at lambda 5.6e5 (G -45 / -333) and fails at 3e6. tk2 PASS (0 failures in 400, worst 2.1e-14; WRONG 100/100). k3d, k3e PASS on the new kernel (reverse IPM 51/20 and 46/27). Test-harness crash fixes (competitor solve; tail and wide-segment integration) logged in the test header; no gate change.
- 12-07: Sol review 8 (D1b): APPROVED WITH CHANGES, all applied: false-alarm statement corrected (~0.2% per fit, ~6% per design, nominal); D1b failures stay in D1 (non-finite projections no longer fail D0); projection provenance by a line-ending-independent content digest (e462cde6…) stored with the traces, shape checked; second staging BLOCKER added (no joint production at n >= 1000 before an n >= 1000 validation with the IPM path gated).
- 12-07: final-sha gate set (sampler c1135ef6, kernel d6a5d591; PC, R 4.6.1, reference BLAS; tables in tests/results/e32/): r1_before PASS (on 78e7300d), r1_after PASS; a 7/7 and r 3/3 identical (no IPM path); rg_compare G6 and B3 DIFFER from 78e7300d (both take the IPM branch, changed by the kernel fix; expected) -> b3 reruns on NOTS on the final sha; p3 6/6; p1k0 8/8 (correct 2.16-2.31, WRONG 33.2-377.6, IPM 19, outside 0.44); p1k2 8/8 (correct 1.17-2.81, WRONG 36.5-420.5, IPM 91, outside 0.40); tk1 correct PASS / WRONG failed as registered; tk2 2/2; tr2 2/2; k3d 2/2; k3e 2/2. Runner + reader smoke (2 chains, J = 6, n = 500, 300 sweeps): proj_post saved with the registered digest, shape 50 x 8 x 6; D1b statistic NA only because 50 retained sweeps < 100 needed for 50-batch errors (validation keeps 20,000).

## 2026-12-07: mixing probe and HQ rulings (pointer)

The PC mixing probe is `probe/MIXING_PROBE.md` (a9819f3). It used A's data seed 1 and A's chain seeds, at 12k/4k for J = 6 and 22k/7k for J = 3, so it is a probe, not the D1 standard.

**What it suggests:**
- J = 6 may not reach D1, even with the extension: VS Mixed R̂ 1.16–1.70, and S Normal ESS about 12 at τ = 0.98. J = 3 and the individual sampler do.
- D2's coverage clause (≥ 0.80) looks unreachable at τ ≥ 0.96 for every sampler, IND included.

**HQ rulings (12-07):**
1. Nothing changes in the gates, the plan or the A/B read, since the probe previews A's data. A and B are read exactly as registered once both halves are in.
2. If A confirms that J = 6 does not converge, the registered path applies: the 60k/20k extension, then "not converged". That then goes to Felipe as a design question, not a gate question.
3. JOINT_RESULT.md reports D2 as read, with IND's coverage in the same cells shown beside E30's as context only, plainly labelled as not part of the gate.
4. The probe's burn-in exercised the fixed IPM regime (λ up to 2.8e6 / 7.7e6); see the note at the end of MIXING_PROBE.md. The n ≥ 1000 validation blocker is unchanged.

## STATE at the 15:00 CT stop, 2026-12-07 (ED)

**Code:**
- Final code sha ab33d2c3; docs head f8f1361c.
- b3 PASS on the final sha (job 3131013).
- D1b is Sol-approved.

**Validation (run folder `/scratch/fb31/BQTF/runs/E30-val-20261207`):**
- A's E30 half, job 3131081: 120/120 COMPLETED, not read.
- A's OLD chunk 1, job 3131521: 99 tasks, running.
- The side queue (`sidequeue.sh`, its own lock) submits the remaining OLD rows (21) and B (4 × 90) as room opens. Its reserve is the chain's next pending step.

**Nothing is read until both halves are in.**

**Before the real read:**
1. Fix the read_dryrun reader findings: write D1/D1b/D3/D4, the extension tables and the recommendation to disk; name the failing criterion; add a `val_ext.csv` generator; check the extension manifest first.
2. Run the read as a NOTS compute job (about 2 h).
3. Check `acc_post`: it was 0.00 in the helper's tiny real run.

**Production blockers:** the memory fix for n ≥ 2000, and an n ≥ 1000 joint validation that exercises the IPM path.
- **HQ 12-07, 14:4x:** at the resume, check `acc_post` FIRST, with a medium-length PC run on synthetic data (A's outputs are never opened for it). If acceptance is really 0 after burn-in in a normal-length configuration, that is a correctness-level flag and goes to HQ before any read of A. Reader fixes (1)–(5) are approved for the resume; the read runs as a NOTS job.
