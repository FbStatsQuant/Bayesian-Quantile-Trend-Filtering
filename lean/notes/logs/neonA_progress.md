# Neon-A Progress Log

Date: 2026-11-25
Branch: `t3/formalize-lean-proofs`

## Status by owned module

| Module | Sorries left | Builds (`lake build`) | Notes |
|---|---:|---|---|
| `BQTF.Falling` | 0 | Yes (0 warnings) | Proved `bfun_pascal`, `bfun_zero_pascal`, plus iterated forward-difference helpers (`diffOp_sCol`, `diffOp_monomial`) via Mathlib's `fwdDiff`. |
| `BQTF.Coord` | 0 | Yes (0 warnings) | Proved all 10 skeleton theorems (`diffOp_Smul`, `diffOp_eq_zero_iff`, `Ncol_orthonormal`, `coordMap_bijective`, `posterior_eq_ratio`, `posterior_isProbability`, `pythagoras`, `sub_cbar_eq`, `vol_formula`, `nu_ball_le`). Used Haar uniqueness (`Measure.isAddLeftInvariant_eq_smul`) for the coordinate Jacobian factor in `posterior_eq_ratio`. |
| `BQTF.Gram` | 0 | Yes (0 warnings) | Proved `gr_pos` and `gr_le_gramQuad` following T-10: root counting for each `G_w` and the Hilbert limit `H`, `MonotoneOn.sum_le_integral`/`integral_le_sum` for the `[0, 1/w]` Riemann-sum error, and Cauchy–Schwarz (`sq_sum_le_card_mul_sum_sq`) for the `r/w` quadratic-form perturbation bound. |
| `BQTF.SplineApprox` | 3 | Not started | Next milestone. |
| `BQTF.Smooth` | 1 | Not started | Next milestone. |
| `BQTF.Interp` | 1 | Not started | Next milestone. |
| `BQTF.SmallBall` | 1 | Not started | Next milestone; will check classical inputs (Eckart–Young / Gaussian rotation invariance / Laplace scale mixture) before starting. |

## Issues / blockers encountered
- None for `Falling`, `Coord`, or `Gram`. Stopped at the milestone (`Falling + Coord + Gram` sorry-free and building) as instructed.
