# W21 / T1: baseline (Theorem 1, before shortening)

Taken on 2026-12-08 at commit `6150d8ce`.

## Lean: `lean/BQTF/RandLam/`

Counted with `tools/leancount.py`. A code line is a non-blank line after `--` and `/- … -/` comments are removed; code characters are the non-whitespace characters of those lines.

| File | Raw lines | Code lines | Code chars | Longest line |
|---|---|---|---|---|
| `Basic.lean` | 202 | 161 | 6670 | 100 |
| `Denominator.lean` | 551 | 509 | 18208 | 107 |
| `Final.lean` | 36 | 15 | 542 | 97 |
| `GammaPrior.lean` | 185 | 170 | 6100 | 100 |
| `Interfaces.lean` | 122 | 71 | 2326 | 97 |
| `Localization.lean` | 482 | 450 | 15113 | 122 |
| `Main.lean` | 667 | 635 | 22456 | 105 |
| `Mixture.lean` | 328 | 269 | 11234 | 105 |
| `NonVacuity.lean` | 82 | 62 | 2297 | 94 |
| `PriorWindow.lean` | 199 | 173 | 5856 | 97 |
| `Reduction.lean` | 254 | 205 | 7230 | 99 |
| `Shells.lean` | 658 | 633 | 20932 | 103 |
| `Spec.lean` (fixed) | 165 | 65 | 2379 | 109 |
| **Total** | 3931 | 3418 | 121343 | |

Without `Spec.lean`, which W21 does not change: 3766 raw lines, 3353 code lines, 118964 code characters.

Gates at the baseline, in a copy of the tree (`~/lean-build/w21/T1/lead/lean`, build products copied from the 2026-12-07 build):

- `lake build`: "Build completed successfully (9013 jobs)".
- The only `set_option` in `RandLam/` is `maxHeartbeats 600000` at `Main.lean:404`.

## Paper: proof of Theorem 1

The part T1 owns is `paper/sections/appendix_theory.tex` lines 106 to 642: subsections A.2 (outline) to A.11 (proof of Theorem 1). The proof text is lines 106 to 628; line 629 is blank, and lines 630 to 642 are a comment block about the proof of Theorem 2, which prints nothing and which T1 leaves as it is.

| Measure | Lines 106 to 628 (the proof text) | Lines 106 to 642 |
|---|---|---|
| Source lines | 523 (438 non-blank, non-comment) | 537 |
| Words (`wc -w`) | 5373 | 5552 |
| Characters (`wc -c`) | 60703 | 61955 |
| PDF pages | 16.1 (from p. 35, text line 23 of 38, to p. 51, text line 31 of 42) | the same |
| Lemmas | 15, in 10 subsections | the same |

The whole paper is 78 pages.

The page numbers come from a build of a copy of `paper/` outside the repository (`~/lean-build/w21/T1/paper/base`, `latexmk`, 78 pages, no undefined reference or citation). The fraction of a page is the position of the heading among the non-blank text lines that `pdftotext -layout` gives for the page (`pagefrac.sh` in the same folder).
