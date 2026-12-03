# T21-APPX-1 R1 council task: EXHAUSTIVE (owner rule T23; `theory/T21_Natural_Prior/COUNCIL_BRIEF.md`)

You are one of three independent council reviewers: Fable, Astra and Neon. You are blind to the others; never open another reviewer's `council_*.md`. Follow `COUNCIL_BRIEF.md` for the rules and the output format. **Round 1 is EXHAUSTIVE: it is the only round in which new issues on this material can be raised.**

## What you review
- `theory/T21_Natural_Prior/appendix_design_checks/rounds/R1/merged.tex` (20 pp) and its PDF. This is an appendix-ready verification of the T21 assumptions on the paper's Gaussian, mixed-normal and Beta simulation designs: A/B in unit-scale form; V* ≤ V̄; (T)(H, t); (M).
- `rounds/R1/unification.md`, including the recompute list C1–C19 and the pre-council corrections.
- **Context:**
  - the two blind proposals and `divergence_sol.md`, `sweep.md`;
  - `communications/requests/2026-12-03_R01_design_assumption_checks.md`;
  - the paper's `simulations.tex`, `appendix_assumptions.tex` and `theory.tex`;
  - the generator files;
  - `theory/T21_Natural_Prior/PHASE_A_FINAL.tex` (Lemma 4, Def. 3, Lemma 2(f));
  - the frozen T-11 text at cf5d81e;
  - `hq/T21_menu/FELIPE_IDEAS_2026-12-03.md:70–75` (names);
  - `hq/OWNER_RULES.md` O16.

## Your job
1. **A full review of the whole document.** Check:
   - every table entry, constant, proof and citation;
   - every label;
   - the scope rules: never assume ALD data; k = 0 is informational only; the summary paragraph must not imply that the paper's own configuration (learned σ, untruncated Gamma) is covered;
   - the names (support condition; lower-tail condition at level H or in its strong form).
2. **The recompute list.** Your check table must have **one row for every item C1–C19**: either "recomputed-correct" or a claim ID. Recompute the numbers by hand; no interpreters.
   - **Primary assignments, which come in addition to everyone covering every row:**
     - Astra recomputes the Fable-only items C1–C13 in full;
     - Fable recomputes the Astra-only items C14–C18 in full;
     - Neon spot-checks at least one numeric entry in each of C1–C18;
     - all three cover C19 (the numbers first evaluated in the merge).
3. **The Notes for WD (W1–W9).** Each paper-wording claim must be correct: for example W1 (l.57, "B fails for b < 1" is FALSE), W3 (outward rounding) and W5 (45.2).

## Output
Write `theory/T21_Natural_Prior/appendix_design_checks/rounds/R1/council_<you>.md`, with claim IDs prefixed F, A or N. It contains:
- the claims, in the brief's format;
- the C1–C19 check table;
- a W1–W9 verdict line for each note;
- a 3-line verdict.

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. LaTeX only.
- Write only your review file.
- **Never run git push; commit nothing to origin; send changes to the Theory head.** Do not commit at all.
- Effort high. On a usage limit, wait for the reset; never switch provider.
