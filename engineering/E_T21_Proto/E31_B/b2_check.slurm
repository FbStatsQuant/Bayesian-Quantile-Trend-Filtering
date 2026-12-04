#!/bin/bash
#SBATCH --job-name=bqtf-t21-e31b-check2
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=6G
#SBATCH --time=02:00:00
#SBATCH --array=1-5
#SBATCH --output=logs/%x_%A_%a.out
# E31 Lead B, round 2 (E32): P6 with sigma learned, on the harness sampler at 6dffccb (sha256 0f6cc26d..., staged in the harness snapshot
# code/) and the H01 kernel (ce4cf22c...). 5 tasks (E29: <= 500; Lead B jobs <= 10):
#   1 repro2     a745240 vs 6dffccb: fixed, gamma_rate, rp sigma fixed (M1 and not) identical; p3, p4 reported (563a700 RNG path); rp sigma learned runs
#   2 test14     test_p3 on 6dffccb (P3 floored draw now takes the 563a700 envelope rule)
#   3 test9      test_p4 on 6dffccb (P4 proposal, same)
#   4 test15C-C  P6 sigma learned, n = 4, k = 0 (b_test15c.R; pre-registered gates in its header)
#   5 test15C-D  P6 sigma learned, n = 8, k = 2, production flags
# Submit from the Lead B run folder:  cd ~/BQTF/runs/E-T21-E31B-20261204 && sbatch b2_check.slurm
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
  1) Rscript --vanilla $R/b2_repro.R $CODE $R/ref/Individual_Sampler_PMALA_Augmented_h_a745240.R ;;
  2) Rscript --vanilla $R/b2_tests.R $CODE test_p3 ;;
  3) Rscript --vanilla $R/b2_tests.R $CODE test_p4 ;;
  4) Rscript --vanilla $R/b2_tests.R $CODE test_rp_c_C ;;
  5) Rscript --vanilla $R/b2_tests.R $CODE test_rp_c_D ;;
  *) echo "unknown index $i" >&2; exit 2 ;;
esac
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
