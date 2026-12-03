# E-27 MOVE_MAP: NOTS clean-up (proposed, for the Engineering head)

Written by the NOTS clean-up lead, 2026-12-03. **Status: PROPOSED. Nothing in this file has been executed. No file on NOTS has been moved, renamed, created, touched or deleted.** Every command so far was read-only (`ls`, `stat`, `find -maxdepth`, `du -sh` one folder at a time, `df`, `squeue`, `scontrol show job`, `git ls-files`, `grep` of small files). The inventory legwork was done by one Haiku 5.5 helper; I checked its report and added my own reads.

Format follows `hq/REORG_MOVE_MAP.md`: grouped by folder, one row per entry (old path → new path → reason), then references, risks, order of work. Paths are written `~/BQTF` and `$HOME`; `~/BQTF` is a symlink to the projects-storage checkout.

## 0. What the inventory found (the facts the plan rests on)

| Fact | Evidence | Consequence |
|---|---|---|
| `$HOME` and `~/BQTF` are **different filesystems** (home NFS vs projects NFS; scratch is a third). | `stat -c %d`: home 55, `~/BQTF` and the projects folder 46, scratch 53. | Only moves **inside** `~/BQTF` are renames. Nothing can be moved from `$HOME` or scratch into `~/BQTF` under rule 4 (no copy-and-delete across filesystems). |
| The checkout is clean: no untracked, non-ignored entry. Ignored top level: `runs/`, `ops/`, `tmp/`. Tracked top level: `applications archive engineering examples experiments hq lean literature method paper theory writing` plus 6 metadata files. | `git ls-files`, `git ls-files -o --exclude-standard --directory` (prints nothing). | There is **no BQTF clutter in the tracked part of the checkout.** Every tracked file stays where git puts it. The only things I may reorganise are inside `runs/`, `tmp/` and `ops/` (all ignored) and outside the checkout. |
| The PC puller (`ops/pc/bqtf_pull.ps1`) lists `runs/` **flat** and looks for `runs/<RUN_ID>/MANIFEST.sha256`; `seal_run.sh` and the verified-delete use the same flat path. | `bqtf_pull.ps1` lines 20, 184, 211. | **Run folders must stay flat at `runs/<RUN_ID>/`.** I propose no re-grouping of `runs/` into sub-folders. Grouping is done by an index (`RUNS_INDEX.md`, in the repo), not by moving. |
| Live work: at the first check 2 tasks; at 08:27 five job groups in `runs/E-T21-P2/P3/P4-20261203` (about 48 tasks); the counts keep changing. | `squeue`, `scontrol show job` WorkDir lines. | Those three folders, the E1 code folder, `ops/`, `tmp/`, `$HOME/R/library` are protected and untouched. |
| `tmp/e17-results/` holds the **only NOTS copy of the E17 production results** (interior 3,000 and extreme 3,600 RDS, plus two pilots). `OPERATIONS.md` says it sits "outside the automatic E-01 pickup". | `ls`, `engineering/E17_b0_1e5/README.md:26`, `ops/OPERATIONS.md:87`. | These are results, never junk. They live in a scratch folder, which is the one real hazard I found (see M1). |
| Home quota is 8.85 GB of 10 GB (86%). BQTF's share of home is small: `~/R/Dynamic_BQTF_libs` 61 MB, `~/archive` 5 MB. | `quota -s`, `du -sh` per folder. | Moving the home items into the projects checkout is not allowed (different filesystem), and it would not free home space until a deletion is approved anyway. |
| Old names are already gone: `~/BQTF_ops`, `~/BQTF_runs`, `~/BQTF_*`, `~/R/e02lib`, `~/projects/Quant_Reg` do not exist. Nothing BQTF sits in `/tmp`, `/dev/shm`, `/work`. | `ls`, `stat`. | No stray-folder hunt is left beyond the rows below. |
| There is **no `ops/ledger/` and no `ops/bin/` on NOTS** (they are on Owls, down). NOTS `ops/` has `Rlib/`, `seal_run.sh`, `Makevars.fpc`, `backup/`, `logs/`, `pc/`. | `ls -la ~/BQTF/ops`. | The brief says `ops/` holds the ledger; here it does not. `ops/` is protected whole in any case. |

