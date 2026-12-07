# Opus CP: progress (random penalty, `RandLam/Localization.lean`)

## 2026-12-06

- `BQTF/RandLam/Localization.lean`: `localization_interface : LocalizationInterface` **proved**.
  Compiles with no errors or warnings (`lake env lean`, own build folder).
  `#print axioms BQTF.RandLam.localization_interface`: `[propext, Classical.choice, Quot.sound]`.
- Route: part (a) and `P(Ω_Gᶜ) ≤ 64/(f̲² n ρ_n²)` from the public fixed-penalty `localization`
  with `c = κ` (and `C_E = 0`, unused). The radial conditions `ρ_n > 0`, `κV̄/(4√n) ≤ 1/2`,
  `α + 1 ≤ n/32` from `Asym.eventually_radial_bounds` (with `C_E = 0`).
  New lemma `rl_local_unnorm_bound`: on `Ω_G`, for every `λ ≥ ℓ_n`, the unnormalized bound on
  `N_λ(θ − θ* ∉ K_n)`. Private lemmas `local_ray_bound`, `local_mass_emp`, `local_mass_tv` and
  helpers copied with prefix `rl_` (rule L1). The only change is in `A₂`:
  `TV(θ)/T_n = ℓ_n‖Dθ‖₁/(4n) ≤ λ‖Dθ‖₁/(4n)`, so `local_mass_tv` applies with
  `q = λ‖Dθ‖₁/(4n) + 1/2`.
- Event: `Ω = (toMeasurable P Ω_Gᶜ)ᶜ`, measurable, `Ω ⊆ Ω_G`, `P(Ωᶜ) = P(Ω_Gᶜ)`; no
  measurability of `G_K` needed.
- Open: nothing.
