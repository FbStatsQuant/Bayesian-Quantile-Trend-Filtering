# W21 T1 round four · opusD4 (`Denominator.lean`, `PriorWindow.lean`)

Build folder: `~/lean-build/w21\T1\r4den\lean` (tree at `f7cf8a4d`). Only my two files were edited, and only in that folder. The repository's `lean/` is untouched; nothing was committed.

**Same assumptions, same proof.** `denominator_interface` and `prior_mass_window` keep their exact statements (checked by diff). Every step is the same as before: it is now proved by the base lemma it was copied from. The base files are not edited.

## 1. Numbers (`leancount.py`)

| File | Code lines | Code chars | Check time before → after |
|---|---:|---:|---|
| `Denominator.lean` | 325 → **165** (−160, −49 %) | 13,262 → **6,853** (−48 %) | 154.9 s (solD, `lake env lean`) → 44 s in `lake build` (a single-file check took 5 min 15 s, but that includes waiting for the heavy lock) |
| `PriorWindow.lean` | 102 → **95** (−7, −7 %) | 3,558 → **3,299** (−7 %) | 82–128 s `lake env lean` before and after (shared load), 62 s in `lake build` |
| **Total** | **427 → 260** (−167, −39 %) | **16,820 → 10,152** (−40 %) | |

## 2. Changes

### `Denominator.lean`

- `open private evidence_set_data evidence_ell_abs evidence_average_bounds from BQTF.Denominator`. The names resolve inside `namespace BQTF.RandLam` after `open BQTF`; I tested this in a scratch file first.
- **`rl_evidence_set_data` (67 lines): deleted.** The base `evidence_set_data` is called with `lam` free: `have hset lam hlam := evidence_set_data hn' hlam θs u₀ hu₀`. Its set `S` is a `let` that does not mention `λ`, so a 4-line `obtain ⟨S, hS, hball, hmass⟩ : ∃ S, …` reads `S`, the ball bound and the mass formula for all `λ > 0` from `hset 1 one_pos` and `hset lam hlam`. The base ball bound is `5/4 * n * ε²` rather than `5/4 * (n ε²)`, so one `mul_assoc` was added where `hball_ae` is built.
- **`rl_evidence_average_bounds` (89 lines): deleted.** The base `evidence_average_bounds` is called with the base's `hB : 0 ≤ B` restored, as `(by linarith)` from `hx`.
- **`rl_evidence_ell_abs`: deleted.** `rl_jensen` uses the base `evidence_ell_abs`.
- **`rl_empNorm_sub`, `rl_coord_sq_le` and `rl_abs_sub_le_sqrt`: deleted.** The first was used only by the deleted set lemma. The other two were left with one use, in `rl_jensen`, where they are now inlined in 3 lines.
- Module docstring updated: base lemmas through `open private`, not copies.

### `PriorWindow.lean`

- `open private smallBall_rate_bound neg_log_toReal_le from BQTF.PriorMass`.
- **`hsb_rate` now calls the base `smallBall_rate_bound` at `c = λ/q`** (`q = n^{r−1/2}`; `c > 0`). `rw [div_mul_cancel₀]` turns the base's `λ` into ours. One `gcongr` and `κ ≤ λ/q` (from `hlo`) then give the exponent monotonicity: `(d/c)^p ≤ (d/κ)^p`. This is the base's own step, the ratio `q/(λ ε/d) = (d/c)/ε`, plus the monotonicity in `c` that the window needs. It replaces the hand-written ratio, `rpow` and `field_simp` chain.
- **`hφ` is now `neg_log_toReal_le (…) hball₈`** (1 line instead of 5).
- `hε` was used once, so it is inlined into `hϱ`.

## 3. What did not work

- In the first version of `hsb_rate`, `simp only`/`rw [div_mul_cancel₀ lam hq]` with `hq : 0 < q`, where `q` is a `let`, did not match the expanded `n ^ (r − 1/2)` in the base statement. Stating `hq` on the explicit power fixed it.
- A one-line `hp : 0 ≤ smoothingPower r := div_nonneg zero_le_two (by linarith [...])` failed: `linarith` ran while the goal was still a metavariable. I kept the 3-line `have`.
- The base `evidence_jensen` is not usable: it is stated for `ρ = ν_λ` with conclusion `≤ Nmass r τ lam …`, while the random-penalty proof needs Jensen for the mixture `ρ = ∫_W G(dλ) ν_λ`.

## 4. Base lemmas now used, and what was kept

**Used from `BQTF/Denominator.lean`:** `evidence_set_data`, `evidence_average_bounds`, `evidence_ell_abs`.

**Used from `BQTF/PriorMass.lean`:** `smallBall_rate_bound`, `neg_log_toReal_le`.

**Kept, because they are adapted to the random penalty or have no base counterpart:**

- **`rl_jensen` (Jensen for an arbitrary measure `ρ`):** it is applied to the λ-mixture, and the base `evidence_jensen` fixes `ρ = ν_λ` and ends in `Nmass` at one `λ`.
- **`rl_measurable_nu`:** measurability of the kernel `λ ↦ ν_λ`. This exists only for random λ.
- **`rl_measurable_lossHat_pair`:** joint measurability. The base proves `hFm` inside `evidence_jensen` only. Inlining it would save at most 1 line.
- **`prior_mass_window`'s body:** the base `prior_mass` fixes `λ = c n^{r−1/2}`, while this lemma needs one centre `u₀` for every `λ` in the window. Only its two private helpers were reusable, and both are now used.

**Statement of `prior_mass_window`:** unchanged.

## 5. Cross-file ideas and paper

- **Cross-file:** none needed. The same `open private` pattern would remove the remaining identical copies in `Localization`, `Main`, `Reduction` and `Shells` (see `base_copies.md`).
- **Paper:** nothing new. The Lean proof now literally reuses the fixed-penalty evidence-set and mean/variance lemmas, which is what the paper's "as in the fixed-penalty proof" already says.

## 6. Gates

Tail of `bash …/heavy.sh lake build BQTF.RandLam.Final` (no warnings from my files; the only warnings are the old replayed ones from `BQTF/Shift/PrekopaLaplace.lean`):

```
✔ [8987/8989] Built BQTF.RandLam.PriorWindow (62s)
✔ [8988/8989] Built BQTF.RandLam.Denominator (44s)
✔ [8989/8989] Built BQTF.RandLam.Final (34s)
Build completed successfully (8989 jobs).
```

`bash …/heavy.sh lake env lean BQTF/RandLamJoint/SupNorm.lean`: exit 0, no output (40 s).

Forbidden tokens:

```
grep -nE '\b(sorry|admit|axiom|native_decide|unsafe|implemented_by|set_option)\b' Denominator.lean PriorWindow.lean
(no matches, exit 1)
```

The only additions are the two `open private … from …` lines.
