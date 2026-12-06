# T32 R1 council review: Fable (CW)

**Reviewed:** `rounds/R1/merged.tex` (588 lines, unchanged between `e21797a` and HEAD) and `unification.md`.
**Sources read:** T-11 at `cf5d81e`; W16 at `f2be79b`; the paper at `4257cdc` (`theory.tex`, `methodology.tex`, `appendix_theory.tex`); T21 `PHASE_A_FINAL.tex` l.158–251; T31 `FEASIBILITY.md`; `sweep.md`; `divergence_sol.md`; both proposals (for the tags).
**Not done:** I did not re-derive the proofs of T-11 `lem:den`, `lem:local` or Theorem 1 (support condition). For those I checked the hypotheses as stated at `cf5d81e`, the constant dependence, and every sample-size threshold (for F2). I reviewed the `.tex`, not the PDF. I did not open the Astra or Neon reviews.

## Claims

No fatal or major claim. Four minor claims.

### F1 (minor): the denominator step credits $W'=W$ to the support condition
- **Location:** proof of Lemma 9, "Denominator", `merged.tex` l.363: "By the support condition $W'=W$".
- **Claim:** the attribution is wrong. $W'=W$ holds as an identity of sets and uses no hypothesis on $G_n$.
- **Evidence:** Lemma 7 sets $W=[\lambda^*/q,\lambda^*]=[\ell_n,\kappa'n^{r-1/2}]$ and $W'=W\cap[\ell_n,\infty)$ (l.319), so $W'=W$. W16 l.636 says so in words: "$W'=W$ as sets (without invoking the support condition)". The note's own list "Where each hypothesis is used" (l.563–564) is right: it puts the support condition in the numerator step and in Theorem 1 only. So l.363 contradicts l.564.
- **Effect:** none on any bound.
- **Fix:** "Since $\lambda^*/q=\ell_n$, $W'=W$ as sets; by $\Lambda1$ and …".

### F2 (minor): check-list item 7 can be closed. The onset $n_I$ of Theorem 1 (support condition) is free of $\tau$
- **Location:** Theorem J, onset item (iv), l.448; Summary l.92; Theorem 1 status l.389; table row $n_{I,j}$ l.520; check-list item 7, l.582.
- **Claim:** the text as written is true but weaker than what the sources give. It leaves open a dependence of $n_0$ on each $\tau_j$ that does not exist. $n_I$ can be chosen free of $\tau$, so the levels enter $n_0$ through the spacing only, as in the paper's `thm:joint` ("and not otherwise on $\tau_1,\dots,\tau_J$").
- **Evidence:** W16 l.704 lists every threshold that makes up $n_I$. None involves $\tau$:

  | Threshold (W16 l.704) | Depends on |
  |---|---|
  | $n\ge2r+2$, $n\ge(\kappa')^2$, $r^r\le\kappa'n^{r-1/2}\le(n/2)^r$ | $(r,\kappa')$ |
  | $n_1$; $n_D(\kappa,r)$ (T-11 l.1603: $n\ge4/\kappa$ and $K\le1$) | $(n_1,\kappa,r)$ |
  | $n_L$ (T-11 l.1617; paper `pf:prop:local`, $n_2$ "depending only on $(c,r,L,\underline f,\bar f,\bar V)$", with $c\to\kappa$) | $(\kappa,r,L,\underline f,\bar f,\bar V)$ |
  | right side of `eq:out-Kn` $\le1/x$ (suffices: $\eta_n\le1/(4C_1'd_n)$) | $(r,\underline f,C_D,B,C_1')$ |
  | $J_o\le m$; $4C_1'd_n\log(2n)/n\le\tfrac12$ | $(r,\underline f,M_1,C_1')$ |
  | $64/(\underline f^2n\rho_n^2)\le1/x$; $4C_1'd_n\le n$ | $(r,\underline f,C_1')$ |

  $\tau$ enters the single-level proof in three places only, and none makes a threshold:
  1. $\mathrm{Var}(\zeta_i)=\tau(1-\tau)$, always bounded by $\tfrac14$ (paper `pf:lem:check`(b); W16 l.663; the score events).
  2. $\ell_i(t)\in[-\tau t,(1-\tau)t]$, of which only the length $|t|$ is used.
  3. $\min\{\tau,1-\tau\}$ in the evidence bound, which gives finiteness only and cancels in the posterior ratio.

  The paper's `thm:main`, built on the same lemmas, states "$n_0$ … not on $\tau$".
- **Fix:** replace the last two sentences of item (iv) by: "$n_{I,j}$ can be chosen free of $\tau_j$: every threshold listed at W16 l.704 is free of $\tau$. So the levels enter $n_0$ only through the smallest spacing." Label that sentence NEW (by inspection of the proof), so the EXISTING statement of Theorem 1 is not strengthened. Make the same change in the Summary (l.92), the table (l.520) and the status lines (l.389, l.451).
- **If the Theory head prefers not to add a NEW sentence,** the present wording stands and is correct.

### F3 (minor, notation): two symbols carry two meanings
- **Location:** $q_j$ at l.161 and l.200–220 against l.510 and l.552; $B$ at l.156, l.201 against l.291.
- **Claim:** $q_j$ is the unnormalised mixture density $q_j(\theta;y)$ in (5) and Lemma 2, and the ratio $q_j=\kappa_j'/\kappa$ in the constants table and in Remark 12. $B$ is a Borel set in Lemma 2 and Proposition 3, and the constant $B=B_1(\kappa')^{1/r}$ in (10), with $B_j$ in the table.
- **Evidence:** the lines above. No step is wrong, since the two uses never meet in one display.
- **Fix:** rename the density (for example $h_j(\theta;y)$) or the ratio (for example $\bar q_j$).

### F4 (minor, wording): "The onset is large" states a size that the note does not derive
- **Location:** l.543: "The condition $(\max_j\sigma_{0j})s_n\le g_0/2$ is therefore met only at sample sizes far above practical ones".
- **Claim:** "therefore" presents this as a consequence of the display. The display gives the rate $n^{-13/70}(\log n)^{2/5}$ only. The size also depends on $C_{\rm int}$, $\max_j\sigma_{0j}$ and $g_0$, and the note evaluates none of them.
- **Evidence:** the only source for the size is T21 l.235, which says it "with the constants of the proof" and at $\kappa=10^{-4}$.
- **Fix:** "is met only for large $n$; with the constants of the proof and a small $\kappa$ (for example $\kappa=10^{-4}$, T21 l.235) this is far above practical sample sizes."

**Two housekeeping notes, not claims.** (a) `unification.md` l.3 still says "15 pp"; §6 says 16. (b) The check list has 9 items in `merged.tex` §8 and 10 in `unification.md` §4, because §8 item 9 contains §4 items 9 and 10.

## The questions of the council task (job 1)

| Question | Result |
|---|---|
| Truncated-product identity (Lemma 2) | **Correct.** The indicator is a function of $\Theta$ only. Tonelli applies (nonnegative, jointly Borel, $\sigma$-finite). Independence is used once, in $\int\prod_jw_j\,dG_n^{\otimes}=\prod_jq_j$. $q_j$ may be $+\infty$ on $\ker D$, a null set; all factors are positive, so there is no $0\cdot\infty$. The box $\prod_j\{j<\theta_{ij}<j+1\}$ lies in $\mathcal C$. |
| Properness with the factor $(\lambda/2)^m$ (Lemma 1, Proposition 3) | **Correct.** $\int_{\mathbb R^r}e^{-(a/\sigma)\|c\|_2}dc=r!\,V_r(\sigma/a)^r$, and $(\lambda_{\rm raw}/2)^me^{-\lambda_{\rm raw}\|u\|_1}du$ is a probability measure, so the bound is free of $\lambda$ and $y$. I checked $j_n=\lvert\det[N\ S]\rvert=\det(DD^\top)^{-1/2}$, which depends only on $(n,r)$. |
| Mixture sup-norm bound uniform over $\lambda\ge\ell_n$; follows from T-11 `lem:local`, `lem:den` at `cf5d81e` | **Yes.** `lem:local`(b) holds on one event for every $\lambda\ge\ell_n$, and the support condition lets it be integrated over $G_n$. `lem:den` bounds the denominator once; its hypotheses (L1, $ne_o^2\ge1$, $q\ge1$, $n\ge n_D$) are met, with $ne_o^2\ge1$ from $n\ge(\kappa')^2$. The passage $x\to4C_1'd_n$, the constant $c_S$ and $n^p\eta_n\to0$ are correct. See F1 for one wrong attribution. |
| Transfer and union bound give the $\max_j$ bound with the stated $M$, $C$, $n_0$ | **Yes.** Step 0(ii) uses $\Delta_n^2(\sigma v)\le\max\{\sigma,\sigma^2\}\Delta_n^2(v)$ in the right direction. Step 1 needs $\sigma_{0j}s_n+\sigma_{0,j+1}s_n\le g_0$, which the second condition of (16) gives. Steps 2–3 give $C=\sum_j\{2C_{I,j}+c_{S,j}\}$. |
| Dependence list of $n_0$ | **Correct and complete.** Item (iv) can be shortened (F2). |
| Scope | **Respected.** Fixed $\sigma_{0j}$ only; Theorem 2 named only as out of scope; penalties integrated out before truncation; no "floor" wording; data never assumed ALD. No citation of Padilla. |

## Check-list table

Numbering of `unification.md` §4; `merged.tex` §8 item 9 covers rows 9 and 10.

| # | Item | Result |
|---|---|---|
| 1 | Level-specific $\kappa_j$ (Remark 12) | **Checked-correct as labelled:** OPEN, not claimed, not used. Not reviewed as a theorem. |
| 2 | `cor:tv`(b) (Remark 13(i)) | **Checked-correct as labelled:** not claimed, not used. The TV identity in 13(i) is right. |
| 3 | Density and properness remarks | **Checked-correct.** Lemma 2(a) needs only $q_j<\infty$ a.e., which follows from $Z_j<\infty$. Remark 13(ii) is not claimed. |
| 4 | Envelope $\eta_n\le e^{-\alpha_n/4}$ | **Checked-correct:** dropped. $n^p\eta_n\to0$ is proved. |
| 5 | Penalty posterior and model remarks (Remark 13(iii)–(iv)) | **Checked-correct:** not claimed. The tilt formula is right, and the large-$\lambda$ reason is marked heuristic. |
| 6 | Solved onset $n_b$ | **Checked-correct.** (12) holds if and only if $n\ge\max\{2r+2,(r^r/\kappa')^{2/(2r-1)},4^r(\kappa')^2\}$; $n\ge(\kappa')^2$ is implied by the last term. |
| 7 | Is the onset of Theorem 1 free of $\tau$? | **F2.** Yes, it is free of $\tau$. The present wording is correct but can be shortened. |
| 8 | Label of Lemma 10 (EXISTING, adapted) | **Checked-correct.** The inequality and its proof are the paper's `pf:lem:cond`; the status line says exactly what comes from the NEW Lemma 2. |
| 9 | The core (Lemma 2, Proposition 3, NEW arithmetic of Lemma 9, Step 0, Steps 1–3) | **Checked-correct**, with **F1** (attribution in Lemma 9, no effect on the bound). |
| 10 | EXISTING inputs used as proved | **Checked-correct.** Hypotheses of T-11 `lem:den` (with `lem:jc`), `lem:bias`(b), `lem:local` and `cor:A1`(a) are met as stated at `cf5d81e`. The restatement of Theorem 1 matches W16 `thm:1` and strengthens nothing. The `lem:den` erratum ($m\ge2$) is covered by $n\ge2r+2$. |

## Verdict

1. Theorem J is correctly stated and proved, given the EXISTING inputs; $M$, $C$ and $n_0$ are as stated, and the scope rules are respected.
2. No fatal or major issue. Four minor claims: F1 (wrong attribution, one line), F2 (item 7: $n_I$ is free of $\tau$), F3 (notation), F4 (wording).
3. Recommendation: accept after the one-line fix F1 and a ruling on F2; F3 and F4 are optional.
