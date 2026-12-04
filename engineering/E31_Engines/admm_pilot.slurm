#!/bin/bash
#SBATCH --job-name=e31_admm_pilot
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=02:00:00
#SBATCH --array=1-270
#SBATCH --output=logs/%x_%A_%a.out
# E31 ADMM pilot (E33, before the cycle; HQ P7b spec as in config_cycle.R: 25-point grid exp(seq(0, 12, by = 0.5)), df_tol = 1e-6 (500/n)^2,
# discard on any grid failure). Design: n 500, 1000, 2000 x VS, S x Normal, Beta, Mixed x the 5 taus x seeds 1, 2, 3 = 270 tasks, in
# admm_pilot_indices.txt (global task_grid indices of the ADMM arm, 1-9000; lines 1-90 are n = 500, 91-180 n = 1000, 181-270 n = 2000).
# Measures the wall time per fit by n (for the cycle time limits), the share of picks at the top of the grid with df > 0 (fallback-grid
# trigger, HQ decides) and the failure / discard rate. Reader: admm_pilot_read.R.
# The time limit is deliberately generous (no ADMM time has been measured at n > 500; a grid point that fails at 5,000 PIQP iterations is
# retried at 50,000). Estimated cost 1-3 core-hours (unmeasured; see CYCLE_DRIVER.md section 6).
# E29: 270 tasks (at most 500; guard below). Submit from the run folder:  sbatch admm_pilot.slurm RUN_DIR [INDICES_FILE]
set -uo pipefail
if [ "${SLURM_ARRAY_TASK_COUNT:-0}" -gt 500 ]; then echo "E29 violation: array of ${SLURM_ARRAY_TASK_COUNT} tasks > 500" >&2; exit 2; fi
R=${1:?RUN_DIR}; IDX=${2:-admm_pilot_indices.txt}; i=${SLURM_ARRAY_TASK_ID:?}
INDEX=$(sed -n "${i}p" "$IDX"); [ -n "$INDEX" ] || { echo "no index on line $i of $IDX" >&2; exit 2; }
scratch=$HOME/BQTF/tmp/${SLURM_ARRAY_JOB_ID:?}_$i
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
echo "[$(date -Is)] host=$(hostname) job=${SLURM_ARRAY_JOB_ID}_$i index=$INDEX run=$R overlay=${E31_CFG_OVERLAY:-none}"
Rscript --vanilla $R/code/E31_Engines/worker_admm_cycle.R $R $INDEX
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
