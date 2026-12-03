# E17_SEAL: the four E17 result folders sealed under E-01 (2026-12-03)

Written by the NOTS clean-up lead. Order: the Engineering head, on HQ's decision (P8) to seal the four E17 result folders now, because they are the only NOTS copy. Times are NOTS server time (CST). **No R or Python compute. No pull was triggered.**

## Result

| Folder (`~/BQTF/runs/`) | Files sealed | Manifest lines | `MANIFEST.sha256` sha256 | Bytes (sealer, excl. manifest) |
|---|---|---|---|---|
| `E17-interior-20261125` | 6,020 | 6,020 | `9b0ed030734eb02bf107e3f66217442fb732fc325dc389c19cd2c4b50be154a0` | 116,463,561 |
| `E17-extreme-20261125` | 7,220 | 7,220 | `e31d9323c8741b15075bdefad619af651182384f36123c1ac3d2239dbbda2e54` | 139,670,092 |
| `E17-interior-pilot-20261125` | 29 | 29 | `04ba12b321edd5a14109d0481031f4411369d6397d0aa436de0b3b42cd5f6542` | 432,779 |
| `E17-extreme-pilot-20261125` | 29 | 29 | `b8196bccc3d89425a54a6bfaf4b0384e06e2bd55542b2a3a91d5ccaf255abcd4` | 432,818 |
| Total | 13,298 | 13,298 | | about 257 MB |

