#!/bin/bash
#SBATCH --job-name=bqtf-e45
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=24G
#SBATCH --time=24:00:00
#SBATCH --output=logs/%x_%A_%a.out
# E45 (HQ 12-11): SPod S08 1 Hz window, sensor d, n = 7,200; 6 fits (H, ADMM x tau .01/.05/.10). Array id = manifest row. From the E45 run folder:
#   sbatch --array=1-6 code/engineering/E45_SPod_1Hz_Window/e45_batch.slurm            (E45)
#   sbatch --array=1-3 code/engineering/E45_SPod_1Hz_Window/e45_batch.slurm e45b_manifest.csv   (E45b, kappa 1e-5)
# Budget: ours peaked at 1.7 GB at n = 2000 and ran 33-63 min at n = 4000 (E38/E42); ADMM up to 3.8 h at n = 4000 (E42). n = 7,200: 24 GB, 24 h.
set -uo pipefail
R=$(pwd); i=${SLURM_ARRAY_TASK_ID:?}
scratch=/scratch/$USER/BQTF/tmp/e45_${SLURM_ARRAY_JOB_ID:?}_$i
export TMPDIR=$scratch/tmp R_USER_CACHE_DIR=$scratch/rcpp-cache
mkdir -p "$TMPDIR" "$R_USER_CACHE_DIR" "$R/out"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1; module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 MAKEFLAGS=-j1
unset E31_CFG_OVERLAY
echo "[$(date -Is)] host=$(hostname) job=${SLURM_ARRAY_JOB_ID}_$i"
( cd code && sha256sum -c --quiet SHA256SUMS ) || { echo "code snapshot SHA256SUMS check failed" >&2; exit 3; }
E=$R/code/engineering/E45_SPod_1Hz_Window
Rscript --vanilla $E/e45_run.R $R/code $E/data/spod_s08_2018-06-15_1310-1510_1hz.csv $E/${1:-e45_manifest.csv} $R/out $i      # optional arg: manifest in the E45 folder (E45b: e45b_manifest.csv)
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
