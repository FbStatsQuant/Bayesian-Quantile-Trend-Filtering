# T33 verify record

- **Task:** `VERIFY_TASK.md`. **Order:** `FIX_TASK.md` with its AMENDMENT (FIX-3 dropped; FIX-2 amended).
- **Verified:** the uncommitted edits to `paper/sections/theory.tex` and `paper/sections/appendix_theory.tex`, seen with `git diff 3938db3 -- <the two files>`. Both files are identical at `HEAD` and at `3938db3`, so this is also the diff against `HEAD`. It has 10 changed lines (6 in the appendix, 4 in `theory.tex`), and no line is added or removed.
- **Verifier:** Fable 5.2 on Claude Personal. No interpreter was run. Nothing in `paper/sections/` was edited; the rebuild rewrote `paper/main.pdf` and the LaTeX auxiliary files. Nothing is committed.
- **Read in full:** both paper files as they stand in the working tree, `fix.md`, `review_T1.md`, `review_T2.md`.

## Result

**16 PASS, 0 FAIL.** No correction is needed.

| # | Item | Result | Reason |
|---|---|---|---|
| 1 | Every hunk maps to an ordered item | PASS | 7 of the 10 changed lines are FIX-1, FIX-2, FIX-4, FIX-5, FIX-6 and T2-06; the other 3 are the edits of rows 2–4. |
| 2 | Beyond the order: A.1 notation list, l.101 | PASS | "$g_0$, a lower bound on the separation" is what Lemma `pf:lem:gap` proves; the old text had the error that FIX-2 corrects. |
| 3 | Beyond the order: source comment, l.805 | PASS | Accurate: `FINAL.tex` l.391–404 is T32's justification paragraph. It has no effect on the PDF. |
| 4 | Beyond the order: A.12 clause "with $n_0^{(l)}$ chosen as at the end of Appendix A.11" removed | PASS | The order keeps it "only if it is still needed", and it is not (see Check 2). |
| 5 | FIX-1: Theorem 1 statement, l.77 | PASS | Verbatim as ordered, and A.11 as written supports it (see Check 2). |
| 6 | FIX-1: A.12 after the cut, l.826 | PASS | The argument is complete: each use of $n_0^{(l)}$ now rests on the statement of Theorem 1. |
| 7 | FIX-2 (amended): Scope remark, l.145 | PASS | The two sentences the amendment names are gone; the shared-penalty and fixed-levels sentences are unchanged. |
| 8 | FIX-2: wording of $g_0$ | PASS | A.12 l.828 matches the lemma; no place in the paper still calls $g_0$ "the separation". |
| 9 | `theory.tex` l.139 and l.142 left unchanged | PASS | Accurate as written (ruling below). |
| 10 | FIX-3 not applied | PASS | No paragraph was added after Theorem 1; l.80 is unchanged. |
| 11 | FIX-4, l.64 | PASS | Verbatim as ordered; these are the constants of the three conditions. |
| 12 | FIX-5, Lemma `pf:lem:jc`, l.319 | PASS | "$C_2>0$" is the right quantifier for the proof and for its one use, at $C_2=5/4$. |
| 13 | FIX-6, l.89 | PASS | The qualifier narrows the claim to the setting of the cited sources; the citations are unchanged. |
| 14 | T2-06, A.1 l.60 | PASS | One sentence, and it says what A.12 l.817 does. |
| 15 | No other statement or constant changed | PASS | Only Theorem 1 (FIX-1) and Lemma `pf:lem:jc` (FIX-5) changed; $A_0$ is unchanged. |
| 16 | Build | PASS | 77 pages; no error, no warning, no undefined reference or citation. |

## Check 1: the hunks

| Line at `3938db3` | File | Item |
|---|---|---|
| l.60 | `appendix_theory.tex` | T2-06 |
| l.101 | `appendix_theory.tex` | beyond the order (row 2) |
| l.319 | `appendix_theory.tex` | FIX-5 |
| l.805 | `appendix_theory.tex` | beyond the order (row 3) |
| l.826 | `appendix_theory.tex` | FIX-1, with the clause of row 4 |
| l.828 | `appendix_theory.tex` | FIX-2 |
| l.64 | `theory.tex` | FIX-4 |
| l.77 | `theory.tex` | FIX-1 |
| l.89 | `theory.tex` | FIX-6 |
| l.145 | `theory.tex` | FIX-2 (amended) |

Rulings on the three edits beyond the order:

