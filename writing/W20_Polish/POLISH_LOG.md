# W20 — presentation polish and end-to-end consistency

**Lead:** Claude Fable 5.2 (sub-agent, claude-personal). **Date:** 2026-12-06. **Baseline:** commit `2161856`, 75 pp.

**Result:** 76 pp. Build with `latexmk -g` in `paper/` (MiKTeX): 0 errors, 0 undefined references or citations, 0 overfull boxes, 0 LaTeX warnings, 0 BibTeX warnings. **Not committed, not pushed.**

**Helpers:** none. Every edit is mine; no Opus helper was used.

**Inputs followed:** `BRIEF.md` (scope, hard limits, widened mandate, HQ P9 rulings 1, 3, 4, 6); the task order; and the messages relayed by WD during the task:
- HQ's rulings on W19b's six open items;
- the arrival of `engineering/PAPER_FACTS_W20.md` (commit 420b63e) with HQ's four rulings on its use;
- Theory's confirmation of the $n_{\mathrm{dir}}$ heuristic (the sentence stays as it was);
- the request for a separate list of the renames in `theory.tex` and `appendix_theory.tex` (Section 3 below).

**Files edited:** all fifteen files of `paper/sections/` except `appendix_simulations.tex` and `appendix_data_application_plots.tex`; `paper/references.bib`; `writing/W18_Joint_Theorem/MISMATCH_LIST.md` (section G appended). `paper/main.pdf` was rebuilt. `paper/main.tex` was not edited.

Line numbers are those of the working tree after W20 unless marked "old" (commit `2161856`).

---

## 1. What changed, by section

### Abstract (`abstract.tex`)
- **Cost:** "the cost per sweep is linear in the sample size $n$" → "the cost of this step is linear in the sample size $n$" (the P-MALA step).
- **Bound $\bar V$:** new clause, "the results require two conditions on their distribution functions near the quantiles and a bound $\bar V$ on the total variation of the true quantile curves".
- **Accuracy:** new sentence, "The numerical results were obtained with an earlier version of the sampler, in which the prior on the penalty is not truncated." The simulation sentence now reads "its mean squared error". No number changed.
- One long sentence was split in two.

### 1 Introduction (`introduction.tex`)
- Equation (1), the data model, lost its number: nothing referred to it.
- The contributions paragraph, about thirty lines long, is now three paragraphs: the model, the contributions, and the numerical results.
- **Cost (l.24):** "the cost per sweep grows linearly with $n$" → "the cost of a P-MALA move grows linearly with $n$. A sweep also draws the trend exactly along a fixed set of directions, at $O(n\log n)$ operations per direction, and each fit computes these directions once by a dense eigendecomposition (Section 2.5)."
- **Bound $\bar V$ (l.24):** "and a bound $\bar V$ on the total variation of the true quantile curves".
- **Accuracy (l.26):** new sentence before the simulation summary: the numerical results were obtained with earlier versions of the samplers, with the Gamma prior of $\lambda$ without the truncation (Appendix C.7).

### 2 The model and the algorithm (`methodology.tex`)
- **Renames:** box bounds $\ell_j,u_j\to\underline\theta_j,\bar\theta_j$ in (19); the unused names $q$, $q_j$ of the proposal densities removed from (14) and (21). See Section 2.
- **Equation numbers:** the data model, the envelope, its gradient and the conditional of $\theta_j$ lost their numbers (unreferenced). The labels `eq:datamodel`, `eq:envelope`, `eq:envelope_grad`, `eq:joint_conditional` were removed.
- **Equation (3)** (`eq:hyperpriors`): its number was pushed to a line of its own; the spacing inside the display was reduced so that it fits. The content and the W19b comment above it are unchanged.
- **Terminology:** the name "line draws" is introduced in step 1 of Section 2.4 and used afterwards in place of "the draws along the fixed directions" (four places). The symbol $n_{\mathrm{dir}}$ is introduced there too.
- **Cost (new paragraph at the end of Section 2.5, l.178):** the cost of a sweep and the one-off eigendecomposition. See Section 5.
- **Section 2.6:** "Under (18) the penalties ... are independent under the prior" → "In (18) ...".
- **Algorithm 1:** float specifier `[h!]` → `[!htbp]`. This is the source of the old "`!h' float specifier changed to `!ht'" warning; it did not fire in the baseline build, and it can no longer fire.
- **Algorithm 2, line 9:** it wrapped onto a second, unindented line. Now "**if** $\theta_j^\star\notin B_j$ **then** reject; **else** accept with probability $\min(1,\alpha_j)$, $\alpha_j$ from (22)".

### 3 Posterior contraction (`theory.tex`)
- **Theorem statements, assumptions and conditions: untouched.**
- **Renames** in Section 3.4 only: integrand $w_j\to\Psi_j$; single-level constants $M_j,C_j,c_j\to M_{(j)},C_{(j)},c_{(j)}$; level index $h\to l$ in the definition of $\underline\kappa$. See Sections 2 and 3.
- **Section 3.2, first sentence:** "We can now state the conditions on the prior $G_n$ of the penalty: one on ..." → "The prior $G_n$ of the penalty is subject to three conditions: one on ...". The same opening, "We can now state", was used twenty lines earlier for the assumptions.
- **Section 3.4:** "..., with $\underline\kappa/\sigma_{0j}$ in place of $\kappa$, where $\underline\kappa=\dots$" → "..., and $\underline\kappa=\dots$" (two "where" in one sentence).
- **Section 3.5 (HQ ruling on W19b item 5), l.151:** the first sentence is now a statement about the target posteriors. Before: "so Theorems 1 and 2 cover the penalty as the samplers of Section 2 treat it". After: "The posteriors that the samplers of Section 2 target, (7) for a single level and (18) for several levels, therefore have a prior on the penalty that Theorems 1 and 2 cover". The paragraph on the scale, which states the gap, is unchanged.

