#!/bin/bash
#SBATCH --job-name=bqtf-e38
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=8G
#SBATCH --time=08:00:00
#SBATCH --output=logs/%x_%A_%a.out
# E38 kappa 1e-3 scaling (Felipe 12-10 via HQ). One e38_run.R task per array element, 1 CPU, single-threaded BLAS.
# 126 tasks: rows 1-60 n = 2000 (VS H+ONZ_HS, S H+ADMM; defaults 8 GB, 8 h); rows 61-126 n = 4000 incl. air (submit with --mem=16G --time=12:00:00).
# Submit from the run folder (code/ = e35_stage.sh snapshot):  sbatch --array=1-60 e38_batch.slurm e38_manifest.csv out ; sbatch --array=61-126 --mem=16G --time=12:00:00 e38_batch.slurm e38_manifest.csv out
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
Rscript --vanilla $R/code/engineering/E38_Scaling_k1e3/e38_run.R $R/code $R/$MAN $R/$OUT $i
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
