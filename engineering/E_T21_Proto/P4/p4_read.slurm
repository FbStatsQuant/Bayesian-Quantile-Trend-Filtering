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
# H28: stop before reading if the core-h table is missing, short, or does not cover every result file (it is prepared from sacct
# before submission, from finished jobs only); the job exits non-zero if the reader errors.
test -s coreh.csv || { echo "H28: coreh.csv missing"; exit 4; }
for f in out/*.rds; do grep -q "^$(basename $f)," coreh.csv || { echo "H28: no core-h row for $(basename $f)"; exit 4; }; done
[ "$(ls out/*.rds | wc -l)" -eq 24 ] || { echo "H28: expected 24 P4 result files"; exit 4; }
P2=$HOME/BQTF/runs/E-T21-P2-20261203
Rscript --vanilla $R/proto_p4_read.R $R/out $P2/out $P2/out_g5 $R/coreh.csv P4 G G5
rc=$?
echo "[$(date -Is)] exit=$rc"
exit $rc
