#!/bin/bash
#SBATCH --job-name=bqtf-t21-p3-h02
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=00:30:00
#SBATCH --output=logs/%x_%j.out
# E-T21 P3 lead: Astra-H H02 rerun of test 14 (accept-reject reference) on the fresh snapshot code_h01/ (v1 snapshot + H01-patched
# prox_admm_metric.cpp, 73256b9, sha256 ce4cf22c...; + the P3 sampler with the new test_p3). Submit from the run folder: sbatch p3_h02.slurm
set -euo pipefail
R=$HOME/BQTF/runs/E-T21-P3-20261203
scratch=$HOME/BQTF/tmp/${SLURM_JOB_ID:?}
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"
trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1
module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
cd $R/code_h01
echo "[$(date -Is)] host=$(hostname) job=$SLURM_JOB_ID"
Rscript --vanilla $R/p3_tests.R $R/code_h01 test_p3
echo "[$(date -Is)] exit=0"
