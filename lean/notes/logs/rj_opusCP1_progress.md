# Opus CP-1: progress (Theorem 2, `ProductInterface`)

File: `lean/BQTF/RandLamJoint/Product.lean`. Target: `product_interface : ProductInterface`.

## 2026-12-07

- 11:45 CT: **`product_interface : ProductInterface` proved.** `lake env lean BQTF/RandLamJoint/Product.lean`
  compiles with no errors and no warnings; no `sorry`, `admit`, `axiom`, `native_decide`.
  `#print axioms BQTF.RandLamJoint.product_interface`: `[propext, Classical.choice, Quot.sound]`.
- Imports: `BQTF.RandLamJoint.Interfaces`, `BQTF.RandLam.Mixture`, `BQTF.Joint.Product` (for
  `measurableSet_orderSet`). No other prover's module is imported.
- Public lemmas (namespace `BQTF.RandLamJoint`): `measurable_randJointPosterior_apply` (needs only
  `SFinite G`), `prodPosterior_isProbability`, `prodPosterior_level`, `prodPosterior_orderSet_pos`,
  `randJointPosterior_eq_cond`, `randJointPosterior_level_le`, plus helpers
  `rj_normalizer_pos_lt_top`, `rj_randPosterior_isProbability`, `rj_prodPosterior_eq_withDensity`
  (`Π^⊗ = (∏_j Z_j)⁻¹ • volume.withDensity jointMixWeight`), `rj_randJointPosterior_apply`,
  `rj_measurable_jointMixWeight_uncurry`. Copied private helpers from `Joint/Product.lean`:
  `rj_lintegral_fin_prod_vec`, `rj_prod_inv_eq_inv_prod`.
- Proof route: the fixed-penalty templates (`Joint/Product`, `Joint/Conditioning`) with `postWeight`
  replaced by `mixWeight`; normalizers from `RandLam.posterior_proper`; positivity of `Π^⊗(𝒞)` from
  the unit box `∏_j (j, j+1)ⁿ ⊆ 𝒞` and `RandLam.mixWeight_pos` (everywhere-positive density).
  The statement holds for every `J` (including `J = 0, 1`).
- Lean note: elaborating `(measurable_mixWeight_pair …).comp (measurable_fst.prodMk …)` inline timed
  out (`whnf`); splitting it into small lemmas with explicit types fixed it.
- Open: nothing.
