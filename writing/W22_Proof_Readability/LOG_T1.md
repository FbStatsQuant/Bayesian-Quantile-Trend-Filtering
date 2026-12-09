# W22 log: T1 writer (A.1–A.11, proof of Theorem 1)

Date: 2026-12-09. File edited: `writing/W22_Proof_Readability/parts/T1.tex` only (plus my answers in `parts/A1_REQUESTS.md`). Nothing in `paper/` was touched. No commit, no push, no R or Python.

## Result

- **Build** (`parts/scratch_build.sh`, with the final `parts/T2.tex`): 0 errors, 0 undefined references or citations, 0 multiply defined labels, 0 overfull boxes, 0 underfull hboxes.
- **Whole paper:** 81 pages (baseline 72). The last page holds about 13 lines of the bibliography.
- **My part:** p. 32 (top) to p. 54 (A.12 starts about two thirds down p. 54). Baseline: p. 32 to p. 48. Growth: about +6 pages.
- **Page starts:** A.1 32, A.2 35, A.3 36, A.4 36, A.5 39, A.6 39, A.7 41, A.8 45, A.9 47, A.10 50, A.11 52, A.12 54.
- **Mathematics and proof strategy:** unchanged everywhere. No lemma statement changed in content. No suspected gap in the baseline.

## Constants replaced

| Where | Old | New | Why the new one is valid |
|---|---|---|---|
| Proof of Lemma 4 (`pf:lem:sb`) | $\mathrm{pr}(\lvert\gamma\rvert\le t)\ge 0.48\min\{t,1\}$ | $\mathrm{pr}(\lvert\gamma\rvert\le t)\ge c_\gamma\min\{t,1\}$, $c_\gamma=\sqrt{2/\pi}\,e^{-1/2}\in(0,1)$ | The standard normal density is at least $(2\pi)^{-1/2}e^{-1/2}$ on $[-1,1]$, so the probability is at least $c_\gamma t$ for $t\le1$ and at least $c_\gamma$ for $t>1$. This is the exact value that the baseline rounded down to $0.48$. |
| Same proof | $\beta_r=r+\log(\max\{1,\sqrt{2r-1}/2\}/0.48)$ | $\beta_r=r+\log(\max\{1,\sqrt{2r-1}/2\}/c_\gamma)$ | Same formula with $c_\gamma$ for $0.48$. As $c_\gamma>0.48$, the new $\beta_r$ is smaller, so every $C_{\rm sb}$ valid before is still valid. $C_{\rm sb}$ is still "a constant depending only on $r$"; it appears in no theorem statement. |

No other decimal existed in A.1–A.11. All integer and fractional constants of the baseline are kept exactly ($5/(4x)$, $64/(\underline f^2n\rho_n^2)$, $C_D$, $M_1$, $C_o$, $C_\ast$, and so on). In particular $5/4$ and $64$ enter the constant $c_{(j)}$ displayed in `theory.tex` after Theorem 2, so they were not touched.

## Labels

- **Removed or renamed:** none. All 37 baseline labels of the part are present.
- **Added:** `pf:sec:spline` (A.6), `pf:sec:mass` (A.7), `pf:sec:den` (A.8), `pf:sec:local` (A.9), `pf:eq:interp-w` (proof of Lemma 11), `pf:eq:cover` (A.11). The four section labels let the roadmap in A.2 point to the subsections.
- Two new numbered displays shift the equation numbers of the appendix by two; every reference is by label.
- One citation key is new in this part: `madrid2022risk` (already in `references.bib`, cited in `theory.tex`), in the lead-in of Lemma 12.

## A.1 requests

T2 posted R1–R3 and N1–N2. All are answered in `parts/A1_REQUESTS.md`:
- R1: A.1 has one standing sentence on measurability and on exchanging integrals, with a pointer to Lemma `pf:lem:tp`(d).
- R2, R3: the paragraphs "Several quantile levels" and "Constants, thresholds, and events" are unchanged from the baseline.
- N1, N2: every T1 result, label, name and condition that T2 cites is unchanged.

I made no request to T2.

## Changes by section

Directive numbers refer to BRIEF §3. "Lead-in" means the short paragraph placed before a lemma (directive 2). Each entry ends with the status of the mathematics.

