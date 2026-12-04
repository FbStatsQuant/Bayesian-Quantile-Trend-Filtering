#!/bin/bash
# Laplace S-cell rerun manifest (bash only; no R on the PC). Usage:  make_lapS_manifest.sh > banded_lapS_manifest.csv
# Cell lap | S | tau 0.50 | Normal, n = 500, data seed 1: the SAME data as the layer-2 validation cell lap|S|0.50|Normal (job 3078464).
# Independent chains with NEW seeds (chains 4-11; the old set used chains 0-3; the runner seed is data_seed + 1000 + 1e6 * chain, +5e5 for banded):
# 8 pinned and 8 banded chains. 8,000 sweeps, 2,000 burn-in. 16 tasks.
echo "task,impl,prior,baseline,n,tau,noise,data_seed,chain,iter,burn"
for impl in pinned banded; do for c in 4 5 6 7 8 9 10 11; do
  echo "bvL_${impl}_lap_S_n500_t0.50_Normal_s1_ch${c},${impl},lap,S,500,0.50,Normal,1,${c},8000,2000"
done; done
