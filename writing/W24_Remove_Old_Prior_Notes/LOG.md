# W24 LOG: truncated prior assumed throughout Sections 1–3

**Date:** 2026-12-09. **Authority:** `BRIEF.md` in this folder; `hq/OWNER_RULES.md` P15.
**Baseline:** `HEAD` 985fc932 (80 pp, clean build). **Writer:** one `claude-fable-5-2` agent (Claude Personal).
**Status:** edits done, build clean, **not committed** (the Writing head commits).

## 1. Result

| Item | Value |
|---|---|
| Files edited | `paper/sections/introduction.tex`, `paper/sections/methodology.tex`, `paper/sections/theory.tex` |
| Diff size | 3 insertions, 6 deletions (source lines) |
| Pages | 80 (unchanged) |
| Section start pages | §1 p. 3, §2 p. 5, §3 p. 12, §4 p. 18 (all unchanged; §5 p. 29, App. A p. 31) |
| Build | `latexmk -pdf -bibtex -interaction=nonstopmode main.tex` in `paper/`: exit 0; 0 errors, 0 warnings, 0 undefined refs, 0 multiply defined labels, 0 overfull boxes, 0 underfull boxes; BibTeX 0 warnings |
| `abstract.tex` | not touched: SHA-256 `165688868f79…e77d3f2` before and after; git blob `87674be4…` = `HEAD` |
| Out-of-scope sources | not touched: SHA-256 of every other `sections/*.tex` and of `main.tex` identical before and after |
| Mathematics | no change to any theorem, proposition, assumption, displayed equation, or Algorithm 1–2 |
| Labels | none added, removed or renamed |

The only tracked file changed besides the three sources is `paper/main.pdf` (rebuilt).

## 2. Changes

Line numbers: "before" is `HEAD` 985fc932; "after" is the working tree.

### 2.1 `paper/sections/introduction.tex`

**(a) l.28 → l.28: paragraph replaced.**

- Before: "The numerical results of Section~\ref{sec:numerical} were obtained with earlier versions of the samplers, in which the prior of $\lambda$ is a Gamma distribution without the truncation (Appendix~\ref{app:pmala:interior}). In simulations at the five quantile levels $0.05$, $0.25$, $0.50$, $0.75$ and $0.95$, the mean squared error of Bayesian-PMALA on a signal with varying smoothness is close to that of the horseshoe sampler, at most $22\%$ larger, and ADMM has the smallest error on a smooth signal."
- After: "We assess the method in simulations and in two data applications. The simulations compare Bayesian-PMALA with the Laplace and horseshoe Gibbs samplers of \citet{onizuka2024fast} and with the ADMM estimator of \citet{brantley2020baseline} on two benchmark signals, one with varying smoothness and one smooth, under three noise distributions. The individual sampler is studied at interior quantile levels, and the joint sampler at extreme upper levels, where curves fitted one level at a time can cross. Two further experiments compare the time per sweep with that of the samplers of \citet{onizuka2024fast} as $n$ grows, and examine the recovery of a low-quantile baseline from a series contaminated by transient peaks. The applications concern the baseline of an air-quality sensor series and growth charts for Dutch children."
- Reason: P15. The old paragraph stated that the results came from earlier samplers with an untruncated prior, cited `app:pmala:interior`, and quoted results that will be redone (the five levels, the 22% ratio, the ADMM ranking). The new paragraph describes the designs and the comparisons only: no result, no numeral, no pointer to the earlier-version appendix. Each design element matches the current Section 4 (§4.1 two signals, three noise families, interior levels and joint extreme upper levels, the three competitors; §4.2 time per sweep; §4.3 peak-detection design; §4.4 the two applications) and Felipe's abstract ("Applications to air-quality sensor data and to growth charts").

**(b) l.30 → l.30: one phrase of the roadmap.**

- Before: "Section~\ref{sec:numerical} reports simulations and two data applications, and Section~\ref{sec:discussion} concludes."
- After: "Section~\ref{sec:numerical} reports the simulations and the two data applications, and Section~\ref{sec:discussion} concludes."
- Reason: the simulations and applications are now introduced in the paragraph above, so the roadmap refers back to them with definite articles.

### 2.2 `paper/sections/methodology.tex`

**(c) l.22–23 → deleted (now between l.21 and l.22): stale comment before `eq:hyperpriors`.**

- Before:
  `% W19b: prior provisional until selection RESULT.md (the prior of lambda below is the paper's current choice;`
  `% engineering/LAMBDA_SPEC_FOR_PAPER.md, Section 3.6, lists what changes in the lambda update if another one is selected).`
- After: (nothing). l.21 "…receive the conjugate priors" is followed directly by `\begin{equation}`.
- Reason: P15. The comment called the prior provisional. Comment only; no rendered text changes.

No rendered text of Section 2 was changed. Audit of every line: §2.1 (`eq:hyperpriors`, l.21–26), §2.4 (`eq:lambdaupdate`, the interweaving step, the start $\lambda^{(0)} = \mu_c\,\ell_n$, Algorithm 1), §2.5, §2.6 (the joint target, Algorithm 2) and §2.7 already describe the truncated Gamma prior and the restriction $\lambda \ge \ell_n$ throughout, with no hedge and no mention of an earlier version.

### 2.3 `paper/sections/theory.tex`

**(d) l.151 → deleted: stale comment at the head of §3.5.**

- Before: `% W20 (HQ ruling on W19b item 5): a statement about the target posteriors, not about the code of either sampler.`
- After: (nothing).
- Reason: P15. The comment recorded the hedge that sentence (e) carried.