### Appendix opening and A.1 (Notation and conventions)
- D3: the sentences "Posterior probabilities are stated for Borel sets. Tonelli's theorem is applied to …; Fubini's theorem is used once, …" are replaced by one standing sentence: all sets and functions are Borel measurable, and the order of integration is exchanged only for nonnegative or integrable integrands; with $G_n$ free of the data, posterior probabilities are measurable in $y$.
- D5/D6: "i.e." written out; the wall of definitions in "Coordinates and the prior of the trend" is cut into shorter sentences; the excess loss $\widehat{\mathcal L}$ is named in words.
- The opening paragraph of the appendix now says that the lemmas follow the order of the outline.
- Content unchanged: every symbol keeps its definition.

### A.2 (Outline)
- D1: kept and extended as the roadmap. Each of the five steps now names the subsection and the lemmas that carry it out; one sentence places the argument in the usual scheme (denominator from below, numerator from above) and says what is specific here (the penalty is integrated). "Where the rate comes from" names the step behind each of the two requirements.
- Content unchanged.

### A.3 (Reduction to $\sigma_0=1$)
- D6: the three identities of the change of variables are displayed; the two checks (prior, data) are separate sentences; the term "rescaled problem" is introduced here (A.1 and T2 use it).
- Mathematics unchanged.

### A.4, Lemma 1 (`pf:lem:coord`, Coordinates)
- D2: lead-in on what (a)–(c) are for (unique coordinates, properness, the volume factors that cancel).
- D3: "is Pythagoras" removed; "follows from Tonelli's theorem and the translation invariance of Lebesgue measure" replaced by the one-line description of the integration over $c$.
- D6: proof split into Parts (a), (b), (c); in (b) the formula for $N_\lambda(\mathbb R^n)$ and the chain $\sum_i\rho_\tau\ge a\|\cdot\|_1\ge a\|P(\cdot)\|_2=a\|c-N^\top(y-Su)\|_2$ are displayed, with the reasons listed after the chain.
- Statement verbatim. Mathematics and strategy unchanged.

### A.4, Lemma 2 (`pf:lem:check`, Check loss)
- D2: lead-in on Knight's identity, the curvature in (d) and the exponential moment in (e). It also says that (a) and (c) are properties of the check function alone, valid for any distribution of the data. This sentence replaces the remark that the baseline made inside the proof of Lemma 8.
- D3: "Tonelli's theorem" in (d) replaced by "take the expectation under the integral".
- D6: proof split into Parts (a) and (c), (b), (d), (e); the final chain of (e) is displayed with its justification.
- Statement verbatim. Mathematics and strategy unchanged.

