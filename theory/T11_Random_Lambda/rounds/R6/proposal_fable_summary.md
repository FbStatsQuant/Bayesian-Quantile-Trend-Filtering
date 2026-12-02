# T-11 R6 proposal, Adviser 1 (Fable): summary

**PRE-REVIEW. Blind:** I did not open Astra's R6 files. Base `rounds/R6/base/WRITEUP_6cbcd46.tex`; line numbers are the base's.
**Output:** `proposal_fable.tex` / `.pdf`, 153 pp (base 147). pdflatex ×3: 0 errors, 0 LaTeX warnings, no `??`; ends at `\end{document}`. No interpreter run; nothing committed or pushed; only my proposal files written.
No proof changed. No label changes kind. No statement, remark, label or figure added. New Appendix I (`sec:r6`) is the R6 record.

## 1. Fixes (rulings §2)
- **Fix 1, l.824:** second "In one sentence" → pointer to the sentence at the end of "Meng's story".
- **Fix 2, l.1467, 1469:** Q2 names the prior in both forms (L1 + L2 on the Sobolev row; L2 for the truth's row, beta-prime for instance, not the fixed Gamma); two noise routes with their theorems; polynomial row with its range and tail.
- **Fix 3, l.1391, 1394:** the two floor-column cells, judge's wording.

## 2. Group A (8 sentences)
1403 (floor "safe": fixed scale, window, class; learned σ needs a moment) · 1415 (reasons corrected: L3 fails; (em) fails at σ₀=1, `prop:em`(d)) · 1413, 1475 (`thm:V2p`: L1 + L2 on every row) · 821, 1417 last sentence (Version 1 prior conditions) · 1466, 2707 (`prop:B`: posterior spread, class of Theorem 1) · 2714 ("it needs" → what is proved, what is open).

## 3. Group B (13 abbreviations)
818, 824 · 1392, 1393, 1397 · 521, 1417 · 1469, 1476, 1491, 1519 · 2739, 2749, 2756. All tightened, one clause each.

## 4. Nitpicks
A1: 94, 169 · **A2: 622** · A3: 277 · A4: 1411.

## 5. Own sweep (41 lines; l.314 carries two edits)
- **L2 "not necessary" + "under exact ALD":** 117, 314, 402, 594, 2712.
- **`prop:B` as "no faster at any truth of the class of Theorem 1":** 127, 902, 1032, 1202, 1251, 1379, 2823.
- **`thm:V1` prior named where a no-floor rate is quoted:** 598, 729, 806.
- **(M) / `cor:A1L`:** 314 (as `lem:scaleloc` states it), 742, 746, 1206, 1252.
- **`prop:knot` (class contains the knot; exact ALD):** 805, 920, 1479, 2708.
- **Overstated necessity removed:** 444, 2702.
- **Other dropped hypotheses:** 318, 519, 824, 833, 919, 1033, 1285, 1394, 1413, 1417, 1449, 1476, 2709, 2749, 2758.
- **Record:** 2795 (App. A row F7: "necessity OPEN" marked as superseded by R1 Fix 2).

**Coverage.** Read sentence by sentence against the cited statements: setting and Assumption Λ; labels and prose of the headline, algorithm, supporting, necessity, open-list, well-specified, not-implemented and frequentist sections; changes to the sheet; conditions section and its tables; candidates section and its five tables; labels of the further results; sampler; trade-offs; answers; stored values; False list; O1–O7; simulation, drafts list, cross-audit; Appendices A–H. Then a phrase search of all non-proof text.
**Not re-read sentence by sentence:** the Summary and claim table (read row by row in R5; here covered by the judge's notes and the phrase search, which gave 117 and 127); proofs and proof skeletons; displayed statements.

## 6. Points for the head
1. **l.622 is inside the displayed statement of `thm:V2p`.** The task forbids editing displayed statements and also orders nitpick A2, which is this line. I applied it; the proof needs no change. Please confirm.
2. **Layout change:** the table "Floor versus no floor" (l.1385–1401) is now a `longtable`. With the judge's two cells it overflowed the page by 61pt as a fixed tabular. Content unchanged apart from the listed cells.
3. **Three label texts gain a clause** (519 `prop:scaleid`, 729 `cor:A2L`, 1285 `prop:high`). No kind changes. Drop them if "no label" is meant to cover label text.
4. **No displayed statement looked wrong.**
5. **Date:** I dated the title 2026-12-02 (system clock and commit dates). Earlier titles say 2026-12-04.
