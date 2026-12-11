# E43 Phase 1: inventory of NOTS `$HOME` (`/home/fb31`)

Read-only inventory, 2026-12-11 (NOTS server time, CST). **Nothing was deleted, moved, renamed, chmod-ed, touched or edited on NOTS.** The only NOTS writes are my own scan files in `/scratch/fb31/BQTF/tmp/e43/home/` (a new folder) and one 1-CPU Slurm job. No R or Python was run. Nothing was committed. Sizes are `du -x -k` (disk blocks, KiB), converted to MiB (1 MiB = 1024 KiB); "GiB" below is 1024 MiB.

Not scanned, by rule: `~/.ssh` (top level only listed), `~/SMC-BVS` (**SMC-owned: EXCLUDED**, name only), `~/BQTF` (symlink to `/projects/ml75/fb31/BQTF`, another agent's area, not followed). No credential file was opened. (The only small text files I read were `.condarc`, `.conda/environments.txt`, `.Rprofile`, `.bashrc`, `.bash_profile`, `README.md`, `~/archive/README.md`, `.claude/settings.json` and `.vscode-server/extensions/.obsolete`.)

## 1. Quota

```
quota -s
nfs1:/export/nots/home   6868M used   10240M quota   10240M limit   (files: 91,422)
df -h /home
nfs1:/export/nots/home   Size 10T   Used 5.2T   Avail 4.3T   Use% 55%   (shared server filesystem; the per-user 10 GB quota is the binding limit)
```

**Home: 6,868 MiB of 10,240 MiB used (67%), 3,372 MiB free.** (The `/rhf/allocations/ea14 16384G*` line in `quota -s` is the known reporting artifact of a full shared allocation, not ours; see E09 README.)

Reconciliation: the Slurm `du` of `$HOME` (excluding `.ssh`, `SMC-BVS`, `BQTF`) is **6,325,952 KiB = 6,178 MiB**. The remaining ~690 MiB of the quota figure is the unscanned `SMC-BVS` and `.ssh` plus NFS block accounting; I did not scan them.

## 2. Usage table (top level of `$HOME`)

Source: Slurm job **3212182** (`bqtf-e43-home`, `commons`, COMPLETED in 22 s on `bb2u13c1`). "Newest" is the newest file mtime inside the item (the folder's own mtime is often older). Today = 2026-12-11.

| Item | Size (MiB) | Files | Oldest file | Newest file (age) | Class |
|---|---:|---:|---|---|---|
| `.vscode-server` | 2,388 | 31,230 | 2024-07-24 | 2026-12-09 (2 d) | KEEP (in use, regenerable; two small DELETE/QW parts; see 3.1) |
| `.t3` | 2,012 | 15,585 | 2026-09-29 | 2026-12-11 (0 d) | KEEP core; QW (2 old runtimes) + DELETE parts (see 3.2) |
| `.codex` | 579 | 1,499 | 2026-10-02 | 2026-12-11 (0 d) | KEEP core; DELETE parts (see 3.3) |
| `.claude` | 427 | 2,041 | 1980-01-01 | 2026-12-06 (5 d) | KEEP (see 3.4) |
| `.gemini` | 307 | 88 | 2026-11-24 | 2026-12-09 (2 d) | KEEP (Antigravity CLI `agy`, see 3.5) |
| `R` | 212 | 6,637 | 2026-03-30 | 2026-10-08 (64 d) | `library` KEEP; `Dynamic_BQTF_libs` DELETE |
| `projects` | 150 | 6,215 | 1969-12-31 | 2026-11-18 (23 d) | `BVS` = other project, ARCHIVE candidate; **no `Quant_Reg`** |
| `.local` | 72 | 6,020 | 2026-04-06 | 2026-11-26 (15 d) | DELETE (regenerable pip `--user` packages) |
| `.cache` | 14.2 | 376 | 2026-11-22 | 2026-12-11 (0 d) | QW (T3 compile cache) |
| `.t3-recovery` | 11.9 | 40 | 2026-09-29 | 2026-10-28 (44 d) | DELETE (old T3 diagnostic) |
| `archive` | 5.0 | 121 | 2026-07-26 | 2026-09-26 (76 d) | ARCHIVE (compress; stale README) |
| `.dotnet` | 0.3 | 6 | 2026-11-02 | 2026-12-09 | DELETE (trivial cache) |
| `.copilot` | 0.1 | 28 | 2026-10-28 | 2026-12-09 | KEEP (session state, tiny) |
| `.claude.json` | 0.08 | 1 | | 2026-11-11 | KEEP (credential-bearing config, not opened) |
| `.config` | 0.04 | 2 | 2026-11-02 | 2026-12-09 | KEEP |
| `.bash_history` | 0.04 | 1 | | 2026-11-16 | KEEP |
| `bin` | 0.03 | 3 | 2026-09-07 | 2026-09-26 | KEEP (note the dangling `bin/codex` link, 3.6) |
| `.ipython` | 0.05 | 2 | 2026-11-02 | 2026-11-10 | DELETE (trivial) |
| `.vscode`, `.mozilla`, `.nv`, `.conda`, `Python`, `.claude-science-scratch` | 0.04 in all | 1-2 each | 2026-03-23 .. 2026-11-26 | | KEEP / trivial (`.claude-science-scratch/f.b64`, Sept 26, 3 KB: DELETE-trivial) |
| `archive_control`, `lib` | 0.004 each | 0 | | | `lib` KEEP; `archive_control` empty (`rmdir`-able, trivial) |
| rc and dot files (`.bashrc`, `.bash_profile`, `.bash_logout`, `.zshrc`, `.kshrc`, `.emacs`, `.condarc`, `.Rprofile`, `.lesshst`, `.viminfo`, `.Xauthority`, `.wget-hsts`, `README.md`) | 0.05 in all | 1 each | 2026-03-23 | 2026-12-03 | KEEP |
| `.ssh` | not scanned | | | | KEEP (excluded by rule) |
| `SMC-BVS` | not scanned | | | | **SMC-owned: EXCLUDED** |
| `BQTF` (symlink to `/projects/ml75/fb31/BQTF`) | n/a | | | | not followed; another agent's area |

**Top 10 by size:** `.vscode-server` 2,388 MiB, `.t3` 2,012, `.codex` 579, `.claude` 427, `.gemini` 307, `R` 212, `projects` 150, `.local` 72, `.cache` 14, `.t3-recovery` 12. The first two are 71% of the scanned total.

### Biggest single files (job 3212182, `bigfiles.tsv`)

| MiB | File | Note |
|---:|---|---|
| 384 | `.claude/remote/ccd-cli/2.1.332-1e5a8abcce80` | Claude remote CLI, the only version on disk |
| 304 | `.gemini/bin/agy` | Antigravity CLI (version file `agy.version.json`) |
| 301 | `.vscode-server/extensions/openai.chatgpt-26.51120.41243-linux-x64/bin/linux-x86_64/codex` | old Codex build inside the VS Code extension |
| 289 | `.codex/packages/standalone/releases/0.173.0-x86_64-unknown-linux-musl/bin/codex` | the Codex that `~/.local/bin/codex` and the running app-server use |
| 283 | `.vscode-server/extensions/anthropic.claude-code-2.1.340-linux-x64/resources/native-binary/claude` | |
| 163 each | `.t3/runtime/versions/*/t3` (4 versions) | one `t3` binary per runtime version |
| 169, 112 | `.vscode-server/cli/servers/Stable-…/…/runtime.node` (two copilot runtimes) | VS Code server |
| 112 | `.vscode-server/cli/servers/Stable-…/server/node` | |
| 10 each | `.t3/userdata/logs/server.trace.ndjson.1` to `.10` | rotating T3 trace logs, ~100 MiB in all |

Age profile of file mtimes (KiB by month): 2026-12 4.05 GB, 2026-11 1.69 GB, 2026-10 148 MB, 2026-09 122 MB, older ~96 MB. Nothing in `$HOME` is old bulk data; the space is tool installs refreshed in the last two weeks.

No core dumps (`core`, `core.*`), no `slurm-*.out`, no `.staging-*` directories, no `*.staging*` files were found anywhere in `$HOME` (the pattern hits are only Python `core.py`/`core.pyi` source files). The T3 `runtime/versions` folder has no `.staging-*` leftover and no `.install.lock`.

## 3. Level-2/3 breakdown, classification, repo pointers

### 3.1 `~/.vscode-server` (2,388 MiB, KEEP in use; one server, VS Code reinstalls it on the next Remote-SSH connect)

| Subfolder | MiB | Newest | Class | Reason | Repo pointer |
|---|---:|---|---|---|---|
| `extensions/openai.chatgpt-26.51120.41243-linux-x64` | 1,060 | 2026-11-24 | KEEP (optional, see 4) | OpenAI Codex VS Code extension, `webview` 628 MiB + `bin` 429 MiB; E09 kept it as "the version in use" | `engineering/E09_NOTS_Cleanup/README.md:27` |
| `cli/servers/Stable-fd90a6de…` (+ `code-fd90…` 17 MB, `cli/agent-host-stable.log` 0.4 MB) | 646 | 2026-12-03 | KEEP | the single VS Code server build; `lru.json` and `.locks` name only this one | none found |
| `extensions/anthropic.claude-code-2.1.340-linux-x64` | 300 | 2026-12-09 | KEEP | Claude Code extension (the older 2.1.337 is already gone) | none found |
| `extensions/ms-python.vscode-pylance-2026.4.1` | 118 | 2026-11-02 | KEEP | Python language server | none |
| `extensions/ms-python.python`, `debugpy`, `ms-toolsai.jupyter*` and others | ~190 | 2026-11-02 | KEEP | extensions registered in `extensions.json` | none |
| `data/` | 23 | 2026-12-10 | KEEP | user data, Copilot chat embeddings (`commandEmbeddings…json` 15 MB), CachedExtensionVSIXs | none |
| `extensions/openai.codex-audio-26.1201.41126` | 4.7 | 2026-12-05 | **QW** | listed as `true` (obsolete) in `extensions/.obsolete`; the newer `26.1204.51411` exists | E09 deleted the same kind of item, `E09 README:23` |
| `extensions/github.vscode-pull-request-github-0.184.0` | 9.7 | 2026-12-02 | DELETE (verify first) | superseded by `0.186.0` (installed 12-09); not in `.obsolete`, so check `extensions.json` before deleting | none |

### 3.2 `~/.t3` (2,012 MiB; the T3 runtime in use is **`0.1.16-nightly.20261211.6055`**, see 5)

| Subfolder | MiB | Newest | Class | Reason / pointer |
|---|---:|---|---|---|
| `runtime/versions/0.1.16-nightly.20261211.6055` | 476 | 2026-12-11 08:23 | **KEEP** (in use) | newest install, `.install-complete` 12-11 08:23 |
| `runtime/versions/0.1.16-nightly.20261210.6030` | 476 | 2026-12-10 17:10 | KEEP for now; DELETE after 6055 is confirmed running | previous version, kept as a fallback |
| `runtime/versions/0.1.16-nightly.20261210.6017` | 476 | 2026-12-10 08:51 | **QW** | older nightly, superseded twice |
| `runtime/versions/0.1.16-nightly.20261210.5992` | 476 | 2026-12-09 21:28 | **QW** | oldest nightly, superseded three times |
| `userdata/logs/server.trace.ndjson.1 … .10` | 100 | 2026-12-11 | DELETE (regrows) | T3 rotates 10 files of ~10 MiB each; would refill within a day. Not worth a deletion on its own |
| `userdata/` rest (`statev2.sqlite`, `state.sqlite`, `usage-model-rates.json` 3.9 MB, `settings.json`, `secrets/`) | 6 | 2026-12-10 | KEEP | T3 state; `secrets/` not opened |
| `ssh-launch/` (8 launcher folders) | <1 | 2026-12-11 | KEEP | launchers; `d0aed50e30bd557a` is the newest (10:33). Others are old but tiny |
| `caches/`, `scratch/`, `worktrees/`, `usage-host-id` | <1 | | KEEP | tiny. `worktrees/` is empty on NOTS. `lean/notes/logs/cp_opus5_skeleton_notes.md:3` names a worktree path under `/home/fb31/.t3/worktrees/` (a PC-side session path; nothing is there now) |

T3 prunes its own old runtimes (E09: 0.99 GB "already removed by T3 itself"). Four versions are on disk now because four nightlies were installed on 12-09 to 12-11.

### 3.3 `~/.codex` (579 MiB; KEEP core)

| Subfolder | MiB | Newest | Class | Reason |
|---|---:|---|---|---|
| `packages/standalone/releases/0.173.0-…` | 478 | 2026-12-01 | **KEEP** | `~/.local/bin/codex` → `…/standalone/current/bin/codex`; the running `codex … app-server` (PID 1889429, up 2 d 15 h) is a Codex process |
| `plugins/cache/openai-curated-remote` | 55 | 2026-12-01 | DELETE (regenerable) | plugin cache, re-fetched on demand. Do it while no Codex session is active |
| `db-backups/` (5 sqlite backup folders) | 32 | 2026-12-06 | DELETE the 4 older (≈25 MiB), keep newest | `logs_2.sqlite` copies from 11-04, 11-09, 11-11, 11-30 |
| `logs_2.sqlite` 6.7 MiB, `state_5.sqlite`, `thread_history_1.sqlite`, `sessions/`, `archived_sessions/`, `config.toml`, `auth.json` | ~14 | 2026-12-11 | KEEP | live state; `auth.json` not opened |
| `tmp/arg0-linux` (293 entries), `.tmp`, `cache`, `skills` | <5 | 2026-12-11 | KEEP | working dirs of the live app-server; tiny |

### 3.4 `~/.claude` (427 MiB; KEEP)

| Subfolder | MiB | Newest | Class | Reason |
|---|---:|---|---|---|
| `remote/ccd-cli/2.1.332-1e5a8abcce80` | 384 | 2026-12-01 | KEEP | the Claude remote CLI, single version (E09: "in use") |
| `remote/srv/*` (2 server builds, 9 MiB each), `remote/plugins` 12 | 30 | 2026-12-01 | KEEP | remote server builds; the older of the two (`e7672c0a…`, 11-28) is a candidate if Felipe wants 9 MiB |
| `plugins/synced`, `skills/synced` | 13 | 2026-12-10 | KEEP | synced plugin and skill content |
| `projects/`, `sessions/`, `ide/`, `.credentials.json`, `settings.json` | <1 | 2026-12-10 | KEEP | session and config state; `.credentials.json` not opened |

### 3.5 `~/.gemini` (307 MiB; KEEP) and others

- `.gemini/bin/agy` (304 MiB, installed 12-04, `agy.version.json` 12-09): the Antigravity CLI. `~/.local/bin/agy` points to a different copy at `/storage/hpc/work/ml75/fb31/.local/bin/agy`, so this home copy is likely used by the VS Code Antigravity extension (`google.google-antigravity-1.14.0`). KEEP (E09 treats it as in use).
- `.gemini/antigravity`, `.gemini/config`, `.gemini/logs`: small. `jetski-standalone-oauth-token`: credential, not opened.
- `.copilot` (0.1 MiB): session state, KEEP.

### 3.6 `~/R` (212 MiB), `~/bin`, `~/lib`, shell files

| Item | MiB | Class | Reason | Repo pointer |
|---|---:|---|---|---|
| `R/library` | 151 | **KEEP** | `R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library` in every production job; `~/.Rprofile` also calls `.libPaths(c("~/R/library", …))`. Protected path in NOTS_LAYOUT | `engineering/E39_Production/e39_batch.slurm:19`, `engineering/E02_Rate_Sims/nots/e02_job.slurm:15`, `engineering/E03_Repo_Organization/NOTS_EXERCISE_PATTERN.md:17`, `engineering/E27_NOTS_Cleanup/NOTS_LAYOUT.md:44` |
| `R/Dynamic_BQTF_libs` | 60 | DELETE (needs Felipe's OK) | Sept 25 R library, 40 packages, superseded. `git grep` finds only the E27 notes, and no rc file or job names it | `engineering/E27_NOTS_Cleanup/TO_DELETE_MANIFEST.md` Part B (candidate since 12-03, never approved), `MOVE_MAP.md:86` |
| `bin/` (`check_project_paths.py`, `prepare_nots.sh`, `__pycache__`, symlink `codex`) | 0.03 | KEEP | rc `PATH` includes `$HOME/bin`. **`bin/codex` is a dangling link** to `openai.chatgpt-26.903.71938…` (that extension no longer exists); harmless, `~/.local/bin/codex` works. Trivial DELETE of the dead link if Felipe wants | none found (`git grep check_project_paths`: 0) |
| `lib/`, `archive_control/` | 0 | KEEP / `rmdir` | empty folders, not BQTF | `NOTS_LAYOUT.md:45` |
| `.bashrc`, `.bash_profile`, `.zshrc`, `.kshrc`, `.Rprofile`, `.condarc` | | KEEP | shell and R start-up | |

### 3.7 `~/projects` (150 MiB), `~/archive` (5 MiB), `~/.local` (72), `~/.cache` (14), `~/.t3-recovery` (12)

| Item | MiB | Newest | Class | Reason | Repo pointer |
|---|---:|---|---|---|---|
| `projects/Quant_Reg` | **absent** | | already deleted | deleted 2026-11-24 after verification of all 4,784 files against the archive manifest; run `legacy-quant-reg-20261122`, 4,787 files, 81.8 MB. **Nothing to classify.** (Provenance below.) | `engineering/E09_NOTS_Cleanup/README.md:25,29-36`, `archive/archived_campaigns.md` |
| `projects/BVS` (`Others/library_portable` 102, `Others/SMC_BVS_v3_history_Oct2026` 43, `Others/benchmark_releases_Oct2026` 4.5) | 150 | 2026-11-18 | **ARCHIVE candidate, owner decides.** It is the BVS/SMC project, not BQTF; not scanned deeper than sizes | `NOTS_LAYOUT.md:47` ("other projects, never touched"); `MOVE_MAP.md:48` |
| `archive/` (9 dated folders and `README.md`) | 5.0 | 2026-09-26 | ARCHIVE | Sept 2026 records of the early Quantile-Regression clean-ups; its README is stale (names `~/projects/Quantile_Reg/archive/home_archive/`, which does not exist). Compress or move to `/projects`; 4 MiB is `simulation_cleanup_20260907` | `NOTS_LAYOUT.md:42`, `MOVE_MAP.md:87` |
| `.local` (`lib/python3.9/site-packages` 71 MiB, `bin` jupyter and numpy wrappers, `share`) | 72 | 2026-11-26 | DELETE (regenerable with `pip --user`; Felipe's call) | Nov 2 pip install for Jupyter and ipython. Python work uses the conda env under `/storage/hpc/work/ml75/fb31/envs`. `.local/bin/{codex,agy}` are symlinks and must stay | none found; `H_RW/build.sh:15` mentions `$HOME/.local/bin/git-filter-repo`, which is **not** present in this `.local/bin` (that script is for another machine) |
| `.cache/t3code/compile-cache` | 14.1 | 2026-12-10 | **QW** | Node compile cache keyed `v26.14.0-x64-…-71711`; rebuilt automatically. (`fontconfig`, `dconf`: <0.1 MiB) | none; `engineering/E07…`/`E08…` `rcpp.cache.dir` lines are in `$ROOT/tmp`, not `~/.cache` |
| `.t3-recovery/diagnostic-20261022T153145Z` | 11.9 | 2026-10-28 | DELETE | 7-week-old T3 diagnostic bundle from the Oct 22 recovery; no repo reference | none found |
| `.conda` (`environments.txt` only), `.ipython` 0.05, `.dotnet` 0.3, `.nv`, `.mozilla`, `.vscode`, `Python/Pandas.ipynb`, `.claude-science-scratch/f.b64` | <1 | | trivial | `.conda/environments.txt` lists `/storage/hpc/work/ml75/fb31/envs/ml` and the SMC `octave` env: KEEP. The rest are trivial caches or stubs; DELETE-trivial if wanted | none |

## 4. QUICK-WIN group (safe, regenerable, for a fast approval)

Each of these can be recreated by T3, VS Code or Node on its own. No repo file, job, rc file or manifest references them (greps in section 7).

| # | Path | Size (MiB) | Why it is safe | Check just before deleting |
|---|---|---:|---|---|
| QW1 | `~/.t3/runtime/versions/0.1.16-nightly.20261210.5992` | 476.0 | nightly installed 12-09, three newer installs exist | confirm the T3 server in use is `…6055` (not `5992`) |
| QW2 | `~/.t3/runtime/versions/0.1.16-nightly.20261210.6017` | 476.0 | nightly installed 12-10 08:51, two newer installs exist | same |
| QW3 | `~/.cache/t3code/compile-cache` | 14.1 | Node compile cache, rebuilt on next start | none |
| QW4 | `~/.vscode-server/extensions/openai.codex-audio-26.1201.41126` | 4.7 | flagged obsolete in `extensions/.obsolete`; `26.1204.51411` exists | none |
| | **Quick-win total** | **970.9** | (994,164 KiB) | |

After the quick wins: home would be about **5,897 MiB used of 10,240 (58%), 4,343 MiB free** (now 6,868 used, 3,372 free). `…6030` (476 MiB) is the next candidate once `…6055` is confirmed running, which would bring the total to 1,447 MiB.

Not in the quick wins on purpose: `.vscode-server` as a whole (see the optional note below), anything under `.claude`, `.codex/auth*`, the Codex 0.173.0 install, and `~/R/library`.

### Optional, larger decision for Felipe (not counted in the quick wins)

If VS Code Remote-SSH and the VS Code Codex/Claude extensions are no longer used on NOTS (T3 Code is the current front end), `~/.vscode-server` (2,388 MiB) is entirely regenerable: VS Code reinstalls the server and the extensions on the next connection. The 1,060 MiB `openai.chatgpt` extension alone is 45% of it. Not recommended without his answer, because the folder was touched on 12-09 and 12-10 (extension auto-updates).

## 5. Which T3 runtime is in use

- `ps -u fb31` on `loginx1` shows **no `t3` or `node` process** (only the Codex app-server `codex -c features.code_mode_host=true app-server --listen unix://`, PID 1889429, and `systemd --user`).
- `~/.t3/usage-host-id` reads `loginx2.nots.rice.edu`, and `ssh nots` always lands on `loginx1`, so the T3 server very likely runs on **`loginx2`**, where I cannot log in (`Permission denied (publickey…)` from `loginx1`, name not resolvable from the PC). I did not try other hosts.
- Evidence for the version: `.t3/runtime/versions/0.1.16-nightly.20261211.6055` is the newest (`.install-complete` 2026-12-11 08:23); `ssh-launch/d0aed50e30bd557a` (its `run-t3.sh` installs into `$HOME/.t3/runtime/versions/$T3_ARCHIVE_VERSION`) was rewritten 12-11 10:33; `.launch.lock` 10:33; `userdata/logs/server.trace.ndjson` live at 10:33.
- **Not proven** by a process listing. Before QW1/QW2 are executed, run `ls -l /proc/<t3 pid>/exe` (or `ps -u fb31 -o pid,cmd`) **on `loginx2`**, or confirm with Felipe. T3 itself prunes old versions, so it will probably do QW1 and QW2 unprompted.
- I did not open `userdata/server-runtime.json` (mode 600, 11-24) or `ssh-launch/*/server.log`.

## 6. Totals

Basis: scanned total 6,325,952 KiB (6,178 MiB). Class sizes are by item or subfolder as classified above; the optional `.vscode-server` decision is **inside KEEP**.

| Class | KiB | MiB | Contents |
|---|---:|---:|---|
| **KEEP** | 4,343,748 | **4,242** | `.vscode-server` (2,375 MiB, in use), `.t3` runtime 6055 + 6030 + state, `.codex` core, `.claude`, `.gemini`, `R/library`, rc files, `bin`, `lib`, `.ssh` (not measured) |
| **ARCHIVE** | 158,332 | **155** | `projects/BVS` (150, other project, owner decides), `archive/` (5) |
| **DELETE** (needs Felipe's OK via HQ; excludes QW) | 829,708 | **810** | `…6030` runtime (476, only after 6055 confirmed), `R/Dynamic_BQTF_libs` (60), `.t3` rotated trace logs (100, regrow), `.local` pip packages (72), `.codex/plugins/cache` (55), `.codex/db-backups` older four (25), `.t3-recovery` (12), `vscode-pull-request-github-0.184.0` (9.7), trivial (0.4) |
| **QUICK WIN** | 994,164 | **971** | QW1 to QW4 above |
| Total scanned | 6,325,952 | 6,178 | |

Free space in home (quota 10,240 MiB, used 6,868 MiB now):

| Scenario | Used (MiB) | Free (MiB) |
|---|---:|---:|
| Now | 6,868 | 3,372 |
| After quick wins | 5,897 | 4,343 |
| After quick wins + DELETE | 5,087 | 5,153 |
| After quick wins + DELETE + ARCHIVE moved off home | 4,932 | 5,308 |

(The ~690 MiB unscanned part of the quota figure is assumed unchanged.)

## 7. Context from the repo

- **Earlier clean-ups.** E09 (11-24): home 6.5 → 5.77 GB; deleted `~/projects/Quant_Reg` (101 MB), the obsolete `openai.codex-audio-26.1120` extension, a stale watcher loop; T3 pruned 0.99 GB of its own runtimes. E27 (12-03): moved only things inside `~/BQTF` (to `_to_delete/`); left `$HOME` alone by decision D3; recorded `R/Dynamic_BQTF_libs` as a deletion candidate (never approved), `archive/` kept as history. Home was "about 86% full" on 12-03 (8.85 GB); it is 6.87 GB now, so something outside these notes freed ~2 GB between 12-03 and today (very likely T3 pruning and caches; the scan cannot tell).
- **`hq/STATUS.md`**: no home-quota entry. It records only that deletions on NOTS are escalated to Felipe (P9, line 7) and that BQTF has priority on NOTS (line 65).
- **Quant_Reg provenance.** `~/projects/Quant_Reg` does not exist any more (checked: `~/projects` holds only `BVS`). It was archived to the PC as run `legacy-quant-reg-20261122` on 2026-11-22, PC-verified 16:38 CT, receipt signed, and deleted on NOTS on 11-24. **Note for HQ:** the E09 README note of 2026-12-02 says the PC copy at `C:\Users\felip\Documents\BQTF_Data\runs\legacy-quant-reg-20261122` was not found; I looked again today and `C:\Users\felip\Documents\BQTF_Data` does not exist on this PC either (`Documents` holds `Bayesian-Nonparametric-Lean-Library`, `Bayesian-Variable-Selection`, `Codex`, `SMC_*`, and system folders; `find -maxdepth 5 -iname "*legacy-quant-reg*"` returned nothing). So the copy may exist on another machine (Owls ledger unreachable) or not at all. That is outside E43 but worth a line to Felipe. Any further deletion of Quant_Reg-related material is moot (nothing is left in home).
- **Repo greps run before classifying (`git grep`, outside E43).** `R/library` and `R_LIBS_USER`: ~150 files (production jobs: KEEP). `Dynamic_BQTF_libs`: only E27 notes. `.t3/`: only a PC-style worktree path in `lean/notes/logs/cp_opus5_skeleton_notes.md:3` and E09. `.cache`: only Rcpp cache dirs under the project `tmp/`, not `~/.cache`. `archive_control`, `~/archive`: E27 notes only. `.conda`, `.local`: E12 sizes (Owls) and `H_RW/build.sh`. `check_project_paths`, `prepare_nots`, `ComputeCache`: 0. No job or script references `~/.vscode-server`, `~/.codex`, `~/.gemini`, `~/.claude` apart from E09's "in use" note.
- **Queue at scan time:** 481 of the 600-task E39 cap (checked before the sbatch; ≤ 590 required).

## 8. Gaps and caveats

1. **NOTS ssh went down** (`ssh: connect to host nots.rice.edu port 22: Connection timed out`, from about 10:40 CST) after the scan job finished. These checks were therefore **not done** and are open: `extensions/extensions.json` content (whether `github.vscode-pull-request-github-0.184.0` is still registered), `ls` of `.claude/remote/ccd-cli`, `.codex/packages/standalone/releases`, `.gemini/antigravity` (sizes already imply one version each), and `readlink /proc/1889429/exe`. Classifications that depend on them are marked "verify". I did not re-submit anything.
   **NOT SCANNED** (reason: NOTS ssh timeout; pick up from the scan outputs in `/scratch/fb31/BQTF/tmp/e43/home/`, job 3212182, which already hold the sizes): the four light checks above. No Slurm job of mine is queued or running (job 3212182 is COMPLETED; I submitted only that one), and the background ssh poller was stopped.
2. The T3 in-use version is inferred, not proven (section 5).
3. `projects/BVS` ownership is inferred from NOTS_LAYOUT ("other projects"); it is not scanned beyond `du` sizes of level 3.
4. `.ssh` and `SMC-BVS` account for part of the ~690 MiB difference between `quota` (6,868 MiB) and the scan (6,178 MiB).

## 9. Commands run (all on the login node `loginx1` unless noted)

All through `ssh -o BatchMode=yes nots '…'` from the PC.

1. `hostname; quota -s | head -30; df -h /home; ls -la /home/fb31; ps -u fb31 -o pid,etime,cmd | cut -c1-250; squeue -u fb31 -h -r | wc -l` (queue 437)
2. `ls -la --time-style=long-iso` on: `.t3 .vscode-server .claude .codex .cache .local .conda .config .copilot .gemini .nv .mozilla .dotnet .t3-recovery .claude-science-scratch .ipython .vscode R Python archive archive_control projects bin lib` (top level of each, `head -40`)
3. `ls -la --time-style=long-iso` on `.t3/runtime`, `.t3/runtime/versions/*`, `.t3/ssh-launch`, `.t3/caches/*`, `.t3/userdata`, `.t3/scratch`, `.t3/worktrees`, `.vscode-server/extensions`, `.vscode-server/data`, `.vscode-server/cli`, `.claude/{plugins,remote,cache,skills}`, `.local/{bin,lib,share,state}`, `.cache/t3code`, `.gemini/{antigravity,bin}`, `.codex/{packages,cache,tmp,.tmp,db-backups,sessions,plugins}`
4. `ls -la` of `.t3/ssh-launch/{c511…,d0ae…,0b17…,fe38…}`, `.t3/userdata/logs`; `cat .t3/ssh-launch/*/launcher` (33-byte hash files); `grep -n -E "versions|runtime" .t3/ssh-launch/d0aed50e30bd557a/run-t3.sh | cut -c1-220 | head -20`; `ps -eo user:12,pid,etime,cmd | grep -E "t3|node" | grep fb31` (no match); `who | head`; `cat .t3/usage-host-id`
5. `ssh -o BatchMode=yes loginx2 "…"` from `loginx1`: `Permission denied (publickey,…)`; from the PC `ssh … loginx2.nots.rice.edu`: name not resolvable. Neither did anything.
6. `mkdir -p /scratch/fb31/BQTF/tmp/e43/home` (new folder); `cat > …/scan_home.sh` (my own script); `squeue -u fb31 -h -r | wc -l` (481, ≤ 590); `sbatch -p commons -c 1 --mem=2G -t 01:00:00 -J bqtf-e43-home -o …/scan_%j.out …/scan_home.sh` → **job 3212182**
7. `squeue -h -j 3212182`; `sacct -j 3212182 …`; `ls -la /scratch/fb31/BQTF/tmp/e43/home/`
8. Reads of my own outputs: `cat …/toplevel.tsv`, `sed -n … …/scan_3212182.out`, `head -60 …/bigfiles.tsv`, an `awk` filter over `…/du_d5.txt`
9. `cat` of small text files: `.vscode-server/extensions/.obsolete`, `.claude/settings.json`, `.condarc`, `.conda/environments.txt`, `.Rprofile`, `.bashrc`, `.bash_profile`, `README.md`, `archive/README.md`
10. Later `ssh … 'hostname'` / `'echo UP'` retries: timed out.

**Slurm job executed by the scan (job 3212182, 22 s, 1 CPU, `nice -n 19 ionice -c3`):** `du -x -k -d 5 --exclude=.ssh --exclude=SMC-BVS --exclude=BQTF .`; per top-level item `du -x -s -k`, `find -type f | wc -l`, `find -type f -printf '%TY-%Tm-%Td\n' | sort`; `find -type f -size +2M -printf …` (150 largest); `find` for `core*`, `slurm-*.out`, `*.staging*`, `.staging-*` directories; month histogram of file sizes. Pruned `.ssh`, `SMC-BVS`, `BQTF`. No `-exec`, no `-delete`, no checksum.

**Scan outputs (NOTS, new folder):** `/scratch/fb31/BQTF/tmp/e43/home/{scan_home.sh, scan_3212182.out, du_d5.txt, toplevel.tsv, bigfiles.tsv}`.

No file in the repo other than this one was written or edited. Nothing was committed.
