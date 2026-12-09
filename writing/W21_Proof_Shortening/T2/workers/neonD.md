# W21 / T2 round 2 report — neonD

Build folder: `C:\Users\felip\lean-build\w21\T2\neonD\lean`

## 1. Before and after (`leancount.py`)

| File | Round-1 code lines | Round-2 code lines | Δ lines | Round-1 code chars | Round-2 code chars | Δ chars | Longest line |
|---|---:|---:|---:|---:|---:|---:|---:|
| `Posterior.lean` | 80 | 58 | −22 (−27.5%) | 3514 | 2417 | −1097 (−31.2%) | 92 |
| `Product.lean` | 41 | 34 | −7 (−17.1%) | 1788 | 1514 | −274 (−15.3%) | 99 |
| `NonVacuity.lean` | 26 | 21 | −5 (−19.2%) | 1097 | 907 | −190 (−17.3%) | 95 |
| `Final.lean` | 12 | 10 | −2 (−16.7%) | 403 | 341 | −62 (−15.4%) | 93 |
| **Total** | **159** | **123** | **−36 (−22.6%)** | **6802** | **5179** | **−1623 (−23.9%)** | |

All ten `BQTF/RandLamJoint/*.lean` files remain present and compile; all frozen names and statements (`joint_posterior_form`, `joint_posterior_proper`, `measurable_randJointPosterior`, `randJointPosterior_eq_cond`, `dirac_uniform_joint_hyps`, `rand_joint_uniform_of`, `rand_joint_theorem_uniform`) are unchanged; no new `BQTF.RandLam` imports or lemmas were introduced.

## 2. Changes (one line per lemma/step, with correspondence to round 1)

### `Posterior.lean`
- **Header (`open` / `noncomputable section`)**: dropped unused `noncomputable section` (no `def`s in the file), unused `ProbabilityTheory`, and redundant `open BQTF` (already open inside `namespace BQTF.RandLamJoint`), merging into `open MeasureTheory RandLam` — same scope and imports.
- **`lintegral_fin_pi_prod`**: made `μ` and `f` implicit, replaced `← (measurePreserving_piFinSuccAbove μ 0).symm.lintegral_comp_emb (MeasurableEquiv.measurableEmbedding _) ...` with `(measurePreserving_piFinSuccAbove μ 0).symm.lintegral_map_equiv _ _`, and replaced the 7-lemma `simp only [...]` list with `simp [Fin.prod_univ_succ]` — same induction on `J` splitting off coordinate `0` via `measurePreserving_piFinSuccAbove` and applying `lintegral_prod_mul`.
- **`randJointPosterior_apply`**: made all parameters implicit (inferred from `randJointPosterior` and `orderSet`) and collapsed the `rw` chain to `simp [randJointPosterior, withDensity_apply', Measure.restrict_restrict' (measurableSet_orderSet J n)]` — same definitional unfolding and restriction identity.
- **`joint_posterior_form` (inlining private `setLIntegral_jointMixWeight`)**: inlined the single-use private lemma `setLIntegral_jointMixWeight` as a local `have hswap (S)` inside `joint_posterior_form`, replacing the `calc` + manual `measurable_const.prodMk` chain with `rw [← lintegral_lintegral_swap]`, `lintegral_congr` + `lintegral_fin_pi_prod`, and `measurable_randWeight.comp ...` with `fun_prop` — same Tonelli swap of `dΘ` and `G^⊗(dλ)` applied to `B ∩ 𝒞` and `𝒞`.
- **`joint_posterior_proper` (`hpos`)**: replaced separate `hmeas`, `hsupp`, `hsub`, and `zero_lt_one.trans_le` with `rw [setLIntegral_pos_iff]` and `lt_of_lt_of_le` on the closed unit box `Set.Icc (fun j _ => (j.1 : ℝ)) (fun j _ => (j.1.succ : ℝ))`, evaluating its volume via `simp [← Set.pi_univ_Icc, volume_pi_pi]` and checking membership in `support ∩ orderSet` directly (`Nat.cast_le.mpr hlt`) — same unit-box positivity argument inside `𝒞`.
- **`joint_posterior_proper` (`hfin` and `IsProbabilityMeasure`)**: dropped explicit arguments inferred by `lintegral_fin_pi_prod` / `measurable_mixWeight` / `lintegral_mixWeight_lt_top` and combined `Set.univ_inter` with `ENNReal.inv_mul_cancel` in one `simp` — same upper bound by the product of single-level normalizers and same normalization check.

