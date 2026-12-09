# W21 / T1 Lean worker report: `neonL4` (round four)

Build folder: `~/lean-build/w21/T1/r4local/lean` (built copy at commit `f7cf8a4d`).
Owned files: `BQTF/RandLam/Localization.lean` (main task) and `BQTF/RandLam/GammaPrior.lean` (final ordinary pass).

**Same assumptions, same proof.** Public declarations `localization_interface`, `trunc_gamma`, and `rand_main_gamma_of` keep their exact names and statements. No file outside these two was edited in the build folder, and the repository's `lean/` was not edited. Every step preserves the same mathematical argument and chain of steps (no route changes).

## 1. Before and after (`leancount.py` and check times)

"Before" is the round-two tree at commit `f7cf8a4d` (`opusL`); W21 baseline (`d8e7adc8`) is noted in parentheses for reference.

| File | Raw lines | Code lines | Code chars | Longest line | `lake env lean` time (before → after) |
|---|---|---|---|---|---|
| `Localization.lean` | 309 → **101** | 283 → **78** (−205, −72.4%; vs baseline 450: −82.7%) | 9791 → **3001** (−6790, −69.3%) | 100 → **98** | 1m55.7s → **1m3.6s** (`lake build`: 37s) |
| `GammaPrior.lean` | 121 → **105** | 109 → **94** (−15, −13.8%; vs baseline 170: −44.7%) | 4436 → **4092** (−344, −7.8%) | 99 → **99** | 1m36.1s → **1m7.6s** (`lake build`: 33s) |
| **Total** | **430 → 206** | **392 → 172** (−220, −56.1%; vs baseline 620: −72.3%) | **14227 → 7093** (−7134, −50.1%) | | |

Both files got substantially faster to check and build (`Localization.lean` dropped from 1m55.7s to 1m3.6s and 85s → 37s in `lake build`; `GammaPrior.lean` dropped from 1m36.1s to 1m7.6s and 49s → 33s in `lake build`).

## 2. Base lemmas used and copies kept

### Base lemmas now used in `BQTF/RandLam/Localization.lean`
- **Public (already used):** `BQTF.localization` from `BQTF/Localization.lean` (gives part (a) `hlocal` and the event probability bound `hprob`).
- **Private (opened via `open private local_ray_bound local_mass_emp local_mass_tv from BQTF.Localization` inside `namespace BQTF.RandLam` after `open BQTF`):**
  - `local_ray_bound` — replaces `rl_local_ray_bound` (and transitively replaces baseline copies `rl_lossHat_abs_le`, `rl_lossExp_abs_le`, `rl_local_sup_bdd`).
  - `local_mass_emp` — replaces the inlined `A₁` mass computation (baseline `rl_local_mass_emp`, and transitively `rl_norm_NT_le_empNorm`), since `local_mass_emp` already quantifies over an arbitrary `lam > 0`.
  - `local_mass_tv` — replaces the inlined `A₂` mass computation (baseline `rl_local_mass_tv`, and transitively `rl_local_gamma_tail` and `rl_norm_NT_le_empNorm`), since `local_mass_tv` already quantifies over an arbitrary `lam > 0`.

### Base lemmas checked and not called directly
- `local_event_probability`: already invoked inside public `BQTF.localization`, which hands `localization_interface` the exact probability bound `hprob`; calling `local_event_probability` separately would duplicate the width/asymptotic setup already done by `localization`.
- `local_posterior_bound`: cannot be reused because it specializes to the fixed penalty `lam = lamSeq c k n` and bounds the normalized `posterior` on `Ω_G ∩ Ω_E` by dividing by `denomBound`, whereas `localization_interface` must bound the unnormalized mass `Nmass` uniformly for every `lam ≥ ell κ k n` on `Ω_G` alone.

### Copies kept
- **None.** All eight baseline `rl_` copies (`rl_lossHat_abs_le`, `rl_lossExp_abs_le`, `rl_local_sup_bdd`, `rl_local_ray_bound`, `rl_local_gamma_tail`, `rl_norm_NT_le_empNorm`, `rl_local_mass_emp`, `rl_local_mass_tv`) are now completely gone from `BQTF/RandLam/Localization.lean`. Only the random-penalty glue in `A₂` (`TVr r n θ / T = ℓ_n ‖u θ‖₁ / (4n) ≤ λ ‖u θ‖₁ / (4n)` for `λ ≥ ℓ_n`) and the measurable hull of `Ω_G` remain.
- `BQTF/RandLam/GammaPrior.lean` had no base copies (the truncated Gamma prior is new to `RandLam/`).

## 3. What changed

