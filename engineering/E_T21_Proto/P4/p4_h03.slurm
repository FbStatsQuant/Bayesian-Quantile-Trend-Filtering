#!/bin/bash
#SBATCH --job-name=bqtf-t21-p4-h03
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=00:45:00
#SBATCH --output=logs/%x_%j.out
# E-T21 P4 lead: G1(b) rerun for H03 (p4_sampler_test_v2.R, direct accept-reject reference) against the H01-patched snapshot code_h01/
# (prox_admm_metric.cpp ce4cf22c...; the v1 snapshot code/ is untouched). Submit from the run folder:
#   cd ~/BQTF/runs/E-T21-P4-20261203 && sbatch p4_h03.slurm
set -uo pipefail
R=$HOME/BQTF/runs/E-T21-P4-20261203
scratch=$HOME/BQTF/tmp/${SLURM_JOB_ID:?}
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache; mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1
module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
(cd $R/code_h01 && sha256sum -c --quiet SHA256SUMS) || { echo "code_h01 checksum failure"; exit 3; }
cd $R/code_h01
echo "[$(date -Is)] host=$(hostname) job=$SLURM_JOB_ID"
Rscript --vanilla $R/p4_sampler_test_v2.R $R/code_h01 $R/test9/p4_sampler_test_v2.rds
rc=$?
echo "[$(date -Is)] exit=$rc"
exit $rc
