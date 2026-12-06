# W20 safeguard review: did the polish change any mathematics?

**Reviewer:** Claude Fable 5.2 (review sub-agent, claude-personal). **Date:** 2026-12-06.
**Checked:** `git diff 2161856 -- paper/sections/<file>` for the nine files that contain mathematics, read in full.
**Not committed, not pushed. No R or Python compute** (text checks with grep, perl and `git diff` only).

## Verdict

**One change of content found and fixed; everything else is clean.**

- Fixes: **1** (Algorithm 2, the reverse proximal map). Reverts: **0**.
- No theorem, lemma, proposition, assumption, prior condition, constant, bound, rate, range of $n$ or proof step changed.
- No reported numerical result or table value changed in the nine files.
- Build after the fix: `latexmk -g` in `paper/`, **0 errors, 0 warnings, 0 undefined references or citations, 0 overfull or underfull boxes, 0 BibTeX warnings**.
- **77 pages, not the 76 of the polish log.** The extra page does not come from the polish or from my fix; see "Concurrent commit" below.

## Method

1. **Reverse substitution.** For each file with renames I applied the inverse of R1–R7 to the post-polish file and compared the result with the file at `2161856`, word by word. Whatever is left is, by construction, everything that is not a rename.
2. **Completeness.** Reverse substitution cannot see an occurrence that was never renamed, so I searched the post-polish files for leftovers of every old name and counted old against new occurrences.
3. **Collisions.** I searched the baseline for each new symbol.
4. **Labels and references.** I compared the set of `\label` keys and the set and per-file multiset of `\ref`/`\eqref` keys before and after.
5. **Numbers.** I compared the multiset of numeric tokens per file.
6. **Sourced sentences.** I read each against `engineering/PAPER_FACTS_W20.md`, and against the engineering source where PAPER_FACTS was not specific enough.

## Per-file verdict

| File | Verdict |
|---|---|
| `methodology.tex` | **One issue, fixed** (below). The rest is clean. |
| `theory.tex` | **CLEAN** |
| `appendix_theory.tex` | **CLEAN** |
| `appendix_pmala.tex` | **CLEAN** (three wording points under "Uncertain") |
| `appendix_assumptions.tex` | **CLEAN** |
| `introduction.tex` | **CLEAN** |
| `abstract.tex` | **CLEAN** |
| `discussion.tex` | **CLEAN** (one unsourced factual clause under "Uncertain") |
| `air_simulation.tex` | **CLEAN** |

### methodology.tex
- **Issue (fixed):** Algorithm 2, line 9, lost the step "compute $T_j(\theta_j^\star)$". See "Fix applied".
- Residual after reversing R1: the four `equation` → `\[ \]` changes with their labels removed; spacing inside `eq:hyperpriors` (`\ ` → `\,`, `\qquad` → `\quad\ `; the prior, $\ell_n$ and the IG prior are unchanged); the name "line draws" and the symbol $n_{\mathrm{dir}}$ (four places); "Under" → "In"; the float specifier; R8; the cost paragraph.
- **Cost paragraph (Section 2.5):** matches PAPER_FACTS §1, "Honest one-line statement", term by term: $O(In+n_{\mathrm{dir}}\,n\log n+Sn)$, $I=2\times150$, $n+m$ breakpoints per direction, $S$ slice evaluations, one-off $O(n^3)$ time and $O(n^2)$ memory eigendecomposition of $D^\top D$ per fit. The 150 agrees with Appendix C.2 and C.6.
- No density, conditional or numerical setting changed. `eq:zupdate`, `eq:lambdaupdate`, `eq:sigmaupdate`, `eq:pmala_accept`, `eq:metric`, `eq:joint_target`, `eq:joint_prox`, `eq:joint_accept`, `eq:joint_asis_curve` are untouched.

### theory.tex
- Assumptions A and B and the bound $V^*\le\bar V$ (l.19–52), ($\Lambda0$), ($\Lambda1$) and the support condition (l.56–65), Theorem 1 (l.72–78) and Theorem 2 (l.123–129) are **byte-identical** to `2161856`.
- Residual after reversing R2, R3, R5: three sentences and one comment line.
  - Section 3.2, first sentence: "three conditions: one on its form, one on its mass ..., one on its support". Same three conditions, same order.
  - Section 3.4: "where $\underline\kappa=\dots$" → "and $\underline\kappa=\dots$". Same definition.
  - Section 3.5, first sentence: now a statement that the target posteriors `eq:posterior` and `eq:joint_target` have a prior on the penalty that the theorems cover. This is narrower than before and true; the next paragraph still states that neither theorem covers a random $\sigma$.

