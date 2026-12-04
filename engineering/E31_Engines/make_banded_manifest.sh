#!/bin/bash
# Banded-vs-pinned validation manifest builder (bash only; no R on the PC). Usage:
#   make_banded_manifest.sh > banded_validate_manifest.csv
# Cells: prior {lap, hs} x baseline {VS, S} x (tau:noise) {0.05:Beta, 0.50:Normal, 0.95:Mixed} = 12; data seed 1; n = 500;
# 4 chains per arm; impl {pinned, banded}. 12 x 4 x 2 = 96 tasks (48 pinned + 48 banded). 8,000 sweeps, 2,000 burn-in.
echo "task,impl,prior,baseline,n,tau,noise,data_seed,chain,iter,burn"
for impl in pinned banded; do for prior in lap hs; do for b in VS S; do for tn in 0.05:Beta 0.50:Normal 0.95:Mixed; do
  t=${tn%%:*}; nz=${tn##*:}
  for c in 0 1 2 3; do
    echo "bv_${impl}_${prior}_${b}_n500_t${t}_${nz}_s1_ch${c},${impl},${prior},${b},500,${t},${nz},1,${c},8000,2000"
  done
done; done; done; done
