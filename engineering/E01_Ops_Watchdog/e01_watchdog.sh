#!/bin/bash
# E-01 watchdog (HQ ruling 2026-11-30). Owls-local and read-only: no NOTS connection, no writes.
# Run at 21:00 CT. Prints ONE line: "OK ..." (exit 0) if today's E-01 daily log exists, else "ALERT ..." (exit 1).
# Background: on 11-28 and 11-29 the PC pulls succeeded but the ops runner was never woken when its PC child
# finished, so no report was saved, the cleaner never ran and nothing alerted. This catches any day without a daily log.
set -u
OPS=/home/fb31/Bayesian-Quantile-Trend-Filtering/ops
d=$(TZ=America/Chicago date +%Y%m%d)
f=$(ls -1 "$OPS"/logs/"$d"-*-daily.log 2>/dev/null | tail -1)
if [ -n "$f" ]; then echo "OK E-01 daily log present: $(basename "$f")"; exit 0; fi
rep=$(ls -1 "$OPS"/ledger/inbox/"$d"-*.txt 2>/dev/null | tail -1)
last=$(ls -1 "$OPS"/logs/*-daily.log 2>/dev/null | tail -1)
echo "ALERT no E-01 daily log for $(TZ=America/Chicago date +%F) by $(TZ=America/Chicago date +%H:%M) CT (PC report saved today: $([ -n "$rep" ] && basename "$rep" || echo none); last daily log: $([ -n "$last" ] && basename "$last" || echo none))"
exit 1
