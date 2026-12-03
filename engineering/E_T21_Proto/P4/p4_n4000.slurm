#!/bin/bash
#SBATCH --job-name=bqtf-t21-p4-n4000
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=6G
#SBATCH --time=02:00:00
#SBATCH --output=logs/%x_%A_%a.out
# E-T21 P4 lead. n = 4000 task indices of proto_p4_tasks(): 4-7, 12-15.
# Submit from the run folder, with the indices given on the command line:
#   cd ~/BQTF/runs/E-T21-P4-20261203 && sbatch --array=<indices> p4_n4000.slurm
export P4_RUN=E-T21-P4-20261203
bash $HOME/BQTF/runs/$P4_RUN/p4_task.sh ${SLURM_ARRAY_TASK_ID:?}
