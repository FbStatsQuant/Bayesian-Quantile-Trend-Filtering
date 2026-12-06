# T32 R2: pre-council statement sweep

**PRE-REVIEW.** This is a support sweep under OWNER_RULES P4. It checks statements and citations only. It proves nothing and judges no mathematics. Nothing in it is marked as checked.

- **Object:** `rounds/R2/merged.tex` (603 lines), compared with `rounds/R1/merged.tex` using `git diff --no-index` and `diff`.
- **Ruling source:** `rounds/R1/rulings.md` §2 (X1–X11).
- **W16:** `writing/W16_Theorem1_Proof/THEOREM1_PROOF.tex`. The working copy is identical to `f2be79b` (`git diff f2be79b` is empty), so the line numbers are those of `f2be79b`.
- **Method:** reading, `grep -F` and `diff`. No interpreter was run, nothing was committed, and this is the only file written.

## 1. Scope: changed ranges

`diff` gives 23 hunks: 66, 92, 143, 363, 389→389–404, 407, 413, 443, 448, 449a, 451, 508, 510, 512, 515, 520, 531, 537, 539, 543, 552, 556, 582. These are exactly the rows of `unification.md` §3, with the same R1 and R2 line numbers. **Nothing outside the listed ranges changed.**

## 2. Ruling compliance (check 1)

Every ruled LaTeX block in `rulings.md` §2 (12 blocks) and every ruled inline replacement was searched in `merged.tex` with `grep -F`. Each one occurs exactly once, at the expected line. Every replaced R1 string is gone.

