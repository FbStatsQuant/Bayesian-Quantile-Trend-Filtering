# ED state handoff: PC (Desktop 955) to Owls, 2026-12-11

**Author:** the ED head on the PC, written about 11:00 CT on 12-11, before Desktop 955 goes off for about a month.
- **Reader:** the new ED head on Owls (repo `~/BQTF-owls`, ssh alias `nots`, gh logged in, R 4.6.0).
- **Last PC commit:** see `git log` (this file and all ED work are committed).
- **NOTS ssh from the PC timed out from about 10:40 CT 12-11**, so the live NOTS state below is as of about 10:10–10:40. Re-check it first.

## 0. Standing rules
These were the PC ED's private memories. They are not in the repo elsewhere, so read them.

**NOTS and compute**
- **No compute on the NOTS login node**, not even read-only Rscript. Every R step goes through `sbatch` (a 1-core `--wrap` job is fine). Only `ls`/`df`/`quota`/`squeue`/`sacct`/`cat`/`grep`/`tar`/`cp`/`sha256sum` of a few files may run on login.
- **The 600-task cap** on fb31 is shared with SMC: count every fb31 task, `squeue -u fb31 -h -r | wc -l`.
  - At most 500 tasks per array (E29).
  - The E39 refill driver keeps the total ≤ 600. Keep ad-hoc jobs inside that, or add them as a chunk file that sorts first in `refill/chunks/`, e.g. `00_x.txt`.
- **No `touch`** of /scratch files to dodge the purge. Use new run folders only; never write into another experiment's run folder.

**Git**
- **Commit with explicit paths:** `git add -- <paths>; git commit -m … -- <paths>`. The index is shared between departments.
- Never push (HQ pushes). Never delete `.git/index.lock`. No `paper/` edits.
- **Staging to NOTS uses committed git blobs** (`git show REV:path`), with SHA256SUMS made from those blobs, never from the working tree. On Windows the working tree is CRLF and the blobs are LF; on Owls (Linux) this matters less, but keep the rule.

**Agents and LaTeX**
- Claude children run on claude-personal only. On a usage limit, pause; never switch provider.
- A LaTeX `%` comment inserted mid-line swallows the rest of the line, and the build stays clean.

**The harness sampler H**
- **Loading H clobbers globals:** evaluating H above `# ---- Main` resets `n`, `tau`, `seed` and `order`. Runners pass `task$tau` etc. explicitly and re-assert them (the E37 bug).
- **H is not bitwise reproducible across NOTS node types.** Identical inputs can give MSE differing within MC error (E39 smoke, S Beta 500 .95: 0.003684 against 0.003452). Check the inputs (md5s, chain seed) before suspecting a bug. ADMM and the frozen data do reproduce exactly.

**HQ and other departments**
- HQ thread: `mcp:launch:dbc7af8673d9d8e6905ef9afb599f442a5c06d5297becfd5c4bf0e49b84fcd20` (HQ will give the new Owls HQ thread). Reports go to HQ; blockers go to HQ.
- Lean (Theorem 1 and Theorem 2 random-λ proofs) is DONE (APPROVE). A standing Lean statement auditor exists. The Overleaf project is reached via git (token through request_secret; confirm before any push). This is not ED's active work.

## 1. E39: PRODUCTION, RUNNING ON NOTS (top priority)

**Scope** (HQ 12-11; P16 as amended 12-11c): VS and S interior τ {.05 .25 .50 .75 .95} × noise {Normal, Beta, Mixed}, plus air τ {.01 .05 .10}; n ∈ {500, 1000, 2000}; seeds 1–100; 4 methods on identical frozen y.
- Ours: H+P2 at **κ = 1e-3**.
- Onizuka HS and Laplace: banded, 8000/2000.
- ADMM: the fixed engine, R1 + R2 + A2 (`engineering/E42_n4000_confirm/ADMM_FIX_RULE.md`).

**Where things are**

| what | path |
|---|---|
| E39 run folder (control, ours, air, freeze) | `/scratch/fb31/BQTF/runs/E39-prod-k1e3-20261211` |
| cycle Onizuka (VS/S) | `/scratch/fb31/BQTF/runs/E-T21-CYCLE-20261206` (`tasks/`; snapshot SHA256SUMS 37993036…) |
| cycle ADMM (VS/S) | `/scratch/fb31/BQTF/runs/E-T21-CYCLE-ADMM-20261207` (`tasks/`; SHA256SUMS 1ae0b755…; config f6684a01, engine 260454fa) |
| sealed copies of both cycle code snapshots | `/projects/ml75/fb31/BQTF/runs/` (same names). The old pre-fix code is kept as `code_sealed_pre_E42fix_20261211.tar` in each root. |
| repo | `engineering/E39_Production/` (README.md has the design), `engineering/E31_Engines/` (cycle code) |

