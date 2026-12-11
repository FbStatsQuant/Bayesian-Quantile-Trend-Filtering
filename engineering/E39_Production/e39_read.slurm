#!/bin/bash
#SBATCH --job-name=bqtf-e39-read
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=8G
#SBATCH --time=02:00:00
#SBATCH --output=logs/%x_%j.out
# E39 reader as a Slurm job (never on the login node), same module stack as e39_batch.slurm (the air freeze identity is checked bitwise).
# The reader is staged in its OWN folder RUN/reader/ (e39_read.R + this file + SHA256SUMS from the committed blobs); RUN/code/ (the runner
# snapshot) is never modified while tasks run. The reader takes e18_common.R and the air generator from RUN/code (the freeze's own snapshot).
# From the E39 run folder:  sbatch reader/e39_read.slurm SUMMARYDIR [CYCLE_FREEZE]
#   e.g. sbatch e39_read.slurm summary_$(date +%m%d_%H%M) /scratch/fb31/BQTF/runs/E-T21-CYCLE-20261206/data_freeze
set -uo pipefail
R=$(pwd); SD=${1:?summary dir}; shift
scratch=/scratch/$USER/BQTF/tmp/e39read_${SLURM_JOB_ID:?}
export TMPDIR=$scratch/tmp; mkdir -p "$TMPDIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
unset E39_READ_YTOL
(cd "$R/reader" && sha256sum -c SHA256SUMS --quiet) || { echo "reader SHA256SUMS check failed" >&2; exit 2; }
echo "[$(date -Is)] host=$(hostname) job=$SLURM_JOB_ID reader=$R/reader/e39_read.R"
Rscript --vanilla "$R/reader/e39_read.R" "$R" "$R/$SD" "$@"
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