(The sealer's byte count comes from `du -sb`, which also counts the directory entries themselves, so it is 22 bytes above the 08:33 move-time count for each folder; no file content changed: the sorted name hash of the files, excluding the manifest, is identical to the one taken before the move and before the seal, see below.)

Each manifest is the E-01 format: `sha256sum` lines with paths relative to the run folder, sorted in the C locale, written last by an atomic rename; mode 444. Each folder was then re-verified with `sha256sum -c --quiet MANIFEST.sha256` on the compute node: all four passed (`VERIFIED …` lines below).

## What was used and why it fits

`~/BQTF/ops/seal_run.sh <run_dir>` (the E-01 sealer, read before use, unchanged). It requires the argument to resolve to a top-level folder of the projects `runs/` directory (they do), a run id of `[A-Za-z0-9][A-Za-z0-9._-]*` (they match), no existing `MANIFEST.sha256`, no symlink or special file inside, and no file name with a character outside `A-Za-z0-9._/+=,@-`. It then writes `.MANIFEST.sha256.tmp`, moves it to `MANIFEST.sha256`, and runs `chmod a-w` on the manifest. I ran the same four checks by hand first (08:40:44, read-only, under `nice`): all four folders pass, nothing is sealed or half-sealed, and no job names E17. The checksumming ran on a compute node, not the login node.

## Commands and times

| Time | Command | Note |
|---|---|---|
| 08:40:21 | `cat ~/BQTF/ops/seal_run.sh` | read-only |
| 08:40:44 | pre-validation of the four folders (`find` with the sealer's conditions, `stat`, mode counts); `squeue` 39 tasks | read-only |
| 08:41:06 | `sbatch --job-name=bqtf-e27-seal --partition=commons --cpus-per-task=1 --mem=1G --time=00:30:00 --output=$HOME/BQTF/tmp/bqtf-e27-seal_%j.out --wrap='…'` | **job 3051634**; queue 39 tasks before (cap 600); `scontrol` output named E17 in 0 places |
| 08:41:11 to 08:43:10 | the job: for each folder in the order interior-pilot, extreme-pilot, interior, extreme: `bash "$HOME/BQTF/ops/seal_run.sh" "$HOME/BQTF/runs/<name>"` then `( cd "$HOME/BQTF/runs/<name>" && sha256sum -c --quiet MANIFEST.sha256 )` | node bb2u14c1; sacct: COMPLETED, 00:02:00, exit 0:0 |
| 08:41:11 to 08:43:11 | `squeue -j 3051634` once every 20 s | one job, light polling |
| 08:43:22 | after-seal checks (`stat`, `find`, `sha256sum` of each manifest, `readlink`, `ls` through the symlinks, `ls -1 runs/*/MANIFEST.sha256`); queue 47 (all P2) | read-only |

The `--wrap` script was `set -euo pipefail`, an `echo` of host and start time, the loop above, and an `echo` of the end time. The job log is `~/BQTF/tmp/bqtf-e27-seal_3051634.out` (job scratch; left in place):

```
host=bb2u14c1 start=2026-12-03T08:41:11-0600
SEALED E17-interior-pilot-20261125 files=29 bytes=432779 manifest_sha256=04ba12b3…6542
VERIFIED E17-interior-pilot-20261125 manifest_lines=29 at=2026-12-03T08:41:11-0600
SEALED E17-extreme-pilot-20261125 files=29 bytes=432818 manifest_sha256=b8196bcc…cd4
VERIFIED E17-extreme-pilot-20261125 manifest_lines=29 at=2026-12-03T08:41:11-0600
SEALED E17-interior-20261125 files=6020 bytes=116463561 manifest_sha256=9b0ed030…a0
VERIFIED E17-interior-20261125 manifest_lines=6020 at=2026-12-03T08:42:04-0600
SEALED E17-extreme-20261125 files=7220 bytes=139670092 manifest_sha256=e31d9323…2e54
VERIFIED E17-extreme-20261125 manifest_lines=7220 at=2026-12-03T08:43:10-0600
end=2026-12-03T08:43:10-0600
```

(The full hashes are in the table above; they are shortened here only for the width.)

## Permissions before and after

| | Before (08:40:44) | After (08:43:22) |
|---|---|---|
| Top folder of each run | mode 2700, owner and group as before | mode 2700, unchanged |
| Directories (19 per run) | 2700 | 2700, unchanged |
| Files (13,298) | 600 | 600, unchanged |
| `MANIFEST.sha256` | absent | **444**, same owner; sizes 3,118 B (interior pilot), 3,114 B (extreme pilot), 593,539 B (interior), 708,439 B (extreme) |
| Name hash of the files, excluding the manifest | `27f3525859c70869` (interior), `794842256826fec5` (extreme), `8483ce02a8632975` (interior pilot), `f7c6cfadf5f27d1e` (extreme pilot) | identical |
| Mode hash (all entries, excluding the manifest's own line) | `9634c840dcf24938`, `12fd23065f1543b8`, `6c62971daf0aeb71`, `f9f71ebc1e2e335c` | identical |
| `.MANIFEST.sha256.tmp` left behind | none | none |

**A point to be aware of.** E-01's sealer does **not** make a run folder read-only: it only makes the manifest read-only (mode 444). The data files stay mode 600 and the folders 2700, writable by their owner. "Sealed" is a convention ("never write into a run after sealing", `seal_run.sh` line 5), not a lock. I did exactly what the sealer does and added no `chmod` of my own. If HQ wants the folders actually read-only (`chmod -R a-w`), that goes beyond the sealer and needs a ruling; note that the later verified-delete of a run then has to make it writable again first (E-09 did that for the Quant_Reg package).

## Symlinks and the E17 scripts (not changed, checked)

- The four symlinks in `tmp/e17-results/` have the same date (08:33) and the same targets as at the M1 move; I did not touch them. The directory `tmp/e17-results` is still mode 2700 and holds only the four symlinks.
- Each resolves (`pwd -P` shows `BQTF/runs/<name>`), and `MANIFEST.sha256` is visible through each.
- The read paths of the E17 scripts (`$HOME/BQTF/tmp/e17-results/<run>`) still work: `ls` through the symlink lists `code e17_health.csv E17_RESULTS.sha256 e17_summary.csv logs MANIFEST.sha256 out slurm_job_id`; `E17_RESULTS.sha256` reads; an RDS under `E17-extreme-20261125` reads and starts with the gzip magic bytes `1f8b0800` (the read test took the first RDS found; its name was not printed). These are reads only; sealing does not block readers.
- If an E17 script writes into a run folder (as `collect.sh` writes its staging copy next to its destination, not into the run), that write would now break the manifest's promise; none was run.

## Will the puller pick these up? Yes, at its next daily run

From `ops/pc/bqtf_pull.ps1` (read, not run):

- it lists `runs/` (`ls -l`) and `runs/*/MANIFEST.sha256`; a folder that has a manifest and no receipt in the PC ledger counts as "sealed, pending";
- it then fetches the whole folder over sftp (`get -r`), verifies it against the manifest, moves it into the PC's `BQTF_Data\runs\<RUN_ID>` and writes a signed receipt; unsealed folders are only reported as "PENDING (unsealed on NOTS; not pulled)", which is what these four were until 08:41;
- one pull per day (day mark), so the four folders, about 257 MB and 13,298 files, are taken in the next scheduled pull (E-09 records it as the 19:00 CT pull). Whether that PC task is running now is **not known from NOTS**; the ledger and the PC are not reachable from here;
- `runs/` now lists 21 sealed folders in all (the other 17 were already sealed before; whether the PC has already pulled those is not checked here);
- the puller needs sftp read access to the files: the user that pulls is the owner (mode 600 is enough).

I did not trigger, schedule or simulate any pull.

## After the PC receipt

NOTS deletion of a sealed run follows E-01's verified-delete (signed PC receipt, then the grace period); that is not part of E-27 and nothing was deleted. When the receipts arrive, `runs/E17-*` can go on the same path as the other sealed runs. The symlinks in `tmp/e17-results/` would then dangle, and the E17 scripts that read through them would stop working; that is for the Engineering head to weigh at that point (the E17 README and `OPERATIONS.md` only say where the results are, not what happens after a verified delete).
