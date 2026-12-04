#!/bin/bash
#SBATCH --job-name=bqtf-e31-diagnose
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=00:30:00
#SBATCH --output=logs/%x_%j.out
# E31 banded-vs-pinned HS diagnostics: Part 1 deterministic one-sweep block check (fixed theta replaces the theta draw in all samplers;
# both priors), Part 2 conditioning of the pinned dense theta draw on realistic n = 500 states. One task (E29: well under 500).
# Estimated cost 0.05-0.15 core-hours (two 1500-sweep banded runs at n = 500 plus dense eigen/solve and 2000 draws per arm).
# Submit from the run folder:  sbatch banded_diagnose.slurm
set -uo pipefail
R=$(pwd)
scratch=$HOME/BQTF/tmp/${SLURM_JOB_ID:?}_diag
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
echo "[$(date -Is)] host=$(hostname) job=${SLURM_JOB_ID}"
Rscript --vanilla $R/code/E31_Engines/banded_diagnose.R $R/code
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
