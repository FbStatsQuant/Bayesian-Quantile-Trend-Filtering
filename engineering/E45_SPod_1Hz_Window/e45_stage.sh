#!/bin/bash
# E45: build the run snapshot code/ FROM GIT (committed blobs) and write code/SHA256SUMS. = e39_stage.sh's file list (H, E33 air path,
# E31 engines) without the E39/E18 freeze files, plus the E45 folder. Pure git + copies, no R.
# Usage: bash engineering/E45_SPod_1Hz_Window/e45_stage.sh <repo root> <destination code/ folder> [REV]
set -euo pipefail
R="$1"; D="$2"; REV="${3:-HEAD}"
put() { mkdir -p "$D/$(dirname "$2")"; git -C "$R" show "$REV:$1" > "$D/$2"; }
put engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R method/individual/Individual_Sampler_PMALA_Augmented_h.R
put engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp method/individual/prox_admm_metric.cpp
put method/joint/prox_box_metric.cpp method/joint/prox_box_metric.cpp
put engineering/E_T21_Harness/harness_priors.R engineering/E_T21_Harness/harness_priors.R
put engineering/E33_Air_Sampler/air_run.R engineering/E33_Air_Sampler/air_run.R
for f in config_cycle.R common_cycle.R qtf_lp_ebic_cycle.R; do put engineering/E31_Engines/$f engineering/E31_Engines/$f; done
for f in e18_common.R table2_offsets.csv table2_data_sha256.csv; do put engineering/E18_Air_Refit/$f engineering/E18_Air_Refit/$f; done
E=engineering/E45_SPod_1Hz_Window
for f in e45_run.R e45_read.R e45_batch.slurm e45_read.slurm e45_manifest.csv e45b_manifest.csv e45c_manifest.csv data/spod_s08_2018-06-15_1310-1510_1hz.csv data/spod_s08_2018-06-15_1320-1410_1hz.csv data/e45c_subset.R data/grab_chunk.R data/SHA256SUMS; do put $E/$f $E/$f; done
grep -q "E-T21 H01" "$D/method/individual/prox_admm_metric.cpp" || { echo "not the H01 kernel" >&2; exit 1; }
echo "# E45 snapshot of $(git -C "$R" rev-parse "$REV")" > "$D/SNAPSHOT"
( cd "$D" && find . -type f ! -name SHA256SUMS | LC_ALL=C sort | sed 's|^\./||' | tr '\n' '\0' | xargs -0 sha256sum > SHA256SUMS )
