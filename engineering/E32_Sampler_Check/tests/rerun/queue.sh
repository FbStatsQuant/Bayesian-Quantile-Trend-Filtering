#!/usr/bin/env bash
# E32 T1: run the jobs in a job file (one per line: NAME CMD...), at most MAXP (default 4) at a time, each through launch.sh (30-min cap).
# A job counts as running while logs/NAME.log exists without logs/NAME.status (this includes jobs started by hand with launch.sh).
JOBS="$1"
running() { local c=0; for f in logs/*.log; do [ -e "$f" ] || continue; [ -e "${f%.log}.status" ] || c=$((c+1)); done; echo $c; }
while read -r name cmd; do
  [ -z "$name" ] && continue
  [ -e "logs/$name.status" ] && continue
  while [ "$(running)" -ge "${MAXP:-4}" ]; do sleep 10; done
  : > "logs/$name.log"; echo "[$(date +%T)] start $name"
  bash launch.sh "$name" $cmd &
  sleep 2
done < "$JOBS"
while [ "$(running)" -gt 0 ]; do sleep 10; done
echo "[$(date +%T)] all done"