### appendix_theory.tex
- 889 lines before and after. Residual after reversing R2, R3, R4, R6: exactly the five wording edits the log lists (l.29, 38, 89, 104, 832) and the 22 capitalized titles. Nothing else.
- The five wording edits remove or adjust remarks about notation only. l.104 now says that the proof of Theorem 2 uses $\Omega_{\sup,l}$ and their intersection $\Omega_{\sup}$, which is what `pf:eq:MC` defines.

### appendix_pmala.tex
- R1 and R7 are exact. Other changes, each checked:
  - **C.4:** the gloss of $\ell_n$ removed; "where $\underline\theta_i$ and $\bar\theta_i$ are the entries of the bounds of (19)" added. `eq:asis_density` and `eq:joint_asis_interval` unchanged.
  - **C.5, warm-up:** the proximal-point step, $\gamma_{\mathrm w}=10^4$, the 300 and 200 iteration caps, the $10^{-6}$ and $10^{-8}$ tolerances and the start of the other updates at sweep $H+1$ are unchanged. $W_j=\mathrm{diag}(w_{1j},\dots,w_{nj})$ agrees with $W=\mathrm{diag}(w_1,\dots,w_n)$ of `eq:metric`. The $\lambda$-hold sentence is PAPER_FACTS §2(b) with "at $\lambda^{(0)}$" added.
  - **C.5, line draws:** PAPER_FACTS §1. The $n_{\mathrm{dir}}$ rule and its heuristic sentence are unchanged.
  - **C.6:** 4 chains, 30,000 sweeps, burn-in 10,000 including the warm-up, 20,000 retained, extension 60,000/20,000, no thinning: PAPER_FACTS §3. "Rerun once" and "convergence check" agree with `SELECTION_SPEC.md` §6.1. Table 9 is unchanged, and no row of it has the current version, so "None of the fits reported in Section 4 was run with these settings" is consistent with the table.
  - **C.8, new paragraph:** see the table below.

| C.8 item | PAPER_FACTS §4 row | Check |
|---|---|---|
| (a) truncated draw | rtg check | 45 settings, both branches, shapes 1–20,000, bounds from 3 sd below to 5 sd above the mode, smallest KS $p$ 0.005 against $10^{-3}$, no draw below the bound: all as stated. |
| (b) $n=4$ | Test 11 | 0.55, $z\le2.09$, wrong variants 20.3, 109, 152 ("20 or more"): as stated. |
| (c) metric and line draws | Test 10 | PAPER_FACTS gives $z$ only for parts (g)–(i). I read the job log in `engineering/E_T21_Proto/H01/RESULT.md`: the largest $z$ of any correct run is 2.78, and the wrong variants give 94.7, 43.2 and 12.06. "At most 2.78; at least 12" is right. The chain of part (d) has $\lambda=2\times10^4$, so its metric coefficient is $6\times10^8>10^8$. |
| (d) production flags together | FS-03, FS-03s | $z\le2.9$, wrong 21–198: as stated. "Pilot-fit start" is `init = "data"` (`SF_SPEC.md:41`, `LAMBDA_SPEC_FOR_PAPER.md:139`). The prior of that test is a Gamma without a lower bound (`E31_A/LOG.md`). |
| the gap | "Gap for Appendix C.8" | As stated. |

### appendix_assumptions.tex
- One clause defines $\varphi$ and $z_\tau$. No value changed.

### introduction.tex, abstract.tex, discussion.tex
- **$\bar V$ clause:** "a bound $\bar V$ on the total variation of the true quantile curves". Theorems 1 and 2 require $V^*\le\bar V$ and $V_j^*\le\bar V$, and Appendix B itself calls $V_j^*$ "the total variation of the true curve". Correct. The rate, the fixed scale, the lower bound of order $n^{(2k+1)/2}$ and "the same rate at all levels simultaneously" are unchanged.
- **Cost clause:** each of the three now says that the P-MALA step (or move) is linear in $n$, which is Section 2.5. The introduction and the conclusion add $O(n\log n)$ per direction and one dense eigendecomposition per fit, which is PAPER_FACTS §1. No claim that a sweep is linear remains.
- The unnumbered display of the introduction had no reference.
- No number changed in any of the three.

