#!/bin/bash
# A/A control manifest: a SECOND, independent set of pinned chains for the layer-2 cells (bash only; no R on the PC). Usage:
#   make_aa_manifest.sh > banded_aa_manifest.csv
# Same 12 cells as banded_validate_manifest.csv (prior {hs, lap} x baseline {VS, S} x tau:noise {0.05:Beta, 0.50:Normal, 0.95:Mixed}), data seed 1,
# n = 500, impl pinned, chains 4-7: the runner's MCMC seed is data_seed + 1000 + 1e6 * chain, so these seeds differ from set A (chains 0-3).
# The 24 HS tasks come FIRST (rows 1-24, `--array=1-24` for HS only); the 24 Laplace control tasks are rows 25-48. 8,000 sweeps, 2,000 burn-in.
echo "task,impl,prior,baseline,n,tau,noise,data_seed,chain,iter,burn"
for prior in hs lap; do for b in VS S; do for tn in 0.05:Beta 0.50:Normal 0.95:Mixed; do
  t=${tn%%:*}; nz=${tn##*:}
  for c in 4 5 6 7; do
    echo "bvB_pinned_${prior}_${b}_n500_t${t}_${nz}_s1_ch${c},pinned,${prior},${b},500,${t},${nz},1,${c},8000,2000"
  done
done; done; done
