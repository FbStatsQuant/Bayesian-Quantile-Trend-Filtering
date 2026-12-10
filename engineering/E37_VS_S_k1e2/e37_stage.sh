#!/bin/bash
# E37: build the run snapshot code/ FROM GIT (committed blobs, git show) and write code/SHA256SUMS. Pure git + copies, no R.
# Usage: bash engineering/E37_VS_S_k1e2/e37_stage.sh <repo root> <destination code/ folder> [REV]
set -euo pipefail
R="$1"; D="$2"; REV="${3:-HEAD}"
put() { mkdir -p "$D/$(dirname "$2")"; git -C "$R" show "$REV:$1" > "$D/$2"; }
put engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R method/individual/Individual_Sampler_PMALA_Augmented_h.R
put engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp method/individual/prox_admm_metric.cpp
put method/joint/prox_box_metric.cpp method/joint/prox_box_metric.cpp
put engineering/E_T21_Harness/harness_priors.R engineering/E_T21_Harness/harness_priors.R
put engineering/E33_Air_Sampler/air_run.R engineering/E33_Air_Sampler/air_run.R
for f in config_cycle.R common_cycle.R qtf_lp_ebic_cycle.R BQTF-function_banded.R; do put engineering/E31_Engines/$f engineering/E31_Engines/$f; done
put engineering/E37_VS_S_k1e2/e37_run.R engineering/E37_VS_S_k1e2/e37_run.R
grep -q "E-T21 H01" "$D/method/individual/prox_admm_metric.cpp" || { echo "not the H01 kernel" >&2; exit 1; }
echo "# E37 snapshot of $(git -C "$R" rev-parse "$REV")" > "$D/SNAPSHOT"
( cd "$D" && find . -type f ! -name SHA256SUMS | LC_ALL=C sort | sed 's|^\./||' | tr '\n' '\0' | xargs -0 sha256sum > SHA256SUMS )
