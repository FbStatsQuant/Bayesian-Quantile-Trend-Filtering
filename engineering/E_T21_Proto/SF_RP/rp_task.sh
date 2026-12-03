#!/bin/bash
# E-T21 lead SF-RP worker. Usage: rp_task.sh INDEX N   (INDEX zero-based, rp_tasks() in proto_rp_run.R; N = 1000 or 4000, the Slurm size)
#                         or: rp_task.sh tests | test11 | test15 | repro
# The run folder $HOME/BQTF/runs/E-T21-SFRP-20261203 holds code/ (the E-21 snapshot at 9f2476f with the RP-patched sampler in place under
# the shared file name), orig/ (the 9f2476f sampler), proto_rp_run_v1.R, rp_tests.R, rp_repro.R, out/, logs/.
# n = 1000 indices 0-3, 8-11, 16-23 (4G, 1:30:00); n = 4000 indices 4-7, 12-15 (6G, 2:00:00).
set -uo pipefail
R=$HOME/BQTF/runs/E-T21-SFRP-20261203
i=${1:?}
scratch=$HOME/BQTF/tmp/${SLURM_JOB_ID:?}_${SLURM_ARRAY_TASK_ID:-0}
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"
trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1
module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
cd $R/code
echo "[$(date -Is)] host=$(hostname) index=$i job=$SLURM_JOB_ID"
case "$i" in
  tests)  Rscript --vanilla $R/rp_tests.R $R/code test_floor,test_rp ;;
  test11) Rscript --vanilla $R/rp_tests.R $R/code test_floor ;;
  test15) Rscript --vanilla $R/rp_tests.R $R/code test_rp ;;
  repro)  Rscript --vanilla $R/rp_repro.R $R/code $R/orig/Individual_Sampler_PMALA_Augmented_9f2476f.R ;;
  *)      Rscript --vanilla $R/proto_rp_run_v1.R $R/code $R/out ${i} ${2:?} ;;
esac
rc=$?
echo "[$(date -Is)] exit=$rc"
exit $rc
