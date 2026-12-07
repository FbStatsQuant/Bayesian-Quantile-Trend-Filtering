# E32 T1: suite reruns on the PC (2026-12-07)

Test helper T1 (Opus 5.5), for the ED. The order was to re-run the existing correctness and exactness suites on the PC and report the gates. No sampler, kernel or test file was edited; every run used snapshot copies plus a wrapper in this folder. One log per test is in `logs/`.

**Summary.** No gate failed anywhere.
- H: tests 1–14 pass (7 runs), and rtg_check passes. Test 15 was stopped at the 30-min cap; every gate it reached passed.
- Old joint J: test_prox P1–P8 and test T1–T4 pass.
- Banded O: unit checks (i)–(iv) pass; both energy checks are done (report only).
- E30: a/r/k/d were dropped by the ED; b2/c/c2 were not run (over the PC limit); b3 was skipped (NOTS-only).
- New tests T-J1/T-J2/T-J3: all correct arms pass; see `../TJ/README.md`.

**Compute.** The runs used the PC only: Windows 10, R 4.6.1 (ucrt), Rtools sourceCpp. From 11:20 the ED's budget was at most 1 concurrent R process, so the runs are sequential (before 11:20, up to 4). Four foreign T5-EXP R workers were running throughout, so the PC was about 3–4× slower than NOTS. Each run had a 30-min cap (`launch.sh`, `timeout 1800`).

**Packages.** coda is not needed (test_e30.R carries its own effectiveSize). Note: coda appeared in the user library at 11:19 today, installed by another agent, not T1. With the ED's approval, clarabel 0.11.3, GIGrvg 0.8, invgamma 1.2 and MCMCpack 1.7-2 were installed from CRAN (https://cloud.r-project.org, Windows binaries), with their dependencies MatrixModels 0.5-4, mcmc 0.9-8, quantreg 6.1 and SparseM 1.84-2. They went into a private library in the T1 scratchpad (`R_LIBS` set for those runs only; the user and system libraries are untouched). See `logs/PKG_install.log`.

## Files tested (sha256)

| File | sha256 |
|---|---|
| H `engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R` | 0f6cc26dc9fca3c14212add11f549c648b6ef587b1543921261fe9cedb58def8 |
| H01 kernel `engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp` | ce4cf22ca7a48e1dab5fb65aa52777687dcb57198f36449708f846f24c159ad1 |
| `method/joint/prox_box_metric.cpp` (compiled first by H's `load_prox_cpp`; also J's box kernel) | e42e541e0da871e7d505d26bcb4a964cd941e6920d6599e7f7e0b13cc0424e0a |
| J `method/joint/Joint_Sampler_PMALA_Augmented.R` | 339a1660e86b32d6721f777cc2d1b4f1a84ad4c022859f03e3c2145f9bf1b4af |
| J's unbounded kernel `method/individual/prox_admm_metric.cpp` | e5308028b463484bcd7e683c5b1dbd29d24190cd8330497592e2c7cfe7992a7c |
| `method/individual/Individual_Sampler_PMALA_Augmented.R` (J test T1 compares with it) | f72302c235c67e10b05db1bdbdbc768529a1b48ac962e23fbbb6b8f62369aca3 |
| E30 `Joint_Sampler_Floored.R` (staged, not tested: E30 a/r/k/d dropped) | 78e7300d300f6cd704e3455b54db57a0e2c56effa6c0c25fa2e73fc3305d0649 |
| O `engineering/E31_Engines/BQTF-function_banded.R`, `banded_unit_checks.R`, `banded_energy_check.R`, pinned `Extreme_Onizuka/source/BQTF-function.R` | in the O logs' headers |

## Gate table

