# Reproducing the Owls timing run

Use only on Owls, from the root of this checkout. Read the workstation policy and BRIEF_OWLS.md first. Every computation below runs in a separate user service through `owls_run -j 1`. The project scratch root is `_local/tmp/e46`. Keep the recovered records there read-only. Each independent campaign needs a fresh scratch tree without previous checkpoints. A restart of the **same** campaign uses the existing tree.

## Installation and launch

```bash
d=engineering/E46_Cost_Update/owls
w=$PWD/_local/tmp/e46
bash "$d/unit.sh" deps bash "$d/dependencies.sh"
tail -f "$w/e46-owls-deps.log"
```

Wait for the dependencies service to finish and verify its package list. The dependency script uses a private R library under the scratch root. It extracts GMP and MPFR development headers locally for the installed system runtimes. No system installation is required. If a service is refused, wait for headroom. Never bypass the wrapper.

```bash
bash "$d/start.sh"
systemctl --user status e46-owls-queue
tail -f "$w/e46-owls-queue.log"
```

The launcher tests the hard memory cap in a separate small service, stages committed sampler blobs, builds a monotonic clock in scratch and starts the persistent service. A failed pilot prevents production. No agent session is required after launch. The staged fit script stays fixed throughout the queue.

- Pause after the active fit with `touch "$w/pause"`. Remove that flag to resume.
- Stop immediately with `systemctl --user stop e46-owls-queue`. Re-run `bash "$d/start.sh"` to resume from completed checkpoints. An interrupted directory without a checkpoint is excluded.
- Start times, gates, retries, exit status and paths are in the service log. Each attempt directory under `jobs/` contains an R log, load samples and a decision record. Timed fits include marks and summaries. The top-level JSON for each job is the atomic checkpoint. Cap events are recorded in `alerts` and deferred without a cap increase.
- An accepted job must clear the gate, show no new unit or app high, max, OOM, stalls or unit swap, and use at least 97% CPU per elapsed fit second for timed runs. A rate over 100 host allocation stalls per second is also flagged. The first reference attempt used a cumulative threshold of 100 stalls. It was discarded and rerun after this duration bias was identified. From the third production attempt under v4, app.slice swap must remain below 256 MiB. Allow up to 16 MiB increase per sample and up to 64 MiB growth over the attempt (sum of positive increments). Any violation excludes the attempt and triggers a ten-minute cooldown, and three consecutive violations set the pause flag and write an alert. Earlier attempts used zero tolerance for app swap growth and a 95% CPU threshold. Both early production attempts remain excluded. Direct scans exceeding 64 MiB in app.slice or 16 MiB in the unit per sample cause a retry. This replaces the initial zero threshold for any direct scan after the first, excluded production attempt (see RESULTS.md). The start gate includes load below 64 on 80 logical CPUs, guard age at most 150 seconds, guard OK, no stopped entries and at most 18 measured compute cores. The two required memory thresholds are checked before starting R and before releasing the loaded sampler. During fits the queue samples every 10 seconds and at exit. A noisy attempt waits ten minutes and repeats with unchanged seeds, up to three attempts. The unit terminates a fit on a local high or max event and defers it. The queue never adjusts shared limits or processes.
- ED v5 applies only to the remaining H fits at 4,000, replications 2 and 3. It replaces the 256 MiB ceiling with a strict 512 MiB ceiling and requires at most 4 MiB cumulative positive shared swap increments during the prior ten minutes. A fresh window is logged in `prestart.csv` for each fit. The 16 MiB step, 64 MiB growth, 97% CPU, zero unit swap and three-strike rules continue. Three hours continuously at or above 512 MiB triggers a pause and alert.
- PSI files are unavailable here. The raw logs retain memory events, direct reclaim and page counters, allocation stalls, swap, host load, guard state and memory at both levels.

## Rebuilding outputs

After the last checkpoint, run the following serially in a single service.

```bash
bash "$d/unit.sh" report bash "$d/report.sh"
tail -f "$w/e46-owls-report.log"
```

The collector verifies timing marks and RNG and data hashes against the scratch files. The table and figure scripts can also run from the compact CSV files alone. For provenance, the unchanged Onizuka source is pinned at SHA-256 `58e073e2da8297ff6bacfcf598252c2a429cbd9e276252b4522f910185633553`. The October driver from the laptop records (recovered by HQ) hashes to `c3f03cf97cc848ce92256bbdad8c2a827b9e619a04bd58c1ef7b17da9cf3a5ee` with CRLF restored. It is used only to recover the protocol.

Run `check.py` through the same wrapper to audit the compact CSVs independently. It uses only the Python standard library. The report service already runs it and saves `checks.txt`. The optional `table_preview.tex` demonstrates the table body inside a six-column booktabs tabular. The primitive input alias in that file avoids a misplaced noalign error on this host when a normal LaTeX input command is immediately followed by bottomrule. The compiled preview is included.
