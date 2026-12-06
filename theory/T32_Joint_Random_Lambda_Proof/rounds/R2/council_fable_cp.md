# T32 Round 2 — council review, Fable (Claude Personal)

**Scope.** Fixes only (owner rule T23; `COUNCIL_BRIEF.md`, "Round 2 onward"). This review replaces an earlier Fable review made on another account. I did not open `council_fable.md`, `council_astra.md` or `council_neon.md` of R2, and I read no commit message about the reviews. I wrote none of the documents under review.

**Object.** `rounds/R2/merged.tex` (603 lines), with `rounds/R2/unification.md` and `rounds/R2/sweep.md`, against `rounds/R1/rulings.md` X1–X11 and the R1 claims they cite.

**Method.**
- I read `merged.tex` in full and compared every changed line with the ruled text.
- `diff rounds/R1/merged.tex rounds/R2/merged.tex` gives the 23 hunks of `unification.md` §3 and no other.
- I read W16 l.126–560 (statements), l.560–705 (proof of Theorem 1) and the proofs at l.720–800, l.1040–1200 and l.1280–1445. The working copy of W16 is identical to `f2be79b`.
- A text search of W16 for `\tau` returns 37 lines.
- No interpreter was run. Nothing was committed. This is the only file written.

**Not done.** I did not re-derive the proofs of T-11 `lem:den`, `lem:local` or Theorem 1. I did not re-read T-11 at `cf5d81e`, because no changed line cites it. "l.N" is a line of `rounds/R2/merged.tex` unless marked W16.

---

## 1. Rulings on X1–X11

