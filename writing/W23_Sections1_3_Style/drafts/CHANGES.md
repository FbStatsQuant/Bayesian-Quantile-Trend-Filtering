# W23 Stage 2: changes in the drafts of the abstract and Sections 1–3

Writer: W23 (Fable), 2026-12-09. Drafts: `drafts/{abstract,introduction,methodology,theory}.tex`. Baseline: `work/baseline/` (= `paper/sections/` at 855ccecc). "base:N" is a baseline line, "draft:N" a draft line, "App:N" a line of `paper/sections/appendix_pmala.tex`. Nothing in `paper/` was edited. The audit behind these changes is `STYLE_AUDIT.md`.

## 1. Invariants, checked mechanically

- **Protected blocks are byte-identical to the baseline.** Every `equation`, `algorithm`, `theorem`, `assumption` and `description` environment and every `\[ ... \]` display was extracted from baseline and draft, in order, and compared with `cmp`: introduction 2 blocks, methodology 31 (22 equations, 7 displays, 2 algorithms), theory 11 (2 theorems, 2 assumptions, the description list of the prior conditions, 2 equations, 4 displays including the constants display after Theorem 2). All identical, indentation included.
- **Labels:** the `\label` keys of the three section files are the same, in the same order, on the same objects.
- **Citations and references:** the set of cite keys is the same as in the baseline, and no bib key was added. Two `\ref` targets are no longer referenced from these files (`subsec:likelihood`, `sec:joint-result`); both labels still exist. (Corrected by the task lead after Stage 3.)
- **Comments:** no `%` follows rendered text on any line. The comment that sat at the end of a text line in the paragraph after Theorem 2 (base theory:139) is now on its own line; the rendered text is unchanged.
- Theorems unnamed; assumption titles and all section titles kept. The one remark title changed is noted in Section 2.4 below.

## 2. Summary of changes by section

### 2.1 Abstract (changed: two sentences)

