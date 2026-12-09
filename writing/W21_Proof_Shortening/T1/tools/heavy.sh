#!/usr/bin/env bash
# W21 / T1: run ONE heavy Lean job at a time (HQ RAM rule, 2026-12-09).
#
# usage:  bash heavy.sh <command> [args...]
# example: bash heavy.sh lake env lean BQTF/RandLam/Shells.lean
#
# Heavy jobs are: a `lake build` of any target, and `lake env lean` on Main.lean, Shells.lean,
# Localization.lean or Denominator.lean. T1 may run one of them at a time, and only when the PC
# has at least 6 GB of free RAM. This script waits for the T1 lock and for the RAM, runs the
# command in the current directory, and frees the lock when the command ends.
LOCK="$HOME/lean-build/w21/T1/heavy.lock"
MIN_GB=6

free_gb() {
  powershell -NoProfile -Command \
    "[int][math]::Floor((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1MB)" \
    2>/dev/null | tr -d '\r'
}

while ! mkdir "$LOCK" 2>/dev/null; do
  # A lock whose holder is gone, or that is older than 90 minutes, is stale.
  pid=$(cat "$LOCK/pid" 2>/dev/null)
  age=$(( $(date +%s) - $(stat -c %Y "$LOCK" 2>/dev/null || date +%s) ))
  if { [ -n "$pid" ] && ! kill -0 "$pid" 2>/dev/null; } || [ "$age" -gt 5400 ]; then
    rm -rf "$LOCK"
    continue
  fi
  sleep 15
done
echo $$ > "$LOCK/pid"
echo "$(date '+%F %T') $(pwd) :: $*" > "$LOCK/what"
trap 'rm -rf "$LOCK"' EXIT

while :; do
  g=$(free_gb)
  [ -z "$g" ] && break
  [ "$g" -ge "$MIN_GB" ] && break
  echo "heavy.sh: free RAM is ${g} GB (< ${MIN_GB} GB); waiting" >&2
  sleep 30
done

"$@"
