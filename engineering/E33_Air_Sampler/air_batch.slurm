#!/bin/bash
#SBATCH --job-name=bqtf-e33-air
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=12G
#SBATCH --time=08:00:00
#SBATCH --output=logs/%x_%A_%a.out
# E33 air pilot (PILOT_PLAN.md). One air_run.R task (one chain) per array element, 1 CPU, single-threaded BLAS.
# --mem / --time are the SPod (n = 8,640) values from the PC probe with margin (PILOT_PLAN.md section 2); the simulation tasks use far less,
# and the ED may submit them as a separate array with --mem=2G --time=01:00:00 on the sbatch line.
# Submit from the run folder (code/ = stage_code.sh snapshot, the manifest beside it):
#   sbatch --array=1-N air_batch.slurm MANIFEST.csv OUTDIR
set -uo pipefail
R=$(pwd); MAN=${1:?manifest}; OUT=${2:?outdir}; i=${SLURM_ARRAY_TASK_ID:?}
scratch=/scratch/$USER/BQTF/tmp/${SLURM_ARRAY_JOB_ID:?}_$i
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR" "$R/$OUT"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
echo "[$(date -Is)] host=$(hostname) job=${SLURM_ARRAY_JOB_ID}_$i manifest=$MAN"
Rscript --vanilla $R/code/engineering/E33_Air_Sampler/air_run.R $R/code $R/$MAN $R/$OUT $i
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
