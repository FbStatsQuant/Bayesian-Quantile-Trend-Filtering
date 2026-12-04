#!/bin/bash
# E-T21 harness manifest builder (bash only; no R on the PC). Usage:
#   make_manifest.sh NAME "PRIORS" "BASELINES" "NS" "TAUS" "SEEDS" NCHAINS ITER BURN [SIGMA_MODE] [ROUGH] > NAME.csv
# e.g. make_manifest.sh smoke "G P1 P2 P3 P4 P5 P6" "VS S" "500 2000" "0.5" "1" 2 30000 10000
name=$1; priors=$2; bases=$3; ns=$4; taus=$5; seeds=$6; nch=$7; iter=$8; burn=$9; sm=${10:-default}; rg=${11:-default}
echo "task,prior,baseline,n,tau,noise,data_seed,chain,sigma_mode,rough,iter,burn"
for p in $priors; do for b in $bases; do for n in $ns; do for t in $taus; do for s in $seeds; do for c in $(seq 0 $((nch - 1))); do
  echo "${name}_${p}_${b}_n${n}_t${t}_s${s}_ch${c},$p,$b,$n,$t,Normal,$s,$c,$sm,$rg,$iter,$burn"
done; done; done; done; done; done
