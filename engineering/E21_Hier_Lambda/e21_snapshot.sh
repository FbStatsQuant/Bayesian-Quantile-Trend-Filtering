#!/bin/bash
# Usage: bash e21_snapshot.sh EMPTY_SNAPSHOT_DIR COMMIT   (run inside the e21-hier-lambda worktree)
# Copies the sampler + E-21 files of COMMIT (must be HEAD) with git archive and writes run_manifest.dcf.
set -euo pipefail
(( $# == 2 )) || { echo 'Usage: e21_snapshot.sh EMPTY_SNAPSHOT_DIR COMMIT' >&2; exit 2; }
snapshot=$(realpath -e "$1")
[[ -d "$snapshot" && -z "$(ls -A "$snapshot")" ]]
cd "$(git rev-parse --show-toplevel)"
commit=$(git rev-parse --verify HEAD)
[[ "$commit" == "$2" ]]
[[ -z "$(git status --porcelain -- method engineering/E21_Hier_Lambda)" ]]
files=(
    method/individual/Individual_Sampler_PMALA_Augmented.R
    method/individual/prox_admm_metric.cpp
    method/joint/prox_box_metric.cpp
    engineering/E21_Hier_Lambda/e21_run.R
    engineering/E21_Hier_Lambda/e21.slurm
    engineering/E21_Hier_Lambda/fit.R
    engineering/E21_Hier_Lambda/fit_units_one.R
    engineering/E21_Hier_Lambda/fit_units.slurm
)
git archive "$commit" "${files[@]}" | tar -xf - -C "$snapshot"
for f in "${files[@]}"; do
    [[ "$(git hash-object --no-filters "$snapshot/$f")" == "$(git rev-parse "$commit:$f")" ]]
done
printf 'Commit: %s\nBranch: e21-hier-lambda\n' "$commit" > "$snapshot/run_manifest.dcf"
(cd "$snapshot" && find . -type f ! -name SHA256SUMS -print0 | sort -z | xargs -0 sha256sum > SHA256SUMS)
cat "$snapshot/run_manifest.dcf"
