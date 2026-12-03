# T21 B1 R1 merge task (standing Fable proposer; T23; Sol rated COMPATIBLE)

Paths are relative to the repo root. Read the latest commit.

Sol rated the two blind B1 proposals **COMPATIBLE** (`rounds/B1/R1/divergence_sol.md`). Under T23 you, the Fable proposer, merge them. **The blindness rule is lifted:** read `rounds/B1/R1/proposal_astra.tex` in full. Do not open anything under `rounds/B2/`.

## Inputs
- `rounds/B1/R1/proposal_fable.tex` (yours) and `rounds/B1/R1/proposal_astra.tex`.
- `rounds/B1/R1/divergence_sol.md`: the item ratings, the **five conflicts**, and the council checklist (your B1–B11 plus Astra's single-proposer items).
- `rounds/B1/R1/PROPOSAL_TASK.md`, `PHASE_A_FINAL.tex`, `hq/T21_menu/PLAN_FINAL.md` (D4 as revised), and the frozen T-11 text at cf5d81e.

## What to do
1. **Write one document,** `rounds/B1/R1/merged.tex` with its PDF. Follow the PROPOSAL_TASK structure:
   - the ledger;
   - KP;
   - Theorem III;
   - the verification;
   - necessity;
   - the decision sheet.
2. **Resolve each of Sol's five conflicts explicitly.** For each one, say which version you adopt and why, or state both with their scopes.
   - **KP budget:** the actual window mass, or the stronger exponential budget.
   - **The meaning of "genuinely faster target":** give every failure label its precise trigger range.
   - **Item 5:** the reason it fails.
   - **Item 6:** the endpoint of its window verification.
   - **P4 below the KP threshold:** Astra's KP-failure result and its pure-rate construction at b_K = C₃ + 3/4.
3. **Keep honest labels.** A claim proved by only one proposer is tagged "single-proposer (Fable)" or "single-proposer (Astra)". EXISTING items carry their T-11 or Phase A label and are not strengthened.
   - **The envelope citation.** The pointwise display inside the proof of T-11 lem:under(ii) is used as a bound. Say so explicitly, and keep the fallback that relies on the lemma's statement alone.
4. **Independent-check list.** Include Sol's council checklist, with one row per single-derivation NEW claim. Do not mark any of your own steps as checked.
5. **Write `rounds/B1/R1/unification.md`,** at most two pages. It covers:
   - each conflict and how it was resolved;
   - every label change against either proposal;
   - the check list.

## Rules
- σ fixed. General A/B noise. Never assume ALD-generated data. Learned σ is out of scope.
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. LaTeX only: pdflatex, run twice.
- Write ONLY `rounds/B1/R1/merged.tex`, its PDF, and `rounds/B1/R1/unification.md`.
- **Never run git push; commit nothing to origin; send changes to the Theory head.** Do not commit at all.
- Effort high. On a usage limit, wait; never switch provider.
- Never cite Padilla Lemma 19 or Lemma 24 as valid.

Finish your final message with the merged KP, Theorem III in one line, the conflict resolutions in one line each, and the check list.
