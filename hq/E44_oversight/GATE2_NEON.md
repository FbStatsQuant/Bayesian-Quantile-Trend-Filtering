# E44 Oversight — Gate 2 Post-Removal Audit (Neon)

- **Reviewer:** Independent Overseer (Gemini 4 Neon), for BQTF HQ
- **Date:** 2026-12-11
- **Audited repo state:** `/home/fb31/BQTF-owls` at `8fa2e6d` (covering all E44 commits `523c342`, `d37154b`, `62e15ea`, `18a0fc8`, `ca07660`, `7c56caf`, `8fa2e6d`)
- **Audit mode:** Strictly read-only post-removal verification of `/home/fb31/BQTF-owls`, `origin`, all three `_local/` archives (`old_clone_20261211`, `outside_20261211`, `claude_state_oldpaths_20261211`), `~`, `~/.claude*`, `~/.cache`, `~/.config`, `~/.local`, `~/.t3`, `/tmp`, `/var/tmp`, cron/timers, and live `/proc`. Nothing moved, modified, deleted, or pushed (only this report file written and committed).

---

## Verdict: **E44 COMPLETE**

Rule P18 (*"there cannot be more than 1 bqtf folder when done"*) is satisfied: `/home/fb31/BQTF-owls` is the **sole BQTF folder on Owls**, `check_single_folder.sh` exits `0` (`ITEM ZERO: PASS`), all **16/16** Gate-0 checklist items **PASS**, every archive manifest passes full post-removal `sha256sum -c` (32,917 verified files across the three archives), the lossless git bundle verifies cleanly, all 24 `archive/oldclone-*` branches (+ `archive/owls-old-clone-T11-20261211`) are live on `origin`, and `~/BQTF-owls` is healthy (`git worktree list` = 1, `git fsck --no-dangling` = clean, `_local/` ignored and untracked).

---

## Part (a): Full 16-Item Gate-0 Checklist Re-Verification (`hq/E44_oversight/GATE0_NEON.md`)

