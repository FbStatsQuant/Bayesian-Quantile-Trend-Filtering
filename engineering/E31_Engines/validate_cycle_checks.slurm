#!/bin/bash
#SBATCH --job-name=bqtf-e31-cyclecheck
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=00:45:00
#SBATCH --output=logs/%x_%j.out
# E31 generator-identity and config checks (validate_cycle_checks.R). One task (E29: well under 500). Estimated cost 0.1-0.2 core-hours.
# Needs code/E31_Engines/ and code/Extreme_Individual/source/Individual_Sampler_PMALA_Augmented.R (the pinned PMALA source file, parsed for simulate_data only; its .cpp is not needed).
# Submit from the run folder:  sbatch validate_cycle_checks.slurm
set -uo pipefail
R=$(pwd)
scratch=$HOME/BQTF/tmp/${SLURM_JOB_ID:?}_check
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
echo "[$(date -Is)] host=$(hostname) job=${SLURM_JOB_ID}"
cd $R/code && Rscript --vanilla E31_Engines/validate_cycle_checks.R
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
