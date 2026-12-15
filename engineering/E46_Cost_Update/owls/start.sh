#!/bin/bash
# After the dependencies unit has completed, run at the repo root.
set -euo pipefail
d=engineering/E46_Cost_Update/owls
w=$PWD/_local/tmp/e46
[[ $(hostname -s) = owls ]]
if systemctl --user is-active --quiet e46-owls-queue; then echo 'Queue already running'; exit 1; fi
run_step() {
  local name=$1
  shift
  bash "$d/unit.sh" "$name" "$@"
  while systemctl --user is-active --quiet "e46-owls-$name"; do sleep 2; done
}
if ! grep -qs 'PASS cap enforced' "$w/e46-owls-probe.log"; then
  run_step probe bash "$d/probe.sh"
  grep 'PASS cap enforced' "$w/e46-owls-probe.log"
fi
rm -f "$w/staged"
run_step stage bash "$d/stage.sh"
cmp "$w/fit.R" "$d/fit.R"
[[ -e $w/staged && -s $w/timer.so && -s $w/sources.txt ]]
bash "$d/unit.sh" queue python3 -u "$d/queue.py"
