# W21 / T1 — round three worker neonS3 report: `BQTF/RandLam/Shells.lean`

Build folder: `~/lean-build/w21/T1/r3shells/lean`. Only `BQTF/RandLam/Shells.lean` in the build folder was edited. Nothing in the repository's `lean/` or `paper/` was edited, and nothing was committed or pushed.

## 1. Numbers (`leancount.py`) and check times

| Measure | Before (round 3 start) | After (round 3) | Change |
| --- | ---: | ---: | ---: |
| Raw lines | 502 | 357 | −145 (−28.9 %) |
| Code lines | 480 | **341** | **−139 (−29.0 %)** |
| Code characters | 16,525 | **12,644** | **−3,881 (−23.5 %)** |
| Longest line | 100 | 98 | −2 |
| `lake env lean BQTF/RandLam/Shells.lean` | 87.22 s | 49.12 s | −38.10 s (−43.7 %) |
| `lake build BQTF.RandLam.Final` (`Shells` module) | — | 41 s | — |

(Original pre-W21 size was 633 code lines; total reduction across rounds 1–3 is −292 code lines, −46.1 %.)

## 2. What changed (all `private`; public `shell_interface : ShellInterface` is unchanged)

- **Defined `K := Cfine r fl / (4 * M ^ p)` directly**: eliminates the duplicate `D`-form definition of `K` and deletes the 11-line `hpFine` identity (`Cfine r fl / (c ^ 2 * M ^ p) = 4 * (K / c ^ 2)`).
- **Combined the two `d`-smallness hypotheses into one**: `(K / c ^ 2 + K * Vb ^ 2) * d ≤ 1 / 8` replaces the separate `hd₁` and `hd₂` lemmas in `shell_interface`.
- **Unified the shell volume factor `W` across the score and average bounds**: kept `Real.sqrt (2 * a * n * epsSq r n) ^ r` internally and converted to `(2 * a * n * epsSq r n) ^ ((k + 1 : ℝ) / 2)` once at the end of the Hölder combination, deleting `sqrt_pow_nat`, `hpow`, and the conversion step in `hmass`.
- **Simplified `shell_score_decomp`**: used `δ = PJ δ + (S u − PJ (S u))` with `congr 1`, `dot_orthProj`, and one `Finset.sum_congr` + `ring` step.
- **Shortened Pythagoras, measurability, and integration steps in the score bound**:
  - Used public `l2sq_eq_l2sq_Pproj_add_l2sq_Pperp`, `Pproj_eq_Nmul_NT`, and `l2sq_Nmul` directly in `hU` instead of passing through `coordMap_bijective` and `sub_cbar_eq`.
  - Replaced the manual measurability proof of `H'` with `fun_prop`.
  - Replaced `lintegral_indicator` + `by_cases` with `(setLIntegral_mono' ...).trans (setLIntegral_le_lintegral Y _)`.
  - Eliminated the `x`/`hθsq`/`hPJ'` rescaling boilerplate in `hproj`.
- **Shortened the score-size derivations**:
  - Dropped unused `hk : 1 ≤ k` and `hxp`; inlined `hSupSq`, `hl2`, and the `he` sub-lemma of `hsquare`.
  - In the shift bound `|⟨t, u*⟩| ≤ x`, multiplied by `n^k` directly to apply `hTV` without dividing by `n^k` (`hu`), combining `hpow` and `hlog` in one `gcongr` step.
- **Merged and inlined single-use private helpers**:
  - Merged `inv_one_sub_le_exp`, `Qlam_score_bound`, `shell_score_sizes`, and `shell_score_integral` into one private lemma `shell_score_bound` whose conclusion matches the exact integrand bound needed by `hfirst`, removing intermediate glue (`B`, `heq`, `hdot`, and the final `.trans` in `shell_interface`).
  - Inlined single-use `shell_size` (using `div_le_iff₀'`, `r + 1 ≤ ⌊2 * D * x⌋₊`, and matching `(J : ℝ) + (r : ℕ)` directly) and `shell_average` (taking the final exponent `B` directly and inlining `hmass`) into `shell_interface`.

**Same assumptions, same proof:** confirmed. The public `shell_interface : ShellInterface` statement is unchanged, no assumption was added, dropped, strengthened, or weakened, and every step follows the exact same mathematical argument (including `log x ≤ x − 1` for `(1 − x)⁻¹ ≤ exp(2x)`).

## 3. What did not work, and why

- **Inlining `shell_score_bound` into `shell_interface` (single monolithic declaration)**: reduced the file to 324 code lines, but hit the default 200,000-heartbeat limit (`Linarith.SimplexAlgorithm` / `whnf` timeouts) because Lean budgets heartbeats per top-level declaration. Keeping `shell_score_decomp`, `shell_score_bound`, and `shell_interface` as three top-level declarations stays well inside the default heartbeat budget and compiles in 49 s.
- **Dropping the `hPJ` type annotation inside `hproj`**: `mul_le_mul` inferred the `M`-form RHS from `hJhigh` rather than the `a`-form RHS needed by `ring`; keeping the 2-line `have hPJ` fixed it.
- **Omitting explicit `(g := ...)` in `setLIntegral_mono'` when chaining `.trans ?_`**: Lean could not synthesize the intermediate function `g` for the constant upper bound; passing `(g := ...)` explicitly resolved it.
- **Further micro-passes**: a fourth pass over the 341-line file would save fewer than ~2 % of code lines (and inlining `shell_score_decomp` into `shell_score_bound` risks heartbeat pressure for only 3–4 lines). The file is at its practical limit.

## 4. Cross-file and paper ideas

- **Fixed-penalty counterpart (`BQTF/Shells.lean`, read-only)**: the same structural simplifications apply directly there — defining `K := Cfine r fl / (4 * M ^ p)` to delete `hpFine`, using `l2sq_eq_l2sq_Pproj_add_l2sq_Pperp` directly in `hU`, using `fun_prop` for `hH`, keeping `√(2anε²)^r` until the final Hölder step, and merging `shell_score_sizes` + `shell_score_integral`.
- **Paper (`paper/sections/appendix_theory.tex`, lines 482–600)**: the paper proof of Lemma `pf:lem:shell` is already very compact; the only matching simplification is keeping the `K` / `C_f` constant unified (which the paper's proof of Theorem 1 already does via `C_f`).

## 5. Final build and grep checks

Forbidden-token check (`sorry`, `admit`, `axiom`, `native_decide`, `set_option`, `unsafe`, `implemented_by`) on `~/lean-build/w21/T1/r3shells/lean/BQTF/RandLam/Shells.lean`: **0 matches**.

Tail of `lake build BQTF.RandLam.Final`:
```text
✔ [8988/8989] Built BQTF.RandLam.Shells (41s)
✔ [8989/8989] Built BQTF.RandLam.Final (17s)
Build completed successfully (8989 jobs).
```

`BQTF/RandLam/Shells.lean` compiles with zero warnings (the build output showed only pre-existing unused-variable warnings in `BQTF/Shift/PrekopaLaplace.lean`).
