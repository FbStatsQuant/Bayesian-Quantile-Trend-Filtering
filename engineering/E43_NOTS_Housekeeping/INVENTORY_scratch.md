# E43 Phase 1: INVENTORY of `/scratch/fb31` on NOTS (PARTIAL, 2026-12-11)

Written by the scratch inventory agent for ED. **Nothing was deleted, moved, renamed, touched or edited on NOTS. No commit.**

## STATUS: PARTIAL. The NOTS scan did not complete.

- The only size scan was Slurm job **3212884** (`bqtf-e43-scratch`, submitted 10:35 CST). Its script (`/scratch/fb31/BQTF/tmp/e43/scratch/scan_e43.sh`) was wrong in one place. The first `find` covers all of `/scratch/fb31/BQTF/runs`, so it **descended into the three EXCLUDED run folders** (E39-prod-k1e3-20261211, E-T21-CYCLE-20261206, E-T21-CYCLE-ADMM-20261207). It reads metadata only (`find -printf`: no file was opened, atime is not changed, nothing was written there), but it is still a **rule-3 violation. ED should know.**
- I tried to `scancel 3212884` at about 10:38, but `ssh nots` (nots.rice.edu = 10.226.96.46) has timed out ever since, from the PC, on every retry (about 25 min). `Test-NetConnection` shows port 22 closed, so this is probably a VPN or campus-network drop on the PC. **Job 3212884 may still be running, or may have finished (2 h limit, so it ends by about 12:36 CST at the latest). First action when NOTS is reachable:** `squeue -u fb31 -n bqtf-e43-scratch`, then `scancel 3212884` if it is still there. It is the only job I submitted. Its outputs (if any) are in `/scratch/fb31/BQTF/tmp/e43/scratch/` (`scan_summary.tsv`, `scan_ext.tsv`, `du_runs_d2.txt`, `scan_tmp.tsv`, `du_tmp_total.txt`, `loose_files.txt`, `du_misc.txt`, `scan_3212884.out`). **Do not trust any row in `scan_summary.tsv` for the three excluded folders. Drop them.**
- **Therefore this file has NO measured sizes, file counts or newest/oldest file ages for any folder.** Ages below are directory mtimes from one `ls -la` (light, done 10:33). They are not file ages and not access times. The purge rule needs atime, so the "purge risk" column is only an indication.
- Every classification below is from the repo evidence, which I did read. The sections to finish after reconnecting are marked **NOT SCANNED**.

## 1. Quota and usage (measured 10:33 CST, login node, light commands)

```
Filesystem      Size  Used Avail Use% Mounted on
vast:/scratch   899T  762T  137T  85% /scratch
```

- `quota -s`: there is **no per-user scratch quota**. The only lines are the home NFS (`nfs1:/export/nots/home` 6858M used, 10240M quota, 91,422 files) and `data191.nots.rice.edu:/rhf/allocations/ea14` at `16384G*` against a 16384G limit. The second is the full shared allocation that E09 identified as a reporting artifact, not ours.
- Queue at 10:33: 187 tasks. 283-384 on later checks (E39 refill). Under the 590 limit at every submit.
- `/scratch/fb31/BQTF` has 17 run folders, 289 entries in `tmp/`, 3 logs, 3 state files.

## 2. Top-level items of `/scratch/fb31` (from `ls -la`; sizes of directories NOT SCANNED)

Purge-risk column: dir mtime age on 2026-12-11 (60-day purge).

