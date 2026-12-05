#!/bin/bash
#SBATCH --job-name=e31_onz_b13
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=00:20:00
#SBATCH --array=1-500
#SBATCH --output=logs/%x_%A_%a.out
# E31 Onizuka cycle batch 13 of 36: lap | VS | noise Normal | n = 1000 | all 5 taus x 100 seeds = 500 tasks
# (global task_grid indices 10501 to 11000 of config_cycle.R; see CYCLE_DRIVER.md). Implementation expected by these time limits: banded.
# E29: AT MOST 500 TASKS PER BATCH. This array has 500 tasks; the guard below refuses anything above 500.
# One batch in flight at a time: submit the next only after this one has finished and all its tasks have a SUCCESS marker (cycle_driver.sh).
# Submit from the run folder (code/ and tasks/ live there):  sbatch b13_lap_VS_n1000_Normal.slurm   [RUN_DIR]
set -uo pipefail
if [ "${SLURM_ARRAY_TASK_COUNT:-0}" -gt 500 ]; then echo "E29 violation: array of ${SLURM_ARRAY_TASK_COUNT} tasks > 500" >&2; exit 2; fi
R=${1:-$(pwd)}; FIRST=10501; i=${SLURM_ARRAY_TASK_ID:?}; INDEX=$((FIRST + i - 1))
scratch=/scratch/$USER/BQTF/tmp/${SLURM_ARRAY_JOB_ID:?}_$i
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
export E31_EXPECT_IMPL=banded
echo "[$(date -Is)] host=$(hostname) job=${SLURM_ARRAY_JOB_ID}_$i index=$INDEX overlay=${E31_CFG_OVERLAY:-none}"
Rscript --vanilla $R/code/E31_Engines/worker_onizuka_cycle.R $R $INDEX
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
