#!/bin/bash
# E39: build the run snapshot code/ FROM GIT (committed blobs, git show) and write code/SHA256SUMS. Pure git + copies, no R.
# Usage: bash engineering/E39_Production/e39_stage.sh <repo root> <destination code/ folder> [REV]
# The four E31 engine files must equal the restaged production cycle snapshots (check on NOTS with e39_check_engines.sh).
set -euo pipefail
R="$1"; D="$2"; REV="${3:-HEAD}"
put() { mkdir -p "$D/$(dirname "$2")"; git -C "$R" show "$REV:$1" > "$D/$2"; }
put engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R method/individual/Individual_Sampler_PMALA_Augmented_h.R
put engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp method/individual/prox_admm_metric.cpp
put method/joint/prox_box_metric.cpp method/joint/prox_box_metric.cpp
put engineering/E_T21_Harness/harness_priors.R engineering/E_T21_Harness/harness_priors.R
put engineering/E33_Air_Sampler/air_run.R engineering/E33_Air_Sampler/air_run.R
for f in config_cycle.R common_cycle.R qtf_lp_ebic_cycle.R BQTF-function_banded.R; do put engineering/E31_Engines/$f engineering/E31_Engines/$f; done
for f in e39_run.R e39_air_freeze.R; do put engineering/E39_Production/$f engineering/E39_Production/$f; done
for f in e18_common.R table2_offsets.csv table2_data_sha256.csv; do put engineering/E18_Air_Refit/$f engineering/E18_Air_Refit/$f; done
put experiments/air_simulation/drivers/individual_air_sim.R experiments/air_simulation/drivers/individual_air_sim.R
put experiments/air_simulation/onizuka_laplace_20261023/attempt_20261023T171713_511660/results.rds experiments/air_simulation/onizuka_laplace_20261023/attempt_20261023T171713_511660/results.rds
grep -q "E-T21 H01" "$D/method/individual/prox_admm_metric.cpp" || { echo "not the H01 kernel" >&2; exit 1; }
echo "# E39 snapshot of $(git -C "$R" rev-parse "$REV")" > "$D/SNAPSHOT"
( cd "$D" && find . -type f ! -name SHA256SUMS | LC_ALL=C sort | sed 's|^\./||' | tr '\n' '\0' | xargs -0 sha256sum > SHA256SUMS )
