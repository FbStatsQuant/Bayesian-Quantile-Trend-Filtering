# E44 — Inventory of the old Owls clone and the consolidation into `~/BQTF-owls`

- **Date:** 2026-12-11. **Author:** E44 lead (Opus 5.5), for ED. Children: 2 Sonnet workers (repo audit, outside traces), 1 Haiku helper (branches); every output checked by the lead.
- **Goal (Felipe 12-11, P18):** one BQTF folder on Owls, `~/BQTF-owls`, "perfectly well organized". E44 does not close until it is the only one.
- **Old clone:** `~/Bayesian-Quantile-Trend-Filtering` (17 G; HEAD `e7effe3` on `main`), 12 linked worktrees.
- **Preserved copy:** `~/BQTF-owls/_local/old_clone_20261211/` (8.2 G, 30,675 files incl. manifests and docs; see its `README.md` and `INDEX.md`).
- **Removal:** not done. It waits for HQ's "go E44 removal". The exact list is section 10.

## 1. Acceptance checklist (Gate 0, Neon, `hq/E44_oversight/GATE0_NEON.md`)

| # | Gate-0 item | Status | Evidence |
|---|---|---|---|
| 0 | Item zero: `~/BQTF-owls` is the only BQTF folder | PENDING removal gate | `check_single_folder.sh` (read-only) runs after the go; section 10 and `OUTSIDE_TRACES.md` list every path to remove |
| 1 | `/_local/` gitignored before copy | PASS | `.gitignore` line `/_local/` (commit 523c342, before the copy); `git status --porcelain` shows no `_local/` entry |
| 2 | Complete inventory committed | PASS | this file: 34 branches (§2), 12 worktrees (§3), 16 reflog-only commits (§2), 475 `refs/t3/*` (§2), `runs/` `tmp/` `ops/` `literature/` `method/` `lean/.lake` (§4–§6) |
| 3 | Lossless git bundle verified | PASS | `_local/old_clone_20261211/git/old_clone_all_20261211.bundle` (name per HQ ruling 1, not Neon's `old_clone_20261211.bundle`); `git bundle verify` OK; 565 heads = 552 refs + `HEAD` + 12 worktree HEADs; test mirror clone has 552 refs, identical to the source; `git_config.bak`, `E03_PRE_HASH`, `E03_SHA_BASELINE` beside it |
| 4 | Archive branches on origin under HQ authority | PASS (by ED) | 24 `archive/oldclone-*-20261211` + `archive/owls-old-clone-T11-20261211`; `BRANCHES.md` (25/25 tips re-checked against `git ls-remote origin`) |
| 5 | Dirty worktrees preserved (files in full + patches) | PASS | `_local/old_clone_20261211/worktrees/<name>/`: 3 `paper/main.pdf` in full + binary patches; `bqtf-wt-e21` FIT_DESIGN.md + patch + 17 untracked files; old main's 17 untracked files in `worktrees/main/`; `WORKTREE_STATE.txt` records branch + HEAD; 69 copied files byte-identical (`cmp`) |
| 6 | 18 literature PDFs restored | PASS | `ls ~/BQTF-owls/literature/*.pdf` = 19; `git status literature/` empty; sha256 18/18 = source; no name clashes, so no `.oldclone` pairs |
| 7 | `ops/` ledger and backups preserved | PASS | `_local/old_clone_20261211/ops/` (2,084 files, incl. `Rlib/`; nothing skipped) |
| 8 | `runs/`, `tmp/`, `method/` outputs preserved | PASS | all 24 runs (27,016 files + 1 symlink), all 34 `tmp/` items (1,041 files), `misc/method/*` (11 files); nothing skipped but `lean/.lake` |
| 9 | Archive docs + sha256 after deletion | PASS now; re-run after removal | `README.md`, `INDEX.md`, `SHA256SUMS` in `_local/old_clone_20261211/`; `sha256sum -c` exit 0 (§7) |
| 10 | No broken or old-path symlinks | PASS now; re-run after removal | `find _local/old_clone_20261211 -xtype l` empty; the one symlink is relative (§6) |
| 11 | HQ removal gate documented | PENDING | `REMOVAL_LOG.md` to be written at the go |
| 12 | Old checkout and 12 worktrees removed | PENDING | §10 list |
| 13 | Single clean checkout | PENDING (partly PASS) | `git -C ~/BQTF-owls worktree list` = 1 line today |
| 14 | Git rules respected | PASS | `core.hooksPath=.githooks`; E44 commits touch only `engineering/E44_Owls_Consolidation/`; no blob > 5 MB; `index.lock` untouched; E39 files untouched |
| 15 | Protected paths and paused watchdog untouched | PASS | `.elan`, BVS, BNP, SMC worktrees, `~/.t3/runtime` untouched; crontab not read for write; watchdog `5ba6ed1d` still `enabled: false` (checked 12-11) |
| 16 | Tidiness audit + housekeeping committed | PASS | `REPO_AUDIT.md` (flags `TH1_B_ref.rds` and E04–E06 old-clone defaults), `HOUSEKEEPING.md` (reconciles `_local/` with `/runs/ /tmp/ /ops/`) |

## 2. Git: branches, refs, stashes

- **Local branches:** 34. 24 had commits not on origin → pushed by ED as `archive/oldclone-<branch>-20261211`. Old `main` (34 commits ahead) → `archive/owls-old-clone-T11-20261211` (`e7effe3`). The other 9 are already on origin main. Full table: `BRANCHES.md`.
- **`refs/t3/*` checkpoints:** 475. In the bundle; not pushed.
- **Reflog-only commits:** 16 (reachable from no ref). E44 pinned them as `refs/oldclone-reflog/01`…`16` in the old clone (refs only; nothing else changed there). In the bundle. List: `_local/old_clone_20261211/git/reflog_pins.tsv`.
- **Stashes:** 0. **Tags:** 0. **Notes, replace refs, submodules:** 0.
- **Total refs in the old clone after pinning:** 552 (34 heads + 475 t3 + 16 reflog pins + 27 remotes).
- **Bundle:** `old_clone_all_20261211.bundle`, 310,820,645 B, sha256 `e16c2573871d91a3f5b31906af5b9945d0dde768ad864836fdabbcf0f948194f`, object format sha1.
- **`.git` metadata without objects:** `git/dotgit_meta/` (327 files, 6.7 M: config, reflogs, packed-refs, worktree admin, `t3-checkpoint-indexes/`).

## 3. Worktrees (12 linked)

| Worktree path | Branch | HEAD | State | Size | Preserved in `_local/old_clone_20261211/worktrees/` |
|---|---|---|---|---|---|
| `~/.t3/worktrees/Bayesian-Quantile-Trend-Filtering/t3-2c33514b-20126978170fcaf4` | t3/e01-watchdog-alert | 72f8d05 | clean | 346M | — (nothing to copy) |
| `…/t3-2c836f33-b16c041b33b9c68c` | t3/rewrite-air-quality-application | d0676fd | 8 ignored LaTeX files | 346M | `t3-2c836f33…/` |
| `…/t3-2fb7a876-f88e88f7d6310cd5` | t3/w08-independent-recheck | f169457 | clean | 339M | — |
| `…/t3-358c100d-f93a06a259855aa7` | t3/paper-appendix-reaudit | 33064bc | 8 ignored LaTeX files | 338M | `t3-358c100d…/` |
| `…/t3-3f80a225-baeac462d53c1a23` | t3/review-w08-proposal | 96ca838 | clean | 339M | — |
| `…/t3-78b08b74-b5945b81dfc4bf25` | t3/rewrite-appendix-d-e | 96ec612 | `M paper/main.pdf` + 8 ignored | 338M | `t3-78b08b74…/` (pdf in full + patch) |
| `…/t3-90cd5233-8cd17d8f9175b09d` | t3/audit-warmup-claims | 5c9627f | 8 ignored LaTeX files | 338M | `t3-90cd5233…/` |
| `…/t3-ab3bf680-f1e4d23f937dfc09` | t3/review-readme-hero | 1711261 | clean | 346M | — |
| `…/t3-c160b4ec-3a4c9df3fa5a1a82` | t3/confirm-w08-revision | fe3da6f | clean | 339M | — |
| `…/t3-f6098f88-e31dc35cc235f122` | t3/rewrite-pmala-appendix | deb1276 | `M paper/main.pdf` + 8 ignored | 338M | `t3-f6098f88…/` (pdf in full + patch) |
| `…/w07-integration` | w07-integration | 973890f | `M paper/main.pdf` + 8 ignored | 338M | `w07-integration/` (pdf in full + patch) |
| `~/bqtf-wt-e21` | e21-hier-lambda | 73dd7d4 | `M FIT_DESIGN.md` + 17 untracked | 437M | `bqtf-wt-e21/` (all 18 files + patch) |

- `~/.t3/worktrees/Bayesian-Quantile-Trend-Filtering/` totals 3.7 G. The worktrees hold no `lean/.lake`.
- The only code patch, `patches/bqtf-wt-e21.patch`, is also in git in this folder.
- Old main's own untracked work files (17) are in `worktrees/main/`.

## 4. Untracked and ignored files of the old main checkout, by top-level folder

| Top-level | Files | Size | Where now |
|---|---|---|---|
| `runs/` | 27,017 (incl. 1 symlink) | 5.35 GB | `_local/old_clone_20261211/runs/` |
| `tmp/` | 1,041 | 2.49 GB | `…/tmp/` |
| `ops/` | 2,084 | 20.4 MB (27 M on disk) | `…/ops/` |
| `literature/` | 18 | 20.4 MB | `…/literature/` and `~/BQTF-owls/literature/` |
| `writing/` (W08 README figures, untracked) | 16 | 4.3 MB | `…/worktrees/main/writing/` |
| `theory/` | 1 untracked work file + 39 LaTeX byproducts | 0.5 MB | `…/worktrees/main/theory/`, `…/build_byproducts/theory/` |
| `paper/` | 8 LaTeX byproducts (incl. `main.bbl`) | 0.2 MB | `…/build_byproducts/paper/` |
| `method/` (pilot outputs) | 11 | 1.7 MB | `…/misc/method/` |
| `engineering/`, `experiments/` (`__pycache__`) | 1 + 4 | < 0.1 MB | `…/build_byproducts/` |
| top-level `Rplots.pdf` | 1 | 4 KB | `…/misc/` |
| `lean/.lake/` | 147,081 | 7.97 GB | **skipped** (only allowed skip) |

- `tmp/` and `ops/` item by item, with sizes and file counts: `_local/old_clone_20261211/INDEX.md` (34 `tmp/` rows, 9 `ops/` rows).
- `tmp/` E-12 provenance items kept: `E12_checkpoint3_owls.md`, `E12_deleted_sessions.{log,txt}`, `E12_loose_left_in_tmp.txt`, `E12_premove_manifest/`, `E12_staging_*.sha256`, `E12_staging_symlinks_dropped.txt`, plus `e03*`, `theory_scratch/`, `loose/`, `E14`–`E19`.
- Tracked `archive/` and `applications/` had no untracked or ignored files.

## 5. Uniqueness against NOTS (`/projects/ml75/fb31/BQTF`, listing of 2026-12-11)

- Method: path + size match of each old `runs/` file against `engineering/E43_NOTS_Housekeeping/scans_20261211/projects/find_all.tsv.gz`. Not sha-checked live (no ssh).
- **On NOTS (all files matched):** E17-extreme, E17-interior, E18-admm-sim-glpk, E18-diag, E18-prime-real, E18-prime-real-pilot, E18-prime-sim, E18-prime-sim-pilot, E18-sensitivity-report, E18-sim, E18-sim-repilot.
- **Partly:** E19-default-prior (3,015 of 3,020; 5 unique).
- **Not on NOTS (unique to Owls):** archive-owls-session-scratch-20261125, E02, E04, E08-lambdaprior, E13-joint-b0, E13b-joint-b0-fix, E14-inner-rerun, E14b-inner-S-b1e3, E15-extreme-indiv, E16-n2000-b0-decision, E20-showcase, pilot-lambda_mixing.
- All of `tmp/`, `ops/`, `literature/`, `method/` outputs and the 26 untracked files: Owls only.
- Every run was copied, matched or not (Gate-0 rule 4: NOTS `/scratch` purges, PC receipts unverifiable).

## 6. Skips, symlinks, changes made outside `_local/`

- **Skipped:** only `lean/.lake/` (Lean build cache; regenerable with `lake exe cache get` and `lake build`). The 46 LaTeX byproducts first skipped by ED were copied afterwards (HQ ruling 3).
- **Symlink:** `runs/E18-sensitivity-report-20261126/sim` pointed to `/home/fb31/Bayesian-Quantile-Trend-Filtering/runs/E18-sim-20261126/sim`. Now `../E18-sim-20261126/sim`; resolves (1,200 entries, same as the source). Re-check after removal (`check_single_folder.sh` does).
- **Changes outside `_local/`:** 16 refs `refs/oldclone-reflog/*` added in the old clone; 18 PDFs added to `~/BQTF-owls/literature/` (gitignored); E44 files in this folder. Nothing removed anywhere.
- **Inside `_local/`:** only `mv`, new files, and one `rmdir` of the emptied `old_clone_20261211/patches/` (its manifest moved to `worktrees/ED_patches_SHA256SUMS.txt`). The symlink `sim` was re-pointed by HQ order.

## 7. sha256 verification

- ED's copy: 30,194 regular files, `sha256sum -c` rc 0 against the source list (COPY_DONE 11:58).
- After the E44 moves: the source sha list was re-mapped to the new paths, plus the 46 LaTeX source hashes. `sha256sum -c`: **30,240 / 30,240 OK, 0 failed, 0 missing**. File count on disk in those folders: 30,240 (no extras).
- Kind manifests, all `sha256sum -c` OK: `runs` 27,016; `tmp` 1,041; `ops` 2,084; `literature` 18; `misc` 12; `build_byproducts` 52; `worktrees` 108 (incl. the per-worktree manifests); `git` 333.
- Worktree copies: 69 / 69 files byte-identical to the live worktrees (`cmp`); 3 ED patches match ED's sha list.
- Root manifest `_local/old_clone_20261211/SHA256SUMS`: 30,675 lines = every file on disk there (`comm` shows no gap); full `sha256sum -c` rc 0 (12:28–12:31).
- Outside copy `_local/outside_20261211/SHA256SUMS`: 1,761 lines, `-c` OK.
- Independent re-check by a second worker (S3, 12:31–12:40): all 17 manifests rc 0; root coverage exact (30,675 on disk = 30,675 listed); ED's 30,194 source hashes all match at the mapped paths; 46/46 LaTeX files equal the source; 69/69 worktree files `cmp`-equal and no `git status --ignored` path missed; bundle 552 refs identical; literature 18/18 equal in 3 places. Report: `_local/tmp/e44_lead/verify_report.md`.

## 8. Cron, timers, T3

- No crontab entry and no user systemd timer refers to the old path (ED, 12-11). `~/.t3/runtime` config does not refer to it.
- T3 project **"BQTF"** `64b2c562-abed-43cf-b2eb-7ec189b5ba57` has workspace root `~/Bayesian-Quantile-Trend-Filtering` (superseded by "BQTF (Owls)", root `~/BQTF-owls`).
- Its only scheduled task: `scheduled-task:5ba6ed1d-cb15-4319-89b4-4132fcc70d48` "BQTF E-01 watchdog 21:00 (Engineering internal)", `enabled: false`, last run succeeded. Left paused, untouched.

## 9. Traces outside `~/BQTF-owls`

- Full list and classes (a) to move, (b) tool-fixed pointer, (c) other or unclear owner: `OUTSIDE_TRACES.md`.
- **(a):** 41 `/tmp` items (2 Claude session-scratch dirs with content, 9 empty Claude session dirs of old worktrees, 24 `/tmp/bqtf-*`, 6 `/tmp/Rtmp*` BQTF Rcpp caches). Copied to `_local/outside_20261211/` (713 M; 1,758 files + 2 extracts + README = 1,761 in its `SHA256SUMS`; sha256 1,758/1,758 OK against the sources). Originals on the removal list below (A1–A41).
- **(a) extract:** BQTF lines of the BVS-HQ guard logs `~/.config/bvs-hq/owls/{jobs.log,guard.log.1}`; the logs stay with BVS.
- **(c) for Felipe:** `~/fbstatsquant.github.io` (public website, holds a BQTF paper PDF and 3 code files), `~/SMC_private/JRSSB_style_refs/Quantile_Trend_Filtering_Bayesian_P_MALA.pdf` (SMC), `~/R` (glmgen), `~/texmf`, `~/.config/bvs-hq/owls/`. Left in place.
- **Not found:** `~/lean-build`, `/tmp/e39code*`; no BQTF in `~/_hq_leancheck`, `~/lean`, `~/repo_backups`, `~/data`, `~/tools`, `~/envs`.

## 10. Removal list — **DONE 12-11 13:00–13:04 CT (R1–R18 + R20; R19 kept). See `REMOVAL_LOG.md`.**

**Pre-checks (all must pass, log in `REMOVAL_LOG.md`):**
1. HQ's "go E44 removal" recorded with time.
2. `(cd ~/BQTF-owls/_local/old_clone_20261211 && sha256sum -c --quiet SHA256SUMS)` exits 0.
3. No process has its cwd or an open file in an old path: `ls -l /proc/*/cwd 2>/dev/null | grep -E 'Bayesian-Quantile-Trend-Filtering|bqtf-wt-e21'` and `lsof 2>/dev/null | grep -E 'Bayesian-Quantile-Trend-Filtering|bqtf-wt-e21'` print nothing.
4. No T3 thread is running in the old project or its worktrees.

**Removal commands, in order:**

```bash
OLD=/home/fb31/Bayesian-Quantile-Trend-Filtering
# 1. the 11 T3 worktrees (3 have a modified paper/main.pdf, preserved; --force needed)
for w in t3-2c33514b-20126978170fcaf4 t3-2c836f33-b16c041b33b9c68c t3-2fb7a876-f88e88f7d6310cd5 \
         t3-358c100d-f93a06a259855aa7 t3-3f80a225-baeac462d53c1a23 t3-78b08b74-b5945b81dfc4bf25 \
         t3-90cd5233-8cd17d8f9175b09d t3-ab3bf680-f1e4d23f937dfc09 t3-c160b4ec-3a4c9df3fa5a1a82 \
         t3-f6098f88-e31dc35cc235f122 w07-integration; do
  git -C "$OLD" worktree remove --force "/home/fb31/.t3/worktrees/Bayesian-Quantile-Trend-Filtering/$w"
done
# 2. the E21 worktree (modified + untracked files, preserved)
git -C "$OLD" worktree remove --force /home/fb31/bqtf-wt-e21
# 3. the now-empty T3 parent folder only (never the sibling project folders)
rmdir /home/fb31/.t3/worktrees/Bayesian-Quantile-Trend-Filtering
# 4. the old clone itself (17 G, incl. lean/.lake 7.97 G)
rm -rf "$OLD"
```

```bash
# 5. class (a) originals in /tmp (OUTSIDE_TRACES.md §2, A2–A41); re-list /tmp/bqtf-* first (24 today)
rm -rf /tmp/claude-71711/-home-fb31-Bayesian-Quantile-Trend-Filtering \
       /tmp/claude-71711/-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-* \
       /tmp/bqtf-* \
       /tmp/RtmpAL0C6C /tmp/Rtmpf4zsZI /tmp/RtmpoNZlqW /tmp/RtmpTgZsTa /tmp/Rtmpys8YMM /tmp/RtmpzZXDco
# (A1 /tmp/claude-71711/-home-fb31-BQTF-owls is NOT removed: tool-fixed exception, HQ ruling 12-11)
```

| # | Path | Size | How |
|---|---|---|---|
| R1–R11 | `~/.t3/worktrees/Bayesian-Quantile-Trend-Filtering/<11 worktrees>` | 3.7 G total | `git worktree remove --force` |
| R12 | `~/bqtf-wt-e21` | 437 M | `git worktree remove --force` |
| R13 | `~/.t3/worktrees/Bayesian-Quantile-Trend-Filtering/` (empty parent) | 0 | `rmdir` |
| R14 | `~/Bayesian-Quantile-Trend-Filtering` | 17 G | `rm -rf` |
| R15 | `/tmp/claude-71711/-home-fb31-Bayesian-Quantile-Trend-Filtering` (A2) | 574 M | `rm -rf` |
| R16 | `/tmp/claude-71711/-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-*` (A3–A11, 9 empty dirs) | 7 K | `rm -rf` |
| R17 | `/tmp/bqtf-*` (A12–A35, 24 dirs; 1 file in total) | 6 K | `rm -rf` |
| R18 | `/tmp/Rtmp{AL0C6C,f4zsZI,oNZlqW,TgZsTa,ys8YMM,zZXDco}` (A36–A41) | 92 M | `rm -rf` |

**After removal:**
- `bash ~/BQTF-owls/engineering/E44_Owls_Consolidation/check_single_folder.sh` must end with `ITEM ZERO: PASS` (it re-runs `sha256sum -c` and the symlink checks).
- `find /home/fb31 -maxdepth 1 -name '.nfs*'` and the same in `~/.t3/worktrees` print nothing.

**Rulings (HQ 12-11):**
- R19 dropped: `/tmp/claude-71711/-home-fb31-BQTF-owls` is the live harness scratch of running sessions; it stays as a tool-fixed exception (class b), like `~/.t3/`. No BQTF content may be kept there (P18). The removal list is R1–R18.
- Old T3 project `64b2c562`: archive in T3, do not delete. Its threads stay as a read-only record. HQ archives it after the removal. Its scheduled tasks stay paused/disabled and are listed in `OUTSIDE_TRACES.md` as T3 metadata, not folders.

**Original flags (now ruled, kept for the record):**
- Removing the `~/.t3/worktrees` entries and the old clone orphans the superseded T3 project **"BQTF"** (`64b2c562-abed-43cf-b2eb-7ec189b5ba57`) and its threads: they can no longer resume or check out. HQ should decide whether to delete that T3 project. Its one scheduled task (the paused E-01 watchdog `5ba6ed1d…`) goes with it; E44 does not touch it.
- Claude memory folders named after the old paths (e.g. `~/.claude-personal/projects/-home-fb31-Bayesian-Quantile-Trend-Filtering/`, and 8 `…-t3-worktrees-Bayesian-Quantile-Trend-Filtering-…`) are class (b): tool-fixed, not removed by E44. HQ decides.
