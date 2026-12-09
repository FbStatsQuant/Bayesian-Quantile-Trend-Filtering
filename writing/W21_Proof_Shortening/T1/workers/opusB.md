# W21 / T1 — worker opusB report: `BQTF/RandLam/Shells.lean`

Build folder: `~/lean-build/w21/T1/opusB/lean`. Only `BQTF/RandLam/Shells.lean` was edited. Nothing was committed or pushed.

## 1. Numbers (`leancount.py`)

| | Raw lines | Code lines | Code chars | Longest line |
|---|---|---|---|---|
| Before | 658 | 633 | 20932 | 103 |
| After  | 566 | **542** (−91, −14.4 %) | **18505** (−2427, −11.6 %) | 103 (pre-existing line, unchanged) |

Check time (`time lake env lean BQTF/RandLam/Shells.lean`). The PC load varied a lot during the run:
- The first baseline took 11m14s under heavy load, so it can't be compared with the later runs.
- Under the same lighter load, the original file took **1m37s** and the new file **1m54s–1m58s**. These single runs are noisy. The new file may be up to about 20 % slower, which is within the "one third" limit.
- In the final `lake build`, the `BQTF.RandLam.Shells` module took 63 s.

## 2. What changed (all `private`; `shell_interface` is unchanged)

- **`shell_size`**:
  - The six-line `le_max_*` chain is now `simp only [ge_iff_le, max_le_iff] at hn` plus `obtain`.
  - `hfloor` is now `Nat.le_floor (by linarith)`.
  - The `1 ≤ J` bullet is now a one-line `exact_mod_cast`.
- **`shell_score_decomp`**: `hres` is now `linear_combination -hp`. It is the same identity, proved in the ring `Fin n → ℝ`.
- **`l2sq_nonneg_shell`**: deleted. Its uses now call the public `BQTF.l2sq_nonneg` (`Asym/LocalGeometry.lean`), which has the identical statement.
- **`measurable_score_vector`**: now a one-term proof with `Measurable.of_eval`.
- **`Qlam_score_bound`**: the final sum identity is now `rw [l2sq, Finset.mul_sum, Finset.sum_div]` plus a termwise `ring`.
- **`shell_score_integral`**:
  - `hpow`: the cast handling is now done by `push_cast; ring_nf`.
  - The Cauchy–Schwarz product bound: the `calc` became one `trans_eq`.
  - The `θ ∉ E` indicator case is now one term.
  - The final step: `hB` is now oriented `B = …` and rewritten directly. This drops the 3-line `change`.
- **`shell_score_sizes`** (largest saving):
  - `intro r p D K x t …` replaces the six `let`s and the four-line `change`.
  - **Duplicate merged:** the computation `H² = c_F² h^p log(2n)`, with its rpow lemma `he`, was proved twice: once inside `hSupSq` and once in the third bullet. It is now proved once (`hsquare`), and `hSupSq` follows from it in two lines.
  - `hlogs`: now `by norm_cast; omega`.
  - `hl2`: the calc became one term.
  - `hxx`: now `le_self_pow₀`.
  - The last two steps of the first bullet are now `gcongr` and `field_simp`.
  - `n^p/x^p = x` is now done by one `rw [he]; field_simp`.
  - `hpFine`: `hrat` and `hratPow` merged.
  - The dead `hu₀` was removed, and one `rw [show …]` step became a direct `gcongr` target.
- **`shell_average`**:
  - `hg` (measurability of the remainder): 12 lines down to 5.
  - `hf₂` and `hg₂` were replaced by one helper `hsq : ofReal (exp s) ^ 2 = ofReal (exp (2s))`, used through `simp only [f, hsq]` and `simp only [g, hsq, mul_neg, ← neg_mul]`.
  - The 18-line `rpow` calc at the end (combining the two square roots) is now a 7-line `rw` chain. It is the same algebra: `(W e^B)^{1/2}(W e^D)^{1/2} = ((W e^{(B+D)/2})^2)^{1/2}`.
  - `hmass`: the cast-exponent step is now one `rw`.