### A.5 (The posterior as a mixture)
- D3: the last sentence (joint measurability by Tonelli's theorem) removed; it is covered by the standing sentence of A.1.
- One opening sentence added. The label `pf:sec:mix` (referenced from `theory.tex`) and the properness statement are unchanged.

### A.6, Lemma 3 (`pf:lem:F`, Spline approximation)
- D2: lead-in on what the lemma says (a spline with $J$ knots reproduces a column of $S$ except near its knot) and on its three uses.
- D6: the proof opens with the two polynomial descriptions of the entries of $S$, then Case 1, the bound on the Lagrange weights (displayed), Case 2, Case 3, and "The two norms". Each case says in words what approximates $s_j$.
- Statement verbatim. Mathematics and strategy unchanged.

### A.7, Lemma 4 (`pf:lem:sb`, Small ball)
- D2: the subsection opens with the three-step plan of the prior-mass argument and the meaning of the centered bound.
- D4: $0.48\to c_\gamma$ (table above).
- D5: the local symbol $x=n^{r-1/2}/(\lambda\varrho)$ of the baseline proof is written out, because $x$ is $4ne_o^2$ elsewhere.
- D6: proof in named steps (Scale mixture, Eigenvalues, Gaussian small ball, conclusion); the Eckart–Young chain and the product bound are displayed with their justifications. The statement's inequality is displayed.
- Mathematics and strategy unchanged.

### A.7, Lemma 5 (`pf:lem:qshift`, Quadratic shift)
- D2: lead-in (the ball must be moved; the cost is quadratic as for a Gaussian prior, not $\lambda\|h\|_1$; where it is applied).
- D6: proof in two named steps (Reduction to a marginal density; The density at zero). The AM–GM step and the Jensen step are displayed; the lower bound on $g(t)$ is derived in sentences.
- Statement verbatim (symbols $h$, $K$, $c_K$, $\delta_A$ kept). Mathematics and strategy unchanged.

### A.7, the constant $g_r$ and Lemma 6 (`pf:lem:smooth`, Smoothed truth)
- D2: lead-in on the choice of the center and on the trade-off in the bandwidth $w$.
- D6: the paragraph on $g_r$ is cut into First / Next / Finally. The proof has three named steps (A reproducing kernel; The error of one column; The smoothed differences).
- Statement verbatim. Mathematics and strategy unchanged.

### A.7, Lemma 7 (`pf:lem:bias`, Bias functional)
- D2: lead-in reading the two terms of the bias functional as distance and shift cost.
- D6: Parts (a), (b); the two bounds of (b) are an aligned display followed by the facts used.
- Statement verbatim. Mathematics and strategy unchanged.

### A.8, Lemma 8 (`pf:lem:jc`, Evidence from prior mass)
- D2: lead-in (the usual evidence bound; what differs: a set of penalties, and mean and variance of the check loss instead of Kullback–Leibler neighborhoods).
- D3: "whose proof does not use Assumptions A and B" removed (see Lemma 2). The $\mathrm{pr}\otimes\bar\nu$-integrability check and the appeal to Fubini's theorem are replaced by "the integrand of $\bar{\mathcal L}$ is bounded. Taking the expectation under the integral …". The bound $|\widehat{\mathcal L}(\delta)|\le\sqrt{C_2nx}$ that justifies this is kept.
- D6: proof in named steps (Restriction to $W'\times\mathcal G$; Mean; Variance, with Chebyshev); $\bar\nu$, the Jensen chain, the mean and the variance are displayed.
- Statement verbatim. Mathematics and strategy unchanged.

### A.8, Lemma 9 (`pf:lem:den`, Denominator)
- D2: lead-in (what $\mathcal G$, $u^\circ$, the window and the radius $e_o$ are for).
- D6: named steps (The neighborhood; Prior mass, uniformly on $W$; Evidence); the check of the condition on $\delta_A$ and the bound on $K$ are announced before they are done.
- Statement verbatim, including $5/(4x)$ and $C_D$. Mathematics and strategy unchanged.

### A.9, Lemma 10 (`pf:lem:width`, Width)
- D2: the subsection opens with why a localization is needed; lead-in on the coarse/fine split.
- D6: the decomposition of $\langle\xi,\delta\rangle$ is an aligned display. The statement's inequality is displayed.
- Mathematics and strategy unchanged.

### A.9, Lemma 11 (`pf:lem:interp`, Interpolation)
- D2: lead-in (small empirical norm and moderate total variation give a small supremum norm; how the proof goes).
- D5: "$W\ni i_0$" is now "a window of $w$ consecutive indices that contains $i_0$".
- D6: the one-paragraph proof is now three named steps (A polynomial approximation on the window; The polynomial on the window; Choice of the window), with the key bound numbered `pf:eq:interp-w` and the three cases written as "Suppose first … Suppose now … If …".
- The statement's inequality is displayed. Mathematics and strategy unchanged.

### A.9, Lemma 12 (`pf:lem:conc`, Concentration)
- D2: lead-in (mean through symmetrization and contraction, variance through Efron–Stein).
- D3: the sentence on the measurability of $G_K$ removed; its boundedness is kept.
- D6: named steps (Mean; Variance); the chain for $G_K-G_K^{(i)}$ is displayed, with one reason per inequality.
- The statement's two inequalities are displayed. Mathematics and strategy unchanged.

### A.9, Lemma 13 (`pf:lem:local`, Uniform localization)
- D2: lead-in on (a), (b), the role of convexity and where $\lambda\ge\ell_n$ is used.
- D3: "Tonelli's theorem" removed from the bound on $N_\lambda(A_1)$.
- D6: the baseline's steps are kept and labelled Part (a), Part (b): the event, rays, mass of $A_1$, mass of $A_2$; the definition of $J_n$ now states what it achieves.
- Statement verbatim. Mathematics and strategy unchanged.

### A.10, Lemma 14 (`pf:lem:score`, Score events)
- D2: the subsection opens with the three quantities through which the score enters.
- D5: the local names $W=(I-P_J)S$ and $b$ of the baseline proof are now $S_J$ and $b_J$, because $W$ is the window elsewhere.
- D6: the mean and variance of a quadratic form are displayed once; then one named step per condition of $\Omega_\zeta(J)$.
- The statement's inequality is displayed. Mathematics and strategy unchanged.

### A.10, Lemma 15 (`pf:lem:shell`, Shells)
- D2: lead-in reading the three parts of the exponent.
- D3: "Tonelli" replaced by "Taking the expectation under the integral".
- D6: named steps (Splitting the loss; The score term $I_1$; The remainder term $I_2$; Conclusion); the reasons for the chain with the moment generating function are listed after it.
- Statement verbatim. Mathematics and strategy unchanged.

### A.11 (Proof of Theorem 1)
- D1/D2: the proof points back to the outline: "Denominator (step 2 of the outline)", "Outside the localization set (step 3)", "Shells (step 4)", "Assembly (step 5)". It says at the start that the thresholds are collected at the end, and where the four terms of $M_1$ are used.
- D3: "measurable mixture", "By Tonelli and the support condition" and "and Tonelli's theorem" removed.
- D6: the step on the shells is cut into three (the number of knots and the score event; one shell; the sum). The cover of $\{\Delta_n^2>4M_1e_o^2\}$ by $\mathcal A_n^c$ and the dyadic shells is a numbered display (`pf:eq:cover`). The final paragraph is split into "Assembly" and "Thresholds and constants".
- All displays that T2 cites (`pf:eq:eo`, `pf:eq:den`, `pf:eq:out`, `pf:eq:M1`) are verbatim, as are $M$, $C$, $C_o$, $C_\ast$, the thresholds and the dependence statements. Mathematics and strategy unchanged.

## Notes for the Writing head

1. **Page budget.** The first full draft gave 84 pages. I brought it to 81 by tightening the lead-ins, removing overlap with the roadmap of A.2, and putting short formulas back inline. Reaching 80 needs about 13 more lines in A.1–A.13. The cheapest candidates in my part, each at some cost in clarity: the display of $I_1$, $I_2$ in the proof of Lemma 15, the Jensen display in the proof of Lemma 5, the display of $N_\lambda(A_1)$ in the proof of Lemma 13, and the display of the bound on $K_\varrho$ in the proof of Lemma 4 (about 2 lines each); or the description list "Constants, thresholds, and events" of A.1 (about 17 lines), which I kept because T2 confirmed its entries and it helps a referee find the constants.
2. **Lemma 8 and Assumptions A and B.** Lemma 8 does not assume A and B, but cites Lemma 2(a), which is stated under them. The baseline covered this with "whose proof does not use Assumptions A and B". Felipe asked for that phrase to go, so the point is now made once, in the lead-in of Lemma 2. The logic is the same; this is not a gap.
3. **No suspected gap** in any baseline step of A.1–A.11.
4. **Rendered text** has no repo paths, no internal labels, no "P2", no "hard/soft floor", and no asymptotic caveat. No `%` comment shares a line with text.

## Neon fixes (2026-12-09, after `NEON_VERIFICATION.md`, verdict FAIL: 1 error, 5 imprecise, 2 minor)

All eight items are fixed in `parts/T1.tex` with targeted edits. Each was in text that the rewrite added (a lead-in, or one phrase in a proof); no lemma statement, constant, label or proof step changed. `parts/T2.tex` and `paper/` were not touched.

1. **Error, proof of Lemma 5 (`pf:lem:qshift`), "The density at zero".**
   - Before: "so that $g(0)=e^{\Lambda(\varrho)}$ and, integrating over the coordinate $j$ first, $f_j(0)=(\lambda/2)g(0)/Q_\lambda(B)$."
   - After: "so that $g(0)=e^{\Lambda(\varrho)}$ and, integrating out the other coordinates, $f_j(t)=(\lambda/2)e^{-\lambda|t|}g(t)/Q_\lambda(B)$; in particular $f_j(0)=(\lambda/2)g(0)/Q_\lambda(B)$."
   - The formula for $f_j(0)$ is the same; the integration order is now the right one, and the marginal density is written out.
2. **Imprecise, lead-in of Lemma 13 (`pf:lem:local`).**
   - Before: "Part (a) says that the trends of $K_n$ are uniformly close to the truth … along the ray from the truth through $\delta$, the loss grows at least linearly beyond the boundary of $K_n$ … The lower bound $\lambda\ge\ell_n$ is used for the trends that leave $K_n$ through their total variation …"
   - After: "Part (a) says that the vectors $\delta$ of $K_n$ are uniformly small … the numerator of the posterior on the trends with $\delta$ outside $K_n$ … if the ray from $0$ through $\delta$ leaves $K_n$ at $\hat\delta=\delta/t$, with $t>1$, then $\widehat{\mathcal L}(\delta)\ge t\,\widehat{\mathcal L}(\hat\delta)$ … When the ray leaves $K_n$ through the empirical norm, $\widehat{\mathcal L}(\hat\delta)$ is positive on $\Omega_G$, and the loss grows at least linearly along the ray. When it leaves through the total variation, the loss may decrease, but at most linearly; here $\lambda\ge\ell_n$ is used …"
   - Linear growth is now claimed only for the case $A_1$; $K_n$ is a set of vectors $\delta$, and the ray starts at $0$.
3. **Imprecise, lead-in of Lemma 3 (`pf:lem:F`).**
   - Before: "a discrete spline with $J$ equally spaced knots reproduces $s_j$ exactly".
   - After: "the space $V_J$ of discrete splines, which has $J'\le J$ equally spaced knots, reproduces $s_j$ exactly".
4. **Imprecise, lead-in of Lemma 1 (`pf:lem:coord`).**
   - Before: "is how the flat coordinate is integrated out in every later bound: each time it contributes the volume of a ball of $\mathbb R^r$, and these volumes cancel between the numerator and the denominator."
   - After: "is how the flat coordinate is integrated out in most of the later bounds: it contributes the volume of a ball of $\mathbb R^r$, and the factor $V_r$ cancels between the numerator and the denominator."
5. **Imprecise, lead-in of Lemma 9 (`pf:lem:den`).** "are all of order $x=4ne_o^2$" → "are all at most of order $x=4ne_o^2$".
6. **Imprecise, opening of A.10.**
   - Before: "enters through three quantities … The event $\Omega_\zeta(J)$ … bounds the three, and the first lemma shows that it fails with probability of order $1/J$."
   - After: "enters through four quantities …; and the inner product $\langle t,u^{*}\rangle$. The event $\Omega_\zeta(J)$ … bounds the first three, and the first lemma shows that it fails with probability at most of order $1/J$; the inner product is bounded in Appendix A.11."
7. **Minor, proof of Lemma 1(a).**
   - Before: "one forward difference of $i\mapsto b_p(i-j-1)$ lowers $p$ by one. Applying this $r$ times to the column $s_j$ … gives $(Ds_j)_i=\mathbb 1(i=j)$".
   - After: "one forward difference of $i\mapsto b_p(i-j-1)$ lowers $p$ by one when $p\ge1$, and it turns $b_0(i-j-1)$ into $\mathbb 1(i=j)$. Applying $r$ forward differences to the column $s_j$ … therefore gives $(Ds_j)_i=\mathbb 1(i=j)$".
8. **Minor, lead-in of Lemma 7 (`pf:lem:bias`).**
   - Before: "the first term in its definition is the squared distance from the truth to a center $g$, and the second is, up to the factor $n^{-1}$, the cost $\lambda^2\|Dg\|_2^2$ of the shift to $g$."
   - After: "up to the common factor $n^{-1}$, the first term in its definition is the squared distance from the truth to a center $g$, and the second is the cost $\lambda^2\|Dg\|_2^2$ of the shift to $g$."

**Page count.** The fixes added about six lines, which left the last page of the 81-page build full. To restore a margin I put two displays back inline, as in the baseline: the bound on $K_\varrho$ at the end of the proof of Lemma 4, and the definition of $I_1$, $I_2$ at the start of the proof of Lemma 15. Their content is unchanged.

**Build after the fixes** (`parts/scratch_build.sh`, final `T2.tex`): 0 errors, 0 undefined references, 0 multiply defined labels, 0 overfull boxes, 81 pages, with about half a page free on the last page. A.12 still starts on p. 54. The 43 labels of the part are unchanged.
