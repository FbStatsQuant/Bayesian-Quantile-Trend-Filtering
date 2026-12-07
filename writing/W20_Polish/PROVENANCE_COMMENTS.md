# Provenance comments in `paper/`: inventory before arXiv upload

List only. Nothing in `paper/` was edited. Snapshot: HEAD `364b0f5e`, 2026-12-07, about 14:20 CT.

## Header

**Total: 38 provenance entries** (an entry is one comment block of consecutive `%` lines, or one comment at the end of a text line), covering **88 `.tex` comment lines and 3 R comment lines**.
- Suggestions: **34 strip**, **4 rewrite**, 0 keep among the provenance entries. The ordinary comments are summarised at the end of the table as **keep**.
- **One entry hides paper text**: `appendix_pmala.tex:131–133`, see "Unusual" below. It must be fixed, not only stripped.

| File | Provenance entries | Provenance lines | Other (ordinary) comment lines |
|---|---|---|---|
| `sections/appendix_pmala.tex` | 16 | 35 | 1 (`!TeX root`) |
| `sections/appendix_theory.tex` | 10 | 33 | 11 (rule lines `%---`/`%===`) |
| `sections/theory.tex` | 4 | 11 | 2 (`!TeX root`, rule line 96) |
| `sections/methodology.tex` | 3 | 6 | 1 |
| `sections/appendix_assumptions.tex` | 1 | 1 | 0 |
| `sections/numerical.tex` | 1 | 1 | 0 |
| `sections/scalability.tex` | 1 | 1 | 1 |
| `figures/make_spod_pmala_figure.R` | 2 | 3 | 17 |
| `main.tex` | 0 | 0 | 18 (section banners) |
| `references.bib` | 0 | 0 | 0 (no comment lines and no `@comment`. The only `note` field is `arXiv:2405.12762`, which is fine) |
| the other 8 `sections/*.tex` | 0 | 0 | 1 each (`!TeX root`) |

**How I searched.**
- `grep -nE '(^|[^\\])%'` on `main.tex` and `sections/*.tex`. This finds every unescaped `%`, both whole-line comments and comments at the end of a text line, and skips `\%`.
- Every hit was read by eye. Long lines were read in full to see where the comment starts and ends.
- `references.bib`: lines that do not start an entry or a field, plus `@comment`, `@preamble`, `note` and `annote`.
- The R script: `#` lines.
- Leftover markup: `iffalse|\fi|\todo|\note|lineno|xcolor|\color|\textcolor|begin{comment}|\marginpar|\linenumbers|\hl{|TODO|FIXME|XXX|draft`.
- Figure metadata: `strings` on the PDFs and PNGs.
- `git log -S` and `git show ded6dea2`, to find where the hidden-text bug came from.
- No R, Python or LaTeX was run.

## Table

Categories: label = department, task or round label (W18–W21, T32, T33, HQ, WD, ED, TD, E-numbers, Theorem J, council, …). path = file or repo path. hash = commit hash. code-ref = line reference into code or a spec. internal note = a ruling, a person, or "pending"/"provisional"/"not yet". "trail" means the comment sits at the end of a line of paper text: strip only from the `%` to the end of the line.

