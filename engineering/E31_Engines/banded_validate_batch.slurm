#!/bin/bash
#SBATCH --job-name=bqtf-e31-bandval
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=01:00:00
#SBATCH --array=1-96
#SBATCH --output=logs/%x_%A_%a.out
# E31 banded-vs-pinned Onizuka validation, Layer 2: one chain per array task, 96 tasks (48 pinned + 48 banded; n = 500, 8000 sweeps).
# E29: AT MOST 500 TASKS PER BATCH. This array is 1-96 (the manifest has 96 rows); the guard below refuses anything above 500.
# One BQTF batch in flight at a time (ED head serialises, E28 hand-off with SMC). Estimated cost 6-10 core-hours (pinned ~7-9 min per
# chain at n = 500 per the audit; banded estimated 1-4 min); the 1 h limit is about 7x the pinned estimate.
# Submit from the run folder:  sbatch banded_validate_batch.slurm
set -uo pipefail
if [ "${SLURM_ARRAY_TASK_COUNT:-0}" -gt 500 ]; then echo "E29 violation: array of ${SLURM_ARRAY_TASK_COUNT} tasks > 500" >&2; exit 2; fi
R=$(pwd); MAN=banded_validate_manifest.csv; OUT=out_banded_validate; i=${SLURM_ARRAY_TASK_ID:?}
scratch=$HOME/BQTF/tmp/${SLURM_ARRAY_JOB_ID:?}_$i
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
echo "[$(date -Is)] host=$(hostname) job=${SLURM_ARRAY_JOB_ID}_$i manifest=$MAN"
Rscript --vanilla $R/code/E31_Engines/banded_validate_run.R $R/code $R/$MAN $R/$OUT $i
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
