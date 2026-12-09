# W21 / T1 Lean Worker Report — `neonA`

Build folder: `C:\Users\felip\lean-build\w21\T1\neonA\lean` (edited only inside this folder; repository `lean/` untouched, nothing committed).

**Same assumptions, same proof confirmation:** No hypothesis or type of any frozen/public declaration (`denominator_interface : DenominatorInterface`) changed, and both files keep the exact same mathematical proof and chain of steps; `prior_mass_window` (used only by `Denominator.lean`) changed only in algebraic grouping `Cpr * n * epsSq` → `Cpr * (n * epsSq)` (same assumptions and identical mathematical statement).

## 1. Before and after (`leancount.py` and check times)

| File | Raw (before → after) | Code lines (before → after) | Code chars (before → after) | Max line (before → after) | `lake env lean` time (before → after) |
|---|---|---|---|---|---|
| `PriorWindow.lean` | 199 → 128 (-71) | 173 → 105 (-68, -39.3%) | 5856 → 3684 (-2172, -37.1%) | 97 → 97 | 619.85 s* → 115.36 s |
| `Denominator.lean` | 551 → 375 (-176) | 509 → 333 (-176, -34.6%) | 18208 → 13781 (-4427, -24.3%) | 107 → 98 | 120.91 s → 120.32 s |
| **Total** | **750 → 503 (-247)** | **682 → 438 (-244, -35.8%)** | **24064 → 17465 (-6599, -27.4%)** | **≤ 98** | |

\* Baseline `PriorWindow.lean` ran cold-cache under heavy shared load (6+ concurrent Lean processes); the rebuilt `BQTF.RandLam.PriorWindow` took 77 s in `lake build` and `BQTF.RandLam.Denominator` took 58 s.

## 2. What changed

### `BQTF/RandLam/PriorWindow.lean`
- `rl_smallBall_rate_bound` + `prior_mass_window`: folded the single-file `rl_smallBall_rate_bound` into a local `hsb_rate (d : ℝ) (hd : 0 < d)` inside `prior_mass_window` (eliminating 9 repeated parameters and 5 repeated setup `have`s), folded `BA_priorMatrix` into it, and replaced the manual ratio/power/monotonicity chain with `gcongr`, `field_simp`, and `eps_smoothingPower`.
- `rl_neg_log_toReal_le`: deleted and inlined directly into `hφ` using `Qlam_isProbabilityMeasure` + `measure_ne_top` (no `p = ∞` branch needed).
- `prior_mass_window`: let `omega` discharge `max` inequalities directly (removing `hn₁`, `hnW`, `hnK`, `hm`), used `Real.exp_lt_one_iff` for `hD`, shortened `hδs`/`hδ`/`hK`/`hshift_cost` with `gcongr` and `nlinarith`, replaced the final 16-line `calc` with `quad_shift` + `Real.exp_add` + `ENNReal.ofReal_mul` + `gcongr`, and grouped `Cpr * (n * epsSq (k + 1) n)` so it matches `Cpr * x` definitionally in `Denominator.lean`.

### `BQTF/RandLam/Denominator.lean`
- Imports: added `import BQTF.RandLam.Basic` (already built; adds no new Mathlib imports) to reuse `nu_eq_smul_withDensity`, `nu_of_nonpos`, and `measurable_priorDens_pair`.
- `rl_Smul_sub_evidence`: deleted; replaced with public `BQTF.Smul_sub` from `BQTF/Coord.lean`.
- `rl_l2norm_Asb_evidence`: deleted; inlined in `rl_evidence_set_data` using public `BQTF.l2norm_smul_real` (`BQTF/Shift/SliceBounds.lean`).
- `rl_empNorm_sub_evidence` → `rl_empNorm_sub`: tightened the helper to 4 lines.
- `rl_evidence_set_data`: quantified `∀ lam, 0 < lam → nu r n lam S = ...` so `denominator_interface` calls it once instead of twice; changed the radius bound form to `5 / 4 * (n * epsSq r n)` matching `5 / 4 * x`; replaced manual continuity of `Smul` and `Asb` with `SmulLinear` (`BQTF/Coord.lean`) + `continuous_of_finiteDimensional`; shortened the `vol_formula` and Pythagoras chains.
- `rl_abs_sub_le_sqrt` & `rl_measurable_lossHat_pair`: factored out two repeated sub-arguments shared by `rl_evidence_average_bounds`, `rl_jensen`, and `denominator_interface` (`|θ i - θs i| ≤ √B` via `Real.sqrt_sq_eq_abs` + `Real.sqrt_le_sqrt` without needing `0 ≤ B`; and 1-line joint measurability of `lossHat` via `measurable_ell_pair` + `fun_prop`).
- `rl_evidence_average_bounds`: dropped unused `hB : 0 ≤ B`; replaced hand-written measurability/integrability/dominance chains (`hgc`, `hdmeas`, `hbound`, `hdi`, `hgi`, `hprod`, `hfa`, `hsqI`, `hi`, mean/variance `calc`s) using `fun_prop`, `hball` directly for `hsqI`, `even_two.convexOn_pow`, and `gcongr`.
- `rl_jensen`: accepted `[IsProbabilityMeasure ((ρ S)⁻¹ • ρ.restrict S)]` and `hFm` (already proved in `denominator_interface`) to avoid duplicate proofs, used `rl_abs_sub_le_sqrt`, and compacted the dominance/Jensen steps.
- `rl_measurable_nuKernel` → `rl_measurable_nu`: replaced the 44-line custom pushforward/Fubini measurability proof of `if 0 < lam then nu r n lam else 0` with a 13-line proof of `Measurable (nu r n)` directly via `nu_eq_smul_withDensity`, `nu_of_nonpos`, and `measurable_priorDens_pair` from `BQTF.RandLam.Basic`.
- `denominator_interface`: dropped `Kn` and `hKS` (since `nu r n` is directly measurable and `0` for `λ ≤ 0`), inlined single-use `hKlow`/`hKup`/`hbind`, reused `hFm` for both `he` and `rl_jensen`, and compacted the `G W = 0`, Chebyshev, and final `calc` blocks using `gcongr`.

