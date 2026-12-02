# T-11 R4 unification record

**PRE-REVIEW.** Written by the standing Fable adviser under `ADVISER_BRIEF.md` §9.3, after Sol's verdict LOW (10 LOW, 0 COMPATIBLE, 0 EXTREME; `divergence_sol.md`, cc3d25c), with the Theory head's ruling.

- **Output:** `theory/T11_Random_Lambda/WRITEUP.tex` and `WRITEUP.pdf` (141 pp; pdflatex ×3; 0 errors, 0 LaTeX warnings, no undefined references; ends at `\end{document}`).
- **Not done:** no interpreter of any kind; nothing committed or pushed; no edit outside `WRITEUP.tex`, its build products and this file.
- F = `proposal_fable.tex` (bf0d82c), A = `proposal_astra.tex` (33b0389). Body line numbers are those of the frozen base `3a720ee`.

## How the two were combined

**Base text: F**, by the head's ruling (own wording unless A's is plainly more precise; Appendix G kept for the R4 record). The two proposals make the same changes at the same lines. No proof and no displayed statement changes; no label changes its kind; no statement, remark, label or figure is added. The diff against the base touches only lines 61–64, 126, 159, 189, 193, 519, 521, 945, 1012, 1219, 1467, 3007, 3015 and the new Appendix G.

| Sol item | Rating | Unified text |
|---|---|---|
| Fix 1 · claim table (159) | LOW | F's wording, with its inline note |
| Fix 1 · label of `prop:scaleid` (519) | LOW | F's sentence with **two precisions from A**: the mean bound written out as sup_n s_n < ∞, and "uniformly bounded variances" |
| Fix 1 · contrast with `prop:B1` (521) | LOW | **A's "a bounded mean check loss"** in place of F's "finite", so the mean bound is worded the same in all three places (Sol's point 1) |
| F1/A2 · DET sentence and App. F record (1219, 3007, 3015) | LOW | F's deletion and F's fuller App. F record of the head's edit |
| A1 · polynomial scope (126, 1467) | LOW | F's wording (same as A's) |
| A4 · `prop:cap` row (189) | LOW | F's wording (same as A's) |
| A5 · "in these tables" (945) | LOW | Identical in both |
| A6 · `lem:grow`(c) status (193, 1012) | LOW | F's wording, which keeps "(Fix 10)" in the lemma's label |
| R4 record placement | LOW | F's Appendix G (`sec:r4`), as ruled |
| Other edits | LOW | F's title and Status lines, rewritten for the unification |

## One change made in the unification itself

The Appendix G row for l.1219 no longer quotes the deleted sentence. F's proposal quoted it as a deletion record, which left the stale ratio in the file once; A's record did not quote it. The row now says only that the sentence "repeated the size of the gap at c = 1 with a stale figure". The stale figure appears nowhere in the text.

## Kept in force

Every label; PRE-REVIEW; one quantile level; "partly true"; "a deterministic λ is not proved to …"; HQ ruling 3 with its binding wording (unaffected by Fix 1: the paper's designs have independent noise with uniformly bounded variances); no n^{2.5} correction. Padilla Lemmas 19 and 24 appear only as lemmas that fail as stated.

## Point for the head

`THEOREM_SHEET_v2`: if the sheet carries the label of `prop:scaleid` or its claim-table line, it needs the third hypothesis there too. No displayed statement moved.