| R2 line | Item | Ruled text present verbatim | Old text gone | Result |
|---|---|---|---|---|
| 66 | title (editorial, MERGE_TASK) | n/a | yes | OK |
| 92 | X1(e) | yes | yes ("possibly on each $\tau_j$") | OK |
| 143 | X9 | yes | yes ("the lower end of the support is") | OK |
| 363 | X2 | yes | yes | OK |
| 389 | X1(d) | yes, the whole last sentence | yes ("so Theorem~J below still records…") | OK |
| 390–404 | X1 justification paragraph | not ruled word for word (FIX_TASK item 1) | n/a | fix-introduced, see §4 |
| 422 | X3 ($0<\fu<\infty$) | yes | yes | OK |
| 428 | X3 (status parenthesis) | yes | yes | OK |
| 458 | X1(a) | yes | yes ("depends on exactly") | OK |
| 463 | X1(b), item (iv) | yes | yes | OK |
| 465 | X1(b), the "Hence…" sentence | yes, placed after `\end{enumerate}` and before `\end{thmJ}` | n/a | OK |
| 467 | X1(c) | yes | yes | OK |
| 524, 531 | X5 | yes ("display after \eqref{eq:consts}", 2×) | yes | OK |
| 526 | X4 (row "$q$ at level $j$") | yes | yes | OK |
| 528 | X4 ($C_{\rm sb}(1+\kappa_j'/\kappa)$) | yes | yes ("(1+q_j)") | OK |
| 536 | X1(f), table row $n_{I,j}$ | yes | yes | OK |
| 547 | X6 + X1(f) | yes, both | yes ("is the sum of the five", "stated with a dependence on") | OK |
| 553 | X7 | yes | yes ("Only the window term") | OK |
| 555 | X8 heading | yes | yes | OK |
| 559 | X8 first sentence | yes; the rest of the paragraph is unchanged | yes ("met only at sample sizes") | OK |
| 568 | X4 (Remark 12) | yes | yes | OK |
| 572 | X10 (13(iii) "in general", 13(iv) block) + X11 | yes, all three | yes ("renormalizes", "which carries a factor") | OK |
| 598 | X1(f), check-list item 7 | yes; the bold title is kept, and everything after it is the ruled text | yes | OK |

**Unlisted changes:** none.

## 3. Summary vs statement on the changed content (check 2)

| Place | "depends only on" | Levels enter $n_0$ only through the minimum spacing | Result |
|---|---|---|---|
| Summary l.92 | yes | yes ("through that spacing only") | consistent |
| Status of Theorem 1, l.389 | yes (thresholds) | n/a (single level) | consistent; see F3 |
| X1 paragraph, Conclusion l.404 | yes | yes ("the minimum adjacent spacing in $g_0$") | consistent (same quantity, different words) |
| Theorem J onset lead-in, l.458 | yes | — | consistent |
| Item (iii), l.462, and item (iv), l.463 | yes | yes; (iv) says "not on $\tau_j$" | consistent |
| "Hence…" sentence, l.465 | — | yes | consistent |
| Status of Theorem J, l.467 | — | yes ("free of $\tau_j$") | consistent; see F4 |
| Table row $n_{I,j}$, l.536 | "may also depend on $n_{1j}$" (same as the source) | "free of $\tau_j$" | consistent |
| Constants paragraph, l.547 | — | "none of them depends on $\tau$" | consistent |
| Check-list item 7, l.598 | — | yes | consistent |

Item (i), l.461, still lists $L$ and $\fu$ "also through $g_0$". That is not a level dependence, so it is consistent with l.465. Outside `merged.tex`, `ROUND_LOG.md` l.11 describes R1 (where the possible $\tau$-dependence was correct for R1), and l.26 states X1 correctly. No other summary restates the changed statement.

**X10 and X11 sentences vs bodies (Remark 13):**
- X11 (13(i)): "on $\Omega$ and for $n\ge n_0$". $\Omega$ is defined in the proof of Theorem J (l.487), and $n_0$ is defined by `eq:n0`. The bound is still attributed to the Fable proposal's `cor:tv`(b) and still "not used above". Consistent.
- X10 (13(iii)): "in general couples". Consistent with the tilt formula just before it.
- X10 (13(iv)): "the ordered box in the proof of Lemma `lem:tp`(c)". The box $\prod_j\{j<\theta_{ij}<j+1\}$ is at l.222, inside `\begin{proof}`…`\end{proof}` of `lem:tp` (l.213–223). `prop:proper` exists (l.225) and states properness of `eq:joint` (l.150). The remark stays "not claimed". Consistent.

## 4. The X1 justification paragraph, l.391–404 (check 3)

**Label.** The heading reads "(\NEW, \PRE; fix-introduced, X1)". It is an unnumbered `\paragraph`. Compliant.

**The eleven thresholds against W16 l.704.** W16 l.704 lists: Step 3, $2r+2$, $(\kappa')^2$ and $r^r\le\kappa'n^{r-1/2}\le(n/2)^r$; Step 4, $n_1$ and $n_D(\kappa,r)$; Step 5, $n_L(\kappa,r,L,\fl,\fu,\Vb)$ and the right side of `eq:out-Kn` $\le1/x$; Step 6, $J_o\le m$ and $4C_1'n^{1/(2r)}\log(2n)/n\le\frac12$; Step 7, $64/(\fl^2n\rho_n^2)\le1/x$ and $4C_1'n^{1/(2r)}\le n$. That is 11 thresholds.

| T | W16 l.704 item | Step and inputs as cited | Match |
|---|---|---|---|
| T1 | $2r+2$ | Step 3 | yes |
| T2 | $r^r\le\kappa'n^{r-1/2}\le(n/2)^r$ | Step 3 | yes |
| T3 | $(\kappa')^2$ | Step 3 | yes (W16 lists it 2nd; order only) |
| T4 | $n_1$ | Step 4 | yes |
| T5 | $n_D(\kappa,r)$ | Step 4, W16 l.1347 | yes: l.1347 reads "$n_D=n_D(\kappa,r)\ge\max\{r+2,4/\kappa\}$" |
| T6 | $n_L(\kappa,r,L,\fl,\fu,\Vb)$ | Step 5, W16 l.506 "only" | yes: l.506 reads "There is $n_L$ depending only on $(\kappa,r,L,\fl,\fu,\Vb)$" |
| T7 | `eq:out-Kn` RHS $\le1/x$ | Step 5 | yes: `eq:out-Kn` is at W16 l.645–648 |
| T8 | $J_o\le m$ | Step 6 | yes: $J_o$ is defined at W16 l.654 (with the integer part; see merge item 4) |
| T9 | $4C_1'\dn\log(2n)/n\le\frac12$ | Step 6, "W16's own form" | yes, with $X_n=4C_1'\dn$ |
| T10 | $64/(\fl^2n\rho_n^2)\le1/x$ | Step 7 | yes |
| T11 | $4C_1'\dn\le n$ | Step 7, "W16's own form" | yes |

**Other W16 citations in the paragraph.**

| Citation | Cited text at that place? | Result |
|---|---|---|
| `\tl{f2be79b}` as the W16 version | yes, the last commit touching the file; the working copy equals it | OK |
| W16 `eq:eo-bounds` for $4\le x\le X_n$ | l.593: $ne_o^2\le C_1'\dn$; $x\ge4$ once $n\ge(\kappa')^2$ (l.598) | OK |
| W16 Table, l.619–629 | Table `tab:part3-consts` is at l.617–630, with rows $q,C_1',B,A,C_D,C_f,M_1,M$ | **partial: F1** |
| l.309, l.663, l.1175 (variance $\le\frac14$) | l.309 "variance $\tau(1-\tau)\le1/4$"; l.663 "variance at most $\frac14\|\cdot\|_2^2$"; l.1175 "$v:=\tau(1-\tau)\le1/4$" | OK |
| l.777, l.1072, l.1092, l.1190, l.1306 (lengths, contraction, Efron–Stein, Hoeffding) | l.777 intervals $[-\tau t,(1-\tau)t]$; l.1072 contraction; l.1092 Efron–Stein; l.1190 Hoeffding, length 1; l.1306 Lipschitz, length $\lvert z\rvert$ | OK. Nit: the Chebyshev step named in (ii) is at l.663, which is cited only under (i). |
| l.309–311, l.790–792 (mean increment, remainder) | l.309 $F_{Z_i}(0)=\tau$; l.311 $m_i(t)=\int_0^t\{F_{Z_i}(s)-\tau\}ds$; l.790–792 the second moment of $R_i$ through $F_{Z_i}(s-)-\tau$ | OK |
| l.287 ($\min\{\tau,1-\tau\}$), l.721 ($\{\tau(1-\tau)\}^{-n}$) | both present; l.721 says "for every $n>r$" | OK |
| "A text search of the W16 source finds no other occurrence of $\tau$" | **false as written: F2** | **F2** |
| Lemma `lem:sup` for $n^p\eta_n\to0$ | `merged.tex` l.349 | OK |

**F1. The constants citation.** The sentence attributes both groups of constants to "W16 Table, l.619–629". The table does not contain $C_{\rm sb}$, $C_{bv}$, $C_{\rm int}$, $c_F$, $c_{\rm op}$ or $C_1$. The $r$-only constants are at W16 l.323 ($c_F$, $c_{\rm op}$), l.336 ($C_{\rm sb}$), l.356 and l.477 ($C_s$, $C_{bv}$) and l.397 ($C_{\rm int}$). $C_1=\max\{\fu/2,1/L\}$ is at W16 l.498 (also l.1363). `fix_fable.tex` l.409 cites "W16 l.323, 336, 356, 397, 477" for the $r$-only group, and the merge dropped that citation. This is not among the drops recorded in `unification.md` §2, which records only that $C_s$ and $C_f$ were dropped. The $C_1$-in-table attribution comes from Fable's fix. This is a citation fault only; the dependence claims match the cited W16 statements.

**F2. "No other occurrence of $\tau$".** `\tau` occurs in W16 also at l.84, 90, 92, 131, 141, 201, 238, 261–262, 302 (model, assumptions, statement, definitions), l.576 and l.581 (reduction and mixture), l.728–741 (the properness proof), and l.761–786 (the proof of the check-loss lemma). By the four items, these are definitions or the derivations behind items (i)–(iv), but the sentence as written is literally false. `fix_fable.tex` l.418 had an accurate version ("returns only the model and the statement (l.84–311), the reduction and the mixture (l.576, l.581), the two properness arguments (l.721–741), the proof of the check-loss lemma (l.761–792), and l.1175, l.1190, l.1306. All are covered by the four items above."). The merge shortened it and changed its meaning. `unification.md` §2 records the line list as "dropped", but this change is not listed among the merge's own wording. It is effectively a fifth merge-own item.

**The four merge-own wording items (`unification.md` §2), flagged for the council. Their mathematics is not judged here.**

| # | Text in `merged.tex` | Line |
|---|---|---|
| 1 | T2 holds eventually because $\kappa'n^{r-1/2}\to\infty$ and $(n/2)^r/(\kappa'n^{r-1/2})=\sqrt n/(2^r\kappa')\to\infty$ | 401 |
| 2 | "$X_n\le4C_1'n$" in the reason for T7 | 401 |
| 3 | "T1 and T3–T6 are lower bounds on $n$" | 401 |
| 4 | T8 written "$J_o\le(\flo)^2M_1x/128-r\le m$" without $\lfloor\cdot\rfloor$ (W16 l.654 has the floor) | 397 |
| 5 (this sweep) | the shortened text-search sentence (F2) and the dropped $r$-only citation (F1) | 403, 402 |

## 5. Rules (check 4)

| Rule | Finding | Result |
|---|---|---|
| Fixed $\sigma_0$ only | Fixed $\sigma_{0j}$ throughout. A "learned scale" appears only at l.73, as out of scope (unchanged line). | OK |
| Theorem 2 not used | It appears only at l.73, "out of scope" (unchanged line). | OK |
| No "hard floor" or "soft floor" | No occurrence of "floor". | OK |
| No ALD-generated data | The data have general $F_i$ (l.116). The ALD is a working likelihood only (l.134). | OK |
| Nothing marked council-checked | Labels stay \PRE. Header l.75 and l.589 say nothing has been checked. **But see F4.** | OK (flag) |
| X1 paragraph labelled fix-introduced | yes, l.391 | OK |

**F3. The status line's "only" list vs the paragraph's four items (for the council; not a sweep fix).** The ruled X1(d) text at l.389 says $\tau$ enters "only through" three things: the variance, interval lengths, and $\min\{\tau,1-\tau\}$ of the evidence bound. The paragraph (l.403) names four ways: the same three, plus (iii) the mean increment and remainder through $F_{Z_i}(s)-F_{Z_i}(0)$; its item (iv) also adds the factor $\{\tau(1-\tau)\}^{-n}$ at W16 l.721. So the summary is narrower than its body. The judge's wording is verbatim, so the sweep cannot change l.389. The council may want to decide whether this needs a ruled one-phrase edit or is acceptable as a summary.

**F4. "Confirmed by the R1 council and judge" vs "nothing has been checked" (for the council or the Theory head).** l.467 (X1(c)) and l.598 (X1(f)) are the judge's verbatim text. They say the $\tau$-free choice "was confirmed by the three R1 council reviews … and by the R1 judge". The header (l.75, "nothing here has been reviewed") and l.589 ("Nothing in this note has been checked") are unchanged. No label is upgraded, so the rule is met. Read together, though, the lines are in tension. `unification.md` §5 already notes that the header box is out of date.

## 6. Counts

| Category | Count |
|---|---|
| Changed ranges checked | 23 hunks (24 rows in `unification.md` §3) |
| Ruling-compliance faults (wording not verbatim, or change not listed) | 0 |
| Summary-vs-statement inconsistencies on X1, X10, X11 | 0 |
| Citation faults in the X1 paragraph | 2 (F1, F2) |
| Merge-own items flagged for the council | 4 listed + 1 unlisted (F1/F2 wording) |
| Council flags, not fixable by the sweep | 2 (F3, F4) |
| Nits | 1 (the Chebyshev line is cited under (i), not (ii)) |
| Rule violations | 0 |

## 7. Must-fix list

1. **F2 (l.403).** Replace "A text search of the W16 source finds no other occurrence of $\tau$." with an accurate sentence. For example, restore Fable's list (`fix_fable.tex` l.418), or say "every other occurrence is in the model, the statement, the definitions, or the derivations behind (i)–(iv)". This is wording only.
2. **F1 (l.402).** Cite W16 l.323, 336, 356, 397, 477 for $C_{\rm sb}$, $C_{bv}$, $C_{\rm int}$, $c_F$, $c_{\rm op}$, and W16 l.498 for $C_1$. Keep "W16 Table, l.619–629" for $C_D$, $B$, $C_1'$, $A$ and $M_1$. This is a citation only.
3. **Record (`unification.md` §2).** Add F1 and F2 to the merge's own wording changes, so the council's list of fix-introduced items is complete.

No must-fix item touches ruled text, the statement of Theorem J, or any proof step.
