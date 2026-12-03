#!/bin/bash
#SBATCH --job-name=bqtf-t21-p2-read
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=8G
#SBATCH --time=00:30:00
#SBATCH --output=logs/%x_%j.out
# E-T21 P2 lead: v1 reading on a compute node (post-processing only). Submit from the run folder after all v1 and G5 tasks are done:
#   cd ~/BQTF/runs/E-T21-P2-20261203 && sbatch p2_read_v1.slurm
set -euo pipefail   # H28 (Astra-H 4462caf): any failing step fails the job
R=$HOME/BQTF/runs/E-T21-P2-20261203
module purge >/dev/null 2>&1
module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1
mkdir -p $R/read && cd $R
rm -f read/sacct_totalcpu.txt read/coreh.csv read/diag_v1.txt read/read_v1.txt   # no stale accounting or output
sacct -j 3051483,3051509,3051510,3051674,3051675 --format=JobID%20,TotalCPU -P -n > read/sacct_totalcpu.txt
[ -s read/sacct_totalcpu.txt ] || { echo "sacct output empty"; exit 1; }
Rscript --vanilla p2_v1_prep.R $R read/sacct_totalcpu.txt > read/diag_v1.txt 2>&1 || { echo "prep FAILED"; cat read/diag_v1.txt; exit 1; }
[ -s read/coreh.csv ] || { echo "coreh.csv missing"; exit 1; }; echo "prep ok"
Rscript --vanilla proto1_read_p2.R $R/out read/coreh.csv $R/out_g5 > read/read_v1.txt 2>&1 || { echo "read FAILED"; cat read/read_v1.txt; exit 1; }
echo "read ok"
