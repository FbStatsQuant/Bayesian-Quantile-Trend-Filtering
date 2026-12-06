# W18 lead log: Theorem J (paper Theorem 2) folded into the paper draft

Lead writer: Fable 5.2 on Claude Personal (W18 lead, a child of the WD thread), 2026-12-06.
Nothing is committed or pushed. No R or Python compute was run (LaTeX builds only).

- **Edited:** only `writing/W18_Joint_Theorem/paper_draft/` (a copy of `paper/` at 1d35a4f), plus this log and
  `MISMATCH_LIST.md`. `paper/` and `theory/` were not touched.
- **Source of the mathematics:** `theory/T32_Joint_Random_Lambda_Proof/FINAL.tex` (signed off, commit cffe127,
  20 pp). The draft was first written against `rounds/R2/merged.tex` and then finished against `FINAL.tex`
  (section 6 below logs every hunk of the diff between them).
- **Naming:** "Theorem J (paper Theorem 2)" in this log, in `MISMATCH_LIST.md` and in the LaTeX comments; the
  rendered text says "Theorem 2" (`\ref{thm:joint}`). The T21 "Theorem 2" (lower-tail condition) is not in the paper.

## 1. Result in brief

- Theorem J (paper Theorem 2) is `thm:joint`, in the new Section 3.4 (`sec:joint-result`), **PDF page 15**.
  Its proof is the new Appendix A.11 (`pf:sec:joint`), **PDF pages 46 to 53**.
- The statement is T32 Corollary R (`cor:raw`, `FINAL.tex` l.513-539) in the paper's notation.
- New results in the appendix: **5 lemmas** (Lemmas 16 to 20) and **1 proposition** (Proposition 1).
- **GAPs: none.** No step of T32 was patched, and no visible GAP note is in the draft.
- Build: `latexmk -pdf -interaction=nonstopmode main.tex`: **70 pages** (before: 59; +11), 0 errors, 0 undefined
  references or citations, 0 multiply defined labels, 0 overfull boxes, 0 underfull boxes. One LaTeX warning
  remains, "`!h' float specifier changed to `!ht'", from the algorithm float of Section 2 (it was there before W18
  and before W17). `latexmk -c` was run afterwards; `main.pdf` is the final build.

## 2. Files and sections touched

| File | What changed |
|---|---|
| `sections/theory.tex` | Roadmap of Section 3 (one sentence added, one reworded). **New Section 3.4 "Several quantile levels without crossing" (`sec:joint-result`)**: setting, the joint posterior `eq:joint-post`, lead-in, Theorem J (paper Theorem 2) as `thm:joint`, follow-up, comparison with Theorem 1, proof sketch, Remark 3 (Scope). Section 3.5 (`sec:theory-remarks`, was 3.4): the first sentence covers both theorems; the note on $\sigma$ covers both and ends "neither theorem covers the posterior with a random $\sigma$". |
| `sections/appendix_theory.tex` | Head paragraph (the appendix proves both theorems). `pf:sec:mix`: the Jacobian constant $j$ renamed $j_n$ (3 tokens). **New Appendix A.11 "Proof of Theorem 2" (`pf:sec:joint`)**, between the proof of Theorem 1 and the prior proposition. `pf:sec:prior` (now A.12): the proof's local variable $s_n$ renamed $\gamma_n$ (6 tokens); one closing sentence added (the bound of Theorem J (paper Theorem 2) for the model's prior). |
| `sections/abstract.tex` | The theorem sentence: the joint posterior of several fixed levels with ordered trends contracts at the same rate at all levels simultaneously. |
| `sections/introduction.tex` | Third contribution (single level and several ordered levels; independent penalties; a fixed scale per level). Roadmap sentence ("the contraction theorems for one quantile level and for several ordered levels"). |
| `sections/discussion.tex` | First paragraph: one sentence on Theorem J (paper Theorem 2); "Both results hold under ...". Second paragraph: the last sentence ("A natural next step is a contraction result for the joint posterior ...") is replaced (judgment call J9). |
| `sections/methodology.tex` | `subsec:joint`, after `eq:joint_target`: two sentences (the penalties are independent a priori, each with the prior `eq:hyperpriors`, and each level has its own $\sigma_j$; pointer to Theorem J (paper Theorem 2)). |
| `sections/appendix_assumptions.tex` | First sentence. New paragraph "Several quantile levels" before the verification paragraph. The verification paragraph and both tables are untouched. |

