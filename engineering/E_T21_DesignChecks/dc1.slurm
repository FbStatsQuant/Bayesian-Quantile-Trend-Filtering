#!/bin/bash
#SBATCH --job-name=bqtf-t21-dc1
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=00:45:00
#SBATCH --output=logs/%x_%j.out
# E-T21-DC1 (HQ 12-03, CD R02): V* bounded in n and the (T) exceedance on the VS and S baselines. Sanity display. Submit from the run folder.
set -euo pipefail
R=$HOME/BQTF/runs/E-T21-DC1-20261203
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1
echo "[$(date -Is)] host=$(hostname) job=$SLURM_JOB_ID"
Rscript --vanilla $R/dc1.R $HOME/BQTF/runs/E21-E1-20261202/code/experiments/interior_quantiles/individual_nots_20261003/source/Individual_Sampler_PMALA_Augmented.R $R/out 1000
echo "[$(date -Is)] exit=$?"
