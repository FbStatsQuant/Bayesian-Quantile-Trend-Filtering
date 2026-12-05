#!/bin/bash
#SBATCH --job-name=bqtf-t21-h
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=02:00:00
#SBATCH --array=1-500
#SBATCH --output=logs/%x_%A_%a.out
# E-T21 shared harness batch (E31). E29: AT MOST 500 TASKS PER BATCH. The default array is 1-500; pass a smaller --array=1-N on the sbatch
# line for a smaller manifest (N <= 500). One BQTF batch in flight at a time (ED head serialises); 600-task cap shared with SMC.
# Submit from the run folder:  sbatch --array=1-N harness_batch.slurm MANIFEST.csv OUTDIR
set -uo pipefail
if [ "${SLURM_ARRAY_TASK_COUNT:-0}" -gt 500 ]; then echo "E29 violation: array of ${SLURM_ARRAY_TASK_COUNT} tasks > 500" >&2; exit 2; fi
R=$(pwd); MAN=${1:?manifest}; OUT=${2:?outdir}; i=${SLURM_ARRAY_TASK_ID:?}
scratch=/scratch/$USER/BQTF/tmp/${SLURM_ARRAY_JOB_ID:?}_$i
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
echo "[$(date -Is)] host=$(hostname) job=${SLURM_ARRAY_JOB_ID}_$i manifest=$MAN"
Rscript --vanilla $R/harness_run.R $R/code $R/$MAN $R/$OUT $i
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
