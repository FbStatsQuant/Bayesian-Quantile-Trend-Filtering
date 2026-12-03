#!/bin/bash
#SBATCH --job-name=bqtf-t21-p3-n1000
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=01:30:00
#SBATCH --output=logs/%x_%A_%a.out
# E-T21 P3 lead. n = 1000 task indices of proto_p3_tasks(): 0-3, 8-11, 16-23.
# Submit from the run folder, with the indices given on the command line:
#   cd ~/BQTF/runs/E-T21-P3-20261203 && sbatch --array=<indices> p3_n1000.slurm
bash $HOME/BQTF/runs/E-T21-P3-20261203/p3_task.sh ${SLURM_ARRAY_TASK_ID:?}
