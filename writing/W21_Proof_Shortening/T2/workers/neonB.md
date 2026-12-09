# W21 / T2 worker report: `neonB`

Files edited (in `~/lean-build/w21/T2/neonB/lean/BQTF/RandLamJoint/` only):
- `Constraint.lean`
- `Main.lean`
- `Final.lean`

No stub statement in `Product.lean` or `SupNormScale.lean` needed to be changed; both were used exactly as given.

## 1. Before and after (`leancount.py`)

Before (repository `lean/BQTF/RandLamJoint/`):

| File | Raw lines | Code lines | Code chars | Longest line |
|---|---:|---:|---:|---:|
| `Constraint.lean` | 59 | 43 | 1461 | 96 |
| `Main.lean` | 245 | 194 | 7686 | 98 |
| `Final.lean` | 31 | 19 | 710 | 98 |
| **Total** | **335** | **256** | **9857** | |

After (`~/lean-build/w21/T2/neonB/lean/BQTF/RandLamJoint/`):

| File | Raw lines | Code lines | Code chars | Longest line |
|---|---:|---:|---:|---:|
| `Constraint.lean` | 46 | 28 | 1205 | 96 |
| `Main.lean` | 164 | 126 | 5048 | 99 |
| `Final.lean` | 20 | 12 | 403 | 93 |
| **Total** | **230** | **166** | **6656** | |

Delta: **-90 code lines (-35.2%)**, **-3201 code chars (-32.5%)**.

## 2. Changes and correspondence to the original proof

- `Constraint.lean`, `prodPosterior_eval_le` (new, replacing `measurableSet_supFarSet` and the per-level `measurePreserving_eval.measure_preimage` step): bounds `Π^⊗(θ_j ∈ A ∣ y) ≤ Π_j(A ∣ y)` for every set `A` via `Measure.le_map_apply` and `(measurePreserving_eval _ j).map_eq` under `[∀ l, IsProbabilityMeasure (randPosterior …)]`, removing the measurability proof `measurableSet_supFarSet` and serving both the constraint and transfer steps.
- `Constraint.lean`, `prodPosterior_compl_orderSet_le` (replaces `constraint_interface`): same gap-containment (`BQTF.mem_orderSet_of_near`) and union-bound argument, now stated directly as the first inequality of eq. `pf:eq:Cc` (`Π^⊗(𝒞ᶜ ∣ y) ≤ ∑_l Π_l(supFarSet (θ*_l) (s_l) ∣ y)`) using `prodPosterior_eval_le`, taking `[∀ l, IsProbabilityMeasure (randPosterior …)]` so `posterior_proper` is called once per `y` in `Main.lean`.
- `Main.lean`, removed `rj_measurableSet_farSet`, `rj_jointFarSet_eq_iUnion`, `rj_measurableSet_jointFarSet`, `rj_farSet_anti`: `measurable_randJointPosterior`, `randJointPosterior_eq_cond`, and `prodPosterior_eval_le` hold for arbitrary sets, `BQTF.jointFarSet_eq_iUnion` is public, and the single use of antitonicity in `M` is a two-line `measure_mono` step at its sole call site.
- `Main.lean`, `rj_transfer`: same union bound, Lemma `pf:lem:cond` (`randJointPosterior_eq_cond`, `measure_mono Set.inter_subset_left`, `prodPosterior_eval_le`), and `1/2 ≤ Π^⊗(𝒞 ∣ y)` factor-2 step; shortened the lower bound on `Π^⊗(𝒞 ∣ y)` using `prob_compl_eq_one_sub`, `tsub_le_tsub_left`, and `@[simp] ENNReal.one_sub_inv_two`, and factored `(P (orderSet J n))⁻¹` outside the sum once via `Finset.mul_sum`.
- `Main.lean`, `rand_joint_theorem` (replaces `rand_joint_of_interfaces`, directly proving `RandJointStatement`):
  - same constants `M = max_j M_j` and `C = ∑_j (2 C_j + c_j)` from `rand_main_theorem` and `sup_norm`, and same `fu ≤ 0` contradiction via `fl_le_fu_of_dataHyp`;
  - replaced `nLevels`, nested `max`, and `le_max_…` boilerplate by a single `∀ᶠ n in atTop` (`eventually_gt_atTop (k + 1)`, `eventually_all`, `eventually_ge_atTop`, `Tendsto.eventually`) unpacked by one `eventually_atTop.mp`;
  - replaced the 8-line `hF1` proof by `joint_posterior_proper` + `prob_le_one` inside the bad-event integral bound;
  - used `simpa [bad] using hy` for `∀ l, y ∈ Ω l` on `badᶜ`, `lintegral_const_mul'` to pull out the factor `2` without re-proving measurability of the sum, and inlined the bad/good integral bounds as the two branches of `add_le_add` in the final `calc`;
  - shortened the final `ENNReal.ofReal` equality by factoring `ENNReal.ofReal (massRate k n)` with `ENNReal.ofReal_mul' hmr` first.
