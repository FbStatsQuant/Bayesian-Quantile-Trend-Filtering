#!/bin/bash
set -euo pipefail
rev=292b45b2b221829c462b5e7d4ef41cb1d5d30f60
w="$PWD/_local/tmp/e46"
code=$w/code
mkdir -p "$code"
put() {
  local target=$code/${2:-$1}
  mkdir -p "$(dirname "$target")"
  git show "$rev:$1" > "$target.new"
  if [[ -e $target ]]; then cmp "$target.new" "$target"; rm "$target.new"; else mv "$target.new" "$target"; fi
  echo "$(sha256sum "$target" | cut -d' ' -f1)  ${2:-$1}  $1"
}
{
  echo "# $rev"
  put engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R method/individual/Individual_Sampler_PMALA_Augmented_h.R
  put engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp method/individual/prox_admm_metric.cpp
  put method/joint/prox_box_metric.cpp
  put engineering/E_T21_Harness/harness_priors.R
  put engineering/E33_Air_Sampler/air_run.R
  put engineering/E31_Engines/common_cycle.R
  put engineering/E39_Production/e39_run.R
  put engineering/E39_Production/e39_stage.sh
  put experiments/extreme_quantiles/packages/Extreme_Onizuka/source/BQTF-function.R BQTF-function.R
} > "$w/sources.txt"
grep -q '^58e073e2da8297ff6bacfcf598252c2a429cbd9e276252b4522f910185633553  BQTF-function.R ' "$w/sources.txt"
# The recovered config is provenance only. No laptop files are needed to run.
if [[ -f $w/hq_timing_records/october_run_config.R.txt ]]; then
  sed 's/$/\r/' "$w/hq_timing_records/october_run_config.R.txt" | sha256sum | grep '^c3f03cf97cc848ce92256bbdad8c2a827b9e619a04bd58c1ef7b17da9cf3a5ee '
fi
cp engineering/E46_Cost_Update/owls/timer.c "$w/"
(cd "$w" && R CMD SHLIB timer.c)
rm -f "$w/staged"
cp engineering/E46_Cost_Update/owls/fit.R "$w/fit.R"
Rscript --vanilla -e 'invisible(parse(file="_local/tmp/e46/fit.R")); print(sessionInfo()); print(.libPaths())'
touch "$w/staged"