**(e) l.152 → l.151: first sentence of §3.5 (`sec:theory-remarks`).**

- Before: "Because the prior \eqref{eq:hyperpriors} satisfies the three conditions, the posteriors that the samplers of Section~\ref{sec:methodology} target, \eqref{eq:posterior} for a single level and \eqref{eq:joint_target} for several levels, have a prior on the penalty that Theorems~\ref{thm:contraction} and~\ref{thm:joint} cover: at each level, $\lambda$ has this prior and is updated with the trend."
- After: "The samplers of Section~\ref{sec:methodology} draw the penalty under a prior that Theorems~\ref{thm:contraction} and~\ref{thm:joint} cover: at each level, $\lambda$ has the truncated Gamma prior \eqref{eq:hyperpriors}, which satisfies the three conditions of Section~\ref{sec:prior-conditions}, and it is updated with the trend."
- Reason: P15 and BRIEF §2 item 4. The old sentence spoke only of the posteriors the samplers "target", wording chosen under W20 so as to say nothing about the code, which then ran without the truncation. The new sentence says directly that the samplers draw the penalty under the truncated Gamma prior.
- The rest of the paragraph (the roughness $\norm{D\theta}_1$ in \eqref{eq:lambdaupdate}, the truncation keeping $\lambda$ at or above $\ell_n$, no cross-validation or information criterion) is unchanged. `air_simulation.tex:9` points to §3.5 for the roughness statement, which is still there.
- The second paragraph of §3.5 (fixed $\sigma$ in Theorems 1–2, inverse-gamma prior on $\sigma$ in the samplers) is unchanged, as are `methodology.tex:202` ("the sampler draws each $\sigma_j$, a case that the theorem does not cover") and `theory.tex:12`.

No other rendered text of Section 3 was changed. §3.2 already presents \eqref{eq:hyperpriors} as the prior that satisfies the three conditions, and the paragraph after Theorem 2 says the theorem covers the joint target at fixed scales.

## 3. Grep confirmation

Run in `paper/` after the edits, on `sections/introduction.tex`, `sections/methodology.tex`, `sections/theory.tex`.

**G1.** Earlier versions, untruncated prior, the appendix pointer, old numbers, hedges:

```
grep -n -i -E "earlier|untruncat|without the truncation|not truncated|provisional|app:pmala:interior|22\\%|1\.22|obtained with|will be updated|previous version|older|W19b"
```

One hit, which is not about the prior:

- `methodology.tex:281`: "and no truncation constant enters because the proposal itself is not truncated." This is the Gaussian proposal of the box-constrained P-MALA move in §2.7.

**G2.** Every occurrence of `version`, `current` or `truncat` (case-insensitive), read in context:

| Line | Text | About |
|---|---|---|
| `introduction.tex:26` | "a Gamma distribution truncated at this lower bound" | the model's prior |
| `methodology.tex:26` | "The truncation excludes weak penalties" | the model's prior |
| `methodology.tex:82` | "made at the current $(\lambda, \sigma)$" | state of the chain |
| `methodology.tex:94` | "the roughness … of the current trend" | state of the chain |
| `methodology.tex:198` | "each with the truncated Gamma prior" | the model's prior |
| `methodology.tex:223` | "the truncated Gamma conditional" | the model's conditional |
| `methodology.tex:281` | "the proposal itself is not truncated" | P-MALA proposal |
| `theory.tex:82` | "a smoothed version of $\thetas$" | proof sketch |
| `theory.tex:151` | "the truncated Gamma prior", "the current trend" | the model's prior; state of the chain |

None refers to an earlier sampler or to a prior without truncation.

**G3.** Numerals in the new introduction paragraph (`sed -n '28p' … | grep -o -E "[0-9]+"`): only `2024`, `2020`, `2024`, which are inside the citation keys. The paragraph quotes no number.

**G4.** `grep -n -E "floor|P2\b"` outside comment lines: no hit.

**G5.** Text after a `%` on the same source line (`grep -n -E "[^\\]%.+"`, excluding lines that start with `%`): no hit in the three files, so no rendered text is swallowed by a comment. The two deletions removed whole comment lines only.

**G6.** Rendered check with `pdftotext`: the new introduction paragraph (p. 4) and the new first sentence of §3.5 (p. 17) appear in full in `main.pdf`.

## 4. Comments audited and kept

These `%` comments remain. None says the prior is provisional or refers to an earlier version; they record the source of the text next to them.

- `methodology.tex:175–177` (W20, W23): source of the cost-of-a-sweep paragraph of §2.5.
- `methodology.tex:220–222` (W21): §2.6–§2.7 and Algorithm 2 checked against the built joint sampler, which is the one with the lower bound $\ell_n$.
- `theory.tex:96–102`, `120–122`, `140` (W18): source of Theorem 2 and of the $J = 1$ sentence.

## 5. For the Writing head

Sections 4–5 and Appendix C were out of scope and still say that the results came from earlier samplers with an untruncated prior. Until they are rewritten with the new simulations, they disagree with Sections 1–3:

- `numerical.tex:2–3` (the W20 note at the head of Section 4);
- `simulations.tex:19`, `simulations.tex:92`;
- `scalability.tex:5–6`;
- `air_simulation.tex:9–11`;
- `data_application.tex:5`;
- `discussion.tex:8` (also quotes the factor $1.22$ and the other old numbers);
- `appendix_pmala.tex:157–202` (Table of settings, `app:pmala:interior`, and the "earlier versions" test paragraphs).

The label `app:pmala:interior` is no longer referenced from Sections 1–3; it is still defined and referenced in the files above.
