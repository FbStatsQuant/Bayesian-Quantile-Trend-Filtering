# Opus CT progress (random penalty: `DenominatorInterface`)

## 2026-12-06

- `BQTF/RandLam/PriorWindow.lean`: `prior_mass_window` proved. One centre `u₀` (the smoothed
  truth of `prior_smoothed_window` at `c = κ'`) with `‖P⊥S(u* − u₀)‖_n ≤ ε_n/2` and
  `Q_λ(u₀ + B_{ε_n/2}) ≥ e^{−C_pr n ε_n²}` for every `λ ∈ [κ n^{r−1/2}, κ' n^{r−1/2}]`.
  Small ball taken at `ℓ_n` (worst case), quadratic shift `δ_A ≤ λϱ/2` for every `λ ≥ ℓ_n`,
  shift cost bounded at the upper end `κ' n^{r−1/2}`.
- `BQTF/RandLam/Denominator.lean`: `denominator_interface : DenominatorInterface` proved.
  `C_Ω = 5/4`, `C_D = (5/4) C_1 + 1 + C_pr`, `n_D` = the `n₁` of `prior_mass_window`.
  Joint Jensen over `(λ, θ)` with `ρ = (G|_W).bind ν` and `v̄ = ρ(S)⁻¹ ρ|_S`; the kernel
  `λ ↦ ν_λ` (zero for `λ ≤ 0`) is shown measurable locally (`rl_measurable_nuKernel`), so the
  module does not import `RandLam/Basic.lean`. Case `G(W) = 0`: `Ω = univ`.
  `Ω = {y : ∫ L̂ dv̄ ≤ C_0 x}` is measurable; Chebyshev bounds its complement.
- Both files compile clean (`lake env lean`); no `sorry`/`admit`/`axiom`/`native_decide`.
  `#print axioms` for `denominator_interface` and `prior_mass_window`:
  `[propext, Classical.choice, Quot.sound]`.
- Copied private lemmas from `BQTF/Denominator.lean` with prefix `rl_`; `rl_jensen` is
  `evidence_jensen` for an arbitrary measure `ρ`.

Open: none.
