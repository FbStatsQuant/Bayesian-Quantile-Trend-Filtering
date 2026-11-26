# Neon-A Progress Log

Date: 2026-11-25
Branch: `t3/formalize-lean-proofs`

## Status by owned module

| Module | Sorries left | Builds (`lake build`) | Notes |
|---|---:|---|---|
| `BQTF.Falling` | 0 | Yes (0 warnings) | Committed (`502dfa1`). Sol review PASSED at `7c61aea` (untouched; non-blocking docstring nit deferred to later cleanup). |
| `BQTF.Coord` | 0 | Yes (0 warnings) | Committed (`7c61aea`). Sol review PASSED at `7c61aea` (untouched; optional Mathlib simplification nits deferred to later cleanup). |
| `BQTF.Gram` | 0 | Yes (0 warnings) | Committed (`879b0fe`). Under Sol review at `7c61aea` (untouched). |
| `BQTF.SplineApprox` | 0 | Yes (0 warnings) | Committed (`437ec8f`). Proved `hJ_le`, `PJ_fixes_poly`, and `spline_approx` (all three cases of `e_j`, Lagrange weight bound `|a_l| ≤ C(r−1, l)`, and Schur test). |
| `BQTF.Smooth` | 0 | Yes (0 warnings) | Committed (`1255f86`). Proved `smoothed_truth` using `gr_pos` and `gr_le_gramQuad` from `Gram`, surjectivity of `G_w`, local polynomial reproduction, and `‖K^{(j)}‖₂`, `‖K^{(j)}‖₁`, `‖d_j‖₂` bounds. |
| `BQTF.Interp` | 0 | Yes (0 warnings) | Proved `interp` (`pf:lem:interp`) via local window polynomial approximation (`window_poly_approx`, handling the `w = r` boundary case C-04 separately via `polySpace r r = ⊤`), `poly_abs_le_sqrt_l2norm`, and window-width optimization. |
| `BQTF.SmallBall` | 1 | Skeleton only | Paused pending Lean head's decision on classical-inputs audit in `lean/notes/logs/neonA_questions.md`. |

## Issues / blockers encountered
- **C-04 (`BQTF.Interp`, confirmed):** When `⌈n x*⌉ = r`, the local window has length `w = r`, where `Coord.coordMap_bijective` does not apply (requires `r < w`). Handled separately in `window_poly_approx` by `polySpace r r = ⊤` (exact polynomial fit, error 0). Logged in `lean/notes/logs/neonA_questions.md`.
- **`BQTF.SmallBall` classical-inputs audit:** Completed and logged in `lean/notes/logs/neonA_questions.md` (Gaussian rotation invariance is already in Mathlib; Eckart–Young Frobenius tail bound, Andrews–Mallows via charFun, and 1D Gaussian small-ball bound total ~200–300 lines in `BQTF/Lin/`). Stopped before editing `SmallBall.lean` pending head's decision.
