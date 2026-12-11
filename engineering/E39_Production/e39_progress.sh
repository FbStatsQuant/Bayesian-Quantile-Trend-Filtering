#!/bin/bash
# E39 progress snapshot from any machine with the ssh alias nots (read-only; the find over cycle tasks/ takes 1-3 min).
# E39 progress snapshot (read-only: find/wc/squeue/grep on the login node).
ssh -o BatchMode=yes nots 'date "+%F %T %Z"; RF=/scratch/fb31/BQTF/runs/E39-prod-k1e3-20261211
a=$(find /scratch/fb31/BQTF/runs/E-T21-CYCLE-ADMM-20261207/tasks -name SUCCESS 2>/dev/null | wc -l)
o=$(find /scratch/fb31/BQTF/runs/E-T21-CYCLE-20261206/tasks -name SUCCESS 2>/dev/null | wc -l)
h=$(ls $RF/out 2>/dev/null | grep -c "_H_"); x=$(ls $RF/out 2>/dev/null | grep -vc "_H_")
echo "cycle ADMM $a/9000 | cycle Onizuka $o/18000 | E39 runner H $h, other $x (of 9000+3600 incl. 900 air H)"
echo "chunks submitted $(wc -l < $RF/refill/submitted.tsv)/397 | R=$(squeue -u fb31 -h -r -t R | wc -l) PD=$(squeue -u fb31 -h -r -t PD | wc -l) | driver $(squeue -h -n bqtf-e39-refill -o %T)"
echo "error exits: admm $(grep -l "exit=[1-9]" /scratch/fb31/BQTF/runs/E-T21-CYCLE-ADMM-20261207/logs/e31_adm_*.out 2>/dev/null | wc -l) onz $(grep -l "exit=[1-9]" /scratch/fb31/BQTF/runs/E-T21-CYCLE-20261206/logs/*.out 2>/dev/null | wc -l) e39 $(grep -l "exit=[1-9]" $RF/logs/bqtf-e39_*.out 2>/dev/null | wc -l)"'
