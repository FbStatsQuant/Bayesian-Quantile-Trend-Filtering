#!/bin/bash
#SBATCH --job-name=e31_onz_retry
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=6G
#SBATCH --time=02:00:00
#SBATCH --output=logs/%x_%A_%a.out
# E31 Onizuka retry of failed or missing tasks: INDICES_FILE has one global task index per line (retry_indices.txt from cycle_onizuka_read.R).
# Submit with the array sized to the file, at most 500 (E29):  sbatch --array=1-N cycle_retry.slurm RUN_DIR INDICES_FILE
# The time and memory are those of the largest batch (n = 2000, banded). A task whose attempt was killed may leave a worker.lock directory in its
# task folder: confirm the old job has ended, then remove that folder's worker.lock before retrying (the worker refuses a locked task).
set -uo pipefail
if [ "${SLURM_ARRAY_TASK_COUNT:-0}" -gt 500 ]; then echo "E29 violation: array of ${SLURM_ARRAY_TASK_COUNT} tasks > 500" >&2; exit 2; fi
R=${1:?RUN_DIR}; IDX=${2:?INDICES_FILE}; i=${SLURM_ARRAY_TASK_ID:?}
INDEX=$(sed -n "${i}p" "$IDX"); [ -n "$INDEX" ] || { echo "no index on line $i of $IDX" >&2; exit 2; }
scratch=$HOME/BQTF/tmp/${SLURM_ARRAY_JOB_ID:?}_$i
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
echo "[$(date -Is)] host=$(hostname) job=${SLURM_ARRAY_JOB_ID}_$i index=$INDEX run=$R overlay=${E31_CFG_OVERLAY:-none}"
Rscript --vanilla $R/code/E31_Engines/worker_onizuka_cycle.R $R $INDEX
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
