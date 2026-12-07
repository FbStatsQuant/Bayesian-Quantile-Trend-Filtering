# E33 air sampler: state at the 15:00 CT stop, 2026-12-07 (ED)

## Done
- `air_run.R`: parity PASS.
- PC smoke and SPod probe.
- `PILOT_PLAN.md` (62f0344d), plus Amendment 1 (HQ F4 ruling) with reader fixes F1–F3 (5ecbfb3c). The dry run passes on all scenarios.

## On NOTS (run folder `~/BQTF/runs/E33-pilot-20261207`, staged from 1076cde4)
- **W1 sim:** 70 tasks, job 3130887, done.
- **W1 SPod chain 0, P2 and GN:** job 3130888, running, 10 h wall.

## Next, at the resume
1. When job 3130888 finishes, apply the W2 rule: measured SPod core-h × 2 + sim ≤ 30 → submit `--array=2,4` myself; otherwise take it to HQ. W2 is not declined silently (Amendment 1).
2. Before any read, restage `air_read.R` from 5ecbfb3c into the run folder's `code/` and verify its sha256. The staged copy is pre-fix.
3. Read once both waves are in (or W2 is formally declined, in which case the SPod read is PROVISIONAL).
4. Report to HQ per case, P2 against GN side by side.