**Refill driver: Slurm job `3205078`** (`bqtf-e39-refill`; 1 core; 24 h limit, so it ends about Sat 12-12 10:10 CT; POLL 20 s; CAP 600).
- It replaced 3191654 at 10:10.
- State is in `refill/submitted.tsv`: one line per submitted chunk; a label already there is never resubmitted.
- Chunk lists, in order:
  - `refill/chunks/00_smoke.txt` (done);
  - `10_part1_cycle.txt`: 270 chunks = 27,000 cycle tasks, n=2000 first;
  - `20_part1_ours.txt`: 90 chunks = 9,000;
  - `30_part2_air.txt`: 36 chunks = 3,600.
- `refill/FINAL` exists, so the driver exits once all 397 chunks are submitted.
- Pause: `touch refill/PAUSE`. Restart if it died before submitting everything: `cd RUN && sbatch --export=ALL,POLL=20 e39_refill.slurm`; it resumes from `submitted.tsv`.

**Progress at the last reading** (09:58 CT; started 08:34): ADMM 3,728/9,000, Onizuka 6,000/18,000, 0 error exits, 128/397 chunks.
- ETA given to HQ: the cycle done about 10:45; ours VS/S about 13:30; air about 14:00–14:30; tails to about 15:30 CT 12-11.
- Progress check from Owls: `bash engineering/E39_Production/e39_progress.sh` (read-only; the `find` takes 1–3 min).

### ✅ URGENT 1: DONE at 10:56 CT 12-11 (runner restage; no air chunk before it)
- `RUN/code/` now holds the e2ced038 runner, which stores `est`, `lo` and `hi`.
  - `e39_run.R` sha256 is `69c358d287ba351873765abc6488bd86457849652f2ca83ac18998cd784c3265` (= the committed blob).
  - SHA256SUMS is `de5e4afe…`; `sha256sum -c` OK; SNAPSHOT = e2ced038.
- **Method: atomic per-file swap** (HQ / consultant ruling).
  - The old code was recorded with `cp -a code code_pre_est_1056` (verified).
  - Then `.new` files, then `mv -f` for `e39_run.R`, SNAPSHOT and SHA256SUMS.
  - **Do NOT use a two-step `mv code …`; a running array task would find no `code/`.**
- At the swap: `p2a_` = 0 chunks submitted, so **every air fit stores est**.
- `p1o_c000`–`c004` had been submitted; tasks of ours that had started by 10:56 lack `est` (harmless for VS/S; the E39 reader must flag `has_est`).
- Log: `engineering/E39_Production/README.md`, "Code restages" (commit 658f5dd2).
- Route: NOTS was reached via `ssh -J owls nots`, because direct ssh from the PC timed out.

### Progress at handover (11:02 CT 12-11)
- **Part 1 cycle COMPLETE:** all 54 cycle arrays = **27,000 tasks** (ADMM 9,000, Onizuka 18,000) are `COMPLETED` in sacct, **with no FAILED, TIMEOUT or OUT_OF_MEMORY state** (`sacct -u fb31 -S 2026-12-11T08:30`). The readers still have to verify every task (hashes, data identity).
- **Ours (Part 1 H):** chunks `p1o_c000`–`c004` submitted, 500 tasks RUNNING, 0 outputs yet (n=2000 fits take about 15 min). 276/397 chunks submitted.
- **Air:** not started (0 of 36 chunks).
- **Driver:** `3205078` RUNNING (since 10:10, 24 h limit, so it ends at about **Sat 12-12 10:10 CT**).
  - At the measured rate, the remaining 121 chunks (85 ours, 36 air; about 12,100 tasks, about 1,600 core-h at about 500 concurrent) are all submitted by **about 14:00 CT 12-11**, far before the limit.
  - If it still dies early: `cd RUN && sbatch --export=ALL,POLL=20 e39_refill.slurm` (it resumes from `refill/submitted.tsv`).

### URGENT 2: E43 agents and deletions
See §2 below.

### Finishing E39

