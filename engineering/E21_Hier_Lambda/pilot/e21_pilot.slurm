#!/bin/bash
# E-21 first pilot (plan v4 §F.1 + V-a' + F.3; HQ-approved 2026-12-02). Submit as an array over task indices (see e21_pilot_tasks()):
#   RUN=$HOME/BQTF/runs/<run dir> sbatch --array=<indices> --output=$RUN/logs/%x_%A_%a.out e21_pilot.slurm
#SBATCH --job-name=bqtf-e21-pilot
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=01:30:00
set -uo pipefail
RUN=${RUN:?Set RUN to the run directory}
scratch=$HOME/BQTF/tmp/${SLURM_ARRAY_JOB_ID:?}_${SLURM_ARRAY_TASK_ID:?}
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR" "$RUN/out"
trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1
module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
cd "$RUN/code"
echo "[$(date -Is)] task=$SLURM_ARRAY_TASK_ID"
Rscript --vanilla "$RUN/code/engineering/E21_Hier_Lambda/pilot/e21_pilot_run.R" "$RUN/code" "$RUN/out" "$SLURM_ARRAY_TASK_ID"
rc=$?
echo "[$(date -Is)] exit=$rc"
exit $rc