- **l.101, the notation list.** Accept. The old entry, "the separation $g_0$", called $g_0$ the separation, which is the error T2-03 found in the Scope remark. The amendment says that wherever $g_0$ is still mentioned it is described as a lower bound on the separation, and this entry is the only other place in the paper that describes $g_0$ in words. The new entry agrees with A.12 l.828.
- **l.805, the source comment.** Accept. The old comment described a sentence that FIX-1 removes. The new one is accurate: I checked that `theory/T32_Joint_Random_Lambda_Proof/FINAL.tex` l.391–404 is the paragraph "Justification of the choice of $n_I$ free of $\tau$".
- **The A.12 clause.** Accept. The clause fixed $n_0^{(l)}$ as the threshold built in A.11, so that its freedom from $\tau_l$ could be read from that proof. The statement of Theorem 1 now gives that freedom for the $n_0$ it provides, so A.12 can take any triple the theorem provides.

## Check 2: FIX-1 against A.11

**The claim.** "$n_0$ depends only on these constants and on $n_1$. None of $M$, $C$ and $n_0$ depends on $\tau$."

**A.11 says it.** The last paragraph of the proof (l.628) lists the thresholds that $n_0$ exceeds and then states: "All of these except $n_1$ depend only on $(k,L,\fl,\fu,\Vb,\kappa,\kappa',B_1)$, and so do $M$ and $C$; $n_0$ depends also on $n_1$. No constant depends on $\tau$". The list has no $\tau$, so the first sentence already excludes $\tau$ for $n_0$.

**The threshold list is complete, and each entry is free of $\tau$.** I checked every "for all sufficiently large $n$" in A.11 against the list.

