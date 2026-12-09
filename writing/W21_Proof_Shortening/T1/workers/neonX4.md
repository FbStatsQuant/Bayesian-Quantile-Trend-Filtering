# W21 T1 · neonX4 (round four on Basic, Mixture, Reduction, NonVacuity)

Build folder: `~/lean-build/w21/T1/r4mix/lean` (built copy of commit `f7cf8a4d`).

## Numbers (`leancount.py`)

"Before" is the round-two/r4mix starting state (`f7cf8a4d`).

| File | Code lines | Code chars | Raw lines | Longest line | `lake env lean` wall time (s) |
|---|---:|---:|---:|---:|---:|
| `Basic.lean` | 101 → **90** (−10.9 %) | 4118 → **3579** (−13.1 %) | 139 → 126 | 99 → 99 | 76.4 → 56.8 |
| `Mixture.lean` | 184 → **150** (−18.5 %) | 7860 → **6552** (−16.6 %) | 240 → 189 | 99 → 99 | 64.8 → 62.2 |
| `Reduction.lean` | 126 → **83** (−34.1 %) | 4899 → **3762** (−23.2 %) | 170 → 115 | 100 → 97 | 64.3 → 54.5 |
| `NonVacuity.lean` | 54 → **47** (−13.0 %) | 2204 → **2096** (−4.9 %) | 74 → 67 | 94 → 94 | 73.7 → 36.5 |
| **Total** | **465 → 370 (−20.4 %)** | **19,081 → 15,989 (−16.2 %)** | **623 → 497** | **≤ 99** | |

Every file compiles faster than its starting baseline, with no warnings from any of the four files.

## Base-library lemmas used

- **`BQTF.Scale.Posterior.postWeight_scale`** (private, via `open private postWeight_scale from BQTF.Scale.Posterior` in `Reduction.lean`): replaces `rl_postWeight_scale` and eliminates `rl_checkLoss_mul` (which had no other use).
- **`BQTF.Reduction.lossΔ_smul_le`** (private, via `import BQTF.Reduction` and `open private lossΔ_smul_le from BQTF.Reduction` in `Reduction.lean`; `BQTF.Reduction` also transitively imports `BQTF.Scale.Data`, replacing that direct import): replaces `rl_lossΔ_smul_le`.
- **`BQTF.sub_cbar_eq`** (public, from `BQTF/Coord.lean`) and **`BQTF.continuous_NT`** (public, from `BQTF/Asym/LocalMass.lean`, already imported via `Interfaces.lean`): in `Mixture.lean`, replacing the hand-built coordinate-shift helper `hkey`, `NT_sub`, `sum_abs_coord_le`, and the manual `NTLinear`/`SmulLinear` measurability chain.
- **`BQTF.NonVacuity.main_hyps_satisfiable`** (public, from `BQTF/NonVacuity.lean`): in `NonVacuity.lean`, replacing repeated `dataHyp_unif 1 n (by norm_num) ...` calls in both examples.

**Copies kept:** none. All three baseline copies in `Reduction.lean` (`rl_checkLoss_mul`, `rl_postWeight_scale`, `rl_lossΔ_smul_le`) are now gone.

## What changed

- **`Basic.lean`**
  - `measurable_priorDens`: replaced `(measurable_const.prodMk measurable_id)` with `measurable_prodMk_left`.
  - `nu_eq_smul_withDensity`: dropped the separate `hprod_wd` block; rewrote directly with `Qlam_eq_withDensity`, `prod_withDensity_right`, `setLIntegral_map`, and `simp only [priorDens, (coordMap_bijective r n hr hn).2]`.
  - `nu_of_nonpos`: replaced the two-line `hQ` proof with a one-line `simp [Qlam, hL, ← Measure.measure_univ_eq_zero, Measure.pi_univ, Nat.sub_ne_zero_of_lt hn]`.
  - `measurable_randWeight`: folded `l1norm, diffOp` into `simp_rw`.
  - `Nmass_eq_randWeight` & `dataFactor`: deleted `dataFactor` by absorbing the constant `ENNReal.ofReal ((1 / 2 : ℝ) ^ (n - (k + 1)))` into `J` (still positive, finite, and independent of `τ, y, θ*, λ, B`); collapsed the four `ENNReal.ofReal_mul` rewrites via `repeat rw`, merged the two `simp only` steps using `neg_sub, Real.exp_sub, Real.exp_neg`, and inlined `hmeasL` into a subgoal.
  - `measurable_Nmass_pair`: replaced `have heq : ...` with `suffices ... by convert this using 1` to avoid repeating the LHS type.
