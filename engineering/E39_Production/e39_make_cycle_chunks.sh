#!/bin/bash
# E39 Part 1 cycle chunks (Onizuka HS + Laplace, ADMM; VS/S; n 500/1000/2000): every prepared 500-task cycle batch file, split into 5 chunks
# of 100 array tasks (task index = FIRST + array id - 1, so sub-ranges are exact). Order: longest fits first (n = 2000, then 1000, then 500;
# ADMM before Onizuka within n). Run on NOTS (pure text, no R):  bash e39_make_cycle_chunks.sh > refill/chunks/10_part1_cycle.txt
set -euo pipefail
O=/scratch/fb31/BQTF/runs/E-T21-CYCLE-20261206; A=/scratch/fb31/BQTF/runs/E-T21-CYCLE-ADMM-20261207
for n in 2000 1000 500; do
  for spec in "$A|code/E31_Engines/cycle_batches/admm" "$O|code/E31_Engines/cycle_batches/banded"; do
    root=${spec%%|*}; bd=${spec#*|}
    tail -n +2 "$root/$bd/batches.tsv" | while IFS=$'\t' read -r order name m b nz nn first last tasks rest; do
      [ "$nn" = "$n" ] || continue; file=$(awk -F'\t' -v o="$order" '$1 == o {print $12}' "$root/$bd/batches.tsv")
      [ "$tasks" = 500 ] || { echo "unexpected batch size $tasks in $name" >&2; exit 1; }
      for k in 0 1 2 3 4; do lo=$((k * 100 + 1)); hi=$((k * 100 + 100)); echo "p1_${name}_c$k|$root|$bd/$file|$lo-$hi|100|"; done
    done
  done
done