### 4 Simulations and data applications
Prose and presentation only. **No number, table value or result claim changed** (Section 8, check 3).
- **`numerical.tex` l.3:** the mandatory note (HQ ruling 3).
- **`simulations.tex` l.19:** the sentence on the "three updates" rewritten (Section 4, item 5).
- **`simulations.tex` l.92:** the joint runs are those of an earlier version, and a sentence says that they do not illustrate Theorem 2 (HQ ruling 6).
- **`simulations.tex`, Tables 3 and 4:** the two `table` blocks were moved up, unchanged, to follow the first paragraph of Section 4.1.2. Before, Table 3 was printed inside Section 4.2, above the timing figure; now Tables 3 and 4 are with their text, and Table 5 and Figure 1 are with Section 4.2.
- **`scalability.tex` l.6, l.46, l.48:** the text says what was timed (Section 5). A stray blank line after the heading was removed.
- **`air_simulation.tex` l.9:** the prior is called untruncated, and the conditional is described as that of these runs (Section 4, item 7).
- **`data_application.tex` l.5:** "We apply earlier versions of the individual sampler".

### 5 Conclusion (`discussion.tex`)
- **Cost:** "the cost per sweep grows linearly with $n$" → "The cost of this step is linear in $n$; a sweep also includes $n_{\mathrm{dir}}$ exact line draws, at $O(n\log n)$ operations each, and each fit computes their directions once by a dense eigendecomposition (Section 2.5)."
- **Bound $\bar V$:** added to the sentence on the two conditions.
- **Accuracy:** "The numerical results illustrate the two samplers." → "The numerical results were obtained with earlier versions of the two samplers, in which the prior of the penalty is not truncated (Appendix C.7); they will be updated with the samplers of Section 2." The timing sentence gained "in which the sweep of Bayesian-PMALA has no line draws". No number changed.

### Appendix A (`appendix_theory.tex`)
- **No statement, constant, bound or proof step changed.** The word-level diff contains only the items below.
- **Renames** (Section 3): $w_j\to\Psi_j$ in A.1 and A.12; $M_l,C_l,c_l\to M_{(l)},C_{(l)},c_{(l)}$ and $\Omega_l,\Omega\to\Omega_{\sup,l},\Omega_{\sup}$ in the proof of Theorem 2; the indicator macro.
- **A.1:** the first sentence, "This subsection collects the notation that the proofs share", repeated the roadmap three lines above it and was removed. The clause "this is the $\mathbbm 1$ of Section 2" and the clause on the level index $h$ of Section 3.4 were removed: both described differences that no longer exist. The last sentence, on the letter $\Omega$, was reworded for the new names.
- **Proof of Theorem 2, l.832:** "The subscript is the level" → "The subscript in parentheses is the level".
- **Titles of the 20 lemmas and 2 propositions:** first letter capitalized ("Lemma 1 (Coordinates)"), as for the assumptions and remarks of Section 3.

### Appendix B (`appendix_assumptions.tex`)
- One clause added: "where $\varphi$ is the standard normal density, $z_\tau$ its $\tau$-quantile". Both symbols were used without a definition (W19 audit, "outside the proofs").

### Appendix C (`appendix_pmala.tex`)
- **Renames:** box bounds in C.3 and C.4; $\lambda^\star\to\lambda^{\mathrm{prop}}$ in C.1. See Section 2.
- **C.4:** "where $\ell_n$ is the lower bound of the prior (3)" removed. It was there only to separate $\ell_n$ from the box bounds $\ell_i$, which are now $\underline\theta_i$.
- **C.5, warm-up:** the rationale sentence removed and Engineering's sentence on the hold of $\lambda$ added (Section 5). $W_j$ is now defined where it is first used: "$M_j=W_j=\mathrm{diag}(w_{1j},\dots,w_{nj})$".
- **C.5, line draws:** the cost sentence now states the $n+m$ breakpoints and the one-off eigendecomposition (Section 5). The $n_{\mathrm{dir}}$ heuristic sentence is unchanged.
- **C.6:** the run settings of the current sampler, and "None of the fits reported in Section 4 was run with these settings" (Section 5).
- **C.7:** title kept, as HQ confirmed. No text change.
- **C.8:** the first paragraph is headed "Individual sampler, earlier versions" and opens with "The checks of this paragraph were run with the untruncated draw of $\lambda$" (W17 mismatch list, row on the exactness checks). New paragraph "Individual sampler, current version" (Section 5).

### Bibliography (`references.bib`)
- Three titles were printed with lowercased proper names: "bayesian" (Onizuka et al.; Sriram et al.), "laplace" (Sriram et al.) and "$l_1$" for $L_1$ (Knight). Braces added.
- The `tibshirani2014adaptive` entry was re-indented and its unused `publisher` field removed.
- All 36 cited entries were read in the output: authors, year, journal, volume, number and pages are present, and the style is uniform. Uncited entries were left in the file.

---

## 2. Renames

**Rule followed.** A rename was applied when one symbol had two meanings that a reader meets together, or when two notations stood for one object. The least disruptive side was renamed. Each rename is a pure substitution, with one exception that is marked.

