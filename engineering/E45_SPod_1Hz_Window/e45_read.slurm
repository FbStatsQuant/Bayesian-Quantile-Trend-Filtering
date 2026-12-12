#!/bin/bash
#SBATCH --job-name=bqtf-e45-read
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=8G
#SBATCH --time=01:00:00
#SBATCH --output=logs/%x_%j.out
# E45 reader (compute node). From the E45 run folder: sbatch code/engineering/E45_SPod_1Hz_Window/e45_read.slurm SUMMARYDIR
set -uo pipefail
R=$(pwd); SD=${1:?summarydir}
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1
echo "[$(date -Is)] host=$(hostname) job=$SLURM_JOB_ID"
RD=$R/code/engineering/E45_SPod_1Hz_Window/e45_read.R; [ -f $R/reader/e45_read.R ] && RD=$R/reader/e45_read.R   # reader restaged in reader/ (never into code/)
echo "reader: $RD"; Rscript --vanilla $RD $R/out $R/$SD
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
