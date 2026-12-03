#!/bin/bash
#SBATCH --job-name=bqtf-t21-p3-read
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=8G
#SBATCH --time=00:30:00
#SBATCH --output=logs/%x_%j.out
# E-T21 P3 lead: the pilot reading (post-processing only). Core-h from sacct for the P3 jobs, then proto_p3_read.R against lead P2's G (and
# G5) files, read only. Submit from the run folder:  cd ~/BQTF/runs/E-T21-P3-20261203 && sbatch p3_read.slurm JOBIDS
#   JOBIDS = comma-separated P3 array jobs (3051499,3051596,3051597). Writes read/cpu.csv and read/read_result.txt.
set -uo pipefail
R=$HOME/BQTF/runs/E-T21-P3-20261203; P2=$HOME/BQTF/runs/E-T21-P2-20261203
module purge >/dev/null 2>&1
module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1
mkdir -p $R/read && cd $R
sacct -j ${1:?} -P -n -o JobID,TotalCPU > read/sacct.txt
Rscript --vanilla p3_cpu.R proto_p3_run_v1.R read/sacct.txt read/cpu.csv
Rscript --vanilla proto_p3_read.R out $P2/out,$P2/out_g5 read/cpu.csv P3 > read/read_result.txt
rc=$?; cat read/read_result.txt; echo "exit=$rc"; exit $rc
