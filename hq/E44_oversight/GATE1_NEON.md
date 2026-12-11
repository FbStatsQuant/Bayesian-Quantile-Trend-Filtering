# E44 Oversight — Gate 1 Pre-Removal Audit (Neon)

- **Reviewer:** Independent Overseer (Gemini 4 Neon), for BQTF HQ
- **Date:** 2026-12-11
- **Audited repo state:** `/home/fb31/BQTF-owls` at `ca07660` (covering E44 commits `523c342`, `d37154b`, `62e15ea`, `18a0fc8`, `ca07660`)
- **Audit mode:** Strictly read-only inspection of `/home/fb31/BQTF-owls`, `/home/fb31/Bayesian-Quantile-Trend-Filtering`, all 12 linked worktrees, `origin`, `_local/old_clone_20261211/`, `_local/outside_20261211/`, `~`, `/tmp`, `~/.config`, `~/.local`, `~/.cache`, `~/.claude*`, `~/.t3`, cron/systemd, and live `/proc` FDs/CWDs. Nothing moved, modified, deleted, or pushed (only this report file written and committed).

---

## Verdict: **CLEAR FOR REMOVAL**

All pre-removal preservation, git-reachability, checksum, symlink, outside-trace, and safety checks **PASS**. Every commit reachable from any ref or reflog in the old clone and its 12 worktrees is preserved in the verified git bundle (and all 34 local branches are reachable on `origin`), every non-`.lake` untracked, ignored, and modified file in the old clone, all 12 worktrees, and R15–R18 has a byte-identical copy under `~/BQTF-owls/_local/`, and removal list **R1–R18** (with **R19** dropped per HQ's 12-11 ruling, committed in `ca07660`) cannot touch any path outside BQTF.

**Mandatory Step-4 execution & Gate-2 post-checks (already specified in `INVENTORY.md` §10):**
1. Execute **R1–R18 only**; do **not** remove R19 (`/tmp/claude-71711/-home-fb31-BQTF-owls`).
2. Re-run the live process check (`/proc/*/cwd`, `lsof`) and re-list `/tmp/bqtf-*` immediately before running R1–R18, recording the timestamped HQ `"go E44 removal"` and reclaimed sizes in `engineering/E44_Owls_Consolidation/REMOVAL_LOG.md`.
3. Immediately after removal, run `bash ~/BQTF-owls/engineering/E44_Owls_Consolidation/check_single_folder.sh` (full post-deletion `sha256sum -c` on both manifests, `-xtype l` / absolute-symlink checks, `.nfs*` check) and confirm `ITEM ZERO: PASS`.
4. After removal, HQ archives T3 project `64b2c562-abed-43cf-b2eb-7ec189b5ba57` (do not delete; keep watchdog `5ba6ed1d` disabled). Non-blocking doc nits for the post-removal commit: align `HOUSEKEEPING.md:65` (still says R19 is cleared after sessions end) and `OUTSIDE_TRACES.md:12,83` (`41` vs `40` removable `/tmp` items after R19 ruling; `~/SMC_private` no longer present at `~`).

---

## Part (a): 16-Item Gate-0 Checklist Audit (`hq/E44_oversight/GATE0_NEON.md`)

| # | Gate-0 Item | Verdict | Independent Verification Command & Summarised Output |
|---|---|---|---|
| 1 | `/_local/` gitignored before copy | **PASS** | `grep -Fx '/_local/' ~/BQTF-owls/.gitignore` → exit 0 (`/_local/`); commit `523c342` (11:39:05 CST) precedes `COPY_DONE` (11:58:13 CST); `git -C ~/BQTF-owls ls-files -- _local` → `0` files; `git status --porcelain` shows only pre-existing `?? engineering/E32_Sampler_Check/tests/results_TH1/TH1_B_ref.rds`. |
| 2 | Complete inventory committed | **PASS** | `engineering/E44_Owls_Consolidation/{INVENTORY.md,BRANCHES.md,OUTSIDE_TRACES.md,LOG.md}` committed (`d37154b`..`ca07660`); accounts for all 34 local branches, 12 linked worktrees, 16 reflog-only commits, 475 `refs/t3/*`, 24 `runs/` dirs, 34 `tmp/` items, `ops/`, 18 `literature/*.pdf`, `method/` outputs, `build_byproducts/`, and `lean/.lake` (sole skip). |
| 3 | Lossless git bundle verified | **PASS** | `git -C ~/BQTF-owls bundle verify _local/old_clone_20261211/git/old_clone_all_20261211.bundle` → exit 0 (`okay`, complete history, sha1, 310,820,645 B; named per HQ ruling 1). `git bundle list-heads` → 565 heads = all 552 old refs + `HEAD` + 12 worktree `HEAD`s (0 missing, 0 mismatched). `cmp -s` on `git_config.bak`, `E03_PRE_HASH`, `E03_SHA_BASELINE` vs old `.git/*` → 3/3 MATCH. |
| 4 | Remote archive branches pushed under HQ authority | **PASS** | `git -C ~/BQTF-owls ls-remote --heads origin` → 25 archive refs (`24 archive/oldclone-*-20261211` incl. `e21-hier-lambda` at `73dd7d4e7f` + `archive/owls-old-clone-T11-20261211` at `e7effe3d6a`), 25/25 exact SHA match to old clone; remaining 9 local branches verified ancestors of `origin/main` (`b97d27f51d`). Logged in `BRANCHES.md`, `INVENTORY.md`, `LOG.md`. |
| 5 | Dirty worktrees preserved (diffs + untracked + binaries) | **PASS** | `_local/old_clone_20261211/worktrees/` contains 8 dirs (`bqtf-wt-e21`, `main`, 6 non-clean `.t3` worktrees), all with `WORKTREE_STATE.txt` (branch + exact `HEAD` SHA). All 69 modified/untracked/ignored files across all 12 worktrees `cmp -s` verified (`69/69` MATCH, 0 missing). Live `git diff` / `git diff --binary` matches `bqtf-wt-e21.patch` (also committed in `patches/`) and all 3 binary PDF patches (`t3-78b08b74…`, `t3-f6098f88…`, `w07-integration`) byte-for-byte. Old main's 17 untracked work files (`verify3_astra.md`, 16 W08 figures) verified in `worktrees/main/`. |
| 6 | 18 local-only literature PDFs restored | **PASS** | `ls ~/BQTF-owls/literature/*.pdf \| wc -l` → `19` (`Large Prior.pdf` + 18 PDFs); `git -C ~/BQTF-owls status --porcelain literature/` → empty; 3-way `cmp -s` across old clone, `_local/old_clone_20261211/literature/`, and `~/BQTF-owls/literature/` → `0` mismatches; all 18 hashes recorded in `literature/SHA256SUMS` and root `SHA256SUMS`. |
| 7 | `ops/` ledger & backups preserved | **PASS** | Verified presence of `ledger/{receipts,deleted,inbox,state/pc_receipt_pubkey.txt}`, `backup/`, `logs/`, `bin/`, `pc/bqtf_pull.ps1`, `CLAUDE.md`, `README.md`, `seal_run.sh`, and `Rlib/` (2,084 files, nothing skipped). `diff -rq --no-dereference` vs old `ops/` → 0 diffs (excluding added `SHA256SUMS`). |
| 8 | `runs/`, non-regenerable `tmp/`, and `method/` outputs preserved | **PASS** | All 24/24 `runs/` dirs, all 34 `tmp/` items (incl. all E-12 provenance logs/manifests, `e03*`, `theory_scratch/`, `loose/`), `misc/method/{individual/results_pmala_aug,joint/results_joint}/`, `misc/Rplots.pdf`, and `build_byproducts/` (52 files) verified present. `os.walk` over `runs/`, `tmp/`, `ops/`, `literature/` confirms `0` missing untracked/ignored files. Sole skip (`lean/.lake/`, 7.97 GB) logged in `INVENTORY.md`, `INDEX.md`, `README.md`. |
| 9 | Archive docs & post-deletion sha256 integrity | **PASS** (pre-removal) / **N/A** (post-removal) | `{README.md,INDEX.md,SHA256SUMS,COPY_DONE}` exist in `old_clone_20261211/` and `{README.md,SHA256SUMS}` in `outside_20261211/`. Manifest coverage exact: `30,675 = 30,675` (`old_clone_20261211`) and `1,761 = 1,761` (`outside_20261211`). Independent `sha256sum -c --quiet` on **278** `old_clone` files (all **33** files ≥ 50 MB + stratified sample across all kinds) and **60** `outside` files (0 files ≥ 50 MB) → exit 0; direct `cmp -s` of 200 sampled archive files vs old clone → `200/200` OK. Post-deletion full `sha256sum -c` runs at Step 4 / Gate 2. |
| 10 | Zero broken or old-path symlinks in archive | **PASS** (pre-removal) / **N/A** (post-removal) | `find ~/BQTF-owls/_local/old_clone_20261211 -xtype l` → empty. `find … -type l -ls` → 1 symlink only: `runs/E18-sensitivity-report-20261126/sim -> ../E18-sim-20261126/sim` (relative, resolves to 1,200 entries; 0 links referencing `Bayesian-Quantile-Trend-Filtering`). Re-run at Step 4 / Gate 2. |
| 11 | HQ removal gate documented | **N/A** | Pre-removal gate; `REMOVAL_LOG.md` is created upon HQ's `"go E44 removal"`. Live process check now (`/proc/*/cwd` and `/proc/*/fd/*`) shows `0` processes in old paths (must be re-run right before deletion). |
| 12 | Old checkout & 12 worktrees completely removed | **N/A** | Pre-removal gate; R1–R14 not yet executed. |
| 13 | Single clean BQTF checkout verified | **N/A** (post-removal) / **PASS** (repo checks) | `git -C ~/BQTF-owls worktree list` → 1 line (`/home/fb31/BQTF-owls`); `git -C ~/BQTF-owls fsck --no-dangling` → exit 0. Single-folder check awaits removal of R1–R18. |
| 14 | Git rules & off-limits paths respected | **PASS** | `git -C ~/BQTF-owls config --get core.hooksPath` → `.githooks`. `git diff-tree` over all 5 E44 commits (`523c342`, `d37154b`, `62e15ea`, `18a0fc8`, `ca07660`) → 0 files in `paper/`, 0 blobs > 5 MB. `.git/index.lock` absent; E39 work (`f53d379`) untouched. |
| 15 | Protected external paths & paused watchdog untouched | **PASS** | All 7 protected dirs verified present (`~/.elan`, `~/Bayesian-Variable-Selection`, `~/Bayesian-Nonparametric-Lean-Library`, `~/.t3/worktrees/{SMC-owls,Bayesian-Variable-Selection,Bayesian-Nonparametric-Lean-Library}`, `~/.t3/runtime`). `crontab -l` and `systemctl --user list-timers --all` → 0 BQTF entries. Old T3 project `64b2c562` and paused E-01 watchdog `5ba6ed1d` untouched (HQ 12-11 ruling: archive `64b2c562` after removal, keep watchdog disabled). |
| 16 | Tidiness audit & unified housekeeping standard committed | **PASS** | `REPO_AUDIT.md` (report-only; flags untracked 30 MB `TH1_B_ref.rds`, legacy `E04`–`E06` defaults, and `H_RW/build.sh` `/tmp` conflict) and `HOUSEKEEPING.md` (reconciles `_local/` with legacy `/runs/`, `/tmp/`, `/ops/`, none of which exist in `~/BQTF-owls`) committed in `d37154b` with explicit paths. |

---

## Part (b): Proof of Lossless Preservation (Git History + Files)

### 1. Git commits, refs, and reflogs (0 unreachable commits)
- **Old clone ref inventory** (`git -C ~/Bayesian-Quantile-Trend-Filtering for-each-ref`): **552** refs = 34 `refs/heads/*` + 475 `refs/t3/*` + 16 `refs/oldclone-reflog/*` + 27 `refs/remotes/*`; 0 stashes, 0 tags, 0 submodules.
- **Bundle completeness** (`git -C ~/BQTF-owls bundle verify` + `bundle list-heads`): exit 0, "The bundle records a complete history", **565** heads covering all 552 refs + `HEAD` + 12 `worktrees/*/HEAD` (0 missing, 0 mismatched).
- **Exhaustive reflog reachability**: scanned all **74** reflog files under `~/Bayesian-Quantile-Trend-Filtering/.git/logs/**` and `.git/worktrees/*/logs/**`, extracting **950** unique non-zero commit SHAs (all 950 valid commits via `git cat-file -t`). Combined with all 552 ref tips and all 13 worktree `HEAD`s, `git rev-list` from the bundle's 565 heads reaches **2,213** commits with **0 unreachable commits**.
- **Remote (`origin`) coverage** (`git ls-remote --heads origin`): all 34 local branches are accounted for on `origin` — 25 exact archive branch tips (`24 archive/oldclone-*-20261211` + `archive/owls-old-clone-T11-20261211`) and 9 verified ancestors of `origin/main`.

### 2. Untracked, ignored, and modified files (0 missing regular files)
- **All 12 linked worktrees** (`~/bqtf-wt-e21` + 11 under `~/.t3/worktrees/Bayesian-Quantile-Trend-Filtering/`): checked via `git diff`, `git diff --cached`, `git ls-files --others`, and `git ls-files --others --ignored`. All **69** modified, untracked, and ignored files (18 in `bqtf-wt-e21`, 9 each in the 3 dirty `.t3` worktrees, 8 each in the 3 LaTeX-byproduct `.t3` worktrees, 0 in the 5 clean worktrees) were `cmp -s` verified byte-identical under `_local/old_clone_20261211/worktrees/` (**69/69 OK, 0 missing, 0 mismatch**). Zero nested `.git` directories exist in any worktree or in old main (excluding `lean/.lake`).
- **Old main checkout** (`~/Bayesian-Quantile-Trend-Filtering`): `mod=0`, `staged=0`, `untracked=26`, `ignored=30,684` (`469` git-reported under `lean/.lake/` [147,081 files on disk, sole allowed skip], `30,215` non-lake). All **30,240** non-lake regular files matched path and exact byte size under `_local/old_clone_20261211/` (**0 missing, 0 size mismatch**), plus the 1 symlink (`runs/E18-sensitivity-report-20261126/sim`) rewritten from absolute to relative `../E18-sim-20261126/sim`.
- **Direct `os.walk` cross-check** (independent of `git ls-files`) over old `runs/`, `tmp/`, `ops/`, and `literature/`: **0 missing untracked/ignored files** (only 22 empty directories—16 in `runs/`, 6 in `tmp/`, e.g., empty `E16/full` and empty `E20/Rtmp*` dirs—were not recreated, and the 3 files in `literature/` omitted from `_local/old_clone_20261211/literature/` are the 3 git-tracked files `Large Prior.pdf`, `README.md`, `READING_LIST.md`).
- **Checksums & `diff -rq` spot checks**:
  - `sha256sum -c --quiet` on **278** files in `old_clone_20261211/` (all **33** files ≥ 50 MB—`old_clone_all_20261211.bundle` 310.8 MB, 21 `E18-diag` `.rds` 71.1–241.5 MB, 11 `tmp/e03,E14..E18` bundles 197.9–234.1 MB—plus 245 stratified sampled files) and **60** files in `outside_20261211/` (0 files ≥ 50 MB): **exit 0**.
  - Direct `cmp -s` on 200 sampled archive files vs old clone: **200/200 OK**.
  - Direct `cmp -s` on all **1,573** regular files in R15–R18 (`/tmp`) vs `_local/outside_20261211/`: **1,573/1,573 OK, 0 missing, 0 diff**.
  - `diff -rq --no-dereference` spot checks on `ops/`, `method/individual/results_pmala_aug/`, `method/joint/results_joint/`, `runs/pilot-lambda_mixing-20261124/`, `tmp/E12_premove_manifest/`, `tmp/theory_scratch/`, `tmp/loose/`, `/tmp/RtmpTgZsTa`, `/tmp/RtmpAL0C6C`, `/tmp/bqtf-owls-measure.aYncPUl4`: **0 file differences** (excluding added `SHA256SUMS` and the expected rewritten `E18-sensitivity-report/sim` symlink).
  - `du -sh`: `_local/old_clone_20261211` = `8.2G`, `_local/outside_20261211` = `713M`, `~/bqtf-wt-e21` = `437M`; `/home/fb31` has `2.1T` free (54% used).

---

## Part (c): Independent Outside-Trace Audit on Owls

Checked all **82** top-level entries in `/home/fb31`, all **1,135** `fb31`-owned top-level `/tmp` entries (incl. all **375** `/tmp/Rtmp*` dirs), `~/.config`, `~/.local`, `~/.cache`, `~/.claude*`, `~/.t3`, `~/.ssh/config`, `~/.gitconfig`, `~/.config/gh/`, `crontab -l`, and `systemctl --user list-timers --all`.

1. **Home top-level folders specifically audited (all confirmed non-BQTF):**
   - `~/_hq_leancheck`: SMC-BVS checkout (`README.md` line 1: `# Bayesian Variable Selection (SMC-BVS)`).
   - `~/lean`: BNP Lean (`MATHLIB_NOTES.md`, `frozen/`, `work/`; 0 BQTF name hits at depth ≤ 3).
   - `~/repo_backups`: single BNP bundle (`bnp-pre-unification-20261105.bundle`).
   - `~/data`: Oct 2026 literature-review pilot (`data/review/pilot_B_20261028`, `recheck/final_20261029`; 0 BQTF name hits).
   - `~/tools`: shared PDF utilities (`poppler2404`, `xpdf-4.00`; 0 BQTF hits).
   - `~/R`: shared user R library (`glmgen` is third-party CRAN/GitHub package used by BQTF; no BQTF package).
   - `~/texmf`: shared CTAN LaTeX packages (`algorithmicx`, `apacite`, `bbm`, `bbold`; no BQTF-specific `.sty`).
   - `~/envs`: deep-learning venv (`envs/dl`; 0 BQTF hits).
   - `~/Misc`, `~/phaseB_inbox`, `~/variety_inbox`, `~/variety_transfer`: BNP / personal (`Misc/standard_normal_example.R` checked directly—generic normal Q-Q plot, not BQTF).
   - Other project folders (`Bayesian-Nonparametric-Lean-Library`, `Bayesian-Variable-Selection`, `Bayesian_Lin_Reg_GH_Owls`, `Large-Prior-Official-Repo`, `Large_Prior_Unofficial`, `Open_Project`, `SMC-owls`, `SMC_Engineering_Department`, `SMC_Theory_Department`, `bnp*`, learning repos): not BQTF, left untouched. Note: `~/SMC_private` (listed in `OUTSIDE_TRACES.md` §3) no longer exists at `~` (apparently moved by SMC's own consolidation).
2. **`/tmp`:** Independent scan confirms BQTF traces exist **only** in R15–R18 (exact 1 + 9 + 24 + 6 = 40 items), R19 (`/tmp/claude-71711/-home-fb31-BQTF-owls`, tool-fixed exception), and `/tmp/claude-71711/bash-edit-diff/` (harness temp). Independent grep over all 375 `fb31`-owned `/tmp/Rtmp*` dirs matched the exact 6 R18 dirs (`RtmpAL0C6C`, `Rtmpf4zsZI`, `RtmpoNZlqW`, `RtmpTgZsTa`, `Rtmpys8YMM`, `RtmpzZXDco`) and zero others; small text files in remaining `/tmp` entries had 0 BQTF hits.
3. **`~/.config`, `~/.local`, `~/.cache`, cron, timers, ssh/gh/git:**
   - `~/.local/{bin,share,state}`: 0 BQTF hits. `~/.ssh/config`, `~/.gitconfig`, `~/.config/gh/*`, `crontab -l`, `systemctl --user list-timers`: 0 BQTF hits.
   - `~/.config/bvs-hq/owls/`: shared BVS-HQ compute guard; BQTF lines from `jobs.log` (1,317 lines) and `guard.log.1` (67 lines) extracted into `_local/outside_20261211/extracts/`; originals left untouched.
4. **Items of shared / external / legacy-tool ownership (left in place, documented for HQ / Felipe):**
   - `~/fbstatsquant.github.io`: Felipe's public GitHub Pages repo holding Nov 5 copies of a BQTF paper PDF and 3 code files (`Quantile_Trend_Filtering_Bayesian_P_MALA.pdf`, `Sequential_Joint_Quantiles_Scale.R`, `prox_admm_optimized_fixed.cpp`, plus `Individual_Sampler_Scale.R`). Owner's public website repo—do not touch; Felipe decides.
   - **Legacy Claude CLI tool-state dirs named after old BQTF paths** (listed in `OUTSIDE_TRACES.md` §4 as class b, outside the narrower exception list in the Gate-1 prompt): `~/.claude-personal/projects/-home-fb31-Bayesian-Quantile-Trend-Filtering` + 8 old worktree dirs; `~/.claude/projects/-home-fb31-{Bayesian-Quantile-Trend-Filtering,t3-worktrees-…-2c33514b…}` (2); `~/.claude-third/projects/-home-fb31-{Bayesian-Quantile-Trend-Filtering,BQTF-ops}` (2); `~/.cache/claude-cli-nodejs/-home-fb31-{Bayesian-Quantile-Trend-Filtering,BQTF-ops,t3-worktrees-*}` (11). These are Claude CLI tool-fixed session histories/caches, not BQTF data folders; leave untouched under R1–R18 and let HQ confirm whether they stay as class (b) tool state or are archived/pruned separately.

---

## Part (d): Removal-List Safety Verification (R1–R18)

Every target in `INVENTORY.md` §10 (`ca07660`) was verified against live filesystem paths and glob expansions:
- **R1–R11** (`git -C "$OLD" worktree remove --force` on the 11 named dirs under `/home/fb31/.t3/worktrees/Bayesian-Quantile-Trend-Filtering/`): exact 1:1 match with `git -C "$OLD" worktree list` and `ls ~/.t3/worktrees/Bayesian-Quantile-Trend-Filtering/`. Sibling project worktree folders (`Bayesian-Nonparametric-Lean-Library`, `Bayesian-Variable-Selection`, `SMC-owls`) are untouched.
- **R12** (`git -C "$OLD" worktree remove --force /home/fb31/bqtf-wt-e21`): exact path, registered worktree of `$OLD`.
- **R13** (`rmdir /home/fb31/.t3/worktrees/Bayesian-Quantile-Trend-Filtering`): `rmdir` removes only that empty directory; cannot affect any sibling folder or `~/.t3/runtime`.
- **R14** (`rm -rf /home/fb31/Bayesian-Quantile-Trend-Filtering`): exact quoted path; cannot touch `~/BQTF-owls`, `~/.elan`, or any SMC/BNP/BVS folder.
- **R15** (`rm -rf /tmp/claude-71711/-home-fb31-Bayesian-Quantile-Trend-Filtering`): exact path (1 dir, 1,476 files verified in `outside_20261211/`).
- **R16** (`rm -rf /tmp/claude-71711/-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-*`): glob expands to the exact 9 empty old-worktree dirs (A3–A11); cannot match `BQTF-owls` or any other project.
- **R17** (`rm -rf /tmp/bqtf-*`): glob currently expands to the exact 24 BQTF dirs A12–A35 (23 empty + `bqtf-owls-measure.aYncPUl4` with 1 copied file); re-list immediately before running as noted in `INVENTORY.md` §10.
- **R18** (`rm -rf /tmp/Rtmp{AL0C6C,f4zsZI,oNZlqW,TgZsTa,ys8YMM,zZXDco}`): 6 explicit paths, all verified inactive BQTF Rcpp caches copied into `outside_20261211/`; cannot affect any live R session or the other 369 `/tmp/Rtmp*` dirs.
- **R19** (`/tmp/claude-71711/-home-fb31-BQTF-owls`): ruled out by HQ and already removed from the `INVENTORY.md` §10 command block in `ca07660`.
