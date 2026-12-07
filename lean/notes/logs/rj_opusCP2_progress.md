# Opus CP-2: progress (Theorem 2, `SupNormUnitInterface`)

## 2026-12-07

- 11:35 CT. **`sup_norm_unit_interface : SupNormUnitInterface` proved** in
  `BQTF/RandLamJoint/SupNorm.lean`. No `sorry`/`admit`/`axiom`/`native_decide`;
  `lake build BQTF.RandLamJoint.SupNorm` succeeds with no errors or warnings in the file;
  `#print axioms BQTF.RandLamJoint.sup_norm_unit_interface`:
  `[propext, Classical.choice, Quot.sound]`.
- Witnesses: `c = C_Ω + 64/f̲²` (`C_Ω` from `denominator_interface`);
  `s_n = supRad C_I k κ n` and `η_n = etaSeq k f̲ n` (the fixed-penalty sequences of
  `Joint/SupNorm.lean` with `c = κ`; their limits are `supRad_tendsto`, `etaSeq_tendsto`);
  `N = max n₁ (max (max n_D n_L) (max n_Rad n_Log))`; `Ω = Ω_E ∩ Ω_G`, which is measurable because
  both interfaces return measurable events (no `toMeasurable` hull needed).
- Route: mass outside `K_n` divided by the denominator exactly as in `RandLam/Main.lean`
  (support condition gives `G`-a.e. `λ ≥ ℓ_n`; (Λ1) gives `denomBound (C_D + B₁) ≤ G(W_n)·denomBound C_D`;
  radial factors absorbed by `Asym.eventually_radial_bounds` with `C_E = C_D + B₁`), giving
  `Π(θ − θ* ∉ K_n ∣ y) ≤ η_n`; then `interp` gives `supFarSet θs s_n ⊆ {θ − θ* ∉ K_n}`.
  `P(Ωᶜ) ≤ C_Ω/x + 64/(f̲² n ρ_n²) ≤ (C_Ω + 64/f̲²)·massRate k n` with `x = n ε_n² ≤ n ρ_n²`.
- Private helpers copied (rule L1) with prefix `rj_`: `measurableSet_Aout`, `ae_ge_ell`,
  `denomBound_le_window`, `local_ratio_bound` (from `RandLam/Main.lean`), `Tn_lamSeq_eq`
  (from `Joint/SupNorm.lean`).
- Note: inside `namespace BQTF.RandLamJoint` with `open BQTF BQTF.RandLam`, a bare `ell` resolves to
  a different `ell` (real arguments); write `RandLam.ell`.
- Open: nothing.