## 3. What did not work

- `fun_prop` for `AEStronglyMeasurable` on `|θ i - θs i|` and `(θ i - θs i) ^ 2` failed (`fun_prop` lacks `abs`/`pow` rules for `AEStronglyMeasurable`); using `.abs.aestronglyMeasurable` / `.pow_const _.aestronglyMeasurable` worked cleanly and fast.
- Calling `(rl_measurable_lossHat_pair τ θs).comp measurable_prodMk_left` with a top-down expected type `Measurable F` (where `F` is a `let`) timed out at `whnf` (200k heartbeats) because Lean unfolded `lossHat` while unifying against `Function.comp`. Passing `(x := y)` and using `simpa [Function.comp_def]` eliminated the timeout completely.
- `gcongr` before `rw [mul_assoc Csb, add_mul, one_mul]` in `hsb_rate` split `Csb * (...) ≤ (Csb * (...)) * s` the wrong way; rewriting associativity/distributivity before `gcongr` fixed it.
- In `rl_evidence_set_data`, `Continuous.const_smul` with an inferred scalar `_` failed to unfold `Asb`; supplying the explicit scalar `((n : ℝ) ^ (-(1 / 2 : ℝ)))` worked.

## 4. Cross-file ideas and paper notes

- **Cross-file Lean (`BQTF/RandLam/Basic.lean`):**
  - `measurable_nu : Measurable (nu r n)` (currently `private` in `Denominator.lean`) sits naturally right beside `nu_eq_smul_withDensity` and `nu_of_nonpos` in `Basic.lean`.
  - `ell_abs_le : |BQTF.ell τ t z| ≤ |t|` is duplicated privately as `rl_evidence_ell_abs` in `Denominator.lean` and inside `rl_lossHat_abs_le` in `Localization.lean` (and in `BQTF/Denominator.lean`). Exposing it once in `BQTF/RandLam/Basic.lean` (or `BQTF/CheckLoss.lean` if base edits were allowed) removes the duplication.
  - `rl_measurable_lossHat_pair` and `rl_abs_sub_le_sqrt` could also live in `Basic.lean` if other RandLam/RandLamJoint files need them.
- **Paper (`paper/sections/appendix_theory.tex`, lines 106–642, read-only):**
  - Same-proof tightening: in `pf:lem:jc` (line 334), Popoviciu's inequality applied directly to $\bar\ell_i(Z_i) = \int \ell_i(\delta_i)\,d\bar\nu$ (which takes values in $[-d_i, d_i]$ with $d_i = \int |\delta_i|\,d\bar\nu$) gives $\mathrm{Var}(\bar\ell_i) \le d_i^2 \le \int \delta_i^2\,d\bar\nu$ by Jensen, avoiding the conditional-variance/Cauchy–Schwarz wording (same bound, one line shorter, matches the Lean proof).
  - Larger route-level note (for lead/paper team only, since it changes the route and T2 cites `pf:lem:eo`/`pf:lem:den`): Lean's `PriorWindow.lean` uses `prior_smoothed_window` (Lemma `pf:lem:smooth` directly at $\kappa' n^{r-1/2}$) without defining the variational bias functional $\bb_n^2$ (`pf:lem:bias`) or $e_o^2$. That would be a route change rather than a same-proof shortening, so noting it only for awareness.

## 5. Verification outputs

### Tail of `lake build BQTF.RandLam.Final`
```
✔ [8988/8989] Built BQTF.RandLam.Denominator (58s)
✔ [8989/8989] Built BQTF.RandLam.Final (37s)
Build completed successfully (8989 jobs).
```

### Downstream Theorem 2 check (`lake env lean BQTF/RandLamJoint/SupNorm.lean`)
Exited with code 0, no output (zero errors, zero warnings; 978.3 s wall time under 10 concurrent Lean processes on the shared PC).

### Forbidden-token grep (`PriorWindow.lean`, `Denominator.lean`)
```
Select-String -Path PriorWindow.lean,Denominator.lean -Pattern "\b(sorry|admit|axiom|native_decide|unsafe|implemented_by|set_option)\b"
(no matches)
```
