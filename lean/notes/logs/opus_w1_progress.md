# Opus-W1 progress: `BQTF.Prob.EfronStein`

Task: one-sided Efron–Stein `efronStein_oneSided` for `Measure.pi μ` on `Fin n → ℝ` (frozen statement).

## Route
- 1-D facts, stated for all a.e.-strongly-measurable `h` (if `h ∉ L²`, then `∫⁻ ofReal h² = ∞` and `evariance h = ∞`,
  so no a.e. bookkeeping is needed):
  `lintegral_sq_sub_const` (E(h−c)² = Var h + (Eh−c)²), Jensen `ofReal_sq_integral_sub_le`,
  pair identity `lintegral_lintegral_sq_sub` (E(h x − h x')² = 2 Var h).
- `efronStein_two` (2 Var f ≤ Σ E(f − f⁽ⁱ⁾)², needs only `Measurable f` and `Integrable f`): induction on n, splitting off
  coordinate 0 with `MeasurableEquiv.piFinSuccAbove` and `measurePreserving_piFinSuccAbove`; law of total variance; IH applied to
  g(u) = ∫ f(insertNth 0 x u) dμ₀(x); pointwise Jensen for the other coordinates.
- `efronStein` (½ form).
- `lintegral_update_swap`: swapping y_i ↔ z preserves the law (again through piFinSuccAbove at i, plus `lintegral_lintegral_swap`).
- `efronStein_oneSided`: a² = a₊² + a₋², and the swap turns the a₋ term into the a₊ term.

## Log
- 2026-11-26: restarted after the server restart (no earlier work had been saved). Wrote the full file and started the first build.
- 2026-11-26: DONE. `owls_run -j 3 -- lake build BQTF.Prob.EfronStein` passes with no errors or warnings. Running `#print axioms` on
  `efronStein_oneSided`, `efronStein` and `efronStein_two` (scratch file outside the repo, via `lake env lean`) shows only
  [propext, Classical.choice, Quot.sound]. The frozen statement is unchanged. `import BQTF.Prob.EfronStein` was added to lean/BQTF.lean.
