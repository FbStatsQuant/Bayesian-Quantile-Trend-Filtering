#!/usr/bin/env bash
# E32 T1: run one command with a 30-min wall cap, log to logs/NAME.log, write the exit code and wall time to logs/NAME.status.
# Usage: bash launch.sh NAME CMD...
NAME="$1"; shift
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1
t0=$(date +%s)
timeout 1800 "$@" > "logs/$NAME.log" 2>&1; rc=$?
echo "rc=$rc wall_s=$(( $(date +%s) - t0 ))" > "logs/$NAME.status"
