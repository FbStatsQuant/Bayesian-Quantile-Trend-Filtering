#!/bin/bash
#SBATCH --job-name=bqtf-e48-lms
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=01:00:00
#SBATCH --output=logs/%x_%j.out
# E48 LMS benchmark (gamlss::lms per sex). gamlss is NOT in R/4.5.2 on NOTS (nor on Owls); the R/4.2.2 module's site library has gamlss 5.4-12.
# From the E48 run folder:  sbatch code/engineering/E48_Growth_Rerun/e48_lms.slurm
set -uo pipefail
R=$(pwd); mkdir -p "$R/lms"
export TMPDIR=/scratch/$USER/BQTF/tmp/e48_lms_${SLURM_JOB_ID:?}; mkdir -p "$TMPDIR"; trap 'rm -rf -- "$TMPDIR"' EXIT
module purge >/dev/null 2>&1; module load GCC/12.2.0 OpenMPI/4.1.4 R/4.2.2
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1
echo "[$(date -Is)] host=$(hostname) job=$SLURM_JOB_ID"
( cd code && sha256sum -c --quiet SHA256SUMS ) || { echo "code snapshot SHA256SUMS check failed" >&2; exit 3; }
Rscript --vanilla $R/code/engineering/E48_Growth_Rerun/e48_lms.R $R/code/applications/Growth/data/fdgs.csv $R/lms $R/code/engineering/E48_Growth_Rerun/reference
rc=$?; echo "[$(date -Is)] exit=$rc"; exit $rc
