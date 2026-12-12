#!/bin/bash
# E48: build the run snapshot code/ FROM GIT (committed blobs) and write code/SHA256SUMS (pattern: e45_stage.sh). Pure git + copies, no R:
# safe on a login node. REV = WORKTREE copies the working tree instead (local tests on Owls only, never for a production run).
# Usage: bash engineering/E48_Growth_Rerun/e48_stage.sh <repo root> <destination code/ folder> [REV, default HEAD]
set -euo pipefail
R="$1"; D="$2"; REV="${3:-HEAD}"
put() { mkdir -p "$D/$(dirname "$2")"
  if [ "$REV" = WORKTREE ]; then cp "$R/$1" "$D/$2"; else git -C "$R" show "$REV:$1" > "$D/$2"; fi; }
put engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R method/individual/Individual_Sampler_PMALA_Augmented_h.R   # H
put engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp method/individual/prox_admm_metric.cpp            # the H01 kernel (E33/E45)
put method/joint/prox_box_metric.cpp method/joint/prox_box_metric.cpp                                          # IPM fallback (load_prox_cpp)
put engineering/E_T21_Harness/harness_priors.R engineering/E_T21_Harness/harness_priors.R
put engineering/E33_Air_Sampler/air_run.R engineering/E33_Air_Sampler/air_run.R
put applications/Growth/data/fdgs.csv applications/Growth/data/fdgs.csv
put applications/Growth/data/README.txt applications/Growth/data/README.txt
E=engineering/E48_Growth_Rerun
for f in gibbs_grp.R e48_common.R e48_run.R e48_read.R e48_lms.R e48_batch.slurm e48_lms.slurm e48_read.slurm e48_manifest.csv e48n_manifest.csv \
         reference/README.txt reference/extract_curves.py reference/paper_lms_boys.csv reference/paper_lms_girls.csv \
         reference/paper_pmala_boys.csv reference/paper_pmala_girls.csv; do put $E/$f $E/$f; done
grep -q "E-T21 H01" "$D/method/individual/prox_admm_metric.cpp" || { echo "not the H01 kernel" >&2; exit 1; }
( cd "$D" && printf '%s\n' "a8b888f01fd3f8ac2ff89a15229d663b  method/individual/Individual_Sampler_PMALA_Augmented_h.R" | md5sum -c --quiet - ) \
  || { echo "H differs from the frozen harness sampler" >&2; exit 1; }
echo "# E48 snapshot of $(if [ "$REV" = WORKTREE ]; then echo "WORKTREE $(git -C "$R" rev-parse HEAD)"; else git -C "$R" rev-parse "$REV"; fi)" > "$D/SNAPSHOT"
( cd "$D" && find . -type f ! -name SHA256SUMS | LC_ALL=C sort | sed 's|^\./||' | tr '\n' '\0' | xargs -0 sha256sum > SHA256SUMS )
