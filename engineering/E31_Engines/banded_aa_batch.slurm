#!/bin/bash
#SBATCH --job-name=bqtf-e31-aa
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=01:00:00
#SBATCH --array=1-48
#SBATCH --output=logs/%x_%A_%a.out
# E31 A/A control: a second independent set of PINNED chains (chains 4-7, different seeds from set A) for the same 12 layer-2 cells,
# 48 tasks (rows 1-24 HS, rows 25-48 Laplace control; HS only: sbatch --array=1-24 banded_aa_batch.slurm). n = 500, 8000 sweeps.
# E29: AT MOST 500 TASKS PER BATCH; guard below. Estimated cost 8 core-hours for 48 tasks (4 core-hours for the 24 HS tasks): pinned
# about 9-10 min per chain (layer-2 measurement: 480-710 s). The 1 h limit is about 6x that.
# Submit from the run folder:  sbatch banded_aa_batch.slurm   (or sbatch --array=1-24 banded_aa_batch.slurm)
set -uo pipefail
if [ "${SLURM_ARRAY_TASK_COUNT:-0}" -gt 500 ]; then echo "E29 violation: array of ${SLURM_ARRAY_TASK_COUNT} tasks > 500" >&2; exit 2; fi
R=$(pwd); MAN=banded_aa_manifest.csv; OUT=out_banded_aa; i=${SLURM_ARRAY_TASK_ID:?}
scratch=$HOME/BQTF/tmp/${SLURM_ARRAY_JOB_ID:?}_$i
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
echo "[$(date -Is)] host=$(hostname) job=${SLURM_ARRAY_JOB_ID}_$i manifest=$MAN"
Rscript --vanilla $R/code/E31_Engines/banded_validate_run.R $R/code $R/$MAN $R/$OUT $i
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