| # | Before → after | Reason | Files and lines |
|---|---|---|---|
| R1 | Box bounds $\ell_j,\ u_j$ → $\underline\theta_j,\ \bar\theta_j$. With the level index dropped: $\ell,u,\ell_i,u_i$ → $\underline\theta,\bar\theta,\underline\theta_i,\bar\theta_i$. | Open overlap 1: $\ell_j$ against the lower bound $\ell_n$ of the prior, which stood side by side in Appendix C.4. It also removes a second clash, $u_j$ against the directions $u$ of the line draws (C.5) and the $u_i$ of (5). Underline and bar already mark lower and upper bounds in the paper ($\underline f,\bar f,\underline\kappa,\bar V$). | `methodology.tex` l.207–209 (`eq:joint_box`). `appendix_pmala.tex` l.40, 42, 48 (`eq:box_qp`), 54, 56, 78. |
| R2 | Single-level constants $M_j,C_j,c_j$ → $M_{(j)},C_{(j)},c_{(j)}$ (Section 3.4); $M_l,C_l,c_l$ → $M_{(l)},C_{(l)},c_{(l)}$ (Appendix A). | Open overlap 2: the metric $M_j$ of level $j$ (Sections 2.6–2.7) against the constants $M_j$ (Section 3.4). The constants were renamed because they occur at far fewer places than the metric. The same rename settles W19 proposal 3 for $M_1$, $C_1$, $c_1$. | `theory.tex`, `appendix_theory.tex`: Section 3. |
| R3 | Integrand $w_j(\theta,\lambda)$ → $\Psi_j(\theta,\lambda)$; $\bar w_j(\theta)$ → $\bar\Psi_j(\theta)$. | Open overlap 3: against the weights $w_i$, $w_{ij}$ of Section 2 and against $\bar w=n^{-1}\sum_iw_i$ of Appendix C.2. $\Psi$ was not in use anywhere. | `theory.tex`, `appendix_theory.tex`: Section 3. |
| R4 | Events of the proof of Theorem 2: $\Omega_l$ → $\Omega_{\sup,l}$; $\Omega$ → $\Omega_{\sup}$. | W19 proposal 1. $\Omega_l$ was $\Omega_E\cap\Omega_G$ at level $l$, and not the $\Omega$ of the proof of Theorem 1 at level $l$. The new names match $c_{\sup}$, $n_{\sup,l}$. | `appendix_theory.tex`: Section 3. |
| R5 | Level index $h$ → $l$ in $\underline\kappa=\kappa\min_{1\le l\le J}\sigma_{0l}$. | W19 proposal 9. Section 3.4 wrote $h$ and the proof wrote $l$ for the same index. | `theory.tex` l.135. |
| R6 | Indicator in Appendix A: `\ind` = $\mathbf 1$ → $\mathbbm 1$. | W19 proposal 16. The indicator was $\mathbbm 1$ in Sections 1–2 and Appendix C and $\mathbf 1$ in Appendix A, while $\mathbf 1$ is the all-ones vector in Section 2 and Appendix C. One macro line. | `appendix_theory.tex` l.20; it acts on all 29 uses of `\ind`. |
| R7 | Proposal of the rejection sampler, $\lambda^\star$ → $\lambda^{\mathrm{prop}}$. | W19b's new symbol. It was almost the same glyph as the comparison penalty $\lambda^{*}$ of Appendix A, with an unrelated meaning. | `appendix_pmala.tex` l.16, 18 (three occurrences). |
| R8 | **Not a substitution: two names removed.** "$\theta^\star\sim q(\cdot\mid\theta)=\mathcal N(\dots)$" → "$\theta^\star\mid\theta\sim\mathcal N(\dots)$", and the same for $q_j$. | W19b brought the spline dimension $q$ and $P_q$ into Sections 2.4 and 2.7, where $q$ and $q_j$ already named the proposal densities; (21) and $P_q$ were six lines apart. The names $q$ and $q_j$ of the densities were used nowhere else, and the text refers to them as "the Gaussian proposal density (14)". Removing them touches two displays; renaming the dimension would have touched about 25 places. The distribution stated is the same. | `methodology.tex` l.158 (`eq:pmala_proposal`, old l.161), l.268 (`eq:joint_proposal`, old l.269). |

### Considered and not applied

| W19 item | Decision and reason |
|---|---|
| 2: $b_0$ (prior rate) against $b_0(t)$ in Pascal's rule | Harmless. $b_0(t)$ occurs once, with its argument, two lines after the definition of $b_p$; the prior rate does not occur within thirty pages of it. |
| 3: $B_1$, $B_2$ against the boxes $B_j$ | Harmless. The boxes carry a generic index and live in Section 2 and Appendix C; $B_1$ is in the theorem statements, which are not to be touched. |
| 4: $J$ knots against $J$ levels | Declared in A.1 and at the head of A.12; the two never meet in one proof. A rename would touch every statement of A.6–A.11. |
| 5, 6, 10, 11, 12, 13: $x$, $t$, $K$, $W$, $A$/$B$, $a_j$ | Each second meaning is local to one proof and defined at its use; A.1 lists the shared meaning. |
| 7: $\ell_i(t)$, $m_i(t)$ against $\ell_n$, $m$ | Not applied. With R1 the remaining pair is a function with an argument against a constant. The proposed names, $\widehat{\mathcal L}_i$ and $\mathcal L_i$, would meet $\widehat{\mathcal L}^{(i)}$, $\bar{\mathcal L}$ and $\bar\ell_i$ in the proofs of Lemmas 8 and 12, and would change the statements of Lemmas 2 and 8. |
| 8: $\lambda^{*}$, the comparison penalty | Not applied: about twenty sites in Lemma 9 and the proof of Theorem 1, each one glossed "comparison penalty". The near-twin $\lambda^\star$ was renamed instead (R7). |
| 9, second part: shift $h\in\R^m$ in Lemma 5 | Harmless. Lemma 5 is stated for a general matrix and uses no knot spacing. |
| 14: $N$ against $N_\lambda$ | Harmless: $N_\lambda(B)$ is always written with its subscript. W19b had already removed $Q$. |
| 15: constants of the rescaled problem | Declared twice (A.1, end of A.3). |
| 17: subscript $o$ against $0$ | Harmless: the only close pair, $C_o$ and $C_0$, is in two different proofs. |
| W19b: $n_{\mathrm{dir}}$, $\tilde\lambda$, $a_\lambda$, $b_\lambda$, $s_\lambda$ | No clash found. |