- **`Mixture.lean`**
  - `setLIntegral_mixWeight`: converted to a term proof.
  - `posterior_form`: folded `Measure.restrict_univ` into the `rw`.
  - `mixWeight_pos`: inlined `hae` and closed with `unfold randWeight postWeight at hzero` and `absurd hzero (by positivity)`.
  - `lintegral_mixWeight_lt_top`: inlined the single-use chain (`abs_NT_le`, `NT_sub`, `sum_abs_coord_le`, `lintegral_nu_exp_le`, `lintegral_randWeight_le`), used `sub_cbar_eq` (`c - cbar r n y u = NT r n (coordMap r n (c, u) - y)`) and `continuous_NT` so the coordinate-shift and measurability boilerplate disappears, simplified `hpt` with `repeat rw [← ENNReal.ofReal_mul (by positivity)]` and `gcongr`, and eliminated the intermediate `hbound` rewrite in `calc`.
  - `posterior_proper`: inlined the single-use `lintegral_mixWeight_pos`.
  - `mixture_interface`: simplified `K`, `hK0`, and `hKtop` to one-line term proofs after removing `dataFactor`.
- **`Reduction.lean`**
  - Replaced `import BQTF.Scale.Data` with `import BQTF.Reduction`, opened private `postWeight_scale` and `lossΔ_smul_le`, and deleted `rl_checkLoss_mul`, `rl_postWeight_scale`, and `rl_lossΔ_smul_le`.
  - `randPosterior_map_inv_smul`: inlined the single-use `randWeight_scale` and `mixWeight_scale` into `hw`, turned `hcJ₀` into a one-line `mul_ne_zero` term, and folded `unfold randPosterior` into `rw`.
  - `PriorConditions.scale`: deleted `lamSeq_mul` (using `lamSeq, mul_assoc` directly) and collapsed the `pos`, `window`, and `support` branches into one `simpa` each.
  - `rand_main_of_unit`: dropped unused `let μ'`, compacted `hsub` to a term proof calling `lossΔ_smul_le`, and replaced `beta_reduce` + `rw` + `exact` with a single `simpa only ... using measure_mono hsub`.
- **`NonVacuity.lean`**
  - `priorConditions_dirac`: inlined single-use `hell` and `hmem`, and used `ENNReal.ofReal_le_one.mpr`.
  - Both examples: used `BQTF.NonVacuity.main_hyps_satisfiable` (and removed the redundant `have ⟨hprior, hdata⟩` binding in the first example).

## Public names removed

Grepped all of `lean/BQTF` and `lean/AxiomCheck.lean` (and verified by the full `RandLam` + `RandLamJoint` build); none of these is on the frozen list or used outside these four files:

- `Basic.lean`: `dataFactor` (and `Nmass_eq_randWeight` absorbed `2^{-m}` into `J`; `Nmass_eq_randWeight` itself is only used in `Basic.lean` and `Mixture.lean`).
- `Mixture.lean`: `abs_NT_le`, `NT_sub`, `sum_abs_coord_le`, `lintegral_nu_exp_le`, `lintegral_randWeight_le`, `lintegral_mixWeight_pos`.
- `Reduction.lean`: `randWeight_scale`, `mixWeight_scale`, `lamSeq_mul`.

All frozen declarations and all declarations imported outside these four files keep their exact names and statements.

## What did not work

