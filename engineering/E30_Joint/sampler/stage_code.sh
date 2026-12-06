#!/bin/bash
# E30: build a run snapshot code/ from the repository (the layout harness_run.R and joint_run.R expect) and print the sha256 of each file.
# Usage: bash engineering/E30_Joint/sampler/stage_code.sh <repo root> <destination code/ folder>
set -euo pipefail
R="$1"; D="$2"
mkdir -p "$D/method/individual" "$D/method/joint" "$D/experiments/interior_quantiles/individual_nots_20261003/source"
cp "$R/engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R" "$D/method/individual/"
cp "$R/engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp" "$D/method/individual/"          # the H01 kernel (sha256 ce4cf22c...)
cp "$R/method/joint/prox_box_metric.cpp" "$R/method/joint/Joint_Sampler_PMALA_Augmented.R" "$D/method/joint/"
cp "$R/engineering/E30_Joint/sampler/prox_box_sqrt.cpp" "$R/engineering/E30_Joint/sampler/Joint_Sampler_Floored.R" "$D/method/joint/"
cp "$R/experiments/interior_quantiles/individual_nots_20261003/source/Individual_Sampler_PMALA_Augmented.R" \
   "$D/experiments/interior_quantiles/individual_nots_20261003/source/"                         # the paper's generator simulate_data
grep -q "E-T21 H01" "$D/method/individual/prox_admm_metric.cpp" || { echo "not the H01 kernel" >&2; exit 1; }
( cd "$D" && sha256sum method/individual/* method/joint/* experiments/interior_quantiles/individual_nots_20261003/source/* )
