# E31 Lead B: staging of the readiness checks (for the ED head)

Run folder: `~/BQTF/runs/E-T21-E31B-20261204/` (new; Lead B's own). The harness snapshot `~/BQTF/runs/E-T21-H-20261204/code/` is only
read (sampler `Individual_Sampler_PMALA_Augmented_h.R` md5 `e69388fe…6b276b`, kernel `prox_admm_metric.cpp` md5 `408cf0b5…f465`,
sha256 `ce4cf22c…9ad1`). The scripts check both md5s and the "E-T21 H01" marker, and stop on a mismatch.

Files (from this folder at the commit named in LOG.md), into the run folder:

| Run folder path | Source |
|---|---|
| `b_check.slurm`, `b_tests.R`, `b_test15b.R`, `b_repro.R` | `engineering/E_T21_Proto/E31_B/` |
| `ref/Individual_Sampler_PMALA_Augmented_9f2476f.R` | `git show 9f2476f:engineering/E21_Hier_Lambda/sampler/Individual_Sampler_PMALA_Augmented.R` (md5 `0a70606a…80ca`, sha256 `2d179ae9…fa63`) |
| `ref/Individual_Sampler_PMALA_Augmented_p3_1faca4d.R` | `engineering/E_T21_Proto/P3/sampler/Individual_Sampler_PMALA_Augmented_p3.R` (= 1faca4d; md5 `a7124e6f…ec37`, sha256 `209e012a…d535`) |
| `ref/Individual_Sampler_PMALA_Augmented_rp_2e38c44.R` | `engineering/E_T21_Proto/SF_RP/sampler/Individual_Sampler_PMALA_Augmented_rp.R` (= 2e38c44; md5 `e9a02a80…52d1`, sha256 `2aed4b92…0837`) |
| `logs/` | empty |

The 9f2476f file may already be on NOTS as `~/BQTF/runs/E-T21-SFRP-20261203/orig/` (sha256 `2d179ae9…fa63`); copying it is fine.

Submit (6 tasks, one array):  `cd ~/BQTF/runs/E-T21-E31B-20261204 && sbatch b_check.slurm`

Estimated cost: about 1.5 core-h in total (tasks 2–3 about 0.1 each, as tests 11 and 14 before; task 4 about 0.3–0.5; task 1 about 0.3 for 22
short n = 250 chains; tasks 5–6 about 0.2–0.4 each). Wall-time limit 2 h per task, 6 GB.

Pass criteria, in the logs `logs/bqtf-t21-e31b-check_<job>_<i>.out`: task 1 prints `REPRO PASS`; tasks 2–6 print `E31-B TESTS PASSED`
(each test stops on any failed gate). Lead B reads the logs and records every line that the reviews asked for (FG-1: skipped controls,
the sampler-level ASIS control's z).

## Round 2 (E32: P6 with σ learned), job `b2_check.slurm`

Same run folder `~/BQTF/runs/E-T21-E31B-20261204/` (output: `logs/bqtf-t21-e31b-check2_<job>_<i>.out`). Reads the harness snapshot `code/`
as staged by the ED head on 12-04: sampler `_h.R` = 6dffccb (sha256 `0f6cc26d…`, md5 `a8b888f0…663b`), kernel sha256 `ce4cf22c…`
(md5 `408cf0b5…f465`); both md5s and the H01 marker are checked by the scripts.

| Run folder path | Source | sha256 |
|---|---|---|
| `b2_check.slurm` | this folder | `168fed1f…10e8` |
| `b2_tests.R` | this folder | `61018711…8f28` |
| `b2_repro.R` | this folder | `adc535a5…97ff` |
| `b_test15c.R` | this folder | `123946ee…1356` |
| `ref/Individual_Sampler_PMALA_Augmented_h_a745240.R` | `git show a745240:engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R` | `597fbcf0…7c03` (md5 `e69388fe…276b`) |

Submit: `cd ~/BQTF/runs/E-T21-E31B-20261204 && sbatch b2_check.slurm` (5 tasks). Estimate ≈ 0.6 core-h (round 1 took 0.62 for comparable
work: test 14 ≈ 0.1, test 9 ≈ 0.05, repro2 ≈ 0.1, 15C parts ≈ 0.15 each). Limits 2 h, 6 GB per task.
Pass: task 1 `REPRO2 PASS`; tasks 2–5 `E31-B ROUND 2 TESTS PASSED`.