| Item | mtime (age) | Size | Classification | Reason / repo pointer |
|---|---|---|---|---|
| `SMC-BVS/` | 12-01 | not scanned | **EXCLUDED: SMC-owned** | other project, same account |
| `smc_lean/` | 12-10 | not scanned | **EXCLUDED: SMC-owned** | other project |
| `BQTF/` | 12-04 | see section 3 | mixed | the BQTF work tree: `runs/`, `tmp/`, `logs/`, `state/`, `cyc_check.R` |
| `transcribe/` | 12-02 (9 d) | `rec.m4a` is 186,792,235 B (178 MiB); transcripts about 0.4 MB; `venv/` and `hf/` NOT SCANNED | **OWNER UNCLEAR: ask HQ** | A recording and transcripts (`transcript_*.txt/json`, `tx*.py`, `tx*.sbatch`, `venv`, `hf` model cache) made on 12-02. NOTS_LAYOUT.md lists it as "other projects and tools, never touched". Not SMC, not BQTF code. I listed the top level with `ls -la` before deciding to leave it alone, and did not look inside `venv/` or `hf/`. If Felipe confirms it is done, it is the largest known single file here and fully regenerable except `rec.m4a` (the recording itself: check it exists elsewhere before any delete). |
| `qr_data/` | 11-03 (38 d) | NOT SCANNED; E27 says empty | **DELETE (QUICK WIN, `rmdir` only)** | `qr_data/inner_joint/` holds two empty dirs per E27 TO_DELETE_MANIFEST section B (`interior_b001_100seeds_20261003`, `pilot_pertarget_t05t95_beta_5seeds_20261005`). Today `ls` shows only `inner_joint` (mtime 10-05). Leftover of the Quant_Reg relocation. **Re-verify empty with `find -type f` before `rmdir`.** |
| `.claude-science/jobs/` | 09-15 / 09-25 (77-87 d) | NOT SCANNED | **OWNER UNCLEAR: ask HQ** | tool folder, not BQTF; already past 60 days by mtime. Not listed in E27. |
| `bqtf_move.sh` (1,536 B) | 12-04 | tiny | DELETE (QUICK WIN, low value) | script of the 12-04 scratch move (log `BQTF/logs/bqtf_move_3093209.out`). One-off. |
| `cksum_units.sh` (894 B), `del_unit.sh` (1,855 B), `mkchunks.sh` (1,039 B), `mkunits.sh` (1,938 B) | 10-21 (51 d) | tiny | **KEEP or ARCHIVE** (provenance), at purge risk | NOTS_LAYOUT.md: scripts of the Quant_Reg data relocation to the PC, kept as provenance. mtime 51 days, so they hit 60 days about 12-20 if atime is the same. ARCHIVE (4 files, about 5.7 KB) to /projects if kept, with sha256. |
| `qr_small_del2_MOVED.md` (594 B), `scr_backups_MOVED.md` (357 B), `scr_onizuka_MOVED.md` (380 B) | 10-21/22 (50 d) | tiny | **ARCHIVE** (provenance), at purge risk | NOTS_LAYOUT.md: provenance notes, "kept". About 1.3 KB. A copy in the repo or on /projects costs nothing. |

## 3. `/scratch/fb31/BQTF/`

### 3a. Loose files

| Item | mtime | Size | Classification | Reason |
|---|---|---|---|---|
| `cyc_check.R` | 12-04 | 497 B | DELETE (QUICK WIN) | the 12-04 cycle recheck helper. `logs/cyc_recheck_3096632.out` is its output (217 B). Only if E39 does not call it: **grep E39 scripts first (not done).** |
| `logs/` (3 files: `bqtf_move_3093209.out` 818 B, `cyc_recheck_3096632.out` 217 B, `scr_preflight_3093295.out` 78 B) | 12-04 | 1.1 KB | DELETE (QUICK WIN) | logs of 12-04 one-off jobs. |
| `state/` (`extra_manifests` 284 B, 12-07; `n4000_limits` 25 B; `recheck_ok` 32 B) | 12-05 / 12-07 | 341 B | **KEEP** | `extra_manifests` is from 12-07 and may belong to the E39 or cycle driver. Not read. |

### 3b. `runs/` (17 folders): one row per folder

"Sizes, file counts, newest/oldest file age": **NOT SCANNED** for all rows (see STATUS). Age = folder mtime. Purge risk is **LOW for all** (all 0 to 7 days old; none near 60 days). The whole `runs/` tree is therefore not at purge risk this month; the reason to clean is the 85% fill of /scratch, not the purge.

Cites = tracked repo files naming the folder (`git grep -F`, 2026-12-11). "Committed" = what is in the repo from this run.

