#!/bin/bash
#SBATCH --job-name=bqtf-t21-p2-i4
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=6G
#SBATCH --time=03:00:00
#SBATCH --output=logs/%x_%A_%a.out
# E-T21 diagnostic I4 (HQ P8 12-03): P2, VS n4000, seed 1, chains 0-1, asis_q = c(25, 50, 100). Submit from the run folder:
#   cd ~/BQTF/runs/E-T21-P2-20261203 && sbatch --array=0-1 i4.slurm
export PROTO1_RUN=E-T21-P2-20261203
bash $HOME/BQTF/runs/$PROTO1_RUN/i4_task.sh ${SLURM_ARRAY_TASK_ID:?}