### air_simulation.tex
- "the full conditional of these runs, $\mathrm{Gamma}(a_0+m,\ b_0+\lVert D\theta\rVert_1)$, which is (11) with the rate $b_0$ in place of $b_0n^{-(k+1)}$ and without the restriction". `eq:lambdaupdate` is $\mathrm{Gamma}(a_0+m,\ b_0n^{-(k+1)}+\lVert D\theta\rVert_1)$ restricted to $[\ell_n,\infty)$, so the description is exact. The baseline sentence identified the two, which was false after W19b. No number changed.

## Per-rename verdict

| # | Rename | Verdict | Evidence |
|---|---|---|---|
| R1 | $\ell_j,u_j\to\underline\theta_j,\bar\theta_j$ | **Complete and pure** | Reversal reproduces the baseline. No $\ell_j$, $\ell_i$, bare $\ell$ or box $u$ is left in Section 2 or Appendix C. The $u_i$ that remain are the normal variable of the ALD mixture (methodology l.41, 44) and the direction of the line draws (C.5), both rightly untouched. $\ell_n$ is untouched. Neither $\underline\theta$ nor $\bar\theta$ occurred anywhere in the baseline. |
| R2 | $M_j,C_j,c_j\to M_{(j)},C_{(j)},c_{(j)}$ | **Complete and pure** | The only symbols that carry a parenthesised subscript are $M$, $C$, $c$ (32 sites, two of them in comments). No $M_l$, $C_l$, $c_l$ is left in Appendix A and no $M_j$, $C_j$, $c_j$ in Section 3.4. The metric $M_j$ of Sections 2.6–2.7 and Appendix C is untouched. $M^{(l)}$, $C^{(l)}$, $M_1$, $C_1$, $c_1$, $c_{\sup}$ are untouched. No parenthesised subscript existed in the baseline. |
| R3 | $w_j,\bar w_j\to\Psi_j,\bar\Psi_j$ | **Complete and pure** | 3 sites in `theory.tex`, 34 in `appendix_theory.tex`. The only $w_j$ left is the integration variable in the proof of Lemma 5 (l.262), rightly untouched. No $w_i$, $w_{ij}$ or $\bar w$ of Section 2 or Appendix C was hit. $\Psi$ did not occur in the baseline. |
| R4 | $\Omega_l,\Omega\to\Omega_{\sup,l},\Omega_{\sup}$ | **Complete and pure** | Baseline, proof of Theorem 2: 6 $\Omega_l$ and 8 bare $\Omega$. Now 6 and 8 there, plus the three mentions in A.1; no bare $\Omega$ is left after l.780. The $\Omega$ of Lemma 15 and of the proof of Theorem 1 (l.502–620) is untouched. $\Omega_{\sup}$ did not exist before. |
| R5 | index $h\to l$ in $\underline\kappa$ | **Pure** | One site, a bound variable: $\min_{1\le l\le J}\sigma_{0l}$. The knot spacing $h$ and the shift $h$ of Appendix A are untouched. |
| R6 | `\ind`: $\mathbf 1\to\mathbbm 1$ | **Pure** | One macro line. All 29 uses of `\ind` are indicators of a condition or a set. Appendix A never writes the all-ones vector. `\ind` is defined nowhere else, so the `\providecommand` takes effect. |
| R7 | $\lambda^\star\to\lambda^{\mathrm{prop}}$ | **Complete and pure** | Three sites in C.1; no $\lambda^\star$ is left in the paper. The acceptance probability is the same expression. |
| R8 | names $q$, $q_j$ removed | **Same meaning** | "$\theta^\star\mid\theta\sim\mathcal N(T(\theta),\delta M^{-1})$" and its level-$j$ form state the same proposal distribution. In the baseline $q(\cdot\mid\theta)$ and $q_j(\cdot\mid\theta_j)$ occurred only in these two displays. `eq:pmala_accept` and `eq:joint_accept` are written out and never used the names. The phrase "the Gaussian proposal density (14)" still points to the display that states it. |

