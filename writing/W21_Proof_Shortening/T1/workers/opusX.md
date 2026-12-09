# W21 T1 · opusX (round two on Basic, Mixture, Reduction, NonVacuity)

Build folder: `~/lean-build/w21/T1/r2mix/lean`. The starting files were identical to solC's round-one files.

## Numbers (`leancount.py`)

"Before" means the round-one files (solC).

| File | Code lines | Code chars | Raw lines | Longest line |
|---|---:|---:|---:|---:|
| `Basic.lean` | 129 → **101** | 4964 → 4118 | 170 → 139 | 98 → 99 |
| `Mixture.lean` | 238 → **184** | 9931 → 7860 | 297 → 240 | 104 → 99 |
| `Reduction.lean` | 184 → **129** | 6762 → 5045 | 233 → 175 | 99 → 100 |
| `NonVacuity.lean` | 58 → **54** | 2257 → 2204 | 78 → 74 | 94 → 94 |
| **Total** | **609 → 468 (−23 %)** | **23,914 → 19,227 (−20 %)** | 778 → 628 | |

### Check times (`lake env lean`, wall seconds)

Old and new files were timed back to back, when the PC was quiet:

| File | Old | New |
|---|---:|---:|
| Basic | 36 | 34 |
| Mixture | 33 (see note) | 32 |
| Reduction | 33 | 33 |
| NonVacuity | 32 | 32 |

Note on Mixture: the old file no longer compiles against the new `Basic` (two errors, from the deleted `dataFactor_ne_*`), so its 33 s is only approximate. Each check is mostly about 30 s of imports. The first baselines, taken under heavy load, were 124 / 110 / 174 / 147 s. None of the new proofs is slow.

## What changed

**Basic.lean**
- New public `measurable_randWeight_comp`, tagged `@[fun_prop]`: the compositional form of `measurable_randWeight`. It replaces six hand-built `(measurable_randWeight …).comp (prodMk …)` chains, in Basic, Mixture and Reduction, with `by fun_prop`.
- `measurable_priorDens`: tagged `@[fun_prop]`. Its statement is unchanged, and `measurable_priorDens_pair` is kept as the lead asked.
- `nu_eq_smul_withDensity`: dropped `let m`; `unfold nu; rw` became one `rw`.
- `nu_of_nonpos`: same statement. It absorbs `laplace_of_nonpos` (used only there), proving that the Laplace density is ≤ 0 with `congr with x`.
- `Nmass_eq_randWeight`: same factorisation. The three `generalize` steps and the `hexp` block became one `simp only [div_pow, sub_eq_add_neg, neg_add_rev, neg_neg, Real.exp_add, Real.exp_neg]` followed by `ring`. Dropped `let r`; measurability is by `fun_prop`.
- `measurable_Nmass_pair`: the same indicator decomposition. The measurability is now `Measurable.lintegral_prod_right (by fun_prop)`, and `fun_prop` handles `dataFactor`.
- Deleted `measurable_dataFactor`, `dataFactor_ne_zero` and `dataFactor_ne_top`. Each had one use; those uses are now `fun_prop`, `positivity` and `finiteness`.

**Mixture.lean**
- `measurable_mixWeight_pair` and `setLIntegral_mixWeight` are each one line, and `measurable_randWeight_theta_lam` is deleted (it had one use).
- `abs_Ncol_le_one` is merged into `abs_NT_le`: the bound |N_pi| ≤ 1, from the unit columns, is now inline.
- `sum_abs_coord_le`: the closing calc became `simpa … using Finset.sum_le_sum …`.
- `lintegral_nu_exp_le`: same steps (pointwise product bound, Tonelli over the coordinates, one Laplace integral per coordinate). Changes:
  - no `set b'` (it uses `b / r`) and no `hgm`;
  - the pointwise bound is `gcongr ENNReal.ofReal (Real.exp (-?_))` plus a two-step calc ending in `field_simp`;
  - the inner integral uses `Finset.prod_eq_pow_card`;
  - the end is `refine (lintegral_mono hpt).trans_eq` followed by `rw`, with no calc.
