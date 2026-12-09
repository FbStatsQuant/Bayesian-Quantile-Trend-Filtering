# W21 / T1 Lean worker report: `neonB`

Owned files (edited only in `~/lean-build/w21/T1/neonB/lean`):
- `BQTF/RandLam/Localization.lean`
- `BQTF/RandLam/GammaPrior.lean`

**Same assumptions, same proof confirmation:** No hypothesis, name, or statement of any public declaration or interface (`localization_interface`, `trunc_gamma`, `rand_main_gamma_of`, or anything in `Spec.lean`/`Interfaces.lean`) changed, and both files preserve the exact same mathematical proof and chain of steps (no route changes).

## 1. Before and after (`leancount.py` and check times)

| File | Raw lines (before → after) | Code lines (before → after) | Code chars (before → after) | Longest line (before → after) | `lake env lean` time (before → after) |
|---|---|---|---|---|---|
| `Localization.lean` | 482 → 323 | 450 → 297 (-153, -34.0%) | 15113 → 10120 (-4993, -33.0%) | 122 → 100 | 672.52s* → 154.22s (`lake build`: 127s) |
| `GammaPrior.lean` | 185 → 123 | 170 → 111 (-59, -34.7%) | 6100 → 4482 (-1618, -26.5%) | 100 → 99 | 80.95s → 107.30s (`lake build`: 76s) |
| **Total** | **667 → 446** | **620 → 408 (-212, -34.2%)** | **21213 → 14602 (-6611, -31.2%)** | | |

\* Baseline `Localization.lean` ran under 6-process concurrent CPU/IO contention on the shared PC; final `lake build` built `GammaPrior` in 76s and `Localization` in 127s.

## 2. What changed