Not touched: `simulations.tex`, `air_simulation.tex`, `data_application.tex`, `scalability.tex`, `numerical.tex`,
`appendix_simulations.tex`, `appendix_data_application_plots.tex`, `appendix_pmala.tex`, `main.tex`,
`references.bib`, `figures/`. `git diff --no-index --stat paper/sections paper_draft/sections` shows 7 files,
304 insertions, 15 deletions; every removed line is a line listed above, replaced by its edited version.

## 3. Label map: T32's EXISTING inputs to the paper's labels

I compared each statement in the paper with the form T32 uses. **All match; there is no mismatch and no GAP.**

| T32 (`FINAL.tex`) | Paper label | Check |
|---|---|---|
| `lem:scale` (unit-scale reduction at one level) | Appendix A.2, `pf:sec:reduction` (prose, no lemma number) | Same content: the law of $\theta/\sigma_0$ under the posterior is the scale-1 posterior for $y/\sigma_0$ with the law of $\sigma_0\lambda$ as prior; margins $(L/\sigma_0,\sigma_0\underline f,\sigma_0\bar f)$; $\mathrm{TV}\le\bar V/\sigma_0$; $\Delta_n^2(\sigma_0v)\le\max\{\sigma_0,\sigma_0^2\}\Delta_n^2(v)$. Used at each level with $\sigma_0=\sigma_{0l}$. |
| `eq:mix` | `pf:eq:mix` | Identical. |
| `lem:ev` (EXISTING, restated at a general scale) | source in the paper: `pf:eq:uniform-proper` in `pf:lem:coord`(b), at scale 1 and truth-normalized | T32 restates it at scale $\sigma_{0j}$ without the normalization and gives the three-line proof. The paper gets it as the new Lemma 16 (`pf:lem:ev`), proved by reference to the inequality chain in the proof of `pf:lem:coord`(b). Not a duplicate: `pf:eq:uniform-proper` depends on $y$; Lemma 16 does not. |
| `lem:eo` (size of the radius at the comparison penalty) | `pf:eq:eo` in `pf:sec:main`, with the sentence after it | Same bounds, same conditions ($n\ge2r+2$, $r^r\le\kappa'n^{r-1/2}\le(n/2)^r$, $n\ge\kappa'^2$), same $C_1'$. Cited by reference; **no new lemma** (the brief lists it among the new results, but the paper already has it; the word "oracle" is not used, as in W17). |
| `lem:bias`(b) (T-11), used through `lem:eo` | `pf:lem:bias`(b) | Same. Not cited directly in A.11. |
| `lem:den` (random-penalty denominator), with `lem:jc` | `pf:lem:den`, `pf:lem:jc` | The paper's lemma is more general (any $\lambda^*$, $q$); T32's is the case $\lambda^*=\kappa'n^{r-1/2}$, $q=\kappa'/\kappa$, which is how `pf:sec:main` uses it (`pf:eq:den`). The $m\ge2$ erratum is already in the paper ($n_D\ge\max\{r+2,4/\kappa\}$). |
| `lem:local` (localization, uniformly in $\lambda\ge\ell_n$) | `pf:lem:local` | Identical, parts (a) and (b), the same $n_L$ dependence. |
| W16 `eq:out-Kn` (the EXISTING part of `lem:sup`) | `pf:eq:out`, with `pf:eq:den` and `pf:eq:mix` | Identical bound, including the factor $2^r$. |
| Constants `eq:consts`: $C_1$, $C_D$, $B$, $C_1'$; $\rho_n$, $T_n$, $\alpha_n$, $K_n$, $s_0$; $C_{\rm sb}$, $C_{bv}$, $C_{\rm int}$ | $C_1$, $C_D$, $B_2$, $C_1'$; the same sequences (before `pf:lem:local`); $C_{\rm sb}$, $C_{\rm bv}$, $C_I$ | Same definitions; two symbols differ ($B\to B_2$, $C_{\rm int}\to C_I$, both W17's choices). |
| Theorem 1 (support condition), unit-scale statement | `thm:contraction` | T32's statement is `thm:contraction` at $\sigma_0=1$ (the paper's theorem is in original coordinates and contains the reduction). Same hypotheses, rate, tail and dependence list. |
| "$n_I$ can be chosen free of $\tau$" (T32 X1/Y1/Y2, NEW remark on the proof of Theorem 1) | end of `pf:sec:main` (the list of thresholds; "No constant depends on $\tau$") | The paper's proof already lists the thresholds and says each depends only on the constants and $n_1$. I checked T1 to T11 of T32 against that list: all eleven are there. The statement of `thm:contraction` is not changed. |
| `lem:cond`, `lem:gap` (EXISTING at 4257cdc, removed by W17 in 1fef7e3) | new `pf:lem:cond` (Lemma 18), `pf:lem:gap` (Lemma 19) | Taken from `FINAL.tex` l.410-431, not from the paper at 4257cdc (WD order). I read the old `pf:lem:cond`/`pf:lem:gap` with `git show 4257cdc:paper/sections/appendix_theory.tex` for the style only. |

