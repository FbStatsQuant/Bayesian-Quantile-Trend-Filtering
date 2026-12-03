#!/bin/bash
#SBATCH --job-name=bqtf-t21-p3-check
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=6G
#SBATCH --time=01:30:00
#SBATCH --output=logs/%x_%j.out
# E-T21 P3 lead: sampler checks. KIND = tests (test 11 + test 14 on the patched sampler) or repro (existing hypers bit-identical to 9f2476f).
# Submit from the run folder:  cd ~/BQTF/runs/E-T21-P3-20261203 && sbatch p3_check.slurm tests   (or: repro)
bash $HOME/BQTF/runs/E-T21-P3-20261203/p3_task.sh ${1:?}
