# T32 R1 merge task (original CT Fable proposer; T23; Sol rated COMPATIBLE)

Sol rated the two proposals **COMPATIBLE** (`rounds/R1/divergence_sol.md`). The blindness rule is lifted: read `rounds/R1/proposal_astra.tex` in full.

## What to do
1. **Write one document,** `rounds/R1/merged.tex` with its PDF, combining the best of both proposals. It must contain:
   - Theorem J;
   - the truncated-product lemma;
   - properness and measurability, with the factor $(\lambda/2)^m$;
   - the random-λ sup-norm lemma;
   - Lemma cond and Lemma gap;
   - the transfer and union-bound step;
   - the constants and the onset.
2. **Resolve Sol's three conflicts explicitly:**
   - **Scope of κ.** State the theorem for the task's common κ. Keep level-specific $\kappa_j$ only as a one-line remark, or state the general form with the common κ as the headline. The headline must match the task.
   - **Common-constants illustration.** It must not equate the working scales $\sigma_{0j}$, which the task allows to differ.
   - **Lemma cond label.** Give one consistent provenance. If the inequality is the paper's `pf:lem:cond` with only the posterior replaced, label it EXISTING, adapted, and say what changed in one sentence.
   - **Onset dependence.** State exactly what $n_0$ depends on. If Theorem 1's onset could depend on τ, say so as a stated dependence; do not hide it.
3. **Keep honest labels.**
   - Tag single-derivation NEW claims "single-proposer (Fable)" or "single-proposer (Astra)".
   - Carry Sol's council check list.
   - Never mark your own steps as checked.
   - Keep `cor:tv` only if a step of the proof uses it. Otherwise move it to a one-line "further remarks" section, not claimed.
4. **Write `rounds/R1/unification.md`,** at most two pages. It must record each conflict and its resolution, every label change, and the check list.

## Rules
- Fixed σ₀ only. Theorem 2 is out of scope. Never assume ALD-generated data.
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. LaTeX only: run pdflatex twice.
- Write ONLY `rounds/R1/merged.tex`, its PDF and `rounds/R1/unification.md`.
- Do not edit `paper/`.
- **Never run git push; commit nothing to origin; send changes to the Theory head.** Do not commit at all.
- Effort high. On a usage limit, wait; never switch provider.