## 4. New results and their numbers

| Paper | Label | T32 | Page |
|---|---|---|---|
| Theorem 2 | `thm:joint` | Corollary R (`cor:raw`) of Theorem J | 15 |
| Remark 3 (Scope) | (no label) | X8 paragraph "The onset can be large"; `rem:other`(iv), one sentence on a shared penalty; "Fixed levels" | 16-17 |
| Lemma 16 (evidence at a given penalty) | `pf:lem:ev` | `lem:ev` | 47 |
| Lemma 17 (truncated product) | `pf:lem:tp` | `lem:tp` | 48 |
| Proposition 1 (properness and measurability of the joint posterior) | `pf:prop:proper` | `prop:proper` | 49 |
| Lemma 18 (conditioning) | `pf:lem:cond` | `lem:cond` | 49 |
| Lemma 19 (separation of the true curves) | `pf:lem:gap` | `lem:gap` | 49 |
| Lemma 20 (supremum-norm concentration) | `pf:lem:sup` | `lem:sup` | 50 |
| Proof of Theorem 2 | in `pf:sec:joint` | proof of `cor:raw` (first paragraph) and Steps 0 to 4 of Theorem J | 50-53 |

Renumbered by the insertion: the truncated Gamma prior is now **Proposition 2** (was 1) and its subsection is
**A.12** (was A.11); "The penalty and the scale in practice" is **Section 3.5** (was 3.4). All references are by
`\ref`. Lemmas 1 to 15 keep their numbers.

New equation labels: `eq:joint-post` (30); `pf:eq:joint` (49), `pf:eq:tonelli` (50), `pf:eq:tp` (51),
`pf:eq:sup` (52), `pf:eq:sn` (53), `pf:eq:sup-l` (54), `pf:eq:MC` (55), `pf:eq:n0` (56), `pf:eq:Cc` (57).

Not carried over (not claimed in T32, or ordered out): `rem:kappaj`, `rem:other` (except the one sentence on a
shared penalty), `cor:tv`(b), `rem:proper`, the paragraph "Where each hypothesis is used", the table of constants,
the "single-level constants, for information" paragraph, the illustration, the council check list, all status lines.

### Symbol map (T32 to paper)

