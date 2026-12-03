# T21 R1 merge task: the original Fable adviser (OWNER_RULES T23; Sol rated COMPATIBLE)

Paths are relative to the repo root (git, branch main). Read the latest commit.

Sol rated the two blind proposals **COMPATIBLE** (`rounds/R1/divergence_sol.md`). Under T23 the original Fable adviser, which is you, merges them into one round-1 document. **The blindness rule is now lifted:** read both proposals in full.

## Inputs
- `rounds/R1/proposal_fable.tex` (yours) and `rounds/R1/proposal_astra.tex`.
- `rounds/R1/divergence_sol.md`: the item ratings, the **conflicts list** (6 items) and the **C1–C7 coverage table**.
- `rounds/R1/H2_QUESTIONS.md`: the hand-off H2 questions from Engineering's audit via HQ (Q1, Q5, Q3), the G-L flag, and HQ's ruling on D4.
- `hq/T21_menu/PLAN_FINAL.md`: D1–D8 and §2. **D4 is as revised by HQ on 12-03:** the prior may depend on n and k only through explicit, fixed, known functions, such as the n^r scale, n^{r−1/2} or n log(en); it has no constant that depends on the noise law or on V*; its default constants are fixed; the user sets nothing.
- The frozen T-11 text: `git show cf5d81e:theory/T11_Random_Lambda/WRITEUP.tex`.

## What the merged document must do
1. **One document, with the structure of PLAN_FINAL §2:** the ledger; the assumption set; Theorem I (EXISTING, with labels); Theorem II (NEW, full proof); necessity; verification of items 1–6 and the negative controls; the decision sheet.
2. **Resolve each of Sol's six conflicts explicitly.** For each one, say which version you adopt and why, or state both with their scopes.
   - **Theorem II.** State the hypothesis and the class so that both the fixed-H form (Λ3S(H) with explicit C_S, general t_n) and the default form (Λ3S^∞, every fixed H) are covered, with their exact quantifiers.
   - **D4 and a finite exponent.** Use HQ's revised D4 wording **as given; do not propose a new wording.** State precisely the status of a prior with exponentially small sub-floor mass: it is covered only for H < b, and the exponent is a fixed number, not a constant that depends on the noise. Its guarantee is conditional on the class.
   - **The labels of prop:N, cor:N and ramp-Pareto.** Keep every label honest. A claim that only one proposer proved stays "NEW, PROVED, pre-review, single-proposer". The council checks it.
   - **Provenance.** EXISTING vs NEW: be consistent, and give the T-11 label for every EXISTING conclusion.
3. **Keep Astra's NEW material with Astra's labels:** the Laplace witness, which is strictly D4-compliant, and the log-uniform verification.
4. **Add a section "H2 questions (for the council and the judge)"** that answers Q1, Q5 and Q3 of `H2_QUESTIONS.md`, each with a label.
   - Q1: raw λ ⊥ σ versus ψ = σλ ⊥ σ when σ is learned.
   - Q5: does κ = 10⁻⁴ apply to raw λ or to σ₀λ?
   - Q3: P3's default β and its coordinates.
   - Say which T-11 result covers each option, if any, and what remains OPEN. The judge's ruling fixes the product's default.
5. **G-L.** Flag any statement about learned σ with a soft floor as out of round-1 scope (D2), give it a label (OPEN), and keep it out of Theorem II.
6. **The independent-check list (D7).** Copy Fable's C1–C7 with Sol's coverage column. Add every other NEW claim that only one proposer proved:
   - prop:N and cor:N;
   - the ramp-Pareto masses;
   - the P4 window bound;
   - the Laplace witness;
   - the log-uniform window.
   The council checks these. **Do not mark any of your own steps as checked.**
7. **Label rules.** Use PROVED / COND / OPEN / FALSE, all PRE-REVIEW. Mark every result EXISTING or NEW. Every EXISTING item gives its T-11 label, compared against cf5d81e. Do not strengthen any frozen statement.

## Fixed scope (unchanged)
- σ fixed. General A/B noise. Never assume ALD-generated data, not even in a remark.
- Headline rate only (D2). Any hard floor must be tuning-free (D4).
- Necessity per D3: τ = ½ scope, no window-necessity claim under A/B.
- Never cite Padilla Lemma 19 or Lemma 24 as valid.

## Rules
- **No R or Python of any kind**, not even a version check. LaTeX only: `pdflatex`, run twice.
- Write ONLY these files:
  - `theory/T21_Natural_Prior/rounds/R1/merged.tex`, with its PDF;
  - `theory/T21_Natural_Prior/rounds/R1/unification.md`, at most two pages: each conflict and how you resolved it, each H2 answer, every label change against either proposal, and the independent-check list.
- **Never run git push; commit nothing to origin; send changes to the Theory head.** Do not commit at all.
- Effort high. On a usage limit, wait; never switch provider.

Finish your final message with: the merged Λ3S and (T), stated exactly; the Theorem II statement; the H2 answers in one line each; and the independent-check list.
