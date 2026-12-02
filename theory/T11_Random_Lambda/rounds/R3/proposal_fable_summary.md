# R3 proposal, Adviser 1 (Fable): change summary

**PRE-REVIEW.** Base: `rounds/R3/base/WRITEUP_52474ba.tex`. Proposal: `rounds/R3/proposal_fable.tex` (140 pp; pdflatex ×3; 0 errors, 0 warnings; ends at `\end{document}`). Written blind: no Astra R3 file opened. No interpreter was invoked. No commit.

A surgical pass. No proof, displayed statement or label is changed; no statement, remark or label is added. Line numbers are those of the frozen copy. Each changed sentence is marked "after R3".

| Change | Lines | What |
|---|---|---|
| Fix 1 (F1) | 1394, 1494 | "exactly" → "with no extra factor (an upper bound; under ALD)" / "with no extra factor, as an upper bound". |
| Fix 2 (F2) | 126, 1467 | Polynomial-truth sentence scoped to the beta-prime prior, as a pointer to the unlabelled remark after `thm:V1`. Optional sentence adopted: not for every prior with L1 and L2; Gg is the example (`lem:grow`(c)). |
| Fix 3 (A1) | 1236 | "there is still no lower bound for it" → "Lemma grow(c) itself does not apply under A and B: its proof uses the exact specification." The fixed-scale bound is **not** added. |
| Advisory F3 | 1155 | "about 10⁴ (at κ′ = κ)". |
| Advisory A7 | 1201, 1219 | "in the range of the learned arms in three of the four comparisons, and somewhat higher on VS at n = 250". |
| Advisory A5 | 1148, 1155 | "the leading-term crossover"; paragraph headed "Which entry is larger"; the binding step is not determined because the localization entry is a lower bound; the `cor:A1L` entry (10¹⁶) is in the comparison. |
| Advisory A6 | 136, 1202, 1203 | "(the plan's judgment; no calculation here)" after "not separable". |
| Record | 61–64, 2933, new App. F | Title and Status lines; a pointer in App. D to the corrected figure; the R3 entry. |

**Not added (head's decision):** A2, A3, A4, and the fixed-scale lower bound for Gg. The "is not proved" sentences are unchanged.

**Three things to know.**
1. The R3 entry is a new short Appendix F ("R3 rulings: implementation record"), following the document's one-appendix-per-round pattern, with a one-clause pointer added in Appendix D. If you want it inside D or E instead, it is a cut and paste.
2. The reworded "Which entry is larger" paragraph carries two small figures that are arithmetic on entries already in the text: the judge's relative size 5×10⁻⁵·C_sb^{−1/4} of the omitted term (I rechecked it), and "unless C_sb^{5/4} is of order 10⁶ or more" for when the 10¹⁶ entry stops being the largest.
3. The diff against the base touches only the lines listed above and the new appendix.
