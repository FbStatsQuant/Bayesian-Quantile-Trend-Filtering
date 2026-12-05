#!/bin/bash
#SBATCH --job-name=bqtf-t21-j1j2-reader
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=00:15:00
#SBATCH --output=/scratch/fb31/BQTF/runs/E-T21-J1J2/logs/%x_%j.out
# E-T21-J1J2 reader: combines $RUN/out/*.rds into the four CSV tables, the plots and the PASS/FAIL report. Not an array; no R on the login node, so it runs as a job.
# Run after the array:  sbatch --dependency=afterok:<ARRAY_JOBID> j1j2_reader.slurm   (or without the dependency to read partial output; the report then flags missing files).
set -euo pipefail
RUN=/scratch/fb31/BQTF/runs/E-T21-J1J2
CODE=${CODE:-$RUN/code}
OUT=$RUN/out
TMP=/scratch/${USER:-$(id -un)}/BQTF/tmp/E-T21-J1J2/reader_${SLURM_JOB_ID:-0}
mkdir -p "$OUT" "$TMP"
trap 'rm -rf "$TMP"' EXIT
export TMPDIR=$TMP
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1
echo "[$(date -Is)] host=$(hostname) job=${SLURM_JOB_ID:-}"
if Rscript --vanilla "$CODE/j1j2_reader.R" "$OUT"; then rc=0; else rc=$?; fi
echo "[$(date -Is)] exit=$rc"
exit $rc
