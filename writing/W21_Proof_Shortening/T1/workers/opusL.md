# W21 / T1 Lean worker report: `opusL` (round two)

Build folder: `~/lean-build/w21/T1/r2local/lean`. Owned files: `BQTF/RandLam/Localization.lean` and `BQTF/RandLam/GammaPrior.lean`. I started from the round-one versions by `neonB` (`workers/neonB.md`).

**Same assumptions, same proof.** No public declaration changed (`localization_interface`, `trunc_gamma` and `rand_main_gamma_of` keep their exact statements). No private lemma statement changed either. Every edit writes the same step of the existing argument more compactly. There are no route changes.

## 1. Before and after (`leancount.py`; before = round-one files)

| File | Code lines | Code chars | Longest line | Check time, before → after |
|---|---|---|---|---|
| `Localization.lean` | 297 → **283** (−14, −4.7 %) | 10120 → 9791 (−3.3 %) | 100 → 100 | 2m10s → 1m57s |
| `GammaPrior.lean` | 111 → **109** (−2, −1.8 %) | 4482 → 4436 (−1.0 %) | 99 → 99 | 1m10s → 0m58s |
| **Total** | 408 → **392** (−16, −3.9 %) | 14602 → 14227 (−2.6 %) | | |

I took the times with `lake env lean`, running the round-one copies and my files one after another under the same load, so the two columns are comparable. Neither file got slower. In `lake build`, GammaPrior took 49 s and Localization 85 s.

## 2. What changed

**`Localization.lean`**
- `rl_local_gamma_tail`, the moment step `(1−b)^{−(n−r)} ≤ e^{(23/32)n}`: the 6-line `calc` (`exp_nat_mul`, then monotonicity in the exponent) is now one `pow_le_pow_left₀ … |>.trans (pow_le_pow_right₀ (one_le_exp …) (Nat.sub_le n r))`. The `exp_nat_mul` rewrite moves into the final step. The chain of inequalities is the same, in a different order.
- `localization_interface`, mass of `A₁`: `κ₁` is now written as `(2√n ρ/α)⁻¹`, which is the same number as `α/(2√n ρ)`. That makes the 3-line `hk : κ₁⁻¹ = …` a plain `inv_inv` in the closing `rw`.
- `localization_interface`, mass of `A₂`: the `Vr r * (ofReal(r! R^r) * ofReal(e^{−n/4}))` step now targets the final form directly, using `rw [ENNReal.ofReal_mul …]` before `gcongr`. That removes the 2-line intermediate right-hand side and the closing `_ = _` step.
- `localization_interface`, mass of `A₂`: `hHm` (the measurability of the indicator integrand) is now `Measurable.indicator (by fun_prop) hSm`, one line instead of three.
- `localization_interface`, the final sum: the `calc` that adds the bounds for `A₁` and `A₂` is now one `refine (… lintegral_mono_set hSub … lintegral_union_le …).trans ((add_le_add h₁ h₂).trans_eq ?_)`.
- `rl_local_ray_bound`, in `hb`: the `simpa only [Real.norm_eq_abs]` is dropped, because `‖x‖ = |x|` holds by definition on ℝ.

**`GammaPrior.lean`**
- `trunc_gamma`: the cast fact `0 < (n : ℝ)`, which was proved three times, is now one local `hn₀ n hn`. `hprob` uses it through `mul_pos`. The second prior-condition branch (zero mass below `ℓ_n`) shrinks from 4 lines to 2, with `hell` inlined.

## 3. What did not work

- I tried to replace the `by_cases hv : v ∈ S` pointwise bound in the mass of `A₂` with `Set.indicator_mul_right` and `Set.indicator_le_indicator`, which would save 2 lines. `simp only [← Set.indicator_mul_right]` never fires there, with or without `(i := v)`. `rw [← Set.indicator_mul_right (i := v)]` works in a standalone test but finds no occurrence in the real goal, even after `simp only [H, f]`. I reverted to the `by_cases` form.
- I considered restating `rl_local_ray_bound` in the "two cases" form that its two uses need, giving `1 < ‖δ‖/ρ ∧ α‖δ‖/ρ ≤ L̂` on `A₁` and `1 < TV/T ∧ −α TV/T ≤ L̂` on `A₂`. The longer statement and proof ending cost about as many lines as the uses save, so I didn't make the change.
- Folding `hb` into `norm_integral_le_of_norm_le_const` (inside `hbd`) is unlikely to elaborate, because `|·|` would have to unify against `‖?f x‖` with an unknown norm instance. I didn't attempt it; it would save at most 1 line.

