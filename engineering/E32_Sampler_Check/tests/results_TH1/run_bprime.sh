#!/usr/bin/env bash
# E32 T-H1 B': run parts of test_TH1_Bprime.R sequentially, one R process at a time, 30-min cap each; stops at the first non-zero exit.
REPO=/c/Users/felip/Bayesian-Quantile-Trend-Filtering
SNAP=/c/Users/felip/AppData/Local/Temp/claude/a44cf644702ece85/1b3030d2-84ea-444f-87f6-d8c2b4f67590/scratchpad/hsnap
export R_USER_CACHE_DIR=$SNAP/rcache; O=$REPO/engineering/E32_Sampler_Check/tests/results_TH1
for P in "$@"; do
  echo "[$(date '+%F %T %Z')] start $P" >> $O/TH1_runs.txt
  timeout 1800 Rscript --vanilla $REPO/engineering/E32_Sampler_Check/tests/test_TH1_Bprime.R $SNAP/code $O $P > $O/TH1_$P.log 2>&1; st=$?
  echo "[$(date '+%F %T %Z')] end $P exit $st" >> $O/TH1_runs.txt
  if [ $st -ne 0 ]; then exit $st; fi
done
exit 0
