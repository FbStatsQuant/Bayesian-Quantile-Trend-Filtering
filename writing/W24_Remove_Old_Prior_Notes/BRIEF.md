# W24: Assume Truncated Prior Throughout Sections 1–3 and Remove Old Untruncated-Prior Remarks

**Authority & Baseline:** Felipe's order of 2026-12-09 (`hq/OWNER_RULES.md` P15), superseding the W20 provisional-numerics disclaimer rule for the abstract and Sections 1–3. Felipe's Overleaf edit (`dc302937`) to `paper/sections/abstract.tex` is synced into `HEAD`.

## 1. Roster & Provider

- **Writer:** Writing Manager spawns **one `claude-fable-5-2` agent on Claude Personal (`claude-personal`, `effort: "high"`)**.
- **Rules:** On a usage limit, pause until reset (P3); never switch provider or account. No R or Python compute (LaTeX and text edits only, E2a).

## 2. Exact Scope (`abstract.tex` and Sections 1–3 ONLY)

All simulations will be redone, so Sections 1–3 must assume throughout that everything uses the truncated Gamma prior \eqref{eq:hyperpriors} and contain **zero** remarks referring to an older untruncated prior or earlier sampler versions:

1. **`paper/sections/abstract.tex`:**
   - Felipe's Overleaf edit (`dc302937`) already removed the old-prior disclaimer and old simulation MSE sentences and is synced in `HEAD`.
   - **Preserve Felipe's edit:** Do **not** restore the old-prior disclaimer or the old simulation MSE numbers. Only smooth `abstract.tex` slightly if flow needs it (and if no change is needed, leave Felipe's exact text untouched).
2. **`paper/sections/introduction.tex`:**
   - Remove the entire paragraph at line 28 referencing the earlier samplers and untruncated Gamma prior (*"The numerical results of Section~\ref{sec:numerical} were obtained with earlier versions of the samplers, in which the prior of $\lambda$ is a Gamma distribution without the truncation (Appendix~\ref{app:pmala:interior}). In simulations at the five quantile levels ... at most $22\%$ larger, and ADMM has the smallest error on a smooth signal."*).
   - Because all simulations are being redone (do **not** carry over the old `22%` / horseshoe MSE numbers or cite `app:pmala:interior` in Section 1), either replace line 28 with a crisp, natural JASA/JRSSB summary of what the numerical study investigates (e.g., simulations comparing Bayesian-PMALA against the horseshoe Gibbs sampler and ADMM across quantile levels and signal shapes, alongside the air-quality and growth-chart applications — without citing old numeric ratios) or fold that smoothly into the section roadmap paragraph at line 30 so Sections 1 reads seamlessly.
3. **`paper/sections/methodology.tex`:**
   - Audit every line (including §2.1 around `eq:hyperpriors`, §2.4–§2.6, and any LaTeX `%` comments like `% W19b: prior provisional...` at line 22) and remove any mention, hedge, or stale comment suggesting the prior is provisional or that numerical results used an older untruncated prior.
4. **`paper/sections/theory.tex`:**
   - Audit every line (especially §3.5 `sec:theory-remarks`, lines 149–154) to remove any hedge or stale comment (e.g., `% W20 ... not about the code of either sampler`) referencing the old untruncated prior gap. Write directly assuming the truncated Gamma prior \eqref{eq:hyperpriors} is what the samplers run.
   - **Preserve intact** the genuine fixed-$\sigma$ vs. learned-$\sigma$ distinction in §3.5: Theorems 1 and 2 fix $\sigma$, whereas the samplers place an inverse-gamma prior on $\sigma$ — that is an active modeling choice, not the old untruncated prior.
5. **Out of scope (do NOT edit):**
   - Sections 4–5 (`numerical.tex`, `simulations.tex`, `air_simulation.tex`, `data_application.tex`, `scalability.tex`, `discussion.tex`) and all appendices (`appendix_*.tex`).

## 3. Hard Invariants

- Zero mathematical changes to theorem, proposition, or assumption statements, equations, or Algorithms 1–2.
- Preserve all `\label{...}` keys referenced elsewhere in `paper/`, follow standing rule W3 (`\citet`/`\citep`, abbreviations defined once), and maintain the W23 JASA/JRSSB prose cadence.
- Clean `latexmk -pdf -bibtex -interaction=nonstopmode main.tex` build in `paper/`: 0 errors, 0 warnings, 0 undefined/multiply defined references, 0 overfull boxes.

## 4. Deliverable & Handoff

- Record the exact file-by-file changes in `writing/W24_Remove_Old_Prior_Notes/LOG.md`.
- Commit locally with **explicit file paths only** (`OWNER_RULES.md` E3; never `git add -A` or `git commit -a`; never push).
- Message HQ (`mcp:launch:dbc7af8673d9d8e6905ef9afb599f442a5c06d5297becfd5c4bf0e49b84fcd20`) via `t3_thread_send` with the commit hash, diff summary, and page count so HQ immediately pushes to `origin/main` and Overleaf.
