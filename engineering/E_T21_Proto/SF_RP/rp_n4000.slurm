#!/bin/bash
#SBATCH --job-name=bqtf-t21-sfrp-n4000
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=6G
#SBATCH --time=02:00:00
#SBATCH --output=logs/%x_%A_%a.out
# E-T21 lead SF-RP. n = 4000 task indices of rp_tasks(): 4-7, 12-15.
# Submit from the run folder, with the indices given on the command line:
#   cd ~/BQTF/runs/E-T21-SFRP-20261203 && sbatch --array=<indices> rp_n4000.slurm
bash $HOME/BQTF/runs/E-T21-SFRP-20261203/rp_task.sh ${SLURM_ARRAY_TASK_ID:?} 4000
