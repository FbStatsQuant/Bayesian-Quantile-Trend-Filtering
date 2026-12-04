#!/bin/bash
# Generator of the Onizuka cycle batch files (bash only; no R on the PC). Usage:
#   make_cycle_batches.sh IMPL OUTDIR        IMPL = banded | pinned: writes OUTDIR/*.slurm (one per batch), OUTDIR/batches.tsv
#   make_cycle_batches.sh pilot OUTFILE      writes the pilot's global task indices (one per line)
# Grid arithmetic (config_cycle.R task_grid = expand.grid(seed, tau, noise, n, baseline, method), first factor fastest; methods
# admm, onizuka_lap, onizuka_hs; seeds 1:100; taus 0.05 .. 0.95 (5); noises Normal, Beta, Mixed; n 500, 1000, 2000; baselines VS, S):
#   index = 1 + (seed-1) + 100 (tau_i-1) + 500 (noise_i-1) + 1500 (n_i-1) + 4500 (base_i-1) + 9000 (method_i-1)
# so one batch = one (method, baseline, n, noise) block of 500 consecutive indices (5 taus x 100 seeds), uniform n for the time limit.
# cycle_batches_check.R verifies these ranges against task_grid(cfg) on NOTS.
# Time and memory by n (the per-sweep cost of the banded sampler was ~5-9 ms at n = 500, measured in job 3078464, i.e. 1 min per fit;
# n = 1000 and 2000 are extrapolated and generous, to be tightened by the pilot):
#   banded: n 500 -> 00:30:00 4G; 1000 -> 01:00:00 4G; 2000 -> 02:00:00 6G
#   pinned: n 500 -> 02:00:00 4G (measured 8-12 min); 1000 -> 04:00:00 4G (extrapolated ~1 h); 2000 -> not set: the extrapolated 9-11 h per
#           fit exceeds the standard 8 h limit; set PINNED_N2000_TIME=HH:MM:SS to generate (decision (e)).
set -euo pipefail
mode=${1:?usage}; dir=$(cd "$(dirname "$0")" && pwd)
noise_i() { case $1 in Normal) echo 1;; Beta) echo 2;; Mixed) echo 3;; esac; }
n_i() { case $1 in 500) echo 1;; 1000) echo 2;; 2000) echo 3;; esac; }
base_i() { case $1 in VS) echo 1;; S) echo 2;; esac; }
method_i() { case $1 in lap) echo 2;; hs) echo 3;; esac; }
if [ "$mode" = "pilot" ]; then
  out=${2:?OUTFILE}; : > "$out"
  # pilot: lap, hs x VS, S x n 500, 1000, 2000 x tau 0.05, 0.50, 0.95 (tau_i 1, 3, 5) x seeds 1, 2, Normal noise: 72 tasks
  for m in lap hs; do for b in VS S; do for n in 500 1000 2000; do for ti in 1 3 5; do for s in 1 2; do
    echo $((1 + (s-1) + 100*(ti-1) + 500*($(noise_i Normal)-1) + 1500*($(n_i $n)-1) + 4500*($(base_i $b)-1) + 9000*($(method_i $m)-1))) >> "$out"
  done; done; done; done; done
  echo "pilot indices: $(wc -l < "$out") tasks -> $out"; exit 0
fi
impl=$mode; out=${2:?OUTDIR}; mkdir -p "$out"
case $impl in banded) T500=00:30:00; T1000=01:00:00; T2000=02:00:00; M2000=6G;;
              pinned) T500=02:00:00; T1000=04:00:00; T2000=${PINNED_N2000_TIME:-}; M2000=6G
                      [ -n "$T2000" ] || { echo "pinned n = 2000 has no time limit: set PINNED_N2000_TIME (extrapolated 9-11 h per fit)" >&2; exit 3; };;
              *) echo "IMPL must be banded or pinned" >&2; exit 1;; esac
tl() { case $1 in 500) echo $T500;; 1000) echo $T1000;; 2000) echo $T2000;; esac; }
ml() { case $1 in 2000) echo $M2000;; *) echo 4G;; esac; }
tab=$'\t'; : > "$out/batches.tsv"
echo "order${tab}name${tab}method${tab}baseline${tab}noise${tab}n${tab}first${tab}last${tab}tasks${tab}time${tab}mem${tab}slurm${tab}impl" >> "$out/batches.tsv"
nb=36; order=0
for n in 500 1000 2000; do for m in lap hs; do for b in VS S; do for nz in Normal Beta Mixed; do
  order=$((order+1)); first=$((1 + 500*($(noise_i $nz)-1) + 1500*($(n_i $n)-1) + 4500*($(base_i $b)-1) + 9000*($(method_i $m)-1))); last=$((first+499))
  name=$(printf 'b%02d_%s_%s_n%04d_%s' $order $m $b $n $nz); file="$name.slurm"
  sed -e "s/@@JOB@@/e31_onz_b$(printf '%02d' $order)/; s/@@MEM@@/$(ml $n)/; s/@@TIME@@/$(tl $n)/; s/@@COUNT@@/500/g; s/@@ORDER@@/$order/; s/@@NBATCH@@/$nb/" \
      -e "s/@@METHOD@@/$m/; s/@@BASELINE@@/$b/; s/@@NOISE@@/$nz/; s/@@N@@/$n/; s/@@FIRST@@/$first/g; s/@@LAST@@/$last/; s/@@IMPL@@/$impl/g; s/@@FILE@@/$file/" \
      "$dir/cycle_batch.slurm.tmpl" > "$out/$file"
  echo "${order}${tab}${name}${tab}${m}${tab}${b}${tab}${nz}${tab}${n}${tab}${first}${tab}${last}${tab}500${tab}$(tl $n)${tab}$(ml $n)${tab}${file}${tab}${impl}" >> "$out/batches.tsv"
done; done; done; done
echo "wrote $order batches ($impl) -> $out"
