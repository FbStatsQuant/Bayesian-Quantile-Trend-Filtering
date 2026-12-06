# T32 R2 council task: FIXES ONLY (owner rule T23; `theory/T21_Natural_Prior/COUNCIL_BRIEF.md`)

You are one of three independent reviewers: Fable (CW), Astra and Neon. You are blind to the others; never open another reviewer's `rounds/R2/council_*.md`. Follow COUNCIL_BRIEF and apply its "Round 2 onward" scope in full. This is round 2 of at most 3.

## What you review
- `theory/T32_Joint_Random_Lambda_Proof/rounds/R2/merged.tex` (17 pp) and its PDF.
- `rounds/R2/unification.md`:
  - §3 is the changed-line table against `rounds/R1/merged.tex`;
  - §2 lists six pieces of wording that are the merge's own;
  - §7 lists the pre-council corrections.
- The fixes as ordered: `rounds/R1/rulings.md` X1–X11, with the council claims each one cites.
- Context: `rounds/R2/sweep.md`, W16 (`writing/W16_Theorem1_Proof/THEOREM1_PROOF.tex`), T-11 at cf5d81e, and the paper at 4257cdc.

## Your job
1. **For each of X1–X11:** RESOLVED or NOT RESOLVED. If NOT RESOLVED, add a claim stating exactly what is still wrong.
2. **Fix-introduced claims, confined to the changed ranges.**
   - **The X1 justification paragraph (l.390–404).** Check it in full against W16:
     - do the eleven thresholds T1–T11 match W16 l.704, and is each free of τ?
     - is the bound x ≤ X_n = 4C'_1 d_n used correctly, and do the eventuality rates hold?
     - is the list of places where τ enters complete?
     - are the six merge-own wording items correct?
   - **Two sweep flags that sit in the judge's exact wording.** Rule on each as a fix-introduced claim if you find a real inconsistency:
     - **F3 (l.389):** "only through" names three ways τ enters, while the paragraph lists four;
     - **F4 (l.467, l.598):** "confirmed by the R1 council and judge" against the header (l.75) and check-list intro (l.589), which say nothing is reviewed.

   Label each such claim "fix-introduced" and give its line.
3. **No new issues on material reviewed in R1** outside the changed ranges. Note anything else in one line under "Outside scope (not a claim)".

## Output
Write `theory/T32_Joint_Random_Lambda_Proof/rounds/R2/council_<you>.md`, with claim IDs prefixed F, A or N. Include:
- the X1–X11 table;
- the fix-introduced claims;
- the outside-scope lines;
- a 3-line verdict that says whether Theorem J is ready for sign-off.

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. LaTeX only.
- Write only your review file.
- **Never run git push; commit nothing to origin; send changes to the Theory head.** Do not commit at all.
- Effort high. On a usage limit, wait for the reset; never switch provider.