One further near-clash is **not** in the lists I was given and was left for HQ (Section 9, item 3): the P-MALA proposal $\theta^\star$ against the truth $\theta^{*}$.

---

## 3. Renames in theory.tex / appendix_theory.tex (for Theory's line mapping)

**Line mapping.**
- `appendix_theory.tex`: **no line moved.** The file has 889 lines before and after; every edit is inside a line. Old line $n$ = new line $n$.
- `theory.tex`: one comment line was added before old l.150. Old l.1–149 = new l.1–149; old l.150–152 = new l.151–153.

**Equation numbers.** Five unreferenced equations of Sections 1–2 lost their numbers. In Appendix A every equation number is **five lower** than in the PDF of `2161856`: old (33)–(57) = new (28)–(52). The full map is in Section 7. Lemma, proposition, theorem, section, table and figure numbers are unchanged.

**No theorem statement, assumption or condition was edited.** `thm:contraction` (l.72–78) and `thm:joint` (old and new l.123–129) are byte-identical.

### theory.tex

| Rename | Before → after | Labels of the objects touched | Lines (old = new) |
|---|---|---|---|
| R3 | $w_j$ → $\Psi_j$ | the unlabelled display that defines the integrand; `eq:joint-post` | 109; 113–114 |
| R2 | $M_j,C_j,c_j$ → $M_{(j)},C_{(j)},c_{(j)}$ | the two provenance comments above `thm:joint`; the unlabelled display "Theorem 2 holds with the constants"; the text of `sec:joint-result` | 121–122 (comments); 133; 135; 139 |
| R5 | index $h$ → $l$ in $\underline\kappa$ | text of `sec:joint-result` | 135 |

Other edits in this file, not renames: l.54 (first sentence of `sec:prior-conditions`, wording); l.135 ("where" → "and"); old l.150 → new l.150–151 (first sentence of `sec:theory-remarks`, with a comment line above it).

### appendix_theory.tex

| Rename | Before → after | Labels of the objects touched | Lines (old = new) |
|---|---|---|---|
| R6 | macro `\ind`: $\mathbf 1$ → $\mathbbm 1$ | the macro definition; through it every indicator of the appendix, among them `pf:eq:pascal`, `pf:eq:vol`, `pf:lem:check`, `pf:lem:shell`, `pf:eq:joint`, `pf:eq:tonelli` | 20 |
| R3 | $w_j$ → $\Psi_j$; $\bar w_j$ → $\bar\Psi_j$ | `pf:sec:notation` (paragraph "Several quantile levels") | 89, 91 |
| R3 | same | `pf:sec:joint`, opening displays | 647, 651 |
| R3 | same | `pf:eq:joint` | 656–657 |
| R3 | same | sentence before `pf:lem:ev`; `pf:lem:ev` (statement and proof) | 664; 671; 679, 681 |
| R3 | same | `pf:lem:tp` (a); `pf:eq:tonelli`; proof of `pf:lem:tp` | 689; 693–694; 707, 710, 712–713 |
| R3 | same | proof of `pf:prop:proper` (b) | 733 |
| R2 | $c_l$ → $c_{(l)}$ | `pf:sec:notation` (index of constants) | 101 |
| R2 | $M_l,C_l,c_l$ → $M_{(l)},C_{(l)},c_{(l)}$; $c_j$ → $c_{(j)}$ at l.860 | proof of `thm:joint`: a provenance comment; the unlabelled display of $c_{(l)}$; `pf:eq:MC`; the sentence after `pf:eq:MC`; the sentence after `pf:eq:n0`; the last display of the "Expectation" step; the paragraph after the proof | 804; 819; 821; 830; 832; 837; 860; 866 |
| R4 | $\Omega_l$ → $\Omega_{\sup,l}$; $\Omega$ → $\Omega_{\sup}$ | `pf:sec:notation` (index of events, last sentence) | 101, 104 |
| R4 | same | proof of `thm:joint`: text before `pf:eq:sup-l`; `pf:eq:MC`; the union bound after `pf:eq:n0`; text before `pf:eq:Cc`; the "Transfer" and "Expectation" steps; the paragraph after the proof | 821; 830; 837; 843; 848, 852; 858, 860; 866 |

**Not renamed, on purpose:** the local $w_j$ of the proof of `pf:lem:qshift` (l.262), which is a coordinate of an integration variable; the $\Omega$ of `pf:lem:shell` and of `pf:sec:main` (l.502–620); $M^{(l)}$, $C^{(l)}$, $n_0^{(l)}$, $n_{\sup,l}$, $\eta_{n,l}$; $M_1$ of `pf:eq:M1`, $C_1$, $c_1$.

Other edits in this file, not renames:
- l.29: first sentence of A.1 removed;
- l.38: clause on the $\mathbbm 1$ of Section 2 removed;
- l.89: clause on the index $h$ removed;
- l.104: last sentence of A.1 reworded;
- l.832: "The subscript is the level" → "The subscript in parentheses is the level";
- the titles of 22 lemmas and propositions capitalized, at l.141, 178, 218, 240, 254, 281, 295, 318, 343, 387, 396, 406, 429, 489, 501, 668, 685, 717, 739, 753, 770, 873.

---

## 4. Accuracy fixes (what was run)

No number changed in any of them.

