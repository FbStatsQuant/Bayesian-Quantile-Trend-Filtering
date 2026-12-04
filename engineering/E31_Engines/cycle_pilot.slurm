#!/bin/bash
#SBATCH --job-name=e31_onz_pilot
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=6G
#SBATCH --time=02:00:00
#SBATCH --array=1-72
#SBATCH --output=logs/%x_%A_%a.out
# E31 Onizuka pilot (before the cycle; HQ P7b): Laplace and HS x VS and S x n 500, 1000, 2000 x tau 0.05, 0.50, 0.95 x seeds 1, 2, Normal noise
# = 72 tasks (global indices in cycle_pilot_indices.txt). Records wall time per fit, the w^2 floor share, ESS of theta and sigma^2, for the
# time limits and for decision (d). Run it TWICE, in two separate run folders so that the results do not collide (see CYCLE_DRIVER.md):
#   X = 1..n:  RUN_DIR=pilot_index   (no overlay)
#   X = i/n:   RUN_DIR=pilot_unit    with E31_CFG_OVERLAY=code/E31_Engines/config_overlay_xunit.R exported before sbatch
# Estimated cost per run about 3.5 core-hours (n = 500: 24 fits x ~1 min; n = 1000: 24 x ~2.5 min; n = 2000: 24 x ~5.5 min; extrapolated for n >= 1000).
# E29: 72 tasks (at most 500; guard below). Submit:  sbatch cycle_pilot.slurm RUN_DIR [INDICES_FILE]   (INDICES_FILE default cycle_pilot_indices.txt)
set -uo pipefail
if [ "${SLURM_ARRAY_TASK_COUNT:-0}" -gt 500 ]; then echo "E29 violation: array of ${SLURM_ARRAY_TASK_COUNT} tasks > 500" >&2; exit 2; fi
R=${1:?RUN_DIR}; IDX=${2:-cycle_pilot_indices.txt}; i=${SLURM_ARRAY_TASK_ID:?}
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
