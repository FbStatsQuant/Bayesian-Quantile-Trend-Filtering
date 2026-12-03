#!/bin/bash
# E-T21 P4 lead worker. Usage: p4_task.sh INDEX   (zero-based, proto_p4_tasks() in proto_p4_run.R; 0-15 Block A, 16-23 Block B)
# P4_RUN names the run folder under $HOME/BQTF/runs (it holds code/ = the E-21 snapshot at 9f2476f, proto_p4_run_v1.R, out/, logs/).
# Memory and time per sbatch call: n1000 indices (0-3, 8-11, 16-23) 4G / 1:30:00; n4000 indices (4-7, 12-15) 6G / 2:00:00.
set -uo pipefail
R=$HOME/BQTF/runs/${P4_RUN:?}
i=${1:?}
scratch=$HOME/BQTF/tmp/${SLURM_JOB_ID:?}_${SLURM_ARRAY_TASK_ID:-x}
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"
trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1
module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
cd $R/code
echo "[$(date -Is)] host=$(hostname) index=$i job=$SLURM_JOB_ID"
Rscript --vanilla $R/proto_p4_run_v1.R $R/code $R/out $i
rc=$?
echo "[$(date -Is)] exit=$rc"
exit $rc
