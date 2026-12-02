# R0 second verification at 2cdb8f3

Compared 1bb3069 with 2cdb8f3 in the write-up and sheet v2, against the preceding verification and the §10.6 change record. Line numbers refer to the pinned write-up.

| Finding | Verdict | Check |
|---|---|---|
| F6 | PARTIAL | Lines 768 and 1201 correctly call the interval sufficient, but still say “otherwise OPEN” and “for constant floors outside the certified interval ... the question is open.” The previous verification's example already settles an outside point. At scale 1 take L = 2w and margins τ/(2w), τ/w. The absolute CDF secant is τ/w through w and τ/abs(z) from w to 2w. D(a) therefore applies at c = 32/9 even though the upper certified endpoint is at most d/L = 16/9. **Fix:** qualify both OPEN summaries as absence of a general classification outside the sufficient interval. |
| F7 | CLOSED | Line 764 restores the floor-order mass and line 1188 restricts comparison to targets meeting the window and size hypotheses. Neither summary would now apply the floor-order corollary to a point mass at an arbitrarily larger penalty. |
| F8 | CLOSED | The §10.6 entry at 2687 agrees with the raw-P4 sampler. At zero variation the right-tail exponent is m − s_K/r, giving impropriety exactly when m ≥ s_K/r. Positive variation suffices for every shape. The refresh and support qualifications remain in place. |
| F13 | CLOSED | The Gamma(n,0.01) row now admits a window with the mean at an endpoint. The CLT at 100n and the law of large numbers at 50n give limiting mass 1/2 on [50n,100n]. |
| F16 | PARTIAL | Theorem A and its status line (575, 578) now require AL's triggered L4a′, and explicitly keep the general learned-scale calibration branch OPEN. The §7 comparison table (1166) still describes the learned case as adding (M) to the fixed-scale alternatives, which include L4b. **Fix:** use the theorem's qualification in that cell, specifying (M) for the tail and L4a′ when triggered for learned-scale adaptation. |
| F18 | CLOSED | The calibrated-subcase remark now uses the bad event Δ² > η². Its complement gives mean absolute displacement at most η + η², exactly as the following step requires. A fixed positive cutoff retains the floor-order exceptional probability. |
| F19 | CLOSED | F:qs now states m = n − r ≥ 2 at line 233, and the proxy-witness proof checks it for sufficiently large n at fixed r. |

**Totals:** 5 CLOSED, 2 PARTIAL, 0 REGRESSION. Of the three stall-watch items, F7 is closed. The residual issues in F6 and F16 concern the two summaries identified above.
