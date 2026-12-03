#!/bin/bash
# E-T21 P2-lead G5 worker (copy of proto1_task.sh). Usage: p2g5_task.sh INDEX   (zero-based, proto1g5_tasks() in proto1g5_run.R)
# PROTO1_RUN names the run folder under $HOME/BQTF/runs (code/, proto1g5_run_v1.R, out_g5/, logs/).
# Memory and time per sbatch call: n1000 G5 indices (0-3, 8-11) 4G / 1:30:00; n4000 G5 indices (4-7) 6G / 2:00:00.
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
Rscript --vanilla $R/proto1g5_run_v1.R $R/code $R/out_g5 $i
rc=$?
echo "[$(date -Is)] exit=$rc"
exit $rc
