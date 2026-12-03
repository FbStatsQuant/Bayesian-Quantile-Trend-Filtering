#!/bin/bash
# E-T21 diagnostic I4 worker (copy of proto1_task.sh). Usage: i4_task.sh INDEX   (0 = chain 0, 1 = chain 1; i4_tasks() in i4_asisgrid_run.R)
# PROTO1_RUN names the run folder under $HOME/BQTF/runs (code/, i4_asisgrid_run_v1.R, out_i4/, logs/).
# Memory and time: 6G / 3:00:00 (n = 4000).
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
Rscript --vanilla $R/i4_asisgrid_run_v1.R $R/code $R/out_i4 $i
rc=$?
echo "[$(date -Is)] exit=$rc"
exit $rc
