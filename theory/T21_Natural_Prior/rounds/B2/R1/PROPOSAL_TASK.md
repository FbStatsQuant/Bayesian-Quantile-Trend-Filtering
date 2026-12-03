# T21 Track B2, Round 1: a prior on ψ = σλ with σ learned, a unit-equivariant default (Theory head; OWNER_RULES T23)

Paths are relative to the repo root (git, branch main). Read the latest commit.

You are one of the two **standing Track-B2 proposers**, Fable or Astra. The Theory head spawned you under P7. Write your **own** proposal, **blind to the other**:
- never open the other B2 proposer's files under `rounds/B2/`;
- never open anything under `rounds/B1/`, which is a separate track.

After the proposals, a fresh Sol rates the divergence. Then B2's Fable proposer merges, or a fresh Fable arbiter rules, and a blind council and an independent judge follow.

**Round 1 is EXHAUSTIVE.** This council review is the only one in which new issues can be raised; later rounds rule only on fixes. Make every statement precise now.

## The question
**Product default.** The product currently states its prior on **raw λ independent of σ**, with κ = 10⁻⁴ on raw λ. This is T-11 cor:A1L's object, and the only form a theorem covers.

**The cost.** It is a type-1 gap recorded in PLAN_FINAL D4 (learned-σ clause): the default is **not unit-equivariant**. On data cy it acts as floor constant cκ on y.

**What B2 must decide.** Does the headline rate also hold for a prior on **ψ = σλ independent of σ**, with σ learned (inverse-Gamma), a hard floor on ψ, ψ ≥ κn^{r−1/2}, and the floor-order window on ψ? Such a prior is unit-free, so its default has the same meaning in every unit of y.

## Base
- **The frozen T-11 text,** read with `git show cf5d81e:theory/T11_Random_Lambda/WRITEUP.tex`. You need:
  - thm:AL (learned scale, floor), cor:A1L, cor:A2L;
  - prop:moment, prop:sharp, prop:B1;
  - (M);
  - sec:sigma (the reduction to unit scale at a fixed σ₀);
  - the convexity-in-1/σ step of the proof of thm:AL, its scale localization, and its common-denominator argument.
- **Phase A, settled** (`rounds/R2/rulings.md`). The documents are `rounds/R2/merged.tex`, or `PHASE_A_FINAL.tex` once committed. Read them for:
  - Theorems I and II at fixed σ₀, and the H2 section (Q1, Q5 and their rulings);
  - the **X18 convexity sketch**, which is unchecked and not claimed. It says that absorbing t^m (t = 1/σ) into the scale weight preserves the convex endpoint bound, and that scale localization and the common denominator still need a new proof.
- `hq/T21_menu/PLAN_FINAL.md`: D1–D8, with D4 as revised, including the learned-σ clause.

## What your proposal must contain
1. **The model.**
   - Give the joint prior: σ ~ IG(a_σ, b_σ) independent of ψ ~ G_n, with λ = ψ/σ.
   - Write the resulting conditional prior of θ given (σ, ψ), the posterior as a mixture, and the exact change of variables. Every Jacobian goes in explicitly.
   - Compare the result with the raw-λ model of cor:A1L line by line.
2. **The ledger.** For each step of the proof of thm:AL / cor:A1L, say whether it carries over verbatim to ψ ⊥ σ, needs a modification (state it), or fails (say why). The steps are:
   - convexity in 1/σ;
   - localization of σ;
   - the denominator / evidence;
   - localization of θ;
   - the shells;
   - the moment condition (M).
3. **Theorem IV (NEW, or OPEN with the exact obstruction).** For a prior on ψ ⊥ σ satisfying Λ0, Λ1 (on ψ) and Λ3H (on ψ), with σ learned under A/B and (M), on V* ≤ V̄: the posterior contracts at the headline rate n^{−1+1/(2r)}, with tail C n^{−1/(2r)} (or whatever tail you can prove).
   - Give a full proof, reusing T-11 lemmas **as stated at cf5d81e** and citing their labels.
   - **If it cannot be proved,** give the precise failing step and either a counterexample or the label OPEN.
4. **Equivariance.** State and prove that the ψ-prior posterior for θ is equivariant under y → cy, and that the raw-λ prior's is not.
5. **Verification on ψ.** For P2, P3, P4 and the log-uniform law: check Λ1 and Λ3H on ψ, with explicit masses, and give a label for each.
6. **The sampler (remark, no new code).** Say what the Gibbs blocks become under ψ ⊥ σ:
   - the λ (or ψ) conditional;
   - the σ conditional, with its new factor;
   - the floor in the ψ coordinates;
   - ASIS.

   Write each conditional exactly, so that Engineering could implement it. Do not change any code; any product change is decided by HQ and Felipe.
7. **A decision sheet for Felipe** (one page):
   - Theorem IV and its label;
   - the default κ on ψ, and what it means;
   - the comparison with the raw-λ default;
   - the per-prior labels;
   - the gap list.

## Fixed scope
- σ learned (this is the point of B2). General A/B noise plus (M). Never assume ALD-generated data.
- Headline rate only. Faster rows with learned σ and soft floors with learned σ (G-L) are out of scope.
- Labels PROVED / COND / OPEN / FALSE, all PRE-REVIEW. EXISTING items carry their T-11 or Phase A label and must not be strengthened.
- Never cite Padilla Lemma 19 or Lemma 24 as valid.

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. LaTeX only: pdflatex, run twice.
- Write ONLY `theory/T21_Natural_Prior/rounds/B2/R1/proposal_<you>.tex` and its PDF, where `<you>` is `fable` or `astra`.
- **Never run git push; commit nothing to origin; send changes to the Theory head.** Do not commit at all.
- Effort high. On a usage limit, wait for the reset; never switch provider.

Finish your final message with:
- Theorem IV and its label;
- the ledger verdict for each step;
- the exact Gibbs conditionals;
- the per-prior labels.
