# W21 / T2 worker report: `neonA` (`SupNorm.lean` and `SupNormScale.lean`)

Edited only in `~/lean-build/w21/T2/neonA/lean/BQTF/RandLamJoint/` (`SupNorm.lean` and `SupNormScale.lean`). No repo `lean/` files were edited and nothing was committed.

## 1. Before and after (`leancount.py`)

### Before

| File | Raw lines | Code lines | Code chars | Longest line |
|---|---:|---:|---:|---:|
| `SupNorm.lean` | 331 | 291 | 10063 | 105 |
| `SupNormScale.lean` | 73 | 45 | 1466 | 97 |
| **Total** | **404** | **336** | **11529** | |

### After

| File | Raw lines | Code lines | Code chars | Longest line |
|---|---:|---:|---:|---:|
| `SupNorm.lean` | 218 | 179 | 5978 | 105 |
| `SupNormScale.lean` | 57 | 29 | 1031 | 97 |
| **Total** | **275** | **208** | **7009** | |

### Delta and breakdown

- **`SupNorm.lean`:** `-112` code lines (`-38.5%`), `-4085` code chars (`-40.6%`).
- **Four untouched copies from `RandLam/Main.lean`** (`rj_measurableSet_Aout`, `rj_ae_ge_ell`, `rj_denomBound_le_window`, `rj_local_ratio_bound`, lines 40–159 of `SupNorm.lean`, byte-for-byte identical to the originals): **115 code lines**, **3539 code chars** (120 raw lines; the single 105-char line is inside untouched `rj_local_ratio_bound`).
- **Editable part of `SupNorm.lean`** (excluding the four untouched copies): `176 → 64` code lines (`-112`, `-63.6%`), `6524 → 2439` code chars (`-4085`, `-62.6%`); longest edited line is 99 chars.
- **`SupNormScale.lean`:** `-16` code lines (`-35.6%`), `-435` code chars (`-29.7%`); longest line is 97 chars.
- **Combined total:** `-128` code lines (`-38.1%`), `-4520` code chars (`-39.2%`).

## 2. Changes (and correspondence to the original proof)

### `BQTF/RandLamJoint/SupNorm.lean`

- **Imports & `open`s:** dropped redundant `import BQTF.Asym.LocalRates` (transitively imported by `BQTF.Joint.SupNorm`) and unused `ProbabilityTheory`, `ENNReal`, `Topology` opens; kept the exact same `RandLam` imports and frozen names.
- **Four copied `RandLam/Main.lean` lemmas (`rj_measurableSet_Aout`, `rj_ae_ge_ell`, `rj_denomBound_le_window`, `rj_local_ratio_bound`):** kept together verbatim at the top of the file under a single comment noting COORDINATION.md C1.
- **`rj_Tn_lamSeq_eq` (deleted, 8 lines):** replaced by the existing public lemma `BQTF.Asym.Tn_eq` (from `BQTF/Asym/LocalRates.lean`) to obtain `0 ≤ Tn (k + 1) n (lamSeq κ k n)`.
- **`rj_supFarSet_subset` (56 lines → 12-line `hsub` inside `sup_norm_unit`):** same `interp` + monotonicity of `rpow` + `mul_rpow` argument (`{‖θ − θ*‖_∞ > s_n} ⊆ {θ − θ* ∉ K_n}`), using the existing public lemmas `empNorm_nonneg`, `TVr_nonneg` (`BQTF/Asym/LocalGeometry.lean`), `Asym.Tn_eq`, `Real.mul_rpow`, `Real.rpow_natCast`, `Real.rpow_mul`, `push_cast`, and a single `gcongr` call instead of hand-written `rpow_le_rpow` / `mul_le_mul` chains.
- **`sup_norm_unit_interface` → `sup_norm_unit : SupNormAt 1`:** restated to the new frozen export name and `SupNormAt 1` signature (same constants `C_Ω + 64 / fl ^ 2`, `supRad CI k κ`, `etaSeq k fl`, same threshold `max n₁ (max (max nD nL) (max nRad nLog))`, same event `ΩE ∩ ΩG`).
- **Threshold unpacking & dead `have`s in `sup_norm_unit`:** removed the 6 `le_max_…` lines via `(by omega)`, removed dead `have (i : Fin n) : IsProbabilityMeasure (μ i)`, and inlined one-use `let`/`have` bindings (`Gn`, `P`, `x`, `hGpos`, `hGwin`, `hGsupp`, `hGae`).
- **Probability bound `P((ΩE ∩ ΩG)ᶜ) ≤ (C_Ω + 64 / fl²) n^{-1/(2k+2)}`:** used `hρ` and `hε` directly from `hrad`, combined `hΩE_prob` and `hΩG_prob` with `measure_union_le`, `ENNReal.ofReal_add`, `add_mul`, `div_eq_mul_inv`, `div_div`, and `gcongr` on `Asym.mul_epsSq_le_mul_rhoSq` (exact same bound and algebraic step).
- **Posterior bound on `ΩE ∩ ΩG`:** replaced `hD0`, `hDtop`, `div_eq_mul_inv`, `inv_mul_cancel_left`, and the explicit 7-line `let Lbound` copy with `ENNReal.div_le_of_le_mul'` applied to the chain `lintegral_mono_ae` (using `(rj_ae_ge_ell …).mono (hΩG_bound y hy.2)`) → `lintegral_const`/`measure_univ`/`mul_one` → `rj_local_ratio_bound` → `mul_le_mul'` with `rj_denomBound_le_window` and `hΩE_bound` (same `ΩE ∩ ΩG` ratio argument, no `denomBound ≠ 0, ≠ ∞` boilerplate needed).

