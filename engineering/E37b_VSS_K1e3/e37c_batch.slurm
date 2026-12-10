#!/bin/bash
#SBATCH --job-name=bqtf-e37c
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=6G
#SBATCH --time=08:00:00
#SBATCH --output=logs/%x_%A_%a.out
# E37b VS/S interior, kappa 1e-3, H+P2 only (runner = E37 e37_run.R unchanged) (Felipe 12-10 via HQ). One e37_run.R task (one method) per array element, 1 CPU, single-threaded BLAS.
# E37c rerun after the tau-clobber fix: 120 tasks, H+P2 kappa 1e-2 AND 1e-3 on VS and S x 3 noise x n {500, 1000} x 5 tau, seed 1. 6 GB, 8 h (the cycle limit for Onizuka).
# Submit from the run folder (code/ = e35_stage.sh snapshot):  sbatch --array=1-120 e37c_batch.slurm e37c_manifest_fix.csv out
set -uo pipefail
if [ "${SLURM_ARRAY_TASK_COUNT:-0}" -gt 500 ]; then echo "E29 violation" >&2; exit 2; fi
R=$(pwd); MAN=${1:?manifest}; OUT=${2:?outdir}; i=${SLURM_ARRAY_TASK_ID:?}
scratch=/scratch/$USER/BQTF/tmp/e35_${SLURM_ARRAY_JOB_ID:?}_$i
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR" "$R/$OUT"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
unset E31_CFG_OVERLAY
echo "[$(date -Is)] host=$(hostname) job=${SLURM_ARRAY_JOB_ID}_$i manifest=$MAN"
Rscript --vanilla $R/code/engineering/E37_VS_S_k1e2/e37_run.R $R/code $R/$MAN $R/$OUT $i
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
