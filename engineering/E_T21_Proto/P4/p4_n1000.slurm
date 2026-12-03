#!/bin/bash
#SBATCH --job-name=bqtf-t21-p4-n1000
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=01:30:00
#SBATCH --output=logs/%x_%A_%a.out
# E-T21 P4 lead. n = 1000 task indices of proto_p4_tasks(): 0-3, 8-11, 16-23.
# Submit from the run folder, with the indices given on the command line:
#   cd ~/BQTF/runs/E-T21-P4-20261203 && sbatch --array=<indices> p4_n1000.slurm
export P4_RUN=E-T21-P4-20261203
bash $HOME/BQTF/runs/$P4_RUN/p4_task.sh ${SLURM_ARRAY_TASK_ID:?}
