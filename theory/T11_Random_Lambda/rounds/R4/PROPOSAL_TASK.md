# R4 adviser proposal task (owner rule R4; Theory head, 2026-12-04)

Paths are relative to the repo root (git, branch main).

You are one of the two standing T-11 advisers (Fable, Astra). Each of you writes your **own** proposal, **blind to the other**. Never open the other adviser's R4 proposal files. Then the standing Sol rates the divergence, the Fable adviser unifies, and round R5 reviews the result.

## Base
- **`theory/T11_Random_Lambda/rounds/R4/base/WRITEUP_3a720ee.tex`**, the frozen copy that R4 reviewed (141 pp). Line numbers below refer to it.
- **`rounds/R4/rulings.md`**: 1 substantiated claim (A3, minor) and 6 nitpicks.

## What your proposal must do. Nothing else: this is a surgical pass.
1. **Fix 1 (A3), exactly as in rulings.md §2:** l.159 (claim table: claim and label), l.519 (label of prop:scaleid) and l.521 ("two of whose hypotheses").
2. **The head adopts every one-clause correction in rulings.md §3:**
   - F1/A2: delete the last sentence of the first sub-item at l.1219, and complete the App. F record for l.1219 (amend "No other figure is added" at l.3015).
   - A1: the wording at l.126 and l.1467, as given.
   - A4: l.189, add the condition x > 1 with the definition of x.
   - A5: l.945, as given.
   - A6: l.193 and l.1012, "new after R2; reviewed in R3".
3. **Add an R4 entry to the round record** (App. F or a new App. G; your choice). Change nothing else: no new statement, remark, label or figure, and the same structure, labels, PRE-REVIEW marks and HQ rulings.

## Rules
- **Git (HQ):** never run git push; commit nothing; send changes to the Theory head.
- **No interpreters at all:** do not invoke python, python3, Rscript or R on this PC for any reason, including version checks. LaTeX only (`pdflatex`, twice).
- Write ONLY your own proposal files. Do NOT edit `WRITEUP.tex` or anything else.
- Check that each `.tex` you write ends at `\end{document}`, with nothing after it.
- Never cite Padilla Lemma 19 or Lemma 24 as valid.
- On a usage limit, wait for the reset. Never switch provider.

## Output
- `rounds/R4/proposal_<you>.tex` (complete, compiling) and its PDF.
- `rounds/R4/proposal_<you>_summary.md`: half a page, listing each change with its line.

`<you>` is `fable` or `astra`.
