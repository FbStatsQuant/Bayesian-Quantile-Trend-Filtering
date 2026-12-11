#!/bin/bash
# E47: build the run folder's code FROM GIT (committed blobs, git show), as e39_stage.sh. Pure git + copies, no R.
# Usage: bash engineering/E47_Extreme_Ours_n500/e47_stage.sh <repo root> <RUN folder> [REV]
#   RUN/code/        H (as E39) + the E30 joint sampler (as E41) + the data generators + E47/E39 scripts; code/SHA256SUMS
#   RUN/joint_k1e3/, RUN/joint_k1e4/   E30 joint_run.R (unchanged) + harness_priors.R (KAPPA 1e-3 = E41's copy; 1e-4 = E_T21 original) + projections
#   RUN/e47_batch.slurm, e47_refill.slurm, manifests, refill/chunks/e47_chunks.txt
set -euo pipefail
R="$1"; RUN="$2"; REV="${3:-HEAD}"; D="$RUN/code"
[ -e "$D" ] && { echo "$D exists: refusing to restage over a run" >&2; exit 1; }
put() { mkdir -p "$(dirname "$2")"; git -C "$R" show "$REV:$1" > "$2"; }
# H (e39_stage.sh list)
put engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R $D/method/individual/Individual_Sampler_PMALA_Augmented_h.R
put engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp $D/method/individual/prox_admm_metric.cpp
put method/joint/prox_box_metric.cpp $D/method/joint/prox_box_metric.cpp
put engineering/E_T21_Harness/harness_priors.R $D/engineering/E_T21_Harness/harness_priors.R
put engineering/E33_Air_Sampler/air_run.R $D/engineering/E33_Air_Sampler/air_run.R
for f in config_cycle.R common_cycle.R qtf_lp_ebic_cycle.R BQTF-function_banded.R; do put engineering/E31_Engines/$f $D/engineering/E31_Engines/$f; done
for f in e18_common.R table2_offsets.csv table2_data_sha256.csv; do put engineering/E18_Air_Refit/$f $D/engineering/E18_Air_Refit/$f; done
put experiments/air_simulation/drivers/individual_air_sim.R $D/experiments/air_simulation/drivers/individual_air_sim.R
put experiments/air_simulation/onizuka_laplace_20261023/attempt_20261023T171713_511660/results.rds $D/experiments/air_simulation/onizuka_laplace_20261023/attempt_20261023T171713_511660/results.rds
# E30 joint (E41's code/ set)
put engineering/E30_Joint/sampler/Joint_Sampler_Floored.R $D/method/joint/Joint_Sampler_Floored.R
put engineering/E30_Joint/sampler/prox_box_sqrt.cpp $D/method/joint/prox_box_sqrt.cpp
put method/joint/Joint_Sampler_PMALA_Augmented.R $D/method/joint/Joint_Sampler_PMALA_Augmented.R
# data generators (E47 / joint_run.R generator; published individual campaign generator)
put experiments/interior_quantiles/individual_nots_20261003/source/Individual_Sampler_PMALA_Augmented.R $D/experiments/interior_quantiles/individual_nots_20261003/source/Individual_Sampler_PMALA_Augmented.R
put experiments/extreme_quantiles/packages/Extreme_Individual/common_extreme.R $D/experiments/extreme_quantiles/packages/Extreme_Individual/common_extreme.R
# scripts
put engineering/E39_Production/e39_refill.sh $D/engineering/E39_Production/e39_refill.sh
for f in e47_run_ind.R e47_batch.slurm e47_refill.slurm e47_make_chunks.sh; do put engineering/E47_Extreme_Ours_n500/$f $D/engineering/E47_Extreme_Ours_n500/$f; done
put engineering/E30_Joint/joint_read.R $D/engineering/E30_Joint/joint_read.R
grep -q "E-T21 H01" "$D/method/individual/prox_admm_metric.cpp" || { echo "not the H01 kernel" >&2; exit 1; }
echo "# E47 snapshot of $(git -C "$R" rev-parse "$REV")" > "$D/SNAPSHOT"
( cd "$D" && find . -type f ! -name SHA256SUMS | LC_ALL=C sort | sed 's|^\./||' | tr '\n' '\0' | xargs -0 sha256sum > SHA256SUMS )
for k in 1e3 1e4; do
  put engineering/E30_Joint/joint_run.R $RUN/joint_k$k/joint_run.R
  put engineering/E47_Extreme_Ours_n500/joint/harness_priors_k$k.R $RUN/joint_k$k/harness_priors.R
  put engineering/E30_Joint/projections/proj_n500.csv $RUN/joint_k$k/projections/proj_n500.csv
done
grep -q '^KAPPA <- 1e-3' $RUN/joint_k1e3/harness_priors.R && grep -q '^KAPPA <- 1e-4' $RUN/joint_k1e4/harness_priors.R || { echo "KAPPA lines wrong" >&2; exit 1; }
for f in e47_batch.slurm e47_refill.slurm e47_ind.csv e47_joint_k1e3.csv e47_joint_k1e4.csv; do put engineering/E47_Extreme_Ours_n500/$f $RUN/$f; done
mkdir -p $RUN/logs $RUN/refill/chunks
bash $D/engineering/E47_Extreme_Ours_n500/e47_make_chunks.sh "$RUN" > $RUN/refill/chunks/e47_chunks.txt
( cd "$RUN" && sha256sum joint_k1e3/* joint_k1e3/projections/* joint_k1e4/* joint_k1e4/projections/* e47_*.slurm e47_*.csv 2>/dev/null > RUN_SHA256SUMS ) || true
echo STAGE_OK
