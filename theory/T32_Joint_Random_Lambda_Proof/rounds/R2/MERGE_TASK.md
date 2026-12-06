# T32 R2 merge task (CT Fable proposer; T23; Sol rated COMPATIBLE)

Sol rated the two fixes **COMPATIBLE**: X1 is COMPATIBLE and X2–X11 are LOW (`rounds/R2/divergence_sol.md`). The two sources differ only in the X1 justification. The blindness rule is lifted, so read `rounds/R2/fix_astra.{tex,md}`.

## What to do
1. **Write `rounds/R2/merged.tex` and its PDF.**
   - Start from your own fix. The ruled wording is identical in both fixes.
   - For the X1 justification, combine the two versions into one tight paragraph labelled "NEW, PRE-REVIEW; fix-introduced, X1". Keep:
     - the eleven W16 l.704 thresholds and the bound $x\le4C_1'd_n$;
     - where $\tau$ enters;
     - Astra's explicit rates for eventuality, where they add precision.
   - The justification is ordered by the fix task, so it stays; keep it as short as the argument allows.
2. **Change nothing else.**
   - The title line becomes "Round 2: merged proof". This is editorial.
   - Write `rounds/R2/unification.md`. It must list:
     - the source of each X-item;
     - how the X1 justification was combined;
     - the **changed-line ranges** against R1 `merged.tex`, which define the scope of the fixes-only council;
     - the fix-introduced items.
3. **Never mark your own steps as checked.**

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. LaTeX only: run pdflatex twice.
- Write ONLY `rounds/R2/merged.tex`, its PDF and `rounds/R2/unification.md`.
- Do not edit `paper/`.
- **Never run git push; commit nothing to origin; send changes to the Theory head.** Do not commit at all.
- Effort high. On a usage limit, wait; never switch provider.
