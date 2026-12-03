# T21-APPX-1, Round 1: verify the T21 noise and truth assumptions on the paper's simulation designs (Theory head; OWNER_RULES T23)

Paths are relative to the repo root (git, branch main). Read the latest commit.

**Origin.** Felipe, in the CD discussion, verbatim: "all of these sanity checks of these assumptions on normal, mixture and beta must be somewhere written down as we will need it for appendix". HQ assigned this as task T21-APPX-1. It is the only exception to the current Theory pause.

You are one of two proposers, Fable or Astra. Write your **own** proposal, **blind to the other**: never open the other proposer's files under `appendix_design_checks/rounds/`. After the proposals come Sol's divergence rating, then a merge or arbiter step, a summary-vs-statement sweep, a blind council (Fable, Astra, Neon) and an independent judge.

**R1 is exhaustive.** The council review in this round is the only one in which new issues can be raised.

## Read first
1. **`communications/requests/2026-12-03_R01_design_assumption_checks.md`** (CD's note).
   - It lists what already exists.
   - It gives CD's PRE-REVIEW reading. Treat that reading as a **pointer only, not verified**: re-derive everything.
2. **The exact design specs, taken from the sources and not from memory:**
   - `paper/sections/simulations.tex`, `numerical.tex`, `appendix_simulations.tex`, `appendix_assumptions.tex` (Tables `tab:ass:margins` and `tab:ass:tv`), `theory.tex` (Assumptions A and B; Theorem 1);
   - the engineering design files that generate the data (search `engineering/` and `experiments/` for the generators of the VS and S signals and of the Gaussian, mixed-normal and Beta noise).

   Record, with file:line citations:
   - the noise laws, including any dependence on the design point u (for example s(u), or b = 11 − 10u);
   - the signals f;
   - the τ levels, n and the working order(s) k;
   - the σ conventions.
3. **The T21 statements:**
   - `theory/T21_Natural_Prior/PHASE_A_FINAL.tex`: Assumptions A/B in unit-scale form; V* ≤ V̄; Def. 3, (T)(H, t), with H an exceedance level; Lemma 4 (`lem:T`), parts (a)–(d); Λ3S(H), Λ3S^∞ and Lemma 2(f);
   - the frozen T-11 text, `git show cf5d81e:theory/T11_Random_Lambda/WRITEUP.tex`: (M), `cor:A1L`, `prop:moment`, `sec:sigma`.
4. Never assume the data are ALD-generated. ℙ is the true law of y. The ALD is only the working likelihood.

## What the document must contain
For **each noise family** (Gaussian, mixed normal, Beta) and **each design** used in the paper (signals VS and S, the τ levels, n and k), give:

1. **A and B (margins).**
   - Confirm `tab:ass:margins` (L = 0.1, raw units) against the noise laws. Say which entries are analytic and which are grid estimates, and give an admissible analytic f̄ and a positive f̲ for each.
   - State the conversion to T21's unit-scale form (L/σ₀, σ₀f̲, σ₀f̄), with σ₀ explicit.
   - Note where the per-u (heteroscedastic) laws matter.
2. **V* ≤ V̄.**
   - Find which working orders k the paper and T21 actually use, with citations.
   - `tab:ass:tv` covers k = 2 only. Cover every k in use, with an analytic or cited value, or an explicit bound.
   - Say how the noise quantile curve q_τ(u) contributes.
3. **(T)(H, t) for Theorem II.** Give explicit H and t_n per design via Lemma 4.
   - **Beta:** check the actual support of y_i − θ*_i. CD's "|y_i − θ*_i| ≤ 1" is to be verified, not assumed. Then apply Lemma 4(c).
   - **Gaussian and mixed normal:** take the exact moment bound J for p = 1 + 1/(2r) at each k, then apply Lemma 4(b). Give the constants.
   - **σ₀.** State how H depends on σ₀, and what that means for Λ3S(H) (finite exponent, coverage for H < b) versus Λ3S^∞.
4. **(M), the learned-σ bridge (`cor:A1L`).** Give explicit constants per design: the H of (M), C_H, and the moment used.
5. **Tables.** One table per assumption, with rows for design × family × τ (or a compact range form) and the constants. Give short proofs or exact citations. Each entry carries a label PROVED / COND / OPEN / FALSE, marked PRE-REVIEW. A numerical grid value is labelled "numerical estimate"; its analytic admissible bound carries the label.
6. **An appendix-ready summary paragraph,** written so that WD can move it into the paper later. Do not edit `paper/`.

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. All values come by hand derivation or from cited sources. LaTeX only: pdflatex, run twice.
- Write ONLY `theory/T21_Natural_Prior/appendix_design_checks/rounds/R1/proposal_<you>.tex` and its PDF. `<you>` is `fable` or `astra`.
- **Never run git push; commit nothing to origin; send changes to the Theory head.** Do not commit at all.
- Effort high. On a usage limit, wait for the reset; never switch provider.
- Never cite Padilla Lemma 19 or Lemma 24 as valid.

Finish your final message with:
- the design specs you found (with citations);
- the k values covered;
- the H and t_n per family;
- the constants of (M) per family;
- every place where you disagree with CD's reading.
