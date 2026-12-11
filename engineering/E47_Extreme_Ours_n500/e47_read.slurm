#!/bin/bash
#SBATCH --job-name=bqtf-e47-read
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=16G
#SBATCH --time=04:00:00
#SBATCH --output=logs/%x_%A_%a.out
# E47 reader. From the E47 run folder, with the reader staged in reader/ (from git, never into code/ while tasks run):
#   jid=$(sbatch --parsable --array=1-14 reader/e47_read.slurm part SUMDIR)
#   sbatch --dependency=afterok:$jid reader/e47_read.slurm merge SUMDIR
set -uo pipefail
R=$(pwd); MODE=${1:?mode}; SUM=${2:?sumdir}
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
echo "[$(date -Is)] host=$(hostname) mode=$MODE task=${SLURM_ARRAY_TASK_ID:-}"
if [ "$MODE" = part ]; then Rscript --vanilla $R/reader/e47_read.R part $R/code $R/$SUM ${SLURM_ARRAY_TASK_ID:?}
else Rscript --vanilla $R/reader/e47_read.R merge $R/code $R/$SUM $R/reader/extreme_quantiles; fi
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