**Honest summary of the size of the job.** The space is not in junk: runs are 6.5 GB and almost all of it is results (RDS, sealed packages, run archives). The real junk is about **0.5 GB, nearly all of it 429 empty Rcpp-cache folders in `tmp/`**, plus a handful of kilobyte-sized debris folders. The value of this task is therefore mostly **structure and records**: a holding area for the deletions, a map of what is where, and one protective move for the E17 results.

## 1. Target layout of `~/BQTF` (after the plan)

```
~/BQTF/                      projects-storage checkout (git; E1 one folder per machine)
  <tracked folders>/         governed by git. Never moved, never edited from NOTS.
  runs/                      FLAT: one folder per RUN_ID (E-01 convention). No sub-folders.
                             + the E17 run folders that today sit in tmp/ (M1)
  ops/                       protected: Rlib, sealer, PC puller, Makevars, backup, logs
  tmp/                       job scratch (protected; only the rows in section 4 touched, if approved)
  _to_delete/                NEW. Holding area for junk; mirrors the old relative path
    runs/  tmp/              (e.g. _to_delete/tmp/2894375_1000/)
    MANIFEST.tsv             path, size, reason, sha256 for files that matter
```

`_to_delete/` is not in `.gitignore`, so every team's `git status` would show it as untracked. Step 0 below adds `/_to_delete/` to `.git/info/exclude` (a local, untracked git file; nothing is committed). **Needs your OK (D1).**

## 2. KEEP, protected or results: not moved (for completeness)

| Path | Why it stays |
|---|---|
| `runs/E21-E1-20261202/` | Protected: the leads copy code from it. |
| `runs/E-T21-P2-20261203/`, `E-T21-P3-20261203/`, `E-T21-P4-20261203/` | Protected: live. Anything named `bqtf-t21-*` too. |
| `ops/` (all, including `backup/`, `pc/*.bak`, `logs/install_clarabel_*.out`) | Protected. The 3 old-copy files in it are 2 KB, 15 KB and 18 KB; not worth an exception. |
| `tmp/` entries not listed in section 4: `3051483/`, `3051485/` (P2 smoke), `e17-code-*`, `e18-code-*` (code snapshots that `submit.sh` of E17 and E18 look up by name), `e19-<hash>/` (3 staging bundles, 22 MB each, with `code.sha256`), `e14-replay-20261126/` (has `REPLAY_RESULTS.sha256`) | Protected folder; the snapshots are named by the submit scripts or carry checksums, so they are provenance, not junk. |
| `$HOME/R/library` | Protected. |
| `runs/archive-owls-runs-E18-20261130` (3.9 GB, 3,068 RDS, MANIFEST), `E18-prime-real-20261126` (1.2 GB), `E10-lambdamix-20261125`, `E13-joint-b0-20261125`, `E13b-joint-b0-fix-20261125`, `E15-…-cancelled-2894375` (747 RDS), `E18-*` (all 17 folders), `E19-default-prior-20261126`, `…-pilot`, `…-test` (1 RDS), `E14-*-pilot`, `E15-*-pilot*`, `E21-*` with RDS or cited in a record (`capdiag`, `capfixlam`, `cf`, `cost`, `cost2`, `lamscale`, `linerule`, `pilot1`, `units`), `E22-method-tests-20261202` | Results, fits, RDS, sealed packages with a MANIFEST, or run folders a record cites (repo hits: `E13` 7, `E13b` 4, `E10` 2, `E18-prime-sim` 2, `E18-sim` 2, `E21-cf` 2, `E21-cost2` 2, `E21-E1` 3, and one each for several others). Rule 3: never junk. The long names carry their own date, so a flat sorted listing already groups them by campaign; the index (section 6) adds the purpose. |
| `$HOME/archive/` (5 MB, Sept 2026 records of the early Quantile-Regression clean-ups), `$HOME/archive_control/` (empty), `$HOME/lib/` (empty), `$HOME/projects/BVS` | BQTF-era history in `$HOME/archive/`; other projects or not BQTF otherwise. Cannot enter `~/BQTF` (other filesystem). **Left in place and recorded** in `NOTS_LAYOUT.md`. Its README names `~/projects/Quantile_Reg/archive/home_archive/`, which does not exist; the README is stale. I do not edit it (D3). |
| Scratch: `/scratch/$USER/{qr_data/ (empty sub-folders), cksum_units.sh, del_unit.sh, mkchunks.sh, mkunits.sh, *_MOVED.md (3 notes)}` | Different filesystem; the `*_MOVED.md` notes are provenance of data moved to the PC (they cite a manifest folder that no longer exists on NOTS). Left in place and recorded. |
| Not BQTF, never touched: `/scratch/$USER/transcribe/` (5.6 GB), `SMC-BVS`, `~/SMC-BVS`, `~/bin`, `~/Python`, the dot-caches | Other projects or tools. |