| T32 | Paper | Why |
|---|---|---|
| $\lambda_{{\rm raw},j}$; unit-scale $\lambda_j=\sigma_{0j}\lambda_{{\rm raw},j}$ | $\lambda_j$; "$\sigma_{0l}\lambda$" with law $G_{n,l}'$ | The paper's penalty is the model's $\lambda$; the prime follows `pf:sec:reduction`. |
| $\Lambda=(\lambda_1,\dots,\lambda_J)$ | $\boldsymbol\lambda$ (`\blambda`) | `eq:joint_target` uses it; "($\Lambda0$)" is a condition name. |
| $G_{n,j}$ (per level), $G_n^{\otimes}$ | $G_n$ at every level, $G_n^{\otimes}$ its $J$-fold product | WD/HQ order: Theorem 1's prior at every level. |
| $w_j(\theta,\lambda;y)$ with $(\lambda/(2\sigma_{0j}))^m$ | $w_j(\theta,\lambda)$ with $\lambda^m$, raw $\lambda$ | It is the integrand of `eq:post-random`. Consequence: $C_{{\rm ev},j}$ carries $2^m$. |
| $q_j(\theta;y)$, $Z_j(y)$, $Z_{\mathcal C}(y)$ | $\bar w_j(\theta)$, $\mathcal Z_j$, $\mathcal Z_{\mathcal C}$ | $q$ is the ratio $\kappa'/\kappa$ and $Z_i$ the centered noise in this appendix. |
| $\Pi^G_j$, $\Pi^{\otimes}$, $\Pi_{\mathcal C}$ | $\Pi_j$, $\Pi^{\otimes}$, $\Pi_{\mathcal C}$ | Theorem 1's posterior is $\Pi$. |
| $j_n$ | $j_n$ | The paper had "$j$"; renamed in `pf:sec:mix` because $j$ is the level index in A.11 (J5). |
| $\kappa_T=\kappa\min_l\sigma_{0l}$; $\kappa_j'=\sigma_{0j}\kappa'$ | $\underline\kappa$; written out as $\sigma_{0l}\kappa'$ | "$T$" (for Theorem J) means nothing in the paper; $\underline\kappa$ follows $\underline f$. |
| $M_{I,j}$, $C_{I,j}$, $n_{I,j}$ | $M^{(l)}$, $C^{(l)}$, $n_0^{(l)}$ (scale 1); in the statement $M_j=\max\{\sigma_{0j},\sigma_{0j}^2\}M^{(j)}$, $C_j=C^{(j)}$ | Theorem 1's own names are $M$, $C$, $n_0$; the superscript is the old paper's (4257cdc). |
| $c_S$, $n_S$, $\Omega_S$; $c_{S,j}$, $n_{S,j}$, $\Omega_j$ | $c_{\sup}$, $n_{\sup}$, $\Omega_E\cap\Omega_G$; $c_l$, $n_{\sup,l}$, $\Omega_l$ | $C_s$ is already a constant of this appendix (smoothed truth). |
| $\en^2$, $\dn$ | $\varepsilon_n^2$, $n^{1/(2r)}$ | The paper has no $d_n$ for this ($d_n$ is the denominator bound of `pf:eq:den`). |
| $F_i$ (law of $y_i$) | $F_{y_i}$ | In this appendix $F_i$ is the law of $Z_i$. |

## 5. Helper provenance

**No helper was used.** Every piece was drafted by the lead from the sources, so there was no helper output to read.

## 6. `FINAL.tex` against `rounds/R2/merged.tex`: every hunk

20 single-line replacements and one inserted block (45 lines). "l." is a line of `FINAL.tex`.

| Hunk | What | Status |
|---|---|---|
| l.19 | `corraw` environment definition | not relevant (T32 preamble) |
| l.54, l.68, l.75 | review-record macro and its uses; Corollary R exempt from the proposal tags | not relevant (labels and tags are not folded in) |
| l.66 | title | not relevant |
| l.79 | source note (W17 committed; Lemmas cond and gap complete in T32) | **applied** in the LaTeX comments of `pf:lem:cond` and `pf:lem:gap` |
| l.92 | "The paper-facing statement is Corollary R" | **applied**: `thm:joint` is Corollary R |
| l.212, l.237, l.355 | status lines of `lem:tp`, `prop:proper`, `lem:sup` (the PRE-REVIEW tag removed) | not relevant (status lines) |
| l.316 | status of `lem:eo`: the solved onset $n_b$ is NEW arithmetic | not relevant (the solved form is not used; the paper keeps the conditions of `pf:eq:eo`) |
| l.389 (Y1) | the four-ways sentence on where $\tau$ enters | **applied**: the sentence in "Theorem 1 at each level" of the proof has the four ways (variance; Lipschitz constant and interval lengths; $F_i(0)=\tau$ and differences of $F_i$; the properness factors $\min\{\tau,1-\tau\}$ and $\{\tau(1-\tau)\}^{-n}$) |
| l.391 | heading tag of the justification paragraph | not relevant |
| l.403 (Y2a) | "a threshold or a constant **that depends on $\tau$**" | **applied** verbatim |
| l.403 (Y2b) | item (ii): Lipschitz property; interval of length $|t|$ for either sign of $t$ | **applied** in condensed form (no endpoints are stated, so the sign issue does not arise) |
| l.416, l.428 (H1) | provenance sentence in the status lines of `lem:cond`, `lem:gap` | **applied** in the LaTeX comments; both lemmas are taken from `FINAL.tex` |
| l.467 (Y3a) | status line of Theorem J (record of Round 1) | not relevant |
| l.512-556 (H2) | Corollary R: statement, status, proof, remark on equal scales | **applied**: statement = `thm:joint`; proof = the paragraph "The rescaled problems and a common constant" ($\Lambda0$; support condition at $\underline\kappa$; $\Lambda1$ with $\sigma_{0l}\kappa'\ge\underline\kappa$ and the window inclusion; independence); remark on equal scales = one sentence in Section 3.4 and one in that paragraph |
| l.617 (Y4) | `rem:other`(iv), "can then depend on $\Lambda$" | not relevant (remark not folded in) |
| l.634, l.643 (Y3b) | check list | not relevant |

## 7. Felipe's framing (via HQ and WD): each point

1. **Same setup.** Section 3.4 opens "The setting is that of Section 3.1 at every level, with the same prior for
   the penalty". The prior is $G_n$ with ($\Lambda0$), ($\Lambda1$), the support condition and the constants
   $\kappa$, $\kappa'$, $B_1$, $n_1$ of Theorem 1; the example is the truncated Gamma prior `eq:hyperpriors`
   (Proposition 2). Coordinates are the paper's (the model's $\lambda$). The additions are named as additions, in
   one sentence before the theorem: A and B at every level with the same constants; independent penalties; fixed
   number of levels and fixed levels. $V_j^*\le\bar V$ at every level is in the statement.
