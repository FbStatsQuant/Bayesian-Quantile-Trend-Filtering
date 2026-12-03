#!/bin/bash
#SBATCH --job-name=bqtf-t21-h01
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=6G
#SBATCH --time=01:00:00
#SBATCH --output=logs/%x_%j.out
# E-T21 H01 (HQ GO 12-03): test 10 + far-breakpoint test + v1 impact check on the patched line_core. Submit from the run folder.
set -uo pipefail
R=$HOME/BQTF/runs/E-T21-H01-20261203
scratch=$HOME/BQTF/tmp/${SLURM_JOB_ID:?}
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
cd $R/code
echo "[$(date -Is)] host=$(hostname) job=$SLURM_JOB_ID"
Rscript --vanilla $R/h01_check.R $R/code $HOME/BQTF/runs/E-T21-P2-20261203/out
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
