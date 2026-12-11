#!/bin/bash
# Runs on NOTS login node (ls only). Writes /scratch/fb31/_relocation_manifests/<label>.paths (relative to parent) and units.tsv
M=/scratch/fb31/_relocation_manifests; mkdir -p $M
: > $M/units.tsv
add() { # label parent dest_kind(bvs|other|copyonly) destsub  ; paths from stdin
  cat > $M/$1.paths
  printf '%s\t%s\t%s\t%s\t%s\n' "$1" "$2" "$3" "$4" "$(wc -l < $M/$1.paths)" >> $M/units.tsv
}
P=/projects/ml75/fb31/BVS; B=$P/bench20261019
A3a=20261021T1418Z_bench20261019_c050check_A3_Horseshoe; A3b=20261021T1419Z_bench20261019_pilotc050_A3_Horseshoe
echo archives | add proj_archives $P bvs NOTS_projects_ml75/BVS
echo runs | add proj_runs $P bvs NOTS_projects_ml75/BVS
echo validation | add proj_validation $P bvs NOTS_projects_ml75/BVS
(cd $B; ls -d results/* | grep -v -e "$A3a" -e "$A3b") | add bench_results_done $B bvs NOTS_projects_ml75/BVS/bench20261019
echo verify | add bench_verify $B bvs NOTS_projects_ml75/BVS/bench20261019
echo holdout/inputs | add bench_holdout_inputs $B bvs NOTS_projects_ml75/BVS/bench20261019
(cd $B; ls -d dev_test/* | grep -v "dev_test/A3_Horseshoe") | add bench_devtest_done $B bvs NOTS_projects_ml75/BVS/bench20261019
(cd $B; echo logs/gen; echo logs/holdout; ls -d logs/prod/* | grep -v "A3_Horseshoe") | add bench_logs_done $B bvs NOTS_projects_ml75/BVS/bench20261019
printf '%s\n' inputs lib manifests derived dev scoring holdout/manifests | add bench_static_kept $B copyonly NOTS_projects_ml75/BVS/bench20261019
echo . | add home_BVS /home/fb31/projects/BVS copyonly NOTS_home/projects/BVS
S=/scratch/fb31
echo archive_staging | add scr_archive_staging $S bvs NOTS_scratch
echo BVS | add scr_BVS $S bvs NOTS_scratch
echo BVS_Paired_October_14 | add scr_BVS_Paired $S bvs NOTS_scratch
echo Experiments_October_14_Mixture | add scr_Exp_Mixture $S bvs NOTS_scratch
echo onizuka_air_runs_20260915 | add scr_onizuka $S other .
echo backups | add scr_backups $S other .
cat $M/units.tsv
