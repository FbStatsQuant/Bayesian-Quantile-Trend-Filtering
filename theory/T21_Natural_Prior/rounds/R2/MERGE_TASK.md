# T21 R2 merge task: the standing Fable proposer (T23; Sol rated COMPATIBLE)

Paths are relative to the repo root (git, branch main). Read the latest commit.

Sol rated the two blind R2 fixes **COMPATIBLE**: 9 LOW, 9 COMPATIBLE, 0 EXTREME (`rounds/R2/divergence_sol.md`). Under T23 you merge them, as the original Fable adviser of this round. **The blindness rule is lifted:** read `rounds/R2/fix_astra.{tex,md}` in full.

## Inputs
- `rounds/R2/fix_fable.{tex,md}` (yours) and `rounds/R2/fix_astra.{tex,md}`.
- `rounds/R2/divergence_sol.md`, which has five parts you need:
  - fix-by-fix ratings;
  - **conflicts and discrepancies** (X1 envelope convention; X2 early conditional draw; X4/X9 ramp-Pareto default; and the others listed);
  - **NEW statements and the minimal-fix test**;
  - **edits beyond the ordered fixes**;
  - overall rating.
- **`rounds/R2/MERGE_NOTES.md` items 1–3. These bind you:**
  1. HQ's revised D4, including the learned-σ clause. Quote it verbatim wherever the text quotes D4.
  2. κ is a fixed default that the user never sets.
  3. **HQ's minimal-fix principle.** Keep a NEW result only if an X-item needs it, and move the rest to a "Deferred results" appendix list. X18 stays a labelled sketch. α = 1 and the log-uniform point mass are kept.
- `rounds/R1/rulings.md` §2 (X1–X18) and §4. This is the full scope of R2.

## What to do
1. **One merged document:** `rounds/R2/merged.tex` plus its PDF, starting from `rounds/R1/merged.tex`. Apply X1–X18 by choosing, for each fix, the better of the two versions, or combining them. Resolve every conflict that Sol lists, explicitly.
   - **X1:** choose one envelope convention and state it consistently.
   - **X2:** both the prior and the conditional draw get the early-index branch.
   - **X4/X9:** α = 1 (HQ, MERGE_NOTES 3).
2. **Apply the minimal-fix test to every NEW statement.** Use Sol's table as the starting point.
   - **Keep:** the half-mean Gamma estimate and one onset bound (X5(a)); Lemma 2(f) (X10); both counterexamples of Prop. R2.3 (X11); the fixed-floor trichotomy with its equality witnesses (X12).
   - **Defer, one line each, unreviewed and not claimed:** the arbitrary-fraction generalisation (X5) and the every-H coverage (X12, which the judge marked optional).
   - **Defer or remove:** any expository or mathematical extra that Sol lists under "edits beyond the ordered fixes", unless an X-item needs it. This includes the A5 rare-outlier example, the expanded denominator reasoning, and the extra calibration consequences. Keep only what the fix requires.
   - **Editorial:** banners, process notes and layout are allowed only as needed to keep the decision sheet on p. 1. Mark them as editorial.
3. **Write `rounds/R2/unification.md`**, at most two pages, with four parts:
   - each X-item: the source chosen (Fable, Astra or combined) and its line range in `rounds/R2/merged.tex`;
   - each Sol conflict and how it was resolved;
   - each NEW statement: kept (for which X-item) or deferred;
   - the list of every changed line range relative to `rounds/R1/merged.tex`. The R2 council checks only those ranges, plus the R1 issues.
4. **Change nothing else.** Material reviewed in R1 stays as it was, except where an X-item changes it. Do not upgrade any label. Never mark one of your own steps as checked.

## Rules
- σ fixed, general A/B noise, never ALD-generated data. G-L stays OPEN, and so does ψ = σλ.
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. LaTeX only: pdflatex, run twice.
- Write ONLY `rounds/R2/merged.tex`, its PDF, and `rounds/R2/unification.md`.
- **Never run git push; commit nothing to origin; send changes to the Theory head.** Do not commit at all.
- Effort high. On a usage limit, wait; never switch provider.
- Never cite Padilla Lemma 19 or Lemma 24 as valid.

Finish your final message with:
- the kept/deferred list;
- the conflict resolutions, one line each;
- the changed-line ranges.
