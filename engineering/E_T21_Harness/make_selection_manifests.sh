#!/bin/bash
# E31 selection run (SELECTION_SPEC v1.2): builds the master manifest and the per-batch manifests (<= 500 rows each, E29). Bash only.
# Usage: make_selection_manifests.sh OUTDIR [FALLBACK]
#   FALLBACK = space-separated arms on the fixed-sigma fallback (E32 failed), e.g. "P6"; they run sigma "fixed" on the Normal designs and
#   are left out of the veto designs (spec s6.7 item 7). Default "": every arm learns sigma.
# Arms per baseline: VS runs G (= Gamma(1, 1e-3), the comparator), P2-P6; S runs G5 (the comparator, Gamma(1, 5e-4)), G (= G3,
# secondary, P1's base), P2-P6. P1 is NOT here: its manifest is built after G3's results (select_read.R gate stage, spec s4).
# Order (spec s7): tails n500, tails n2000, veto n2000, median n500 + n2000 -> sel_b01..; n4000 separately -> sel_n4000.csv, and its 2-task
# benchmark sel_bench.csv (rows of sel_n4000.csv, same task names, so the batch reuses them).
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd); out=${1:?outdir}; fb=${2:-}; mkdir -p "$out"
SEEDS="101 102 103 104 105 106 107 108"; NCH=4; IT=30000; BU=10000; HDR="task,prior,baseline,n,tau,noise,data_seed,chain,sigma_mode,rough,iter,burn"
arms() { local b=$1; if [ "$b" = "VS" ]; then echo "G P2 P3 P4 P5 P6"; else echo "G5 G P2 P3 P4 P5 P6"; fi; }
sig() { case " $fb " in *" $1 "*) echo fixed ;; *) echo learned ;; esac; }
rows() { # BLOCKNAME "NS" "TAUS" NOISE
  local blk=$1 ns=$2 taus=$3 nz=$4
  for b in VS S; do for p in $(arms $b); do
    s=$(sig $p); if [ "$nz" != "Normal" ] && [ "$s" = "fixed" ]; then continue; fi
    bash "$here/make_manifest.sh" "sel" "$p" "$b" "$ns" "$taus" "$SEEDS" $NCH $IT $BU "$s" default "$nz" 1
  done; done; }
{ rows tails "500" "0.05 0.25" Normal; rows tails "2000" "0.05 0.25" Normal
  rows veto "2000" "0.5" Beta; rows veto "2000" "0.5" Mixed
  rows median "500 2000" "0.5" Normal; } > "$out/sel_master_body.csv"
{ echo "$HDR"; cat "$out/sel_master_body.csv"; } > "$out/sel_master.csv"
split -l 500 -d -a 2 --additional-suffix=.body "$out/sel_master_body.csv" "$out/sel_b"
for f in "$out"/sel_b*.body; do g=${f%.body}; { echo "$HDR"; cat "$f"; } > "$g.csv"; rm -f "$f"; done
rm -f "$out/sel_master_body.csv"
rows median "4000" "0.5" Normal > "$out/sel_n4000.body"; { echo "$HDR"; cat "$out/sel_n4000.body"; } > "$out/sel_n4000.csv"; rm -f "$out/sel_n4000.body"
{ echo "$HDR"; grep -E '^sel_(G|P6)_VS_n4000_t0.5_s101_ch0,' "$out/sel_n4000.csv"; } > "$out/sel_bench.csv"
for f in "$out"/sel_*.csv; do echo "$(basename "$f") $(($(wc -l < "$f") - 1))"; done
