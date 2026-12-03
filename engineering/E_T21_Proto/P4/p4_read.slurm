#!/bin/bash
#SBATCH --job-name=bqtf-t21-p4-read
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=00:20:00
#SBATCH --output=logs/%x_%j.out
# E-T21 P4 lead: the reading (proto_p4_read.R) of the P4 results against the P2 lead's G files (out/) and G5 files (out_g5/; H06), read-only.
# Submit from the run folder:  cd ~/BQTF/runs/E-T21-P4-20261203 && sbatch p4_read.slurm
set -uo pipefail
R=$HOME/BQTF/runs/E-T21-P4-20261203
module purge >/dev/null 2>&1
module load GCC/14.3.0 R/4.5.2
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
cd $R
echo "[$(date -Is)] host=$(hostname) job=$SLURM_JOB_ID"
P2=$HOME/BQTF/runs/E-T21-P2-20261203
Rscript --vanilla $R/proto_p4_read.R $R/out $P2/out $P2/out_g5 $R/coreh.csv P4 G G5
rc=$?
echo "[$(date -Is)] exit=$rc"
exit $rc
