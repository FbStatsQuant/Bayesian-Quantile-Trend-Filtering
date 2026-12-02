# E-01 watchdog and runner wait fix (HQ ruling 2026-11-30)

> Note (2026-12-02): the E-01 ops pipeline, the 21:00 CT watchdog and the PC puller all ran from Owls. Owls down since 2026-12-02; this is not running on the PC.

## Why
On 2026-11-28 and 2026-11-29 the PC pulls succeeded, but the E-01 ops runner ended its turn after the PC child's first progress message ("the pull is running in the background"). It was never woken when the child finished, so no PC report was saved, the cleaner did not run and nothing alerted. Two days were lost silently. The 11-30 run worked end to end.

## Changes
1. **Watchdog.** [e01_watchdog.sh](e01_watchdog.sh) is Owls-local and read-only (no NOTS connection, no writes). It prints `OK ...` when today's `ops/logs/<YYYYMMDD>-*-daily.log` exists and `ALERT ...` otherwise, naming any PC report saved today and the last daily log. T3 scheduled task `scheduled-task:5ba6ed1d-cb15-4319-89b4-4132fcc70d48` runs it daily at 21:00 CT in its own thread (fresh session). On ALERT it sends `NOTS cleaner ALERT (<date>): <line>` to HQ and the Engineering head, unless the ops runner thread still has an active run (a long pull).
   Tested: OK on 11-30 (`20261130-190112-daily.log`); ALERT path on a copy with no log for today.
2. **Runner wait fix**, in the gitignored `ops/CLAUDE.md`, step 1 (the old copy is `ops/backup/CLAUDE.md.20261130-preWatchdog`). The runner no longer ends its turn after starting the PC child. It calls `t3_thread_wait` (PC environment, `untilDelegatedWorkSettled` true, 10-min timeout, repeated) and reads the child's latest message. It accepts that message only when it holds a code block with a `PULL-REPORT start` line, and waits again on a progress message. After 3 h 45 min in total it saves what it has, and the cleaner turns a missing `PULL-REPORT end` into an ALERT.
   Checked: `t3_thread_wait` across environments on the finished 11-30 PC thread returns its final run (`resultRun` = run 2).