| X | Ruling | R2 line(s) | Basis |
|---|---|---|---|
| **X1** | **RESOLVED** | 92, 389, 391–404, 458, 463, 465, 467, 536, 547, 598 | All six ruled places carry the judge's text. The claim is correct: every threshold of W16 l.704 is free of $\tau$ (§2), so $n_{I,j}$ can be chosen free of $\tau_j$ and the levels enter $n_0$ through $g_0$ only. The statement of Theorem 1 (l.383–387) is unchanged. Three minor wording claims follow (F5–F7); none touches the statement. |
| **X2** | **RESOLVED** | 363 | Ruled text present. $W=[\ell_n,\kappa'n^{r-1/2}]\subset[\ell_n,\infty)$, so $W'=W$ for every law; this is W16 l.636. It agrees with l.580, which lists the support condition under the numerator only. |
| **X3** | **RESOLVED** | 422, 428 | "$0<\fu<\infty$" is restored and the status parenthesis no longer mentions the dropped clause. |
| **X4** | **RESOLVED** | 526, 528, 568 | Every remaining $q_j$ in the note is the density (5) (l.161–240, 526, 594). The ratio is written $\kappa_j'/\kappa$. |
| **X5** | **RESOLVED** | 524, 531 | Both Source cells read "display after (10)". $\rho_n^2$, $T_n$ and $\alpha_n$ are in that display (l.294–296). No equation number moved. |
| **X6** | **RESOLVED** | 547 | W16 l.696–702: the five terms sum to at most $(13/4+C_o+C_{\rm sh})/x$ with $x=4ne_o^2$, which is $C_0/(ne_o^2)$. The new description says this. |
| **X7** | **RESOLVED** | 553 | With common $(\kappa',B_1,n_1)$, the displayed $C$ has one common term, $\frac{5J}{16}(\kappa')^{1/r}$. The ratio, $B_j$ and (12) are named as common too. |
| **X8** | **RESOLVED** | 555, 559 | Heading and first sentence are the ruled text. The sentence on $n_{I,j}$ matches T21 l.235, which is about $n_I$ at $\kappa=10^{-4}$. |
| **X9** | **RESOLVED** | 143 | $G_{n,j}((0,\ell_n))=0$ gives $\lambda_{{\rm raw},j}=\lambda_j/\sigma_{0j}\ge\kappa n^{r-1/2}/\sigma_{0j}$ almost surely. The sentence now states a bound, not an endpoint. |
| **X10** | **RESOLVED** | 572 | "in general" is added in 13(iii). In 13(iv) the translated boxes $\prod_j\{j+2h<\theta_{ij}<j+1+2h\}$ are disjoint (shift 2, side 1), lie in $\cC$, and have equal positive finite mass because $D$ annihilates constants. So $\cC$ has infinite prior mass at fixed penalties. The remark stays "not claimed". |
| **X11** | **RESOLVED** | 572 | "on $\Omega$ and for $n\ge n_0$" is added. $\Omega$ is defined at l.487. |

No ruled wording is missing or altered, and no line outside the 23 hunks changed.

---

## 2. The X1 justification paragraph (l.391–404) against W16

### 2.1 The eleven thresholds

W16 l.704 lists eleven thresholds. Each T-condition implies its threshold, and no input contains $\tau$.

| T | W16 l.704 item | Implication checked | Inputs | Result |
|---|---|---|---|---|
| T1 | $2r+2$ | identical | $r$ | correct |
| T2 | $r^r\le\kappa'n^{r-1/2}\le(n/2)^r$ | identical | $(r,\kappa')$ | correct |
| T3 | $(\kappa')^2$ | identical | $\kappa'$ | correct |
| T4 | $n_1$ | identical | $n_1$ | correct |
| T5 | $n_D(\kappa,r)$ | W16 l.1347: $n_D$ is fixed by $K\le1$, and the bound on $K$ (l.1342–1344) contains only $(\kappa,n,r,C_{\rm sb})$ | $(\kappa,r)$ | correct |
| T6 | $n_L$ | W16 l.506 says "only". Its proof (l.1111–1161, l.1376–1392) sets thresholds in $(\kappa,r,L,\fl,\fu,\Vb)$ alone | as listed | correct |
| T7 | right side of `eq:out-Kn` $\le1/x$ | The right side increases in $x$ ($C_D+B\ge0$), so it is at most $\eta_n$. Then $\eta_n\le1/X_n\le1/x$ | $(r,\flo,C_D,B,C_1')$ | correct |
| T8 | $J_o\le m$ | $J_o=\lfloor(\flo)^2M_1x/128\rfloor-r\le(\flo)^2M_1X_n/128-r\le n-2r\le m$ | $(r,\flo,M_1,C_1')$ | correct |
| T9 | $4C_1'\dn\log(2n)/n\le\frac12$ | identical; W16 needs $x\log(2n)/n\le\frac12$ and $x\le X_n$ | $(r,C_1')$ | correct |
| T10 | $64/\{(\flo)^2n\rho_n^2\}\le1/x$ | $64/\{(\flo)^2n\rho_n^2\}\le1/X_n\le1/x$ | $(r,\flo,C_1')$ | correct |
| T11 | $4C_1'\dn\le n$ | identical; gives $x\le n$, used for $1/(2n)\le1/(2x)$ in Step 7 | $(r,C_1')$ | correct |

I also read W16 Steps 3–7 for a "for large $n$" that is missing from l.704. There is none: each one is among the eleven.

### 2.2 The bound $x\le X_n$

It is used in the right direction at every place.
- T7, T8 and T9 need an upper bound on an increasing function of $x$.
- T10 and T11 need a lower bound on $1/x$ or an upper bound on $x$.
- The lower bound $x\ge4$ comes from $4(\kappa')^{-1/r}\dn\ge4$, which is T3, and does not involve the truth.
- $X_n$ bounds $x$ uniformly over the truth, because $C_1'$ contains $\Vbo$ and not $V^*$ (W16 `eq:eo-bounds`).

### 2.3 The eventuality rates

| Claim | Check | Result |
|---|---|---|
| T2 eventually | $\kappa'n^{r-1/2}\to\infty$ and $(n/2)^r/(\kappa'n^{r-1/2})=\sqrt n/(2^r\kappa')\to\infty$; both sides are monotone in $n$ | correct |
| T7 eventually | $X_n\eta_n\le4C_1'\,n\eta_n\to0$ by $n^p\eta_n\to0$ (Lemma 9) | correct |
| T8, T9, T11 eventually | $\dn\log(2n)=o(n)$, and $n-r\sim n$ | correct |
| T10 eventually | $n\rho_n^2=n^{2/(2r+1)}\log n$ and $1/(2r)<2/(2r+1)$ | correct |

So the least integer from which T1–T11 all hold exists, and it depends only on $(k,\Lo,\flo,\fuo,\Vbo,\kappa,\kappa',B_1,n_1)$.

### 2.4 Is the list of places where $\tau$ enters complete?

**Yes, in substance.** I went through every lemma on the path to Theorem 1 (W16 dependency map, l.569).

| Lemma (W16) | Where $\tau$ enters | Covered by |
|---|---|---|
| `lem:coord`(b) | $\min(\tau,1-\tau)$ in `eq:uniform-proper`, used at l.586 only | (iv) |
| properness of `eq:post-fixed` | $\{\tau(1-\tau)\}^{-n}$, l.721; fixed-penalty posterior only | (iv) |
| `lem:check`(a) | $1$-Lipschitz; interval of length $\lvert t\rvert$ | (ii) |
| `lem:check`(b) | $F_{Z_i}(0)=\tau$; two-point law; mean 0; variance | (i), (iii) |
| `lem:check`(d),(e) | $m_i$ and $\E R_i^2$ through $F_{Z_i}(s)-\tau$ | (iii) |
| `lem:conc` | contraction; Efron–Stein | (ii) |
| `lem:score` | $v=\tau(1-\tau)\le\frac14$; $\mathrm{Var}(\zeta_1^2)=v(1-4v)$; Hoeffding with length 1 | (i), (ii) |
| `lem:jc`, `lem:den` | interval of length $\lvert z\rvert$; $m_i(z)\le C_1z^2$ | (ii), (iii) |
| `lem:local`, `lem:shell` | through `lem:check` and `lem:conc` only | (i)–(iii) |
| `lem:F`, `lem:sb`, `lem:qshift`, `lem:smooth`, `lem:bias`, `lem:width`, `lem:interp` | none | — |
| Step 6 of the proof | variance at most $\frac14\lVert\cdot\rVert_2^2$, l.663 | (i) |

I found no fifth way. None of the four gives a threshold or a constant. The truth $\ts$ depends on $\tau$ by definition, but it enters the thresholds only through $\Vbo$ and the margin constants; the paragraph's conclusion says "uniformly in $\tau$ and in the truth at these inputs", which covers this.

### 2.5 The six merge-own wording items (`unification.md` §2)

| # | Item | Result |
|---|---|---|
| 1 | Reason T2 holds eventually | correct (§2.3) |
| 2 | "$X_n\le4C_1'n$" in the reason for T7 | correct: $\dn\le n$ |
| 3 | "T1 and T3–T6 are lower bounds on $n$" | correct |
| 4 | T8 written without the integer part | correct: $\lfloor a\rfloor-r\le a-r$, and W16 l.654 needs only the upper bound here |
| 5 | Constants sentence, three citations (l.402) | correct: W16 l.323 ($c_F$, $c_{\rm op}$), l.336 ($C_{\rm sb}$), l.356 and l.477 ($C_s$, $C_{bv}$), l.397 ($C_{\rm int}$); l.498 ($C_1$); table rows for $C_1'$, $B$, $A$, $C_D$, $M_1$ at l.619–629 |
| 6 | Text-search sentence (l.403) | correct: all 37 hits are accounted for. 10 are at cited lines (287, 309, 311, 721, 777, 790, 792, 1175, 1190, 1306); 7 in l.84–201; 4 at l.238, 261, 262, 302; 2 at l.576, 581; 4 in l.728–741; 10 in l.761–786. |

---

## 3. Fix-introduced claims

All three are wording. None affects a statement, a constant, a threshold or a proof step.

### F5 — sweep flag F3: "only through" names three ways, the paragraph four (fix-introduced, l.389)

- **Location.** l.389, last sentences of the status line (X1(d)), against l.403.
- **Claim.** A real inconsistency. l.389 says "$\tau$ enters only through" the variance, interval lengths, and the factor $\min\{\tau,1-\tau\}$. The paragraph that "writes out the remark" says "In four ways". Two of its entries are not in the l.389 list:
  - the mean increment $m_i(t)=\int_0^t\{F_{Z_i}(s)-\tau\}\,ds$ and the second moment of the remainder (item (iii));
  - the factor $\{\tau(1-\tau)\}^{-n}$ of W16 l.721 (item (iv)).
- **Evidence.** W16 l.311, l.784 and l.790 contain $\tau$ and are none of the three things l.389 names. So "only" at l.389 is false as written, and l.389 contradicts l.403.
- **Severity.** Minor. The conclusion "so $n_I$ can be chosen free of $\tau$" is unaffected (§2.4).
- **Suggested fix.** In l.389, replace the sentence "In the proof, $\tau$ enters only through … which is used for properness only." by:

```latex
In the proof, $\tau$ enters in four ways, listed in the paragraph below, and none of them gives a threshold or a constant: the variance $\tau(1-\tau)\le\frac14$; intervals whose length does not depend on $\tau$; the centring $F_{Z_i}(0)=\tau$, after which only $F_{Z_i}(s)-F_{Z_i}(0)$ appears; and the factors $\min\{\tau,1-\tau\}$ and $\{\tau(1-\tau)\}^{-n}$, which are used for properness only.
```

### F6 — sweep flag F4: "confirmed by the R1 council and judge" against "nothing has been checked" (fix-introduced, l.467 and l.598)

- **Location.** l.467 (X1(c)) and l.598 (X1(f)), against l.68, l.75 and l.589.
- **Claim.** A real inconsistency, created by the fix text. l.589 opens the check list with "Nothing in this note has been checked". Nine lines later, item 7 says "Confirmed in R1 by F2, A1 and N5 … and by the judge". l.467 labels Theorem J \PRE\ and says in the same status line that item (iv) "was confirmed by the three R1 council reviews … and by the R1 judge". l.75 says "nothing here has been reviewed".
- **Evidence.** The two new sentences are true as records: R1 `council_fable.md` l.21, `council_astra.md` l.13 and `council_neon.md` l.42–44 each read W16 l.704, and `rulings.md` §4 rules on it. The unchanged sentences were true of the R1 note. Together they contradict each other. No label was upgraded, so the labelling rule is met.
- **Severity.** Minor (status wording).
- **Suggested fix.** Keep the record and mark it as the exception, inside the changed lines.
  - l.467: after "and by the R1 judge" add `(\tl{rounds/R1/rulings.md}, Section~4); this is the one R1 review outcome recorded in this note, and the label stays \PRE`.
  - l.598: replace "Confirmed in R1 by" with "This is the one item with a review record, the exception to the sentence that opens this section. In R1 it was confirmed by".
  - Alternative, if the Theory head prefers: add "except item 7" at l.589 and leave l.467 and l.598 as ruled. Either removes the contradiction.

### F7 — the interval for $\ell_i(t)$ is stated for $t>0$ only (fix-introduced, l.403)

- **Location.** l.403, item (ii).
- **Claim.** "the increment $\ell_i(t)$ in $[-\tau t,(1-\tau)t]$" holds for $t>0$. For $t<0$ the endpoints are exchanged (W16 l.777: $[(1-\tau)t,-\tau t]$), and the interval as written is empty.
- **Severity.** Minor (a nit). The length $\lvert t\rvert$ and the argument are right.
- **Suggested fix.** Write "in $[-\tau t,(1-\tau)t]$ for $t>0$ (endpoints exchanged for $t<0$)".

---

## 4. Outside scope (not a claim)

- The header box (l.73) still describes the note as the merge of the R1 proposals and points to `unification.md` for the R1 conflicts; `unification.md` §5 already records this.
- "lower end of the support" remains at l.300 and l.568; the R1 judge listed it as not ruled.
- The sweep's nit on the Chebyshev citation does not stand: the Chebyshev steps that use interval lengths are W16 l.1119–1121 and l.1310–1316, next to the cited l.1092 and l.1306; the one at l.663 uses the variance and is cited under (i).
- The text-search sentence (l.403) is true read as "every hit is at a cited line or in a listed group"; three cited lines (W16 l.663, 1072, 1092) contain no literal $\tau$.
- `COUNCIL_TASK.md` gives the paragraph as l.390–404 and `unification.md` §1 as l.391–404; l.390 is blank.

---

## 5. Verdict

1. **X1–X11 are all RESOLVED.** The ruled text is in place verbatim, nothing else changed, and the X1 justification paragraph is correct against W16: T1–T11 imply the eleven thresholds of l.704, each is free of $\tau$, the rates hold, and the list of where $\tau$ enters is complete.
2. **Three fix-introduced claims, all minor wording** (F5 = sweep F3, F6 = sweep F4, F7). Both sweep flags are real inconsistencies. None touches the bound, $M$, $C$, the onset clause or any proof step.
3. **Theorem J is ready for sign-off.** F5–F7 can be applied as close-out edits in the changed lines; they do not need a third round.