## 3. MOVES inside `~/BQTF/runs/` (same filesystem, rename only)

All rows: no RDS, no manifest, no repo citation (`git grep -F` of the run name: 0 hits), 3 to 7 files, under 250 KB each, no job holds them. `mv` into `_to_delete/runs/` keeps the folder name; nothing points at them, so no symlink is needed; a `MOVED_TO.txt` is not needed for the same reason.

| Old path | New path | Size | Reason | Tier |
|---|---|---|---|---|
| `runs/E19-default-prior-20261126-preflight/` | `_to_delete/runs/E19-default-prior-20261126-preflight/` | 216 KB | Preflight stub: 1 log, no output, no checksum. Superseded by `E19-default-prior-20261126`. | A |
| `runs/E19-default-prior-20261126-preflight-retry/` | `_to_delete/runs/E19-default-prior-20261126-preflight-retry/` | 216 KB | Same, the retry stub. | A |
| `runs/E21-test12-20261202/` | `_to_delete/runs/E21-test12-20261202/` | 200 KB | Unit-test log folder (1 log, no RDS), Dec 2. | B |
| `runs/E21-test13-20261202/` | `…/E21-test13-20261202/` | 232 KB | Same. | B |
| `runs/E21-tests-20261202/` | `…/E21-tests-20261202/` | 232 KB | Same. | B |
| `runs/E21-floortests-20261202/` | `…/E21-floortests-20261202/` | 204 KB | Same. | B |
| `runs/E21-followup-tests-20261202/` | `…/E21-followup-tests-20261202/` | 224 KB | Same. | B |
| `runs/E21-suite-final-20261202/` | `…/E21-suite-final-20261202/` | 208 KB | Same (a test-suite log). | B |

Tier A is clear failed-job debris. **Tier B are recent (yesterday) test logs of the E21 line, uncited and tiny.** They are probably debris, but they are the Theory–Engineering lineage's raw check output, so I propose them only on your explicit per-item OK (D4). They are 1.3 MB in total, so the gain is tidiness, not space.

Checked and **not** proposed: `E19-default-prior-20261126-test` (1 RDS), `E22-method-tests-20261202` (no RDS but 8 files and a Slurm script; leave), `E18-onizuka-hs-20261126` (no logs, no RDS, but it carries a MANIFEST: a sealed package), `E18-admm-glpk-preflight-20261126` (1 RDS, MANIFEST). A "preflight" or "test" name alone is not enough to call something junk.

## 4. MOVES inside `~/BQTF/tmp/`: tmp is protected, so each row needs an explicit exception (D2)

`tmp/` is protected for the whole task. These rows are the only changes I would make there, and only on your explicit word. For each I check first that no job id in `squeue` owns the path.