| # | Where | Before | After |
|---|---|---|---|
| 1 | `abstract.tex:2` | "In simulations ..., the mean squared error of the sampler is within a factor of 1.22 ..." | Preceded by "The numerical results were obtained with an earlier version of the sampler, in which the prior on the penalty is not truncated." |
| 2 | `introduction.tex:26` (old l.23) | The simulation summary, with no qualification. | Preceded by "The numerical results of Section 4 were obtained with earlier versions of the samplers, in which the prior of $\lambda$ is a Gamma distribution without the truncation (Appendix C.7)." |
| 3 | `discussion.tex:8` | "The numerical results illustrate the two samplers." | "The numerical results were obtained with earlier versions of the two samplers, in which the prior of the penalty is not truncated (Appendix C.7); they will be updated with the samplers of Section 2." |
| 4 | `numerical.tex:3` (mandatory note) | none | "The results reported here were produced with the earlier prior of the penalty, a Gamma distribution without the truncation of (3), and with earlier versions of the two samplers (Appendix C.7); they will be updated with the method of Section 2." |
| 5 | `simulations.tex:19` | "For these interior levels the sampler of Section 2.4 is run with three updates, stated in Appendix C.7: the chain starts from a running-median fit ... rather than from $\by$, $\lambda$ is held ..., and the interweaving step keeps a spline component ..." | "the untruncated priors ...". "These fits were run with an earlier version of the individual sampler (Appendix C.7). It has the pilot-fit start, the warm-up and the spline interweaving step of Section 2.4; it differs from that sampler in the prior of $\lambda$, which has no lower bound, in the start $\lambda^{(0)}=m$, in a capped metric, in having no line draws, and in a step size that is adapted over the whole run." Every item is from Appendix C.7 as W19b left it. |
| 6 | `simulations.tex:92` | "The joint sampler of Section 2.6 fits $\tau\in\{\dots\}$ together. The individual sampler, ..." | "An earlier version of the joint sampler of Section 2.6, in which the Gamma prior of each penalty is not truncated (Appendix C.7), fits ... together. These runs do not illustrate Theorem 2: the theorem is asymptotic, its sample size $n_0$ depends on the smallest spacing of the levels, here $0.01$ at $n=500$, and it requires the support condition and fixed scales, neither of which holds in these runs. The earlier individual sampler, ..." |
| 7 | `air_simulation.tex:9` | "we therefore use $\lambda\sim\mathrm{Gamma}(n,b_0)$: in the full conditional (11), $\mathrm{Gamma}(a_0+m,\ b_0+\lVert D\theta\rVert_1)$, ..." and "the rate of (11)". Equation (11) is now the truncated conditional with rate $b_0n^{-(k+1)}$, so the identification was false. | "the untruncated prior ...: in the full conditional of these runs, $\mathrm{Gamma}(a_0+m,\ b_0+\lVert D\theta\rVert_1)$, which is (11) with the rate $b_0$ in place of $b_0n^{-(k+1)}$ and without the restriction, ..." and "the rate of this conditional". |
| 8 | `data_application.tex:5` | "We apply the individual sampler of Section 2.4" | "We apply earlier versions of the individual sampler of Section 2.4" |
| 9 | `scalability.tex:6`, `:46`, `:48` | "Bayesian-PMALA computes two proximal maps ..., so its sweep costs $O(n)$." "For Bayesian-PMALA it grows linearly with $n$". "Two points qualify this comparison." | "The timed version of Bayesian-PMALA is an earlier one, whose sweep has no line draws: its trend update computes ..., so its sweep costs $O(n)$." "For the timed version of Bayesian-PMALA it grows linearly ...". "Three points ... Third, the sweep of Section 2.4 adds the line draws to the timed sweep, at $O(n\log n)$ operations per direction, and one dense eigendecomposition per fit (Section 2.5); its time per sweep is not reported here." |
| 10 | `appendix_pmala.tex:171` (C.8) | "Individual sampler." | "Individual sampler, earlier versions. The checks of this paragraph were run with the untruncated draw of $\lambda$." |
| 11 | `appendix_pmala.tex:124` (C.6) | The settings sentence led straight into the table of the reported runs. | "None of the fits reported in Section 4 was run with these settings: Table 9 lists ..." |
| 12 | `theory.tex:151` (Section 3.5) | A claim about the samplers. | A claim about the target posteriors (HQ ruling). |

**The $n=500$ joint tables** are never presented as an illustration of Theorem 2. The text now says the opposite, in the paragraph that introduces them (item 6). The captions and the row labels of Tables 3 and 4 are unchanged.

---

## 5. Cost claim and the sentences taken from PAPER_FACTS_W20.md

### 5a. Cost claim: resolution

"Linear per sweep" is gone from the paper. A search for "linear" and for "per sweep" finds no claim that a sweep of the method costs $O(n)$. What remains is: the linear cost of the P-MALA step (four places, below); the timing section, which now names the version it timed; and "one value per sweep" for the cycle of $q$.

| Place | Before | After | Source |
|---|---|---|---|
| `abstract.tex:2` | "the cost per sweep is linear in the sample size $n$" | "the cost of this step is linear in the sample size $n$" (the P-MALA step) | Section 2.5: banded systems, fixed iteration count |
| `introduction.tex:24` | "the cost per sweep grows linearly with $n$" | P-MALA move linear; "$O(n\log n)$ operations per direction"; one dense eigendecomposition per fit | PAPER_FACTS §1 |
| `methodology.tex:175` (Section 2.5) | "the work of a P-MALA move is therefore linear in $n$" (W19b) | unchanged; it is true of the move | PAPER_FACTS §1, row "P-MALA" |
| `methodology.tex:178` (Section 2.5, new paragraph) | none | "The other steps of a sweep add to this cost. A sweep takes $O(In+n_{\mathrm{dir}}\,n\log n+Sn)$ operations, where $I=2\times150$ is the number of ADMM iterations of the two proximal maps, $n_{\mathrm{dir}}$ is the number of line-draw directions, each of which sorts $n+m$ breakpoints, and $S$ is the number of density evaluations of the slice sampler in the interweaving step. In addition, each fit computes the directions once, by a dense eigendecomposition of $D^\top D$ that takes $O(n^3)$ operations and $O(n^2)$ memory (Appendix C.5)." | PAPER_FACTS §1, "Honest one-line statement" |
| `discussion.tex:6` | "the cost per sweep grows linearly with $n$" | step linear; "$n_{\mathrm{dir}}$ exact line draws, at $O(n\log n)$ operations each"; one eigendecomposition per fit | PAPER_FACTS §1 |
| `scalability.tex:6`, `:46`, `:48` | implied the current algorithm | says what was timed; third qualification | PAPER_FACTS §1; MISMATCH_LIST F row 5 |
| `appendix_pmala.tex:108` (C.5) | "A direction costs $O(n\log n)$ operations, for sorting the breakpoints, and the directions are computed once." | "A direction costs $O(n\log n)$ operations, for sorting its $n+m$ breakpoints. The directions are computed once per fit, by a dense eigendecomposition of $D^\top D$ that takes $O(n^3)$ operations and $O(n^2)$ memory." | PAPER_FACTS §1 |

