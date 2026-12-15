#!/bin/bash
set -eu
cg=/sys/fs/cgroup$(cut -d: -f3 /proc/self/cgroup)
[[ $(cat "$cg/memory.max") = 100663296 && $(cat "$cg/memory.high") = 100663296 && $(cat "$cg/memory.swap.max") = 0 ]]
date -u
cat "$cg"/memory.{high,max,swap.max,events}
rc=0
python3 -c 'x = bytearray(160*1024*1024)' || rc=$?
echo "160 MiB allocation exit $rc"
cat "$cg/memory.events"
[[ $rc = 137 ]]
grep -Eq '^oom_kill [1-9]' "$cg/memory.events"
echo 'PASS cap enforced'