- `lintegral_randWeight_le`: same chain (randWeight ≤ 2^m·priorDens·g, ν = J•Leb.withDensity(priorDens), bound on ∫ g dν). Changes:
  - `finiteness` proves C ≠ ∞;
  - `hS` is proved with `gcongr`;
  - removed `apply ofReal_le_ofReal` and `hgm`;
  - instead of the separate `hnuint`, `hbound` is rewritten in place by `nu_eq_smul_withDensity`;
  - the last step is `gcongr`.
- `randWeight_pos` (one use) is inlined. `volume_univ_ne_zero` is deleted; `lintegral_mixWeight_pos` uses Mathlib's `NeZero (volume)`, which is the same fact (Lebesgue measure is not zero).
- `lintegral_mixWeight_lt_top`: no calc, just `lintegral_mono_ae (…).trans_lt` and `rwa`.
- `posterior_proper`: one `refine`.
- `mixture_interface`: `hint` is proved with `lintegral_congr_ae (… .mono …)`; the final part is one `rw` chain and an anonymous constructor.

**Reduction.lean**
- `rl_checkLoss_mul`: `checkLoss_eq_max` plus `mul_max_of_nonneg`. This is the same fact (positive homogeneity), written as a one-line `rw`.
- `rl_postWeight_scale`: one `simp only` with `rl_checkLoss_mul` and `l1norm_diffOp_smul` at σ⁻¹, then `congr 2; field_simp`. The `scale_back`, `hl` and `hd` helpers are gone.
- `rl_lossΔ_smul_le`: `gcongr`, in place of `div_le_div…`, `sum_le_sum` and `min_le_min`.
- `rl_measurableSet_farSet`: a term proof, with name and statement kept.
- `randWeight_scale`: shorter last `rw`. `mixWeight_scale`: measurability by `fun_prop`.
- `randPosterior_map_inv_smul`: `c * J ≠ 0` comes from one `positivity`, so `hJ₀`, `hJtop` and `hc₀` are gone. The `∀ X` helper `hs` is inlined into the final `rw`.
- Deleted `preimage_mul_Icc`, `preimage_mul_Ioo` and `preimage_mul_Iic`. In their place: Mathlib's `Set.preimage_const_mul_{Icc,Ioo,Iic}₀`, plus `mul_div_cancel_left₀` and `zero_div`.
- `rand_main_of_unit`: same steps. Changes:
  - `omega` for the two thresholds;
  - a typed `intro` and `lt_of_mul_lt_mul_left` in `hsub`;
  - the 14-line calc became `le_trans ?_ hscaled.2` with `rw [← pi_scaleData, lintegral_map]`, `lintegral_mono` and `measure_mono hsub`.

**NonVacuity.lean**
- `hell` is a term (`mul_pos`, `Real.rpow_pos_of_pos`). `dirac_uniform_hyps` is called with `le_rfl`, without type ascriptions. `gamma_uniform_hyps` is `(trunc_gamma …).2.2.imp`.

## What did not work