## Displays and numbering

- Labels removed: `eq:intro_model`, `eq:datamodel`, `eq:envelope`, `eq:envelope_grad`, `eq:joint_conditional`. None had a `\ref` or `\eqref` in the baseline.
- The remaining label set is identical to the baseline, and no label moved to another object.
- The set of reference keys used in the paper is identical before and after. The per-file differences are only the references inside added or removed sentences. I checked each new one: `subsec:pmala` is Section 2.5, where the cost paragraph is; `app:pmala:interior` is C.7; `app:pmala:conditionals` is C.1, where the truncated draw is; `eq:joint_box` is (19).

## Fix applied

**1. `paper/sections/methodology.tex`, Algorithm 2, old line 9 (source l.243–244).**

- Baseline: "**if** $\theta_j^\star\notin B_j$ **then** reject; **else** compute $T_j(\theta_j^\star)$ and accept with probability $\min(1,\alpha_j)$, (22)".
- Polish: "... **else** accept with probability $\min(1,\alpha_j)$, $\alpha_j$ from (22)".
- Problem: the step "compute $T_j(\theta_j^\star)$" was dropped. It is the reverse proximal map, half the work of a move, and its place in the **else** branch says that it is computed only for a proposal inside the box. Algorithm 1 still states the corresponding step. This is an algorithm step, and it is neither a rename nor a PAPER_FACTS sentence.
- Fix: the step is restored, and the line is split so that it does not wrap, which was the reason for the polish:
  - line 9: "**if** $\theta_j^\star\notin B_j$ **then** reject";
  - line 10: "**else** compute $T_j(\theta_j^\star)$ and accept with probability $\min(1,\alpha_j)$, $\alpha_j$ from (22)".
- Side effect: lines 10 onwards of Algorithm 2 are numbered one higher. Nothing in the paper refers to a line of an algorithm.
- A one-line version was tried first and wrapped again, so it was not kept.

No revert was needed.

## Concurrent commit during the review

Commit `acb3a6f` (ED, 13:49) landed while I was building. It changes `paper/figures/` (Figure 3 redrawn at print size) and the timings of `PAPER_FACTS_W20.md` §1. It does not touch `paper/sections/`, so `git diff 2161856 -- paper/sections` is still the polish plus my fix.

- **Page count.** The rebuilt PDF has 77 pages. The table of contents is identical to the pre-fix PDF up to Section 4.4.1; Section 4.4.2 moves from page 28 to 29 and everything after it by one page. The shift starts at the redrawn Figure 3, not at Algorithm 2 (Section 2) or at any polished text.
- **PAPER_FACTS.** Only the measured times of §1 changed. The paper quotes none of them, so the cost sentences checked above are unaffected.
- `paper/main.pdf` in the working tree is my last build and includes the new Figure 3.

## Uncertain

None of these is a change of mathematical content. They are for HQ or Engineering.

1. **`discussion.tex`, "in which the sweep of Bayesian-PMALA has no line draws"** (the timing experiment). This is a fact about the timed version that PAPER_FACTS does not state. The polish log lists it as its open item 4. I could not verify it.
2. **C.8 (b), "with a lower bound that the untruncated conditional violates with probability 0.55".** PAPER_FACTS gives 0.55 for part (b) of Test 11 ($n=4$, $\ell=3$). The sentence applies it also to the run of the sampler itself, part (c) of that test, for which PAPER_FACTS states only $n=4$.
3. **C.8 (c), "The square-root factor ... agreed with quadrature or importance-sampling references".** For the factor, the check is the identity $LL^\top=P$ to $4\times10^{-16}$, not a comparison with a reference. The numbers of the sentence are right; the wording is loose for this one item.
4. **C.5, the removed sentence** ("From a start that is rough in $D\theta$ ... the acceptance probability of a proposal negligible"). A heuristic claim left the paper under the HQ ruling. No step of the warm-up changed.
5. **R2 leaves $M_{(l)}$ beside $M^{(l)}$** in the proof of Theorem 2, with $M_{(l)}=\max\{\sigma_{0l},\sigma_{0l}^2\}M^{(l)}$. The pair existed before as $M_l$ and $M^{(l)}$, and the proof says which is which. The polish log flags it too.
6. **Scope.** I checked the nine files named in the task. `simulations.tex`, `scalability.tex`, `numerical.tex`, `data_application.tex` and `references.bib` were also polished and were not part of this review, apart from a search that found none of the renamed symbols in them.

