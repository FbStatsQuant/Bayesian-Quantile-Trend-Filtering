# W21 / T2 round 3: worker opusE

Build folder: `~/lean-build/w21/T2/opusE/lean`. I edited files there only. Nothing is committed.

**Files changed:**
- `BQTF/RandLamJoint/Interfaces.lean`
- `BQTF/RandLamJoint/SupNorm.lean`
- `BQTF/RandLamJoint/Posterior.lean`
- `BQTF/RandLamJoint/Product.lean`

**File deleted:** `BQTF/RandLamJoint/SupNormScale.lean`. Its proof is now inside `sup_norm` in `SupNorm.lean`. A copy of the deleted file is at `~/lean-build/w21/T2/opusE/SupNormScale.lean.removed`, outside the tree.

**Two edits outside my five files,** as the task allowed:
- `BQTF/RandLamJoint/Main.lean`, line 4: `import BQTF.RandLamJoint.SupNormScale` became `import BQTF.RandLamJoint.SupNorm`.
- `BQTF.lean`: I removed the line `import BQTF.RandLamJoint.SupNormScale`.

The round-2 copies of all files are in `~/lean-build/w21/T2/opusE/orig/`, for diffing.

**For the lead's integration:**
- Apply the same `Main.lean` import change to neonF's `Main.lean`.
- `Main.lean`'s module docstring (line 10) still says "from `Product`, `SupNormScale`, `Constraint`, …". It should say `SupNorm`. I didn't touch it, because I was allowed to change only the import line.
- `lean/SHA256SUMS.txt` lists `RandLamJoint/SupNormScale.lean`. It goes away when you regenerate the file.
- Old notes and logs under `lean/notes/` mention `sup_norm_unit` and `SupNormAt`. They are historical, so I left them.

## 1. Numbers (`leancount.py`)

| File | Before: lines | Before: chars | After: lines | After: chars |
|---|---|---|---|---|
| `Interfaces.lean` | 22 | 765 | **9** | **306** |
| `SupNorm.lean` | 36 | 1244 | **57** | **2121** |
| `SupNormScale.lean` | 26 | 985 | **deleted** | **0** |
| `Posterior.lean` | 58 | 2417 | **55** | **2395** |
| `Product.lean` | 34 | 1514 | **33** | **1501** |
| **Total** | **176** | **6925** | **154** | **6323** |

- Total change: −22 code lines (−12.5%) and −602 code characters (−8.7%).
- Longest code line: 100 in `SupNorm.lean`, 92 in `Posterior.lean`, 99 in `Product.lean`.
- The only lines over 100 characters are the Markdown table rows in `Interfaces.lean`'s docstring. The longest is 170 characters and existed before this round. My new row is 115 characters, the same as the table's header rows.
- Compile times were about the same as before:
  - `SupNorm`: 42 s. Round 2 had 70 s for `SupNorm` plus 38 s for `SupNormScale`.
  - `Posterior`: 47 s, `Product`: 49 s.
  - `Main`: 44 s, `Final`: 38 s.

## 2. Changes, and how each matches the old step

**Frozen items are unchanged:**
- `prodPosterior` and `supFarSet`: same names, arguments and bodies.
- `joint_posterior_form` and `joint_posterior_proper`: same statements.
- `measurable_randJointPosterior` and `randJointPosterior_eq_cond`: same names and statements.

**`sup_norm`:** `sup_norm (hσ : 0 < σ) k hk κ κ' B₁ L fl fu Vb hκ hκκ' hB₁ hL hfl` has the same type as before with `SupNormAt σ` unfolded. The binders are now in the signature, and the statement is the old body of `SupNormAt`. `Main.lean` applies it unchanged and still uses `choose`, and `Main` builds.

### Lead's idea 1: `sup_norm_unit` and `sup_norm` merged into one theorem (`SupNorm.lean`)

The new `sup_norm` keeps both steps of the paper, each marked by a comment.

