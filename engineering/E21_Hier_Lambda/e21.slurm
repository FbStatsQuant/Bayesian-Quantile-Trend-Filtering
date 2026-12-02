#!/bin/bash
# E-21 step 2 (cost measurement): ONE job running every task of a grid in parallel, one core per fit (peak RSS per fit from /proc VmHWM, printed by the runner).
# Usage: RUN=<run dir holding code/> E21_GRID=cost sbatch --mem=<..> --cpus-per-task=<#tasks> --output=<..> e21.slurm
# Not an array. A Tier-1 array needs HQ approval and uses SLURM_ARRAY_TASK_ID (E21_TASKS then lists the indices per array element).
#SBATCH --job-name=bqtf-e21-cost
#SBATCH --partition=commons
#SBATCH --time=08:00:00

set -euo pipefail
RUN=$(realpath -e "${RUN:?Set the E-21 run directory}")
grid="${E21_GRID:-cost}"
tasks="${E21_TASKS:-$(seq -s ' ' 0 $(( ${SLURM_CPUS_PER_TASK:?} - 1 )))}"
scratch="$RUN/../../tmp/e21_${SLURM_JOB_ID:?}"
trap 'rm -rf -- "$scratch"' EXIT
trap 'exit 143' TERM
export TMPDIR="$scratch/tmp" R_USER_CACHE_DIR="$scratch/rcpp-cache"
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR" "$RUN/out" "$RUN/logs"
cd "$RUN/code"
module purge >/dev/null 2>&1
module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER="$HOME/R/library"
export OMP_NUM_THREADS=1 OMP_THREAD_LIMIT=1 OPENBLAS_NUM_THREADS=1 GOTO_NUM_THREADS=1
export FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
export RCPP_PARALLEL_NUM_THREADS=1 MAKEFLAGS=-j1

echo "[$(date -Is)] host=$(hostname) grid=$grid tasks=$tasks"
# compile the C++ once (shared Rcpp cache) and check the libraries load on the compute node
Rscript --vanilla -e 'source("engineering/E21_Hier_Lambda/e21_run.R"); e21_load_sampler(getwd()); library(coda); cat("libs ok\n")'
pids=()
for t in $tasks; do
    # own copy of the compiled Rcpp cache per task: in job 3027917, 8 of 18 parallel loads of one shared cache failed in load_prox_cpp
    mkdir -p "$scratch/cache_$t" && cp -r "$R_USER_CACHE_DIR/." "$scratch/cache_$t/"
    R_USER_CACHE_DIR="$scratch/cache_$t" Rscript --vanilla engineering/E21_Hier_Lambda/e21_run.R "$RUN/code" "$RUN/out" "$t" "$grid" \
        > "$RUN/logs/task_$t.log" 2>&1 &
    pids+=($!)
done
fail=0
for p in "${pids[@]}"; do wait "$p" || fail=$((fail + 1)); done
echo "[$(date -Is)] done, failed tasks: $fail"
grep -h ' | ' "$RUN"/logs/task_*.log || true
grep -H 'peak RSS' "$RUN"/logs/task_*.log || true
exit $(( fail > 0 ))
