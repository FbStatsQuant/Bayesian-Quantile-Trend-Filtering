#!/bin/bash
#SBATCH --job-name=bqtf-e47-refill
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=1G
#SBATCH --time=24:00:00
#SBATCH --output=refill/driver_%j.out
# E47 refill driver job: E39's e39_refill.sh (unchanged, staged from git) on refill/chunks/*.txt. Submit from the E47 run folder.
set -uo pipefail
unset E31_CFG_OVERLAY
bash "$(pwd)/code/engineering/E39_Production/e39_refill.sh" "$(pwd)/refill"
