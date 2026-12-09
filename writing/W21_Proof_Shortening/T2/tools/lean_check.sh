#!/usr/bin/env bash
# W21 / T2: run one Lean job under the PC's RAM rule (HQ, 2026-12-09).
#   - T2 may run one heavy Lean job at a time: this script takes a lock shared by the whole team.
#   - A job starts only when free RAM is at least 6 GB.
# Usage: bash lean_check.sh <worker folder> <lake arguments...>
#   bash lean_check.sh opusE env lean BQTF/RandLamJoint/Main.lean
#   bash lean_check.sh opusE build BQTF.RandLamJoint.Final
# It runs `lake <arguments>` in ~/lean-build/w21/T2/<worker folder>/lean and returns lake's exit code.
# If HQ's watchdog kills the job (see ~/lean-build/w21/ram_watchdog.log), run the same command again.
set -u
W="$1"; shift
export PATH="$HOME/.elan/bin:$PATH"
LOCK="$HOME/lean-build/w21/T2/LEAN_LOCK"
free_gb() { powershell -NoProfile -Command "[math]::Floor((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1MB)" | tr -d '\r'; }
while ! mkdir "$LOCK" 2>/dev/null; do
  # A lock older than 120 minutes is left over from a job that died.
  if [ -n "$(find "$LOCK" -maxdepth 0 -mmin +120 2>/dev/null)" ]; then rm -rf "$LOCK"; continue; fi
  sleep 20
done
trap 'rm -rf "$LOCK"' EXIT
echo "$W: lake $*" > "$LOCK/owner"
while [ "$(free_gb)" -lt 6 ]; do sleep 30; done
cd "$HOME/lean-build/w21/T2/$W/lean" || exit 2
lake "$@"
