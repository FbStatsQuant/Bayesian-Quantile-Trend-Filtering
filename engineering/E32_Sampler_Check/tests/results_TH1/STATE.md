# T-H1 state (T2, 2026-12-07)

## T-H1 (test_TH1.R; gates pre-registered in 18358fe, run lengths ad26105d / 63c00cf4, before the runs they govern)
| Gate | Value | Result |
|---|---|---|
| A-G0 binding | untruncated P(lambda < ell) 0.4995 (independent batch) | PASS |
| A-G1 one-step correct (q 4 spline, floor) | max z 1.43, min lambda'/ell 1.00001 | PASS |
| A-G2 one-step WRONG 1 (unfloored) | max z 107.1 | PASS |
| A-G3 one-step WRONG 2 (q_jac + 1) | max z 90.8 | PASS |
| A-G4 chain correct (n 8) | max z 2.00, min lambda/ell 1.00002, wiring 10/10 | PASS |
| A-G5 chain WRONG 1 | max z 681 | PASS |
| A-G6 chain WRONG 2 | max z 158 | PASS |
| B-G0 binding (n 24) | 0.4987 | PASS |
| B-ref reference chain | floor respected, wiring 10/10 | PASS |
| B-G1 chain correct vs reference | max z 1.82, wiring 10/10 | PASS |
| **B-G2 chain WRONG 1** | **max z 4.96 < 8** | **FAILED AS REGISTERED** |
| B-G3 chain WRONG 2 | not run (stopped at B-G2) | — |

**ED ruling (12-07, ~13:02 CT):** B-G2 is recorded as FAILED AS REGISTERED. Facts beside it: the unfloored variant does leave the support
(min lambda/ell 0.085; 28.8% of retained lambda below ell). B's reference is weak (asis FALSE, line_q 0; ESS of log lambda 119 per 7e5 sweeps;
heavy lambda tail, reference E lambda 1023 vs ell 36). This is a control-power shortfall, not a defect in H: the correct arms A-G0..G6 and B-G1
PASS. No amendment of B.

Runtimes (s): A_ref 1156, A_ok 1085, A_w1 796, A_w2 620, B_pilot 215, B_ref 474, B_ok 302, B_w1 317.
TH1_B_ref.rds (30 MB, the reference draws) is on the PC only (size hook).

## B' (test_TH1_Bprime.R, a NEW test per the ruling; header and gates committed in 21e3b57e before any B' run)
Same n = 24 setting, same data and ell; stronger reference: floored sampler with ASIS "poly" (q 3) and fixed line draws (6), 1.4e6 sweeps.
Statistics add the bounded P(lambda < ell) and P(lambda < 2 ell); the max z without them is reported beside each gate.
Status: COMPLETE, all B' gates PASS (finished 14:06 CT). No R process of T2 running.

| Gate | Value | Result |
|---|---|---|
| B'-ref strong reference (ASIS poly q 3, fixed 6 lines, 1.4e6 sweeps) | min lambda/ell 1.0000004, wiring 10/10; ESS log lambda 19,366 (B's reference: 119) | PASS |
| B'-G1 chain correct (spline cycle q 4/5/6, floor, line rule) vs reference | max z 0.93 (0.93 without the indicators), min lambda/ell 1.0000007, wiring 10/10 | PASS |
| B'-G2 chain WRONG 1 (test_asis_unfloored) | max z 155.8 (20.2 without the indicators); min lambda/ell 0.105 | PASS |
| B'-G3 chain WRONG 2 (q_jac = q + 1) | max z 161.1 (161.1 without the indicators) | PASS |

Runtimes (s): Bp_ref 1234, Bp_ok 597, Bp_w1 876, Bp_w2 1062.
Note: the tested spline-cycle chain mixes lambda more slowly than the polynomial-ASIS reference (ESS log lambda 1,409 per 6e5 sweeps vs
19,366 per 1.4e6); efficiency only, not exactness.

## Summary
H-1 (floor x spline-cycle ASIS x line rule) is closed by A-G0..A-G6 (n 8, exact reference) and B'-G1..G3 (n 24, q 4/5/6). T-H1's B-G2 stays
FAILED AS REGISTERED (control power, weak reference), per the ED ruling.
