#!/bin/bash
# E-T21 harness manifest builder (bash only; no R on the PC). Usage:
#   make_manifest.sh NAME "PRIORS" "BASELINES" "NS" "TAUS" "SEEDS" NCHAINS ITER BURN [SIGMA_MODE] [ROUGH] [NOISE] [NOHEADER] > NAME.csv
# e.g. make_manifest.sh smoke "G P1 P2 P3 P4 P5 P6" "VS S" "500 2000" "0.5" "1" 2 30000 10000
# NOISE (default Normal): Normal, Beta or Mixed (the paper's simulate_data ids); the noise is part of the task name only when not Normal,
# so the smoke and hcheck task names are unchanged. NOHEADER = 1 omits the header line (for concatenation).
name=$1; priors=$2; bases=$3; ns=$4; taus=$5; seeds=$6; nch=$7; iter=$8; burn=$9; sm=${10:-default}; rg=${11:-default}; nz=${12:-Normal}; nh=${13:-0}
[ "$nh" = "1" ] || echo "task,prior,baseline,n,tau,noise,data_seed,chain,sigma_mode,rough,iter,burn"
tag=""; [ "$nz" = "Normal" ] || tag="_${nz}"
for p in $priors; do for b in $bases; do for n in $ns; do for t in $taus; do for s in $seeds; do for c in $(seq 0 $((nch - 1))); do
  echo "${name}_${p}_${b}${tag}_n${n}_t${t}_s${s}_ch${c},$p,$b,$n,$t,$nz,$s,$c,$sm,$rg,$iter,$burn"
done; done; done; done; done; done
