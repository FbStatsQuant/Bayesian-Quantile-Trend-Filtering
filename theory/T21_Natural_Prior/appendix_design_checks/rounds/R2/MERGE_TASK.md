# T21-APPX-1 R2 merge task (standing Fable proposer; T23; Sol rated COMPATIBLE)

Sol rated the two blind R2 fixes **COMPATIBLE**: 13 LOW, 7 COMPATIBLE, 0 EXTREME (`appendix_design_checks/rounds/R2/divergence_sol.md`). The blindness rule is lifted: read `rounds/R2/fix_astra.{tex,md}` in full.

## What to do
1. **Write one document,** `appendix_design_checks/rounds/R2/merged.tex` with its PDF.
   - Start from `rounds/R1/merged.tex`.
   - Apply X1–X20 (`rounds/R1/rulings.md`). For each fix, choose the better version or combine the two.
   - Resolve every conflict Sol lists, explicitly.
2. **Follow `rounds/R2/MERGE_NOTES.md` items 1–4. They are binding:**
   - X17 cites Definition 1 (def:Lambda);
   - the header sentence is editorial;
   - **revert the §8 "no longer needs to wait"**;
   - update stale restatements for consistency only, and list each one;
   - apply the unification edits.
3. **Change nothing else.**
   - Add no new claims and upgrade no labels.
   - Keep the four fix-introduced items labelled as such: X1, X2, X4 and X12.
   - Never mark your own steps as checked.
4. **Write `appendix_design_checks/rounds/R2/unification.md`,** at most 2 pages, with five parts:
   - the source chosen for each X-item;
   - each conflict and how it was resolved;
   - the stale restatements updated;
   - the **changed-line ranges** relative to R1 `merged.tex`, which are the scope of the fixes-only council;
   - the list of fix-introduced items.

## Rules
- Never assume ALD-generated data.
- k = 0 is informational only.
- Naming follows FELIPE_IDEAS:70–75, and O16.
- Do not edit `paper/`.
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. LaTeX only: pdflatex, run twice.
- Write ONLY `rounds/R2/merged.tex`, its PDF and `rounds/R2/unification.md`.
- **Never run git push; commit nothing to origin; send changes to the Theory head.** Do not commit at all.
- Effort high. On a usage limit, wait; never switch provider.