**The measured times were not put in the paper.** HQ allowed them ("about 9/43/90 ms per sweep at $n$ = 500/2000/4000"). I checked their source, `engineering/E_T21_Harness/SELECTION_SPEC.md` l.202–205, and it reads: "about 280 s at n = 500; about 1,300 s at n = 2000, where P2, P3, P4 and P6 take about 950 s; n = 4000 is extrapolated at about 2,800 s". So the $n=4000$ figure is an extrapolation, not a measurement, and the paper's prior takes about 950 s at $n=2000$, which is about 32 ms per sweep, not 43. The paper states instead that the time per sweep of the current algorithm "is not reported here". Open item 2.

### 5b. Other sentences taken from PAPER_FACTS

| Paper sentence | Where | PAPER_FACTS section |
|---|---|---|
| "During the warm-up the trend is a conditional mode, which is sparse in $D\theta$; drawing $\lambda$ given such a trend inflates it and makes the next mode sparser still, so $\lambda$ is held fixed, at $\lambda^{(0)}$, until exact sampling starts." Engineering's sentence, with "at $\lambda^{(0)}$" added. The source, `engineering/E13_Joint_b0/CHANGES.md:17`, is cited in a LaTeX comment only. | `appendix_pmala.tex:98` (C.5) | §2(b) |
| "It is run with four chains, one for each multiple $\mu_c$, of 30,000 sweeps each: a burn-in of 10,000 sweeps, which includes the warm-up, and 20,000 retained sweeps. A fit that fails a convergence check is rerun once with 60,000 sweeps and a burn-in of 20,000. Posterior means and intervals use all retained draws, without thinning." | `appendix_pmala.tex:124` (C.6) | §3. "Rerun once" and "convergence check" follow `SELECTION_SPEC.md` l.127–128. |
| The paragraph "Individual sampler, current version", items (a) to (d) and the statement of the gap. | `appendix_pmala.tex:175` (C.8) | §4: (a) the "rtg check" row; (b) "Test 11"; (c) "Test 10"; (d) "FS-03 and FS-03s"; the gap: the list under "Gap for Appendix C.8". |
| The $n_{\mathrm{dir}}$ formula and its heuristic sentence, **unchanged**. | `appendix_pmala.tex:114` (C.5) | §2(a); Theory's confirmation, relayed by WD. The cross-reference still points to Section 3.3, where the Remark is. |

**Not taken from §4:** the rows "Tests 14, 9, 15, 15B, 15C", which test other priors, and the "Repro" row. Two facts of §4 are stated only in general terms in the paper:
- item (d) says "under a Gamma prior of the penalty without the lower bound and with one further update that the sampler of Section 2.4 does not use". That update is the roughness move of the tested arm.
- item (c) was run on the kernel code; the "Repro" row carries it over to the current sampler, which the paper does not say.

No arm label, job number or internal test name is in the rendered text.

### 5c. The sentence removed under HQ's ruling on W19b item 3

