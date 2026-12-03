#!/bin/bash
#SBATCH --job-name=bqtf-t21-p2-n1000
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=01:30:00
#SBATCH --output=logs/%x_%A_%a.out
# E-T21 prototype 1 (P2 lead; also the shared G arm). n = 1000 task indices of proto1_tasks(): 0-7, 16-23, 32-47.
# Submit from the run folder, with the indices given on the command line:
#   cd ~/BQTF/runs/E-T21-P2-20261203 && sbatch --array=<indices> p2_n1000.slurm
export PROTO1_RUN=E-T21-P2-20261203
bash $HOME/BQTF/runs/$PROTO1_RUN/proto1_task.sh ${SLURM_ARRAY_TASK_ID:?}
