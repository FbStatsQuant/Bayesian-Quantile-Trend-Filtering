#!/bin/bash
#SBATCH --job-name=e33_admm_solver
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=02:00:00
#SBATCH --array=1-414
#SBATCH --output=logs/%x_%A_%a.out
# E33 follow-up (HQ O17/E34 GO): PIQP solver-variant test on the ADMM pilot's failed grid points, with the agreement sample, the top-of-grid check
# (a) and the provisional picks (b). Pre-registered acceptance rule: ADMM_SOLVER_TEST_README.md. Reader: admm_solver_test_read.R.
# 414 tasks = 108 discarded pilot fits x (i, ii, iii) + 30 kept fits x (ref, ii, iii); the manifest is rebuilt by each task from
# admm_pilot_summary/per_task.csv and must have exactly SLURM_ARRAY_TASK_COUNT rows. Reads admm_pilot/ (read only), writes admm_solver_test/.
# Cost: expected 6-10 core-h, worst about 16; wall under 1 h once running (longest task about 25 min).
# E29: 414 tasks (at most 500; guard below). Submit from the ENG run folder:  sbatch admm_solver_test.slurm RUN_DIR
set -uo pipefail
if [ "${SLURM_ARRAY_TASK_COUNT:-0}" -gt 500 ]; then echo "E29 violation: array of ${SLURM_ARRAY_TASK_COUNT} tasks > 500" >&2; exit 2; fi
R=${1:?RUN_DIR}; i=${SLURM_ARRAY_TASK_ID:?}
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
echo "[$(date -Is)] host=$(hostname) job=${SLURM_ARRAY_JOB_ID:-}_$i run=$R"
Rscript --vanilla $R/code/E31_Engines/admm_solver_test.R $R $i
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
