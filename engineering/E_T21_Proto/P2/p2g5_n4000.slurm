#!/bin/bash
#SBATCH --job-name=bqtf-t21-p2g5-n4000
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=6G
#SBATCH --time=02:00:00
#SBATCH --output=logs/%x_%A_%a.out
# E-T21 secondary comparator G5 (Gamma(1, 5e-4), S only; HQ P8 12-03). G5 task indices of proto1g5_tasks(): 4-7.
# Submit from the run folder, with the indices given on the command line:
#   cd ~/BQTF/runs/E-T21-P2-20261203 && sbatch --array=<indices> p2g5_n4000.slurm
export PROTO1_RUN=E-T21-P2-20261203
bash $HOME/BQTF/runs/$PROTO1_RUN/p2g5_task.sh ${SLURM_ARRAY_TASK_ID:?}
