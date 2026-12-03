#!/bin/bash
#SBATCH --job-name=bqtf-t21-p4-test9
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=00:30:00
#SBATCH --output=logs/%x_%j.out
# E-T21 P4 lead: powered test 9 (p4_test9_powered.R) against the run snapshot's sampler. Submit from the run folder:
#   cd ~/BQTF/runs/E-T21-P4-20261203 && sbatch p4_test9.slurm
set -uo pipefail
R=$HOME/BQTF/runs/E-T21-P4-20261203
scratch=$HOME/BQTF/tmp/${SLURM_JOB_ID:?}
export TMPDIR=$scratch/tmp; mkdir -p "$TMPDIR"; trap 'rm -rf -- "$scratch"' EXIT
module purge >/dev/null 2>&1
module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
cd $R/code
echo "[$(date -Is)] host=$(hostname) job=$SLURM_JOB_ID"
Rscript --vanilla $R/p4_test9_powered.R $R/code $R/test9/p4_test9_powered.rds
rc=$?
echo "[$(date -Is)] exit=$rc"
exit $rc