- base: "The data need not follow the working likelihood: the results require two conditions on their distribution functions near the quantiles and a bound $\bar V$ ..." is now "Both results hold under two conditions on the distribution functions of the data near the quantiles and a bound $\bar V$ ...". **Choice to flag (Felipe's flag 3):** the abstract keeps one positive clause on the conditions on the data and no statement about the working likelihood being wrong.
- "within a factor of $1.22$ of that of a horseshoe Gibbs sampler" is now "at most $22\%$ larger than that of a horseshoe Gibbs sampler". Fact check against `simulations.tex:23` and its table: on the VS signal the ratio of Bayesian-PMALA to the horseshoe is largest for Beta noise at $\tau=0.95$, $0.007913/0.006493=1.219$; the smallest ratio is $0.90$.
- Everything else is verbatim, including the sentence on the earlier samplers.

### 2.2 Section 1

- Paragraphs 1–4 (problem, estimator, existing methods, proximal MCMC): content and citations unchanged; two pairs of short sentences joined. The sentence "Optimization and posterior sampling have both been proposed ...; we describe them next" is kept (it is the device of the Large Prior exemplar).
- The one long contribution paragraph (base:24) is split in two: the two samplers ("First", "Second"), then the contraction results ("Third").
- **Felipe's flag 1:** the sentence "A sweep also draws the trend exactly along a fixed set of directions, at $O(n\log n)$ operations per direction, and each fit computes these directions once by a dense eigendecomposition" is removed. The contribution now says that the cost of a P-MALA move grows linearly with $n$ and that Section 2.5 gives the cost of the other steps of a sweep, so nothing implies that a sweep is linear.
- **Felipe's flag 3:** "The data are not assumed to follow the asymmetric Laplace distribution; both results require ..." is now "Both results hold under two conditions on the distribution functions of the data near the quantiles, adapted from ..., and a bound $\bar V$ ...; no moment condition is required."
- **Felipe's flag 2:** "is within a factor of $1.22$ of that of the horseshoe sampler" is now "is close to that of the horseshoe sampler, at most $22\%$ larger".
- The sentence on the earlier samplers (Gamma prior without the truncation, pointer to `app:pmala:interior`) is verbatim.
- Roadmap shortened; same pointers (Appendices A, B, C; Sections 2–5).
- Notation paragraph verbatim.
- The statement of the three prior conditions, of the two rates and of what is fixed (scale, number of levels, independent penalties) is unchanged in content.

### 2.3 Section 2

- **Opening (base:5):** the seven-clause list of subsections is replaced by two sentences: what the model combines, and three groups of subsections.
- **2.1:** "Until Section 2.6, $\theta$, $z$, $\lambda$, and $\sigma$ refer to a single level" is now "Sections 2.1–2.5 treat a single level $\tau$; the level index is attached in Section 2.6". The clause "when $n\le k+1$, $D$ has no rows and the penalty vanishes" is removed. The description of the truncated Gamma prior is one sentence instead of a double gloss; the constants $a_0=b_0=1$, $\kappa=10^{-4}$, $k=2$ and the resulting prior all stay.
- **2.2:** unchanged apart from two connectives.
- **2.3:** closing sentences reworded ("The mode solves the quantile trend filtering problem ... Rather than fix this penalty, we sample ...").
- **2.4:** the introduction of the sweep is reworded; the order $\theta$, $z$, $\lambda$, $\sigma$, the five steps and all pointers stay. Item 2: "The draw is exact, and it refreshes ..." is now "The draw refreshes ..." (see open question Q3). Item 3: "$q$ cycles through $10$, $20$ and $40$, one value per sweep" is now "the dimension $q$ cycles through three values, one per sweep". Closing paragraph: "$H=200$" is now "$H$"; the two pointer sentences are merged; the $2.5\%$/$97.5\%$ interval rule stays.
- **2.5 (Felipe's flag 1):** the cost paragraph (base:178) is rewritten. It now says: the draws of $z$, $\lambda$ and $\sigma$ are linear in $n$; so is each density evaluation of the slice sampler that draws $\lambda'$ in the interweaving step; the line draws are not linear, at $O(n\log n)$ operations for each of the $n_{\mathrm{dir}}$ directions; the directions are computed once per fit, before sampling, at a cost that is not linear in $n$ either, with a pointer to Appendix C for the operation count and the memory. The preceding paragraph keeps the claim that the work of a P-MALA move is linear in $n$, with its reasons (fixed number of ADMM iterations, banded systems, one factorization for the forward and reverse maps). No sentence says or implies that a sweep is linear in $n$. The rest of 2.5 is unchanged.
- **2.6:** the roadmap sentence at the end of the first paragraph is removed. The five-item list in which two items read "Unchanged" is replaced by one sentence saying what is unchanged (the draws of $z_j$ and $\sigma_j$ and the exact draw of $\lambda_j$) and a three-item list of what changes (trend, interweaving step, step size and number of directions); every fact of the old list is kept. **Felipe's flag 2:** "except for one numerical safeguard on the latent draws" is now "with one difference in a numerical safeguard: the individual sampler restricts each latent draw $z_i$ to a bounded interval, and the joint sampler does not (Appendix C.5)".
- **2.7:** unchanged.
- No step, order, conditional, constant or parameterization of either sampler was changed.

### 2.4 Section 3

- **Opening (base:12):** the list of subsections is replaced by a paragraph that names the two theorems and what they rest on.
- **3.1 (Felipe's flag 3):** "and the asymmetric Laplace density \eqref{eq:ald} is used as a working likelihood only: the data are not assumed to follow it" is removed. The setting still says "Under the working likelihood \eqref{eq:ald} ...". The rest of 3.1, including the text around the two assumptions, is unchanged.
- **3.2:** unchanged except the last sentence, which no longer repeats the numerical form of the default prior (it is in Section 2.1) and now says that the result holds "in particular for the values $a_0=b_0=1$ and $\kappa=10^{-4}$ of Section 2.1".
- **3.3:** the lead-in to Theorem 1 no longer restates the theorem ("We now state the contraction theorem for a single quantile level"). The paragraph after the theorem carries the reading in words; it keeps every claim (rate, posterior mass vanishing in expectation, no logarithmic factor, $n^{-5/6}$ at $k=2$, penalty integrated and not selected). Proof sketch and the remark comparing rates: unchanged.
- **The remark on the working likelihood (Felipe's flag 3)** is the one place where Sections 1–3 make the point. Title: "Misspecification" is now "Role of the working likelihood". First sentence, new: "Theorem 1 holds for every distribution of independent observations that satisfies Assumptions A and B and the bound $V^{*}\le\bar V$: its probability statements are under the true distribution of the data, and the working likelihood is not required to be correctly specified. The same is true of Theorem 2 below, with the assumptions imposed at every level." The Gibbs-posterior reading with the learning rate $1/\sigma_0$, the reason the $\tau$-quantile is the target (expected excess check loss; Kullback–Leibler divergence when finite), and the sentence on spread and coverage are kept with their citations.
- **3.4:** the lead-in to Theorem 2 keeps the three added requirements and drops the restatement of the conclusion; the reading in words follows the theorem and the constants display, as before. In the paragraph comparing the two theorems, the clause that read the display back ("$M$ is the largest of the $M_{(j)}$, and $C$ is twice the sum of the $C_{(j)}$ plus the sum of the $c_{(j)}$") is removed; what the words add is kept (dependence on $J$, the meaning of $c_{(j)}$, the role of the smaller $\kappa$, the equal-scale case, the dependence of $n_0$ on the spacing, the $J=1$ sentence). Proof sketch and the Scope remark: unchanged.
- **3.5:** the first two sentences are merged ("Because the prior \eqref{eq:hyperpriors} satisfies the three conditions, the posteriors that the samplers ... target ... have a prior on the penalty that Theorems 1 and 2 cover"). The paragraph on the scale is unchanged.
- No hypothesis, conclusion, quantifier, constant or statement of what the theorems cover was changed.

## 3. Details removed from the main text, with their location in Appendix C

| # | removed from | detail | Appendix C |
|---|---|---|---|
| 1 | Introduction, base:24 | line draws cost $O(n\log n)$ operations per direction | App:117 (the rate stays in Section 2.5) |
| 2 | Introduction, base:24; Section 2.5, base:178 | directions computed once per fit by a dense eigendecomposition of $D^\top D$ | App:112, App:117 |
| 3 | Section 2.5, base:178 | $O(n^3)$ operations and $O(n^2)$ memory of that eigendecomposition | App:117 |
| 4 | Section 2.5, base:178 | each direction "sorts $n+m$ breakpoints" | App:117 |
| 5 | Section 2.5, base:178 | $150$ ADMM iterations per proximal map | App:31, App:141 |
| 6 | Section 2.5, base:178 | the product $I=2\times150$ and the term $O(In)$ | **NOT IN APPENDIX C** as a count. App:33 and App:35 give the forward and reverse maps and the cost $O(n(k+1))$ of an iteration. Section 2.5 keeps the content in words: fixed number of iterations, two maps, work linear in $n$. Lost: the explicit product. |
| 7 | Section 2.5, base:178 | the symbol $S$ (number of density evaluations of the slice sampler) and the term $Sn$ | **NOT IN APPENDIX C** (App:77 gives the settings of the slice sampler only). Section 2.5 keeps the content in words: each density evaluation of the slice sampler is linear in $n$. Lost: the symbol only. |
| 8 | Section 2.5, base:178 | the formula $O(In+n_{\mathrm{dir}}\,n\log n+Sn)$ | **NOT IN APPENDIX C** as a formula. Its three terms are stated in words in Section 2.5. |
| 9 | Section 2.4, base:100 | interweaving dimensions $q\in\{10,20,40\}$ | App:75, App:141 |
| 10 | Section 2.4, base:109 | $H=200$ | App:107, App:141 |

Removed text that is not an implementation detail (so Appendix C is not the place for it):

| # | removed from | text | where the content remains |
|---|---|---|---|
| 11 | Section 2.1, base:16 | "when $n\le k+1$, $D$ has no rows and the penalty vanishes" | **NOT IN APPENDIX C.** $m=\max(n-k-1,0)$ stays in Section 2.1 and in the Notation paragraph; Section 3 assumes $n>k+1$. |
| 12 | Section 2.4, base:90 | "The draw is exact" (of $z$) | **NOT IN APPENDIX C** as a claim; Appendix C qualifies it (App:130(i), App:136). See Q3. |
| 13 | Section 3.2, base:66 | "the prior is the $\mathrm{Gamma}(1,n^{-3})$ distribution restricted to $[10^{-4}n^{5/2},\infty)$" and "$k=2$" in that sentence | Section 2.1 (same sentence). |
| 14 | Section 3.4, base:139 | "$M$ is the largest of the $M_{(j)}$, and $C$ is twice the sum of the $C_{(j)}$ plus the sum of the $c_{(j)}$" | the constants display after Theorem 2 (byte-identical). |
| 15 | Sections 2 and 3 | section roadmaps (base methodology:5, 183; theory:12) and pre-theorem restatements (base theory:70, 118) | replaced as described above. |

Statements that are new in the main text (for the fidelity check):

- Section 2.5: "The draws of $z$, $\lambda$, and $\sigma$ are linear in $n$." Written at the task lead's instruction; Appendix C does not state it (coverage item A8).
- Section 2.5: the slice sampler is now named in the main text (it is in App:77); "the line draws are not linear" and "the cost of this precomputation is not linear in $n$ either" (App:117: $O(n\log n)$ per direction; $O(n^3)$ once per fit).
- Section 2.6: the content of the safeguard that differs at $J=1$ (App:130(i), App:136).
- Section 3.3, remark: "The same is true of Theorem 2 below, with the assumptions imposed at every level." This follows from the statement of Theorem 2, whose expectation is under the true distribution of the data.
- Abstract and Section 1: "at most $22\%$ larger" and, in Section 1, "close to" (facts in 2.1 above).

## 4. Scratch build

Recipe of `work/WRITER_BRIEF.md`, in the writer's scratchpad, with `latexmk -pdf -bibtex -interaction=nonstopmode main.tex`. **HEAD moved during the work:** commit 5c2e0435 (W22's rewrite of `appendix_theory.tex`, 81 pages) is now HEAD, so `git show HEAD:paper/sections/appendix_theory.tex` is W22's new appendix. Three builds were run:

| build | appendix_theory.tex | errors | undefined refs/cites | multiply defined labels | overfull boxes | pages | Sections 1/2/3/4 start |
|---|---|---|---|---|---|---|---|
| drafts | HEAD (5c2e0435) | 0 | 0 | 0 | 0 | **80** | 3 / 5 / 12 / 18 |
| baseline, same recipe | HEAD (5c2e0435) | 0 | 0 | 0 | 0 | 81 | 3 / 5 / 13 / 18 |
| drafts | 65699134 (before W22) | 0 | 0 | 0 | 0 | 71 | 3 / 5 / 12 / 18 |

The log of the drafts build has no LaTeX or natbib warning and no overfull or underfull box anywhere. Against the baseline built the same way, Section 3 starts one page earlier, Section 4 starts on the same page, Section 5 starts on page 29 instead of 30, and the paper is one page shorter. Word counts (source): abstract 305 to 300, introduction 1009 to 976, methodology 3319 to 3292, theory 2984 to 2942.

## 5. Protected blocks that I think could change (not changed)

None needs to change for the rewrite. One remark for the task lead: Algorithm 1 and Algorithm 2 are consistent with the new prose as they stand (they use the symbol $H$, "interweaving step", "fixed directions").

## 6. Open questions for the task lead

- **Q1. Pointers outside W23's files to the removed eigendecomposition sentence.** `discussion.tex:6` and `scalability.tex:48` cite Section 2.5 (`subsec:pmala`) for "a dense eigendecomposition" per fit. Section 2.5 no longer uses that word: it says that the directions are computed once per fit at a cost that is not linear in $n$ and points to Appendix C. The two pointers still land on the right paragraph, but they would be more exact as `app:pmala:linedraws`. `discussion.tex:6` also repeats the detail that Felipe asked to remove from the introduction.
- **Q2. Statements outside Sections 1–3 that repeat flagged phrasing.** `discussion.tex:6` ends with "and the data need not follow the working likelihood" (a fifth statement of flag 3). `discussion.tex:8` has "within a factor of $1.22$". Both are outside the files W23 may edit.
- **Q3. "The draw is exact" for $z$ (base methodology:90).** I removed these four words and added no hedge. Reason: Appendix C says that the individual sampler restricts each $z_i$ to $[10^{-8},10^{4}]$ and therefore targets the posterior up to this clipping (App:130(i), App:136), and the $J=1$ sentence of Section 2.6 now states that restriction. Keeping "exact" two pages earlier would contradict it. If the lead prefers the baseline wording, restore "The draw is exact, and it refreshes ...".
- **Q4. Facts that are now in words only.** The product $2\times150$ and the symbol $S$ are in no file after the rewrite (table rows 6–8). If the exact count should survive, one sentence in Appendix C.2 (two maps of $150$ iterations per move) and one in Appendix C.4 (one density evaluation costs $O(n)$) would hold them. I did not edit `appendix_pmala.tex`.
- **Q5. The clause on $n\le k+1$** (table row 11) is removed as an edge case. Restore it after "rows" in Section 2.1 if the lead wants it kept.
- **Q6. Remark title.** "Misspecification" is now "Role of the working likelihood". The word "misspecification" occurs once in Sections 1–3, in the last sentence of that remark.
- **Q7. "linear in $n$" for $\lambda$.** The claim that the draw of $\lambda$ is linear in $n$ rests on the cost of $\norm{D\theta}_1$; the truncated Gamma draw itself (App:16–20) does not depend on $n$ in cost. I did not find this stated anywhere in the repository files I was allowed to read; it follows from the form of the update.

## Task-lead fixes after Stage 3 (FIDELITY_CHECK.md findings 1-4, 7)

- F1, methodology (J = 1 sentence): "restricts each latent draw" -> "clips each latent draw".
- F2, theory remark "Role of the working likelihood": Theorem 2 now reads "with Assumptions A and B and the bound on the total variation imposed at every level with the same constants".
- F3, same remark: "The posterior can then be read as a Gibbs posterior" -> "The posterior \eqref{eq:post-random} is a Gibbs posterior".
- F4, methodology Section 2.5 cost paragraph: "are linear in n" -> "take O(n) operations"; "The line draws are not linear" -> "The line draws cost more"; the precomputation is now "a precomputation whose cost grows faster than linearly in n".
- F7: the citation/reference line above was corrected.
