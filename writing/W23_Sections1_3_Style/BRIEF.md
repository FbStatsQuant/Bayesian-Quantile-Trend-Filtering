# W23: JASA / JRSSB Style & Cadence Revision of Sections 1–3

**Authority & Baseline:** Felipe's order of 2026-12-09 (`hq/OWNER_RULES.md` P14). Runs in parallel with W22 inside the Writing Department (`W22` owns `appendix_theory.tex`; `W23` owns Sections 1–3). Baseline commit: `65699134` (paper files as of `855ccecc`). Target journals: **JASA / JRSSB**.

## 1. Roster & Providers (ALL on Claude Personal `claude-personal`)

- **Task Lead:** One `claude-opus-5-5` on `claude-personal` (`effort: "high"`), spawned by the Writing Manager. Owns orchestration of the 3-stage pipeline, spawning the writer and workers, verifying invariants, and delivering the finished Sections 1–3 back to the Writing Manager.
- **Writer:** One `claude-fable-5-2` on `claude-personal` (`effort: "high"`), spawned by the CP Opus task lead. Owns Stage 1 (`STYLE_AUDIT.md`) and Stage 2 (writing/revising Sections 1–3, plus minor alignment of `abstract.tex` if needed).
- **Support & Verification Workers:** As many `claude-opus-5-5`, `claude-sonnet-5-5`, and `claude-haiku-5-5` workers on `claude-personal` as needed, spawned by the CP Opus task lead — for exemplar PDF passage extraction, Appendix C (`appendix_pmala.tex`) coverage auditing, label/citation verification, `latexmk` scratch builds, and a **fresh read-only CP Opus fidelity checker** for Stage 3.
- **Provider rule:** Use `claude-personal` ONLY for all W23 agents (no Claude Work, Claude Third, or other providers). On a usage limit, pause until reset (P3). No R or Python compute (LaTeX and read-only PDF/text inspection only, per E2a).

## 2. Exemplar Corpus on Disk (`literature/`)

All four exemplar PDFs are present on disk in `literature/` (third-party PDFs are gitignored; do not stage or commit them):

1. `literature/Padilla_Risk Bounds for Quantile Trend Filtering.pdf` — Madrid Padilla & Chatterjee (2022, Biometrika, 51 pp): *Risk bounds for quantile trend filtering*.
2. `literature/Brantley_2020.pdf` — Brantley, Guinness & Chi (2020, AOAS, 20 pp): *Baseline drift estimation for air quality data using quantile trend filtering*.
3. `literature/Kowal_Dynamic_Shrinkage.pdf` — Kowal, Matteson & Ruppert (2019, JRSS-B, 49 pp): *Dynamic shrinkage processes*.
4. `literature/Large Prior.pdf` — Bedoya & Li: *Large series priors for adaptive and optimal Bayesian nonparametric regression*.

The team must study Sections 1–3 of these papers directly: how they open an introduction, weave in literature naturally, pitch algorithmic structure and computational complexity in Section 2 versus appendices, and introduce theoretical assumptions, theorems, and remarks in Section 3.

## 3. Three-Stage Workflow

### Stage 1 — Comparative Style Audit (`writing/W23_Sections1_3_Style/STYLE_AUDIT.md`, no edits to `paper/` yet)
Fable (assisted by CP workers extracting relevant passages from Sections 1–3 of the exemplar PDFs) reads the exemplars alongside our `paper/sections/introduction.tex`, `paper/sections/methodology.tex`, and `paper/sections/theory.tex`, and produces `writing/W23_Sections1_3_Style/STYLE_AUDIT.md` containing:
- Concrete positive cadence patterns observed in Padilla, Brantley, Kowal et al., and Large Prior (sentence rhythm, introduction flow, methodology altitude, theorem/remark framing).
- A complete inventory of robotic, code-audit, overly defensive, or repetitive passages in our Sections 1–3, with an explicit disposition for each item: **rewrite naturally**, **trim**, or **verify present in `appendix_pmala.tex` before trimming**.