- **`shell_interface`**:
  - Removed the dead `hx`.
  - `hPJ` (5 lines) became one `trans` term.

**Same assumptions, same proof:** confirmed. No hypothesis of any public declaration or interface changed. Every lemma keeps the same mathematical argument and chain of steps; only the Lean text is more compact. **Route changes: none.** `inv_one_sub_le_exp` and the `log x ≤ x − 1` argument were deliberately left as they are.

## 3. Tried and did not work

- `measurable_pi_lambda`: deprecated, and the wrong shape. I used `Measurable.of_eval` instead.
- `lintegral_prod _ (hf.mul hg).aemeasurable`, also with a type ascription: `rw` sees `(f * g) z` and does not match `f p * g p`. I kept the original `have hfgm`.
- Removing `heps` from `shell_interface`: `gcongr` then cannot discharge `0 ≤ epsSq`. I kept `heps`.
- `zero_le _`: `zero_le` takes no explicit argument in this Mathlib. I used `zero_le`.
- Left as they are, because I found no shorter form for the same step: `shell_score_decomp.hterm`, `hfg` (Knight identity), `measurableSet_shell`, `measurableSet_shell_score`, `inv_one_sub_le_exp`, `Qlam_score_bound.hsmall`, and the `hd₁`/`hd₂` bounds in `shell_interface`.

## 4. Cross-file ideas (not done; for the lead)

- **Measurability duplicates.** Each of these is proved in two places:

  | `RandLam/Shells.lean` | `RandLam/Main.lean` |
  |---|---|
  | `measurableSet_shell` | `measurableSet_Eshell` (l.32) |
  | `measurable_score_vector` | `measurable_score` (l.49) |
  | `measurableSet_shell_score` | `measurableSet_OmegaZeta` (l.58) |

  The base library also has private copies in `BQTF/Shells.lean` (l.137, 148, 154) and in `BQTF/Main.lean` (`Eshell`, l.44). Making one copy public in `Shells.lean` (or in `Interfaces.lean`), and using it from `Main.lean`, would remove about 25 lines in `Main.lean`.
- **`l2sq_nonneg` copies.** Private copies remain in `BQTF/Shells.lean:134` and `BQTF/Prior/Geometry.lean:12`, although `BQTF.l2sq_nonneg` is public. These files are outside RandLam, so they are frozen for W21.
- **Fixed-penalty counterpart.** `BQTF/Shells.lean` shares the same structure, so the same shortenings would apply there: the duplicate `H²`/`he`, the `intro` of the `let`s, the `hf₂`/`hg₂` helper, and the final rpow chain. It is frozen here.
- **Paper (`appendix_theory.tex`, Lemma pf:lem:shell).**
  - The Lean proof computed `‖t‖_∞² ≤ c_F² h^{2r−1} log(2n)` twice: once for the Laplace-MGF smallness condition and once for the shift term `|⟨t, u*⟩|`. If the paper also derives this twice, state it once as a displayed bound and cite it in both places.
  - The final combination `(W e^B)^{1/2}(W e^D)^{1/2} = W e^{(B+D)/2}` is a single line.

## 5. Final build and grep

```
$ lake build BQTF.RandLam.Final 2>&1 | tail -3
✔ [8988/8989] Built BQTF.RandLam.Shells (63s)
✔ [8989/8989] Built BQTF.RandLam.Final (36s)
Build completed successfully (8989 jobs).

$ grep -nE "sorry|admit|axiom|native_decide|set_option|unsafe|implemented_by" BQTF/RandLam/Shells.lean
(no output; grep exit 1)
```

The build printed only pre-existing linter warnings in other files (`BQTF/Shift/PrekopaLaplace.lean`). `Shells.lean` itself compiles with no warnings.

The full diff against the original is at `C:\Users\felip\AppData\Local\Temp\claude\a44cf644702ece85\52ff5d86-0394-4875-9361-c5264bbe3cf0\scratchpad\shells.diff`. The final file is `~/lean-build/w21/T1/opusB/lean/BQTF/RandLam/Shells.lean`.