**1. Completion counts.**
- 9,000 cycle ADMM SUCCESS markers and 18,000 Onizuka markers: `find <root>/tasks -name SUCCESS | wc -l`, as a Slurm job or on login only briefly.
- 12,600 `RUN/out/*.rds`.
- Error exits: `grep -l 'exit=[1-9]'` in each `logs/`.

**2. Failures.** A failed or missing fit gets ONE same-seed retry; a fit that fails again is reported as failed with n_success/n_planned; **never reseed** (HQ 12-07 rule, `engineering/E31_Engines/CYCLE_DRIVER.md`).
- **Onizuka:** `cycle_onizuka_read.R` writes `retry_indices.txt`. Submit with `sbatch --array=1-N cycle_retry.slurm RUN_DIR retry_indices.txt` (N ≤ 500) from the Onizuka root.
- **ADMM:** there is no ADMM retry file yet. Copy `cycle_retry.slurm`, replacing `worker_onizuka_cycle.R` with `worker_admm_cycle.R` and the memory/time with 2G/01:00:00, as a new committed file. The cycle `tables_read` also writes `retry_indices.txt`.
- **E39 runner:** collect the missing or errored manifest rows and submit them via a chunk file `RUN/refill/chunks/40_retry.txt`, one line `retry1|RUN|e39_batch.slurm|<comma list of rows>|<n>|e39_part1_ours.csv out` (or `e39_part2_air.csv`). If the driver already exited, submit directly with sbatch, respecting the cap.
- A killed task may leave a `worker.lock` in a cycle task folder: remove it only after the job has ended (cycle_retry.slurm header).

**3. Readers.** All run as Slurm jobs (4–8 GB, 1–2 h).
- **Cycle tables (Onizuka + ADMM, VS/S):**
  `Rscript --vanilla /scratch/fb31/BQTF/runs/E-T21-CYCLE-20261206/code/E31_Engines/cycle_tables_read.R <OUTDIR> /scratch/fb31/BQTF/runs/E-T21-CYCLE-20261206 /scratch/fb31/BQTF/runs/E-T21-CYCLE-ADMM-20261207`
  - With `E31_CFG_OVERLAY` UNSET: the reader refuses overlays and requires config sha f6684a01.
  - It writes the paper-format tables per signal and n (MSE, MAD/MCIW, coverage), `cell_summary.csv`, `per_task.csv.gz`, `failures.csv`, `retry_indices.txt` and `tables_report.txt`. The ADMM footnote reports the paper-discard rate.
  - `cycle_onizuka_read.R RUN_ROOT OUTDIR` gives the Onizuka diagnostics: ESS, w² floor share, time.
- **E39 runner reader: NOT WRITTEN YET.**
  - Write `engineering/E39_Production/e39_read.R` by adapting `engineering/E42_n4000_confirm/e42_read.R`: one row per manifest row from `RUN/out/<task>.rds`, with status, MSE/MAD/coverage/MCIW, the H diagnostics (acc, ESS, λ/ℓ_n, floor share), `y_md5`, `truth_md5`, freeze sha, `slurm_nodelist`, `cpu_model`, and `has_est`.
  - **Air:** also compute `e18_metrics(y, est, truth, signal, tau, lo, hi)` (`engineering/E18_Air_Refit/e18_common.R`), giving CL and CAA_h for h ∈ {.5, .75, 1, 1.2}.
    - The peak `signal` is NOT in the freeze. Regenerate it reader-side with `e18_air_generator(code)(seed, n)$s` and **assert that the regenerated `$y` is identical to the frozen y**; it was at all 300 seed × n checks of the freeze.
  - **Pairing check:** for VS/S, ours' `y_md5` must equal the cycle's y for the same (baseline, noise, n, seed). The freeze is the same file, sha-identical, so assert it from the freeze sha256 recorded in each result.
- **Tables to produce:**
  - interior VS and S, by n: MSE (and MAD/MCIW/coverage) for Onizuka Laplace, Onizuka HS, ADMM and ours, combining the cycle reader's `cell_summary.csv` with the E39 reader's ours rows;
  - air, by n: MSE, CL, CAA, coverage and MCIW for the 4 methods;
  - n_success/n_planned per cell; ADMM residual-failure and paper-discard counts;
  - ours' floor share and λ/ℓ_n per cell.
  - Commit them under `engineering/E39_Production/results_<jobids>/` with a README, and report to HQ.
- **Writing item:** the ADMM footnote. The grid is no longer a fixed "25-point grid": R2 extends it upward, A2 stops the extension after 2 failed points, and the footnote should give the residual-failure count. It goes to Writing with the E39 tables; do not edit `paper/`.

