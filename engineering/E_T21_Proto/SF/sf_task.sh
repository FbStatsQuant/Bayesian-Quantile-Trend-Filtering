#!/bin/bash
# E-T21 lead SF-G worker (staged on NOTS as sf_task_v2.sh; v1 ran the smoke). Usage: sf_task_v2.sh INDEX N   (INDEX zero-based, sf_tasks() in sf_run.R; N = 1000 or 4000, the Slurm script's size)
# SF_RUN names the run folder under $HOME/BQTF/runs (it holds code_v2/ = the E-21 snapshot with the H01-patched prox_admm_metric.cpp (73256b9), sf_run_v2.R, out_v2/, logs/).
# n1000 indices 0-11, 24-39, 56-83 (4G, 1:30:00); n4000 indices 12-23, 40-55 (6G, 2:00:00).
set -uo pipefail
R=$HOME/BQTF/runs/${SF_RUN:?}
i=${1:?}
nn=${2:?}
scratch=$HOME/BQTF/tmp/${SLURM_JOB_ID:?}_${SLURM_ARRAY_TASK_ID:-0}
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"
trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1
module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
cd $R/code_v2
echo "[$(date -Is)] host=$(hostname) index=$i n=$nn job=$SLURM_JOB_ID"
Rscript --vanilla $R/sf_run_v2.R $R/code_v2 $R/out_v2 $i $nn
rc=$?
echo "[$(date -Is)] exit=$rc"
exit $rc
