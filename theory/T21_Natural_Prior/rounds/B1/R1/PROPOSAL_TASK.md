# T21 Track B1, Round 1: the key property KP and the faster rows at fixed σ (Theory head; OWNER_RULES T23)

Paths are relative to the repo root (git, branch main). Read the latest commit.

You are one of the two **standing T21 proposers** (Fable, Astra). Write your **own** proposal, **blind to the other**: never open the other proposer's files under `rounds/B1/`. A fresh Sol then rates divergence. After that, the Fable proposer merges, or a fresh Fable arbiter rules. A blind council (Fable, Astra, Neon) and an independent judge follow.

**Round 1 is EXHAUSTIVE.** The council review of this round is the only one in which new issues can be raised; later rounds rule on fixes only. Make every statement precise now.

## Base
- **Phase A, settled** (R2 judge, `rounds/R2/rulings.md`):
  - `rounds/R2/merged.tex`, or `PHASE_A_FINAL.tex` once it is committed (the same mathematics; check-status labels only);
  - Theorem I (hard floor), Theorem II (soft floor), Λ0, Λ1, Λ3H, Λ3S, (T), and menu items 1–6;
  - R1 Remark 9 ("the oracle form") of `rounds/R1/proposal_fable.tex`, an unclaimed observation: Theorem II's argument does not use the floor order of the target.
- **The frozen T-11 text**, read with `git show cf5d81e:theory/T11_Random_Lambda/WRITEUP.tex`:
  - thm:A, with its conditions (L4a) and (L4b), and tab:rates;
  - cor:A2, cor:A2P4, prop:tlg(c), prop:B, rem:kappaV;
  - lem:under, lem:lr, lem:shell, lem:local, lem:den;
  - the open items O1 and O4.
- `hq/T21_menu/ASSUMPTION_TRACKER.md`. Its KP row gives the draft: beyond the target dimension, ∫_{K(λ)>Ax} e^{I_n(λ)} G_n(dλ) ≤ e^{−(C_D+B+1)x}, with Λ2 and Λ3 as its two halves.
- `hq/T21_menu/PLAN_FINAL.md`: D1–D8, with D4 as revised (including the learned-σ clause), and D6 (novelty).

## Target (HQ ruling)
**"KP ⇒ faster rows" at fixed σ₀, with KP verified for P4 and its D4 status stated honestly.**

## What your proposal must contain
1. **Ledger for the faster rows.** For each step of thm:A at a comparison penalty λ* above the floor order (lem:den, lem:local, lem:shell, lem:under, lem:lr), give the property of the prior it uses. Say exactly where (L4a) or (L4b) enters, and why A/B alone does not control the under-smoothing penalties.
2. **KP, stated precisely.** Give quantifiers, constants and events. The prior is stated on σ₀λ (or on K(λ)). Say:
   - how KP relates to Λ2 = (L4a), to Λ3H/Λ3S, and to (L4b);
   - whether KP is a pure prior condition, or depends on the noise or on the class (through which constants).
   If the honest answer is that any condition sufficient under A/B alone must carry a noise-dependent constant, say so and prove it, or label it OPEN.
3. **Theorem III (NEW): KP ⇒ the oracle inequality of thm:A** at admissible comparison penalties λ*. It holds uniformly over A/B (and over A/B ∩ (T) if a soft floor is used), at the working order k, with V* ≤ V̄.
   - Give the corollary rows of tab:rates that follow: the Sobolev class n^{−2r/(2r+1)}; small V* (row (b), with its κV* side condition per rem:kappaV); polynomials.
   - Give a full proof, reusing T-11 lemmas **as stated at cf5d81e** and citing their labels.
4. **Verification.**
   - **P4** (the capped Gamma on K): does it meet KP, and at which Gamma rate b_K? Is that rate free of the noise (D4)? Compare with cor:A2P4: its fixed-rate threshold b ≥ b*(k, f̲), and the growing-rate version that pays a factor and has a large onset.
   - **P2, P3, log-uniform, and items 5 and 6:** state for each whether KP holds, or why it fails (prop:tlg(c): a polynomial tail in K), with labels.
   - Say what remains COND on (L4b).
5. **Necessity (stretch, D6).** Is KP close to necessary for the faster rows under A/B? This could be a counterexample prior that fails KP and fails the faster rows, or a reason it cannot be necessary. Label it OPEN if it is not settled.
6. **A decision sheet for Felipe,** one page:
   - Theorem III;
   - KP in one line;
   - one row per prior, with its label;
   - the D4 status of KP-satisfying priors;
   - what stays COND or OPEN.

## Fixed scope
- σ fixed. General A/B noise. Never assume ALD-generated data.
- Working order k only; O4 (rougher truths) is out of scope. Learned σ is out of scope (Track B2 handles it).
- Labels PROVED / COND / OPEN / FALSE, PRE-REVIEW. EXISTING items carry their T-11 or Phase A label and must not be strengthened.
- Never cite Padilla Lemma 19 or Lemma 24 as valid.

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. LaTeX only: pdflatex, run twice.
- Write ONLY `theory/T21_Natural_Prior/rounds/B1/R1/proposal_<you>.tex` and its PDF. `<you>` is `fable` or `astra`.
- **Never run git push; commit nothing to origin; send changes to the Theory head.** Do not commit at all.
- Effort high. On a usage limit, wait for the reset; never switch provider.

Finish your final message with:
- KP, stated exactly;
- Theorem III in one line;
- the label of each prior;
- the D4 status of KP-satisfying priors.
