# W21 / T2 round 2: worker opusC

Build folder: `~/lean-build/w21/T2/opusC/lean`. Files: `Main.lean`, `Constraint.lean` and `SupNormScale.lean`. `SupNorm.lean` was taken out of my scope during the run. I never edited it, and it is byte-identical to the round-1 text (`diff -q` against the round-1 copy is clean).

## 1. Numbers (`leancount.py`)

| File | Before: code lines | Before: chars | After: code lines | After: chars | Lines saved |
|---|---|---|---|---|---|
| `Main.lean` | 126 | 5048 | **90** | **4049** | −36 (−29%) |
| `Constraint.lean` | 28 | 1205 | **25** | **1133** | −3 (−11%) |
| `SupNormScale.lean` | 29 | 1031 | **26** | **985** | −3 (−10%) |
| **Total** | 183 | 7284 | **141** | **6167** | −42 (−23%) |

The longest line is unchanged at 99, 96 and 97 characters. No statement or name changed: `rand_joint_theorem`, `sup_norm`, `prodPosterior_eval_le` and `prodPosterior_compl_orderSet_le` are all as they were.

## 2. Changes, and how each matches the old step

### `Main.lean`

- **`rj_transfer` inlined** into a pointwise bound `hpt`. It was a private helper of 30 lines, used once. The steps are the same and in the paper's order:
  1. the union bound under `Π_𝒞` (`jointFarSet_eq_iUnion`, `measure_iUnion_fintype_le`);
  2. the conditioning bound at each level (`randJointPosterior_eq_cond`, `prodPosterior_eval_le`);
  3. the factor 2 from `Π^⊗(𝒞 ∣ y)⁻¹ ≤ 2`.
- **The factor 2 is now applied term by term.** The old code rewrote `∑ Q_j / P𝒞` as `P𝒞⁻¹ * ∑ Q_j`; now each term gives `P𝒞⁻¹ * Π^⊗(A_j∩𝒞) ≤ 2 * Π_j(A_j)` (`mul_le_mul' hinv …`), and `Finset.mul_sum` collects them. It is the same inequality, `Π_𝒞(U) ≤ 2 ∑_j Π_j(A_j)`.
- **The `M_j ≤ M` monotonicity step is merged** into the conditioning step through one `measure_mono` (`farSet M ⊆ farSet M_j`). It used to be a separate `gcongr` step after the transfer. Same fact, same place in the chain.
- **`hinv` (`(Π^⊗(𝒞 ∣ y))⁻¹ ≤ 2`) is one goal** through `ENNReal.inv_le_iff_inv_le`, instead of a `have hge` plus `ENNReal.inv_le_inv`. The same `Π^⊗(𝒞) = 1 − Π^⊗(𝒞ᶜ) ≥ 1/2` argument is used.
- **The expectation step is now one pointwise bound** (the lead's item 1): `F y ≤ 2 ∑_j g_j y + 1_bad(y)`.
  - On `bad`, `Π_𝒞 ≤ 1` (`joint_posterior_proper`).
  - Off `bad`, the constraint and the transfer apply.
  - Then `lintegral_mono`, `lintegral_add_right`, `lintegral_indicator_one`, `lintegral_const_mul'` and `lintegral_finsetSum` give `E Π_𝒞(U) ≤ 2 ∑_j E Π_j(A_j) + P(Ω_supᶜ)`.
  - Then come Theorem 1 at each level and the union bound `P(Ω_supᶜ) ≤ ∑_l P(Ω_lᶜ)`.
  - This replaces `lintegral_add_compl` with two nested `calc` blocks. The events are the same (`Ω_l`, `Ω_sup`), and so are the bounds.
- **The last step** (from `2 ∑ ofReal(C_j m) + ∑ ofReal(c_j m)` to `ofReal((∑_j (2C_j + c_j)) m)`) went from 9 lines to 5. The terms are now ordered `2C_j + c_j`, the same order as `C`, so `add_comm` and the `ofReal_mul'`/`congr 1` detour are gone. `C = ∑_j (2 C_j + c_j)` is unchanged.
- Kept as before: `first`, `hlevels`, `M = sup'`, `hMle`, `hRC`, `choose Ω …`, the `fu ≤ 0` case, and the `n₀` block. The instance `∀ l, IsProbabilityMeasure Π_l` is still built once in `Main` (lead's item 4). Moving it into `Constraint` would cost as many lines there as it saves here.
- The module docstring is still true: every lemma it names is still used, in the same role. The docstring of `rj_transfer` went with the lemma. Its content is now the comments in `hpt`.

### `Constraint.lean`

- In `prodPosterior_compl_orderSet_le`, the `have hsub` (by `intro`/`by_contra`/`refine`/`exact`) became one `Set.compl_subset_comm.mp fun Θ hΘ => mem_orderSet_of_near …` term.
- The chain `measure_mono` → union bound → `prodPosterior_eval_le` per level is written backwards with `trans'`, so that the sets are fixed by the goal.
- The proof is the same: if no level is far, the trends are ordered (the containment `𝒞ᶜ ⊆ ⋃_l {θ_l far}`); then the union bound, then the marginal bound.

### `SupNormScale.lean`

- In the `hconc` application, the rescaled prior, the law and the target are now `_`. The types of `hG.scale hσ` and `hdata.scale hσ` fix them, and they are syntactically the same terms as before. This saves 2 lines.
- The second bullet takes `fun y hy => ?_` in the `refine`, which removes the `intro y hy` line.

## 3. Tried, did not work

- `(measure_mono fun Θ hΘ => …).trans (prodPosterior_eval_le j _)` in the transfer failed. The set `_` was still unknown when the `measure_mono` lambda was elaborated, and `isDefEq` hit `maxHeartbeats`, which took about 10 minutes to report. Writing it as `(prodPosterior_eval_le j _).trans' (measure_mono …)` fixed it: the set comes from `g j y` first.

## 4. Not done: different route

- One shortcut would be a per-level pointwise bound, `F y ≤ ∑_j (2 g_j y + 1_{Ω_jᶜ}(y))`, which skips `Ω_sup` and makes the last step a single per-level sum. I did not take it: it replaces the event `Ω_sup` and the union bound with a different bookkeeping of events.

## 5. Final build and grep

`lake build BQTF.RandLamJoint.Final` in the build folder (16 min on the loaded PC):

```
✔ [9008/9010] Built BQTF.RandLamJoint.SupNormScale (35s)
✔ [9009/9010] Built BQTF.RandLamJoint.Main (257s)
✔ [9010/9010] Built BQTF.RandLamJoint.Final (651s)
Build completed successfully (9010 jobs).
```

- No warning or error from any `RandLamJoint` file. The only warnings are old unused-variable ones in `BQTF/Shift/PrekopaLaplace.lean` and `BQTF/Joint/SupNorm.lean`, which are frozen.
- `grep -nE "sorry|admit|axiom|native_decide|set_option|unsafe|implemented_by"` on my three files finds nothing (exit 1).
- The `.good` copies are removed.
- The round-1 copies of my files are in `~/lean-build/w21/T2/opusC/orig/`, outside the Lean tree, for diffing. The full build log is `~/lean-build/w21/T2/opusC/final_build.log`.

I stopped here. The remaining options each save 1 line or less in `Main.lean`, under 2% of the file: a shared `hr : 0 ≤ rate k n`, or `≤ 2⁻¹` instead of `≤ 1/2` in the `n₀` condition. Each would cost one more 2–4 minute check.
