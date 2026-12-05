#!/bin/bash
#SBATCH --job-name=bqtf-t21-j1j2
#SBATCH --partition=commons
#SBATCH --array=1-34
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=01:00:00
#SBATCH --output=/scratch/fb31/BQTF/runs/E-T21-J1J2/logs/%x_%A_%a.out
# E-T21-J1J2 (TD optional checks J1 and J2, CHECK_DOSSIER.md section 4). One array of 34 tasks (E29: at most 500).
#   task 1      : J1 (h_tau and mbar_tau, 3 families x 11 levels; deterministic)
#   tasks 2..34 : J2, one task per (noise, tau) = 3 x 11, both baselines inside, so 66 cells
# Before submitting:  RUN=/scratch/fb31/BQTF/runs/E-T21-J1J2; mkdir -p $RUN/code $RUN/out $RUN/logs; copy j1j2_* from the repo's engineering/E_T21_DesignChecks/J1J2/ into $RUN/code/.
# Writes only under $RUN/out, $RUN/logs and /scratch/$USER/BQTF/tmp; reads the generator source and the R library under $HOME (read only).
set -euo pipefail
if [ "${SLURM_ARRAY_TASK_COUNT:-1}" -gt 500 ]; then echo "E29: array of ${SLURM_ARRAY_TASK_COUNT} tasks exceeds 500; refusing to run" >&2; exit 2; fi
RUN=/scratch/fb31/BQTF/runs/E-T21-J1J2
CODE=${CODE:-$RUN/code}
OUT=$RUN/out
GEN_SRC=${GEN_SRC:-$HOME/BQTF/runs/E21-E1-20261202/code/experiments/interior_quantiles/individual_nots_20261003/source/Individual_Sampler_PMALA_Augmented.R}
TASK=${SLURM_ARRAY_TASK_ID:?this file is an array job}
TMP=/scratch/${USER:-$(id -un)}/BQTF/tmp/E-T21-J1J2/${SLURM_ARRAY_JOB_ID:-0}_${TASK}
mkdir -p "$OUT" "$TMP"
trap 'rm -rf "$TMP"' EXIT
export TMPDIR=$TMP
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1
echo "[$(date -Is)] host=$(hostname) job=${SLURM_JOB_ID:-} array=${SLURM_ARRAY_JOB_ID:-} task=$TASK count=${SLURM_ARRAY_TASK_COUNT:-1}"
[ -r "$GEN_SRC" ] || { echo "generator source not readable: $GEN_SRC" >&2; exit 3; }
[ -r "$CODE/j1j2_task.R" ] || { echo "code not found in $CODE" >&2; exit 3; }
sha256sum "$GEN_SRC" "$CODE"/j1j2_common.R "$CODE"/j1j2_task.R
if Rscript --vanilla "$CODE/j1j2_task.R" "$TASK" "$GEN_SRC" "$OUT"; then rc=0; else rc=$?; fi
echo "[$(date -Is)] exit=$rc"
exit $rc