**4. Release NOTS** to SMC after E39 (HQ coordinates), and confirm the driver has exited.

**5. Run-record facts** (for the README):
- **Smoke** (job 3192482) reproduced E37c's VS fit and E35b/E38's air H and ADMM fits exactly.
- The air freeze at n=500 equals the sealed E-18 Table 2 archive for all 100 seeds (y bit-identical).
- The VS/S freeze is the cycle's, sha-identical in both cycle roots and /projects.
- FREEZE_SHA256SUMS = 601364e8…

## 2. E43: NOTS housekeeping (Felipe: "yes clean as much as you can safely do")

**Phase 1 (inventory), by three Sonnet 5.5 agents started from the PC at about 10:20 CT.** Their child threads die with the PC.
- **`$HOME` agent: DONE.** `engineering/E43_NOTS_Housekeeping/INVENTORY_home.md` (committed with this file).
  - `/home`: 6,868 of 10,240 MiB.
  - Quick wins (971 MiB): `~/.t3/runtime/versions/0.1.16-nightly.20261210.5992` and `.6017` (476 MiB each), `~/.cache/t3code/compile-cache`, one obsolete VS Code extension.
  - ⚠ **Confirm first which T3 runtime is live** with `ps` on the login node where T3 runs (`usage-host-id` = `loginx2`). The agent inferred `…6055`.
  - DELETE group: 810 MiB. ARCHIVE: `projects/BVS` belongs to SMC, so it is SMC's call, never ours.
  - `.vscode-server` (2.4 GiB) is a separate decision.
- **`/scratch/fb31` and `/projects` agents:** were mid-scan when NOTS ssh dropped. They were told to write `INVENTORY_scratch.md` / `INVENTORY_projects.md` with whatever they had, marking unfinished parts "NOT SCANNED". Whatever they wrote before the PC went off is committed with this file, or follows in a later commit if they finished in time.
  - Their raw scans: `/scratch/fb31/BQTF/tmp/e43/{scratch,projects}/`. Redo the missing scans from Owls as small Slurm jobs, one at a time, with fb31 at ≤ 590 tasks.
- **E43 scan outputs on NOTS** (both jobs COMPLETED; harvest from Owls; both inventories were written before these outputs could be read):
  - `/scratch/fb31/BQTF/tmp/e43/projects/` (job 3212883, 13 s): `du_d3.txt`, `agg_items.tsv`, `big_files.tsv`, `find_all.tsv` (5.5 MB), `runs_seal.txt`, `runs_stat.txt` and related files.
    - Use them to fill the NOT SCANNED parts of `INVENTORY_projects.md`.
  - `/scratch/fb31/BQTF/tmp/e43/scratch/` (job 3212884, 8 min): `du_runs_d2.txt`, `du_misc.txt`, `du_tmp_total.txt`, `loose_files.txt`.
    - ⚠ This scan descended into the excluded E39 and cycle roots (metadata only, no opens or writes: an agent slip). **Discard every row for `E39-prod-k1e3-20261211`, `E-T21-CYCLE-20261206` and `E-T21-CYCLE-ADMM-20261207`.**
- **/scratch agent:** cancelled at handover (task_cancel). Its inventory is partial: no measured sizes, repo-evidence classification only. See `INVENTORY_scratch.md`; fill it from the outputs above.
  - Owner unclear (ask HQ, who asks SMC): `/scratch/fb31/transcribe`, `/scratch/fb31/.claude-science`.
- **/projects agent: partial** (`INVENTORY_projects.md`; sizes from the 12-03 E27 snapshot; newer folders, `ops/`, `tmp/`, `.git` marked NOT SCANNED).
- Its scan job **3212883** (`bqtf-e43-proj`, 2 h limit) is in an unknown state. Check `sacct -j 3212883`; its outputs, if any, are in `/scratch/fb31/BQTF/tmp/e43/projects/`.
- **Findings:**
  - **The binding limit is the ml75 GROUP quota on /projects: about 91.4 GB of 100 GB used (8.6 GB free).** It was at 99,998 MB on 12-04. Anything ARCHIVEd from /scratch to /projects must fit in it.
  - The `ea14` 16384G* quota line is **another group's RHF allocation**: not ours, a reporting artifact, as E09 also found. Ignore it.
  - Quick win: `~/BQTF/_to_delete/` (448 MiB, the E27 staging) is now covered by Felipe's DELETE approval.
  - `archive-owls-runs-E18-20261130` (3.9 GB) may be the only copy of the Owls E18 runs: KEEP or ARCHIVE, never DELETE.

