#!/bin/bash
#SBATCH --job-name=bqtf-t21-sfrp-check
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --mem=6G
#SBATCH --time=01:30:00
#SBATCH --output=logs/%x_%j.out
# E-T21 lead SF-RP: sampler checks. KIND = test15 (ramp-Pareto, with WRONG controls), test11 (P1/P2 floors, on the copy), tests (both)
# or repro (existing hypers bit-identical to 9f2476f).
# Submit from the run folder:  cd ~/BQTF/runs/E-T21-SFRP-20261203 && sbatch rp_check.slurm test15   (or: test11, tests, repro)
bash $HOME/BQTF/runs/E-T21-SFRP-20261203/rp_task.sh ${1:?}