**Step 1: Lemma `pf:lem:sup` at `σ₀ = 1`.**
- Mass outside `K_n`: `RandLam.outKn_posterior_bound`. It is now called with the rescaled constants `(σκ, σκ', B₁, L/σ, σf̲, σf̄, V̄/σ)`, the same constants the old `sup_norm` passed to `sup_norm_unit`. The side conditions are the same `positivity`/`gcongr` goals as before.
- Interpolation: `interp` and the inclusion `hsub`, `{‖θ − t‖_∞ > s_n} ⊆ {θ − t ∉ K_n}`.
  - The proof is the old `hsub`, word for word.
  - The only change is that it holds for every target `t` and at `σκ`, because it is used for the rescaled target `σ⁻¹ • θs`.
- `s_unit = supRad C_I k (σκ)`, `η = etaSeq k (σf̲)` and `c` (the `c` of `outKn_posterior_bound`) are exactly what the old `sup_norm` received from `sup_norm_unit` at those constants.

**Step 2: the rescaled problem (eq. `pf:eq:sup-l`).**
- The rescaled prior and data satisfy the hypotheses: `PriorConditions.scale` and `DataHyp.scale`.
- `htail`: `‖θ − θs‖_∞ > σs` holds if and only if `‖θ/σ − θs/σ‖_∞ > s`.
- Pull-back along `θ ↦ θ/σ`: `measurableEmbedding_const_smul₀`, `pi_scaleData` and `randPosterior_map_inv_smul`, as before.
- The sequences are `s_n = σ · supRad …` and `η`, and the constant is `c`.
- `htail` now takes `s` as an argument. It is the same `simp` proof.

**Gone:** only the restatement between the two steps (the `SupNormAt 1` interface).

**Moved:**
- The `massRate` rewrite (`Asym.massRate_eq_inv`) moved from `sup_norm_unit` into the `P(Ωᶜ)` bullet of `sup_norm`.
- The final bound is still `measure_mono hsub` followed by the `outKn` bound.

**`SupNormAt` deleted from `Interfaces.lean`:**
- Its docstring now opens the docstring of `sup_norm`.
- Both module docstrings (Lemma `pf:lem:sup` at `σ₀ = 1`, and the reduction of A.3) are merged into the module docstring of `SupNorm.lean`, as "Step 1" and "Step 2".
- In `Interfaces.lean`'s table, the two rows `sup_norm_unit` / `sup_norm` became one row, `sup_norm` in `RandLamJoint/SupNorm.lean`.

**Imports of `SupNorm.lean`:**
- Added `RandLam.Reduction`, which brings in `RandLam.Mixture` and `Scale.Data`.
- Dropped the explicit `RandLam.Mixture`.

### Lead's idea 5: header of `Interfaces.lean`

- The file now holds only `prodPosterior` and `supFarSet`.
- `open MeasureTheory ProbabilityTheory Finset Filter Topology`, `open scoped ENNReal` and `open BQTF BQTF.RandLam` became one line, `open MeasureTheory RandLam`, inside the namespace. `BQTF` is already open through `namespace BQTF.RandLamJoint`.
- `Filter` and `Topology` are now opened in `SupNorm.lean`, which uses `Tendsto` and `𝓝`.

### `Posterior.lean`

- **`lintegral_fin_pi_prod`:** `ih (μ := fun j => μ j.succ) fun j => hf j.succ` became `ih fun j => hf j.succ`, with `μ` found by `rw`. The proof is the same induction step.
- **`joint_posterior_form`, `hswap`:** the per-coordinate measurability is now `(measurable_randWeight_theta_lam _ _ k n y).comp measurable_prodMk_right`, the existing RandLam lemma. Before it was `(measurable_randWeight …).comp (f := …) (by fun_prop)`. The Tonelli swap is unchanged.
- **`joint_posterior_proper`, `hpos`:** the box is unchanged (the closed unit boxes `[j, j+1]ⁿ`, volume 1, inside `𝒞`).
  - Membership in `𝒞` is now one term, `hle.eq_or_lt.elim (· ▸ le_rfl) fun hlt => …`. Before, it was `rcases` with two bullets.
  - The two cases are the same: `j₁ = j₂`, and `j₁ < j₂`, where `θ_{j₁} ≤ j₁ + 1 ≤ j₂ ≤ θ_{j₂}`.

