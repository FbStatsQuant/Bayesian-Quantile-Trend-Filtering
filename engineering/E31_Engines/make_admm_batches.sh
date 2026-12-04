#!/bin/bash
# Generator of the 18 ADMM cycle batch files (day 2; bash only). Usage:  make_admm_batches.sh OUTDIR   (committed output: cycle_batches/admm/)
# Grid arithmetic as make_cycle_batches.sh (method admm = method_i 1, so ADMM is indices 1-9000):
#   index = 1 + (seed-1) + 100 (tau_i-1) + 500 (noise_i-1) + 1500 (n_i-1) + 4500 (base_i-1)
# One batch = one (baseline, noise, n) block of 500 consecutive indices (5 taus x 100 seeds). Order: n = 500 (batches 1-6), 1000 (7-12),
# 2000 (13-18); within an n: VS then S; Normal, Beta, Mixed. cycle_batches_check.R-style verification: admm_batches_check.R.
# ======== THE ONE MARKED PARAMETER: time limit per n (HH:MM:SS), from admm_pilot_read.R "suggested_time_limit". ========
ADMM_TIME_N500=${ADMM_TIME_N500:-00:30:00}     # HQ O17/E34
ADMM_TIME_N1000=${ADMM_TIME_N1000:-00:45:00}   # HQ O17/E34
ADMM_TIME_N2000=${ADMM_TIME_N2000:-01:00:00}   # HQ O17/E34
# ==========================================================================================================================
# Set by HQ O17/E34 after the E33 pilot and solver test (variant (i), retry cap 300,000). A value of SET_FROM_PILOT would give "#SBATCH --time=SET_FROM_PILOT", which sbatch rejects.
set -euo pipefail
out=${1:?OUTDIR}; dir=$(cd "$(dirname "$0")" && pwd); mkdir -p "$out"
for t in "$ADMM_TIME_N500" "$ADMM_TIME_N1000" "$ADMM_TIME_N2000"; do
  [ "$t" = SET_FROM_PILOT ] || [[ "$t" =~ ^[0-9]{2}:[0-5][0-9]:[0-5][0-9]$ ]] || { echo "bad time limit '$t' (HH:MM:SS)" >&2; exit 1; }
done
tl() { case $1 in 500) echo "$ADMM_TIME_N500";; 1000) echo "$ADMM_TIME_N1000";; 2000) echo "$ADMM_TIME_N2000";; esac; }
noise_i() { case $1 in Normal) echo 1;; Beta) echo 2;; Mixed) echo 3;; esac; }
n_i() { case $1 in 500) echo 1;; 1000) echo 2;; 2000) echo 3;; esac; }
base_i() { case $1 in VS) echo 1;; S) echo 2;; esac; }
tab=$'\t'; : > "$out/batches.tsv"
echo "order${tab}name${tab}method${tab}baseline${tab}noise${tab}n${tab}first${tab}last${tab}tasks${tab}time${tab}mem${tab}slurm" >> "$out/batches.tsv"
order=0
for n in 500 1000 2000; do for b in VS S; do for nz in Normal Beta Mixed; do
  order=$((order+1)); first=$((1 + 500*($(noise_i $nz)-1) + 1500*($(n_i $n)-1) + 4500*($(base_i $b)-1))); last=$((first+499))
  name=$(printf 'a%02d_admm_%s_n%04d_%s' $order $b $n $nz); file="$name.slurm"
  sed -e "s/@@JOB@@/e31_adm_a$(printf '%02d' $order)/; s/@@TIME@@/$(tl $n)/; s/@@COUNT@@/500/g; s/@@ORDER@@/$order/" \
      -e "s/@@BASELINE@@/$b/; s/@@NOISE@@/$nz/; s/@@N@@/$n/; s/@@FIRST@@/$first/g; s/@@LAST@@/$last/; s/@@FILE@@/$file/" \
      "$dir/cycle_batch_admm.slurm.tmpl" > "$out/$file"
  echo "${order}${tab}${name}${tab}admm${tab}${b}${tab}${nz}${tab}${n}${tab}${first}${tab}${last}${tab}500${tab}$(tl $n)${tab}2G${tab}${file}" >> "$out/batches.tsv"
done; done; done
echo "wrote $order ADMM batches -> $out"
