#!/bin/bash
# E33: build a run snapshot code/ from the repository at a commit (the layout air_run.R and harness_run.R expect) and print the sha256 of
# each file. Pure copies (no R): safe on a login node. Pattern: engineering/E30_Joint/sampler/stage_code.sh.
# Usage: bash engineering/E33_Air_Sampler/stage_code.sh <repo root> <destination code/ folder>
set -euo pipefail
R="$1"; D="$2"
ARC=experiments/air_simulation/onizuka_laplace_20261023/attempt_20261023T171713_511660
mkdir -p "$D/method/individual" "$D/method/joint" "$D/experiments/interior_quantiles/individual_nots_20261003/source" \
         "$D/engineering/E_T21_Harness" "$D/engineering/E18_Air_Refit" "$D/engineering/E33_Air_Sampler" "$D/$ARC" "$D/applications/Air Quality"
cp "$R/engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R" "$D/method/individual/"   # H (frozen)
cp "$R/engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp" "$D/method/individual/"                  # the H01 kernel
cp "$R/method/joint/prox_box_metric.cpp" "$D/method/joint/"                                                # IPM fallback (load_prox_cpp)
cp "$R/experiments/interior_quantiles/individual_nots_20261003/source/Individual_Sampler_PMALA_Augmented.R" \
   "$D/experiments/interior_quantiles/individual_nots_20261003/source/"                                    # simulate_data (parity check)
cp "$R/engineering/E_T21_Harness/harness_priors.R" "$R/engineering/E_T21_Harness/harness_run.R" "$D/engineering/E_T21_Harness/"
cp "$R/engineering/E18_Air_Refit/e18_common.R" "$R/engineering/E18_Air_Refit/e18_prepare_spod.R" \
   "$R/engineering/E18_Air_Refit/table2_offsets.csv" "$R/engineering/E18_Air_Refit/table2_data_sha256.csv" "$D/engineering/E18_Air_Refit/"
mkdir -p "$D/engineering/E18_Air_Refit/results_a0_n"
cp "$R/engineering/E18_Air_Refit/results_a0_n/spod_curves.csv" "$D/engineering/E18_Air_Refit/results_a0_n/"   # published Figure 3 curves (reader)
cp "$R/engineering/E33_Air_Sampler/air_run.R" "$R/engineering/E33_Air_Sampler/air_read.R" "$R/engineering/E33_Air_Sampler/parity_check.R" \
   "$R/engineering/E33_Air_Sampler/spod_probe.R" "$D/engineering/E33_Air_Sampler/"
cp "$R/$ARC/results.rds" "$D/$ARC/"
cp "$R/applications/Air Quality/S08_2018-06-15.csv" "$D/applications/Air Quality/"
grep -q "E-T21 H01" "$D/method/individual/prox_admm_metric.cpp" || { echo "not the H01 kernel" >&2; exit 1; }
echo "4e4dd9fccd4bb83df3905cafb1b4260358069b6b5b9d982aa45ec4412397e9ba  $ARC/results.rds" | (cd "$D" && sha256sum -c --quiet -) \
  || { echo "air archive sha256 mismatch" >&2; exit 1; }
( cd "$D" && find . -type f | LC_ALL=C sort | sed 's|^\./||' | tr '\n' '\0' | xargs -0 sha256sum )
