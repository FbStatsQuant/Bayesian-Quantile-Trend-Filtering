#!/bin/bash
#SBATCH --job-name=bqtf-e31-bandunit
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=8G
#SBATCH --time=01:00:00
#SBATCH --output=logs/%x_%j.out
# E31 banded Onizuka unit checks: band checks (i), conditional-draw test (ii), smoke (iii), timing (iv). One task (E29: well under 500).
# Estimated cost 0.3-0.5 core-hours (the n = 2000 dense solves and the pinned timing at n = 1000 and 2000 dominate).
# Submit from the run folder:  sbatch banded_unit_checks.slurm
set -uo pipefail
R=$(pwd)
scratch=$HOME/BQTF/tmp/${SLURM_JOB_ID:?}_unit
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
echo "[$(date -Is)] host=$(hostname) job=${SLURM_JOB_ID}"
Rscript --vanilla $R/code/E31_Engines/banded_unit_checks.R $R/code
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