- `fun_prop` on the coordinate product `F` after unfolding `NT`, `dot` and `Smul` hit the heartbeat limit. I kept `hhm` and `hp`.
- Inlining `NT_sub` with `show NT r n (_ - _) = _ from map_sub …` rewrote the wrong occurrence. With explicit arguments, the result was in terms of `⇑NTLinear`, which `NT_Nmul` does not match. I kept `NT_sub`.
- `lintegral_map … (coordLinear r n).continuous_of_finiteDimensional.measurable`: the function is `⇑coordLinear`, not syntactically `coordMap`. I kept `hcoord`.
- `gcongr with y` in `rand_main_of_unit` went too deep, down to `μ ≤ ν` on measures. I used `lintegral_mono` and `beta_reduce`.
- `ring` with `let r := k + 1` in context failed, because `r` and `k + 1` became different atoms, and with `x⁻¹⁻¹` terms. Fixed by dropping the `let` and simplifying with `neg_add_rev` and `neg_neg`.
- These names do not exist in this Mathlib: `mul_le_mul_left'`, `ENNReal.inv_mul_cancel_left`, `ENNReal.div_eq_inv_mul`.
- `NeZero.ne volume` without a type ascription leaves the instance problem stuck.
- `simpa … using Finset.sum_le_sum …` needs `(s := univ)`.
- Merging `measurable_priorDens_pair` away: reverted, because the new Denominator uses it (lead's message).

## Route changes

None. Two steps have a different micro-proof of the same fact, listed for the lead:
- `rl_checkLoss_mul` now goes through the max form of ρ_τ; it is still ρ_τ(au) = aρ_τ(u) for a > 0.
- Lebesgue measure ≠ 0 now comes from Mathlib's `NeZero` instance, where it used to come from the unit box.

**Same assumptions, same proof.** No statement of a remaining declaration changed, no hypothesis was added, dropped, strengthened or weakened, and each step of the argument is kept.

## Cross-file ideas

- `measurable_randWeight_comp` is new, public and tagged `@[fun_prop]`. It can replace hand-built `measurable_randWeight` compositions in other files, for example `RandLamJoint/Posterior.lean`, or Denominator and Localization if they have any.
- `Main.lean` can use `rl_measurableSet_farSet` (the lead's plan). Its proof is now `measurableSet_lt measurable_const (by unfold lossΔ; fun_prop)`; the same one-liner fits the private copies in `BQTF/Main.lean`, `BQTF/Reduction.lean`, `Joint/Transfer.lean` and `RandLamJoint/Main.lean`.
- Mathlib's `Set.preimage_const_mul_Iic₀`, `…_Icc₀` and `…_Ioo₀` may shorten similar preimage lemmas elsewhere, for example `map_Iic_inv_mul` in `Scale/Data.lean`, GammaPrior or PriorWindow.
- **Deleted public names.** In my folder, grep over `lean/` finds no use outside my files of: `laplace_of_nonpos`, `dataFactor_ne_zero`, `dataFactor_ne_top`, `measurable_dataFactor`, `measurable_randWeight_theta_lam`, `abs_Ncol_le_one`, `randWeight_pos`, `volume_univ_ne_zero`, `preimage_mul_Icc`, `preimage_mul_Ioo`, `preimage_mul_Iic`. Please grep the integrated tree as well, because other workers' round-one files are not in my folder.
- Paper: no new shortcut. The Lean steps follow A.3 and A.5 one to one.

## Verification

Tail of `lake build BQTF.RandLam.Final`:

```text
✔ [8986/8989] Built BQTF.RandLam.Reduction (46s)
✔ [8987/8989] Built BQTF.RandLam.Shells (66s)
✔ [8988/8989] Built BQTF.RandLam.Main (85s)
✔ [8989/8989] Built BQTF.RandLam.Final (32s)
Build completed successfully (8989 jobs).
```

Then I ran `lake build BQTF.RandLam.NonVacuity BQTF.RandLam.Mixture BQTF.RandLam.Denominator BQTF.RandLam.Localization` (green), followed by `lake env lean` on every `BQTF/RandLamJoint/` file that imports one of my modules:

| File | Result |
|---|---|
| `Constraint.lean` | exit 0, 58 s, no errors |
| `NonVacuity.lean` | exit 0, 43 s, no errors |
| `Posterior.lean` | exit 0, 52 s, no errors |
| `Product.lean` | exit 0, 273 s, no errors |
| `SupNorm.lean` | exit 0, 137 s, no errors |
| `SupNormScale.lean` | exit 0, 33 s, no errors |

`RandLamJoint/Main.lean` imports `RandLam.Final`, which is covered by the Final build above.

Forbidden tokens: a grep of the lines I added (`diff` against the round-one files) finds no `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by` or `set_option`. One existing `congr 1; ext cu` line is unchanged; I joined no new lines. No line is longer than 100 characters.

The `.good` and `.orig` backups were removed from the build folder. Nothing was edited in the repository's `lean/`, and nothing was committed.
