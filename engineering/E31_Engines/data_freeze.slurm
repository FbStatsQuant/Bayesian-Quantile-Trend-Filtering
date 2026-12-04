#!/bin/bash
#SBATCH --job-name=e31_data_freeze
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=01:00:00
#SBATCH --array=1-18
#SBATCH --output=logs/%x_%A_%a.out
# E33 data freeze for the Sunday cycle (prepare only; submit on HQ's go). 18 tasks, one per (baseline, noise, n) cell; each writes the 100
# responses (seeds 1:100) and the 5 truth curves of its cell to RUN_DIR/data_freeze/<baseline>/<noise>/n_NNNN.rds, after checking for every
# (seed, tau) that the paper's simulate_data and the workers' simulate_extreme agree exactly (9,000 datasets in all). See data_freeze.R.
# Generator: the paper's file, staged as code/interior_source/Individual_Sampler_PMALA_Augmented.R (repo path
# experiments/interior_quantiles/individual_nots_20261003/source/); its sha256 is pinned below and checked.
# Cost: under 1 core-hour (dominated by the Mixed noise, n uniroot calls per tau); storage about 17 MB. Then run data_freeze_check.R.
# E29: 18 tasks (at most 500; guard below). Submit from the run folder:  sbatch data_freeze.slurm RUN_DIR
set -uo pipefail
if [ "${SLURM_ARRAY_TASK_COUNT:-0}" -gt 500 ]; then echo "E29 violation: array of ${SLURM_ARRAY_TASK_COUNT} tasks > 500" >&2; exit 2; fi
R=${1:?RUN_DIR}; i=${SLURM_ARRAY_TASK_ID:?}
GEN_SRC=$R/code/interior_source/Individual_Sampler_PMALA_Augmented.R
GEN_SHA=300d2b6678771f03aa281d41e82d0056b2735572e563748033c782f05c74d324
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
echo "[$(date -Is)] host=$(hostname) job=${SLURM_ARRAY_JOB_ID:-}_$i cell=$i run=$R"
Rscript --vanilla $R/code/E31_Engines/data_freeze.R $R $i $GEN_SRC $GEN_SHA
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
