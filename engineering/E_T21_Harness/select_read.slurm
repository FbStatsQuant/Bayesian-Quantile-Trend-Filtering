#!/bin/bash
#SBATCH --job-name=bqtf-t21-selread
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=16G
#SBATCH --time=04:00:00
#SBATCH --output=logs/%x_%j.out
# E31 selection reader job (one task; post-processing only). Submit from the run folder:
#   sbatch select_read.slurm STAGE OUT_DIR MANIFESTS PREFIX [dry]      (see select_read.R)
set -uo pipefail
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
echo "[$(date -Is)] host=$(hostname) job=${SLURM_JOB_ID} args=$*"
Rscript --vanilla "$(pwd)/select_read.R" "$@"
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
