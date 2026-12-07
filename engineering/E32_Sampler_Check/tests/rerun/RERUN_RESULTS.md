# E32 T1: suite reruns on the PC (2026-12-07)

Test helper T1 (Opus 5.5), for the ED. The order was to re-run the existing correctness and exactness suites on the PC and report the gates. No sampler, kernel or test file was edited; every run used snapshot copies plus a wrapper in this folder. One log per test is in `logs/`.

**Compute.** The runs used the PC only: Windows 10, R 4.6.1 (ucrt), Rtools sourceCpp. From 11:20 the ED's budget was at most 1 concurrent R process, so the runs are sequential (before 11:20, up to 4). Four foreign T5-EXP R workers were running throughout, so the PC was about 3–4× slower than NOTS. Each run had a 30-min cap (`launch.sh`, `timeout 1800`).

**Packages.** coda is not needed (test_e30.R carries its own effectiveSize). With the ED's approval, clarabel 0.11.3, GIGrvg 0.8, invgamma 1.2 and MCMCpack 1.7-2 were installed from CRAN (https://cloud.r-project.org, Windows binaries), with their dependencies MatrixModels 0.5-4, mcmc 0.9-8, quantreg 6.1 and SparseM 1.84-2. They went into a private library in the T1 scratchpad (`R_LIBS` set for those runs only; the user and system libraries are untouched). See `logs/PKG_install.log`.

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

GATE_TABLE

**How the gates are enforced.** H tests 1–15: every gate is a `stopifnot` inside the test function, so "completed without error" (the `T1 RESULT` line, exit 0) means all of that test's gates passed; WRONG controls are asserted too (for example `stopifnot(max(zz_) > 8)`). J `test_prox` and `test`: `stopifnot`, which prints "all … tests passed". E30 `test_e30.R`: `gate()` records PASS/FAIL, and the exit status is non-zero if any gate fails. Banded unit checks: `check()` prints PASS/FAIL, and the script ends with `stop()` unless all pass. `banded_energy_check.R` is report-only (no gate). rtg_check: KS p > 1e-3 and min ≥ ℓ per row, exit 1 on failure, plus test 11's `stopifnot`.

**Reproducibility.** 74 of the 98 printed result lines of H tests 1–12 are byte-identical to the NOTS final-suite log (`engineering/E21_Hier_Lambda/results/final_suite_job3038003.log`, 12-02). The rest are timing lines, or come from parts of tests 7/8/10/11/12 that changed after the 12-02 sampler snapshot (a81950fb). Every value in the identical lines matches, including test 6b's E λ z = 3.65 (gate < 4) and test 9's floor-binding KS p = 0.0082 (gate > 1e-3). Both are seeded values close to their gates, and both are unchanged since NOTS.

## Process notes (no effect on any gate)

- `logs/killed_budget/`: when the budget dropped from 4 processes to 1 (11:20), I killed my runs of tests 1–8, 10 and 12. The background queue then started tests 13, 14 and 15, which I also killed (TaskStop had not stopped the queue's shell). All were re-run whole, one at a time.
- `logs/crashed/`: the first T-J3 runs stopped on a kernel error that the harness did not yet catch (fixed by T-J3 amendment 1, a harness change only). One T-J1 adaptT run read `test_tj.R` while it was being amended and stopped on a parse error; it was re-run.
- Placeholder status files (not starting with `rc=`) mark jobs the queue skipped (dropped, deferred or reordered by the ED) and name the re-queued copy.