2. **Same names.** $M$, $C$, $n_0$, $\kappa$, $\kappa'$, $B_1$, $n_1$, $G_n$, $\ell_n$, $\Delta_n^2$,
   $\E_{\theta^*}$, $\Pi$ keep their meaning. New names only for new objects (table in section 4).
3. **Reduction at one level.** Checked, and it is **true with one qualification**, which the paper states.
   At $J=1$: $\mathcal C=\R^n$, $\Pi_{\mathcal C}$ is `eq:post-random`, $\underline\kappa/\sigma_{01}=\kappa$, the
   conditions, the loss, the rate, the order of the bound and the constant $M$ ($=M_1$) are those of Theorem 1.
   What differs: the expressions of Theorem J (paper Theorem 2) for $C$ and $n_0$, read at $J=1$, would give
   $2C_1+c_1$ in place of $C_1$ and an $n_0$ that also requires $\sigma_{01}s_n\le L/2$ and $\eta_{n,1}\le1/2$.
   Both come from the truncation step, which is absent at one level. T32 states Theorem J for $J\ge2$ only, so the
   paper says "would". Text: last three sentences of the comparison paragraph of Section 3.4; last paragraph of A.11.
4. **Rate and tail compared.** Comparison paragraph of Section 3.4: same rate $n^{-(2k+1)/(2k+2)}$, same order
   $n^{-1/(2k+2)}$; three differences (the loss is the maximum over levels; $M$ and $C$ combine single-level
   constants and depend on $J$; $n_0$ depends in addition on the smallest spacing, because of the supremum-norm
   step and the separation).
5. **Differences not smoothed over.** Section 8 below. Every one is stated as an addition; none needed a GAP note.
6. **Scope (later order).** Only the joint posterior restricted to $\mathcal C$. No statement about the
   unconstrained product: $\Pi^{\otimes}$ appears only as a device of the proof. T32's remarks are left out.
7. **Prior (later order).** Each $\lambda_j$ has the law $G_n$, independently across levels, one $\kappa$ and the
   window constants of Theorem 1. The LaTeX comments in `theory.tex` and `appendix_theory.tex` say that this is a
   special case of T32 (common window constants) and that the T32 proof covers it.