| # | Old path | New path | Size | Reason |
|---|---|---|---|---|
| **M1** | `tmp/e17-results/{E17-interior-20261125, E17-extreme-20261125, E17-interior-pilot-20261125, E17-extreme-pilot-20261125}/` | `runs/{same four names}/`, and a **symlink** at each old path (`tmp/e17-results/<name>` → `../../runs/<name>`) | about 288 MB, 6,600+ RDS | The only NOTS copy of the E17 production results sits in a scratch folder. `runs/` is where results live, and these are flat `RUN_ID` folders in the E-01 style (unsealed, so the puller ignores them, as it does today). The folder modes are `drwx--S---` and stay. The E17 scripts (`collect.sh`, `assess_pilots.sh`, `submit.sh`, `stage_bundle.sh`) read `$HOME/BQTF/tmp/e17-results/<run>`; the symlinks keep them working. Same filesystem: rename. Highest-value row in this map. |
| M2 | `tmp/2894375_*/` (429 folders, each holding only `rcpp-cache/`) | `_to_delete/tmp/2894375_*/` | about 0.45 GB (estimate from one sampled folder at 1.1 MB; measured per folder at execution) | Rcpp compile caches of the **cancelled** E15 job 2894375 (the record is `runs/E15-…-cancelled-2894375`, kept). Job 2894375 is not in `squeue`; no folder is newer than 12-01. Nothing in the repo names them (`git grep`: 0). By far the largest real junk. |
| M3 | `tmp/3037746/`, `tmp/3037948/` | `_to_delete/tmp/…` | 0 B | Empty job-id folders from Dec 2. |
| M4 | `tmp/e12/`, `tmp/e12_smoke.out` | `_to_delete/tmp/…` | 16 KB | E-12 smoke test of Nov 25 (script, log, slurm file). Nothing names it (`git grep`: 0). |

## 5. Outside `~/BQTF`: no moves proposed (different filesystems)

| Path | Size | Proposal |
|---|---|---|
| `$HOME/R/Dynamic_BQTF_libs/` | 61 MB, 40 R packages, Sept 25 | **Deletion candidate, in place** (not a move; listed in `TO_DELETE_MANIFEST.md` when approved). Nothing refers to it: not the repo (`git grep`: 0), not `~/.Renviron`, `.bashrc`, `.profile`, `.Rprofile`. The jobs load `ops/Rlib` or `$HOME/R/library`. I have not verified that no old script outside git uses it, hence D3. Frees 61 MB of the 86%-full home quota. |
| `$HOME/archive/`, `$HOME/archive_control/`, `$HOME/lib/` | 5 MB, 0, 0 | Keep and record. The two empty folders are not BQTF. |
| `/scratch/$USER/qr_data/inner_joint/*` (2 empty sub-folders) | 0 | Empty leftovers of the Quant_Reg relocation; candidates for `rmdir` after approval. Listed only. |

Options for the home and scratch items (D3): **(a) recommended**: leave in place, record in `NOTS_LAYOUT.md`, put the deletion candidates in the manifest; **(b)** create a same-filesystem holding folder `$HOME/_BQTF_to_delete/` and `mv` the candidates there (reversible, but adds a second holding area to remember); **(c)** copy into `~/BQTF` with checksums and keep the original (violates the spirit of rule 4 and adds to the 85%-full projects quota). I recommend (a).

## 6. Records I will write (repo only)

| File | Content |
|---|---|
| `EXECUTED_LOG.md` | After "go": every command, timestamp, and the `squeue` line before each batch. |
| `NOTS_LAYOUT.md` | The layout above as it stands after the work; where each kind of file lives; the flat-`runs/` rule and why (puller, sealer); where the outside-the-checkout items are; the three filesystems; protected paths. Linked from `engineering/E12_Disk_Reorg/README.md` with a dated pointer. |
| `RUNS_INDEX.md` | One row per run folder (47 now): campaign, purpose, size, files, sealed or not, cited by which record. This is the "grouping" of `runs/`, done without moving anything. |
| `TO_DELETE_MANIFEST.md` | Path, size, reason, sha256 for files that matter, for Felipe through HQ. Real deletion only after his approval. |

## 7. References to moved paths, and the edits I propose

I searched the repo (`git grep -F`) for every path in sections 3 to 5.

| Moved path | References found | Proposed edit |
|---|---|---|
| `runs/E19-…-preflight*`, `runs/E21-test*`, `E21-tests`, `E21-floortests`, `E21-followup-tests`, `E21-suite-final` | 0 | None. |
| `tmp/2894375_*`, `tmp/3037…`, `tmp/e12*` | 0 | None. |
| `tmp/e17-results/*` (M1) | `engineering/E17_b0_1e5/README.md:26`, `ops/OPERATIONS.md:44,87`, `ops/assess_pilots.sh:10-11`, `ops/collect.sh:13,59,63`, `ops/stage_bundle.sh:41`, `ops/submit.sh` | **None required**: the symlinks at the old paths keep every script working. Optional wording edit for the head: `README.md:26` and `OPERATIONS.md:87` to say the results are now in `runs/E17-*` (old path kept as symlink). Not done by me; E17 is a record and the file is Engineering's. |
| `$HOME/R/Dynamic_BQTF_libs` | 0 | None. |

