#!/bin/bash
#SBATCH --job-name=bqtf-t21-sfrp-n1000
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=01:30:00
#SBATCH --output=logs/%x_%A_%a.out
# E-T21 lead SF-RP. n = 1000 task indices of rp_tasks(): 0-3, 8-11, 16-23.
# Submit from the run folder, with the indices given on the command line:
#   cd ~/BQTF/runs/E-T21-SFRP-20261203 && sbatch --array=<indices> rp_n1000.slurm
bash $HOME/BQTF/runs/E-T21-SFRP-20261203/rp_task.sh ${SLURM_ARRAY_TASK_ID:?} 1000
