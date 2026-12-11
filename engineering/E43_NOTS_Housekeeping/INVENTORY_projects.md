# E43 INVENTORY: `/projects/ml75/fb31` on NOTS (Phase 1, PARTIAL, 2026-12-11)

Written by the E43 research sub-agent for `/projects`. **Inventory only. Nothing was deleted, moved, renamed, chmod-ed, touched, edited or committed on NOTS.** The only NOTS writes were in the new folder `/scratch/fb31/BQTF/tmp/e43/projects/` (the scan script and the Slurm job's outputs).

## STATUS: the Slurm scan did not come back (NOT SCANNED)

- NOTS SSH went down at about 10:36 CST on 2026-12-11, right after I submitted the scan: `ssh: connect to host nots.rice.edu port 22: Connection timed out`. I retried about 10 times over about 15 minutes (including a background poller, since stopped) and could not get in again.
- **The scan job is Slurm job `3212883`** (`bqtf-e43-proj`, partition commons, 1 CPU, 2 GB, 2 h limit), submitted 10:35 CST, queue was 291 (limit 590). **I could not check or cancel it.** Its state is unknown: it may have finished, be running or be pending. Whoever has SSH next should run `squeue -u fb31 -n bqtf-e43-proj` and `scancel 3212883` if it is still pending, and `sacct -j 3212883`. It ends by itself after 2 h at the latest, and it uses nice and ionice idle class.
- Outputs, if it finished, are in `/scratch/fb31/BQTF/tmp/e43/projects/`:
  - `scan_3212883.out`: the job log.
  - `du_d3.txt`: `du -x -k -d 3` of BQTF, excluding `.git` and the two cycle copies.
  - `du_special.txt`: `du -sk` of `.git` and of the two `runs/E-T21-CYCLE-*` copies.
  - `find_all.tsv`: type, bytes, blocks, mtime epoch, path of every entry.
  - `agg_items.tsv`: per item (`./runs/<run>`, `./tmp/<x>`, `./ops/<x>`, tracked top folders): files, dirs, symlinks, apparent and disk bytes, min and max mtime epoch.
  - `big_files.tsv`: files over 50 MB.
  - `runs_stat.txt`, `runs_seal.txt`, `runs_manifest_ls.txt`: mode and owner, seal type and MANIFEST listing of each run folder.
  - The script is `scan.sh` (a copy is not in the repo).
- **Consequence:** every size, file count and age below is either (a) from a light command run this session (quota, df, mount, `ls`), marked LIVE, or (b) from the E-27 snapshot of 2026-12-03 (`RUNS_INDEX.md`, `TO_DELETE_MANIFEST.md`), marked 12-03. **Anything created after 12-03 is NOT SCANNED** (sizes unknown, listed as "?").
- Not done because SSH was down: `du` of `ops/`, `tmp/`, `.git`, `archive/`, the repo working tree, the two cycle copies, and file counts and ages.

## 1. Quota

### LIVE, 2026-12-11 10:34 CST (`quota -s`, `quota -s -g`, `df -h`)

| What | Used | Quota / limit | Note |
|---|---|---|---|
| **ml75 group quota on `/projects`** (`fs1:/shares/nots/projects`, `quota -s -g`) | **91,383 M** (577k files) | **100,000 M** hard | **This is the real limit that matters.** 91.4% used, 8,617 M free. Shared by the whole ml75 group (hx13, sy53, xt13, yl148, ..., and fb31's BQTF and BVS). On 12-04 it stood at 99,998 of 100,000 M and cost b05 170 tasks to "Disk quota exceeded" (`CYCLE_DRIVER.md` §9). It fell by 8.6 GB since, presumably after the cycle moved to scratch and others cleaned. How the 91.4 GB splits between fb31 and the others was not measured. |
| `df -h /projects` | 14 T used of 20 T (67%), 6.7 T avail | none per user | The physical filesystem. Misleading for us: the ml75 group quota binds long before. |
| Home (`nfs1:/export/nots/home`) | 6,858 M, 91,422 files | 10,240 M | 67%. Not in this task's scope (another agent). |
| `/scratch` (`vast:/scratch`) | 762 T of 899 T (85%) | no per-user quota shown | |
| **`data191.nots.rice.edu:/rhf/allocations/ea14`** (the `*` line) | `16384G*` | `0K` soft, `16384G` limit, 4067k files | **Not ours. See below.** |

### The RHF allocation `ea14` (answers the ED's question)

- **What it is:** a different research group's storage allocation. `ea14` is a **500 T allocation** on NFS server `data191`, mounted at `/rhf/allocations/ea14`. LIVE `df -h`: size 500 T, used 497 T, avail 3.6 T, **100% full**. It is one of several RHF allocations (`devika`, `la72` 100% full too, `vc18`, `avg2`, `gh55`, ...).
- **Access:** the mount point is `drwxrws--- root:ea14`. fb31 is in groups `ml75`, `hpcusers`, `nots`, **not `ea14`**, so `ls /rhf/allocations/ea14` returns **Permission denied** (LIVE, this session). I looked no further than that.
- **Why it shows in `quota -s`:** the identical `16384G*` line (same 4067k files) is printed for the user fb31 **and for each of the groups `ml75`, `hpcusers`, `nots`** (`quota -s -g`, LIVE). That is one filesystem-wide record, not fb31's usage: the record is capped at 16384G (a 16 T display cap), and the star means the allocation is at its limit. It is a **reporting artifact** that appears for every member of those generic groups. The same conclusion was reached on 2026-11-24 (`engineering/E09_NOTS_Cleanup/README.md`, "Diagnosis").
- **Anything of ours there? No.** fb31 has no access, and nothing BQTF is mounted or referenced there. Deleting our files cannot change that line.
- **Practical consequence:** it is not a limit on our writes. **Writes to `/projects` are limited by the ml75 group quota (8,617 M free), not by this line.** The "full" message users see is this line; the real risk is the ml75 line.

## 2. Usage table

### 2a. Top level of `/projects/ml75/fb31` (LIVE `ls -la`, 2026-12-11)

| Item | Owner/mode | Size | Classification | Why |
|---|---|---|---|---|
| `BQTF/` | fb31:ml75, 2755 (setgid), modified 12-03 | NOT SCANNED (12-03: runs about 6.5 GB, `_to_delete` 448 MiB; E09 11-24: 3.45 GB) | KEEP (broken down in 2b) | Symlinked as `~/BQTF`; git clone plus ops, runs, tmp. `engineering/E27_NOTS_Cleanup/NOTS_LAYOUT.md` |
| `BVS/` | fb31:ml75, modified Oct 28 | **EXCLUDED, not scanned** | OUT OF SCOPE | Owned by SMC; `CYCLE_DRIVER.md` §9: "Never write to or touch". 0.18 GB on 11-24 (E09). Do not list, scan or classify. |

Nothing else is in `/projects/ml75/fb31`. The other users' folders in `/projects/ml75` were not looked at.

### 2b. Breakdown of `/projects/ml75/fb31/BQTF`

Top level (LIVE `ls`): tracked folders `applications archive engineering examples experiments hq lean literature method paper theory writing`, root files, `.git` (size NOT SCANNED), `.githooks`, plus the ignored `ops/`, `runs/` (60 entries, modified 12-07 12:25), `tmp/` (12 entries, modified 12-04 19:57), `_to_delete/` (modified 12-03). Last checkout date 12-02 11:54: the working tree is older than the repo head (not an issue for classification; it is a clone, not authoritative).

| Item | Size | Files | Newest / oldest | Class | Reason and pointer |
|---|---|---|---|---|---|
| `ops/` (`Rlib/`, `seal_run.sh`, `Makevars.fpc`, `pc/`, `backup/`, `logs/`) | NOT SCANNED | ? | dirs dated 11-25 to 12-02 | **KEEP** | `ops/Rlib` is in `R_LIBS_USER` of every production job; `seal_run.sh` is the sealer. Protected, `NOTS_LAYOUT.md` |
| Repo working tree (tracked folders + root files) | NOT SCANNED | ? | 12-02 | **KEEP** | governed by git; never `mv`, never commit from NOTS (`NOTS_LAYOUT.md`) |
| `.git/` | NOT SCANNED (size only was requested) | ? | | **KEEP** | size only; not touched |
| `archive/` (tracked repo folder: `archived_campaigns.md`, `munich_rent/`, `scratch_2026/`, `README.md`) | NOT SCANNED | ? | 11-25 to 12-02 | **KEEP** | tracked repo content, not NOTS junk |
| `_to_delete/` (E-27 holding area: `runs/` 2 E19 preflight folders, `tmp/` 433 entries, `README.txt`, `MANIFEST_tmp_2894375_folders.tsv`) | **12-03: 469,993,070 B (448 MiB), 4,318 entries** (LIVE: top dir still `tmp` with 434 links, modified 12-03 08:35: no change since) | 4,318 | all 11-30 to 12-03 | **DELETE, QUICK WIN** | `TO_DELETE_MANIFEST.md`, `EXECUTED_LOG.md`: 2 E19 preflight stubs (366 KB), 429 Rcpp-cache folders of the cancelled E15 job 2894375 (448 MiB), 2 empty job-scratch trees, E12 smoke files (3.4 KB). Regenerable or superseded; sha256 of the only informative files are in the manifest. **Needs Felipe's approval via HQ** (P8, `hq/STATUS.md`: NOTS deletions are still escalated). |
| `tmp/` (12 entries, LIVE): `3092848_264/` (12-04), `bqtf-e27-seal_3051634.out` (944 B), `e14-replay-20261126/`, `e17-code-ef4cf20d…/`, `e17-results/` (4 symlinks into `runs/E17-*`), `e18-code-9730ff15…/`, `e18-code-bf2dbb86…/`, `e18-code-e18e52f8…/`, `e19-1ed7885d…/`, `e19-734795015…/`, `e19-df8c31c1…/`, `e33_admm_paths.rds` (175,595 B, 12-04) | NOT SCANNED | ? | 11-25 to 12-04 | mixed, see rows below | `NOTS_LAYOUT.md`: job scratch and staged code snapshots; "not a place for results" |
| `tmp/e17-results/` | 4 symlinks | | 12-03 08:33 | **KEEP** | the E17 scripts read through them (`E17_SEAL.md`) |
| `tmp/e14-replay-20261126`, `tmp/e17-code-*`, `tmp/e18-code-*` (3), `tmp/e19-*` (3) | NOT SCANNED (code snapshots, copies of tracked files) | ? | 11-25 to 11-26 | **DELETE candidate (needs size and a job check)** | code snapshots staged by submit scripts; the same code is in git and in each run's `code/` folder. Not a quick win only because the scripts (`submit.sh`, `stage_bundle.sh`) may still read them; E27 held them by decision. |
| `tmp/3092848_264/`, `tmp/e33_admm_paths.rds`, `tmp/bqtf-e27-seal_3051634.out` | NOT SCANNED, but the rds and log are 175 KB and 944 B | | 12-03 and 12-04 | **DELETE candidate (small)** | job scratch of a finished job and a seal log; negligible space. Check that `3092848` is not in `squeue` first. |
| `runs/` (60 folders) | 12-03: 49 folders about 6.5 GB; the 11 later folders NOT SCANNED | | 11-25 to 12-07 | see 2c | |

### 2c. `runs/`, one row per folder (60)

Sizes and file counts are the **12-03 values** from `RUNS_INDEX.md` unless "?" (created after 12-03, NOT SCANNED). Seal = from `RUNS_INDEX.md` (12-03; the seal state of the 11 later folders is NOT SCANNED). "Cites" = repo files that name the folder, from `git grep -F -l` this session, **including** the E27 index, move-map and manifest files, so a count of 2 usually means "only E27 records". Whether the PC has pulled a sealed folder is **not confirmed** (no PC copy of `BQTF_Data` found on this PC, `ls ~/Documents/BQTF_Data` fails; the receipt ledger lived on Owls, which is down).

Age shown is the folder's directory mtime (LIVE `ls`); the newest/oldest file ages are in `agg_items.tsv` if job 3212883 finished.

| Run | Size (12-03) | Files | Seal | Cites | Dir mtime | Class | One-line reason and pointer |
|---|---|---|---|---|---|---|---|
| `E-T21-CYCLE-20261206` | NOT SCANNED | ? | ? | 3 | not read (excluded) | **KEEP** | authoritative Onizuka cycle copy; E39 stages from it (`engineering/E39_Production/README.md`, `CYCLE_DRIVER.md` §9). Report-by-name only |
| `E-T21-CYCLE-ADMM-20261207` | NOT SCANNED | ? | ? | 3 | not read (excluded) | **KEEP** | authoritative ADMM cycle copy; same |
| `E-T21-H-20261204` | ? | ? | ? | 11 | 12-04 19:05 | **KEEP** | E31 selection (`CYCLE_DRIVER.md` §9: `out_sel` moved to scratch; the /projects folder is the record) |
| `E-T21-ENG-20261204` | ? (18 subfolders) | ? | ? | 1 | 12-04 16:42 | **KEEP** | E33 pilot, `admm_pilot`, data freeze work; cited by `e33_read_3087081.log` |
| `E33-pilot-20261207` | ? | ? | ? | 1 | 12-07 12:26 | **KEEP** | air pilot (`engineering/E33_Air_Sampler/STATE.md`) |
| `E21-E1-20261202` | 22 MB | 108 | SHA256SUMS | 15 | 12-02 17:34 | **KEEP** | protected: the prototype leads copied code from it; cited by DC1/J1J2 scripts |
| `E-T21-P2-20261203` | 12-03: 15 MB and growing; now ? | ? | ? | 19 | 12-03 10:27 | **KEEP** | protected team folder; cited 19 times (`E_T21_Proto`) |
| `E-T21-P3-20261203` | 484 KB at 12-03; now ? | ? | ? | 11 | 12-03 09:48 | **KEEP** | protected |
| `E-T21-P4-20261203` | 340 KB at 12-03; now ? | ? | ? | 13 | 12-03 10:04 | **KEEP** | protected |
| `E-T21-E31A-20261204` | ? | ? | ? | 4 | 12-04 14:18 | **ARCHIVE** | prototype results with committed LOG.md; needed for provenance, rarely used. Confirm with HQ before any action |
| `E-T21-E31B-20261204` | ? | ? | ? | 4 | 12-04 14:13 | **ARCHIVE** | same (`E31_B/LOG.md`, `STAGING.md`) |
| `E-T21-H01-20261203` | ? | ? | ? | 2 | 12-03 09:41 | **ARCHIVE** | `E_T21_Proto/H01/RESULT.md` records it |
| `E-T21-SF-20261203` | ? | ? | ? | 6 | 12-03 09:44 | **ARCHIVE** | `SF/LOG.md`, `SF_SPEC.md` |
| `E-T21-SFRP-20261203` | ? | ? | ? | 8 | 12-03 09:48 | **ARCHIVE** | `SF_RP/LOG.md` |
| `E-T21-DC1-20261203` | ? | ? | ? | 1 | 12-03 13:30 | **ARCHIVE** | design checks DC1 (`dc1.slurm` only) |
| `E18-prime-real-20261126` | 1.2 GB | 69 | MANIFEST | 3 | 11-30 | **KEEP** | the adopted air refit (E-18 ADOPTED with a0 = n, `hq/STATUS.md`); cited by `E18_Air_Refit/results_a0_n/stage2_prime/README.md`. The biggest KEEP |
| `E18-prime-sim-20261126` | 45 MB | 3,007 | SHA256SUMS | 3 | 11-30 | **KEEP** | cited by `E18_Air_Refit/README.md`, `results_a0_n` |
| `E18-sim-20261126` | 36 MB | 2,407 | SHA256SUMS | 3 | 11-30 | **KEEP** | cited by `E18_Air_Refit/diag/summarize.R`, `results_a0_1/README.md` |
| `E18-admm-sim-20261126` | 5.0 MB | 606 | MANIFEST | 1 | 11-30 | **KEEP** | sealed package, small |
| `E18-admm-sim-glpk-20261126` | 6.2 MB | 606 | MANIFEST | 1 | 11-30 | **KEEP** | sealed package, small |
| `E18-admm-sim-glpk-rerun161-20261202` | 2.6 MB | 4 | SHA256SUMS | 1 | 12-02 | **KEEP** | small |
| `E18-admm-glpk-preflight-20261126` | 2.6 MB | 8 | MANIFEST | 2 | 11-30 | **KEEP** | sealed package; kept by E27 |
| `E18-onizuka-hs-20261126` | 2.6 MB | 6 | MANIFEST | 2 | 11-30 | **KEEP** | sealed package; kept by E27 |
| `E18-onizuka-hs-retry-20261126` | 3.8 MB | 306 | MANIFEST | 1 | 11-30 | **KEEP** | sealed package |
| `E10-lambdamix-20261125` | 416 MB | 708 | MANIFEST | 4 | 11-30 | **KEEP** | sealed; the λ-mixing pilot has no other copy found (`hq/STATUS.md` "Lost with Owls"); cited by `E10_Lambda_Mixing/STATUS.md` |
| `E13-joint-b0-20261125` | 281 MB | 101 | MANIFEST | 9 | 11-30 | **KEEP** | sealed; cited 9 times (`E13_Joint_b0`) |
| `E13b-joint-b0-fix-20261125` | 227 MB | 140 | MANIFEST | 6 | 11-30 | **KEEP** | sealed; cited 6 times |
| `E14-inner-rerun-20261125-pilot` | 464 KB | 14 | none | 2 | 11-25 | **KEEP** | tiny; E-14 ADOPTED (`E14_Inner_Rerun/RUN.md`) |
| `E14b-inner-S-b1e3-20261125-pilot` | 332 KB | 7 | SHA256SUMS | 1 | 11-25 | **KEEP** | tiny |
| `E15-extreme-indiv-20261125-pilot` | 444 KB | 15 | SHA256SUMS | 1 | 11-25 | **KEEP** | tiny |
| `E15-extreme-indiv-20261125-pilot-b1e3` | 604 KB | 19 | SHA256SUMS | 1 | 11-25 | **KEEP** | tiny |
| `archive-owls-runs-E18-20261130` | 3.9 GB | 3,214 | MANIFEST | 2 | 11-30 | **ARCHIVE** | the largest folder: 3,068 RDS archive of the **lost Owls E18 runs**; 0 non-E27 cites; **only copy while Owls is down**. Keep as is (RDS already gzip, so recompression gains nothing); pull to PC then verified-delete under E-01 |
| `E17-interior-20261125` | 116 MB (116,463,539 B) | 6,020 | MANIFEST (sealed 12-03) | 10 | 12-03 08:42 | **ARCHIVE** | E17 NOT ADOPTED (12-02) but results cited by `E17_b0_1e5`; only NOTS copy unless the PC pulled it (`E17_SEAL.md`). Keep; verified-delete only after a signed PC receipt |
| `E17-extreme-20261125` | 140 MB | 7,220 | MANIFEST | 7 | 12-03 08:43 | **ARCHIVE** | same |
| `E17-interior-pilot-20261125` | 0.4 MB | 29 | MANIFEST | 5 | 12-03 | **ARCHIVE** | same; tmp symlink points here |
| `E17-extreme-pilot-20261125` | 0.4 MB | 29 | MANIFEST | 5 | 12-03 | **ARCHIVE** | same |
| `E19-default-prior-20261126` | 131 MB | 6,010 | MANIFEST | 4 | 11-30 | **ARCHIVE** | E-19 FAIL (`hq/STATUS.md`): result recorded; 3,000 RDS; 0 cites in method files |
| `E19-default-prior-20261126-pilot` | 576 KB | 14 | none | 1 | 11-26 | **ARCHIVE** | tiny |
| `E19-default-prior-20261126-test` | 348 KB | 4 | none | 2 | 11-26 | **ARCHIVE** | tiny; has an RDS |
| `E18-prime-real-pilot-20261126` | 120 MB | 15 | SHA256SUMS | 1 | 11-30 | **ARCHIVE** | pilot of the adopted run; superseded by `E18-prime-real` |
| `E18-prime-sim-pilot-20261126` | 3.3 MB | 19 | SHA256SUMS | 1 | 11-30 | **ARCHIVE** | pilot |
| `E18-sim-pilot-20261126` | 2.7 MB | 18 | SHA256SUMS | 1 | 11-30 | **ARCHIVE** | pilot |
| `E18-sim-repilot-20261126` | 2.8 MB | 19 | SHA256SUMS | 1 | 11-30 | **ARCHIVE** | second pilot |
| `E15-extreme-indiv-20261125-cancelled-2894375` | 35 MB | 2,040 | SHA256SUMS | 3 | 11-25 | **ARCHIVE** | cancelled E15 production (E-15 NOT ADOPTED); 747 partial RDS; E27 kept as the record |
| `E21-pilot1-20261202` | 2.9 MB | 203 | SHA256SUMS | 2 | 12-02 | **ARCHIVE** | E21 pilot, cited by `E21_Hier_Lambda/README.md` |
| `E21-capdiag-20261202` | 1.3 MB | 42 | SHA256SUMS | 1 | 12-02 | **ARCHIVE** | small |
| `E21-capfixlam-20261202` | 464 KB | 16 | SHA256SUMS | 1 | 12-02 | **ARCHIVE** | small |
| `E21-cf-20261202` | 5.8 MB | 20 | SHA256SUMS | 3 | 12-02 | **ARCHIVE** | recovered into `E21_Hier_Lambda/recovered/` |
| `E21-cost-20261201` | 260 KB | 22 | SHA256SUMS | 2 | 12-01 | **ARCHIVE** | recovered |
| `E21-cost2-20261201` | 5.4 MB | 32 | SHA256SUMS | 3 | 12-01 | **ARCHIVE** | recovered |
| `E21-lamscale-20261202` | 516 KB | 21 | SHA256SUMS | 1 | 12-02 | **ARCHIVE** | small |
| `E21-linerule-20261202` | 3.7 MB | 20 | SHA256SUMS | 2 | 12-02 | **ARCHIVE** | log in `E21_Hier_Lambda/results/` |
| `E21-units-20261202` | 272 KB | 4 | SHA256SUMS | 2 | 12-02 | **ARCHIVE** | recovered |
| `E22-method-tests-20261202` | 68 KB | 8 | none | 2 | 12-02 | **ARCHIVE** | test logs |
| `E21-test12-20261202`, `E21-test13-20261202`, `E21-tests-20261202`, `E21-floortests-20261202`, `E21-followup-tests-20261202`, `E21-suite-final-20261202` | 0.2 MB each (1.29 MB in all) | 3 to 7 each | SHA256SUMS | 2 each | 12-02 | **ARCHIVE** | six test-log folders, "kept" by decision D4 (`RUNS_INDEX.md`) |

None of the DELETE class is in `runs/` (the two E19 preflight stubs are already in `_to_delete/`). E-27 found no run folder that is superseded **and** unsealed **and** uncited.

## 3. Quick wins and what I could not decide

**QUICK WIN (obviously safe, needs only Felipe's approval via HQ):** `~/BQTF/_to_delete/` as a whole, **448 MiB (469,993,070 B), 4,318 entries** (12-03 measure; LIVE `ls` shows it unchanged since 12-03 08:36). Everything in it was moved there on 12-03 by E-27 after checks (0 repo cites, job not in the queue, regenerable caches). It is the only item I can call safe with the evidence at hand. Restore path: `mv _to_delete/<rel> <rel>`; delete path: remove the approved paths under `_to_delete/`, `nice`/`ionice`, one block at a time, outside a window with running jobs (`TO_DELETE_MANIFEST.md`).

**Near quick wins, but they need a number or a check first:**
- `tmp/` code snapshots (`e14-replay-*`, `e17-code-*`, `e18-code-*` x3, `e19-*` x3): copies of tracked code. Need size (the scan) and a check that no submit script still reads them.
- `tmp/3092848_264/`, `tmp/e33_admm_paths.rds` (175 KB), `tmp/bqtf-e27-seal_3051634.out` (944 B): negligible space.

**Not safe to delete without more evidence:**
- Every sealed run: the PC copy and the signed receipt are not confirmed (the receipt ledger lived on Owls, now down; no `BQTF_Data` folder on this PC). Deleting them is not the E-01 verified delete.
- `archive-owls-runs-E18-20261130` (3.9 GB): possibly the only copy of the lost Owls E18 runs.

## 4. Totals (12-03 snapshot, all sizes decimal MB; the 11 folders after 12-03 and `ops/`, `tmp/`, `.git`, working tree are NOT SCANNED)

| Class | Folders | Size | Note |
|---|---|---|---|
| KEEP, `runs/` (49-folder snapshot part: E21-E1, P2, P3, P4, E18 x9, E10, E13, E13b, E14, E14b, E15 pilots x2) | 20 | about 2,270 MB (about 2.3 GB; P2 to P4 were still growing on 12-03) | E18-prime-real alone is 1.2 GB |
| KEEP, `runs/` post-12-03 (CYCLE x2, H, ENG, E33-pilot) | 5 | **NOT SCANNED** | cycle copies are the authoritative sets |
| KEEP, other (`ops/`, repo tree, `.git`, tracked `archive/`, `tmp/e17-results`) | | **NOT SCANNED** | |
| ARCHIVE, `runs/` (snapshot part) | 29 | about 4,475 MB (about 4.5 GB), of which `archive-owls-runs-E18` 3,900 MB | keep as is |
| ARCHIVE, `runs/` post-12-03 (E-T21 E31A, E31B, H01, SF, SFRP, DC1) | 6 | **NOT SCANNED** | |
| DELETE (= QUICK WIN), `_to_delete/` | 1 holding folder (4,318 entries) | **470 MB (448 MiB)** | needs Felipe's approval via HQ |
| DELETE candidates, `tmp/` snapshots and job scratch | 12 entries | **NOT SCANNED** | |
| **QUICK-WIN total** | | **470 MB (448 MiB), 4,318 entries** | |

Check against the snapshot: 20 + 29 = 49 run folders on 12-03 and the 11 later ones make the 60 now.

**Free space after the deletions (ml75 group quota, LIVE):** used 91,383 M of 100,000 M, free 8,617 M. After the quick win: used about **90,935 M**, free about **9,065 M** (90.9% used; +448 M, +5.2% of the free room). That is small: **the quick win alone does not change the quota picture**. It would take more than that, from items I could not size, or from other group members. Nearly all of the 91 GB is probably not fb31's: E09 measured fb31 at about 3.6 GB on 11-24 against 85 GB used in the group, and the 12-03 snapshot gives BQTF about 7 GB. A scan of the other members' folders was out of scope.

## 5. Commands and job ids

**Repo (PC):** read `engineering/E27_NOTS_Cleanup/{NOTS_LAYOUT,RUNS_INDEX,TO_DELETE_MANIFEST,E17_SEAL,EXECUTED_LOG}.md`, `engineering/E09_NOTS_Cleanup/README.md`, `engineering/E31_Engines/CYCLE_DRIVER.md`, `hq/STATUS.md`, `engineering/E39_Production/README.md`; `git grep -F -l -- <run name>` for each of the 60 run names; `git grep` for `BQTF_Data` and for `/projects` paths in E39 and E31 files.

**NOTS, light commands run on the login node (one `ssh -o BatchMode=yes nots '...'` each, 10:34 to 10:36 CST):**
```
hostname; date; quota -s; df -h /projects /scratch; ls -la /projects/ml75/fb31; squeue -u fb31 -h -r | wc -l       # queue 429
ls -la --time-style=long-iso /projects/ml75/fb31/BQTF
df -h | grep -i -E "rhf|ea14|data191"; mount | grep -i -E "rhf|ea14|data191|projects"
id; ls -ld /rhf /rhf/allocations /rhf/allocations/ea14; ls /rhf/allocations/ea14       # Permission denied
quota -s -g; ls -ld /scratch/fb31/BQTF/tmp /scratch/fb31/BQTF/tmp/e43; which ionice
cd BQTF; ls -la runs ops archive _to_delete tmp (and ls -1 | wc -l); ls -d runs/E-T21-CYCLE*   # names only
mkdir -p /scratch/fb31/BQTF/tmp/e43/projects && cat > .../scan.sh      # the only NOTS write besides the job outputs
squeue -u fb31 -h -r | wc -l      # 291 at submit time
```
**Slurm job:** `sbatch -p commons -c 1 --mem=2G -t 02:00:00 -J bqtf-e43-proj -o /scratch/fb31/BQTF/tmp/e43/projects/scan_%j.out --wrap "bash /scratch/fb31/BQTF/tmp/e43/projects/scan.sh"` gave **job 3212883**, 10:35 CST. `scan.sh` runs `nice -n 19 ionice -c3 du -x -k -d 3 --exclude=.git --exclude=E-T21-CYCLE-20261206 --exclude=E-T21-CYCLE-ADMM-20261207 .`, `du -x -sk` of `.git` and the two cycle copies, one `find -printf` pass, an `awk` aggregation, and top-level `stat` and seal tests of each non-cycle run folder; nothing is run inside `BVS`, any other user's folder, or any file of the cycle copies beyond `du -sk`. No R or Python.

**State of the job when I stopped:** unknown (SSH down from 10:36 CST, last retry 10:53 CST). I could not `scancel` it. It cannot run beyond 2 h and uses 1 CPU.

## 5. Harvest of scan 3212883 (ED Owls, 12-11 ~11:05 CT)
- **Job 3212883 COMPLETED** in 13 s (10:35:46 to 10:35:59). All its steps finished (`scan_3212883.out`: 53,991 find lines, 107 aggregate items). Raw outputs are in `scans_20261211/projects/`; `find_all.tsv` is gzipped for the 5 MB hook.
- **`/projects/ml75/fb31/BQTF` total: 9.67 GB** (`du`), excluding `.git` (277 MB) and the two cycle copies (17.7 and 18.0 MB, size only). BQTF is therefore about 10 GB of the ml75 group's about 91.4 GB. Most of the group quota is not ours.
- **Largest items** (disk bytes):
  - `runs/archive-owls-runs-E18-20261130`: **4.13 GB** (3,229 files; `E18-diag-20261126` 2.66 GB of 21 rds of 70–240 MB; `E18-prime-real` 1.19 GB). KEEP; possibly the only copy.
  - `runs/E18-prime-real-20261126`: 1.22 GB.
  - `runs/E33-pilot-20261207`: 735 MB. Not in the 12-03 index; the E33 pilot was never read, so KEEP.
  - `_to_delete/`: **480 MB** (`tmp` 479.7 MB + `runs` 0.4 MB). Felipe's DELETE approval covers it: the quick win.
  - `runs/E10-lambdamix` 436 MB, `E-T21-P2` 413 MB, `E13-joint-b0` 294 MB, `E-T21-H-20261204` 252 MB, `E13b` 238 MB.
  - Every other run folder is ≤ 165 MB.
  - `tmp/`: `e19-*` 3 × about 22.5 MB, `e18-code-*` 3 × about 3 MB, `e17-code` 0.2 MB, `e14-replay` 0.3 MB, `e33_admm_paths.rds` 0.2 MB. This is about 77 MB in all, so not a meaningful saving.
- **Seals:** 21 run folders carry `MANIFEST.sha256` and 37 carry none (`runs_seal.txt`); the 2 cycle roots are excluded.
- **The later folders NOT SCANNED in §2c now have sizes** in `scans_20261211/projects/agg_items.tsv`. Classification is unchanged; when in doubt, KEEP.
- **Realistic /projects headroom gain from BQTF DELETE-class items:** about 0.5 GB (`_to_delete`), or about 0.6 GB if the `tmp/` snapshots go too. To make room for ARCHIVE from /scratch, budget against about 8.6 GB free.
