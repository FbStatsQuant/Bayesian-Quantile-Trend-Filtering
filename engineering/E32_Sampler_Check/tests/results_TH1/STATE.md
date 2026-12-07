# T-H1 state (T2, 2026-12-07 13:02 CT): STOPPED on a gate FAIL, awaiting the ED

- Part A (n = 8, exact accept-reject reference): A-G0..A-G6 all PASS.
- Part B (n = 24, cycle q 4/5/6): B-G0 PASS, B_ref PASS, B-G1 (correct) PASS with max z 1.82.
- **B-G2 FAIL**: chain WRONG 1 (test_asis_unfloored) max z 4.96 (pre-registered gate: > 8). The WRONG chain does leave the support
  (min lambda/ell 0.085; 28.8% of retained lambda below ell), so the reviewer's alternative clause "or min lambda < ell" would hold. That clause
  was not the pre-registered gate, so the gate stands as FAIL.
- Cause (my reading, not acted on): little power in the Part B comparison. The reference chain (asis FALSE, line_q 0) mixes slowly
  (ESS log lambda 119 over 7e5 sweeps), and lambda has a heavy right tail (reference E lambda 1023 vs ell 36), so the reference standard errors
  are large. Part B correct (E lambda 391 vs 1023) passes with z 1.38 for the same reason.
- B_w2 NOT run. No gate amended. No R process of mine running.
- TH1_B_ref.rds (30 MB, reference draws) is on the PC only (size hook); B_ok/B_w1 need it to be recomputed.
