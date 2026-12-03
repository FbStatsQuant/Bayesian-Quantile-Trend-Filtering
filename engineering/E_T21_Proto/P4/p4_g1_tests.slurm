#!/bin/bash
#SBATCH --job-name=bqtf-t21-p4-g1tests
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=01:00:00
#SBATCH --output=logs/%x_%j.out
# E-T21 P4 lead, gate G1: powered test 9 v2 (p4_test9_v2.R) and the sampler-level P4 test (p4_sampler_test.R), one job, against the run
# snapshot's sampler. Submit from the run folder:  cd ~/BQTF/runs/E-T21-P4-20261203 && sbatch p4_g1_tests.slurm
set -uo pipefail
R=$HOME/BQTF/runs/E-T21-P4-20261203
scratch=$HOME/BQTF/tmp/${SLURM_JOB_ID:?}
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache; mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1
module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
cd $R/code
echo "[$(date -Is)] host=$(hostname) job=$SLURM_JOB_ID"
Rscript --vanilla $R/p4_test9_v2.R $R/code $R/test9/p4_test9_v2.rds; rc1=$?
echo "[$(date -Is)] test 9 v2 exit=$rc1"
Rscript --vanilla $R/p4_sampler_test.R $R/code $R/test9/p4_sampler_test.rds; rc2=$?
echo "[$(date -Is)] sampler test exit=$rc2"
exit $(( rc1 != 0 || rc2 != 0 ))