- `Basic.lean` (`nu_of_nonpos`): `simp [laplace, laplacePDF, fun x => ENNReal.ofReal_of_nonpos ...]` failed to rewrite under the `withDensity` binder; kept the `rw [laplace, ← withDensity_zero]` + `congr with x` proof for `hL`.
- `Basic.lean` (`Nmass_eq_randWeight`): combining `sub_eq_add_neg` into the same `simp only` as `sub_sub_sub_cancel_right` and `Finset.sum_sub_distrib` prevented the latter two from matching; switching to `neg_sub, Real.exp_sub, Real.exp_neg` resolved this cleanly in one `simp only`.
- `Mixture.lean` (`lintegral_mixWeight_lt_top`):
  - `refine (Finset.sum_le_sum fun p _ => ?_).trans_eq (by simp [abs_sub_comm])` left the RHS summand as an unresolved metavariable; `simpa [abs_sub_comm] using Finset.sum_le_sum (s := univ) fun p _ => show ...` fixed it, and `unfold NT dot` was needed before `Finset.abs_sum_le_sum_abs` to avoid a stuck `IsOrderedAddMonoid` metavariable.
  - `lintegral_mono_ae` needed an explicit `(g := fun _ => C)` so the constant upper bound was fixed before elaborating the branches; `gcongr` did not unfold `let C`, so `refine mul_le_mul_right ?_ _` was used instead.
  - In `hpt`, `simp only [b, div_mul_eq_mul_div, Finset.mul_sum]` left `(∑ i, checkLoss ...) / σ` unexpanded on the RHS; adding `Finset.sum_div` let `gcongr with i` close it.
- `Reduction.lean`: `MeasurableEquiv.smul₀_apply` and `Measure.isProbabilityMeasure_map` do not exist under those names in this Mathlib; used `show e θ = σ⁻¹ • θ from rfl` and `Measure.isProbabilityMeasure_map_iff`. In `hsub`, `mul_assoc a M _ ▸ hθ` required an explicit type annotation on `hθ`.
- `NonVacuity.lean`: `Measure.dirac_apply_of_mem ⟨le_rfl, ...⟩` and `Measure.dirac_apply_of_mem (mem_Icc.mpr ...)` left the interval endpoints under-constrained; pinning `(a := ell κ k n) (s := Icc _ (lamSeq κ' k n))` fixed it.

## Cross-file and paper ideas

- `BQTF/Scale/Data.lean` (`map_Iic_inv_mul`, `map_Iio_inv_mul`) and `BQTF/RandLam/PriorWindow.lean` could use `Set.preimage_const_mul_*₀` in the same way `PriorConditions.scale` does (outside our four files).
- No new paper shortcut: the Lean steps continue to follow Appendix A.3 and A.5 step for step, with `sub_cbar_eq` matching Lemma `pf:lem:coord` directly.

## Verification

Final build via `heavy.sh`:

```text
✔ [8999/9009] Built BQTF.RandLamJoint.Constraint (31s)
✔ [9000/9009] Built BQTF.RandLam.NonVacuity (31s)
✔ [9001/9009] Built BQTF.RandLamJoint.Product (34s)
✔ [9002/9009] Built BQTF.RandLam.Denominator (35s)
✔ [9003/9009] Built BQTF.RandLam.Reduction (38s)
✔ [9004/9009] Built BQTF.RandLamJoint.NonVacuity (31s)
✔ [9005/9009] Built BQTF.RandLam.Final (31s)
✔ [9006/9009] Built BQTF.RandLamJoint.SupNormScale (31s)
✔ [9007/9009] Built BQTF.RandLamJoint.SupNorm (36s)
✔ [9008/9009] Built BQTF.RandLamJoint.Main (33s)
✔ [9009/9009] Built BQTF.RandLamJoint.Final (21s)
Build completed successfully (9009 jobs).
```

`lake env lean BQTF/RandLamJoint/NonVacuity.lean` also exited 0 (34.6 s).

Forbidden-token grep (`sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `set_option`) over all four files: **NONE FOUND**. Semicolon / `<;>` grep: only the pre-existing `prod_withDensity_right (by unfold l1norm; fun_prop)` in `Basic.lean` (unchanged from `f7cf8a4d`). Longest code line across all four files: 99 chars. Repository `lean/` is untouched (`git status -s lean` empty).