`appendix_pmala.tex`, old l.95 (W19b's wording):

> From a start that is rough in $D\theta$, such as the pilot fit, an exact Metropolis--Hastings chain barely moves: proposals are close to the output of a proximal map, which is smooth in $D\theta$, so the reverse term $\lVert\theta - T(\theta^\star)\rVert_M^2/(2\delta)$ in (15) can make the acceptance probability of a proposal negligible. The first $H = 200$ sweeps therefore replace the P-MALA move by the proximal-point step ...

It is now: "The first $H = 200$ sweeps of the burn-in replace the P-MALA move by the proximal-point step ...". PAPER_FACTS §2 cites no code or note for the removed reason. Before W19b the paper gave this reason for a start at $\by$ (commit `9fb362b`, `appendix_pmala.tex` l.75). I did not restore it in Appendix C.7 either, because the ruling asks for no rationale without a source. Open item 5.

---

## 6. Presentation and loose ends

- **Equation numbering:** five unreferenced equations lost their numbers (Section 7). After W20 every numbered equation is referenced at least once.
- **Labels:** 165 labels, 695 references, none undefined, none duplicated. The only unreferenced label is `sec:introduction`.
- **Floats:** Algorithm 1 `[h!]` → `[!htbp]`. Tables 3 and 4 moved to their text (Section 1). As a side effect the last float page of the appendices now holds Table 14 and Figures 5 and 6, and Section E.2 follows E.1 directly.
- **Wide display:** equation (3).
- **Algorithm 2:** the wrapped line.
- **Theorem-like titles:** capitalized throughout.
- **Leftover drafting text:** none found in the rendered text. The LaTeX comments of W16–W19b are all kept, and the two comments of `theory.tex` that list the T32 names were updated to the new names $M_{(j)}$, $C_{(j)}$, $c_{(j)}$.
- **Capitalisation of Theorem, Section, Appendix, Lemma, Table, Figure:** consistent; no change needed.
- **"See below" without a target:** none. "It is chosen by the rule below" (`air_simulation.tex`) is followed by the rule.
- **Style rules:** the rendered text has no "hard floor" or "soft floor", no "P2" or other arm label, and no repo path or internal label. Repo paths occur in LaTeX comments only. "Floored at $10^{-100}$" and "the floor on $\lvert y_i-\theta_i\rvert$" in Appendix C refer to the residual, not to the penalty, and were left.

---

## 7. Equation numbers: old → new

Five equations lost their numbers: the data model in Section 1 (old (1)) and in Section 2.1 (old (3)), the envelope (old (16)), its gradient (old (17)) and the conditional of $\theta_j$ (old (24)).

| Old | New | Label |
|---|---|---|
| (2) | (1) | `eq:intro_qtf` |
| (4)–(15) | (2)–(13) | `eq:prior_theta`, `eq:hyperpriors`, `eq:ald`, `eq:ald_mixture`, `eq:weights`, `eq:posterior`, `eq:map_qtf`, `eq:Utheta`, `eq:zupdate`, `eq:lambdaupdate`, `eq:sigmaupdate`, `eq:prox` |
| (18)–(23) | (14)–(19) | `eq:pmala_proposal`, `eq:pmala_accept`, `eq:metric`, `eq:joint_order`, `eq:joint_target`, `eq:joint_box` |
| (25)–(32) | (20)–(27) | `eq:joint_prox`, `eq:joint_proposal`, `eq:joint_accept`, `eq:joint_asis_curve`, `eq:post-random`, `eq:joint-post`, `eq:sim_vs`, `eq:sim_s` |
| (33)–(57) | (28)–(52) | all 25 equations of Appendix A, `pf:eq:post` to `pf:eq:Cc` |
| (58)–(60) | (53)–(55) | `eq:box_qp`, `eq:asis_density`, `eq:joint_asis_interval` |

Rule: main text, old (2) → new (1); old (4)–(15) → minus 2; old (18)–(23) → minus 4; from old (25) on → minus 5.

All other numbers are unchanged: 115 labels of sections, theorems, lemmas, propositions, assumptions, remarks, algorithms, tables and figures have the same number as before. Repo documents that quote equation numbers of the old PDF (for example "(9)" for the posterior in `W19b_Lambda_Methodology/LOG.md`, or "(44)" for `pf:eq:M1` in `NOTATION_AUDIT.md`) now mean the old numbers.

---

## 8. Checks

1. **Build:** `latexmk -g` in `paper/`: 76 pages; `main.log` has no error, no warning of any kind, no overfull or underfull box; `main.blg` has 0 warnings.
2. **Labels and references:** a script compared every `\label` and every `\ref`/`\eqref` key before and after. The five removed labels had no reference. No reference is undefined. The reference counts changed only where a sentence was added or removed.
3. **Numbers:** a script compared the multiset of numeric tokens of every source file with `2161856`.
   - Identical in `abstract`, `introduction`, `discussion`, `numerical`, `scalability`, `data_application`, `theory`, `appendix_assumptions`, `appendix_simulations`, `appendix_data_application_plots` and `main.tex`.
   - `simulations.tex`: added `500`, `0.01` and the indices of $\lambda^{(0)}$ and $n_0$, all in the two new sentences. The four tables are byte-identical line by line (sorted-line comparison).
   - `air_simulation.tex`: added the indices of $b_0n^{-(k+1)}$ only.
   - `methodology.tex`: added $2\times150$, $n^3$, $n^2$ (the cost paragraph).
   - `appendix_pmala.tex`: added the run settings and the test results of Section 5b. Removed: one `2`, from the $(2\delta)$ of the removed rationale sentence. No setting of Table 9 changed.
   - `appendix_theory.tex`: two tokens `1` fewer, both from the indicator notation (the macro, and the removed clause on $\mathbbm 1$).
4. **Renames:** done by a script limited to line ranges, then by hand for the sites the script skipped (a symbol glued to a preceding letter, as in `^Jw_j`). Checked afterwards with `git diff --word-diff`: in `appendix_theory.tex` the diff consists of the renames, the 22 capital letters and the five wording edits of Section 3, and nothing else. A search finds no remaining $w_j$ outside the proof of Lemma 5, no $M_l$, $C_l$, $c_l$, $\Omega_l$, and no $\ell_j$, $\ell_i$ or box $u_j$, $u_i$ in Section 2 and Appendix C.
5. **Rendering:** I read pages 1–38 and 57–76 of the rebuilt PDF, and pages 4–5, 12, 21–23 and 70–76 again after the layout changes.
6. **No R or Python compute.** Python was used only for text checks of the `.tex`, `.aux` and `.toc` files. No commit, no push.

**One incident, repaired.** A first scripted pass through the shell lost its backslashes and wrote nothing. A later `sed` call turned `\Psi_j` into `Psi_j` at seven places; the next check showed it and the seven places were fixed by exact replacement. The final diff was read in full afterwards.

---

## 9. Open items

### For HQ

1. **Length: 76 pages, one more than the baseline.** The additions that HQ ordered come to about 45 lines: the cost paragraph (Section 2.5), the run settings (C.6), the paragraph on the tests (C.8), the mandatory note, and the accuracy sentences. The cuts I made come to about 10 lines. Page 76 holds the last five references. Two ways back to 75, neither taken:
   - shorten the "Recall that ..." reminders of Appendix A to pointers, as W19 offered (about 15 lines). I kept them because they help a reader of the proofs, and because those two files are about to be frozen;
   - set the bibliography with less space between entries.
2. **Timings of the current code.** `PAPER_FACTS_W20.md` §1 and its source disagree (Section 5a). Engineering should confirm the numbers before any timing of the current sweep enters the paper. Until then Section 4.2 says only what was timed.
3. **$\theta^\star$ against $\theta^{*}$.** Section 2 and Appendix C write the P-MALA proposal as $\theta^\star$ or $\theta_j^\star$ (15 occurrences); Section 3 and Appendices A–B write the true quantiles as $\theta^{*}$. The two glyphs are close and the meanings are unrelated. It was not in the lists handed to W20, so I did not rename it. If HQ wants it gone, $\theta^\star\to\theta^{\mathrm{prop}}$ would match R7.
4. **Does the timed version really have no line draws?** `scalability.tex` now says so, on the strength of MISMATCH_LIST F row 5 (W19b). Table 9 records no version for the timings. Engineering can confirm.
5. **The warm-up rationale** (Section 5c). If Engineering confirms the reason, the sentence can go back into C.5, or into C.7 for the runs that start at $\by$.
6. **Appendix C.8, current version.** The paragraph reports tests of the individual sampler only, and it is built from PAPER_FACTS, not from the test logs, which I did not read. The joint sampler has no reported test of its current form (W19b open item 4, second half; E30).
7. **Joint sampler: W19b's "to confirm against E30" items are untouched.** In particular Algorithm 2 has no line that sets the number of directions of each level, and Section 2.6 says nothing about it.
8. **Figures 3, 5 and 6.** Their axis labels and legends are too small to read at print size. They need to be redrawn; W20 ran no compute.
9. **Captions of Tables 3 and 4 and the row label "Joint sampler (non-crossing)"** are unchanged. The paragraph above the tables says that the joint sampler is the earlier version; HQ may want "(earlier version)" in the captions too.
10. **$a_0=n$ and Proposition 2** (MISMATCH_LIST E row 2) is still open. The text of `air_simulation.tex` now calls that prior untruncated, which is accurate, and says nothing new about the conditions.
11. **Internal documents that quote equation numbers** refer to the old PDF (Section 7).
12. **`main.tex` loads `bbold`, which redefines `\mathbb`,** so $\mathbb R$ and $\mathbb E$ are set in the bbold face throughout; `lineno` and `xcolor` are loaded and unused. Not changed: this is a choice of typeface.

### For Felipe (publication items and theorem statements)

1. **Title and keywords.** The title says "with Sequential Gibbs Sampling", and the keywords list "ADMM", "Gibbs sampling" and "extreme quantiles". Not touched.
2. **`\date{\today}`, the authors' e-mail addresses, licence and repository:** not touched.
3. **The abstract now says that the numerical results come from an earlier version.** This sentence, the note at the head of Section 4 and the sentences of Sections 1 and 5 are meant to go when the refits land.
4. **No theorem statement was changed.** Two constants of the theorem statements were left alone although the W19 audit lists them: $B_1$ (against the boxes $B_j$) and the plain $M$ (against the metric $M$).
5. **The prior is still provisional** (W19b, "For Felipe" item 1). The comment at `eq:hyperpriors` is in place.

---

## 10. Mathematical inconsistencies found

**None.** I did not check the proofs step by step; that is Theory's review. While reading I checked these identities, and all hold:
- $T_n=4n^r/\ell_n=(4/\kappa)\sqrt n$ (A.1);
- the constant $c_{(j)}$ of Section 3.4 is $c_{\sup}$ of Lemma 20 under the rescaling $\kappa'\to\sigma_{0j}\kappa'$, $\underline f\to\sigma_{0j}\underline f$;
- the exponent $13/70$ of the Remark "Scope" is $(4r^2-8r+1)/\{2(2r+1)(2r-1)\}$ at $r=3$, and it is the slower of the two terms of $s_n$;
- $n^{1/(2k+2)}$ is $n$ times the rate (Section 3.2);
- the constant $c_1$ of Proposition 2 follows from its proof;
- the rule for $n_{\mathrm{dir}}$ of Appendix C.5 is the one PAPER_FACTS quotes from the code;
- the order of the updates in Algorithms 1 and 2 agrees with Sections 2.4 and 2.6 and with Appendix C.5.

One point that is not an inconsistency, for Theory's attention: the paragraph after Theorem 2 and the proof now use $M_{(l)}$ beside $M^{(l)}$, with $M_{(l)}=\max\{\sigma_{0l},\sigma_{0l}^2\}M^{(l)}$. The pair existed before as $M_l$ and $M^{(l)}$.

---

## 11. Files that contain math and were changed (for the safeguard reviewer)

| File | Kind of change to the math |
|---|---|
| `paper/sections/methodology.tex` | R1 in `eq:joint_box`; R8 in `eq:pmala_proposal` and `eq:joint_proposal`; four displays unnumbered; spacing of `eq:hyperpriors`; the new cost paragraph ($O(\cdot)$ statements); Algorithm 2 line 9. |
| `paper/sections/theory.tex` | R2, R3, R5 in Section 3.4; three sentences reworded (Sections 3.2, 3.4, 3.5). Theorem statements unchanged. |
| `paper/sections/appendix_theory.tex` | R2, R3, R4, R6; titles capitalized; five wording edits. No statement or proof step changed. |
| `paper/sections/appendix_pmala.tex` | R1 in C.3 (with `eq:box_qp`) and C.4; R7 in C.1; $W_j$ defined; cost of the line draws; the new sentences of C.5, C.6 and C.8. `eq:asis_density` and `eq:joint_asis_interval` unchanged. |
| `paper/sections/appendix_assumptions.tex` | one clause that defines $\varphi$ and $z_\tau$. |
| `paper/sections/introduction.tex` | one display unnumbered; $O(n\log n)$ and $\bar V$ in the text. |
| `paper/sections/abstract.tex`, `discussion.tex` | cost and $\bar V$ clauses in the text; no display. |
| `paper/sections/air_simulation.tex` | the description of the conditional of the runs (text with inline math). |
| `paper/sections/simulations.tex`, `scalability.tex`, `numerical.tex`, `data_application.tex` | text only; two tables moved without change. |
