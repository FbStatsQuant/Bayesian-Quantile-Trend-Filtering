#!/bin/bash
# E35: build a run snapshot code/ FROM GIT at a commit and print the sha256 of each file. Pattern: engineering/E33_Air_Sampler/stage_code.sh
# (files written from the committed blobs with `git show REV:path`, so the snapshot is byte-identical on every OS). Pure git + copies, no R.
# Usage: bash engineering/E35_Air_Quick/e35_stage.sh <repo root> <destination code/ folder> [REV, default HEAD]
set -euo pipefail
R="$1"; D="$2"; REV="${3:-HEAD}"
ARC=experiments/air_simulation/onizuka_laplace_20261023/attempt_20261023T171713_511660
put() { mkdir -p "$D/$(dirname "$2")"; git -C "$R" show "$REV:$1" > "$D/$2"; }   # put <repo path> <snapshot path>
put engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R method/individual/Individual_Sampler_PMALA_Augmented_h.R   # H
put engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp method/individual/prox_admm_metric.cpp            # the H01 kernel
put method/joint/prox_box_metric.cpp method/joint/prox_box_metric.cpp                                          # IPM fallback (load_prox_cpp)
put engineering/E_T21_Harness/harness_priors.R engineering/E_T21_Harness/harness_priors.R
for f in e18_common.R table2_offsets.csv table2_data_sha256.csv; do put engineering/E18_Air_Refit/$f engineering/E18_Air_Refit/$f; done
put engineering/E33_Air_Sampler/air_run.R engineering/E33_Air_Sampler/air_run.R                                 # sourced (library part), not edited
for f in config_cycle.R qtf_lp_ebic_cycle.R; do put engineering/E31_Engines/$f engineering/E31_Engines/$f; done   # production ADMM engine
put experiments/air_simulation/drivers/individual_air_sim.R experiments/air_simulation/drivers/individual_air_sim.R   # simulate_air
put $ARC/results.rds $ARC/results.rds
for f in e35_run.R e35_parity.R e35_read.R; do put engineering/E35_Air_Quick/$f engineering/E35_Air_Quick/$f; done
grep -q "E-T21 H01" "$D/method/individual/prox_admm_metric.cpp" || { echo "not the H01 kernel" >&2; exit 1; }
( cd "$D" && printf '%s\n' "4e4dd9fccd4bb83df3905cafb1b4260358069b6b5b9d982aa45ec4412397e9ba  $ARC/results.rds" | sha256sum -c --quiet - ) \
  || { echo "input sha256 mismatch" >&2; exit 1; }
echo "# E35 snapshot of $(git -C "$R" rev-parse "$REV")" > "$D/SNAPSHOT"
( cd "$D" && find . -type f ! -name SHA256SUMS | LC_ALL=C sort | sed 's|^\./||' | tr '\n' '\0' | xargs -0 sha256sum | tee SHA256SUMS )