### `BQTF/RandLam/Localization.lean` (283 → 78 code lines)
- Deleted `rl_local_ray_bound`, `rl_local_gamma_tail`, and `rl_norm_NT_le_empNorm`, and opened `local_ray_bound`, `local_mass_emp`, and `local_mass_tv` from `BQTF.Localization` via `open private`; updated the module docstring accordingly.
- `localization_interface`: replaced the inlined `A₁` and `A₂` integral bounds with direct calls to `local_mass_emp (τ := τ)` and `local_mass_tv (τ := τ)`, adapting the `local_ray_bound` call to pass explicit `(θ - θs)`.
- Ordinary pass on `localization_interface`: dropped unused `open scoped ENNReal Topology`, opened `Filter` to fit `eventually_atTop.mp` on one line, dropped `let lam₀` in favor of `ell κ k n` (letting `gcongr` close `hlamge` directly), dropped `hn'` and shortened `hT` (`div_pos`) and `hα` (`mul_pos`), dropped explicit `Measurable` / `MeasurableSet` type annotations on `hA`, `hE_m`, `hT_m`, compressed `h₁` into a `let`-destructuring term using `htt.trans_eq (max_eq_left (hθ.2 : _ ≤ _))`, tightened `hTruth` and the `h1` gate bound in `h₂`, and inlined `hSub` directly into `lintegral_mono_set`.

### `BQTF/RandLam/GammaPrior.lean` (109 → 94 code lines)
- `gammaMeasure_lamSeq_window_ge` + `trunc_gamma`: inlined the single-use private lemma `gammaMeasure_lamSeq_window_ge` into `trunc_gamma` as `hbase`, reusing `hn₀` directly instead of re-proving `0 < (n : ℝ)`.
- Inside `hbase`: collapsed `hbound` via `(hend κ').trans_le ...`, inlined `hint` and `hnn` directly into `ofReal_integral_eq_lintegral_ofReal (f := fun x => C * x ^ (a - 1))`, replaced `refine lintegral_mono_ae ?_` + `filter_upwards` with `(ae_restrict_mem measurableSet_Icc).mono`, and replaced the `show ... by ring` rewrite on `C * x ^ (a - 1)` with `mul_right_comm`.
- Inside `trunc_gamma`: replaced `have := hn₀ n hn` + `by positivity` in the `prob` branch with `mul_pos hconst (Real.rpow_pos_of_pos (hn₀ n hn) _)`, and collapsed the `window` branch by inlining `hle` and `hcast` into `refine (ENNReal.ofReal_le_ofReal ?_).trans (hwindow n hn)`.

## 4. What did not work

- `GammaPrior.lean`: inlining `hint` and `hnn` into `ofReal_integral_eq_lintegral_ofReal` without `(f := fun x => C * x ^ (a - 1))` failed `rw` because `continuousOn_const.mul (continuousOn_id.rpow_const ...)` inferred the unreduced function `(fun x => C) * fun x => id x ^ (a - 1)`. Adding `(f := fun x => C * x ^ (a - 1))` fixed it cleanly.
- `Localization.lean`: in `h₁`, `max_eq_left hθ.2 ▸ htt` failed for two reasons: `hθ.2` has set-membership type `θ ∈ {a | ...}` until typed as `(hθ.2 : _ ≤ _)`, and `▸` is syntactic while `htt` uses `Tn (k + 1) n (lamSeq κ k n)` vs `T := Tn r n (ell κ k n)`. Replacing it with `htt.trans_eq (max_eq_left (hθ.2 : _ ≤ _))` uses defeq and compiles cleanly.
- `Localization.lean`: in `h₂`, bare `linarith` could not match `htt` (which mentions `lamSeq κ k n`) with `htq` (which mentions `T := Tn r n (ell κ k n)`) because `linarith` does not unfold `def ell`. Passing `[htt.trans_le htq]` to `linarith` resolved it by defeq in one line.

## 5. Cross-file ideas and paper-proof notes

- **Cross-file Lean (`RandLamJoint/SupNorm.lean`):** With `open private` now established, `BQTF/RandLamJoint/SupNorm.lean` (T2) can similarly drop its four copied private helpers (`rj_measurableSet_Aout`, `rj_ae_ge_ell`, `rj_denomBound_le_window`, `rj_local_ratio_bound`) by opening the corresponding private lemmas from `BQTF.RandLam.Main` (and `Tn_lamSeq_eq` from `BQTF.Joint.SupNorm`).
- **Paper proof (`paper/sections/appendix_theory.tex`, lines 106–642):** No new paper-proof shortcut beyond `neonB.md` and `opusL.md`; `pf:lem:local` is already concise and matches the structure of `local_ray_bound` + `local_mass_emp` + `local_mass_tv`.

## 6. Gate checks

- **Final `lake build BQTF.RandLam.Final` (via `heavy.sh`), tail:**
  ```text
  ✔ [8987/8989] Built BQTF.RandLam.GammaPrior (33s)
  ✔ [8988/8989] Built BQTF.RandLam.Localization (37s)
  ✔ [8989/8989] Built BQTF.RandLam.Final (26s)
  Build completed successfully (8989 jobs).
  ```
  (Zero warnings in `GammaPrior.lean` and `Localization.lean`; the only build warnings are the pre-existing unused-variable warnings in `BQTF/Shift/PrekopaLaplace.lean`.)
- **Downstream check `lake env lean BQTF/RandLamJoint/SupNorm.lean` (via `heavy.sh`):**
  `EXIT=0`, no output/warnings, `51.8s`.
- **Forbidden-token grep** (`sorry|admit|axiom|native_decide|unsafe|implemented_by|set_option` on `BQTF/RandLam/Localization.lean` and `BQTF/RandLam/GammaPrior.lean`): `0 matches`.
- **Cleanliness:** `git status --short lean/` is empty (no repository `lean/` edits), `.good` backup files removed, no commit/push, no sub-agents started.