### `Product.lean`
- **Header**: dropped unused `noncomputable section`, `ProbabilityTheory`, and redundant `open BQTF` — same scope.
- **`measurable_randJointPosterior`**: removed the redundant `have h := ...; h` wrapper and replaced `measurable_fst.prodMk ((measurable_pi_apply j).comp measurable_snd)` with `(measurable_mixWeight_pair _ _ G k n).comp (f := fun p : _ × (Fin J → _) => (p.1, p.2 j)) ?_` closed by `fun_prop` — same joint measurability of `(y, Θ) ↦ jointMixWeight` followed by `lintegral_prod_right`.
- **`randJointPosterior_eq_cond` (`hP`, `hden`, cancellation)**: shortened `hP` with `_` / `‹_›`; folded `have h` and `rw` into one `simp [withDensity_apply', jointMixWeight, randPosterior_apply ..., Finset.prod_mul_distrib, ← lintegral_fin_pi_prod ..., ← Measure.restrict_pi_pi, ← volume_pi]`; deduplicated `Measure.smul_apply`/`withDensity_apply'`/`smul_eq_mul` via `simp [hden, withDensity_apply', randJointPosterior_apply]` and shortened the two non-zero/non-top checks — same product-density proof on boxes by Tonelli and cancellation of `∏_j Z_j⁻¹`.

### `NonVacuity.lean`
- **Header**: dropped unused `noncomputable section` and merged the three `open` lines into `open MeasureTheory NonVacuity RandLam`, writing `RandLam.ell` instead of `BQTF.RandLam.ell` — same statements.
- **`rand_joint_uniform_of`**: dropped redundant named arguments `(κ := 1) (κ' := 1) (B₁ := 0)` (inferred from `one_pos le_rfl le_rfl`) and redundant `(fun _ => 1)` / `tauGrid` inferred from `one_pos` / `hgrid` — same instantiation of `dirac_uniform_joint_hyps` and `hjoint`.

### `Final.lean`
- **Header / imports**: dropped redundant `import BQTF.RandLamJoint.Posterior` (already directly imported by `BQTF.RandLamJoint.Main`, so all ten modules remain reachable from `Final.lean`), merged `open MeasureTheory` and `open BQTF.NonVacuity (tauGrid unif01)` into `open MeasureTheory NonVacuity`, and wrote `RandLam.ell` — same statement and reachability.

## 3. What was tried that did not work, and why

- **Replacing `have h : Measurable (fun x : Fin J → α => ∏ j, f j.succ (x j))` in `lintegral_fin_pi_prod` with `fun_prop`**: `fun_prop` failed on `AEMeasurable (fun x => ∏ j, f j.succ (x j))` because it could not lift the universally quantified hypothesis `hf : ∀ j, Measurable (f j)` to `AEMeasurable (f i.succ) ?μb`. Passing `Finset.measurable_prod` inline to `rw [lintegral_prod_mul ...]` also failed to match syntactically because `Finset.measurable_prod` leaves `∘` unreduced in its type. Keeping `have h` was both shorter in characters and clean.
- **Unqualified `ell` with `open RandLam` in `NonVacuity.lean` / `Final.lean`**: `BQTF.ell` (from the enclosing `namespace BQTF.RandLamJoint`) shadowed `BQTF.RandLam.ell`, causing type mismatch (`↑1`, `↑n`) and an `isDefEq` timeout. Qualifying as `RandLam.ell` resolved it cleanly.
- **`simp [fun j => (hP j).2.1.ne]` for `¬∏ j, Z_j⁻¹ = 0` in `Product.lean`**: `simp` did not expand `Finset.prod_eq_zero_iff` automatically on `ℝ≥0∞`, so we used `Finset.prod_ne_zero_iff.mpr fun j _ => by simp [(hP j).2.1.ne]`.
- **`Real.volume_Icc_pi` in `Posterior.lean`**: Lean warned that `Real.volume_Icc_pi` was unused because `simp [← Set.pi_univ_Icc, volume_pi_pi]` already reduces both product layers to `Real.volume_Icc` (`@[simp]`). Removed it.

## 4. Not done: different route

- **Using `IsOpen.measure_pos` on `Metric.ball (fun j _ => (j.1 : ℝ)) (1 / 2)` for `0 < volume (orderSet J n)`**: Although a sup-norm ball of radius `1/2` is an open unit box inside `orderSet J n` and `IsOpen.measure_pos` avoids computing the volume explicitly, we kept the explicit unit-box volume computation (`volume_pi_pi` giving `1 > 0`) to match the round-1 / paper argument exactly.

## 5. Verification outputs

### Forbidden-token grep (`Posterior.lean`, `Product.lean`, `NonVacuity.lean`, `Final.lean`)
Pattern: `\b(sorry|admit|axiom|native_decide|unsafe|implemented_by|set_option)\b|;|<;>`
```
NONE
```

### Final build (`lake build BQTF.RandLamJoint.Final`)
From the build that compiled the edited files (`task-124`) and final replay (`task-134`):
```
✔ [9006/9010] Built BQTF.RandLamJoint.NonVacuity (219s)
✔ [9007/9010] Built BQTF.RandLamJoint.Posterior (43s)
✔ [9008/9010] Built BQTF.RandLamJoint.Product (53s)
✔ [9009/9010] Built BQTF.RandLamJoint.Main (63s)
✔ [9010/9010] Built BQTF.RandLamJoint.Final (64s)
Build completed successfully (9010 jobs).
```
No warnings were emitted from any of the four edited files (only pre-existing replayed warnings from untouched `BQTF/Shift/PrekopaLaplace.lean` and `BQTF/Joint/SupNorm.lean`).
