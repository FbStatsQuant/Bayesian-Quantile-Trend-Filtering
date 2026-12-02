#!/bin/bash
# E-21 units check of fit(): 4 runs (rescale 0/1 x y, 1000 y), 2 chains each (mclapply) -> 8 cores. Usage: RUN=<run dir with code/> sbatch --mem=16G fit_units.slurm
#SBATCH --job-name=bqtf-e21-units
#SBATCH --partition=commons
#SBATCH --cpus-per-task=8
#SBATCH --time=02:30:00
set -euo pipefail
RUN=$(realpath -e "${RUN:?Set the run directory}")
scratch="$RUN/../../tmp/e21u_${SLURM_JOB_ID:?}"; trap 'rm -rf -- "$scratch"' EXIT; trap 'exit 143' TERM
export TMPDIR="$scratch/tmp" R_USER_CACHE_DIR="$scratch/rcpp-cache"; mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR" "$RUN/out" "$RUN/logs"
cd "$RUN/code"; module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2; export R_LIBS_USER="$HOME/R/library"
export OMP_NUM_THREADS=1 OMP_THREAD_LIMIT=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
echo "[$(date -Is)] host=$(hostname)"
Rscript --vanilla -e 'source("engineering/E21_Hier_Lambda/e21_run.R"); e21_load_sampler(getwd()); library(coda); library(posterior); cat("libs ok\n")'
pids=(); i=0
for cfg in "0 1" "0 1000" "1 1" "1 1000"; do
  set -- $cfg; mkdir -p "$scratch/cache_$i" && cp -r "$R_USER_CACHE_DIR/." "$scratch/cache_$i/"
  R_USER_CACHE_DIR="$scratch/cache_$i" Rscript --vanilla engineering/E21_Hier_Lambda/fit_units_one.R "$RUN/code" "$RUN/out" "$1" "$2" > "$RUN/logs/units_$1_$2.log" 2>&1 &
  pids+=($!); i=$((i + 1))
done
fail=0; for p in "${pids[@]}"; do wait "$p" || fail=$((fail + 1)); done
echo "[$(date -Is)] done, failed: $fail"; grep -h '^rescale' "$RUN"/logs/units_*.log || true
exit $(( fail > 0 ))