---

## Follow-up: θ^prop rename

**Checked:** `git diff 3938db3 -- paper/sections/` (uncommitted), 2026-12-06. Only `methodology.tex` and `appendix_pmala.tex` differ from `3938db3`; `theory.tex` and `appendix_theory.tex` are untouched. I edited nothing and committed nothing.

### Verdict: the rename is pure. No fix, no revert.

| Check | Result |
|---|---|
| Every former proposal $\star$ is renamed | **Yes.** `3938db3` has 16 `\star` in `paper/sections`: 15 in `methodology.tex` and 1 in `appendix_pmala.tex`. All 16 were on $\theta^\star$ or $\theta_j^\star$. Now: 8 $\theta^{\mathrm{prop}}$ and 7 $\theta_j^{\mathrm{prop}}$ in `methodology.tex`, 1 $\theta^{\mathrm{prop}}$ in `appendix_pmala.tex` (C.2). |
| Nothing else changed | **Yes.** Reversing the rename in `methodology.tex` reproduces `3938db3` byte for byte. In `appendix_pmala.tex` the only residual is the two C.8 wording fixes below. |
| No truth $\theta^{*}$ touched | **Yes.** Neither file contains a $\theta^{*}$, `\thetas`, `^*` or `\ast`, before or after, and no other file changed. |
| No `\star` left | **Yes.** None in `paper/sections/` or `paper/main.tex`. |
| No collision | **Yes.** Before the rename, `\mathrm{prop}` occurred only on $\lambda^{\mathrm{prop}}$ (three times, C.1), the proposal of the rejection sampler. $\theta^{\mathrm{prop}}$ has another base letter and the same meaning of the superscript. It is distinct from $\theta^{(0)}$, $\theta^{0}$, $\theta^{\mathrm{rm}}$, $\tilde\theta$, $\underline\theta$ and $\bar\theta$. |

The sites are `eq:pmala_proposal`, `eq:pmala_accept`, the Euler step before them, `eq:joint_proposal`, `eq:joint_accept`, Algorithm 1 (two lines), Algorithm 2 (three lines, with the restored step "compute $T_j(\theta_j^{\mathrm{prop}})$" kept), and the sentence on the reverse map in C.2. Each formula is the same expression with the new name.

**Build:** `paper/main.log` (13:57) is newer than both edited files: 77 pages, 0 errors, 0 warnings, 0 undefined references, 0 overfull or underfull boxes, 0 BibTeX warnings. I did not rebuild.

### The two C.8 wording fixes (not part of the rename)

Checked against `engineering/PAPER_FACTS_W20.md` as of commit `09a1730`: the Test 11 and Test 10 rows of §4, and §5.

- **(b):** the probability $0.55$ now qualifies only the truncated draw and the interweaving step, which is test 11(b) (0.547, $n=4$). The sampler run is stated separately, "also at $n = 4$", with no probability; PAPER_FACTS §5 gives 0.50 for it, and the paper does not say otherwise. "$z$-scores at most $2.09$" covers both parts (2.09 and 1.93), and "20 or more" covers the wrong variants (109, 152, 20.25). **States no more than PAPER_FACTS.**
- **(c):** "The square-root factor reproduced the metric, $LL^\top = M$" is the identity of test 10(a). The matrix of that test, $\mathrm{diag}(a) + 50\,D^\top D$, has the form of the metric `eq:metric`. **States no more than PAPER_FACTS.**

One remark on the rest of (c), which these fixes did not change and which I had already verified in the first review. Two of its facts come from the job log `engineering/E_T21_Proto/H01/RESULT.md` and not from the Test 10 row itself:
- "$z$-scores at most $2.78$" as a maximum over the chain, the line draws alone and the order of the updates. The row gives only the gate $z<4$ for these three; the log gives 2.56, 0.77 and 2.20.
- "a chain whose metric coefficient exceeds $10^8$". The row gives $\lambda = 2\times10^4$; the coefficient $6\times10^8$ follows from `eq:metric` with $\kappa_M = 3$.

Both are true. If the paper must be traceable to PAPER_FACTS alone, the Test 10 row should record them.