| Threshold in the list | Where it is used | Depends on |
|---|---|---|
| $2r+2$; $r^r\le\kappa'n^{r-1/2}\le(n/2)^r$ | \eqref{pf:eq:eo}, through Lemma `pf:lem:bias`(b) | $(r,\kappa')$ |
| $\kappa'^2$ | $ne_o^2\ge1$, $x\ge4$ | $\kappa'$ |
| $n_1$ | \eqref{pf:eq:window} | given with the prior |
| $n_D$ | Lemma `pf:lem:den` | $(\kappa,r)$, by the lemma's statement |
| $n_L$ | Lemma `pf:lem:local` | $(\kappa,r,L,\fl,\fu,\Vb)$, by the lemma's statement |
| \eqref{pf:eq:out} at most $1/x$ | outside the localization set | $(r,\fl,C_D,B_2,C_1')$, with $x\le4C_1'n^{1/(2r)}$ |
| $J_o\le m$ | shells | $(r,\fl,M_1,C_1')$ |
| $4C_1'n^{1/(2r)}\log(2n)\le n/2$ | hypothesis of Lemma `pf:lem:shell`; $x\le n$ in the bound on $\pr(\Omega_o^c)$ | $(r,C_1')$ |
| $64/(\fl^2n\rho_n^2)\le1/x$ | assembly | $(r,\fl,C_1')$ |

- $x$ depends on the truth, and so on $\tau$, through the bias functional. Every threshold that involves $x$ uses only $4\kappa'^{-1/r}n^{1/(2r)}\le x\le4C_1'n^{1/(2r)}$, as l.628 says.
- $C_1'$, $B_2$, $C_D$ and $M_1$ depend only on $(k,L,\fl,\fu,\Vb,\kappa,\kappa',B_1)$ (l.563).
- For $n_L$ I checked each step in the proof of Lemma `pf:lem:local`: the bound $s_0$, $1\le J_n\le m$, $\E G_{K_n}\le(\fl/8)n\rho_n^2$, $n\ge(\kappa\Vb/2)^2$, $\vartheta<1$ and the bound $e^{-n/4}$. None involves $\tau$.

**Every place $\tau$ enters A.2–A.11.**

| Place | How $\tau$ enters | Effect on a constant or a threshold |
|---|---|---|
| A.3, the reduction | positive homogeneity of $\rho_\tau$, which holds for every $\tau$; the level of the rescaled problem is the same $\tau$ | none |
| \eqref{pf:eq:uniform-proper}; the factor $\{\tau(1-\tau)\}^{-n}$ in A.5 | $\min\{\tau,1-\tau\}$ | properness only; no bound in A.8–A.11 uses them |
| Lemma `pf:lem:check`(a) | $\rho_\tau$ is 1-Lipschitz; $\ell_i(t)$ lies in an interval of length $\lvert t\rvert$ | none (used in Lemmas `pf:lem:jc`, `pf:lem:conc` and `pf:lem:local`) |
| Lemma `pf:lem:check`(b) | $F_i(0)=\tau$; $\zeta_i\in\{\tau-1,\tau\}$, an interval of length 1; variance $\tau(1-\tau)\le1/4$ | none (used in Lemma `pf:lem:score`, with $v(1-4v)\le1/4$ and Hoeffding, and in the Chebyshev step of A.11) |
| Lemma `pf:lem:check`(c)–(e) | $m_i(t)=\int_0^t\{F_i(s)-\tau\}ds$ with $F_i(0)=\tau$, so only $F_i(s)-F_i(0)$ enters | none: Assumptions A and B bound it, and the second moment of the remainder, without $\tau$ |
| A.6, A.7, Lemmas `pf:lem:den`, `pf:lem:width`, `pf:lem:interp` | $\tau$ does not appear | none |

These are the four ways of the removed A.12 paragraph, plus the reduction. I found no other.

**The reduction to $\sigma_0=1$.** A.3 turns the constants into $(L/\sigma_0,\sigma_0\fl,\sigma_0\fu,\Vb/\sigma_0,\sigma_0\kappa,\sigma_0\kappa',B_1,n_1)$. It leaves $\tau$ and $n_1$ as they are, multiplies $M$ by $\max\{\sigma_0,\sigma_0^2\}$ and does not change $n_0$. So for a general $\sigma_0$, $n_0$ depends only on the nine constants of the statement and on $n_1$.

**A.12 after the cut.** The proof uses the single-level theorem in four ways, and each now follows from its statement:
- the bound $\E\,\Pi_j(A_j\mid y)\le C^{(j)}n^{-1/(2r)}$ for $n\ge n_0^{(j)}$ (l.858);
- $M^{(l)}$ and $C^{(l)}$ free of the levels (l.863);
- $n_0^{(l)}$ free of $\tau_l$, so that the levels enter $n_0$ only through $g_0$ (l.863);
- a threshold that is fixed before the law of $y$ (l.837), from the uniformity clause.

No label was removed, and no other text refers to the removed paragraph.

**Optional, not required.** A.11 says "No constant depends on $\tau$", and A.1 files $n_0$ under thresholds. The sentence before it covers the thresholds, so nothing is missing. If the head wants the two sentences to match the statement word for word: "No constant or threshold depends on $\tau$".

## Check 3: FIX-2 (amended)

- **Scope remark.** It now reads: the shared-penalty sentence, then "The levels are fixed, so a grid of levels that becomes finer as $n$ grows is not covered." Both are unchanged from `3938db3`. "The theorem is asymptotic." and "The sample size $n_0$ can therefore be very large, …" are removed, as the amendment orders. The $g_0$ sentence between them is removed too; `VERIFY_TASK.md` accepts this, and I agree, because its second half ("decreases slowly … $n^{-13/70}$") was the premise of the removed conclusion.
- **Nothing dangles.** No text in `paper/` refers to the removed sentences or to $n^{-13/70}$.
- **Wording of $g_0$.** A.12 l.828 reads "Let $g_0$ be the lower bound on the separation given by Lemma `pf:lem:gap`". The lemma defines $g_0=\min\{L,\min_{j<J}(\tau_{j+1}-\tau_j)/\fu\}$ and proves $\thetas_{i,j+1}-\thetas_{ij}\ge g_0$, so the two agree. The other mentions of $g_0$ (l.101, l.835–841, l.863, l.866) either use the new wording or use $g_0$ as a symbol. `theory.tex` l.137 says "at least".

### Ruling on `theory.tex` l.139 and l.142

**Accurate as written; no fix is needed.**

- **l.142:** "once this radius is below half the separation, curves close to the true ones are ordered". This is true of the actual separation of the true curves. The proof secures it through the stronger condition $(\max_l\sigma_{0l})s_n\le g_0/2$ of \eqref{pf:eq:n0}.
- **l.139:** "the proof requires each single-level posterior to concentrate, in the supremum norm, within half the separation of the true curves". The condition the proof imposes implies this one, and this one is what the ordering step needs.
- **Why these differ from the Scope remark.** The error T2-03 found was that the remark gave the formula of $g_0$ and called it "the separation". Neither l.139 nor l.142 names $g_0$ or gives its formula, and l.137 has already said that the curves are *at least* $\min\{L,(\tau_{j+1}-\tau_j)/\fu\}$ apart. The amendment's rule applies where $g_0$ is mentioned.
- **If the head still wants the wording to match A.12**, the minimal text is:
  - l.139: "within half the separation of the true curves" becomes "within half of a lower bound on the separation of the true curves";
  - l.142: "below half the separation" becomes "below half of a lower bound on the separation of the true curves".

## Check 4: FIX-4, FIX-5, FIX-6 and T2-06

- **FIX-4.** ($\Lambda0$) involves $n$ and $k$. ($\Lambda1$) involves $\kappa$ (through $\ell_n$), $\kappa'$, $B_1$ and $n_1$. The support condition involves $\kappa$. None involves $\Vb$, $L$, $\fl$ or $\fu$. The new sentence is the ordered text, verbatim.
- **FIX-5.** In the proof of Lemma `pf:lem:jc`, $C_2$ appears in $\|\theta-\thetas\|_2^2\le C_2x$, in $V_r(C_2x)^{r/2}$, in $\sqrt{C_2nx}$ and in the probability $1-C_2/x$. A set with $\nul(\mathcal G)>0$ has a point other than $\thetas$, so $C_2>0$ is forced, and it is the natural quantifier. Lemma `pf:lem:den` applies the lemma at $C_2=5/4$. The symbol $C_2$ occurs nowhere else in the paper.
- **FIX-6.** The new text is the example of the order, verbatim. The linear lower bound of the two sources is for estimating a mean in Gaussian noise: Donoho and Johnstone (1998) work in the Gaussian white-noise model, and Section 5.1 of Tibshirani (2014) cites them for the claim that no estimate linear in $y$ attains the minimax rate. The qualifier therefore narrows the sentence to the setting of the sources and stops it from reading as a lower bound for quantile regression. **Limit:** I did not open the full text of either source. I confirmed the content of Section 5.1 from search excerpts and from Sadhanala and Tibshirani's additive trend filtering paper, which cites that section for the linear rate $n^{-(2k+1)/(2k+2)}$.
- **T2-06.** A.12 l.817 applies Lemma `pf:lem:sup` "with … $(\kappa,\kappa')$ [replaced] by $(\underline\kappa,\sigma_{0l}\kappa')$". The new sentence says the same, with the level index $l$ that A.12 uses. In the PDF it is about 86 characters, less than the width of a line; it starts in mid-line, so two characters wrap. The page count is unchanged.

## Check 5: no other statement changed

- **Statements changed:** Theorem 1 (FIX-1, the dependence clause only) and Lemma `pf:lem:jc` (FIX-5, the quantifier only).
- **Statements not changed:** Theorem 2, the other lemmas and the propositions. The other eight changed lines are prose, a remark, a notation entry, proof text and a comment.
- **Constants:** $A_0=\max\{r,2,c_{\op}^{1/r},q\}$ is unchanged (l.555). \eqref{pf:eq:M1}, \eqref{pf:eq:MC} and \eqref{pf:eq:n0} are unchanged.

## Check 6: build

The four passes of `paper/compile.bat`, run by hand from `paper/`: `pdflatex -interaction=nonstopmode main.tex`, `bibtex main`, `pdflatex` twice. All four exit with code 0.

| | Result |
|---|---|
| Pages | 77 (77 before the rebuild) |
| Errors (lines starting with `!`) | 0 |
| Undefined references or citations | 0 |
| Lines with "Warning" in `main.log` | 0 |
| Overfull or underfull boxes | 0 |
| BibTeX warnings | 0 |
| "??" in the text of the PDF | none |

There is no warning at all, so there is no new one.

## Outside the scope of T33

- `paper/sections/simulations.tex` l.92 still says of Theorem 2 that "the theorem is asymptotic, its sample size $n_0$ depends on the smallest spacing of the levels, …". The file is not one of T33's two, and the order does not cover it. It does not refer to the Scope remark, so nothing is broken. HQ may want to rule on it under D16.

## Sources for FIX-6

- [Tibshirani (2014), arXiv 1304.2986](https://arxiv.org/pdf/1304.2986)
- [Tibshirani (2014), Annals of Statistics](https://projecteuclid.org/journals/annals-of-statistics/volume-42/issue-1/Adaptive-piecewise-polynomial-estimation-via-trend-filtering/10.1214/13-AOS1189.pdf)
- [Sadhanala and Tibshirani, Additive models with trend filtering](https://www.stat.cmu.edu/~ryantibs/papers/additivetf.pdf)

## Verdict

The fixes are correct: all ten changed lines are accurate, within the amended order, and FIX-1 is supported by A.11 as written.
The paper is ready to commit as it stands; nothing needs to change first.
