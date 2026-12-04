#!/bin/bash
#SBATCH --job-name=bqtf-e31a-fs03s
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=02:30:00
#SBATCH --array=1-10
#SBATCH --output=logs/%x_%A_%a.out
# E31 Lead A: FS-03s, the SIGMA-LEARNED exactness test of P5 (E32) (fs03s_test.R; 10 tasks, one variant each). E29: <= 500 tasks; this array is 10.
# Runs against the shared-harness snapshot (READ ONLY): ~/BQTF/runs/E-T21-H-20261204/code (sampler sha256 0f6cc26d... = harness at 6dffccb, H01 kernel ce4cf22c...).
# Run folder ~/BQTF/runs/E-T21-E31A-20261204/ holds this file, fs03s_test.R, logs/ and fs03s/ (outputs). Submit from the run folder:
#   cd ~/BQTF/runs/E-T21-E31A-20261204 && sbatch fs03s.slurm
# Each task exits 0 iff its pre-registered gate passes (see the fs03s_test.R header).
set -uo pipefail
if [ "${SLURM_ARRAY_TASK_COUNT:-0}" -gt 500 ]; then echo "E29 violation: array of ${SLURM_ARRAY_TASK_COUNT} tasks > 500" >&2; exit 2; fi
R=$HOME/BQTF/runs/E-T21-E31A-20261204; CODE=$HOME/BQTF/runs/E-T21-H-20261204/code; i=${SLURM_ARRAY_TASK_ID:?}
S=$CODE/method/individual/Individual_Sampler_PMALA_Augmented_h.R; K=$CODE/method/individual/prox_admm_metric.cpp
sha256sum "$S" | grep -q '^0f6cc26dc9fca3c14212add11f549c648b6ef587b1543921261fe9cedb58def8 ' || { echo "harness sampler checksum mismatch"; exit 3; }
sha256sum "$K" | grep -q '^ce4cf22ca7a48e1dab5fb65aa52777687dcb57198f36449708f846f24c159ad1 ' || { echo "H01 kernel checksum mismatch"; exit 3; }
scratch=$HOME/BQTF/tmp/${SLURM_ARRAY_JOB_ID:?}_$i
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
cd $R
echo "[$(date -Is)] host=$(hostname) job=${SLURM_ARRAY_JOB_ID}_$i"
Rscript --vanilla $R/fs03s_test.R $CODE $R/fs03s $i
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
