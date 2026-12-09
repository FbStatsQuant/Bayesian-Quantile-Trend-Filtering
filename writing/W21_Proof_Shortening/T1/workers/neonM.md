# W21 / T1 worker neonM (round 2): `RandLam/Main.lean`

Build folder: `~/lean-build/w21/T1/r2main/lean`. The repository's `lean/` was not edited and nothing was committed.

## 1. Numbers (`leancount.py`)

Before = round-one `Main.lean` (`opusA`).

| File | Raw lines before → after | Code lines before → after | Code chars before → after | Longest line before → after | Check time before → after |
|---|---|---|---|---|---|
| `Main.lean` | 606 → **455** | 565 → **417** (−148, −26.2 %) | 20823 → **16354** (−4469, −21.5 %) | 105 → **100** | 150.3s → 130.7s–324.4s (see note) |

Timing note: `lake env lean BQTF/RandLam/Main.lean` ran in 150.3s on the round-one baseline, 130.7s on Pass 3 (before the final 1-line `g := fun _ => 1` fix), and 324.4s on the final green run under heavy shared-PC contention (`lake build BQTF.RandLam.Main` took 248s, matching `BQTF.RandLam.Shells` at 248s in the same build). Replacing an unconstrained `nlinarith` in `hlocal'` with `linarith only [...]` prevented a 12-minute slowdown from searching quadratic pairs over ~40 hypotheses.

## 2. What changed

- **`shell_ratio_bound` (and deleted `denomBound_ne_zero`, `denomBound_ne_top`)**: generalized the private lemma over arbitrary `A : ℝ`, `ℓ : ℝ`, `Z E : Set (Fin n → ℝ)`, `P : Measure (Fin n → ℝ)` (`[SFinite P]`) so the long `Eshell`/`OmegaZeta`/exponent expressions are not repeated; switched from `D⁻¹ * ·` with `lintegral_const_mul'` to `· / D` with `lintegral_mul_const` and `ENNReal.div_le_of_le_mul'`, eliminating both `denomBound_ne_zero` and `denomBound_ne_top`; collapsed `hFmeas` to the 1-line definitional equality `hNmeas.indicator (hZmeas.preimage measurable_fst)`; used `gcongr` for the division bounds.
- **`local_ratio_bound`**: dropped the 9 intermediate `let` bindings and 5 auxiliary positivity `have`s; unfolded `denomBound` once, combined the `ENNReal.ofReal` products and peeled off `Vr (k + 1) * ENNReal.ofReal`, distributed `((k + 1).factorial : ℝ)` with `simp only [Real.exp_add]` + `ring`, and proved the two radial bounds with `gcongr` + `linarith` and `convert h using 3` + `ring` (57-line proof → 24 lines).
- **`rand_main_unit_of_interfaces` (and deleted `score_constant_bound`)**: inlined the single-use `score_constant_bound` into `hprobBad`; merged the duplicate `hMix ... (B j)` calls into one `hmixB`; replaced the separate `hMix ... Set.univ` + `hposterior` block with `ENNReal.div_le_of_le_mul'` + `lintegral_mono_set (Set.subset_univ _)` directly from `hmix_far`; tightened `hlocal'`, `hpeel`, `hgoodInt`, `hbadInt`, and the final sum using `gcongr`, `linarith only`, `mul_le_of_le_one_right`, and `lintegral_add_compl`; dropped `;` from every line in the file.
- **`outKn_posterior_bound`**: removed dead `have (i : Fin n) : IsProbabilityMeasure (μ i)`, inlined `hEbound`/`hGbound`/`hmix`/`hnum`, and used `gcongr` for the `Ω_Gᶜ` rate comparison.
- **`farSet_subset_shells`**: switched `by_cases` to `or_iff_not_imp_left`, inlined `heps`/`hfar`/`hpos`, and replaced the two `convert ...; dsimp [t]; ring` blocks with `simpa only [t, mul_assoc]`.
- **`dyadic_decay`**: factored `(8 * M) ^ (r / 2)` out first and combined `hpow`, `hhalf`, and `hexp` into a single 4-step `calc` using `gcongr` and `Real.exp_one_rpow`.
- **`denomBound_le_window`**: replaced `calc` with `rw [hx] at hwin` + `le_trans (le_of_eq ?_) (mul_le_mul' hwin le_rfl)`.
- **Measurability & `ae_ge_ell`**: term-mode proofs for `measurableSet_Aout` and `ae_ge_ell`; `by fun_prop` directly for `Measurable` in `measurableSet_farSet` and `measurableSet_Eshell`; `simp only [..., Set.ofPred_and, Set.ofPred_forall]` in `measurableSet_Eshell` and `measurableSet_OmegaZeta`.