Records are not edited. Mentions of NOTS paths in other tracked files (79 files: Slurm scripts, `RUN.md` files, run ledgers, `engineering/E09_NOTS_Cleanup`, `E12_Disk_Reorg`) are all paths **inside** the unchanged flat layout, so none breaks.

## 8. Order of work after "go" (and the safety checks)

Every batch starts with `squeue -u $USER` and a `scontrol show job` check of the WorkDir and command lines of every job, so that no path in the batch is owned by one. Any path owned by a job is skipped. After each batch: verify the new path, verify the symlink where one was left, log.

| Step | Work | Needs |
|---|---|---|
| 0 | Add `/_to_delete/` to `.git/info/exclude`; `mkdir ~/BQTF/_to_delete/{runs,tmp}` (these are the only new things I create) | D1 |
| 1 | Tier A rows of section 3 (2 folders). Record size and file list; `sha256sum` of the files. | go |
| 2 | M1: `stat -c %d` of `tmp/e17-results` and `runs` (same device 46), `mv` the four run folders, create four symlinks, check that `ls tmp/e17-results/E17-interior-20261125` and a file count match the count taken before; `diff` of before/after file lists. | D2 |
| 3 | M2 to M4: `mv` in blocks of about 50 folders, with `squeue` before each block (job 2894375 absent, none newer than 12-01). | D2 |
| 4 | Tier B rows, only the items the head names. | D4 |
| 5 | Write `EXECUTED_LOG.md`, `NOTS_LAYOUT.md`, `RUNS_INDEX.md`, `TO_DELETE_MANIFEST.md`; link `NOTS_LAYOUT.md` from the E12 README; commit locally, explicit paths, no push. | go |

No R or Python is run, no Slurm job is submitted, no `du` runs over a whole tree, and I never `mv` a tracked file or commit from NOTS. The `du` over the 429 `tmp/2894375_*` folders is done in the execution step, in blocks, under `nice` and `ionice`.

## 9. Decisions I need from the Engineering head

| # | Decision | My recommendation |
|---|---|---|
| D1 | OK to create `~/BQTF/_to_delete/` and add `/_to_delete/` to `.git/info/exclude`? | Yes. |
| D2 | `tmp/` exception for M1 (move the E17 results to `runs/` with symlinks back), and M2 to M4 (cancelled-job debris to `_to_delete/`)? | Yes to M1 (it removes the only results-in-scratch hazard). Yes to M2 to M4. Ask the teams nothing; none of the paths is theirs. |
| D3 | Home and scratch items: option (a), leave in place and record; deletion candidates only in the manifest? | (a). |
| D4 | Tier B (6 test-log folders, 1.3 MB, Dec 2)? | Hold them: low value, and they are the freshest records of the E21 line. Move only if you want them out of `ls`. |
| D5 | `$HOME/R/Dynamic_BQTF_libs` (61 MB): treat as a deletion candidate for Felipe? | Yes, in the manifest. |
| D6 | Should `RUNS_INDEX.md` live in this folder only, or also be pulled into `~/BQTF/runs/` on NOTS? | This folder only. A file in `runs/` could confuse the puller's `ls -l` listing. |

## 10. Risks

| Risk | Control |
|---|---|
| Moving a path a job is about to read | Per-batch `squeue` and `scontrol` WorkDir check; protected list; only paths with 0 repo hits and no job name, except M1 (symlinked). |
| M1 breaks an E17 script | Symlink at each old path; a post-move `ls` and file-count comparison; the E17 scripts use `$HOME/BQTF/tmp/e17-results/<run>`, which still resolves. |
| Moving the E17 folders changes their modes | `mv` within one filesystem preserves modes and owner; checked with `stat -c %a` before and after. |
| New top-level folder appears in teams' `git status` | `.git/info/exclude` line (D1). |
| Load on the login node | `mv` is a rename; the 429-folder block uses small batches with a pause; `du` is sequential under `nice`/`ionice`. |
| The live runs change while I plan | They are read, never listed as moves; I recheck `squeue` at each step and report the count. |
