# R5 adviser proposal task (owner rule R4; Theory head, 2026-12-04)

Paths are relative to the repo root (git, branch main).

You are one of the two standing T-11 advisers (Fable, Astra). Each of you writes your **own** proposal, **blind to the other**. Never open the other adviser's R5 proposal files. Then the standing Sol rates the divergence, the Fable adviser unifies, and round R6 reviews the result.

## Base
- **`theory/T11_Random_Lambda/rounds/R5/base/WRITEUP_bd4ae74.tex`** (141 pp). Line numbers below refer to it.
- **`rounds/R5/rulings.md`**: 3 substantiated (F1, A3, A4; all minor, 2 fixes), 3 nitpicks, and a §3 sweep list.

## Why this pass is different
Rounds R3, R4 and R5 have each found one or two summary sentences that drop a hypothesis of the statement they summarise. They are all in text older than R1. This pass **sweeps them all at once**, so that R6 can be clean.

## What your proposal must do
1. **Fix 1 (F1) and Fix 2 (A3, A4)**, exactly as in rulings.md §2: l.185, l.2728, l.1396, l.1398.
2. **The sweep list, Group A (rulings.md §3, items 1–4). Fix all of them:**
   - the prop:B "any truth" places: 83, 90, 152, 358, 365, 821, 919, 1029, 1459. Write "any truth of the class of Theorem 1", or the equivalent.
   - the prop:fg "squared rate exactly" places: 119, 121, 186, 1027, 1299. Add "on the class of Theorem 1".
   - how k enters: 89, 127, 739 (add P2's rate b₀n^{−(k+1)}), and 1413 (name B0).
   - tab:status row (M), 937: add "for the floor-order tail".
3. **Group B (items 5–7): tighten them, cheaply.** "at an admissible target" in the thm:A and thm:AL rows; the range of row (b) in the cor:A2 row; "on the class V* ≤ V̄" where "the rate of Theorem 1" stands alone in a claim-table row.
4. **Your own systematic sweep.** Check every claim-table row (l.146–201), every Summary item, and every open-list item (O1–O7) against the displayed statement it cites. Wherever a summary drops a hypothesis, or states a conclusion stronger than the displayed statement, restore the missing hypothesis using the displayed statement's own words. List every such change in your summary, under "own sweep", with its line.
   - **Do not** change any displayed statement, proof or label, and add no new result, remark or figure.
   - If a displayed statement itself looks wrong, do not fix it. Report it to the head.
5. Add an R5 entry to the round record (App. G or a new App. H). Change nothing else.

## Rules
- **Git (HQ):** never run git push; commit nothing; send changes to the Theory head.
- **No interpreters at all:** do not invoke python, python3, Rscript or R on this PC for any reason, including version checks. LaTeX only (`pdflatex`, twice).
- Write ONLY your own proposal files. Do NOT edit `WRITEUP.tex` or anything else.
- Check that each `.tex` you write ends at `\end{document}`, with nothing after it.
- Never cite Padilla Lemma 19 or Lemma 24 as valid.
- On a usage limit, wait for the reset. Never switch provider.

## Output
- `rounds/R5/proposal_<you>.tex` (complete, compiling) and its PDF.
- `rounds/R5/proposal_<you>_summary.md`: at most one page. List each change with its line, in three groups: the fixes, the sweep list, and your own sweep.

`<you>` is `fable` or `astra`.
