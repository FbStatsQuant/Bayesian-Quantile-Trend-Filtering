#!/bin/bash
#SBATCH --job-name=bqtf-e31-lapS
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=01:00:00
#SBATCH --array=1-18
#SBATCH --output=logs/%x_%A_%a.out
# E31 Laplace S-cell targeted rerun (HQ P7b ruling ii). ONE batch of 18 tasks (E29: at most 500; guard below):
#   tasks 1-16: chains of cell lap | S | tau 0.50 | Normal, n = 500, data seed 1 (the validation's S cell), new seeds, from banded_lapS_manifest.csv:
#               rows 1-8 pinned chains 4-11, rows 9-16 banded chains 4-11 (the runner writes out_lapS_rerun/<task>.rds);
#   task 17:    energy cross-check and conditional check on the HS / VS state of the diagnose job (energy by sums, no dense quadratic form);
#   task 18:    the same conditional and energy check on a LAPLACE S-cell state.
# Estimated cost about 1.6 core-hours: 8 pinned chains x ~10 min (480-710 s measured in job 3078464) + 8 banded chains x ~1 min + two checks x ~2 min.
# Submit from the run folder:  sbatch lapS_rerun_batch.slurm
set -uo pipefail
if [ "${SLURM_ARRAY_TASK_COUNT:-0}" -gt 500 ]; then echo "E29 violation: array of ${SLURM_ARRAY_TASK_COUNT} tasks > 500" >&2; exit 2; fi
R=$(pwd); MAN=banded_lapS_manifest.csv; OUT=out_lapS_rerun; i=${SLURM_ARRAY_TASK_ID:?}
scratch=$HOME/BQTF/tmp/${SLURM_ARRAY_JOB_ID:?}_$i
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
echo "[$(date -Is)] host=$(hostname) job=${SLURM_ARRAY_JOB_ID}_$i"
if [ "$i" -le 16 ]; then
  Rscript --vanilla $R/code/E31_Engines/banded_validate_run.R $R/code $R/$MAN $R/$OUT $i
elif [ "$i" -eq 17 ]; then
  Rscript --vanilla $R/code/E31_Engines/banded_energy_check.R $R/code hs VS $R/$OUT
else
  Rscript --vanilla $R/code/E31_Engines/banded_energy_check.R $R/code lap S $R/$OUT
fi
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
