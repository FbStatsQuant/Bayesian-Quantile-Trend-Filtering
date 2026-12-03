#!/bin/bash
#SBATCH --job-name=bqtf-t21-sf-n4000
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=6G
#SBATCH --time=02:00:00
#SBATCH --output=logs/%x_%A_%a.out
# E-T21 lead SF-G (Gg + shared fixed-sigma comparators). n = 4000 task indices of sf_tasks(): 12-23, 40-55.
# Submit from the run folder, with the indices given on the command line:
#   cd ~/BQTF/runs/E-T21-SF-20261203 && sbatch --array=<indices> sf_n4000.slurm
export SF_RUN=E-T21-SF-20261203
bash $HOME/BQTF/runs/$SF_RUN/sf_task_v2.sh ${SLURM_ARRAY_TASK_ID:?} 4000
