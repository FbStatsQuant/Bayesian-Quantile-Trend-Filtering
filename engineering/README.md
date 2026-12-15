# Numerical studies

For current study scripts, inputs and outputs, use the [reproduction guide](../REPRODUCING.md). The [sampler index](../method/) links directly to the R and C++ implementations. The working rules and dated inventory below document earlier development.

## Working rules

These are the rules the departments follow when they work in this repository. They were on the front page until the public README replaced it (task W-08). Engineering owns this file.

## Status and index (added by the HQ organiser, 2026-12-02; the map of the whole repository is `hq/REPO_MAP.md`)

**Status:** ACTIVE (E-21, H-RW). **Owner:** Engineering. One folder per E-xx task. There is no folder `E11_*` (E-11 was recorded only inside `E10_Lambda_Mixing/STATUS.md`) and none for E-22 (a documentation refresh, commits `86e9292`, `2a11e15`, `d34a38b`). A paper table's source is named in `experiments/README.md`; whether a run was adopted is in `hq/OWNER_RULES.md` §6.

| Folder | What | Status |
|---|---|---|
| `E01_Ops_Watchdog/` | Watchdog and runner fix for the ops pipeline (Owls only) | down with Owls |
| `E02_Rate_Sims/` | Contraction-rate simulations for Theory | DONE |
| `E03_Repo_Organization/` | The 2026-11-22 repository reorganisation (migration scripts keep old paths on purpose) | DONE |
| `E04_Sampler_Check/` | Fitness check of the samplers | DONE |
| `E05_PMALA_Fix/` | Cheap P-MALA fix at b0 = n⁻² | DONE, negative |
| `E06_Rate_Validation/` | Rate validation by Gibbs | DONE, not in the paper |
| `E07_Tuning_Free/` | Tuning-free sampler search; Route B closed | DONE, negative |
| `E08_Lambda_Prior/` | λ prior b0 = 1e-5 vs 1e-3, quick look | DONE |
| `E09_NOTS_Cleanup/` | NOTS cleanup and legacy archive | DONE |
| `E10_Lambda_Mixing/` | Spline-held λ move | STOPPED by Felipe |
| `E12_Disk_Reorg/` | One BQTF folder per machine | DONE |
| `E13_Joint_b0/` | Joint sampler, b0 and the warm-start fixes | DONE |
| `E14_Inner_Rerun/` | Interior rerun (source of the Bayesian-PMALA table rows) | ADOPTED |
| `E15_Extreme_Individual/` | Extreme upper quantiles, individual | NOT ADOPTED |
| `E16_n2000_b0/` | b0 at n = 2000 | POSTPONED |
| `E17_b0_1e5/` | Everything at b0 = 1e-5 | NOT ADOPTED |
| `E18_Air_Refit/` | Air-quality refit (Table 6, SPod figure) | ADOPTED |
| `E19_Default_Prior/` | Air prior as interior default | FAIL |
| `E20_Showcase/` | Fits behind the README figure | DONE |
| `E21_Hier_Lambda/` | Hierarchical λ priors (T-11 pilot) | ACTIVE, frozen |
| `H_RW/` | Public-repository build kit | ACTIVE, every path in it is pinned |

## Committing (all departments share one working tree and git index)

- Commit with explicit paths, staging and committing in ONE command: `git add <your paths> && git commit -m "..."`, or, for files already tracked, `git commit -m "..." -- <your paths>`.
- Never use `git commit -a`, `git add -A` or `git add .`, and never commit an index you did not stage yourself in that same command. A commit picks up whatever any department has staged.
- Departments commit locally; only HQ pushes.

## No absolute paths

No absolute paths. Write paths relative to the repository root, or use `$HOME` or an environment variable; never a home directory, a cluster project path, a host name or an account name. The README, the folder READMEs and every new document follow this rule. Engineering adds a check for the agreed patterns to the pre-commit hook (draft: `engineering/H_RW/pre-commit`, not yet enabled).

## Size hook

Enable the hook once per clone: `git config core.hooksPath .githooks`. It refuses staged files over 5 MB. Anything larger than 5 MB needs HQ's OK; approved exceptions are listed in `.githooks/size_allowlist.txt`. Chains, raw draws, monitor logs and raw data go to the PC through E-01, never to git. Note (2026-12-02): E-01 ran from Owls. Owls down since 2026-12-02; this is not running on the PC.

## Staged code and inputs (added 2026-12-02, HQ)

Never modify a staged script or input while a job reads it. Stage changed code under a new name or in a new run directory. Rscript reads its script as it executes, so a running task picks up the new bytes. On 2026-12-02, pilot tasks 69 and 70 (job 3039090) exited 1 this way after their results were saved; see `E21_Hier_Lambda/results/pilot1_F3_ald_job3039090.log`.

## Departments and task IDs

Work is tracked as `T-xx` (Theory, `theory/T0x_*`), `E-xx` (Engineering, `engineering/E0x_*`) and `W-xx` (Writing, `writing/W0x_*`); the Lean formalization is in `lean/`. Commit messages start with the task ID (for example `E-18: ...`, `W-08: ...`). Reports are `MEMO.md`, `REPORT.md`, `README.md` in the task folder.

## Folders that are not in git

`ops/`, `runs/` and `tmp/` are git-ignored and local to each machine.

- `ops/` holds the E-01 operations pipeline: ops scripts, receipt ledger, PC puller, ssh lock shim and the R library `ops/Rlib`.
- `runs/` holds run outputs and sealed `archive-*` runs headed for the PC.
- `tmp/` is scratch.

Each compute machine keeps one checkout with this same layout; see `engineering/E12_Disk_Reorg/`. Note (2026-12-02): the populated `ops/` and `runs/` were on Owls. Owls down since 2026-12-02; this is not running on the PC. The PC checkout has no `ops/`, `runs/` or `tmp/` yet.

## Rerunning older experiments after F12

F12 (`4fceea8`) removed the unadopted λ jump move from `method/individual/Individual_Sampler_PMALA_Augmented.R`. Its default fits are bit-identical to the old ones. The E-14, E-15, E-16, E-18 and E-20 runners still pass the old `lamjump` arguments. These runners are records of the runs they made and are not edited. To rerun one, build its code copy with `method/individual/Individual_Sampler_PMALA_Augmented.R` and `prox_admm_metric.cpp` restored to their blobs at sampler commit `63f2a56` (`git show 63f2a56:<path>`), and check the two blob hashes before fitting. E-19 does this (see its Run log).
