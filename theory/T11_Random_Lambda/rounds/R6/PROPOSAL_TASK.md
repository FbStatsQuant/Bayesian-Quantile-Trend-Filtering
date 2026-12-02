# R6 adviser proposal task (owner rule R4; Theory head, 2026-12-04)

Paths are relative to the repo root (git, branch main).

You are one of the two standing T-11 advisers (Fable, Astra). Each of you writes your **own** proposal, **blind to the other**. Never open the other adviser's R6 proposal files. Then the standing Sol rates the divergence, the Fable adviser unifies, and round R7 reviews the result.

## Base
- **`theory/T11_Random_Lambda/rounds/R6/base/WRITEUP_6cbcd46.tex`** (147 pp). Line numbers below refer to it.
- **`rounds/R6/rulings.md`**: 5 substantiated claims (3 fixes, all minor), 4 nitpicks, and a §3 sweep list. The judge built that list by reading every sentence of the trade-off section, "Scope", "Meng's question", the changes list, the answers and the merge record.

## Why: finish the sweep
Every R6 claim sits in a section the R5 sweep did not re-read sentence by sentence. This pass closes that gap. **The aim is that no sentence anywhere in the document states more than the displayed result it rests on.**

## What your proposal must do
1. **The three fixes in rulings.md §2:** l.824 (the second "In one sentence"); Q2 at l.1467 and l.1469; and the two cells of "Floor versus no floor" at l.1391 and l.1394.
2. **The §3 sweep list, Group A (the 8 sentences): fix all of them,** including l.1403 ("the floor is safe under A and B": add the fixed scale and the window, or the moment condition with σ learned) and l.1415 (the correct reason prop:C does not contradict thm:A: its priors have no floor).
3. **The §3 Group B abbreviations (13): tighten them,** where it costs one clause.
4. **The four nitpicks A1–A4:** apply the one-clause edits in rulings.md.
5. **Your own final sweep of every remaining summary sentence** outside proofs and displayed statements: the open items O1–O7, the appendices (including the record appendices D–H, so that no record misstates what a result says), and the captions and tables not yet covered. For each sentence that summarises or cites a result, check it against the displayed statement in both directions. If it drops a hypothesis, restore it in the statement's own words. If it adds one, or overstates necessity or exactness, correct it. List every change in your summary with its line.
   - **Do not** change any displayed statement, proof or label, and add no new result, remark or figure.
   - If a displayed statement itself looks wrong, report it to the head and do not edit it.
6. Add an R6 entry to the record (App. H or a new App. I).

## Rules
- **Git (HQ):** never run git push; commit nothing; send changes to the Theory head.
- **No interpreters at all:** do not invoke python, python3, Rscript or R on this PC for any reason, including version checks. LaTeX only (`pdflatex`, twice).
- Write ONLY your own proposal files. Do NOT edit `WRITEUP.tex` or anything else.
- Check that each `.tex` you write ends at `\end{document}`, with nothing after it.
- Never cite Padilla Lemma 19 or Lemma 24 as valid.
- On a usage limit, wait for the reset. Never switch provider.

## Output
- `rounds/R6/proposal_<you>.tex` (complete, compiling) and its PDF.
- `rounds/R6/proposal_<you>_summary.md`: at most one page, grouped as fixes / Group A / Group B / nitpicks / own sweep, each change with its line. State explicitly which parts of the document your own sweep covered.

`<you>` is `fable` or `astra`.
