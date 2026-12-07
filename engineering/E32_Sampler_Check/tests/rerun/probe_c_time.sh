#!/usr/bin/env bash
# E32 T1: TIMING PROBE ONLY (no gate read): a scratch copy of test_e30.R with section c's N = 2e5L set to N = 2e4L, run on the same snapshot,
# to project the full section-c wall time (reference generation and the per-state moves both scale ~linearly in N). Gate output ignored.
# Usage: bash probe_c_time.sh SNAP_CODE SCRATCH_DIR
set -euo pipefail
S="$1"; D="$2"; mkdir -p "$D"
src=../../../E30_Joint/tests/test_e30.R
awk 'BEGIN{c=0} /^if \(sec == "c"\) \{/{c=1} { if (c==1 && $0 ~ /N <- 2e5L/) { sub(/N <- 2e5L/, "N <- 2e4L"); c=2 } print }' "$src" > "$D/test_e30_probe_c.R"
diff "$src" "$D/test_e30_probe_c.R" || true
t0=$(date +%s); Rscript --vanilla "$D/test_e30_probe_c.R" "$S" c "$D/out" > "$D/probe_c.log" 2>&1 || true
echo "probe c (N = 2e4) wall_s=$(( $(date +%s) - t0 ))"; tail -3 "$D/probe_c.log"
