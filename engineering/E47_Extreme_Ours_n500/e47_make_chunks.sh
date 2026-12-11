#!/bin/bash
# E47 chunk list for e39_refill.sh: chunks of 100 array tasks; one joint chunk (alternating kappa) then three individual chunks, repeated,
# so the long joint chains start early. Usage: bash e47_make_chunks.sh RUN_ROOT > refill/chunks/e47_chunks.txt
set -euo pipefail
RUN=${1:?run root}; ji=0; jk=0
for c in $(seq 0 71); do
  if [ $((c % 3)) -eq 0 ]; then
    k=$([ $((ji % 2)) -eq 0 ] && echo 1e3 || echo 1e4); jc=$((ji / 2)); lo=$((jc * 100 + 1)); hi=$((jc * 100 + 100))
    echo "e47_J_k${k}_c$(printf %03d $jc)|$RUN|e47_batch.slurm|${lo}-${hi}|100|joint_k${k} e47_joint_k${k}.csv out_joint_k${k}"; ji=$((ji + 1))
  fi
  lo=$((c * 100 + 1)); hi=$((c * 100 + 100))
  echo "e47_H_c$(printf %03d $c)|$RUN|e47_batch.slurm|${lo}-${hi}|100|ind e47_ind.csv out_ind"
done