| # | Gate-0 Item | Verdict | Post-Removal Independent Verification & Evidence |
|---|---|---|---|
| 1 | `/_local/` gitignored before copy | **PASS** | `grep -Fx '/_local/' ~/BQTF-owls/.gitignore` → `/_local/` (line 56, commit `523c342` before copy); `git check-ignore -v _local/` confirms rule; `git ls-files -- _local` → `0`; `git status --porcelain` shows only pre-existing `?? engineering/E32_Sampler_Check/tests/results_TH1/TH1_B_ref.rds`. |
| 2 | Complete inventory committed | **PASS** | `engineering/E44_Owls_Consolidation/{INVENTORY.md,BRANCHES.md,OUTSIDE_TRACES.md,LOG.md,REMOVAL_LOG.md}` committed (`d37154b`..`8fa2e6d`), accounting for all 34 branches (24 unpushed + old `main`), 12 worktrees, 16 reflog-only commits, 475 `refs/t3/*`, `runs/`, `tmp/`, `ops/`, `literature/`, `method/`, `build_byproducts/`, `lean/.lake` (sole skip), and R1–R21. |
| 3 | Lossless git bundle verified | **PASS** | `git -C ~/BQTF-owls bundle verify _local/old_clone_20261211/git/old_clone_all_20261211.bundle` → exit `0` (`is okay`, complete history, sha1); `bundle list-heads` → `565` heads (34 local branches, 16 `refs/oldclone-reflog/*`, 475 `refs/t3/*`, 27 remotes, `HEAD`, 12 worktree `HEAD`s). `git_config.bak` (2,401 B), `E03_PRE_HASH` (41 B), `E03_SHA_BASELINE` (239 B) verified present beside it. |
| 4 | Remote archive branches on `origin` under HQ authority | **PASS** | `git -C ~/BQTF-owls ls-remote --heads origin 'archive/*'` → **24** `archive/oldclone-*-20261211` branches (incl. `archive/oldclone-e21-hier-lambda-20261211` at `73dd7d4e7f`) + `archive/owls-old-clone-T11-20261211` at `e7effe3d6a` (25 total, exact tip match to `BRANCHES.md` and bundle). |
| 5 | Dirty worktrees preserved (diffs + untracked + binaries) | **PASS** | `_local/old_clone_20261211/worktrees/` holds all 8 non-clean dirs (`bqtf-wt-e21`, `main`, 6 `.t3` worktrees), `bqtf-wt-e21.patch` (also committed in `patches/`), `ED_patches_SHA256SUMS.txt`, `WORKTREE_STATE.txt`, and `SHA256SUMS`; verified intact by full root `sha256sum -c`. |
| 6 | 18 local-only literature PDFs restored | **PASS** | `ls -1 ~/BQTF-owls/literature/*.pdf \| wc -l` → `19` (`Large Prior.pdf` + 18 third-party PDFs); `git -C ~/BQTF-owls status --porcelain literature/` → empty; archive copies in `_local/old_clone_20261211/literature/` verified by full `sha256sum -c`. |
| 7 | `ops/` ledger & backups preserved | **PASS** | `_local/old_clone_20261211/ops/` verified present with `ledger/{receipts,deleted,inbox,state/pc_receipt_pubkey.txt}`, `backup/`, `logs/`, `bin/`, `pc/bqtf_pull.ps1`, `CLAUDE.md`, `README.md`, `seal_run.sh`, and `Rlib/` (2,084 files, nothing skipped); verified by full `sha256sum -c`. |
| 8 | `runs/`, non-regenerable `tmp/`, and `method/` outputs preserved | **PASS** | Verified under `_local/old_clone_20261211/`: all 24 `runs/` dirs, all 25 top-level `tmp/` entries (1,041 files incl. all E-12 provenance manifests/logs, `e03*`, `theory_scratch/`, `loose/`), and `misc/method/{individual/results_pmala_aug,joint/results_joint}/` (3 + 8 files); sole skip (`lean/.lake`) logged in `INVENTORY.md` and `INDEX.md`. |
| 9 | Archive docs & post-deletion sha256 integrity *(post-removal re-check)* | **PASS** | Docs present in all three archives (`old_clone_20261211/{README.md,INDEX.md,SHA256SUMS,COPY_DONE}`, `outside_20261211/{README.md,SHA256SUMS}`, `claude_state_oldpaths_20261211/{README.md,SHA256SUMS}`). Independent full post-removal `sha256sum -c --quiet` exits `0` on all three manifests (details in Part (c)). |
| 10 | Zero broken or old-path symlinks in archive *(post-removal re-check)* | **PASS** | `find _local/old_clone_20261211 -xtype l` → `0` broken links; `find _local/old_clone_20261211 -type l -ls` shows exactly 1 symlink: `runs/E18-sensitivity-report-20261126/sim -> ../E18-sim-20261126/sim` (relative, resolves to 1,200 entries; 0 old-path refs). `find _local/claude_state_oldpaths_20261211 -type l` → `0`. |
| 11 | HQ removal gate documented *(post-removal)* | **PASS** | `engineering/E44_Owls_Consolidation/REMOVAL_LOG.md` (commits `7c56caf`, `8fa2e6d`) records HQ `"go E44 removal: R1–R18 only, never R19"` + R20 + R21 rulings after Gate 1 (`4269287`), pre-removal 12:56 CT `/proc/*/cwd` and `/proc/*/fd` checks (none), `/tmp/bqtf-*` re-list (24 dirs), and pre-removal `sha256sum -c` (rc `0`). Raw log at `_local/tmp/e44_ed/removal/removal_run.log`. Live post-removal `/proc` check confirms 0 processes/FDs in old paths. |
| 12 | Old checkout & all 12 worktrees completely removed *(post-removal)* | **PASS** | `[ ! -e ~/Bayesian-Quantile-Trend-Filtering ] && [ ! -e ~/bqtf-wt-e21 ] && [ ! -e ~/.t3/worktrees/Bayesian-Quantile-Trend-Filtering ]` exits `0`; R15–R18, R20 (12 project + 10 cache dirs), and R21 (2 `BQTF-ops` dirs) all absent; every removed path and pre-removal byte size logged in `REMOVAL_LOG.md`; 0 `.nfs*` residue in `~` or `~/.t3/worktrees` (2.1 TB free, 53% used on `/home/fb31`). |
| 13 | Single clean BQTF checkout verified *(post-removal re-check)* | **PASS** | `ls -1a ~ \| grep -iE 'bqtf\|quantile[-_ ]trend\|bayesian-quantile'` returns **only** `BQTF-owls`; `git -C ~/BQTF-owls worktree list` prints 1 line (`/home/fb31/BQTF-owls  8fa2e6d [main]`); `git -C ~/BQTF-owls fsck --no-dangling` exits `0` (14,069 objects). |
| 14 | Git rules & off-limits paths respected | **PASS** | `core.hooksPath` = `.githooks`. `git diff-tree` across all 7 E44 commits (`523c342`, `d37154b`, `62e15ea`, `18a0fc8`, `ca07660`, `7c56caf`, `8fa2e6d`): 0 files in `paper/`, 0 blobs > 5 MB. `.git/index.lock` absent; E39 work (`f53d379`, `6f23c71`) untouched. *(See Part (d) note on 10 pre-existing Nov 22–26 tracked files > 5 MB already logged in `REPO_AUDIT.md` §4.1.)* |
| 15 | Protected external paths & paused watchdog untouched | **PASS** | Present and intact: `~/.elan`, `~/Bayesian-Nonparametric-Lean-Library`, `~/.t3/worktrees/SMC-owls`, `~/.t3/worktrees/Bayesian-Nonparametric-Lean-Library`, `~/.t3/runtime`. `crontab -l` and `systemctl --user list-timers --all` unchanged (0 BQTF entries). Old T3 project `64b2c562` archived (metadata only; watchdog `5ba6ed1d` stays disabled). *(Note: `~/Bayesian-Variable-Selection` and `~/.t3/worktrees/Bayesian-Variable-Selection`—along with `~/SMC_Engineering_Department`, `~/SMC_Theory_Department`, `~/_hq_leancheck`, `~/SMC_private`—are no longer present at `~` due to SMC's own P18 single-folder consolidation into `~/SMC-owls`; `_local/tmp/e44_ed/removal/removal_run.log` confirms E44 touched only R1–R18, R20, R21.)* |
| 16 | Tidiness audit & unified housekeeping standard committed | **PASS** | `engineering/E44_Owls_Consolidation/REPO_AUDIT.md` (33,920 B; flags untracked `TH1_B_ref.rds`, legacy `E04`–`E06` paths, and pre-existing > 5 MB files) and `HOUSEKEEPING.md` (4,699 B; reconciles `_local/` with legacy `/runs/`, `/tmp/`, `/ops/`) exist and are committed in `d37154b`. |

---

## Part (b): Independent Single-Folder & Outside-Trace Audit

1. **Script run (`bash engineering/E44_Owls_Consolidation/check_single_folder.sh`):** Exited `0` — **`ITEM ZERO: PASS (~/BQTF-owls is the only BQTF folder)`**, 0 FAIL, 0 WARN.
2. **Independent search (`find` / `ls` / `grep -iE 'bqtf|quantile[-_ ]trend|bayesian-quantile'`):**
   - **Home top level (`ls -1a ~`):** Only `BQTF-owls` matches. Zero other BQTF folders, symlinks, or dotfiles in `~`. Home dotfiles (`~/.bashrc`, `~/.bash_profile`, `~/.profile`, `~/.bash_history`, `~/.claude.json`, `~/.ssh/config`, `~/.gitconfig`, `~/.config/gh/*`): **0 hits**.
   - **`~/.claude*` (all depths):** Only `/home/fb31/.claude-personal/projects/-home-fb31-BQTF-owls` *(allowed exception)*. Zero hits in `~/.claude`, `~/.claude-third`, or any other subdir of `~/.claude-personal`. All 13 old-path `projects/` dirs (R20 + R21) are gone.
   - **`~/.cache`:** Only `/home/fb31/.cache/claude-cli-nodejs/-home-fb31-BQTF-owls` *(live Claude CLI MCP/error log cache for the active `~/BQTF-owls` workspace; recreated automatically by running Claude sessions and permitted by `check_single_folder.sh` Evidence 2b and `REMOVAL_LOG.md`, though not explicitly listed in the prompt's narrower exception list—reported transparently as live tool state)*. All 11 old-path cache dirs (R20 + R21) are gone; 0 other hits.
   - **`~/.config`:** 0 filename hits. Content grep matched only `~/.config/bvs-hq/owls/{jobs.log,guard.log.1,POLICY.md,POLICY.md.bak_20261207_0726}` *(shared BVS-HQ/SMC compute guard; class (c), non-BQTF owner; BQTF log lines already extracted to `_local/outside_20261211/extracts/`, originals properly left untouched)*.
   - **`~/.local`:** **0 hits**.
   - **`~/.t3` (excluding internal sqlite/state `state-persist`, `userdata`, `caches`):** `~/.t3/worktrees/` holds only `Bayesian-Nonparametric-Lean-Library` and `SMC-owls` (0 BQTF). Zero filename hits across remaining `~/.t3` dirs. Content grep of `~/.t3/ssh-launch` & `~/.t3/runtime` hit only `~/.t3/ssh-launch/f046e70c2976574a/server.log` *(allowed T3 internal state)*.
   - **`/tmp`:** Name scan across all depths (owner `fb31`) matched **only** `/tmp/claude-71711/-home-fb31-BQTF-owls` *(R19, allowed tool-fixed exception)*. Zero `/tmp/bqtf*` or old-clone/worktree `/tmp/claude-71711/*` entries remain. Content grep across all **367** remaining `fb31`-owned `/tmp/Rtmp*` dirs: **0 hits** (all 6 R18 dirs gone). Content grep of remaining small `/tmp` files (depth ≤ 3): **0 hits**.
   - **`/var/tmp`:** **0 hits** (only `dnf-fb31-*` and `bnplib_wave2_slots`).
   - **Class (c) external owner-held item (already documented for Felipe in `OUTSIDE_TRACES.md` §3):** `~/fbstatsquant.github.io` (Felipe's public GitHub Pages repo holding Nov 5 copies of `Quantile_Trend_Filtering_Bayesian_P_MALA.pdf`, `Sequential_Joint_Quantiles_Scale.R`, `prox_admm_optimized_fixed.cpp`, `Individual_Sampler_Scale.R` — not a BQTF working folder; left untouched for Felipe).

---

## Part (c): Archive Integrity Verification (Post-Removal)

- **Git bundle:** `git -C ~/BQTF-owls bundle verify _local/old_clone_20261211/git/old_clone_all_20261211.bundle` → **exit 0** (`The bundle records a complete history`, `sha1`, `565` heads covering all 34 branches, 16 `refs/oldclone-reflog/*`, 475 `refs/t3/*`, 27 remotes, `HEAD`, 12 worktree `HEAD`s).
- **Full `sha256sum -c` + disk-coverage verification:**
  - `_local/old_clone_20261211/SHA256SUMS`: **exit 0** — **30,675 / 30,675** regular files verified, `0` missing, `0` extra (`comm -3` empty).
  - `_local/outside_20261211/SHA256SUMS`: **exit 0** — **1,761 / 1,761** regular files verified, `0` missing, `0` extra (`comm -3` empty; 47 preserved tool symlinks unhashed as documented).
  - `_local/claude_state_oldpaths_20261211/SHA256SUMS`: **exit 0** — **481 / 481** files verified across all 13 copied dirs (12 R20 + 1 R21 `.claude-third/projects/-home-fb31-BQTF-ops`); the 1 additional regular file on disk is `README.md`, explicitly documented as excluded from `SHA256SUMS`.
- **Origin archive branches:** `git -C ~/BQTF-owls ls-remote --heads origin 'archive/oldclone-*'` returns all **24** `archive/oldclone-*-20261211` refs (plus `archive/owls-old-clone-T11-20261211` = 25 total), matching the bundle tips.
- **Relative E18 sim symlink:** `_local/old_clone_20261211/runs/E18-sensitivity-report-20261126/sim -> ../E18-sim-20261126/sim` resolves (`readlink -f`) to `/home/fb31/BQTF-owls/_local/old_clone_20261211/runs/E18-sim-20261126/sim` and lists **1,200** entries. Zero broken symlinks (`-xtype l`) and zero absolute symlinks remain in `old_clone_20261211/` or `claude_state_oldpaths_20261211/`.

---

## Part (d): Repository Health of `/home/fb31/BQTF-owls`

- **Worktrees:** `git worktree list` prints exactly **1** entry: `/home/fb31/BQTF-owls  8fa2e6d [main]`.
- **`_local/` status:** Gitignored at `.gitignore:56` (`/_local/`), `git ls-files -- _local` = `0`, zero `_local/` entries in `git status --porcelain`.
- **Tracked files > 5 MB:** E44 introduced **0** files > 5 MB across all 7 E44 commits (`523c342..8fa2e6d`), and `.githooks/pre-commit` is active (`core.hooksPath = .githooks`). Note for transparency: `git ls-tree -r -l HEAD` still contains **10 pre-existing legacy tracked files > 5 MB** committed 2026-11-22..26 (7 `applications/Air Quality/S08_2018-06-*.csv` ~19.9–20.1 MB each, 2 `archive/munich_rent/code/Others/results*/all_quantile_fits.rds` 12.5 MB and 24.1 MB, and 1 `experiments/joint_upper_levels/.../history.jsonl` 10.8 MB); these are pre-E44 historical files already flagged in `REPO_AUDIT.md` §4.1 and handled at public-repo build time (`engineering/H_RW/remove-paths.txt`, Owner Rule §8 item 3), not introduced by E44.
- **Object integrity:** `git fsck --no-dangling` exits `0` cleanly (14,069 objects checked).

---

### Non-Blocking Documentation Nits Observed (Informational Only)
1. `REMOVAL_LOG.md:84` sums R1–R18 + R20 (`22,636,003,418 B`) without adding R21 (`564,594 B`, true total `22,636,568,012 B`).
2. `INVENTORY.md:21,78` refers to `34 tmp/ items` (actually 25 top-level `tmp/` entries + 9 `ops/` entries = 34 rows in `INDEX.md`; file count `1,041` is exact).
3. `HOUSEKEEPING.md:65` still says R19 is cleared after sessions end, whereas HQ's 12-11 ruling keeps R19 as a tool-fixed exception (properly documented in `OUTSIDE_TRACES.md` and `INVENTORY.md`).
