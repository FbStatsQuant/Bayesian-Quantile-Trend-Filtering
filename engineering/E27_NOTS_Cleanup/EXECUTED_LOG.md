# E-27 EXECUTED_LOG: what was actually run on NOTS

Written by the NOTS clean-up lead. GO from the Engineering head on 2026-12-03 (answer to `MOVE_MAP.md`, commit 31a92cb), with decisions D1 yes, D2 yes (exception for exactly M1 to M4), D3 option (a), D4 hold, D5 yes, D6 yes. Times are NOTS server time (CST, UTC-6), taken from `date` on the login node. Every command ran through one `ssh` session per step (`ssh nots 'bash -s' < script`), one session at a time, and the heavy reads under `nice -n 19 ionice -c3`. No R, Python or Slurm job was run, nothing was committed from NOTS, no tracked file was touched.

**Before each batch** I ran `squeue -u $USER`, took the distinct job ids, and read `scontrol show job <id>` for each. The three-field listing of WorkDir and Command is printed in full at 08:32:51 and 08:33:14; for later batches the same `scontrol` output was searched for the paths in the batch (hits shown in the table). In every case no job named a path in the batch. The tasks in the queue throughout all belonged to `runs/E-T21-P2-20261203` (WorkDir and Command lines point there), and the queue count fell from 42 to 26 as P2 tasks finished and then rose to 49 as P2 submitted more.

## Timeline

| Time | Step | Queue tasks | Check result |
|---|---|---|---|
| 08:32:51 | Pre-batch check (read-only) | 42 | Distinct jobs 3051509 (`bqtf-t21-p2-n1000`, 30 tasks) and 3051510 (`bqtf-t21-p2-n4000`, 16 tasks). WorkDir for all 46: `runs/E-T21-P2-20261203`. |
| 08:33:01 | **Step 0 and Tier A** | 42 | no job names a Tier A path |
| 08:33:14 | M1 pre-check and before-measurements (read-only) | 42 | `scontrol` output mentions "e17" in 0 places |
| 08:33:28 to :29 | **M1 move** | 41 | 0 hits for "e17" |
| 08:33:37 | M1 verify (read-only) | 39 | see M1 below |
| 08:34:00 | M2 to M4 survey (read-only) | 36 | job 2894375 not in `squeue` |
| 08:34:12 to 08:34:41 | **M2**, 5 blocks | 31, 30, 27, 26, 28 | 0 hits for `2894375` or `tmp/2894375` before each block |
| 08:35:16 | **M3 and M4** | 49 | 0 hits for `3037746`, `3037948`, `tmp/e12`; neither job id in `squeue` |
| 08:35:51 | Final state (read-only) | 41 | |
| 08:36 | `_to_delete` README and table written | | |

## Step 0 (decision D1)

```
mkdir -p ~/BQTF/_to_delete/runs ~/BQTF/_to_delete/tmp
grep -qxF '/_to_delete/' ~/BQTF/.git/info/exclude || echo '/_to_delete/' >> ~/BQTF/.git/info/exclude
git check-ignore -v _to_delete/runs _to_delete/tmp        # both ignored by .git/info/exclude:7
stat -c %d runs _to_delete                                 # 53 and 53: same filesystem
```

`.git/info/exclude` is local git metadata, not a tracked file. Afterwards `git ls-files -o --exclude-standard --directory` printed nothing: the checkout shows no untracked entry.

## Tier A: two E19 preflight run folders (rows 1 and 2 of map section 3)

For each folder: `stat`, `find -type f` (12 files each), `du -sb` (182,207 and 184,402 bytes), `find -type f -exec sha256sum` (the checksums are in `TO_DELETE_MANIFEST.md`), then:

```
mv runs/E19-default-prior-20261126-preflight       _to_delete/runs/E19-default-prior-20261126-preflight
mv runs/E19-default-prior-20261126-preflight-retry _to_delete/runs/E19-default-prior-20261126-preflight-retry
```