## 4. The two review questions

**Does the long `localization_interface` proof repeat a sub-argument that a helper should state once?** I don't think so. The mass-of-`A₁` and mass-of-`A₂` blocks share only short glue:
- `unfold Nmass` and `rw [← lintegral_indicator …]`;
- `lintegral_mono (Set.indicator_le …)`;
- one call each to `hRay` and `rl_norm_NT_le_empNorm`.

Each piece is 1 to 3 lines. A local helper of the form "`B ⊆ A` measurable, pointwise bound ⇒ `Nmass B ≤ ∫ g`" would need about 5 lines of statement to save about 4 lines of uses. The two real computations are different: the `nu_lintegral_exp_NT` Laplace bound on `A₁`, and `vol_formula` plus the Gamma tail on `A₂`. Round one already removed the repeated `hRay`, which is now one local `have`. So I added no helper.

**Rule compliance of round one's `rl_lossHat_abs_le` / `rl_lossExp_abs_le` / `rl_local_sup_bdd` replacement: it is the same step.** The step in question is "on `Ω_G`, `|L̂(v) − L(v)| ≤ sup_{K_n}|L̂ − L| = G_{K_n} ≤ α` because `v = δ/t ∈ K_n`". This is the paper's `L̂(δ̂) ≥ L(δ̂) − G_{K_n}` (appendix_theory.tex, "Rays", line 456).

In Lean, `le_csSup` needs a side condition: `BddAbove` of the image of `K_n`, since `sSup` on ℝ is a junk value for unbounded sets. The paper doesn't mention it. Both versions prove this side condition in the same way: `|L̂(w) − L(w)| ≤ |L̂(w)| + |L(w)| ≤ 2‖w‖₁`, using the same pointwise check-loss bound `ell_props … .2.2.1` and `norm_integral_le_of_norm_le_const`. The only difference is how `‖w‖₁` is bounded on `K_n`:
- **original:** `‖w‖₁` is continuous and `K_n` is compact (`isCompact_Kset`), so it has some bound `B`;
- **round one:** part (a) of the same lemma (`hlocal`, `|w_i| ≤ s₀`) gives `‖w‖₁ ≤ n s₀`.

The supremum over `K_n`, the event `Ω_G`, the bound `α` and the chain of steps in the paper are all unchanged. Only the bookkeeping that justifies the finiteness side condition differs, and it uses a fact the lemma has already proved. No hypothesis changed. I classify it as "same step, written more directly", not a route change. The lead may want one line in PAPER_DIFF/RESULT saying so. The paper text is unaffected.

## 5. Cross-file ideas and paper notes

- None new beyond neonB's list. Making the base `local_ray_bound`, `local_gamma_tail` and `norm_NT_le_empNorm` public in `BQTF/Localization.lean` would remove most of the copied `rl_` code. That is a rule-L1 decision for the lead or HQ.
- Paper: no new shortcut. The moment step in `rl_local_gamma_tail` matches the paper's one-line `(1−b)^{−m} ≤ e^{…}` already.

## 6. Gates

`lake build BQTF.RandLam.Final` (tail):
```
✔ [8985/8989] Built BQTF.RandLam.GammaPrior (49s)
✔ [8986/8989] Built BQTF.RandLam.Main (77s)
✔ [8987/8989] Built BQTF.RandLam.Shells (84s)
✔ [8988/8989] Built BQTF.RandLam.Localization (85s)
✔ [8989/8989] Built BQTF.RandLam.Final (27s)
Build completed successfully (8989 jobs).
```
The only warnings in the build are the existing unused-variable warnings in `BQTF/Shift/PrekopaLaplace.lean`. My two files produce no warnings.

`lake build BQTF.RandLam.Localization` followed by `lake env lean BQTF/RandLamJoint/SupNorm.lean`: **EXIT=0**, no output, 43.6 s.

Forbidden-token grep (`sorry|admit|axiom|native_decide|unsafe|implemented_by|set_option`) on both files: **0 matches**. No line is over 100 characters.

I did not edit the repository's `lean/`, made no commit and no push, and started no sub-agents. The `.good` backup files are removed.
