# E44 — Log (2026-12-11, times CST)

One line per action. "lead" = E44 lead (Opus 5.5). Children: S1 = Sonnet repo audit, S2 = Sonnet outside traces, S3 = Sonnet re-verification, H1 = Haiku branches. ED's own actions (archive pushes, the main rsync) are in ED's log and in `INVENTORY.md`.

| Time | Who | Action | Size |
|---|---|---|---|
| 11:36–11:58 | ED | pushed 24 `archive/oldclone-*` branches; rsync of old main's untracked+ignored files to `_local/old_clone_20261211/main/`; COPY_DONE 11:58, 30,194 files sha OK | 8.28 GB |
| 11:48 | lead | `mkdir _local/tmp/e44_lead` (scratch) and `_local/old_clone_20261211/git` | 0 |
| 11:48 | lead | started S1 (repo audit), S2 (outside traces), H1 (branches) | — |
| 11:49 | lead | found 16 reflog-only commits; pinned as `refs/oldclone-reflog/01..16` in the old clone (refs only) | — |
| 11:50 | lead | `git bundle create … --all` → `git/old_clone_all_20261211.bundle` | 297 MiB |
| 11:51 | lead | `git bundle verify` OK; mirror clone to `_local/tmp/e44_lead/bundle_test.git`: 552 refs identical to the source; fsck clean | 302 M |
| 11:52 | lead | rsync old `.git` without objects → `git/dotgit_meta/`; copied `config` (as `git_config.bak`), `E03_PRE_HASH`, `E03_SHA_BASELINE`, `reflog_pins.tsv`, `source_refs.txt`; `git/SHA256SUMS` 333 OK | 6.7 M |
| 11:53 | H1 | wrote `BRANCHES.md`; lead re-checked 25/25 tips against `git ls-remote origin` and every N count | 9 K |
| 11:54 | lead | appended reflog-pin section to `BRANCHES.md`; wrote `check_single_folder.sh`, `HOUSEKEEPING.md` | 9 K |
| 11:55 | lead | copied modified/untracked/ignored files of 7 worktrees in full → `worktrees/<name>/` + `WORKTREE_STATE.txt`; 69/69 `cmp`-equal to source | 98 M |
| 11:56 | lead | copied `bqtf-wt-e21.patch` beside its worktree copy | 2 K |
| 11:56 | lead | copied 18 literature PDFs from the old clone → `~/BQTF-owls/literature/`; 0 clashes; sha 18/18; `git status literature/` clean | 21 M |
| 11:57 | S1 | wrote `REPO_AUDIT.md` (report only); lead checked §6–§7 and the >5 MB claim, edited move-map row 2 | 34 K |
| 11:58 | lead | wrote `_local/README.md` | 4 K |
| 11:59 | lead | after COPY_DONE: copied the 46 LaTeX byproducts skipped by ED (7 → `main/paper/`, 39 → `build_byproducts/theory/`), with source sha | 0.5 M |
| 12:00 | lead | `mv` by kind: `main/{runs,tmp,ops,literature}` → `{runs,tmp,ops,literature}/`; `main/{theory,writing}` → `worktrees/main/`; `main/{paper,engineering,experiments}` → `build_byproducts/`; `main` → `misc` | 8.28 GB moved |
| 12:00 | lead | `mv` 3 ED patches → `worktrees/<name>/<name>.patch` (sha OK vs ED list); `patches/SHA256SUMS` → `worktrees/ED_patches_SHA256SUMS.txt`; `rmdir` of the then-empty `patches/` | 2 M |
| 12:00 | lead | re-pointed symlink `runs/E18-sensitivity-report-20261126/sim` → `../E18-sim-20261126/sim` (HQ ruling 5); resolves, 1,200 entries | — |
| 12:04 | lead | re-verified all moved files against the source sha (re-mapped): 30,240/30,240 OK, 0 missing, 0 extra | 8.28 GB read |
| 12:05 | lead | per-kind `SHA256SUMS`: runs 27,016; tmp 1,041; ops 2,084; literature 18; misc 12; build_byproducts 52; git 333; all `-c` OK | — |
| 12:06 | lead | `worktrees/main/WORKTREE_STATE.txt`; per-worktree `SHA256SUMS` (8 folders); ED's 17-file list kept as `bqtf-wt-e21/SHA256SUMS.ed_17_untracked` (OK) | — |
| 12:08 | lead | `INDEX.md` (generator `_local/tmp/e44_lead/make_index.py`), `old_clone_20261211/README.md` | 30 K |
| 12:10 | lead | commit d37154b (BRANCHES, HOUSEKEEPING, REPO_AUDIT, check script, e21 patch) | — |
| 12:11 | lead | listed scheduled tasks of T3 project "BQTF" `64b2c562…`: 1 task, the E-01 watchdog `5ba6ed1d…`, `enabled: false`; untouched | — |
| 12:12 | lead | wrote `INVENTORY.md` (Gate-0 checklist table, removal list) | 20 K |
| 12:24 | S2 | outside-traces survey done (draft + TSV of 41 class-a items); lead reviewed every class | — |
| 12:25 | lead | copied the 41 class-a `/tmp` items → `_local/outside_20261211/<origin path>`; source sha 1,758/1,758 OK | 713 M |
| 12:25 | lead | extracted BQTF lines of `~/.config/bvs-hq/owls/{jobs.log,guard.log.1}` → `outside_20261211/extracts/` (1,317 + 67 lines; originals untouched) | 0.3 M |
| 12:26 | lead | wrote `OUTSIDE_TRACES.md`; added R15–R19 (`/tmp` items) to the INVENTORY removal list; check script now also checks the Rtmp dirs and the outside manifest | 25 K |
| 12:26 | lead | worktrees `SHA256SUMS` rebuilt to include per-worktree manifests (108 lines, OK); INDEX regenerated | — |
| 12:27 | lead | `outside_20261211/README.md` and `SHA256SUMS` (1,761 lines, OK) | — |
| 12:28 | lead | root `old_clone_20261211/SHA256SUMS`: 30,675 lines = every file; full `sha256sum -c` rc 0 | 8.6 GB read |
| 12:31 | lead | started S3 (independent re-verification of all manifests, bundle, worktrees, literature; dry run of `check_single_folder.sh`) | — |
| 12:40 | S3 | independent re-verification: all PASS (17 manifests rc 0, coverage exact, 30,194/30,194 source hashes, 46/46, 69/69, bundle 552 refs identical, literature 18/18); check script dry run: expected 12 FAIL pre-removal, no bug | 8.6 GB read |
| 12:45 | lead | fixed outside count (1,761) in docs; check script: tracked-file test for `_local/`, `.nfs*` and repo-exists checks, outside symlink count | — |
| 12:56 | ED | pre-checks for removal: no procs/fds in old paths; 24 `/tmp/bqtf-*`; both archive `sha256sum -c` rc 0 | — |
| 13:00–13:02 | ED | **removal R1–R18** (HQ go after Neon gate 1); all rc 0; see `REMOVAL_LOG.md` | −22.0 G |
| 13:04 | ED | **R20**: 12 old-path Claude `projects/` dirs copied to `_local/claude_state_oldpaths_20261211/` (12/12 SAME, `-c` OK), then removed with 10 cache dirs | −616 M (575 M kept in `_local`) |
| 13:05 | ED | `check_single_folder.sh`: **ITEM ZERO: PASS**, 0 FAIL | — |
| 13:06 | ED | **R21** (HQ ruling): `.claude-third/projects/-home-fb31-BQTF-ops` copied to `_local/claude_state_oldpaths_20261211/` (sha equal, `-c` OK, 481 files) and removed; its `.cache/claude-cli-nodejs` log dir removed (listed, not copied) | −0.56 M |
| 13:08 | ED | `check_single_folder.sh` widened (Evidence 2b: Claude CLI state, only `-home-fb31-BQTF-owls*` allowed); rerun: **ITEM ZERO: PASS**, 0 FAIL | — |