| Suite | Test (log) | Gates (enforced by) | Result | Key values | Runtime (wall) |
|---|---|---|---|---|---|
| H | tests 1–8 (`H_t1_8`: `run_tests()` with its calls to tests 9–15 removed in memory) | stopifnot, tests 1, 2, 3, 3b, 4a–c, 5, 6, 6b–d, 7, 8 incl. WRONG controls | **PASS** ("all tests passed") | 6b E λ z 3.65 (< 4, same as NOTS); 6b WRONG 132; 8 block WRONG 170 | 23.1 min |
| H | test 9, P4 (`H_test_p4`) | stopifnot | **PASS** | binding-floor KS p 0.0082 (> 1e-3, same as NOTS); joint WRONG detected | 5.9 min |
| H | test 10, cap fix (`H_test_capfix`) | stopifnot (a)–(j) incl. WRONG | **PASS** ("test 10 passed") | (d) WRONG sd z 94.7; (e) WRONG 43.2; (f) WRONG E λ z 12.1 | 23.0 min |
| H | test 11, P1/P2 floor (`H_test_floor`) | stopifnot incl. WRONG | **PASS** ("test 11 passed") | (b) WRONG untruncated z 152; (c) WRONG ASIS unfloored z 22.7 | 15.6 min |
| H | test 12, σ/λ fixed (`H_test_fixed`) | stopifnot incl. WRONG | **PASS** ("test 12 passed") | WRONG (2λ) mean z 42; (b) WRONG 2σ₀ sd z 58 | 15.6 min |
| H | test 13, rough M1/M2 (`H_test_rough_e`) | stopifnot incl. WRONG | **PASS** ("test 13 passed") | (c) WRONG log Q dropped E U z 68.5 | 8.9 min |
| H | test 14, P3 (`H_test_p3_e`) | stopifnot incl. WRONG | **PASS** ("test 14 passed") | | 13.3 min |
| H | test 15, ramp-Pareto (`H_test_rp_e`) | stopifnot | **NOT COMPLETED: stopped at the 30-min PC cap** (rc 124) | Every gate reached passed: (a) all rows, (b) all rows incl. WRONG, (c) ramp and free, (d) 4 of 6 cases (3 correct + WRONG weights). Not reached: (d) WRONG plus_only, WRONG asis_jac, and the guards block. Projected about 40 min on this loaded PC (NOTS ran it in E31-B check2). | 30.0 min (cap) |
| H | rtg_check (`H_rtg_check_e`) | KS p > 1e-3 and min x ≥ ℓ per row (exit 1), then test 11 | **PASS** ("RTG CHECK PASSED"; "test 11 passed") | 45/45 rows ok across both branches (envelope and inverse CDF), min KS p 0.005; test 11 identical to its own run | 9.0 min |
| E30 | a, r, k, d | gate() + exit status | **dropped (ED 12-07)**: E30 is being changed (guard, IPM factorisation, runner); the E30 lead reruns them on the final sha | sampler 78e7300d staged only | — |
| E30 | b2, c, c2 | | **not run: over the PC limit** (on 12-06: b2 29.4 min, c2 29 min, c not logged separately; under today's heavier load they would exceed the 30-min cap) | | — |
| E30 | b3 | | skipped (NOTS-only, per the brief) | | — |
| J | `test_prox` P1–P8 (`J_prox_full_pkg`, with clarabel) | stopifnot | **PASS** ("all optimisation-kernel tests passed") | P4: Clarabel 108/108, max rel gap vs Clarabel 0.0, err vs tight 8.7e-11; P6: rel gap 1.9e-9 (< 1e-8), err 5e-10; P7 bitwise; loader sourceCpp | 1.3 min |
| J | `test` T1–T4 (`J_tests`) | stopifnot incl. T3b WRONG | **PASS** ("all sampler tests passed") | T1 bit-identical to the individual sampler incl. RNG; T2/T3 max z 1.89/1.86; T3b WRONG 28.0; T4 0 crossings | 6.5 min |
| O | `banded_unit_checks.R` (i)–(iv) (`O_banded_full_e`, packages from the private library) | check() + final stop() | **PASS** (BANDED_UNIT_CHECKS_SUCCESS; 38 PASS, 0 FAIL) | (ii) benign max z 2.61, wide 3.31 (≤ 4.5); var ratio 0.994/0.992; (iii) 8/8 smoke; (iv) timing informational (banded 0.022–0.070 s/sweep, speed-up 58–1536×) | 25.9 min |
| O | `banded_energy_check.R hs VS` (`O_energy_hs_VS_e`) | report only (no gate) | done | banded EXACT (mean/n 1, var/(2n) 0.989); pinned dense NOT EXACT (29.4, 54.8); κ(Q) 6.9e12 | 0.5 min |
| O | `banded_energy_check.R lap S` (`O_energy_lap_S_e`) | report only | done | banded EXACT; pinned exact within error (1.000, 1.016); κ(Q) 1.25e8 | 0.5 min |
| T-J | T-J1/T-J2/T-J3 (new tests, `../TJ/`) | pre-registered, see `../TJ/README.md` | correct arms 4/4 **PASS**; WRONG A, C detected; WRONG B no gate result; T-J3 PASS (both kernels) | max \|z\| 1.45 / 1.96 / 3.40 / 2.32 | about 5.5 min per chain |

**How the gates are enforced.** H tests 1–15: every gate is a `stopifnot` inside the test function, so "completed without error" (the `T1 RESULT` line, exit 0) means all of that test's gates passed; WRONG controls are asserted too (for example `stopifnot(max(zz_) > 8)`). J `test_prox` and `test`: `stopifnot`, which prints "all … tests passed". E30 `test_e30.R`: `gate()` records PASS/FAIL, and the exit status is non-zero if any gate fails. Banded unit checks: `check()` prints PASS/FAIL, and the script ends with `stop()` unless all pass. `banded_energy_check.R` is report-only (no gate). rtg_check: KS p > 1e-3 and min ≥ ℓ per row, exit 1 on failure, plus test 11's `stopifnot`.

**Reproducibility.** 74 of the 98 printed result lines of H tests 1–12 are byte-identical to the NOTS final-suite log (`engineering/E21_Hier_Lambda/results/final_suite_job3038003.log`, 12-02). The rest are timing lines, or come from parts of tests 7/8/10/11/12 that changed after the 12-02 sampler snapshot (a81950fb). Every value in the identical lines matches, including test 6b's E λ z = 3.65 (gate < 4) and test 9's floor-binding KS p = 0.0082 (gate > 1e-3). Both are seeded values close to their gates, and both are unchanged since NOTS.

## Process notes (no effect on any gate)

- `logs/killed_budget/`: when the budget dropped from 4 processes to 1 (11:20), I killed my runs of tests 1–8, 10 and 12. The background queue then started tests 13, 14 and 15, which I also killed (TaskStop had not stopped the queue's shell). All were re-run whole, one at a time.
- `logs/crashed/`: the first T-J3 runs stopped on a kernel error that the harness did not yet catch (fixed by T-J3 amendment 1, a harness change only). One T-J1 adaptT run read `test_tj.R` while it was being amended and stopped on a parse error; it was re-run.
- Placeholder status files (not starting with `rc=`) mark jobs the queue skipped (dropped, deferred or reordered by the ED) and name the re-queued copy.
