# W21 / T2: baseline for the proof of Theorem 2

Taken on 2026-12-08 at commit `c3cee839`, before any change.

## Lean: `lean/BQTF/RandLamJoint/`

Counted with `python writing/W21_Proof_Shortening/T1/tools/leancount.py lean/BQTF/RandLamJoint/*.lean` (the same tool as T1). Code lines are the non-blank lines left after `--` and `/- -/` comments are removed; code characters are the non-space characters of those lines.

| File | Raw lines | Code lines | Code chars |
|---|---|---|---|
| `Constraint.lean` | 59 | 43 | 1461 |
| `Final.lean` | 31 | 19 | 710 |
| `Interfaces.lean` | 109 | 59 | 2213 |
| `Main.lean` | 245 | 194 | 7686 |
| `NonVacuity.lean` | 38 | 26 | 1097 |
| `Posterior.lean` | 131 | 107 | 4353 |
| `Product.lean` | 306 | 242 | 10238 |
| `Spec.lean` (frozen) | 116 | 44 | 1732 |
| `SupNorm.lean` | 331 | 291 | 10063 |
| `SupNormScale.lean` | 73 | 45 | 1466 |
| **Total** | **1439** | **1070** | **41019** |

Without the frozen `Spec.lean`: 1026 code lines.

Of the 291 code lines of `SupNorm.lean`, about 115 are copies of four private lemmas of `RandLam/Main.lean` (`measurableSet_Aout`, `ae_ge_ell`, `denomBound_le_window`, `local_ratio_bound`). T1 has agreed to make the originals public (`COORDINATION.md`, C1).

The build of this tree is green: `lake build` in `~/lean-build/w21/T2/lead/lean` (a copy of `lean/` with the build of 2026-12-07) reports "Build completed successfully (9013 jobs)".

## Paper: "Proof of Theorem 2" (`paper/sections/appendix_theory.tex`, Appendix A.12, label `pf:sec:joint`)

The proof is lines 643 to 866 of the file. Lines 630 to 642 above it are `%` comments on its sources. Lines 868 to 889 are Appendix A.13 (the truncated Gamma prior), which serves both theorems and is not part of this proof.

| Measure | Value |
|---|---|
| Source lines, 643 to 866 | 224 |
| Source lines without comment lines | 204 |
| Words in those lines (`wc -w` on the LaTeX source, comments removed) | 2466 |
| Characters in those lines | 24979 |
| Lemmas and propositions | 6 (Lemma `ev`, Lemma `tp`, Proposition `proper`, Lemma `cond`, Lemma `gap`, Lemma `sup`) |
| PDF pages | starts on page 51, and A.13 starts on page 58, of 78: about 7 pages |

The page numbers come from `main.aux` of a build of an unchanged copy of `paper/` in `~/lean-build/w21/T2/paper_base/` (`latexmk -pdf`, no error). The length to one decimal, measured with the subsection set on its own pages, is added to `RESULT.md` with the after numbers.
