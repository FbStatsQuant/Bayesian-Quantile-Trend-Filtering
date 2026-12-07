# Neon (`BQTF/RandLam/Main.lean`) — Progress Log

## 2026-12-06

- Implemented `BQTF/RandLam/Main.lean` assembling `BQTF.RandLam.rand_main_unit_of_interfaces` from `MixtureInterface`, `DenominatorInterface`, `LocalizationInterface`, and `ShellInterface`.
- Key assembly details:
  - Absorbed the `(Λ1)` window factor `exp(-B₁ x)` (`x = n ε_n² = n^{1/(2k+2)}` via `Asym.mul_epsSq_eq`) into `denomBound k n (CD + B₁)`, choosing `M, C` before `n₁` and `n₀ ≥ max n₁ ...` after `n₁`.
  - Proved `MeasurableSet (OmegaZeta ...)` and `MeasurableSet {θ | θ - θs ∉ Kn k n κ}` (via `isClosed_Kset`), and used `ae_ge_ell` (`G_n(Iic 0) = 0` and `G_n(Ioo 0 ℓ_n) = 0`) to integrate the `λ`-uniform localization and shell bounds against `G_n`.
  - Applied Tonelli (`lintegral_lintegral_swap`) in `shell_ratio_bound` using the joint measurability of `(y, λ) ↦ Nmass ...` from `MixtureInterface`.
  - Absorbed localization radial factors into `denomBound k n (CD + B₁)` using `Asym.eventually_radial_bounds`.
- Verification:
  - `lake env lean BQTF/RandLam/Main.lean`: exit 0, zero errors, zero warnings.
  - `lake build BQTF.RandLam.Main`: succeeded cleanly.
  - `#print axioms BQTF.RandLam.rand_main_unit_of_interfaces`:
    `'BQTF.RandLam.rand_main_unit_of_interfaces' depends on axioms: [propext, Classical.choice, Quot.sound]`
- Open items: none.