**Phase 2 (deletion): APPROVED by Felipe for DELETE-class items** (HQ 12-11), with these rules:
- **Never touch:** SMC paths (`~/SMC-BVS`, `/scratch/fb31/SMC-BVS`, `/scratch/fb31/smc_lean`, `/projects/ml75/fb31/BVS`, `~/projects/BVS`); the E39 run folder, both cycle roots (scratch and /projects) and the refill state; sealed packages (folders with `MANIFEST.sha256`) and frozen data; anything a commit, paper table or `engineering/E27_NOTS_Cleanup/RUNS_INDEX.md` references; `.ssh`, credentials, `.git`; and the live T3 runtime.
- **ARCHIVE before DELETE:** whatever must outlive the /scratch purge (about 60 days) moves to /projects with sha256 verified first.
- **When in doubt, KEEP,** and list it for Felipe.
- **Log** every removal, with size, in `engineering/E43_NOTS_Housekeeping/LOG.md`; commit it.
- Write `engineering/E43_NOTS_Housekeeping/HOUSEKEEPING.md` as the standing procedure.
- Deletions may run while E39 runs. Keep scan jobs inside the cap, and **do not delete anything under `/scratch/fb31/BQTF/tmp/` named `e39_*` or by an E39 job id while E39 runs.**
- Earlier clean-ups to build on: `engineering/E09_NOTS_Cleanup/`, `engineering/E27_NOTS_Cleanup/` (NOTS_LAYOUT, RUNS_INDEX, TO_DELETE_MANIFEST, `_to_delete` staging under `~/BQTF/_to_delete`).

## 3. Other open E-tasks

| task | state | next step |
|---|---|---|
| **E30 joint** (floored joint sampler, Joint_Sampler_Floored.R c1135ef6) | **Paused** (HQ: "ignore mixing for the joint case for the moment"). Validation A: 600/600 fits in `/scratch/fb31/BQTF/runs/E30-val-20261207/out` (κ=1e-4); only seed 1 was read (waiver). Validation B (IND) was in a PC side queue (`sidequeue.sh`, now gone with the PC); its status on NOTS is unknown: check `E30-val-20261207/state/`. Reader fixes (1)–(5) for `engineering/E30_Joint/joint_read.R` were listed but not done. | Only on HQ's word. E41 (κ=1e-3, seed 1, `engineering/E41_Joint_k1e3_seed1/results_3184420/`) is the latest joint result. |
| **E33 SPod / air** | `engineering/E33_Air_Sampler/STATUS.md`: H+P2 can run the real SPod data (n = 8,640); recommended a PC smoke then a NOTS pilot. Not started. P2's floor at n = 8,640 is the open issue (now κ-dependent). Also open: the "W2 rule" and restaging `air_read.R` from 5ecbfb3c before any read. | Only on HQ's word. Note that Felipe set κ=1e-3 for n ≤ 2000, and n=4000 was dropped (12-11). |
| **E32** sampler check | RESULT.md not written; `engineering/E32_Sampler_Check/tests/results_TH1/TH1_B_ref.rds` is untracked (a test output, left uncommitted on purpose: binary, regenerable). | Low priority. |
| E40, E41, E42 | **DONE and reported.** E42 also produced the ADMM fix now in production (R1 + R2 + A2). | none |

## 4. What the PC held that Owls needs

**Nothing essential is PC-only any more.**
- Every script is in the repo:
  - `engineering/E39_Production/*` (runner, refill driver, chunk builder, stage script, progress script, manifests);
  - `engineering/E42_n4000_confirm/*`;
  - `engineering/E31_Engines/*`.
- NOTS-side helpers live on NOTS: `~/BQTF/ops/` = `/projects/ml75/fb31/BQTF/ops` (the E-01 sealer `seal_run.sh`, the R library `ops/Rlib`). The R library for jobs is `R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library`, on NOTS only.
- **There is no private PC R library in use.** E39–E42 did no PC compute. The PC's R was only used for `parse()` checks and clerical CSV merges; R 4.6.0 on Owls does the same.
- **Windows-only habits to drop on Owls:**
  - Git Bash path quirks (`/tmp` → `C:\Users\…\Temp`; use the system `/tmp` on Owls);
  - CRLF working-tree files (the blobs are LF; stage from blobs anyway);
  - multi-line `Rscript -e` segfaulted on the PC (use script files).
