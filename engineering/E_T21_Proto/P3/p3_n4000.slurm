#!/bin/bash
#SBATCH --job-name=bqtf-t21-p3-n4000
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=6G
#SBATCH --time=02:00:00
#SBATCH --output=logs/%x_%A_%a.out
# E-T21 P3 lead. n = 4000 task indices of proto_p3_tasks(): 4-7, 12-15.
# Submit from the run folder, with the indices given on the command line:
#   cd ~/BQTF/runs/E-T21-P3-20261203 && sbatch --array=<indices> p3_n4000.slurm
bash $HOME/BQTF/runs/E-T21-P3-20261203/p3_task.sh ${SLURM_ARRAY_TASK_ID:?}
