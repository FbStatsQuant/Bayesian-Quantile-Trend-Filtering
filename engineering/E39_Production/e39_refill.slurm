#!/bin/bash
#SBATCH --job-name=bqtf-e39-refill
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=1G
#SBATCH --time=24:00:00
#SBATCH --output=refill/driver_%j.out
# E39 refill driver job (see e39_refill.sh). Submit from the E39 run folder: sbatch e39_refill.slurm
set -uo pipefail
unset E31_CFG_OVERLAY
bash "$(pwd)/e39_refill.sh" "$(pwd)/refill"
