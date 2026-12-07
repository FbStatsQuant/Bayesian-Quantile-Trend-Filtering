#!/usr/bin/env bash
# E32 T1: build a read-only harness snapshot (the layout harness_run.R / rtg_check.R expect) from the repo files. Copies only; no edits.
# Usage: bash make_h_snapshot.sh REPO_ROOT SNAP_DIR
set -euo pipefail
R="$1"; S="$2"
mkdir -p "$S/method/individual" "$S/method/joint"
cp "$R/engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R" "$S/method/individual/"
cp "$R/engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp" "$S/method/individual/"   # H01 kernel, repo copy
cp "$R/method/joint/prox_box_metric.cpp" "$S/method/joint/"                                   # #includes the H01 kernel (load_prox_cpp compiles it first)
( cd "$S" && sha256sum method/individual/* method/joint/* )
