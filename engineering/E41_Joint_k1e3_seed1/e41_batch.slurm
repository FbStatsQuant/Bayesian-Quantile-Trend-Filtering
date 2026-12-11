#!/bin/bash
#SBATCH --job-name=bqtf-e41
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=04:00:00
#SBATCH --output=logs/%x_%A_%a.out
# E41 (Felipe 12-10 via HQ): E30 floored joint sampler at kappa 1e-3 (P16), paper extreme designs, J = 6, n = 500, data seed 1, chains 0-1.
# Runner = E30 joint_run.R (unchanged, ab33d2c3); harness_priors.R beside it = the E41 copy with KAPPA 1e-3 (only change).
# Submit from the run folder:  sbatch --array=1-12 e41_batch.slurm e41_manifest.csv out
set -uo pipefail
if [ "${SLURM_ARRAY_TASK_COUNT:-0}" -gt 500 ]; then echo "E29 violation" >&2; exit 2; fi
R=$(pwd); MAN=${1:?manifest}; OUT=${2:?outdir}; i=${SLURM_ARRAY_TASK_ID:?}
scratch=/scratch/$USER/BQTF/tmp/e41_${SLURM_ARRAY_JOB_ID:?}_$i
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache; mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
echo "[$(date -Is)] host=$(hostname) job=${SLURM_ARRAY_JOB_ID}_$i manifest=$MAN"
Rscript --vanilla $R/joint_run.R $R/code $R/$MAN $R/$OUT $i          # peak memory: sacct MaxRSS (no /usr/bin/time on NOTS nodes)
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