### `Product.lean`, `randJointPosterior_eq_cond`

- **`hP` and its instance line:** `have hP (j) := posterior_proper …` and `have := fun j => (hP j).2.2` became one `choose h0 htop _ using fun j => posterior_proper …`.
  - It is the same fact: each `Z_j ∈ (0, ∞)`, and each `Π_j(· ∣ y)` is a probability measure.
  - The `_` hypothesis is still the local instance that `Measure.pi_eq` needs.
- **The cancellation of `∏_j Z_j⁻¹`:** `div_eq_mul_inv, mul_comm` became `ENNReal.div_eq_inv_mul`. It is the same `ENNReal.mul_div_mul_left` cancellation with the same two side goals.

## 3. Tried, did not work, or not worth it

- **Removing `have hn : 0 < n` in `sup_norm`** (writing `(by omega)` at its two uses) pushed the `Real.mul_rpow` line to 107 characters. I reverted it before compiling.
- **`lintegral_fin_pi_prod`:**
  - This Mathlib has no `lintegral` version of `integral_fin_nat_prod_eq_prod`. I checked `MeasureTheory/Integral/Pi.lean` and searched `MeasureTheory`, `Probability` and `Analysis`.
  - The Bochner proof uses the same `measurePreserving_piFinSuccAbove` and `integral_prod_mul` steps, so I found no shorter lemma for the induction step.
- **Lead's idea 4, cancelling `∏_j Z_j⁻¹`:**
  - Letting `simp` do it fails: neonD found in round 2 that `simp` doesn't discharge `∏ j, Z_j⁻¹ ≠ 0` on `ℝ≥0∞`, and `positivity` cannot know `Z_j ≠ ∞`.
  - So only the `div_eq_inv_mul` rewrite was saved.
- **Lead's idea 2, the second measurability in `hswap`** (the uncurried product):
  - `Measurable.aemeasurable <| …` in one `refine` saves no line.
  - `measurable_randWeight_theta_lam` saves no characters there.
  - neonD found that `fun_prop` with a `∀ j` hypothesis fails.
  - So I left it.
- **Shortening the three-line `refine ⟨σ * supRad …, etaSeq …, N, …⟩` in `sup_norm` to two lines:**
  - The second line would be 101 characters.
  - Leaving `s` or `η` as `_` would need the `simpa` tactic block to assign a metavariable. That is fragile, so I didn't try it.

## 4. Not done: different route

None.

## 5. Final build and grep

`bash …/T2/tools/lean_check.sh opusE build BQTF.RandLamJoint.Final` (full log: `~/lean-build/w21/T2/opusE/final_build.log`):

```
✔ [9007/9009] Built BQTF.RandLamJoint.Constraint (44s)
✔ [9008/9009] Built BQTF.RandLamJoint.Main (44s)
✔ [9009/9009] Built BQTF.RandLamJoint.Final (38s)
Build completed successfully (9009 jobs).
```

- An earlier check in the same folder built `Interfaces` (31 s), `Posterior` (40 s), `SupNorm` (42 s) and `Product` (37 s), all green and without warnings. The second check rebuilt `Posterior` (47 s) and `Product` (49 s).
- No warning comes from a `RandLamJoint` file. The only warnings are the old unused-variable ones in the frozen `BQTF/Shift/PrekopaLaplace.lean` and `BQTF/Joint/SupNorm.lean`.

The forbidden-token grep finds nothing:

```
$ grep -nE "\b(sorry|admit|axiom|native_decide|unsafe|implemented_by|set_option)\b|<;>" \
    BQTF/RandLamJoint/{Interfaces,SupNorm,Posterior,Product}.lean
(no output; exit 1)
```

The `.good` copies are removed.