- `Final.lean`: imports `Main`, `NonVacuity`, and `Posterior`; removed `sup_norm_interface` and the old `rand_joint_theorem` wrapper, keeping the frozen `rand_joint_theorem_uniform` unchanged.

## 3. What was tried that did not work

- `Measure.le_map_apply (measurable_pi_apply j).aemeasurable A` directly after `rw [← (measurePreserving_eval … j).map_eq]` failed to infer the dependent codomain of `measurable_pi_apply j` before checking `A`; binding `hmp := measurePreserving_eval … j` and using `hmp.map_eq ▸ Measure.le_map_apply hmp.measurable.aemeasurable A` fixed it cleanly.
- `rw [ENNReal.add_halves, ← prob_add_prob_compl …]` in `rj_transfer` rewrote both occurrences of `1` (including the `1` in `1 / 2`); switching to `prob_compl_eq_one_sub` + `tsub_le_tsub_left` + `ENNReal.one_sub_inv_two` was both cleaner and shorter.
- `simp [ENNReal.ofReal_add (by linarith [hCl j]) (hc j).le, add_comm]` and `simpa [add_comm] using (ENNReal.ofReal_add (by linarith [hCl j]) (hc j).le).symm` in the final `ENNReal.ofReal` step failed because `add_comm` reordered the sum before `ofReal_add` matched (and `linarith` in `using` instantiated the metavariable with `massRate k n`); explicit `rw [ENNReal.ofReal_add …, ENNReal.ofReal_mul (by norm_num), ENNReal.ofReal_ofNat, add_comm]` worked cleanly.
- `haveI` triggered `linter.style.haveILetI` warnings on `Prop` goals; replaced with `have`.

## 4. Not done: different route

None.

## 5. Verification

Final build (`lake build BQTF.RandLamJoint.Final` in `~/lean-build/w21/T2/neonB/lean`), last lines:

```text
⚠ [8992/9009] Replayed BQTF.RandLamJoint.Product
warning: BQTF/RandLamJoint/Product.lean:22:8: declaration uses `sorry`
warning: BQTF/RandLamJoint/Product.lean:27:8: declaration uses `sorry`
⚠ [8993/9009] Replayed BQTF.RandLamJoint.SupNormScale
warning: BQTF/RandLamJoint/SupNormScale.lean:15:8: declaration uses `sorry`
✔ [9008/9009] Built BQTF.RandLamJoint.Main (44s)
✔ [9009/9009] Built BQTF.RandLamJoint.Final (62s)
Build completed successfully (9009 jobs).
```

Grep for forbidden tokens (`\b(sorry|admit|axiom|native_decide|unsafe|implemented_by|set_option)\b`) across `Constraint.lean`, `Main.lean`, and `Final.lean`:

```text
NO_MATCHES
```