| Run folder | mtime | Experiment | Cites / committed | Classification | Reason |
|---|---|---|---|---|---|
| `E39-prod-k1e3-20261211` | 12-11 | E39 production (ours VS/S/air, data freeze, refill state) | `E39_Production/README.md` | **EXCLUDED: running production** | not scanned, not listed |
| `E-T21-CYCLE-20261206` | 12-11 | Onizuka cycle root, used by E39 Part 1 | CYCLE_DRIVER.md, E39 | **EXCLUDED: running production** | not scanned. (E39 README: restaged, SHA256SUMS 37993036…) |
| `E-T21-CYCLE-ADMM-20261207` | 12-11 | ADMM cycle root | CYCLE_DRIVER.md, E39 | **EXCLUDED: running production** | not scanned |
| `E30-b3final-20261207` | 12-07 | E30 b3 (J = 3 reference) rerun on final sha ab33d2c3, job 3131013 | **0 cites**; verdict in `E30_Joint/LOG.md` ("b3 PASS … max\|z\| 2.04") and `6df360ec` | **DELETE (candidate)** | one test run, PASS recorded in the log. Rerunnable (about 2 core-h). Confirm no later step re-reads it: ED. |
| `E30-tests-20261207` | 12-07 | E30 test runs on NOTS | 0 cites | **DELETE (candidate)** | tests, outcomes in `E30_Joint/LOG.md`. |
| `E30-val-20261207` | 12-07 | E30 validation A/B, joint sampler (A's E30 half job 3131081, OLD chunks, B) | `E30_Joint/LOG.md` l.64; seed-1 `summary_valA_2ch/4ch` committed under `E41_Joint_k1e3_seed1/results_3184420/` | **KEEP** | **The real validation A/B read has NOT been done** (LOG.md STATE 12-07: "Nothing is read until both halves are in"; the full read is a planned NOTS job). Only a seed-1 summary was read under HQ's waiver. These are the only copy of the raw outputs. No /projects copy (no E30-val on `/projects/ml75/fb31/BQTF/runs`). If the read is postponed, **ARCHIVE** to /projects (size NOT SCANNED, expected hundreds of MB). |
| `E35-air-quick-20261210` | 12-10 | E35 air quick | 0 cites. Committed: `E35_Air_Quick/results_3177019/` (3 files: `mse_table.csv`, `per_task.csv`, `fit_lines.txt`) | **DELETE (candidate)** | summaries committed; raw fits are superseded by E35b and E39 air (E39 README: air seed 1 equals E35b). |
| `E35b-air-kappa-20261210` | 12-10 | E35b air, κ study | 0 cites. Committed: `E35b_Air_Kappa/results_3177462/` (4 files) | **KEEP until E39 air is read, then DELETE** | E39 README ties the E39 air freeze to E35b ("seed 1 equals E35b at each n"). Its saved y may be a comparison target. |
| `E37-vss-k1e2-20261210` | 12-10 | E37 VS/S, κ = 1e-2, first run | 0 cites by this name. `E37_VS_S_k1e2/results_3177964/README.md` | **DELETE** | **H rows INVALID** (global `tau` overwritten by the H load; README). ONZ_HS (VS) and ADMM (S) rows are valid but their tables are committed (`per_task.csv`, `mse_*.csv`). Superseded by E37b and E37c. |
| `E37b-vss-k1e3-20261210` | 12-10 | E37b VS/S, κ = 1e-3 | 0 cites. `E37b_VSS_K1e3/results_e37c_3178226/` (3 combined CSVs) | **DELETE (candidate), after the E37c row** | the κ = 1e-3 H rows in it are invalid for the same reason (see E37 README: rerun as E37c). Valid parts are in the committed combined tables. |
| `E37c-vss-H-fix-20261210` | 12-10 | E37c: the H fix, κ = 1e-2 and 1e-3, job 3178226 | cited by `E37_VS_S_k1e2/results_3177964/README.md`. Committed: `combined_S.csv`, `combined_VS.csv`, `per_task.csv` | **KEEP until E39 closes** | E39's smoke run compares against "E37c's 0.003452" and the node-dependence finding (H not bitwise across nodes) needs the E37c inputs (y, truth md5). Then DELETE or ARCHIVE. |
| `E38-scaling-k1e3-20261210` | 12-10 | E38 scaling n = 500..4000 at κ = 1e-3, jobs 3182823/4 | 0 cites by name. Committed: `E38_Scaling_k1e3/results_3182823_3182824/` (5 CSVs) | **KEEP until E39 closes** | E40 and E42 say their y and truth were verified against E38 by md5; E38's `e38_run.R` is the reference runner. Then DELETE (summaries committed). |
| `E40-n4000-k1e4-20261210` | 12-10 | E40 n = 4000, κ = 1e-4, job 3184285 | 0 cites. `E40_n4000_k1e4/results_3184285/` (README + 3 CSVs) | **DELETE (candidate)** | n = 4000 arm was dropped from E39 (commit 0579f5e6, 12-11c); summaries committed. If HQ later wants n = 4000 raw fits, ARCHIVE instead. Ask HQ. |
| `E41-joint-k1e3-s1-20261210` | 12-10 | E41 joint sampler κ = 1e-3, seed 1, job 3184420 | cited in `E41/results_3184420/README.md`. 13 committed files incl. `summary*/` | **DELETE (candidate)** | optional context run, summaries committed. Joint chains (draws) are the only unreproduced bulk: **ARCHIVE** if the joint result may be used in the paper (ask HQ). |
| `E42-n4000-confirm-20261210` | 12-11 02:21 | E42 n = 4000 seed 2 and the ADMM fix, jobs 3186341/2 | cited in `E42/results_3186341_3186342/README.md`. 12 committed files | **KEEP until E39 ADMM is read, then DELETE (candidate)** | defines the ADMM fix (`ADMM_FIX_RULE.md`) that the E39 ADMM fits use; n = 4000 arm dropped from E39. |
| `E-T21-H-20261204` | 12-04 | E31 selection run, `out_sel` moved here (CYCLE_DRIVER.md section 9) | CYCLE_DRIVER.md and 5 E_T21 proto files | **DELETE (candidate)** | CYCLE_DRIVER: "every summary is copied back to /projects and the repo the same day". **`/projects/ml75/fb31/BQTF/runs/E-T21-H-20261204` exists** (seen in `ls`). **Must verify that the /projects copy has the same files and the sha256 match before any delete** (not checked). |
| `E-T21-J1J2` | 12-05 | TD's J1/J2 checks (README: 34 array tasks, about 1 core-h) | `E_T21_DesignChecks/J1J2/*` (code only; **no result files committed**) | **KEEP** (unresolved) | the committed folder has no output. Whether the J1/J2 result was recorded in `theory/T21_*` was not found by grep. Ask TD/HQ whether the result is recorded; then DELETE. |

### 3c. `tmp/`: **NOT SCANNED** (the rest of the scan was not run)

What I have from one light `ls -la` at 10:33 (names were not captured; my filter printed blanks, so the counts below are by date only):

- 289 entries at 10:33. The E39 ones (`e39_*`) and the numeric job-id folders created today are E39's: not touched and not listed.
- About 175 entries dated 12-05 (03:15, 07:13, 13:54, 15:56) and 1 dated 12-04 23:01: most likely per-job temp and Rcpp cache folders of the 12-04/12-05 jobs, which finished. About 23 entries dated 12-10 11:07: likely E37 job temp folders.
- **QUICK WIN (candidate, NOT VERIFIED): the 12-04 to 12-10 job-temp folders (about 200 entries) are safe only after you confirm that (a) every job id is not in `squeue` and (b) each holds only `rcpp-cache` or empty trees, as E27 verified for `tmp/2894375_*`.** E27 found them to be about 1.1 MB each (about 220 MB for 200). That is an estimate from E27, not a measurement.
- The pickup command: `ssh nots 'cat /scratch/fb31/BQTF/tmp/e43/scratch/scan_tmp.tsv; cat .../du_tmp_total.txt'` (job 3212884's output, if it ran that far), or rerun with a corrected script (below).
- `tmp/e43/` is my own scratch folder: `scan_e43.sh`, `scan_summary.tsv` and the other output files above, plus `scan_3212884.out`. **DELETE at the end of E43**, with the others.

## 4. Totals

Sizes are unmeasured, so the totals are counts only.

| Class | Items | Size |
|---|---|---|
| KEEP | `E30-val`, `E-T21-J1J2`, `state/`; KEEP-until-E39-closes: `E35b`, `E37c`, `E38`, `E42` (7 run folders + state) | NOT SCANNED |
| ARCHIVE (if kept past the purge) | 4 scripts + 3 `*_MOVED.md` (about 7 KB); `E30-val` if its read is postponed | scripts 7 KB; `E30-val` NOT SCANNED |
| DELETE (candidate, runs) | `E30-b3final`, `E30-tests`, `E35-air-quick`, `E37-vss-k1e2`, `E37b`, `E40`, `E41`, `E-T21-H-20261204` (8 run folders) | NOT SCANNED |
| DELETE (QUICK WIN) | `qr_data/` (empty, `rmdir`), `bqtf_move.sh`, `cyc_check.R`, `BQTF/logs/` (3 files), about 200 old `tmp/` job folders (est. 220 MB, unverified), and my `tmp/e43/` | about 220 MB (est.) |
| EXCLUDED / OWNER UNCLEAR | `SMC-BVS`, `smc_lean`, 3 run folders (E39, 2 CYCLE) / `transcribe` (187 MB known), `.claude-science` | |

Known single large item: `transcribe/rec.m4a` 178 MiB (OWNER UNCLEAR). **Where the bulk of the 762 T is, is not in /scratch/fb31/BQTF.** E09 recorded "347 GB SMC (off-limits) plus 18 MB BQTF" on 11-24; the BQTF side has grown only with the E30-E42 runs. Cleaning BQTF scratch cannot change the 85%; it is a tidy-up and a purge-risk matter only.

## 5. Commands run and Slurm jobs

On NOTS (login node, all light):

```
ssh -o BatchMode=yes nots 'df -h /scratch; quota -s; ls -la /scratch/fb31; ls -la /scratch/fb31/BQTF; squeue -u fb31 -h -r | wc -l'
ssh nots 'cd /scratch/fb31/BQTF; ls runs | wc -l; ls tmp | wc -l; ls -la runs; ls -la state; ls -la qr_data /scratch/fb31/qr_data /scratch/fb31/transcribe /scratch/fb31/.claude-science'
ssh nots 'cd /scratch/fb31/BQTF/tmp; ls -la --time-style=long-iso | grep -v " e39_" ...; ls -la ../logs ../state; ls /projects/ml75/fb31/BQTF/runs; which ionice'
ssh nots 'mkdir -p /scratch/fb31/BQTF/tmp/e43/scratch && cat > .../scan_e43.sh; chmod +x ...; bash -n ...; squeue ...'   # the only writes: this new folder and the script
squeue count (283) <= 590, then:
sbatch -p commons -c 1 --mem=2G -t 02:00:00 -J bqtf-e43-scratch -o /scratch/fb31/BQTF/tmp/e43/scratch/scan_%j.out --wrap "nice -n 19 bash /scratch/fb31/BQTF/tmp/e43/scratch/scan_e43.sh"   # job 3212884
ssh nots 'scancel 3212884 ...'   # ISSUED 10:38 and about 10 retries: NO CONNECTION (ssh connect timeout); not confirmed
```

Slurm jobs of mine: **3212884 only** (status unknown, see STATUS). A background retry loop on the PC (`scancel 3212884`, every 60 s, up to 25 tries) was started and has not connected.

Repo: read E27 (NOTS_LAYOUT, RUNS_INDEX, TO_DELETE_MANIFEST, EXECUTED_LOG), E09 README, CYCLE_DRIVER.md section 9, E31 README, E39 README, E30 LOG, the E33 STATE, the E35 to E42 results READMEs and file lists; `git grep -F` of each run name; `git ls-files` of each results folder.

### Fixed script for the rerun (do not run before the exclusions are in)

`scan_e43.sh` must replace the top-level loop: **remove `/scratch/fb31/BQTF/runs` from the first `for p in …` list** and scan only the per-folder loops over `runs/*`, which already skip the three excluded names. (Line 1 of the first `for`.) Everything else in the script is metadata-only (`find -printf`, `du`).

## 6. Context mapping used (E27 versus now)

E27 (12-03) catalogued `~/BQTF/runs` on /projects (49 folders) and said nothing active is on /scratch. Since 12-04 (HQ O17, the /projects group quota full at 99,998 of 100,000 MB), the cycle and everything from E30 on run on **/scratch**. `/projects/ml75/fb31/BQTF/runs` (checked with `ls`, light) holds E02..E22, `E33-pilot-20261207`, `E-T21-*` and `archive-owls-runs-E18-20261130`, but **not** E30 to E42, which are only on scratch. The raw fits and chains of those runs are NOT in the repo; only the summaries are.

STOPPED AT: NOTS unreachable (ssh timeout); no run size scan; repo evidence and classifications written; job 3212884 not confirmed cancelled.

## 6. Harvest of scan 3212884 (ED Owls, 12-11 ~11:05 CT)
- **Job 3212884 COMPLETED** (10:35:46 to 10:44:08, sacct). No cancel was needed. Raw outputs are in `scans_20261211/scratch/`.
- **Excluded roots dropped:** only the aggregate row `/scratch/fb31/BQTF/runs` (33.0 GB, 169,113 files) included E39-prod and both CYCLE roots. It is removed; the cleaned file is `scan_summary_clean.tsv`. The per-folder rows and `du_runs_d2.txt` skipped the three roots in the scan itself.
- **Sizes of the run folders that were NOT SCANNED in §3** (bytes from `find`; the big subfolders come from `du_runs_d2`):

| folder | size | files | newest mtime | big part |
|---|---|---|---|---|
| `E-T21-H-20261204` | 22.5 GB | 15,449 | 3.6 d | `out_sel` 20.9 GB, `out_sel_truncated` 275 MB, `out_smoke` 115 MB, `out_dry2` 83 MB |
| `E30-val-20261207` | 7.65 GB | 1,222 | 3.8 d | `out` 7.3 GB (KEEP: validation A/B never read) |
| `E41-joint-k1e3-s1-20261210` | 311 MB | 66 | 0.6 d | `out` 296 MB |
| `E35b-air-kappa-20261210` | 20.7 MB | 77 | 1.0 d | |
| `E42-n4000-confirm-20261210` | 9.6 MB | 768 | 0.3 d | |
| `E35-air-quick-20261210` | 9.1 MB | 58 | 1.1 d | |
| `E38`, `E37`, `E37b`, `E37c`, `E40`, `E30-b3final`, `E30-tests`, `E-T21-J1J2` | < 0.7 MB each | | | |

- **`tmp/`:** 5.6 MB in all. The 215 scanned entries are empty job folders (0 files). 2 `e39_*` entries and 297 job folders dated today were skipped by rule.
- **`qr_data/`:** 1,858 directories and **0 files**. It is safe to remove with `find qr_data -type f` (expect empty), then `find qr_data -depth -type d -empty -delete`.
- **Provenance scripts (purge date about 12-20):** the 4 `*.sh` and 3 `*_MOVED.md` files are copied into git as `provenance_scratch_20261211/`. Their sha256 was verified against NOTS. The /scratch originals are untouched.
- **OWNER UNCLEAR (HQ raises these with SMC; not to be deleted):**
  - `/scratch/fb31/transcribe/`: **5.97 GB** (5,483 files), all files dated 12-02 16:05–16:17.
    - `rec.m4a` 186,792,235 B, an audio recording and the only irreplaceable item;
    - `transcript_{raw,seq}.{txt,json}` (about 0.38 MB);
    - `tx.py`, `tx2.py`, `tx*.sbatch` and logs of jobs 3042704 and 3042724;
    - `hf/` 3.0 GB, the HuggingFace cache of `Systran/faster-whisper-large-v3`, regenerable;
    - `venv/` 2.6 GB, a Python venv, regenerable.
  - `/scratch/fb31/.claude-science/`: **0 bytes** (5 empty directories). `jobs/` holds 3 empty uuid directories (`d6e68834…` and `dd50bb82…`, both 11-25 17:58; `9c4118e8…`, 12-07 00:35). The top-level mtime is 09-15.
- **Scale:** BQTF's share of `/scratch/fb31` is about 33 GB, of which E-T21-H `out_sel` is 21 GB. The 85% /scratch fill is not ours.

## 7. For Felipe (KEEP; decision on his return)
HQ 12-11: SMC confirms these are not theirs, and they are not BQTF's. Both stay **KEEP**; nothing is deleted.

| path | size | dates | contents |
|---|---|---|---|
| `/scratch/fb31/transcribe/` | 5.97 GB (5,483 files) | all 12-02 16:05–16:17 (purge age about 01-31) | `rec.m4a` (186,792,235 B, an audio recording, the only irreplaceable item); transcripts (about 0.38 MB); `tx*.py`/`tx*.sbatch` and logs of jobs 3042704/3042724; `hf/` faster-whisper-large-v3 cache 3.0 GB; `venv/` 2.6 GB |
| `/scratch/fb31/.claude-science/` | 0 B (5 empty dirs) | top 09-15; `jobs/` 09-25; job dirs 11-25 (2) and 12-07 (1) | 3 empty uuid dirs under `jobs/` |

If `rec.m4a` and the transcripts matter, copy them off /scratch before about 01-31.
