#!/usr/bin/env bash
# E32 T1: exit as soon as the number of logs/*.status files exceeds N (i.e. another test finished); print the statuses.
N="$1"; while [ "$(ls logs/*.status 2>/dev/null | wc -l)" -le "$N" ]; do sleep 15; done
for s in logs/*.status; do echo "$s $(cat $s)"; done
