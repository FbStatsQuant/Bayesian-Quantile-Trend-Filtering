#!/bin/bash
#SBATCH --job-name=bqtf-e31a-gread
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=00:20:00
#SBATCH --output=logs/%x_%j.out
# E31 Lead A, task 4: free read (post-processing only, no fits) of the v1 pilot's G and G5 outputs: does lambda ever fall below ell_n?
# Reads (READ ONLY) ~/BQTF/runs/E-T21-P2-20261203/out/G_*.rds and out_g5/G5_*.rds; writes read/g_floor_read.csv (+ _files.csv) here.
# One task. Submit from the run folder:  cd ~/BQTF/runs/E-T21-E31A-20261204 && sbatch g_floor_read.slurm
set -euo pipefail
R=$HOME/BQTF/runs/E-T21-E31A-20261204; P2=$HOME/BQTF/runs/E-T21-P2-20261203
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1
mkdir -p $R/read && cd $R
echo "[$(date -Is)] host=$(hostname) job=$SLURM_JOB_ID"
Rscript --vanilla $R/g_floor_read.R $R/read/g_floor_read.csv $P2/out $P2/out_g5
echo "[$(date -Is)] done"
