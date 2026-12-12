#!/bin/bash
#SBATCH --job-name=bqtf-e48
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=03:00:00
#SBATCH --output=logs/%x_%A_%a.out
# E48 (ED 12-11): growth centiles rerun, grouped H+P2 (gibbs_grp.R), one fit per (arm, sex, tau). Array id = manifest row. From the E48 run folder:
#   sbatch --array=1-20 code/engineering/E48_Growth_Rerun/e48_batch.slurm                       (e48_manifest.csv: std arm 1-10, cm arm 11-20)
#   sbatch --array=1-10 code/engineering/E48_Growth_Rerun/e48_batch.slurm e48n_manifest.csv     (optional: n = children in the prior)
# Budget: Owls (Xeon Gold 6148, loaded) 0.025-0.031 s/sweep at N = 5,000 children, G = 220 -> ~15 min per 30k-sweep fit; 4 GB, 3 h is ample.
set -uo pipefail
R=$(pwd); i=${SLURM_ARRAY_TASK_ID:?}
scratch=/scratch/$USER/BQTF/tmp/e48_${SLURM_ARRAY_JOB_ID:?}_$i
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR" "$R/out"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
echo "[$(date -Is)] host=$(hostname) job=${SLURM_ARRAY_JOB_ID}_$i"
( cd code && sha256sum -c --quiet SHA256SUMS ) || { echo "code snapshot SHA256SUMS check failed" >&2; exit 3; }
E=$R/code/engineering/E48_Growth_Rerun
Rscript --vanilla $E/e48_run.R $R/code $E/${1:-e48_manifest.csv} $R/out $i
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