| file:line | comment (first ~100 chars) | category | suggestion |
|---|---|---|---|
| `sections/appendix_assumptions.tex:27` | `% W18: what Theorem J (paper Theorem 2) adds to the assumptions.` | label | **strip** |
| `sections/appendix_pmala.tex:15` | `% W19b: the exact truncated draw of the sampler (LAMBDA_SPEC_FOR_PAPER.md Section 3.2; rtgamma_lower).` | label, path, code-ref | **strip** |
| `sections/appendix_pmala.tex:56` (trail) | `% W21: confirmed against the joint build (JOINT_LAMBDA_SPEC.md Section 3 step 1; prox_box_sqrt.cpp:32--54…` | label, path, code-ref | **strip** (from `%` to the end of the line) |
| `sections/appendix_pmala.tex:62–64` | `% W19b: the interweaving step as the sampler runs it (LAMBDA_SPEC_FOR_PAPER.md Section 3.3 …` / `… writing/W19b_Lambda_Methodology/LOG.md` | label, path | **strip** |
| `sections/appendix_pmala.tex:79–80` | `% W21: confirmed against the joint build (JOINT_LAMBDA_SPEC.md Section 3 step 5; Joint_Sampler_Floored.R:108--113 …` | label, path, code-ref | **strip** |
| `sections/appendix_pmala.tex:93–95` | `% W19b: start, warm-up, adaptation, line draws and safeguards as the sampler runs them (LAMBDA_SPEC… (HQ ruling 3).` | label, path, internal note | **strip** |
| `sections/appendix_pmala.tex:96–101` | `% W21: the joint statements of this subsection were checked against the joint build … (engineering/E30_Joint/…; JF:203--214 …) … not reported here yet` | label, path, code-ref, internal note | **strip** |
| `sections/appendix_pmala.tex:104–106` | `% W20 (HQ ruling on W19b item 3): the warm-up is stated without a rationale. The sentence removed here ("From a start…` / `writing/W20_Polish/POLISH_LOG.md, in case Engineering confirms it.` | label, path, internal note (includes a deleted sentence) | **strip** |
| `sections/appendix_pmala.tex:107` (trail) | `% W20: the reason for the hold is Engineering's sentence (PAPER_FACTS_W20.md Section 2(b); source engineering/E13_Joint_b0/CHANGES.md:17).` | label, path, code-ref | **strip** (from `%` to the end of the line) |
| `sections/appendix_pmala.tex:116` (trail) | `% W20: cost statement from PAPER_FACTS_W20.md Section 1.` | label, path | **strip** (from `%` to the end of the line) |
| `sections/appendix_pmala.tex:131–133` | `% WD (E32 kernels review R3, 12-07): the individual-sampler ridge is always on (band_chol_ridge, K:83-92), not a retry.` / `% Joint side per ED's note at E30 final sha ab33d2c3 (JOINT_LAMBDA_SPEC.md) …` / `% plain first, ridge 1e-12*max(diag) on failure … (ED correction); frozen warm-up/ADMM step always adds the ridge.` **followed on line 133 by paper text** | label, hash, code-ref, path, internal note | **strip lines 131–132 and the comment part of 133, then restore the text**: everything on line 133 from `(iv) A non-finite $\log\alpha$ …` to `… and is never clipped.` is live paper text that is currently commented out (see "Unusual") |
| `sections/appendix_pmala.tex:140` (trail) | `% W20: run settings of the current sampler, from PAPER_FACTS_W20.md Section 3.` | label, path | **strip** (from `%` to the end of the line) |
| `sections/appendix_pmala.tex:141` (trail) | `% W21: joint production settings, JOINT_LAMBDA_SPEC.md Section 5 (engineering/E30_Joint/joint_run.R:27, 50--52).` | label, path, code-ref | **strip** (from `%` to the end of the line) |
| `sections/appendix_pmala.tex:144–145` | `% W19b (HQ ruling 4): the three extreme rows were labelled "Sec. 2"; they were run with the old prior and the old kernel …` | label, path, internal note | **strip** |
| `sections/appendix_pmala.tex:171–173` | `% W19b: this subsection used to list, as differences from the main algorithm, the pilot-fit start, the hold of lambda …` | label, internal note (edit history) | **strip** |
| `sections/appendix_pmala.tex:191–192` | `% W20 (HQ ruling on W19b item 4): the tests of the current individual sampler that passed, from PAPER_FACTS_W20.md …` | label, path, internal note | **strip** |
| `sections/appendix_pmala.tex:195–196` | `% W19b (HQ ruling): these are checks of the earlier joint sampler, whose prior has no restriction to [ell_n, infinity) …` | label, internal note ("until … replace them") | **strip** |
| `sections/appendix_theory.tex:631–642` | `% W18: proof of Theorem J (paper Theorem 2).` / `% Source: theory/T32_Joint_Random_Lambda_Proof/FINAL.tex (close-out, commit cffe127; … rounds/R2/merged.tex …` / `… the council check list.` | label, path, hash, internal note | **strip** (12 lines. Keep the `%====` rule line 630 if you like) |
| `sections/appendix_theory.tex:662` | `% W18, HQ ruling (Felipe): the four-step overview was cut here; it repeated the main-text sketch of Section 3.4.` | label, person name, internal note | **strip** |
| `sections/appendix_theory.tex:666–667` | `% T32 lem:ev (EXISTING, restated at a general scale). In this appendix its source is \eqref{pf:eq:uniform-proper}.` / `% The constant carries 2^m because the paper's integrand has lambda^m where T32's weight has (lambda/2)^m.` | label, plus a useful technical note | **rewrite** → `% Source of this bound: \eqref{pf:eq:uniform-proper}. The constant carries 2^m because the integrand has lambda^m, not (lambda/2)^m.` (or strip) |
| `sections/appendix_theory.tex:684` | `% T32 lem:tp (NEW). T32 states it for distinct laws G_{n,j}; here every level has the law G_n.` | label | **strip** |
| `sections/appendix_theory.tex:716` | `% T32 prop:proper (NEW).` | label | **strip** |
| `sections/appendix_theory.tex:736–738` | `% T32 lem:cond (EXISTING, adapted), statement and proof taken from FINAL.tex l.410-419.` / `… (pf:lem:cond of the paper at 4257cdc) was removed from the paper in W17 (commit 1fef7e3); …` | label, path, code-ref, hash | **strip** |
| `sections/appendix_theory.tex:750–752` | `% T32 lem:gap (EXISTING), statement and proof taken from FINAL.tex l.421-431, with F_{y_i} for T32's F_i.` / `… at 4257cdc … W17 (commit 1fef7e3) …` | label, path, code-ref, hash | **strip** |
| `sections/appendix_theory.tex:767–769` | `% T32 lem:sup. EXISTING part: the posterior bound, which is \eqref{pf:eq:out} divided as in … (W16 eq:out-Kn).` | label | **strip** |
| `sections/appendix_theory.tex:800–805` | `% T32 Theorem J, proof (Steps 0 to 4), with its constants (T32 eq:MC) and onset (T32 eq:n0), at the unit-scale …` / `… (signed off, commit cffe127)` / `% T33 FIX-1: …` | label, path, code-ref, hash, internal note | **strip** |
| `sections/appendix_theory.tex:866` (trail) | `% W18, TD ruling via HQ: J=1 is not covered by T32 FINAL.tex; the J=1 discussion of the constants is removed (see Section 3.4).` | label, path, internal note | **strip** (from `%` to the end of the line) |
| `sections/methodology.tex:22–23` | `% W19b: prior provisional until selection RESULT.md (the prior of lambda below is the paper's current choice;` / `% engineering/LAMBDA_SPEC_FOR_PAPER.md, Section 3.6, …` | label, path, internal note ("provisional") | **strip** |
| `sections/methodology.tex:177` | `% W20: cost of a sweep, from engineering/PAPER_FACTS_W20.md Section 1 (HQ ruling: no "linear per sweep" claim).` | label, path, internal note | **strip** |
| `sections/methodology.tex:220–222` | `% W21: Sections 2.6--2.7 and Algorithm 2 checked against the built joint sampler (engineering/E30_Joint/JOINT_LAMBDA_SPEC.md, …` | label, path, code-ref | **strip** |
| `sections/numerical.tex:2` | `% W20 (HQ ruling 3, mandatory): the note on the earlier prior and samplers.` | label, internal note | **strip** |
| `sections/scalability.tex:5` | `% W20: what was timed. ED confirmed (acb3a6f): pre-E-03 individual_core.R (Sept/Oct): no line draws, untruncated lambda …` | label, hash, path, internal note | **strip** |
| `sections/theory.tex:97–102` | `% W18: Theorem J (paper Theorem 2). Source: theory/T32_Joint_Random_Lambda_Proof/FINAL.tex (signed off, commit cffe127).` … | label, path, hash | **strip** (the `% ---` rule line 96 can stay or go) |
| `sections/theory.tex:120–122` | `% Statement: T32 Corollary R (cor:raw), FINAL.tex l.513-539 at commit cffe127, in the paper's notation.` / `% T32 names -> names here: …` | label, path, code-ref, hash | **strip** |
| `sections/theory.tex:139` (trail) | `% W18, TD ruling via HQ: J=1 is not covered by T32 FINAL.tex; TD's sentence, verbatim in paper notation.` | label, path, internal note | **strip** (from `%` to the end of the line) |
| `sections/theory.tex:150` | `% W20 (HQ ruling on W19b item 5): a statement about the target posteriors, not about the code of either sampler.` | label, internal note, plus a useful note | **rewrite** → `% A statement about the target posteriors, not about either sampler's implementation.` (or strip) |
| `figures/make_spod_pmala_figure.R:3` | `# Reads the E-18 Stage 2' Writing export and draws the two panels in the` | label | **rewrite** → `# Reads the exported posterior curves and draws the two panels in the` |
| `figures/make_spod_pmala_figure.R:30–31` | `# W20 (12-06): print-size text. Each panel is set at 0.48<TAB>extwidth (about 3.1 in), so the PNGs are drawn 6.5 in wide with …` | label, date | **rewrite** → `# Print-size text: each panel is set at 0.48\textwidth (about 3.1 in), so the PNGs are drawn 6.5 in wide with` / `# base_size 16 (about 8 pt in print); in-plot titles are dropped because the subfigure captions carry them.` (this also repairs the literal TAB, see "Unusual") |
| *ordinary:* `main.tex:2–4, 24–26, 38–40, 48–50, 60–62, 73–75` | `% ====… % PACKAGES / CUSTOM COMMANDS / THEOREM ENVIRONMENTS / TITLE / DOCUMENT / SECTIONS` | other | **keep** |
| *ordinary:* line 1 of the 12 section files that have it | `% !TeX root = ../main.tex` | other (editor directive) | **keep** |
| *ordinary:* `appendix_theory.tex:128,133,199,212,235,315,382,481,542,630,868`; `theory.tex:96` | `%=====…` / `%-----…` rule lines | other | **keep** |
| *ordinary:* `make_spod_pmala_figure.R:1–2, 4–15, 35, 57, 78` | the script's purpose, outputs, how to run it, section labels | other | **keep** (line 15 names `paper/figures/…`, a public repo path, which is fine) |

