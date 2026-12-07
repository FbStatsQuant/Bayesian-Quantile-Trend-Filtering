#!/usr/bin/env bash
# E32 T-H1: run ONE part of test_TH1.R in one R process (PC only), 30-min wall cap. Usage: bash run_part.sh PART [PART ...] (sequential)
REPO=/c/Users/felip/Bayesian-Quantile-Trend-Filtering
SNAP=/c/Users/felip/AppData/Local/Temp/claude/a44cf644702ece85/1b3030d2-84ea-444f-87f6-d8c2b4f67590/scratchpad/hsnap   # make_h_snapshot.sh output
export R_USER_CACHE_DIR=$SNAP/rcache; O=$REPO/engineering/E32_Sampler_Check/tests/results_TH1
for P in "$@"; do
  echo "[$(date '+%F %T %Z')] start $P" >> $O/TH1_runs.txt
  timeout 1800 Rscript --vanilla $REPO/engineering/E32_Sampler_Check/tests/test_TH1.R $SNAP/code $O $P > $O/TH1_$P.log 2>&1; st=$?
  echo "[$(date '+%F %T %Z')] end $P exit $st" >> $O/TH1_runs.txt
  [ $st -ne 0 ] && break
done