### `BQTF/RandLamJoint/SupNormScale.lean`

- **Imports & `open`s:** imported `BQTF.RandLamJoint.SupNorm` directly (dropping redundant `Interfaces` import) and dropped unused `ProbabilityTheory`, `Filter`, `Topology`, `ENNReal` opens.
- **`sup_norm_of_unit` → `sup_norm {σ : ℝ} (hσ : 0 < σ) : SupNormAt σ`:** restated to the frozen export name and signature, calling `sup_norm_unit` directly with `(by positivity)` / `(by gcongr)` for the rescaled positivity/order side conditions.
- **Scaling map & tail preimage:** replaced the `Homeomorph.smul … toMeasurableEquiv` construction with `measurableEmbedding_const_smul₀ (α := Fin n → ℝ) (inv_ne_zero hσ.ne')` so `he.map_apply` matches `(σ⁻¹ • ·)` directly in `pi_scaleData` and `randPosterior_map_inv_smul`; shortened `htail` using `simp` with `lt_inv_mul_iff₀ hσ` (same rescaling argument `s_σ n = σ * s_unit n`, same `Ω = (σ⁻¹ • ·)⁻¹' Ω'`).

## 3. What was tried and did not work

- **`MeasurableEquiv.smul₀` in `SupNormScale.lean`:** compiled `htail`, but `rw […, pi_scaleData …]` and `rw […, randPosterior_map_inv_smul …]` failed to match `Measure.map ⇑e` against `Measure.map (σ⁻¹ • ·)` without an extra coercion rewrite. Switching to `measurableEmbedding_const_smul₀` avoided the coercion altogether and made both rewrites direct.
- **`(by simp)` in place of `(by rw [lintegral_const, measure_univ, mul_one])` in `SupNorm.lean`:** `simp` pushed `ENNReal.ofReal` inside the product with `(k + 1).factorial`, breaking the syntactic match with the LHS of `rj_local_ratio_bound` and leaving an unsolved metavariable in `trans_eq`. Keeping `rw [lintegral_const, measure_univ, mul_one]` fixed it immediately.

## 4. Not done: different route

None. (The remaining duplicate of `RandLam/Main.lean`'s four private lemmas — 115 code lines — is left untouched for the lead to delete once T1 exports them per COORDINATION.md C1.)

## 5. Final build tail and forbidden-token grep

### Build (`lake build BQTF.RandLamJoint.SupNormScale` in `~/lean-build/w21/T2/neonA/lean`)

```text
✔ [8989/8990] Built BQTF.RandLamJoint.SupNorm (70s)
✔ [8990/8990] Built BQTF.RandLamJoint.SupNormScale (38s)
Build completed successfully (8990 jobs).
```

### Forbidden-token grep

Command:
```powershell
Select-String -Path C:\Users\felip\lean-build\w21\T2\neonA\lean\BQTF\RandLamJoint\SupNorm.lean, C:\Users\felip\lean-build\w21\T2\neonA\lean\BQTF\RandLamJoint\SupNormScale.lean -Pattern "\b(sorry|admit|axiom|native_decide|unsafe|implemented_by|set_option)\b"
```
Output: empty (0 matches).
