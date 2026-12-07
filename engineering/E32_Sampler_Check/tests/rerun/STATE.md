# E32 T1 state (updated at each checkpoint)

- Budget (ED 12-07 ~11:20): at most 1 concurrent R process; full stop at 15:00 CT.
- Running: `queue.sh jobs2.txt` with MAXP=1 (bash PID recorded in the session), jobs run one at a time in the order of `jobs2.txt`.
- Snapshots (copies only, scratchpad, not committed): hsnap (H + H01 kernel + method/joint/prox_box_metric.cpp), e30snap (stage_code.sh),
  oldsnap (method/joint + method/individual of the published code), bandsnap (E31_Engines files + pinned Extreme_Onizuka BQTF-function.R).
  Rebuild: `make_h_snapshot.sh`, `engineering/E30_Joint/sampler/stage_code.sh`, and the cp lines in RERUN_RESULTS.md.
- logs/killed_budget/: partial logs of runs I killed when the budget dropped from 4 to 1 process (no gate outcome; rerun in jobs2).
- To resume after a STOP: delete logs/NAME.log for any job without logs/NAME.status, then `MAXP=1 bash queue.sh jobs2.txt` (jobs with a
  status file are skipped).
