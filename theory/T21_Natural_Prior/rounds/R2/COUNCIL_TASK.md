# T21 R2 council task: FIXES ONLY (owner rule T23; `theory/T21_Natural_Prior/COUNCIL_BRIEF.md`)

You are one of three independent council reviewers: Fable, Astra and Neon. You are blind to the others. Never open another reviewer's `rounds/R2/council_*.md`. Follow `COUNCIL_BRIEF.md` for the rules and the output format. **This is round 2, so the "Round 2 onward" scope applies in full.**

## What you review
- `theory/T21_Natural_Prior/rounds/R2/merged.tex` (31 pp), with its PDF, at the latest commit.
- `rounds/R2/unification.md`. §4 is the **changed-line table**. Only those ranges changed relative to `rounds/R1/merged.tex`, and §5 lists the pre-council corrections.
- **The ruled issues:** `rounds/R1/rulings.md` §2, fixes **X1–X18**, with the council claims each one cites in `rounds/R1/council_{fable,astra,neon}.md`.
- **Context:**
  - `rounds/R2/MERGE_NOTES.md`: HQ's D4 learned-σ clause, κ is not a user setting, and the minimal-fix principle;
  - `rounds/R2/sweep.md`;
  - `hq/T21_menu/PLAN_FINAL.md` D4;
  - the frozen T-11 text at cf5d81e.

## Your job
1. **For each fix X1–X18:** RESOLVED, or NOT RESOLVED. If NOT RESOLVED, add a numbered claim that says exactly what is still wrong in relation to that ruled issue.
2. **Fix-introduced claims,** confined to the changed ranges. Check every new statement in full, line by line, as you would any PROVED item: hypotheses, constants, quantifiers, and the proof or counterexample. The new statements are:
   - Lemma 2(f) (X10);
   - Lemma R2.1 and its constant c_Γ, and Prop. 16(b) second sentence and (f) (X5);
   - Prop. R2.2 (X12);
   - Prop. R2.3 and its two counterexamples (X11);
   - the early log-uniform branch and its draw (X2);
   - the ramp-Pareto kernels and weights at α = 1 (X4);
   - the H2 rulings as stated (rulings §4);
   - the verbatim D4 quotation.

   Label each such claim **"fix-introduced"** and give the changed line it sits in.
3. **NO new issues on material that was already reviewed.** That is any line outside the changed ranges, or a changed line whose content the R1 council already reviewed and the fix did not alter. The judge will rule any such claim OUT OF SCOPE. If you notice something there, mention it in one line under "Outside scope (not a claim)".
4. **Not claimed.** The §13 "Deferred results" and the X18 convexity sketch are unreviewed and not claimed. Check only that they are labelled as not claimed; do not review their mathematics.

## Output
Write `theory/T21_Natural_Prior/rounds/R2/council_<you>.md`, with your claim IDs prefixed F, A or N. It contains:
- the X1–X18 table (RESOLVED or NOT RESOLVED → claim ID);
- the fix-introduced claims, in the brief's format;
- the "Outside scope" lines, if any;
- a 3-line verdict.

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. LaTeX only.
- Write only your review file.
- **Never run git push; commit nothing to origin; send changes to the Theory head.** Do not commit at all.
- Effort high. On a usage limit, wait for the reset; never switch provider.
- Never cite Padilla Lemma 19 or Lemma 24 as valid.