## Unusual: fix before upload

1. **Commented-out paper text in `sections/appendix_pmala.tex:133`, the "Safeguards" paragraph.**
   - Commit `ded6dea2` ("WD: safeguard (iii) ridge …") inserted comment lines in the middle of the paragraph. The paper text that followed them was left on the same physical line as the last comment, so it is commented out.
   - Commits `7b85e8f7` and `dac1c081` kept it that way.
   - The compiled PDF therefore has no safeguards **(iv)** (non-finite log α treated as a rejection) and **(v)** (σ reset during burn-in). It also loses the paragraph on the joint sampler's box and ℓ_n checks and its line-draw handling (`… is never clipped.`).
   - Line 134 still says "The reset (v) acts only during the burn-in", so the PDF refers to a safeguard it never states.
   - Fix: delete lines 131–132 and the comment part of line 133, and put the text from `(iv) A non-finite …` onward back as normal text, on its own line or appended to line 130.
   - This is outside the scope of a list-only task, so I left it untouched. It needs the author's or WD's action.
2. **A literal TAB in `figures/make_spod_pmala_figure.R:30`**: `0.48<TAB>extwidth`. A `\t` escape was expanded when the comment was written. It is harmless to R, but it looks odd.
3. **Internal path in R code, not a comment**: `make_spod_pmala_figure.R:18` reads `engineering/E18_Air_Refit/results_a0_n/spod_curves.csv`. If the script goes into the arXiv upload, that path ships with it. arXiv does not need `.R` files, so the simplest fix is to leave `figures/*.R` out of the upload, or to change the path to a neutral one.
4. **Deleted wording preserved in a comment**: `appendix_pmala.tex:104–106` quotes a sentence that was removed from the paper. It will be stripped anyway, but note that it has no other home in the source.

