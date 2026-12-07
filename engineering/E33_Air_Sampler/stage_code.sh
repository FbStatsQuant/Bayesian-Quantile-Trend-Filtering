#!/bin/bash
# E33: build a run snapshot code/ FROM GIT at a commit (the layout air_run.R and harness_run.R expect) and print the sha256 of each file.
# Files are written from the committed blobs (git show REV:path), so the snapshot is byte-identical on every OS (no CRLF conversion of the
# SPod CSV on Windows checkouts). Pure git + copies, no R: safe on a login node. Pattern: engineering/E30_Joint/sampler/stage_code.sh.
# Usage: bash engineering/E33_Air_Sampler/stage_code.sh <repo root> <destination code/ folder> [REV, default HEAD]
set -euo pipefail
R="$1"; D="$2"; REV="${3:-HEAD}"
ARC=experiments/air_simulation/onizuka_laplace_20261023/attempt_20261023T171713_511660
put() { mkdir -p "$D/$(dirname "$2")"; git -C "$R" show "$REV:$1" > "$D/$2"; }   # put <repo path> <snapshot path>
put engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R method/individual/Individual_Sampler_PMALA_Augmented_h.R   # H
put engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp method/individual/prox_admm_metric.cpp            # the H01 kernel
put method/joint/prox_box_metric.cpp method/joint/prox_box_metric.cpp                                          # IPM fallback (load_prox_cpp)
G=experiments/interior_quantiles/individual_nots_20261003/source/Individual_Sampler_PMALA_Augmented.R; put $G $G   # simulate_data (parity)
for f in harness_priors.R harness_run.R; do put engineering/E_T21_Harness/$f engineering/E_T21_Harness/$f; done
for f in e18_common.R e18_prepare_spod.R table2_offsets.csv table2_data_sha256.csv results_a0_n/spod_curves.csv; do
  put engineering/E18_Air_Refit/$f engineering/E18_Air_Refit/$f; done                                         # spod_curves: published Fig. 3
for f in air_run.R air_read.R parity_check.R spod_probe.R test_air_spod_path.R; do put engineering/E33_Air_Sampler/$f engineering/E33_Air_Sampler/$f; done
put $ARC/results.rds $ARC/results.rds
put "applications/Air Quality/S08_2018-06-15.csv" "applications/Air Quality/S08_2018-06-15.csv"
grep -q "E-T21 H01" "$D/method/individual/prox_admm_metric.cpp" || { echo "not the H01 kernel" >&2; exit 1; }
( cd "$D" && printf '%s\n' "4e4dd9fccd4bb83df3905cafb1b4260358069b6b5b9d982aa45ec4412397e9ba  $ARC/results.rds" \
  "6086e8bdc1260cb90ca9250262aa7fc612a5e6e2d91490b7696f3e44f95cd7c3  applications/Air Quality/S08_2018-06-15.csv" | sha256sum -c --quiet - ) \
  || { echo "input sha256 mismatch" >&2; exit 1; }
echo "# E33 snapshot of $(git -C "$R" rev-parse "$REV")" > "$D/SNAPSHOT"
( cd "$D" && find . -type f ! -name SHA256SUMS | LC_ALL=C sort | sed 's|^\./||' | tr '\n' '\0' | xargs -0 sha256sum | tee SHA256SUMS )
