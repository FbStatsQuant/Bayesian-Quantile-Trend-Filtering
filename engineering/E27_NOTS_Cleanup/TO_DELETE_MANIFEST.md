# TO_DELETE_MANIFEST: items for Felipe's approval (via HQ)

Written by the NOTS clean-up lead, 2026-12-03 (times are NOTS server time, CST). **Nothing here has been deleted.** Part A was **moved** into the holding area `~/BQTF/_to_delete/` (a same-filesystem rename, so it can be put back with `mv`). Part B is left in place and only listed. Real deletion needs Felipe's approval through HQ (OWNER_RULES P8).

The holding area is on the projects filesystem, excluded from git (`/_to_delete/` in the checkout's `.git/info/exclude`), and carries its own `README.txt` and a copy of the per-folder table.

## Totals in the holding area

| Group | Items | Files | Bytes |
|---|---|---|---|
| A1 two E19 preflight run folders | 2 | 24 | 366,609 |
| A2 cache folders of the cancelled E15 job 2894375 | 429 | 4,290 | 469,610,294 |
| A3 two empty job-scratch trees | 2 | 0 (6 empty dirs each) | 334 |
| A4 E12 smoke test files | 1 folder + 1 file | 4 | 3,420 |
| **Whole `_to_delete/` (`du -sb`, counts directory entries too)** | | **4,318** | **469,993,070 (about 448 MiB)** |

## A. Moved to `~/BQTF/_to_delete/` (reversible)

### A1. `runs/` debris (Tier A of the map)

| Old path | Now at | Size | Reason |
|---|---|---|---|
| `runs/E19-default-prior-20261126-preflight/` | `_to_delete/runs/E19-default-prior-20261126-preflight/` | 182,207 B, 12 files | Preflight stub of E19: a code snapshot, one 219-byte log, no output, no manifest. Superseded by `runs/E19-default-prior-20261126`. Repo citations of the folder name: 0. |
| `runs/E19-default-prior-20261126-preflight-retry/` | `_to_delete/runs/E19-default-prior-20261126-preflight-retry/` | 184,402 B, 12 files | The retry stub: same shape, one 2,298-byte log, no output. Citations: 0. |

The only files that carry any information are the two logs and the `code/` snapshots (copies of tracked repo files). Checksums taken before the move (file path is relative to the folder):

| sha256 | Folder | File |
|---|---|---|
| `51df4caaeaff6ef958a3b54e586703b29fbe2e3f441624a4198f6a74b8cb7bd2` | …-preflight | `code/engineering/E14_Inner_Rerun/DATA_MATCH.md` |
| `fb71417808460915b3d95604d88e00a5ea5f4c1e60ed35fee841b7ad34577aeb` | …-preflight | `code/engineering/E14_Inner_Rerun/e14_data.R` |
| `8843887370466632027a8ea983e109dbef3c8bde3b886b802cfe707fb22b63c0` | …-preflight | `code/engineering/E14_Inner_Rerun/e14_run.R` |
| `5c86bde9fcbff8ffce0f1666e26e76ddc5d24e11467336e3ab89beddd0609f6a` | …-preflight | `code/engineering/E19_Default_Prior/e19_run.R` |
| `8ef4cd283238f9c07e4ee6b10e12b94551eef62f97125c56d5798a0364065741` | …-preflight | `code/engineering/E19_Default_Prior/e19.slurm` |
| `300d2b6678771f03aa281d41e82d0056b2735572e563748033c782f05c74d324` | …-preflight | `code/experiments/interior_quantiles/individual_nots_20261003/source/Individual_Sampler_PMALA_Augmented.R` |
| `6036c5003834fbf8c0006f0afc75bc69071f3ac19285c2787c0be332eeaa7f77` | …-preflight | `code/method/individual/Individual_Sampler_PMALA_Augmented.R` |
| `e5308028b463484bcd7e683c5b1dbd29d24190cd8330497592e2c7cfe7992a7c` | …-preflight | `code/method/individual/prox_admm_metric.cpp` |
| `e42e541e0da871e7d505d26bcb4a964cd941e6920d6599e7f7e0b13cc0424e0a` | …-preflight | `code/method/joint/prox_box_metric.cpp` |
| `2e530275d2ae380ac85f133e97751ba15f7a7852ff8b7f30a3d978a07f1791ba` | …-preflight | `code/run_manifest.dcf` |
| `c5a30b6bd68995e32a45d1042fe24e2eddb4dffc2fb4cda4e0dbb36d1bf10ea3` | …-preflight | `logs/bqtf-e19-preflight_2931381.out` |
| `129f35818c0ea3d89309b8bc615584f1b6b3231bb9057931b4f1f008bab68483` | …-preflight | `slurm_job_id` |
| `51df4caaeaff6ef958a3b54e586703b29fbe2e3f441624a4198f6a74b8cb7bd2` | …-preflight-retry | `code/engineering/E14_Inner_Rerun/DATA_MATCH.md` |
| `fb71417808460915b3d95604d88e00a5ea5f4c1e60ed35fee841b7ad34577aeb` | …-preflight-retry | `code/engineering/E14_Inner_Rerun/e14_data.R` |
| `8843887370466632027a8ea983e109dbef3c8bde3b886b802cfe707fb22b63c0` | …-preflight-retry | `code/engineering/E14_Inner_Rerun/e14_run.R` |
| `9b294caaaeadfefca82695971bbf6578fb90395f0cfeb00d8fcf5cf3ca9d877a` | …-preflight-retry | `code/engineering/E19_Default_Prior/e19_run.R` |
| `8ef4cd283238f9c07e4ee6b10e12b94551eef62f97125c56d5798a0364065741` | …-preflight-retry | `code/engineering/E19_Default_Prior/e19.slurm` |
| `300d2b6678771f03aa281d41e82d0056b2735572e563748033c782f05c74d324` | …-preflight-retry | `code/experiments/interior_quantiles/individual_nots_20261003/source/Individual_Sampler_PMALA_Augmented.R` |
| `6036c5003834fbf8c0006f0afc75bc69071f3ac19285c2787c0be332eeaa7f77` | …-preflight-retry | `code/method/individual/Individual_Sampler_PMALA_Augmented.R` |
| `e5308028b463484bcd7e683c5b1dbd29d24190cd8330497592e2c7cfe7992a7c` | …-preflight-retry | `code/method/individual/prox_admm_metric.cpp` |
| `e42e541e0da871e7d505d26bcb4a964cd941e6920d6599e7f7e0b13cc0424e0a` | …-preflight-retry | `code/method/joint/prox_box_metric.cpp` |
| `393f46910fcaf82179ce50f84c450a2cc8dddc69f306767b646874624652f6af` | …-preflight-retry | `code/run_manifest.dcf` |
| `3e3bff51ba28378a5d4c51f0f6a17582afe4f2f9cf36b906dc8073f9f8cddf37` | …-preflight-retry | `logs/bqtf-e19-preflight_2931519.out` |
| `c6e8ab01d2f74fef4b78b4d81ee088868381e4b13795c676bfd82d863a99c3ef` | …-preflight-retry | `slurm_job_id` |

### A2. `tmp/2894375_*` (429 folders)

| | |
|---|---|
| Old path | `tmp/2894375_<task>/` for 429 task numbers in the range 745 to 1283 (each holding only `rcpp-cache/sourceCpp-…`) |
| Now at | `_to_delete/tmp/2894375_<task>/` |
| Size | **469,610,294 bytes (about 448 MiB), 4,290 files** (10 files and about 1.09 MB per folder). Measured per folder with `du -sb` while moving, in 5 blocks of 86 (85 in the last); per-folder values are in `TO_DELETE_tmp_2894375_folders.tsv` (and a copy on NOTS in `_to_delete/MANIFEST_tmp_2894375_folders.tsv`). |
| Reason | Rcpp compile caches left by the **cancelled** E15 job 2894375 (the record is `runs/E15-extreme-indiv-20261125-cancelled-2894375`, which is kept: 747 RDS). Job 2894375 is not in the queue; every folder is dated 2026-11-30, none newer; nothing in them except `rcpp-cache/`; no symlinks. Repo citations: 0. A cache can be rebuilt by compiling, so no checksums. |

### A3. `tmp/3037746/`, `tmp/3037948/`

Scratch folders of two jobs from 12-02, each a tree of 6 empty directories (167 bytes, 0 files; the map had said "empty"; each holds a nested empty `tmp/`). Neither job is in the queue. Now in `_to_delete/tmp/`.

### A4. `tmp/e12/`, `tmp/e12_smoke.out`

The E-12 smoke test of 11-25 (`e12_smoke.R`, its Slurm file, one log and the output). 3,420 bytes. Repo citations: 0. Now in `_to_delete/tmp/`. Checksums (verified again after the move):

| sha256 | File |
|---|---|
| `7bd2c3ea24133eeea7249c905b7daaf0cd28df30c8751ef49072f8c271320876` | `e12/e12_smoke.R` |
| `3c063fc3f4e34477912a59d918527f52cc00189af0d9ad833e24dde00dcfe387` | `e12/e12_smoke.slurm` |
| `8b131c5e2e0d77df2d3a68313e5fa54f3c9ac2a2b07959e1648b07fb92aff404` | `e12/bqtf-e12-smoke_2887908.out` |
| `fc3b90fffe9d264b29f7a14ebdfea88aca5f5bdba9503a3344cfc6579a5dfc2c` | `e12_smoke.out` |

### How to approve or restore

- **Restore:** `mv ~/BQTF/_to_delete/<relative path> ~/BQTF/<relative path>` (same filesystem).
- **Delete (after approval only):** remove the approved paths under `~/BQTF/_to_delete/`; the folders are mode 2700, so no permission change is needed. Do it outside any window where a team is running jobs, one block at a time, with `nice`/`ionice`.

## B. Candidates left in place (not moved: other filesystem, or protected)

| Path | Size | Why it is a candidate | What I could not rule out |
|---|---|---|---|
| `$HOME/R/Dynamic_BQTF_libs/` | 61 MB, 40 R packages, dated Sept 25 | Superseded R library: jobs load `ops/Rlib` or `$HOME/R/library`. No reference in the repo (`git grep`: 0) or in `~/.Renviron`, `.bashrc`, `.profile`, `.bash_profile`, `.Rprofile`. Home is 86% full, so it is the one candidate that helps. | An **untracked script** (a loose file in `$HOME`, a notebook) that sets this path in `.libPaths`. I found none, but cannot rule it out. |
| `/scratch/$USER/qr_data/inner_joint/{interior_b001_100seeds_20261003, pilot_pertarget_t05t95_beta_5seeds_20261005}/` | 0 (empty) | Empty leftovers of the Quant_Reg relocation; the `_MOVED.md` note says the payload was removed. | Nothing; `rmdir` only. |

Not candidates, by decision: the six Tier B test-log folders of E21 (kept, listed in `RUNS_INDEX.md`); `$HOME/archive/` and the `*_MOVED.md` notes (provenance, kept and recorded); everything under `ops/`; all `tmp/` code snapshots and bundles.