- **PC scratchpad** (gone): `sidequeue.sh` (the E30 validation side queue: obsolete) and `e39_progress.sh` (now committed). Nothing else is needed.
- **Lost:** the PC's archive copy `C:\Users\felip\Documents\BQTF_Data\runs\legacy-quant-reg-20261122`, which E09 names as the only copy of the old `~/projects/Quant_Reg`, was already missing on the PC (E41 searched for it 12-10; the E43 agent confirmed 12-11). NOTS deleted that tree on 11-24. Felipe should know: the old October per-seed extreme-quantile archives are only as complete as the repo copies.

## 5. To rebuild on Owls
- New ED thread(s) (HQ creates them); this file is the briefing.
- Background watchers for E39: on Owls, use plain `ssh nots` polling or Slurm `--dependency` jobs. The PC watchers are gone.
- Nothing else: the NOTS state is self-contained (driver job, run folders, freeze, staged code).

## 6. ED (Owls) log
- **HQ (Owls) thread:** `mcp:launch:4b6c3cd2cab16cb58e98e1995665c7b025d8591f36855f1a8977a9aaa5a81a53`. ED (Owls) owns NOTS from about 11:10 CT 12-11.
- **12-11 ~11:05: URGENT 1 verified from Owls.**
  - `code/SNAPSHOT` = e2ced038; SHA256SUMS = de5e4afe…; `-c` OK; `e39_run.R` matches the blob.
  - `submitted.tsv` has 276 lines with `p2a_` = 0. Driver 3205078 started about 10:10, so it ends about 10:10 CT 12-12.
- **E43 harvest:** both scans COMPLETED. See INVENTORY_scratch.md §6 and INVENTORY_projects.md §5. Raw outputs are in `scans_20261211/`. The Quant_Reg provenance scripts are in git (`provenance_scratch_20261211/`).
  - `transcribe` (5.97 GB) and `.claude-science` (empty) are listed for HQ/SMC. Do not delete them.
- **E39 reader:** `engineering/E39_Production/e39_read.R` + `e39_read.slurm` (commit 4e664609). Staged at `RUN/reader/`, with its own SHA256SUMS from the blobs. **Never stage it into `RUN/code/`.**
  - Run it from RUN: `sbatch reader/e39_read.slurm summary_<tag> /scratch/fb31/BQTF/runs/E-T21-CYCLE-20261206/data_freeze`.
  - The air y/truth identity is checked with `identical()` on NOTS. Owls R 4.6 regenerates the air y within 4.4e-16 (1 ulp), not bitwise, so off-NOTS tests need `E39_READ_YTOL=1e-12`.
  - The reader's `retry_chunks.txt` gives refill lines for `refill/chunks/40_retry.txt`. Before a retry, move the old error rds of those rows to `out_failed/` (the runner skips any task whose rds exists).
- **E39 ENDED 12-11 (ED Owls):**
  - All 12,600 tasks are done: 9,000 ours VS/S and 3,600 AIR.
  - Final reader 3242470: all OK, 0 retry. Results are in `engineering/E39_Production/results_3242470/` (c09158c).
  - Waves: wave 1 is `results_3220550` and wave 2 (PARTIAL) is `results_3223916`.
  - NOTS: 0 fb31 tasks at 16:30 CT. HQ was told, so it can release NOTS to SMC.
  - Still open: the ADMM footnote generator change in `engineering/E31_Engines/cycle_tables_read.R:183-208`.
- **E44 done 12-11 (ED Owls):**
  - Removed R1–R18, R20 and R21; R19 was kept as a tool-fixed exception.
  - `check_single_folder.sh` gives ITEM ZERO: PASS. Details in `engineering/E44_Owls_Consolidation/REMOVAL_LOG.md` (7c56caf, 8fa2e6d).

## 2026-12-11 evening (ED)
- **E45c done:** results in results_3265072 (58eaae7).
- **E45b:** cancelled per Felipe.
- **E47 done:** results in results_3253204 (158c724). The VS joint chains mix slowly (R-hat up to 1.96 at kappa 1e-4).
- **E48 done:** growth rerun with grouped H+P2. Code in bbe6fa8, results in results_3273482 (df54e12).
  - The original growth scripts (01_PMALA_Growth.R, 02_LMS_Growth.R) are lost.
  - The published LMS likely came from that script's fallback fit, not gamlss.
  - Open for Felipe: cm vs std scale, n = G vs number of children, the LMS benchmark, whether to build the joint fit.
- **E46:** on hold (laptop, branch e46-cost-update at d9d824e).
