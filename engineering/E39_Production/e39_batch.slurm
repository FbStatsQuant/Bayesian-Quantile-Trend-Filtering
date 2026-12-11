#!/bin/bash
#SBATCH --job-name=bqtf-e39
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=01:00:00
#SBATCH --output=logs/%x_%A_%a.out
# E39 production (HQ 12-11): ours (H+P2, kappa 1e-3) on VS/S and all four methods on air, n <= 2000. Runner = e39_run.R (frozen data only).
# Array id = manifest row. Submitted by the refill driver in chunks of <= 100 (E29: <= 500 per array). From the E39 run folder:
#   sbatch --array=LO-HI e39_batch.slurm <manifest> out
# 4 GB: ours peaks at 1.7 GB (n = 2000), Onizuka banded at n = 2000 < 1 GB, ADMM < 0.5 GB. 1 h: ours n = 2000 max 21 min (E35b/E38).
set -uo pipefail
if [ "${SLURM_ARRAY_TASK_COUNT:-0}" -gt 500 ]; then echo "E29 violation" >&2; exit 2; fi
R=$(pwd); MAN=${1:?manifest}; OUT=${2:?outdir}; i=${SLURM_ARRAY_TASK_ID:?}
scratch=/scratch/$USER/BQTF/tmp/e39_${SLURM_ARRAY_JOB_ID:?}_$i
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR" "$R/$OUT"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
unset E31_CFG_OVERLAY
echo "[$(date -Is)] host=$(hostname) job=${SLURM_ARRAY_JOB_ID}_$i manifest=$MAN"
Rscript --vanilla $R/code/engineering/E39_Production/e39_run.R $R/code $R/$MAN $R/$OUT $i $R/data_freeze
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
