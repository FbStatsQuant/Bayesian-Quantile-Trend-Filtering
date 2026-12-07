# Opus CW progress (random-penalty Theorem 1)

## 2026-12-06

- `BQTF/RandLam/Basic.lean`: compiles, no `sorry`. Lemmas (names and meaning as in LD's draft):
  `priorDens`, `measurable_priorDens(_pair)`, `nu_eq_smul_withDensity`, `laplace_of_nonpos`,
  `nu_of_nonpos`, `measurable_randWeight`, `dataFactor` (+ `_ne_zero`, `_ne_top`, `measurable_`),
  `Nmass_eq_randWeight`, `measurable_Nmass_pair`.
  Changes from the draft: proof fixes only (closed the `sorry` by restating the indicator over
  `{p | 0 < p.2}`; algebra in `hpt`; one `simp` and one measurability argument). No statement changed.
  `#print axioms` on `nu_eq_smul_withDensity`, `Nmass_eq_randWeight`, `measurable_Nmass_pair`:
  `[propext, Classical.choice, Quot.sound]`.
- Next: `Mixture.lean`.