Afterwards: 12 files each, mode 2700 and owner unchanged, old paths gone. No symlink or `MOVED_TO.txt`, because nothing names these folders (repo hits: 0). `runs/` went from 47 to 45 entries.

## M1: the E17 results leave `tmp/` (decision D2)

Before: `stat -c %d tmp/e17-results runs` gave 53 and 53 (same filesystem); `runs/E17-*` did not exist; no manifest-like file in any of the four folders.

```
mv tmp/e17-results/E17-interior-20261125        runs/E17-interior-20261125
ln -s ../../runs/E17-interior-20261125          tmp/e17-results/E17-interior-20261125
mv tmp/e17-results/E17-extreme-20261125         runs/E17-extreme-20261125
ln -s ../../runs/E17-extreme-20261125           tmp/e17-results/E17-extreme-20261125
mv tmp/e17-results/E17-interior-pilot-20261125  runs/E17-interior-pilot-20261125
ln -s ../../runs/E17-interior-pilot-20261125    tmp/e17-results/E17-interior-pilot-20261125
mv tmp/e17-results/E17-extreme-pilot-20261125   runs/E17-extreme-pilot-20261125
ln -s ../../runs/E17-extreme-pilot-20261125     tmp/e17-results/E17-extreme-pilot-20261125
```

The move took 1 second (renames). Checks you specified, before and after, run at `runs/<name>` and through `tmp/e17-results/<name>`:

| Folder | Files | Dirs | Bytes | Top mode | Name hash | Mode hash |
|---|---|---|---|---|---|---|
| `E17-interior-20261125` | 6,020 before and after | 19 | 116,463,539 | 2700 before and after | `27f3525859c70869` same | `9634c840dcf24938` same |
| `E17-extreme-20261125` | 7,220 | 19 | 139,670,070 | 2700 | `794842256826fec5` same | `12fd23065f1543b8` same |
| `E17-interior-pilot-20261125` | 29 | 19 | 432,757 | 2700 | `8483ce02a8632975` same | `6c62971daf0aeb71` same |
| `E17-extreme-pilot-20261125` | 29 | 19 | 432,796 | 2700 | `f7c6cfadf5f27d1e` same | `f9f71ebc1e2e335c` same |

(Name hash = first 16 hex of `sha256sum` of the sorted `find . -type f` list; mode hash = the same for `find . -printf '%m %p'`, so file modes, directory modes and names are compared, not contents; a rename cannot change contents.) Also checked after the move:
- all four `tmp/e17-results/<name>` symlinks resolve (`pwd -P` shows `BQTF/runs/<name>`), and `ls "$HOME/BQTF/tmp/e17-results/E17-interior-20261125"` lists `code e17_health.csv E17_RESULTS.sha256 e17_summary.csv`, the path form the E17 scripts use;
- `tmp/e17-results` itself is still mode 2700 and now holds only the four symlinks (0 non-symlink entries);
- the puller's view: `runs/` lists 49 directories; `ls -1 runs/*/MANIFEST.sha256` names no E17 folder (0), so the puller still ignores them, as it did before.

## M2: 429 cancelled-job cache folders (decision D2)

Survey (read-only, 08:34:00): 429 folders `tmp/2894375_*`; entries other than `rcpp-cache` inside them: 0; anything newer than 2026-12-01: 0; all directory dates 2026-11-30; symlinks inside: 0; job 2894375 not in `squeue`.

Five blocks, each: `squeue`, `scontrol` search, then per folder `du -sb`, `find -type f | wc -l`, `mv tmp/<folder> _to_delete/tmp/<folder>`:

| Block | Start | Folders | Bytes | Files | Left in `tmp/` |
|---|---|---|---|---|---|
| 1 | 08:34:12 | 86 | 94,140,198 | 860 | 343 |
| 2 | 08:34:19 | 86 | 94,141,143 | 860 | 257 |
| 3 | 08:34:26 | 86 | 94,141,280 | 860 | 171 |
| 4 | 08:34:33 | 86 | 94,141,592 | 860 | 85 |
| 5 | 08:34:40 | 85 | 93,046,081 | 850 | 0 |
| **Total** | | **429** | **469,610,294** | **4,290** | |

Per-folder sizes are in `TO_DELETE_tmp_2894375_folders.tsv`.

## M3 and M4

```
mv tmp/3037746      _to_delete/tmp/3037746      # 6 empty dirs, 0 files, 167 bytes; job not in squeue
mv tmp/3037948      _to_delete/tmp/3037948      # same
mv tmp/e12          _to_delete/tmp/e12          # 3 files, 3,257 bytes
mv tmp/e12_smoke.out _to_delete/tmp/e12_smoke.out   # 163 bytes
sha256sum e12/* e12_smoke.out                    # in _to_delete/tmp, equal to the values taken at the survey
```

## Files written on NOTS (all inside my own holding area)

`~/BQTF/_to_delete/README.txt` and `~/BQTF/_to_delete/MANIFEST_tmp_2894375_folders.tsv`, by `cat > file` through ssh. Nothing else was created, edited or removed on NOTS.

## Final state (08:35:51)

- Queue: 41 tasks, all `runs/E-T21-P2-20261203`.
- `_to_delete/`: 4,318 files, 469,993,070 bytes by `du -sb` (about 448 MiB); `_to_delete/runs/` holds the two E19 folders; `_to_delete/tmp/` holds 433 entries (429 + 2 + 2).
- `runs/`: 49 entries. `git ls-files -o --exclude-standard --directory`: nothing.
- Protected paths present and untouched: `runs/E21-E1-20261202`, `runs/E-T21-P2-20261203`, `P3`, `P4`, `ops/`.

## Things that differed from the plan

1. **`tmp/3051483` and `tmp/3051485` disappeared** between the inventory and the final check. They are Slurm per-job scratch folders of the P2 smoke job; job 3051483 is COMPLETED (`sacct`). I never touched them (they are not in `_to_delete/`, and no step names them); the job's own end-of-job cleanup removed them. Their absence is not a change I made. For the same reason the entry count of `tmp/` moved while I worked (running tasks create and remove per-job folders): it was 444 at the inventory, I moved 433 entries out (M2 to M4), and 50 remain at the end, mostly per-job folders of the running P2 tasks.
2. **M3's two folders were not empty directories** but empty trees (a nested `tmp/` with 6 dirs each, 0 files). Moved as they were.
3. **M1's size**: the inventory said 288 MB (`du -sh`, which counts disk blocks); `du -sb` gives 257 MB of data. The same data.
4. **Task numbers of M2** run from 745 to 1283 (the manifest says so); the map had only a count.
5. **Tier B** (six E21 test-log folders): held, as decided; they are listed in `RUNS_INDEX.md` as "test logs, kept".
6. **Not done, as decided (D3 and D5):** nothing outside `~/BQTF` was moved; `$HOME/R/Dynamic_BQTF_libs` and the two empty scratch folders are only in `TO_DELETE_MANIFEST.md`.

## Repo commits for this task

See the report to the Engineering head: the map (31a92cb) and the records commit(s) that follow; the optional E17 wording edit is its own commit.

## Follow-up: the four E17 folders were sealed (2026-12-03, 08:40 to 08:43)

At HQ's decision, relayed by the Engineering head, the four `runs/E17-*` folders were sealed under E-01 with `ops/seal_run.sh`, in a 1-CPU job on a compute node (job 3051634, `bqtf-e27-seal`). The 08:33 statement above that the puller "still ignores them" was true then and is not true now. The commands, manifest checksums, file counts and before and after permissions are in `E17_SEAL.md`. The symlinks in `tmp/e17-results/` were not changed.
