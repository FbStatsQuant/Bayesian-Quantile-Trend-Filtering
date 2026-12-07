# E32 T1 state (updated at each checkpoint; last 13:15 CT 12-07)

- Budget (ED 12-07 ~11:20): at most 1 concurrent R process; full stop at 15:00 CT.
- Running: `queue.sh jobs2.txt` with MAXP=1, one job at a time in file order. A job whose logs/NAME.status exists is skipped.
  Status files that do not start with "rc=" are placeholders (dropped / deferred / reordered / crashed) and name the re-queued copy.
- Done: H tests 1-8, 9, 10, 11, 12 PASS; old-joint test_prox (P1-P8 with clarabel) and T1-T4 PASS; T-J1/T-J2/T-J3 (see ../TJ/README.md).
- Dropped (ED): E30 a/r/k/d (E30 being changed; the E30 lead reruns them on the final sha). Not run: E30 b2, c, c2 (> 30 min on the PC; logged 29 min each on 12-06).
- Queue after T-J (13:14 on): H13 rough, H14 p3, H15 rp, banded_unit_checks (full), banded_energy hs/VS and lap/S, rtg_check.
- Snapshots (copies only, scratchpad, not committed): hsnap, e30snap, oldsnap, bandsnap, tjsnap; private R library Rlib_t1 (clarabel,
  GIGrvg, invgamma, MCMCpack + deps; ED-approved; user/system libraries untouched).
- To resume after a STOP: delete logs/NAME.log for any job without logs/NAME.status, then `MAXP=1 bash queue.sh jobs2.txt`.
