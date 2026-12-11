#!/bin/bash
#SBATCH --job-name=bqtf-e40
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=16G
#SBATCH --time=12:00:00
#SBATCH --output=logs/%x_%A_%a.out
# E40 n = 4000, kappa 1e-4, H+P2 only (Felipe 12-10 via HQ). Runner = E38 e38_run.R unchanged; 16 GB, 12 h (E38 n = 4000 sizing).
# 33 tasks: VS and S (3 noise x 5 tau) and air (3 tau), n = 4000, seed 1.
# Submit from the run folder:  sbatch --array=1-33 e40_batch.slurm e40_manifest.csv out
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
