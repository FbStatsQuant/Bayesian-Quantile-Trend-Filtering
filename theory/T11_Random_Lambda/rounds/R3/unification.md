# T-11 R3 unification record

**PRE-REVIEW.** Written by the standing Fable adviser under `ADVISER_BRIEF.md` §9.3, after Sol's verdict LOW (9 LOW, 1 COMPATIBLE, 0 EXTREME; `divergence_sol.md`, d5cb307), with the Theory head's three rulings.

- **Output:** `theory/T11_Random_Lambda/WRITEUP.tex` and `WRITEUP.pdf` (141 pp; pdflatex ×3; 0 errors, 0 LaTeX warnings, no undefined references; ends at `\end{document}`).
- **Not done:** no interpreter of any kind; no commit; no edit outside `WRITEUP.tex`, its build products and this file.
- F = `proposal_fable.tex` (7099269), A = `proposal_astra.tex` (9a94874). Body line numbers are those of the frozen base `52474ba`.

## How the two were combined

**Base text: F.** The two proposals agree on all three fixes and all four adopted advisories. No proof, displayed statement or label changes; no statement, remark or label is added. The diff against the base touches only lines 61–64, 126, 136, 1148, 1155, 1201–1203, 1219, 1236, 1394, 1467, 1494, 2933 and the new Appendix F.

| Sol item | Rating | Unified text |
|---|---|---|
| Fix 1 · "exactly" (1394, 1494) | LOW | F's wording, with its inline marks |
| Fix 2 · polynomial-truth scope (126, 1467) | LOW | F's wording |
| Fix 3 · Gg under A/B (1236) | LOW | F's sentence; fixed-scale bound not added |
| Advisory F3 (1155) | LOW | F's wording, with the note on the old figure |
| Advisory A7 (1201, 1219) | LOW | F's wording. "Closes the gap" is kept as the log's own phrase; A wrote "narrows" |
| **Advisory A5 (1148, 1155)** | **COMPATIBLE** | **A's notation in the two crossover cells** ("n = …", "n ≈ …"), so neither reads as a sufficient cutoff. F's paragraph otherwise: the `cor:A1L` entry (10¹⁶) stays in the comparison, and "which step binds is not determined" stays |
| Advisory A6 (136, 1202, 1203) | LOW | F's wording |
| R3 record placement | LOW | F's separate Appendix F (`sec:r3`), accepted by the head, with the pointer from Appendix D |
| Extra numerical detail in A5 | LOW | **F's "unless C_sb^{5/4} is of order 10⁶ or more" is dropped.** The judge's 5×10⁻⁵·C_sb^{−1/4} stays |
| Other edits outside the body sentences | LOW | F's title and Status lines, rewritten for the unification |

## The head's rulings

1. Crossover cells in A's notation; the 10¹⁶ entry kept in the comparison; "binding step not determined" kept. Done. The comparison sentence now reads: the fourth entry "belongs to the comparison too: whether it or the denominator crossover is the largest entry of the table also depends on C_sb". It carries no figure.
2. The 10⁶ figure dropped. Done; no trace of it remains in the text.
3. Appendix F accepted. Kept, with a one-paragraph note on the unification.

## Kept in force

Every label; PRE-REVIEW; one quantile level; "partly true"; "a deterministic λ is not proved to …"; HQ ruling 3 with its binding wording; no n^{2.5} correction. A2, A3, A4 and the fixed-scale Gg bound are not in the text. Padilla Lemmas 19 and 24 appear only as lemmas that fail as stated.

## Point for the head

`THEOREM_SHEET_v2` needs no change from this round: no statement or label moved.

## Head's edit after unification (2026-12-03 ~23:50Z)
- l.1219 (DET-oracle item): "closes the gap" → "largely closes the gap", with the size of the c = 1 gap stated as "one to two orders of magnitude, about 11 to 150 times" in mean d2. The head checked this against the per-cell logs: VS n = 250 gives 0.153/0.014 ≈ 11; S n = 1000 gives 0.132/0.0009 ≈ 150. No other change. Recompiled clean, 141 pp.
