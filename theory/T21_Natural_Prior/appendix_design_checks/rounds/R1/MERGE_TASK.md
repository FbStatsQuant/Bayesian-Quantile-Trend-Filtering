# T21-APPX-1 R1 merge task (standing Fable proposer; T23; Sol rated COMPATIBLE)

Paths are relative to the repo root. Read the latest commit.

Sol rated the two blind proposals **COMPATIBLE** (`appendix_design_checks/rounds/R1/divergence_sol.md`), with no incompatible verdict in any of the 66 cells. Under T23 you, the Fable proposer, merge them. **The blindness rule is lifted:** read `proposal_astra.tex` in full.

## Inputs
- `appendix_design_checks/rounds/R1/proposal_fable.tex` (yours) and `proposal_astra.tex`.
- `appendix_design_checks/rounds/R1/divergence_sol.md`: the 16 item ratings, the conflicts, the recompute list (your C1–C12 plus the distinct derivations), and the note on l.57 blindness.
- `appendix_design_checks/rounds/R1/PROPOSAL_TASK.md`, the CD note, `paper/sections/appendix_assumptions.tex`, `paper/sections/simulations.tex` and `PHASE_A_FINAL.tex`.

## What to do
1. **Write one appendix-ready document,** `appendix_design_checks/rounds/R1/merged.tex` with its PDF. It has:
   - the design specs, with citations;
   - one table per assumption (A/B, V* ≤ V̄, (T)(H, t), (M)) across design × family × τ;
   - short proofs or citations;
   - the appendix summary paragraph;
   - a separate section "Notes for WD", for the paper wording points. Do not edit `paper/`.
2. **Resolve each of Sol's conflicts explicitly:**
   - **The engineering σ₀:** 0.15 for DC1/E-21 against the SF oracle values 0.133030/0.132993. Cite each source, and say which σ₀ each constant uses, or state the constants as functions of σ₀.
   - **The printed margin-table labels and the outward-rounded replacements:** say which printed entries are analytic and which are numerical estimates, and give the admissible replacements.
   - **The primary constants for (T), (M) and the variation bounds:** choose one primary form for each, sharp or simple, and keep the other as an alternative only if it adds value.
   - **The supplemental k:** k = 0 against k = 3. The headline is k = 2; cover the supplemental orders briefly, as one section.
3. **Apply the minimal principle.** Keep every constant and proposition that a table entry needs. Material that no table needs goes into a short "further remarks" section, or is dropped.
4. **Labels.** Each entry carries PROVED / COND / OPEN / FALSE, PRE-REVIEW. Grid values are labelled "numerical estimate". Tag any single-derivation number or proposition "single-proposer (Fable)" or "single-proposer (Astra)".
5. **The recompute list for the council.** Carry Sol's full list. Never mark your own steps as checked.
6. **Write `appendix_design_checks/rounds/R1/unification.md`,** at most two pages, covering:
   - each conflict and its resolution;
   - each number that changed against either proposal;
   - the recompute list.

## Rules
- Never assume ALD-generated data. ℙ is the true law of y.
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. All values come by hand or from cited sources. LaTeX only: pdflatex, run twice.
- Write ONLY `merged.tex`, its PDF and `unification.md` in `appendix_design_checks/rounds/R1/`.
- **Never run git push; commit nothing to origin; send changes to the Theory head.** Do not commit at all.
- Effort high. On a usage limit, wait; never switch provider.

Finish your final message with:
- the conflict resolutions, one line each;
- the primary constants for each family;
- the recompute list;
- the notes for WD.