### Stage 2 — Ground-Up Prose Rewrite by Fable (CP)
- **Target files:** `paper/sections/introduction.tex`, `paper/sections/methodology.tex`, `paper/sections/theory.tex` (and `paper/sections/abstract.tex` only if minor alignment is needed). Stage working drafts in `writing/W23_Sections1_3_Style/drafts/` first and test with a scratch `latexmk` build before splicing into `paper/` through the Writing Manager.
- **Specific Felipe red flags to eliminate (and generalize across all of Sections 1–3):**
  1. **Code-audit minutiae in Section 2 complexity (`methodology.tex:178`):** The paragraph citing `$O(In + n_{\mathrm{dir}} n\log n + Sn)$` with hardcoded `$I = 2 \times 150$`, `$S$` slice evaluations, `"sorts $n+m$ breakpoints"`, and `"dense eigendecomposition of $D^\top D$ that takes $O(n^3)$ operations and $O(n^2)$ memory"` reads like an internal code audit. Rewrite at clean JASA/JRSSB methodology-section altitude: communicate the honest conceptual scaling cleanly (per-sweep linear/near-linear steps vs. precomputation — **never** claim "linear per sweep") while leaving exact iteration counts, breakpoint sorting, and precomputation mechanics in Appendix C (`appendix_pmala.tex`), after verifying Appendix C actually contains them. Also remove the redundant eigendecomposition mention from `introduction.tex:24`.
  2. **Other robotic / audit-style phrasing across Sections 1–3:** Smooth or eliminate defensive or unnatural phrasing (e.g., `"within a factor of 1.22"` in the introduction if better framed qualitatively or cleanly, `"except for one numerical safeguard on the latent draws"` in Section 2, and mechanical `"This section presents X. Section 2.1 does Y..."` boilerplate), while keeping genuine factual accuracy intact.
  3. **ALD working likelihood / misspecification repetition:** Stop repeating 4 times across Sections 1–3 that the data need not follow the asymmetric Laplace distribution. In Sections 1 and 2, refer to it naturally as the asymmetric Laplace *working likelihood* (as is standard in Bayesian quantile regression). In Section 3 (`theory.tex`), state **once, cleanly, as a theoretical strength** that contraction holds for general data distributions satisfying Assumptions A–B without requiring the working likelihood to be correctly specified (and keep any misspecification remark tight, non-defensive, and non-repetitive).

### Stage 3 — Independent Read-Only Fidelity Check & Clean Build
Before final acceptance, the CP Opus task lead spawns a **fresh read-only CP Opus fidelity checker** to diff the revised Sections 1–3 against baseline `855ccecc` and write `writing/W23_Sections1_3_Style/FIDELITY_CHECK.md`, verifying all of the following:
- Zero mathematical changes to any theorem, proposition, or assumption statement (hypotheses, conclusions, quantifiers, dependencies, constants).
- All algorithms, equations, and parameterizations remain strictly faithful to the implemented code.
- Any implementation minutiae trimmed from Section 2 are confirmed present in `appendix_pmala.tex` (do not alter `appendix_pmala.tex` unless a genuinely necessary detail was missing there, and log any such check explicitly).
- Mandatory W20 factual honesty about Section 4's earlier-sampler numerical results remains completely accurate (never imply the reported numerical results used the truncated Gamma prior).
- All `\label{...}` keys referenced elsewhere in `paper/`, `\ref`/`\eqref` targets, and `\citet`/`\citep` citations resolve cleanly; standing rule W3 honored; no asymptotic caveats; `"support condition"` (not `"hard/soft floor"`); no `"P2"`.
- Clean `latexmk -pdf -bibtex -interaction=nonstopmode main.tex` build in `paper/` (0 errors, 0 undefined references/citations, 0 multiply defined labels, no bad overfull boxes in Sections 1–3).

## 4. Parallel Coordination with W22 & Handoff to HQ

- **Strictly forbidden for W23:** Do **not** touch `paper/sections/appendix_theory.tex` (owned exclusively by W22).
- Develop in `writing/W23_Sections1_3_Style/` using scratch builds until Stage 3 is ready.
- Coordinate final splicing into `paper/`, full `paper/main.pdf` compilation, and explicit-path local git commit (`OWNER_RULES.md` E3; never `git add -A` or `git commit -a`; never push) through the Writing Manager so W22 and W23 never collide on `paper/main.pdf` or git commits.
- Once committed locally, the Writing Manager reports back to HQ (`mcp:launch:dbc7af8673d9d8e6905ef9afb599f442a5c06d5297becfd5c4bf0e49b84fcd20`) with: commit hash, page counts, summary of changes, and the Stage 3 fidelity-check verdict. HQ immediately pushes to `origin/main` and updates Overleaf online.
