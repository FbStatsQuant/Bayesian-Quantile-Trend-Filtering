#!/bin/bash
#SBATCH --job-name=bqtf-t21-e31b-check
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=6G
#SBATCH --time=02:00:00
#SBATCH --array=1-6
#SBATCH --output=logs/%x_%A_%a.out
# E31 Lead B: readiness checks for P3 / P4 / P6 on the MERGED harness sampler (a745240) and the H01-patched kernel. 6 tasks (E29: <= 500;
# Lead B jobs <= 10). One task per check:
#   1 repro     merged vs 9f2476f (fixed, gamma_rate, p1, p2, p4; fixed / p2 at sigma fixed), vs the p3 copy (p3), vs the rp copy (rp, M1 and
#               not); order default
#   2 test11    test_floor (P1/P2 floors)
#   3 test14    test_p3 (P3, joint floor; H02 accept-reject reference)
#   4 test15    test_rp (ramp-Pareto, X4, with WRONG controls)
#   5 test15B-A test_rp_b_A (b_test15b.R: alpha = 1, exact reference, n = 4 k = 0; M1, ASIS alone, powered WRONG controls)
#   6 test15B-B test_rp_b_B (n = 8 k = 2, production flags: B-spline ASIS q 4, M1, line rule, adapt in burn-in, warm 200)
# Submit from the Lead B run folder (see STAGING.md):  cd ~/BQTF/runs/E-T21-E31B-20261204 && sbatch b_check.slurm
set -uo pipefail
if [ "${SLURM_ARRAY_TASK_COUNT:-0}" -gt 10 ]; then echo "Lead B cap: array of ${SLURM_ARRAY_TASK_COUNT} tasks > 10" >&2; exit 2; fi
R=$HOME/BQTF/runs/E-T21-E31B-20261204; CODE=$HOME/BQTF/runs/E-T21-H-20261204/code; i=${SLURM_ARRAY_TASK_ID:?}
scratch=$HOME/BQTF/tmp/${SLURM_ARRAY_JOB_ID:?}_$i
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
echo "[$(date -Is)] host=$(hostname) job=${SLURM_ARRAY_JOB_ID}_$i"
case "$i" in
  1) Rscript --vanilla $R/b_repro.R $CODE $R/ref ;;
  2) Rscript --vanilla $R/b_tests.R $CODE test_floor ;;
  3) Rscript --vanilla $R/b_tests.R $CODE test_p3 ;;
  4) Rscript --vanilla $R/b_tests.R $CODE test_rp ;;
  5) Rscript --vanilla $R/b_tests.R $CODE test_rp_b_A ;;
  6) Rscript --vanilla $R/b_tests.R $CODE test_rp_b_B ;;
  *) echo "unknown index $i" >&2; exit 2 ;;
esac
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
