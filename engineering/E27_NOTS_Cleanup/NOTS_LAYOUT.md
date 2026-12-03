# NOTS layout (updated 2026-12-03, E-27)

The current layout of BQTF material on NOTS. It extends the NOTS half of `engineering/E12_Disk_Reorg/README.md` (E-12 set one BQTF folder per machine, rule E1) and replaces nothing in it. The plan and the moves are in `MOVE_MAP.md` and `EXECUTED_LOG.md`; what each run folder is, in `RUNS_INDEX.md`; what is waiting for deletion, in `TO_DELETE_MANIFEST.md`.

## The three filesystems

| Location | Filesystem | Used for BQTF |
|---|---|---|
| `$HOME` | home NFS (10 GB quota, about 86% full on 2026-12-03) | nothing active. Old BQTF-era leftovers only (below). |
| `~/BQTF` (a symlink to the project folder on projects storage) | projects NFS (shared group quota, about 85% full) | everything active |
| `/scratch/$USER` | scratch (no per-user quota) | nothing active. Old Quant_Reg relocation leftovers (below). |

`mv` is a rename only inside one filesystem. **Nothing can be moved between these three without a copy**, so material outside `~/BQTF` stays where it is and is recorded here (decision D3).

## Inside `~/BQTF`

`~/BQTF` is a git checkout of this repository.

| Folder | What lives there | Rule |
|---|---|---|
| tracked folders: `applications archive engineering examples experiments hq lean literature method paper theory writing`, and the root files | the repository | **Governed by git.** Never `mv` a tracked file on NOTS; never commit or push from NOTS (HQ pushes). On 2026-12-03 the checkout has no untracked, non-ignored file. |
| `runs/` (git-ignored) | **one folder per `RUN_ID`, flat, no sub-folders** (49 on 2026-12-03). Results, fits, RDS, sealed run packages, run logs. | Flat on purpose: `ops/seal_run.sh`, the PC puller `ops/pc/bqtf_pull.ps1` (lists `runs/`, looks for `runs/<RUN_ID>/MANIFEST.sha256`) and the verified-delete all use this path. Grouping is in `RUNS_INDEX.md`. New run folders: `E<nn>-<what>-<yyyymmdd>`, written by the sealer as before. |
| `ops/` (git-ignored) | `Rlib/` (the R library the jobs load), `seal_run.sh` (the sealer), `Makevars.fpc`, `pc/` (PC puller and an old copy), `backup/`, `logs/` | Protected. The ledger and the `bin/` scripts of the Owls `ops/` are not on NOTS. |
| `tmp/` (git-ignored) | job scratch: one folder per running job id; Rcpp caches; code snapshots staged by the submit scripts (`e17-code-*`, `e18-code-*`, the E19 staging bundles `e19-*`); `e14-replay-20261126`; the symlinks in `e17-results/` | **Not a place for results.** Results belong in `runs/`. The E17 production results were in `tmp/e17-results/` until 2026-12-03 and are now in `runs/E17-*` (below). |
| `_to_delete/` (new, git-ignored via the checkout's `.git/info/exclude`, not via a tracked file) | the holding area for junk, with `runs/` and `tmp/` sub-folders that keep the old relative path; its own `README.txt` | Nothing in it is deleted until Felipe approves through HQ (see `TO_DELETE_MANIFEST.md`). Restore with `mv` back to the same relative path. |

### Where the E17 results are now

`runs/E17-interior-20261125`, `runs/E17-extreme-20261125` and the two `…-pilot-…` folders. Each old path `tmp/e17-results/<name>` is a **symlink** to `../../runs/<name>`, so the E17 scripts (`collect.sh`, `assess_pilots.sh`, `submit.sh`, `stage_bundle.sh`, which read `$HOME/BQTF/tmp/e17-results/<run>`) still work. They were the only NOTS copy. They are **sealed since 2026-12-03 08:43** (E-01 sealer, job 3051634; `MANIFEST.sha256` in each, see `E17_SEAL.md`), so the PC puller takes them in its next daily pull. Sealing makes only the manifest read-only; the data files stay mode 600.

### Protected paths (do not move, rename or edit)

- `runs/E21-E1-20261202/` (the prototype leads copy code from it);
- `runs/E-T21-P2-20261203/`, `E-T21-P3-20261203/`, `E-T21-P4-20261203/`, and any job or folder named `bqtf-t21-*`;
- `ops/`, `tmp/` (except the four M1 to M4 exceptions of E-27, which are done), `$HOME/R/library`;
- every git-tracked file.

## Outside `~/BQTF` (left in place, recorded)

| Path | What it is | Note |
|---|---|---|
| `$HOME/archive/` (5 MB) | Sept 2026 records of the early Quantile-Regression clean-ups (`path_update_*`, `simulation_cleanup_*`, `maintenance_*`, `brantley_*`, `admm_genlasso_*`, `run_pointers_20260922`) | History. Its README is stale: it names `~/projects/Quantile_Reg/archive/home_archive/`, which does not exist. Not edited. |
| `$HOME/R/Dynamic_BQTF_libs/` (61 MB) | R library of Sept 2026, 40 packages | Unused as far as the checks go; a deletion candidate in `TO_DELETE_MANIFEST.md`. |
| `$HOME/R/library/` | the R library in use | **Protected.** |
| `$HOME/archive_control/`, `$HOME/lib/` | empty folders | not BQTF |
| `/scratch/$USER/{cksum_units.sh, del_unit.sh, mkchunks.sh, mkunits.sh}`, `qr_data/` (empty folders), three `*_MOVED.md` notes | scripts and provenance notes of the Quant_Reg data relocation to the PC | The notes cite a checksum folder that no longer exists on NOTS. Kept as provenance. |
| `$HOME/projects/BVS`, `$HOME/SMC-BVS`, `/projects/…/BVS`, `/scratch/$USER/transcribe`, `/scratch/$USER/SMC-BVS`, dot-caches | other projects and tools | Not BQTF; never touched. |

Old names that no longer exist (checked 2026-12-03): `~/BQTF_ops`, `~/BQTF_runs`, `~/BQTF_*`, `~/R/e02lib`, `~/projects/Quant_Reg`. Nothing BQTF is in `/tmp`, `/dev/shm` or `/work`.

## Habits that keep it tidy

- Results and fits go to `runs/<RUN_ID>/` (never to `tmp/`); seal them with `ops/seal_run.sh` when they are final.
- Per-job scratch goes to `tmp/`; if a job is cancelled, its folders in `tmp/` can go to `_to_delete/tmp/`.
- Never create a sub-folder inside `runs/` to group runs; add a row to `RUNS_INDEX.md` instead.
- Anything that looks like junk goes to `_to_delete/` with its relative path, with a line in `TO_DELETE_MANIFEST.md`; never `rm`.
- Before any batch of moves: `squeue -u $USER` and the WorkDir of every job (`scontrol show job <id>`).
