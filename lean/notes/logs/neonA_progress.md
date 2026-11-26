# Neon-A Progress Log

Date: 2026-11-25
Branch: `t3/formalize-lean-proofs`

## Status by owned module

| Module | Sorries left | Builds (`lake build`) | Notes |
|---|---:|---|---|
| `BQTF.Falling` | 0 | Yes (0 warnings) | Committed (`502dfa1`). Under Sol review at `7c61aea` (untouched). |
| `BQTF.Coord` | 0 | Yes (0 warnings) | Committed (`7c61aea`). Under Sol review at `7c61aea` (untouched). |
| `BQTF.Gram` | 0 | Yes (0 warnings) | Committed (`879b0fe`). Under Sol review at `7c61aea` (untouched). |
| `BQTF.SplineApprox` | 0 | Yes (0 warnings) | Proved `hJ_le`, `PJ_fixes_poly`, and `spline_approx` (all three cases of `e_j`, Lagrange weight bound `|a_l| ≤ C(r−1, l)`, and Schur test). |
| `BQTF.Smooth` | 0 | Yes (0 warnings) | Committed (`1255f86`). Proved `smoothed_truth` using `gr_pos` and `gr_le_gramQuad` from `Gram`, surjectivity of `G_w`, local polynomial reproduction, and `‖K^{(j)}‖₂`, `‖K^{(j)}‖₁`, `‖d_j‖₂` bounds. |
| `BQTF.Interp` | 1 | Not started | Next milestone. |
| `BQTF.SmallBall` | 1 | Not started | Next milestone; will audit missing classical inputs (Eckart–Young, Gaussian rotation invariance, Laplace scale mixture) before starting. |

## Issues / blockers encountered
- None for `SplineApprox` or `Smooth`. All paper constants and index conventions checked out cleanly with no gaps. Stopped at the milestone (`SplineApprox + Smooth` sorry-free and building) as instructed.
