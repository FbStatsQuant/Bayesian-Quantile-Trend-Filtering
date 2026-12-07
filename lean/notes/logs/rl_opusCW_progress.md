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
- `BQTF/RandLam/Mixture.lean`: compiles, no `sorry`. Proves `mixture_interface : MixtureInterface`,
  `posterior_form : PosteriorFormStatement`, `posterior_proper : PosteriorProperStatement` (any σ > 0).
  Route: uniform bound `lintegral_randWeight_le` (∫ randWeight dθ ≤ C(y,σ) for all λ > 0; eq.
  `pf:eq:uniform-proper` via (c,u) coordinates, with the ℓ₁ bound ∑_p |(Nᵀv)_p| ≤ r‖v‖₁, as |N_{ip}| ≤ 1,
  instead of the paper's Euclidean one; this gives the constant (2r/a)^r in place of ∫e^{−a‖c‖₂}dc,
  same argument); Tonelli `setLIntegral_mixWeight`; propriety directly at σ (no scaling needed);
  `PosteriorFormStatement` is Tonelli only. Measurability in y: Tonelli (`lintegral_prod_right'`).
  `#print axioms` (all three): `[propext, Classical.choice, Quot.sound]`.
- `BQTF/RandLam/Reduction.lean`: compiles, no `sorry`. Proves `rand_main_of_unit :
  RandMainUnitStatement → RandMainStatement` (Appendix A.3), with `M = max{σ₀,σ₀²} M_unit`, same `C`,
  `n₀ = max n₀_unit (k+2)` (so `G n` is a probability measure, for measurability of `y ↦ Π`).
  Pieces: `randWeight_scale`, `mixWeight_scale`, `randPosterior_map_inv_smul` (law of θ/σ₀ = unit
  posterior at y/σ₀ with prior `map (σ₀ * ·) G`), `PriorConditions.scale` ((σ₀κ, σ₀κ', B₁, n₁)),
  `DataHyp.scale` reused. Copied private lemmas: `rl_checkLoss_mul`, `rl_postWeight_scale`,
  `rl_lossΔ_smul_le`, `rl_measurableSet_farSet`.
  `#print axioms rand_main_of_unit`: `[propext, Classical.choice, Quot.sound]`.
- `BQTF/RandLam/Final.lean`: compiles. `rand_main_unit_theorem : RandMainUnitStatement`
  (Main.lean 7544902 + the four interfaces), `rand_main_theorem : RandMainStatement`
  (`rand_main_of_unit`), `rand_main_gamma_theorem : RandMainGammaStatement`
  (`rand_main_gamma_of rand_main_theorem trunc_gamma`, GammaPrior.lean 2d2a153). Checked in my build
  folder against the committed Denominator/PriorWindow (bcddee5), Localization (9941dea), Shells
  (76dbbb7), Main (7544902), GammaPrior (2d2a153). `#print axioms` (all three):
  `[propext, Classical.choice, Quot.sound]`. Not yet imported by `BQTF.lean` (LD's file).