8. **$\sigma$ (Felipe's choice).** Per-level fixed $\sigma_{0j}$. Justification: `methodology.tex`, `subsec:joint`,
   gives every level its own $\sigma_j$ with its own inverse-gamma update (`eq:sigmaupdate` at $\tau=\tau_j$).
   One sentence says that equal $\sigma_{0j}$ give exactly the setting of Theorem 1 (Section 3.4, comparison paragraph).
9. **Shared penalty.** One sentence, first sentence of Remark 3 (Scope): not covered.
10. **Independence.** Said in Section 3.4 (setting and statement), in `subsec:joint`, in the introduction and in
    the conclusion.
11. **Joint-specific constants.** In the statement (the display with $M$, $C$, $c_j$, and the dependence
    sentence) and again in the comparison paragraph.

## 8. T32 vs Theorem 1 setup differences

| # | Item | Paper Theorem 1 (`thm:contraction`) | T32 Theorem J | Paper Theorem 2 (= Corollary R) | Stated as an addition? |
|---|---|---|---|---|---|
| D1 | Coordinates of the prior | $G_n$ on the model's $\lambda$; $\ell_n=\kappa n^{(2k+1)/2}$ on that scale | $G_{n,j}$ on the unit-scale penalty $\sigma_{0j}\lambda_{{\rm raw},j}$, with one unit-scale $\kappa$ | The paper's: $G_n$ on the model's $\lambda_j$. The proof maps to T32 with $\underline\kappa=\kappa\min_l\sigma_{0l}$ (T32's $\kappa_T$) and $\sigma_{0l}\kappa'$. | No addition needed. The map is the first paragraph of the proof; exact when the scales are equal. |
| D2 | Law of the penalty across levels | one level | a law per level | the same $G_n$ at every level | Not an addition; a special case of T32. |
| D3 | Window constants | $(\kappa',B_1,n_1)$ | per level $(\kappa_j',B_{1j},n_{1j})$ | $(\kappa',B_1,n_1)$, as Theorem 1 | Special case of T32. |
| D4 | Independence of the penalties | does not arise | product prior | "independent under the prior" | **Addition** (holds in `eq:joint_target`). |
| D5 | Scale | one fixed $\sigma_0$ | fixed $\sigma_{0j}$ per level | fixed $\sigma_{0j}$ per level | Generalization; equal scales give Theorem 1's setting. |
| D6 | Assumptions on the data | A, B at $\tau$; $V^*\le\bar V$ | A, B at every level with common $(L,\underline f,\bar f)$; $V_j^*\le\bar V$ | same as T32 | **Addition** (uniform over the levels; Appendix B says it costs nothing for finitely many fixed levels). |
| D7 | Levels | one | $J\ge2$ fixed, fixed levels | same as T32 | **Addition** (Remark 3: a grid that refines with $n$ is not covered). |
| D8 | Posterior | `eq:post-random` | $\Pi_{\mathcal C}$: product of the single-level posteriors conditioned on $\mathcal C$ | `eq:joint-post` | The object of the theorem. |
| D9 | Loss / norm | $\Delta_n^2$ | $\max_j\Delta_n^2$; the supremum norm is used inside the proof only | same as T32 | Stated ("First, the loss ..."). |
| D10 | $M$ | exists; depends on $(k,L,\underline f,\bar f,\bar V,\sigma_0,\kappa,\kappa',B_1)$ | $\max_j\max\{\sigma_{0j},\sigma_{0j}^2\}M_{I,j}$ | $\max_jM_j$, with $M_j$ the constant of Theorem 1 at level $j$ and scale $\sigma_{0j}$, $\kappa\min_l\sigma_{0l}/\sigma_{0j}$ in place of $\kappa$ | Stated. With unequal scales $M_j$ is **not** Theorem 1's constant at its own $\kappa$; the paper says so. |
| D11 | $C$ | exists | $\sum_j\{2C_{I,j}+c_{S,j}\}$ | $\sum_j(2C_j+c_j)$; depends on $J$ | Stated. |
| D12 | $n_0$ | depends also on $n_1$; the statement does not say "free of $\tau$" for $n_0$ (its proof does) | `eq:n0`; depends on the levels only through the smallest spacing | same as T32 | Stated. The $\tau$-freeness of the single-level $n_0$ is read from the proof of Theorem 1, inside the proof of Theorem 2; the statement of Theorem 1 is unchanged. |
| D13 | Properness | every $n>k+1$, every data-free probability law | every $n>r$, any probability laws; the factor is $(\lambda/2)^m$ | same; the paper's integrand has $\lambda^m$, so $C_{{\rm ev},j}$ has $2^m$ | Not an assumption. |
| D14 | Form of the statement | existence and dependence of the constants | formulas for $M$, $C$, $n_0$ and a four-item dependence list | existence, then the formulas for $M$, $C$, $c_j$, then the dependence sentence; `eq:n0` is in the appendix (`pf:eq:n0`) | J2 below. |

## 9. Judgment calls (where I adapted T32's wording or structure)

- **J1. The statement.** Corollary R in the paper's notation and in Theorem 1's sentence order. Left out of the
  statement, because they are in the setting of Section 3.4 or in the appendix: the three conditions (they are
  ($\Lambda0$), ($\Lambda1$), the support condition of Section 3.2), the displayed joint density (it is
  `eq:joint-post`), the definitions of $\kappa_T$, $\kappa_j'$, $B_{1j}$, $n_{1j}$ and the sentence "the laws
  $G_{n,j}$ ... satisfy the hypotheses of Theorem J" (first paragraph of the proof).
- **J2. $M_j$ and $C_j$ in the statement.** Corollary R defines $M_{I,j}$, $C_{I,j}$ through the unit-scale problem.
  The main text has no unit-scale problem, so the statement says "the constants of Theorem 1 at the level
  $\tau_j$ and the scale $\sigma_{0j}$, with $\kappa\min_l\sigma_{0l}/\sigma_{0j}$ in place of $\kappa$". By
  `pf:sec:reduction` this is $M_j=\max\{\sigma_{0j},\sigma_{0j}^2\}M_{I,j}$, $C_j=C_{I,j}$; the sentence after
  `pf:eq:MC` says so. $c_j$ is written with $1/(k+1)$ for $1/r$. **This is the place for the WD diff to look at first.**
- **J3. Order of A.11.** T32: `ev`, `tp`, `proper`, the single-level section (`scale`, `eo`, `den`, `local`, `sup`,
  Theorem 1), then `cond`, `gap`, Theorem J, Corollary R. Paper: `ev`, `tp`, `proper`, `cond`, `gap`, `sup`, then
  one proof that starts with the reduction of Corollary R. `cond` follows from `tp` alone, and the old paper
  (4257cdc) had the order `cond`, `gap`, `sup`.
- **J4. Lemma 20 (`pf:lem:sup`) cites instead of re-deriving.** T32 re-derives numerator, denominator and ratio.
  The paper already has them as `pf:eq:den` and `pf:eq:out` in the proof of Theorem 1, so the proof of Lemma 20
  cites those two displays and `pf:eq:mix`. The NEW arithmetic (the deterministic $\eta_n$, the constant
  $c_{\sup}$, the limits) is written out as in T32. X2 ("$W'=W$ as sets; the support condition is not used for
  the denominator") is already in the paper's "Denominator" paragraph; the proof of Lemma 20 repeats it in one clause.
- **J5. Two renames in existing (W17) text**, both to avoid a clash with A.11: the Jacobian $j\to j_n$ in
  `pf:sec:mix` ($j$ is the level index, and T32 writes $j_n$); the local $s_n\to\gamma_n$ in the proof of the
  truncated Gamma proposition ($s_n$ is the supremum-norm radius of Lemma 20). No mathematics changed.
- **J6. $\lambda^m$, not $(\lambda/2)^m$**, in $w_j$, so that $w_j$ is the integrand of `eq:post-random`;
  $C_{{\rm ev},j}=2^mj_n\,r!\,V_r(\sigma_{0j}/a_j)^r$. The factor cancels in every ratio.
- **J7. The X1 justification paragraph is condensed.** T32's T1 to T11 list with W16 line numbers becomes a
  pointer to the list of thresholds at the end of `pf:sec:main` plus the four-ways sentence. See section 3.
- **J8. No table of constants** (W17 precedent). `pf:eq:MC`, `pf:eq:n0`, $c_l$ and the dependence sentences
  carry the content. The level-wise $C_{1,j}$, $C_{D,j}$, $B_j$, $C_{1,j}'$, $\alpha_{n,j}$ are not written out:
  they are the constants of `pf:sec:main` for the rescaled problem.
- **J9. The conclusion's next step.** The old one (a joint contraction result) is now done. I replaced it by
  "a contraction result for the posterior in which the scale has a prior, as in the samplers; Theorems 1 and 2
  hold the scales fixed". This is my choice of a next step, not T32's; **the owner should confirm or replace it.**
- **J10. Remark 3 (Scope).** Built from T32's X8 paragraph ("can therefore require a very large $n$, the more so
  for a small $\kappa$ or a small gap"), the old paper's Scope remark (the $n^{-13/70}$ order, fixed levels) and
  `rem:other`(iv) (shared penalty). I wrote "the theorem does not describe the posterior at smaller sample
  sizes" in place of the old remark's "conditioning on $\mathcal C$ can change the posterior materially", which
  T32 does not prove. I did not carry T32's sentence that the single-level $n_{I,j}$ is far above practical
  sample sizes at $\kappa=10^{-4}$: it is a statement about Theorem 1 that the paper does not make.
- **J11. Appendix B.** The new paragraph says that common constants over finitely many fixed levels are the
  minimum of $\underline f$ and $L$ and the maximum of $\bar f$ and $\bar V$. This is elementary and is not in T32.
  No number was added to the tables.
- **J12. The properness sentence in Section 3.4** keeps Theorem 1's wording ("every probability distribution
  $G_n$ on $(0,\infty)$ that does not depend on the data"). Proposition 1(a) needs no data-freeness; the main
  text states the narrower, parallel form.
- **J13. Lemmas 17, 18 and Proposition 1 are stated for one law $G_n$ at every level**, not for T32's distinct
  $G_{n,j}$ ("only as far as the proof needs them"). The proofs are unchanged.

## 10. One tooling incident (caught and fixed)

To fix five overfull boxes at once I used a short script with exact-match replacements. It reported the right
counts, but one replacement lost a backslash: `\\` at the end of an `align*` row became `\`. The build did not
fail; the display stayed overfull, which is how I found it. I fixed the line with a direct edit, then searched all
section files for a line ending in a single backslash (the only hit is the original `:\` in `methodology.tex`) and
for carriage returns (none), and re-read the diff of the file. Every other edit in W18 was a direct, targeted edit.

## 11. Open questions for Theory, and what I am unsure of

1. **J2:** is "the constants of Theorem 1 at the level $\tau_j$ and the scale $\sigma_{0j}$, with
   $\kappa\min_l\sigma_{0l}/\sigma_{0j}$ in place of $\kappa$" an acceptable paper-notation reading of Corollary R's
   "$M_{I,j}$, $C_{I,j}$ for the unit-scale problem with prior constants $(\kappa_T,\sigma_{0j}\kappa',B_1)$"?
   I derived the equivalence from `pf:sec:reduction`; Theory has not seen this wording.
2. **Unequal scales.** With unequal $\sigma_{0j}$ the single-level constants are taken at a $\kappa$ smaller than
   the prior's own. Applying Theorem 1 at each level at its own $\kappa$ would give the plain statement "$M$ is
   the largest of Theorem 1's constants", but then the supremum-norm radius differs across levels, which is
   T32's unclaimed `rem:kappaj`. I followed Corollary R. If Theory later proves the level-specific form, the
   statement can be simplified.
3. **$J=1$.** The paper says Theorem 2 "reduces to" Theorem 1 and names the two expressions that differ. T32 is
   silent on $J=1$. Is the wording acceptable?
4. **Page count.** +11 pages: the main text gains 3 (Section 4 starts on page 17, was 14; Section 3.4 itself is
   about 2 pages, and the rest is page breaks), A.11 is about 7 pages (46 to 53), and one more page comes from
   the new paragraph of Appendix B and page breaks after it. If this is too long, the candidates to cut are the four-step overview
   at the start of A.11 (it repeats the main-text sketch), the last paragraph of A.11, and the proof sketch in
   Section 3.4. I cut nothing.
5. **Unsure:** whether the theorem statement should carry the display with $M$, $C$, $c_j$ at all. Theorem 1's
   statement has no formulas; the WD summary of Corollary R lists them, so they are in. Moving the display to the
   paragraph after the theorem would be a two-minute edit.
6. **Unsure:** `appendix_assumptions.tex` now speaks about Theorem 2 without computing the separation for the
   simulated levels. My arithmetic for the six upper levels is in `MISMATCH_LIST.md` (section A, first row), not
   in the paper.
