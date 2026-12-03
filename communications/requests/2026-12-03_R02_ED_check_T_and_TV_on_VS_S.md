# CD request R02: ED tests (T) and V* ≤ V̄ on the VS and S baselines

- **From:** Felipe, in the CD discussion of 2026-12-03.
- **Route:** CD → HQ → ED (Felipe asked for ED to do it). CD does no engineering work.
- **Status:** assigned to ED 12-03 (HQ task E-T21-DC1; output `engineering/E_T21_DesignChecks/RESULT.md`, labelled as a sanity display). Felipe asked to be reminded on 2026-12-04; the reminder is scheduled.

## Felipe's request

ED should test two assumption properties on the VS and S baselines: the paper's signals with Gaussian noise at τ = 0.5, per `engineering/E_T21_Audit/PROTOTYPE1_SPEC.md`.

1. **(T), the noise exceedance level.** The realised average check loss at the truth, `Q*/n = (1/n) Σ ρ_τ(y_i − θ*_i)/σ0`, should stay below a fixed `H` with probability tending to 1. Show its distribution over data seeds and across n.
2. **Bounded TV of the true quantile curve.** `V* = n^{r−1} ||D^{(r)} θ*||_1` should stay bounded as n grows.

## Notes for HQ/ED (CD's reading, PRE-REVIEW)

- **V*:** `paper/sections/appendix_assumptions.tex`, Table `tab:ass:tv`, already reports V* for the paper's signals at k = 2, n = 500 and 16,000. ED should check whether VS and S are among those rows and whether other working orders are needed.
- **(T):** for Gaussian noise, (T) holds analytically. A check is a sanity display, not a proof.
- **The scale (`σ0`):** (T) is stated at a fixed `σ0`. The P2/P3/P4 pilots learn σ, and their bridge (`cor:A1L`) uses (M) in raw units. ED should state which scale it uses: raw units, or a stated `σ0`.
- **Overlap with R01:** this complements R01 (TD task T21-APPX-1, the analytic appendix checks). HQ may want ED's display to feed TD's appendix.
