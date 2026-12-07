#!/usr/bin/env bash
# E32 T1: exit as soon as the number of COMPLETED jobs (status files starting "rc=") exceeds N; print them.
N="$1"; cnt() { grep -l "^rc=" logs/*.status 2>/dev/null | wc -l; }
while [ "$(cnt)" -le "$N" ]; do sleep 15; done
grep -H "^rc=" logs/*.status
