#!/bin/bash
#SBATCH --job-name=bqtf-t21-rtg
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=01:00:00
#SBATCH --output=logs/%x_%j.out
set -uo pipefail
R=$HOME/BQTF/runs/E-T21-H-20261204; scratch=$HOME/BQTF/tmp/${SLURM_JOB_ID:?}
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache; mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1
Rscript --vanilla $R/checks/rtg_check.R $R/code; rc=$?; echo "exit=$rc"; exit $rc
