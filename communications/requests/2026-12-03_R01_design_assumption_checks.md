# CD request R01: write up the assumption checks on the simulation designs (for the appendix)

- **From:** Felipe, in the CD discussion of 2026-12-03.
- **Route:** CD → HQ → TD (Felipe asked that HQ assign it to TD). CD does no theory work.
- **Status:** assigned to TD 12-03 (HQ task T21-APPX-1, full T23 protocol; output to `theory/T21_Natural_Prior/appendix_design_checks/`).

## Felipe's request

Write down, in one place and ready for the paper appendix, the check of every T21 assumption on the noise and on the truth, for the three noise families of the simulations: Normal, mixture of normals, and Beta.

## What already exists (CD's reading, for TD to confirm)

| Assumption | Where it is already checked | Gap |
|---|---|---|
| A and B (margins) | `paper/sections/appendix_assumptions.tex`, Table `tab:ass:margins` (11 levels, L = 0.1, raw units) | T21 states A/B in unit-scale coordinates `(L/σ0, σ0·f_lo, σ0·f_hi)`. A sentence on the conversion may be enough. |
| V* ≤ V̄ | Same file, Table `tab:ass:tv` (k = 2, n = 500 and 16,000) | Covers k = 2 only. Check whether other working orders are needed. |
| (T)(H,t), Theorem II only | Not written for the designs. T-11 `WRITEUP.tex` l.121 says in one sentence that the designs "have all moments, so they satisfy (M)". | Missing: explicit `H` and `t_n` for each design. |
| (M), learned-σ bridge `cor:A1L` | Same one-sentence remark | Missing: explicit constants. |

## What CD told Felipe (PRE-REVIEW, not checked by TD)

Both points come from `PHASE_A_FINAL.tex`, Lemma 4 (`lem:T`).

- **Beta:** `|y_i − θ*_i| ≤ 1` because the noise lives in [0, 1]. Lemma 4(c) then gives `H = (1 − a_τ)/σ0` and `t_n = 0`.
- **Normal and mixture of normals:** the noise scale is bounded, so `sup E|y_i − θ*_i|^{1+1/(2r)} < ∞`. Lemma 4(b) then gives `H = 1 + J^{1/p}` and `t_n = 2J n^{−1/(2r)}`, with `J = H_0/σ0^p` and `p = 1 + 1/(2r)`.
- `H` grows as `σ0` shrinks. This is relevant to the soft floor `Λ3S(H)`. It does not affect `Λ3S^∞`.
