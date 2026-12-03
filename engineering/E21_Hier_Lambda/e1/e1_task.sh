#!/bin/bash
# E-21 E1 worker (HQ-approved 12-02). Usage: e1_task.sh KIND INDEX   KIND a = M1 (e1_m1_run_v1.R), b = M2 (capdiag_run_v7.R)
# b index i: cell = i / 8 (0 VS n1000, 1 S n1000, 2 VS n4000), arm = (i % 8) / 2 in {none poly, m2 poly, none fixed, m2 fixed}, chain = i % 2
set -uo pipefail
R=$HOME/BQTF/runs/E21-E1-20261202
kind=${1:?}; i=${2:?}
scratch=$HOME/BQTF/tmp/${SLURM_JOB_ID:?}
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"
trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1
module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
cd $R/code
echo "[$(date -Is)] host=$(hostname) kind=$kind index=$i job=$SLURM_JOB_ID"
if [ "$kind" = a ]; then
  Rscript --vanilla $R/e1_m1_run_v1.R $R/code $R/out_a $i
else
  cases=(VS_Normal_t50_s001_n1000 S_Normal_t50_s001_n1000 VS_Normal_t50_s001_n4000)
  roughs=(none m2 none m2); asisqs=(poly poly fixed fixed)
  c=$((i / 8)); a=$(((i % 8) / 2)); ch=$((i % 2))
  out=$R/out_b/${roughs[$a]}_${asisqs[$a]}; mkdir -p "$out"
  export CAPDIAG_ADAPT_ALL=FALSE CAPDIAG_ASIS_Q=${asisqs[$a]} CAPDIAG_LINE_Q=40 CAPDIAG_LINE_C=1.1 CAPDIAG_CHAIN=$ch CAPDIAG_ROUGH=${roughs[$a]}
  echo "case=${cases[$c]} rough=${roughs[$a]} asis_q=${asisqs[$a]} chain=$ch"
  Rscript --vanilla $R/capdiag_run_v7.R $R/code $out ${cases[$c]} 1
fi
rc=$?
echo "[$(date -Is)] exit=$rc"
exit $rc
