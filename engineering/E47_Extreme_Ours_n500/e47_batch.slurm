#!/bin/bash
#SBATCH --job-name=bqtf-e47
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=02:00:00
#SBATCH --output=logs/%x_%A_%a.out
# E47 (Felipe 12-11 via HQ): extreme upper quantiles, ours only, n = 500, kappa 1e-3 and 1e-4. Array id = manifest row. From the E47 run folder:
#   sbatch --array=LO-HI e47_batch.slurm KIND MANIFEST OUT       KIND = ind | joint_k1e3 | joint_k1e4
# ind  : code/engineering/E47_Extreme_Ours_n500/e47_run_ind.R (H+P2, as E39; n = 500 about 4 min, < 1 GB).
# joint: joint_kXeY/joint_run.R (E30 runner, unchanged) with the harness_priors.R beside it (KAPPA = X e-Y); E41: 15-22 min, 2.0 GB peak.
set -uo pipefail
if [ "${SLURM_ARRAY_TASK_COUNT:-0}" -gt 500 ]; then echo "E29 violation" >&2; exit 2; fi
R=$(pwd); KIND=${1:?kind}; MAN=${2:?manifest}; OUT=${3:?outdir}; i=${SLURM_ARRAY_TASK_ID:?}
scratch=/scratch/$USER/BQTF/tmp/e47_${SLURM_ARRAY_JOB_ID:?}_$i
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR" "$R/$OUT"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
unset E31_CFG_OVERLAY
echo "[$(date -Is)] host=$(hostname) job=${SLURM_ARRAY_JOB_ID}_$i kind=$KIND manifest=$MAN"
case $KIND in
  ind) Rscript --vanilla $R/code/engineering/E47_Extreme_Ours_n500/e47_run_ind.R $R/code $R/$MAN $R/$OUT $i ;;
  joint_k1e3|joint_k1e4) Rscript --vanilla $R/$KIND/joint_run.R $R/code $R/$MAN $R/$OUT $i ;;
  *) echo "unknown kind $KIND" >&2; exit 2 ;;
esac
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