### `BQTF/RandLam/Localization.lean` (450 → 297 code lines)
- `rl_lossHat_abs_le`, `rl_lossExp_abs_le`, `rl_local_sup_bdd` (deleted as standalone private lemmas, absorbed into `rl_local_ray_bound`): replaced the compactness-based uniform-in-`y` `BddAbove` helper by the direct `2 * (n * s0 L fl fu)` bound on `Kn k n c` from the already-available `hlocal` hypothesis (`|w i| ≤ s0 L fl fu`) and `abs_sub`.
- `rl_local_ray_bound`: introduced the `let`-bound statement variables with `intro ρ T α t` (removing duplicate `let`/`change` blocks), shortened `hE`/`hV`/`hv` with `inv_mul_eq_div` and `div_le_comm₀`, and collapsed the final ray/quadratic-lower-bound chains with `nlinarith`.
- `rl_local_gamma_tail`: replaced the manual `by_cases` indicator split with `Set.indicator_le`, replaced `lintegral_const_mul _ hm` (dropping the `hm` measurability proof) with `lintegral_const_mul' _ _ ENNReal.ofReal_ne_top`, and tightened the exponent/moment chains with `gcongr` and `ring_nf`.
- `rl_norm_NT_le_empNorm`: replaced the `sq_le_sq₀` / `Real.sq_sqrt` chain with `← Real.sqrt_mul`, `mul_div_cancel₀`, and `Real.sqrt_le_sqrt`.
- `rl_local_mass_emp`, `rl_local_mass_tv`, `rl_local_unnorm_bound`, `localization_interface`: inlined the three single-use private lemmas into `localization_interface` (matching the paper's proof layout: rays, mass of `A₁`, mass of `A₂`, add bounds), avoiding repeated signatures, `hB` pack/unpack boilerplate, and the round-trip `1 < empNorm/ρ ↔ ρ ≤ empNorm ↔ 1 ≤ empNorm/ρ`; used `Set.indicator_le`, `gcongr`, `abs_sub`, `div_le_iff₀'`, `hSub : A ⊆ A₁ ∪ A₂` + `lintegral_mono_set`, and shared measurability helpers `hE_m`, `hT_m`.

### `BQTF/RandLam/GammaPrior.lean` (170 → 111 code lines)
- `gammaMeasure_window_ge` + `gammaMeasure_lamSeq_window_ge`: merged the single-use `gammaMeasure_window_ge` into `gammaMeasure_lamSeq_window_ge`, used `ae_restrict_mem` with `filter_upwards`, and simplified the endpoint algebra via `hi = lo * (κ' / κ)` and `linear_combination` (eliminating `hendpow` and `hfactor`).
- `gammaWindowConst_pos`: inlined as a 3-line `have` in `trunc_gamma` using `Real.one_lt_rpow` and `one_lt_div`.
- `eventually_exp_neg_rpow_le` + `trunc_gamma`: inlined `eventually_exp_neg_rpow_le` with `d := (2 * k + 2 : ℝ)⁻¹` and `mul_div_cancel₀`, factored out the shared `hprob` (`IsProbabilityMeasure (gammaMeasure ...)`), used `ENNReal.one_le_inv.mpr prob_le_one`, and shortened `pos` / `prob` checks.
- `rand_main_gamma_of`: replaced the last two lines with `(hthr n₁).imp fun _ h => h _ hprior`.

## 3. What did not work

- `gcongr` on `r ^ a / Real.Gamma a * x ^ (a - 1) * Real.exp (-(b * κ')) ≤ r ^ a / Real.Gamma a * x ^ (a - 1) * Real.exp (-(r * x))` (`GammaPrior.lean`) and on `(R * q v) ^ r * Real.exp (α * q v) ≤ r.factorial * R ^ r * Real.exp ((α + 1) * q v)` (`Localization.lean`): `gcongr` descended too far through `*`, producing false subgoals (`r ≤ b`, `(R * q v) ^ r ≤ r.factorial * R ^ r`). Fixed with `mul_le_mul_of_nonneg_left` and `ENNReal.ofReal_le_ofReal` + `mul_pow` respectively.
- `ring` on `(R * q v) ^ r = R ^ r * q v ^ r` in `Localization.lean` emitted a spurious `Try this: ring_nf` info diagnostic; replaced with `rw [mul_pow]` (also 1 line shorter and silent).
- `simpa [d, ...]` in `GammaPrior.lean` unfolded `d` before `mul_div_cancel₀` could cancel `d * (-(a/2) / d)`, and `1 / (2 * k + 2)` simplified to `(2 * k + 2)⁻¹` while `d` did not. Defining `let d : ℝ := (2 * k + 2 : ℝ)⁻¹` fixed both cleanly.
- Mathlib's `ProbabilityTheory.gammaMeasure` (`Mathlib/Probability/Distributions/Gamma.lean`) has no scaling/change-of-variables lemma, so keeping the direct `Icc` integral remained shorter than proving a scaling lemma from scratch.

## 4. Cross-file ideas and paper-proof notes

- **Cross-file Lean (base library `BQTF/`, read-only under rule L1):** Making `local_ray_bound`, `local_gamma_tail`, and `norm_NT_le_empNorm` public in `BQTF/Localization.lean` (or placing `norm_NT_le_empNorm` in `BQTF/Asym/LocalGeometry.lean` and `local_gamma_tail` in `BQTF/Asym/LocalMass.lean`) would save ~115 more lines in `BQTF/RandLam/Localization.lean`.
- **Cross-file Lean (`RandLam` ↔ `RandLamJoint`):** `BQTF/RandLamJoint/SupNorm.lean` currently copies `ae_ge_ell`, `denomBound_le_window`, `local_ratio_bound`, and `measurableSet_Aout` from `BQTF/RandLam/Main.lean` because they are `private` there; exporting them would remove that duplication for T2.
- **Paper proof (`paper/sections/appendix_theory.tex`, lines 106–642):**
  - In Lemma `pf:lem:local` (*Mass of $A_1$*, lines 458–461), the inequality $\|\delta\|_n/\rho_n \ge \frac12 + \|c - \bar c(u)\|_2/(2\sqrt n\,\rho_n)$ follows directly from $t = \|\delta\|_n/\rho_n > 1$ and Pythagoras without rewriting through $\|\delta\|_n > \rho_n$ (minor wording save, ~1 line).
  - The paper's Lemma `pf:lem:local` (*Mass of $A_2$*, lines 463–476) is already concise (using asymptotic $1 - \log 2 > 1/4$ rather than Lean's explicit Taylor truncation) and Proposition `pf:prop:exprior` (lines 881–887) already uses the compact $\gamma_n$ / $(\kappa'/\kappa)\gamma_n$ rescaling.

## 5. Gate checks

- **Final `lake build BQTF.RandLam.Final` tail:**
  ```text
  ✔ [8987/8989] Built BQTF.RandLam.GammaPrior (76s)
  ✔ [8988/8989] Built BQTF.RandLam.Localization (127s)
  ✔ [8989/8989] Built BQTF.RandLam.Final (37s)
  Build completed successfully (8989 jobs).
  ```
- **Downstream check `lake env lean BQTF/RandLamJoint/SupNorm.lean`:**
  `EXIT=0` (no errors, no warnings, 205.23s).
- **Forbidden-token grep** (`sorry|admit|axiom|native_decide|unsafe|implemented_by|set_option` on `BQTF/RandLam/Localization.lean` and `BQTF/RandLam/GammaPrior.lean`):
  `0 matches`.
- **Repository `lean/` check** (`git status --short lean/`): clean (no edits in repository `lean/`).