**Same assumptions, same proof & frozen statements:**
- Same assumptions, same mathematical proof (no route changes; every step follows the same argument and constants).
- All six frozen public statements (`rand_main_unit_of_interfaces`, `outKn_posterior_bound`, `measurableSet_Aout`, `ae_ge_ell`, `denomBound_le_window`, `local_ratio_bound`) are verified unchanged byte-for-byte, none made `private`. The three private measurability lemmas (`measurableSet_farSet`, `measurableSet_Eshell`, `measurableSet_OmegaZeta`) remain in place with unchanged signatures.
- Stopped after Pass 3 because further passes save under 2 % (< ~8 code lines).

## 3. What did not work

- **Unconstrained `nlinarith` inside `rand_main_unit_of_interfaces` (`hlocal'`)**: compiled, but blew up check time to 12m27s because of ~40 real hypotheses in context. Replaced with `linarith only [mul_le_mul_of_nonneg_left hxr hfl.le]` and `linarith only [hxn]`.
- **`gcongr` before `hρSq` in `local_ratio_bound`, and `gcongr` on `+` in `dyadic_decay`**: `gcongr` on `ENNReal.ofReal_le_ofReal` generated an unneeded `0 ≤ lhs` side goal, and `gcongr` on `Real.exp (a + b) ≤ Real.exp (c + d)` recursed into the false split `a ≤ c`. Used `ENNReal.ofReal_le_ofReal` and `Real.exp_le_exp.mpr` instead.
- **`simp [F, r, Set.indicator, Set.mem_prod]` for `hFmeas`**: failed to simplify `if (y, lam) ∈ Z ×ˢ Set.univ`. Replaced by the 1-line definitional preimage `hNmeas.indicator (hZmeas.preimage measurable_fst)`.
- **`simpa` on `lintegral_mono_set (Set.subset_univ _)` in `hbadInt`**: unfolded `∫⁻ _ in Set.univ` to `∫⁻ _` while the goal retained `Nmass ... Set.univ`. Used `rw [mul_one]` + `exact` instead.

## 4. Cross-file ideas and paper note

- **Cross-file**: `BQTF/RandLam/Shells.lean` and `BQTF/RandLam/Reduction.lean` still carry duplicate measurability lemmas (`measurableSet_farSet`, `measurableSet_Eshell`, `measurableSet_OmegaZeta`), as noted in `opusA.md`; the lead can share one copy once all round-two edits are integrated. Also, `BQTF/Main.lean` (read-only) has the same `shell_ratio_bound`/`dyadic_decay`/`farSet_subset_shells` structure, if fixed-penalty files are ever shortened later.
- **Paper**: No additional paper shortening beyond `opusA.md`; our changes are Lean-side factoring and tactic compression of the same proof steps in Appendix A.11 (`pf:sec:main`).

## 5. Final build and grep

Tail of `lake build BQTF.RandLam.Final` (no warnings in `Main.lean` or `Final.lean`):
```
✔ [8987/8989] Built BQTF.RandLam.Shells (248s)
✔ [8988/8989] Built BQTF.RandLam.Main (248s)
✔ [8989/8989] Built BQTF.RandLam.Final (40s)
Build completed successfully (8989 jobs).
```

Forbidden-token check (`sorry|admit|axiom|native_decide|unsafe|implemented_by|set_option`) and `;`/`<;>` check on `BQTF/RandLam/Main.lean`: zero matches.
