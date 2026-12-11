# E44 — Housekeeping on Owls: where large and local output goes

- **Date:** 2026-12-11. **Owner:** Engineering (E44). **Status:** standing procedure from now on.
- **Source rules:** P18 in `hq/OWNER_RULES.md` (one folder per project), E5 (no git file > 5 MB, enforced by `.githooks/pre-commit`), O13 (moves only after HQ approves), W1 (Engineering never edits `paper/`).

## 1. The one rule

- Every BQTF file on Owls lives under `~/BQTF-owls`. Nothing goes to `~`, `/tmp`, `~/lean-build` or another project's folder.
- Small, reviewable text goes in git. Everything else goes in the gitignored `~/BQTF-owls/_local/`.
- When in doubt, keep it, inside `_local/`. Never keep BQTF content in place outside `~/BQTF-owls`.

## 2. Where each kind of output goes

| Kind | Where | In git? |
|---|---|---|
| Code, notes, plans, reports, small tables (< 5 MB) | the task folder, e.g. `engineering/E45_X/` | yes |
| Run output on Owls (chains, fits, `.rds`, logs) | `_local/runs/<RUN-ID>/` (e.g. `E45-pilot-20261215`) | no |
| Scratch, staging, test clones, temp files | `_local/tmp/<task>/` (e.g. `_local/tmp/e39_wave2/`) | no |
| Lean build folders | `_local/lean-build/<name>/` | no |
| Local-only third-party PDFs | `literature/` (ignored by `literature/*.pdf`) | no |
| A large file a script in git needs (> 5 MB) | `_local/data/<task>/`, with its sha256 in the task's DATA.md | no |
| Preserved copies of retired folders | `_local/<name>_<YYYYMMDD>/` (e.g. `_local/old_clone_20261211/`) | no |
| NOTS raw output | stays on NOTS (`/scratch`, then `/projects` if it must last); only summaries come to git | summaries only |

- Create a kind folder only when you first need it.
- One task or run per subfolder. Never write loose files at the top of `_local/` or of a kind folder.
- Name run folders `<TASK>-<label>-<YYYYMMDD>`, as in the old `runs/`.

## 3. The legacy top-level folders `/runs/`, `/tmp/`, `/ops/`

- `.gitignore` still lists `/runs/`, `/tmp/` and `/ops/` (E-12 layout, mirrored on NOTS at `~/BQTF`).
- On Owls these folders do not exist in `~/BQTF-owls` (checked 2026-12-11). Do not create them here.
- On Owls use `_local/runs/`, `_local/tmp/` and `_local/ops/` instead.
- Keep the `.gitignore` lines. NOTS still uses the E-12 layout, and the lines keep a stray folder out of git.
- Scripts that write to `runs/` relative to the repo root (e.g. `engineering/E20_Showcase/e20_run.R`, `engineering/E21_Hier_Lambda/e1/e1_task.sh`) are NOTS-side. If one is run on Owls, point its output root at `_local/runs/` (env var or argument). Do not edit E39/E31 while E39 runs.

## 4. Steps when you produce local output

1. Write it under the right `_local/<kind>/<name>/` folder (section 2).
2. When it is final, write a manifest in that folder:
   `cd _local/<kind>/<name> && find . -type f ! -name SHA256SUMS -print0 | sort -z | xargs -0 sha256sum > SHA256SUMS`
3. Add one line to `_local/INDEX.md`: path, origin, size (`du -sh`), file count, manifest, on-NOTS status, why kept, owner task.
4. In the task folder in git, point to it (DATA.md or README): path, size, sha256 of the main files.
5. Check git stays clean: `git status --porcelain | grep _local` must print nothing.
6. Log it in the task's LOG.md (time, path, size).

## 5. Moving and removing

- Inside `_local/`, rearrange with `mv` only. Re-run `sha256sum -c SHA256SUMS` after every move and record the counts.
- Never delete a preserved file without an HQ order naming it. Scratch under `_local/tmp/<task>/` may be deleted by its owning task when the task closes; record it in the task LOG.
- Symlinks in `_local/` must be relative and must resolve: `find _local -xtype l` prints nothing; no link target starts with `/`.
- Moves of tracked files need HQ approval first (O13). Use `git mv`.

## 6. Git hygiene (shared index)

- Several departments share one git index. Stage and commit only your own paths: `git add -- <paths>; git commit -m "…" -- <paths>`.
- Never commit anything under `_local/`. `/_local/` is in `.gitignore` (commit 523c342).
- Files > 5 MB are refused by the pre-commit hook. An exception needs HQ's OK and a line in `.githooks/size_allowlist.txt`.
- Departments never push; HQ pushes.

## 7. Periodic check

- Run `bash engineering/E44_Owls_Consolidation/check_single_folder.sh` after any cleanup. It is read-only.
- Look for strays: `git status --porcelain` (untracked files that are not your work in progress), `ls ~ | grep -iE 'bqtf|quantile'`, `ls /tmp | grep -iE 'bqtf|e39code'`.
- Claude session scratch dirs `/tmp/claude-<uid>/-home-fb31-BQTF-owls*` are made by the tool for every session. Agents keep durable files out of them (use `_local/tmp/<task>/`). They are cleared after the sessions end.
