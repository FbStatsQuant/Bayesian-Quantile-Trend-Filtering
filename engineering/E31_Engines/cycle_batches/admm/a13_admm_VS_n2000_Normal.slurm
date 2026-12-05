#!/bin/bash
#SBATCH --job-name=e31_adm_a13
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=01:00:00
#SBATCH --array=1-500
#SBATCH --output=logs/%x_%A_%a.out
# E31 ADMM cycle batch 13 of 18 (day 2): admm | VS | noise Normal | n = 2000 | all 5 taus x 100 seeds = 500 tasks
# (global task_grid indices 3001 to 3500 of config_cycle.R; solver variant (i), grid by n; frozen data required, cfg$data_freeze = "required").
# Time limit: from make_admm_batches.sh (ADMM_TIME_N500 / N1000 / N2000 = 00:30:00 / 00:45:00 / 01:00:00, HQ O17/E34). ADMM never discards at run time.
# E29: AT MOST 500 TASKS PER BATCH. This array has 500 tasks; the guard below refuses anything above 500.
# Submit from the run folder (code/, data_freeze/ and tasks/ live there):  sbatch a13_admm_VS_n2000_Normal.slurm   [RUN_DIR]
set -uo pipefail
if [ "${SLURM_ARRAY_TASK_COUNT:-0}" -gt 500 ]; then echo "E29 violation: array of ${SLURM_ARRAY_TASK_COUNT} tasks > 500" >&2; exit 2; fi
R=${1:-$(pwd)}; FIRST=3001; i=${SLURM_ARRAY_TASK_ID:?}; INDEX=$((FIRST + i - 1))
scratch=/scratch/$USER/BQTF/tmp/${SLURM_ARRAY_JOB_ID:?}_$i
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
echo "[$(date -Is)] host=$(hostname) job=${SLURM_ARRAY_JOB_ID}_$i index=$INDEX overlay=${E31_CFG_OVERLAY:-none}"
Rscript --vanilla $R/code/E31_Engines/worker_admm_cycle.R $R $INDEX
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
