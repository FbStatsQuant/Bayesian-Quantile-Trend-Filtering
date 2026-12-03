# T21-APPX-1 R2 council task: FIXES ONLY (owner rule T23; `theory/T21_Natural_Prior/COUNCIL_BRIEF.md`)

You are one of three independent reviewers: Fable, Astra and Neon. You are blind to the others; never open another reviewer's `rounds/R2/council_*.md`. Follow `COUNCIL_BRIEF.md`, applying its "Round 2 onward" scope in full.

## What you review
- `theory/T21_Natural_Prior/appendix_design_checks/rounds/R2/merged.tex` (23 pp) and its PDF.
- `rounds/R2/unification.md`:
  - §4 is the changed-line table against `rounds/R1/merged.tex`;
  - §7 lists the pre-council corrections;
  - the recompute rows C20 and C21 are new.
- The fixes ordered, X1–X20: `rounds/R1/rulings.md`, with the council claims each fix cites in `rounds/R1/council_*.md`.
- Context: `rounds/R2/MERGE_NOTES.md` (items 1–5) and `rounds/R2/sweep.md`.

## Your job
1. **Rule on each fix X1–X20:** RESOLVED, or NOT RESOLVED. If NOT RESOLVED, give a claim stating exactly what is still wrong against that ruled issue.
2. **Fix-introduced claims, confined to the changed ranges.** Check each of the following in full and **recompute by hand**:
   - X1: Prop. D12(a), (c) and (d), including the CLT boundary argument;
   - X2: Lemma D5(e), the exact mixed-normal upper margin, the sharper lower bound, and every mixed-normal entry and dagger in Table 3 (C20);
   - X4: the fourth-derivative identity and the bound m̃₄ at k = 3 (C21);
   - X12: the γ₀ = 0.31342 certificate (operands 0.2726344 and 0.2725938) and the four Beta cells 0.881017, 0.514063, 0.254146, 0.200041;
   - the stale-restatement updates listed in unification.md, and the H1 status lines (r:52, r:533).

   Label each such claim **"fix-introduced"** and give the changed line it sits on.
3. **Raise NO new issues on material already reviewed in R1**, outside the changed ranges. Anything you notice there goes in one line under "Outside scope (not a claim)".

## Output
Write `theory/T21_Natural_Prior/appendix_design_checks/rounds/R2/council_<you>.md`. Prefix your claim IDs with F, A or N. It must contain:
- the X1–X20 table;
- the fix-introduced claims;
- the recompute verdicts for X1, X2 (C20), X4 (C21) and X12;
- any outside-scope lines;
- a 3-line verdict that says whether the document is ready for WD.

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. LaTeX only.
- Write only your review file.
- **Never run git push; commit nothing to origin; send changes to the Theory head.** Do not commit at all.
- Effort high. On a usage limit, wait for the reset; never switch provider.