## Check by hand before upload

- **Multi-line commented-out blocks.** The longest are `appendix_theory.tex:631–642` (12 lines), `appendix_pmala.tex:96–101` (6), `appendix_theory.tex:800–805` (6) and `theory.tex:97–102` (6). After stripping, check that no paragraph break was lost or added: a stripped block that sat between two text lines without blank lines around it joins those paragraphs. This matters at `appendix_pmala.tex:93–106` and `theory.tex:120–122`. Also check that no paper text sat after the `%` on any line (see Unusual 1). I found no other case.
- **Comments at the end of text lines** (`appendix_pmala.tex:56, 107, 116, 140, 141`; `appendix_theory.tex:866`; `theory.tex:139`): remove only from `%` onward. Keep the space or the end of the sentence before it.
- **`\iffalse … \fi`**: none found in `main.tex` or `sections/`.
- **`\begin{comment}`, `\todo`, `\note`, `\marginpar`, `\hl`, `TODO`, `FIXME`, `XXX`**: none found.
- **`lineno` / `xcolor` remnants**: `main.tex:20` loads `\usepackage{lineno}`, but `\linenumbers` is never called, so this is a leftover and harmless. `main.tex:14` loads `\usepackage{xcolor}`, and no `\color`/`\textcolor` is used. hyperref's `colorlinks` does not need xcolor, so this is also probably a leftover and harmless. Remove both if a clean preamble is wanted. Compile once afterwards to confirm.
- **`\date{\today}`** in `main.tex`: the date will be the date of arXiv's build. That is normal, but a fixed date may be preferred.
- **Figure metadata** (checked with `strings`):
  - growth PDFs: `/Title (R Graphics Output)`, `/Producer (R 4.3.3)`, `/Creator (R)`.
  - `scal_*.pdf`: `/Creator (Matplotlib v3.9.2 …)`.
  - PNGs: no visible `tEXt`/`iTXt` chunks with author, path or software.
  - Nothing internal in any of them.
- **Files that should not go in the upload**: the `README.md` files in `paper/`, `paper/sections/` and `paper/figures/` (not checked here; they may mention internal provenance), plus `compile.bat`, `latexmkrc`, `main.aux/.log/.fls/.fdb_latexmk/.blg/.out/.toc/.pdf` and `figures/*.R`. Keep `main.bbl`: arXiv needs it, or `references.bib`.
- **Git history** is not part of an arXiv upload, but the commit messages for `paper/` contain the same labels. This only matters if the repository itself is ever made public.
