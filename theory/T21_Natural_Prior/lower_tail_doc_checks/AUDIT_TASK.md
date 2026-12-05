# T21-LT-CHECK: assumption audit for the stand-alone Theorem 2 (lower-tail condition) document

**Origin.** Felipe gave an explicit go on Sat 2026-12-05, relayed by HQ. This is not a proof task, so T23a applies.

**Team and procedure (Felipe's rule).** One Fable 5.2 (claude-personal) and one GPT-6.2 Astra (codex).
1. Both audit **everything** below **independently and blind**. Neither opens the other's report until step 2.
2. Fable then reads Astra's report. Fable rules on every point where the two disagree, with a one-line reason each, in `REVIEW_LOG.md`.
3. Fable writes the final dossier.

## Purpose
WD will write a stand-alone document on **Theorem 2 (lower-tail condition)**: its assumptions, statement, proof sketch and dependence graph. Your audit checks that every assumption that document uses is either **proved** or **empirically defended** for our designs and candidate priors.

## Status of each item
Give every item exactly one status:
- **PROVED**, with source file, label and line;
- **EMPIRICAL**, with source file and the actual numbers;
- **GAP**, with what is missing. If new numbers would truly be needed, write an exact ED job request: what to compute, on which designs and at which settings. Do not run it.

## What must be covered
1. **Truth class.** Show $V^*=n^{r-1}\|D\theta^*\|_1\le\overline V$ for VS and S, under Gaussian, Beta and mixed-normal noise, at $k=2$ and for every $n$. Give:
   - the analytic radius;
   - the empirical support: the printed `tab:ass:tv` values (`paper/sections/appendix_assumptions.tex`) and whatever DC1 shows (`engineering/E_T21_DesignChecks/`).
2. **Likelihood conditions** for the paper's Gaussian, Beta and mixed-normal designs:
   - Assumptions A and B;
   - (T)$(H,t)$ at a fixed $\sigma_0$, including the admissible range $H>h_\tau/\sigma_0$ and both the primary and the sharper $(H,t_n)$ pairs.

   Mention (M) only as a side remark on learned $\sigma$. Add one paragraph on what generalises beyond the exact designs.
3. **Prior conditions** for the two candidates:
   - **P5:** $\mathrm{Gamma}(a_n,\,a_n/(2\ell_n))$ with $a_n=n\log(en)$;
   - **P6:** the ramp-Pareto with knee $2\ell_n$ and $\alpha=1$.

   For each, cover:
   - $\Lambda0$;
   - $\Lambda1$, with explicit $(\kappa',B_1,n_1)$;
   - the lower-tail condition **in its strong form** $\Lambda3S^\infty$;
   - the condition **at level $H$**, $\Lambda3S(H)$, via the class-free form (Lemma 2(f)).

   Also cover the linear-shape Gamma as the "at level $H$" example (Prop. R2.2).

## Sources (reuse; do not redo)
- `theory/T21_Natural_Prior/PHASE_A_FINAL.tex`: prop:v5, prop:v6, lem:forms (Lemma 2, incl. (f)), lem:T (Lemma 4), lem:ev, lem:gamlow, R2.1–R2.3.
- `theory/T21_Natural_Prior/appendix_design_checks/APPX1_FINAL.tex`. It is council-checked and signed off; its Table 8 gives the final labels.
- `engineering/E_T21_DesignChecks/`: `RESULT.md`, `dc1_tables.md`, `dc1_plots.pdf`.
- `writing/T21_Brief/ASSUMPTIONS_AND_THEOREMS.tex` (v1.2).
- `writing/W11_Compliance_Matrix/`.

## Rules
- **No interpreters** of any kind on this PC: do not invoke python, python3, Rscript or R, not even for a version check. Never log in to NOTS. LaTeX only.
- **Names:** use "Theorem 2 (lower-tail condition)", "at level $H$" and "its strong form". Never write "hard floor" or "soft floor", even though `PHASE_A_FINAL.tex` uses those internally. Use "Theorem 1 (support condition)" where Theorem 1 is meant.
- **Math:** write it in LaTeX and define every symbol.
- **Data:** never assume ALD-generated data. $\mathbb P$ is the true law of $y$.
- **Paper:** do not edit `paper/`.
- **Git:** never run git push; commit nothing to origin; send changes to the Theory head. Do not commit at all.
- **Effort and limits:** effort high. On a usage limit, wait; never switch provider.

## Output (all in `theory/T21_Natural_Prior/lower_tail_doc_checks/`)
- Step 1: `report_fable.md` and `report_astra.md`, the raw independent audits. Each contains:
  - the assumption × design/prior × status × source table;
  - the justifications;
  - the GAP list.
- Step 2: `REVIEW_LOG.md`, written by Fable. One row per disagreement: point | Fable | Astra | ruling | one-line reason.
- Step 3: `CHECK_DOSSIER.md`, written by Fable.
  - First, one table: assumption × design/prior × status × source.
  - Then short justifications.
  - Then the GAP list with any proposed ED jobs.
  - It must be ready for WD's writer to use in the appendix.
