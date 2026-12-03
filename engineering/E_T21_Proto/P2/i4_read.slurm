#!/bin/bash
#SBATCH --job-name=bqtf-t21-p2-i4read
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=00:20:00
#SBATCH --output=logs/%x_%j.out
# E-T21 diagnostic I4 read (post-processing) after job 3051908. Submit from the run folder:  sbatch i4_read.slurm
set -euo pipefail   # H28: any failing step fails the job
R=$HOME/BQTF/runs/E-T21-P2-20261203
module purge >/dev/null 2>&1
module load GCC/14.3.0 R/4.5.2
export R_LIBS_USER=$HOME/BQTF/ops/Rlib:$HOME/R/library OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1
cd $R
rm -f read/coreh_i4.csv read/read_i4.txt   # no stale accounting or output
{ echo "file,coreh"; grep -E '^"?P2_VS_n4000_s1_ch[01][.]rds' read/coreh.csv
  sacct -j 3051908 --format=JobID%20,TotalCPU -P -n | awk -F'|' '$1 ~ /[.]batch$/ {
    split($1, a, "[_.]"); t = $2; d = 0; if (index(t, "-")) { split(t, b, "-"); d = b[1]; t = b[2] }
    n = split(t, p, ":"); s = (n == 3) ? p[1] * 3600 + p[2] * 60 + p[3] : p[1] * 60 + p[2]
    printf "P2i4_VS_n4000_s1_ch%d.rds,%.6f\n", a[2], (d * 86400 + s) / 3600 }'; } > read/coreh_i4.csv
[ "$(wc -l < read/coreh_i4.csv)" -eq 5 ] || { echo "coreh_i4.csv: expected header + 4 rows"; cat read/coreh_i4.csv; exit 1; }
cat read/coreh_i4.csv
Rscript --vanilla i4_read.R $R read/coreh_i4.csv > read/read_i4.txt 2>&1 || { echo "i4 read FAILED"; cat read/read_i4.txt; exit 1; }
echo "i4 read ok"
