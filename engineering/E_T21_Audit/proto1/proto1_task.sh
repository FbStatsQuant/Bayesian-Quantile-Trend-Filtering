#!/bin/bash
# E-T21-2 prototype-1 worker. Usage: proto1_task.sh INDEX   (zero-based, proto1_tasks() in proto1_run.R; 0-31 Block A, 32-47 Block B)
# PROTO1_RUN names the run folder under $HOME/BQTF/runs (it holds code/ = the E-21 snapshot at 9f2476f, proto1_run_v1.R, out/, logs/).
# Memory and time per sbatch call: n1000 indices (0-7, 16-23, 32-47) 4G / 1:30:00; n4000 indices (8-15, 24-31) 6G / 2:00:00.
set -uo pipefail
R=$HOME/BQTF/runs/${PROTO1_RUN:?}
i=${1:?}
scratch=$HOME/BQTF/tmp/${SLURM_JOB_ID:?}
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"
trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1
module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
cd $R/code
echo "[$(date -Is)] host=$(hostname) index=$i job=$SLURM_JOB_ID"
Rscript --vanilla $R/proto1_run_v1.R $R/code $R/out $i
rc=$?
echo "[$(date -Is)] exit=$rc"
exit $rc
