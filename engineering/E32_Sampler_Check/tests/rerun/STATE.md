# E32 T1 state (final, 14:45 CT 2026-12-07)

The queue finished at 14:42, before the 15:00 stop. No T1 R process is running. Results are in RERUN_RESULTS.md and ../TJ/README.md.

## Ran (gates and results; details in RERUN_RESULTS.md)

- H (sampler 0f6cc26d, H01 kernel ce4cf22c), stopifnot gates incl. WRONG controls: tests 1–8 PASS, 9 PASS, 10 PASS, 11 PASS,
  12 PASS, 13 PASS, 14 PASS; rtg_check PASS (45/45 KS rows, test 11 again PASS).
- J (339a1660): test_prox P1–P8 PASS (with clarabel, private library); test T1–T4 PASS (T1 bit-identical, T3b WRONG 28.0).
- O banded: unit checks (i)–(iii) PASS, 38/38, BANDED_UNIT_CHECKS_SUCCESS; (iv) timing reported. Energy checks (report only):
  hs/VS banded EXACT, pinned NOT EXACT; lap/S banded EXACT, pinned within error.
- T-J (pre-registered, ../TJ/): T-J1 HEAD adaptT 1.45 and adaptF 1.96 PASS; T-J2 J-pub adaptT 3.40 and adaptF 2.32 PASS (gate < 4);
  WRONG A detected (ordering stop), WRONG C detected (16.78); T-J3 PASS on both kernels (max rel 9.8e-10). Reported only:
  σ×1e4 gives a 3e-3 identity error and 2/24 non-PD Cholesky stops.
- No FAIL anywhere.

## Did not run, or did not complete

- **H test 15** (ramp-Pareto): stopped at the 30-min PC cap. The (d) WRONG plus_only and WRONG asis_jac cases and the guards block were not reached; every gate it reached passed. To finish it: run it alone on an idle PC, or on NOTS.
- **E30 a, r, k, d**: dropped by the ED (E30 is being changed; the E30 lead reruns them on the final sha).
- **E30 b2, c, c2**: not run, over the PC limit (about 29 min each on 12-06; more under today's load). **b3**: NOTS-only, skipped.
- **T-J2 WRONG controls on J-pub**: not run (pre-registered as optional; time). The WRONG controls ran on HEAD only.
- **T-J1 WRONG B**: ran, but gave no gate result (J's ordering stop at sweep 203; the pre-registered rule counts that stop only for WRONG A).

## Housekeeping

- Snapshots and the private R library (`Rlib_t1`) are in the T1 scratchpad, not committed. Rebuild with `make_h_snapshot.sh`, `engineering/E30_Joint/sampler/stage_code.sh`, `install_private.R`, and `git show 7beb5d2:…` for J-pub.
- `../TJ/out/ref_tj.rds` (26.8 MB) is git-ignored. Regenerate it with `test_tj.R SNAP head ref OUT`.
- Placeholder status files (not starting with `rc=`) mark queue jobs that were skipped or re-queued.
