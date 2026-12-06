# T32 R2 council review — Fable (CW)

**Scope (T23).** Fixes only: X1–X11, the fix-introduced X1 paragraph (l.390–404), and the sweep flags F3 and F4. "l.N" is a line of `rounds/R2/merged.tex`; "W16:N" is a line of `THEOREM1_PROOF.tex` (working copy, identical to `f2be79b`).

**Read.** `merged.tex` in full; `rulings.md`; `unification.md`; `sweep.md`; W16:80–705 in full and W16:720–800, 1063–1210, 1292–1445 (the proofs behind the cited lines); T21 l.228–235; the paper at `4257cdc` (`thm:main`, `thm:joint`, `pf:lem:gap`) through `git show`.

**Method.** Reading and hand derivation; `diff` of the R1 and R2 merged files (23 hunks, the rows of `unification.md` §3, nothing else); a text search of W16 for `\tau`, `\zeta`, `\rho_\tau`. No interpreter was run. Nothing was committed. Only this file was written. I did not open `rounds/R2/council_astra.md` or `council_neon.md`.

**Claim IDs.** My R1 claims were F1–F4 and the sweep also uses F1–F4, so my R2 claims are **F5** and **F6**. The sweep's flags are written "sweep F3" and "sweep F4".

---

## 1. X1–X11

| X | Lines | Ruling | Check |
|---|---|---|---|
| **X1** | 92, 389, 458, 463, 465, 467, 536, 547, 598 | **RESOLVED** | The six ruled places are verbatim. The dependence clause now says "depends only on", with $n_{I,j}$ "chosen" free of $\tau_j$, labelled NEW; the statement of Theorem 1 (l.383–387) is unchanged. The claim is correct (§2). Two wording inconsistencies sit in the ruled text: F5, F6. |
| **X2** | 363 | **RESOLVED** | Verbatim. $W=[\ell_n,\kappa'n^{r-1/2}]\subset[\ell_n,\infty)$, as W16:636. Consistent with l.580, which lists the support condition under the numerator only. |
| **X3** | 422, 428 | **RESOLVED** | $0<\overline f<\infty$ restored, as the paper's `pf:lem:gap` (app:379); the status parenthesis is the ruled one. |
| **X4** | 526, 528, 568 | **RESOLVED** | Verbatim. Every remaining $q_j$ in the note is the density (5) (l.161–162, 200, 214–222, 240, 594). |
| **X5** | 524, 531 | **RESOLVED** | Both Source cells read "display after (10)"; no equation was renumbered. |
| **X6** | 547 | **RESOLVED** | Verbatim. Matches W16:696–702: the five terms sum to $(13/4+C_o+C_{\rm sh})/x=C_0/(ne_o^2)$. |
| **X7** | 553 | **RESOLVED** | Verbatim and true: with common $(\kappa',B_1,n_1)$ the window term of $C$, $\kappa'/\kappa$, $B_j$ and (12) are common. |
| **X8** | 555, 559 | **RESOLVED** | Verbatim. T21 l.235 does speak of $n_I$ at $\kappa=10^{-4}$, as the new sentence says. |
| **X9** | 143 | **RESOLVED** | Verbatim. $\lambda_j=\sigma_{0j}\lambda_{{\rm raw},j}\ge\kappa n^{r-1/2}$ a.s. is a lower bound, not an endpoint. |
| **X10** | 572 | **RESOLVED** | Verbatim. I re-derived the infinite mass: the box of l.222 has positive finite mass; its translates by $2h(1,\dots,1)$ at every level are disjoint (shift $2>$ side $1$), ordered, and of equal mass because $D\mathbf 1=0$. |
| **X11** | 572 | **RESOLVED** | "on $\Omega$ and for $n\ge n_0$" added; $\Omega$ is defined at l.487. |

---

## 2. The X1 justification paragraph (l.391–404) against W16

**Result: correct.** No claim against its mathematics.

**(a) Thresholds.** W16:704 lists eleven; T1–T11 are those, in the same steps.

| T | W16:704 item | Implied by T? | $\tau$-free? |
|---|---|---|---|
| T1–T3 | $2r+2$; $r^r\le\kappa'n^{r-1/2}\le(n/2)^r$; $(\kappa')^2$ | identical | yes: $(r,\kappa')$ |
| T4, T5 | $n_1$; $n_D(\kappa,r)$ | identical | yes; W16:1340–1347 fixes $n_D$ from $(\kappa,r,C_{\rm sb})$ only |
| T6 | $n_L$ | identical | yes; I re-read the proof (W16:1111–1161, 1374–1392): its conditions involve $(\kappa,r,L,\underline f,\overline f,\overline V)$ only |
| T7 | RHS of `eq:out-Kn` $\le1/x$ | yes: RHS $\le\eta_n$ since $x\le X_n$ and $C_D+B\ge0$; then $\eta_n\le1/X_n\le1/x$ | yes |
| T8 | $J_o\le m$ | yes: $J_o\le(\underline f^\circ)^2M_1x/128-r\le n-2r\le m$ (slack $r$; harmless) | yes |
| T9 | $4C_1'd_n\log(2n)/n\le\frac12$ | identical | yes |
| T10 | $64/(\underline f^2n\rho_n^2)\le1/x$ | yes: $\le1/X_n\le1/x$ | yes |
| T11 | $4C_1'd_n\le n$ | identical; gives $x\le n$, used for $1/(2n)\le1/(2x)$ at W16:698 | yes |

I also checked that W16 Steps 3–7 use no "for large $n$" outside these eleven: $\lambda_A<\ell_n$ (W16:604), $J_o\ge1$ (W16:654), the shell ratio $\le\frac12$ (W16:683) and $C_{\rm sh}$ need no threshold. So "Theorem 1 holds for every $n\ge n_I$ by its proof" (l.404) is right.

**(b) The bound $x\le X_n$ and the rates.** $4\le x\le X_n=4C_1'd_n$ under (12) is W16:593–597. Each rate at l.401 holds:
- T2: $\kappa'n^{r-1/2}\to\infty$ and $(n/2)^r/(\kappa'n^{r-1/2})=\sqrt n/(2^r\kappa')\to\infty$, both monotone;
- T7: $X_n\eta_n\le4C_1'\,n\,\eta_n\to0$ by Lemma 9;
- T8, T9, T11: $d_n\log(2n)=o(n)$;
- T10: $n\rho_n^2=n^{2/(2r+1)}\log n$ and $\frac1{2r}<\frac2{2r+1}$.

**(c) Constants (l.402).** Each citation carries the stated dependence: W16:323 ($c_F$, $c_{\rm op}$), 336 ($C_{\rm sb}$), 356 and 477 ($C_s$, $C_{bv}$), 397 ($C_{\rm int}$), 498 ($C_1$), and the table W16:617–630 ($C_D$, $B$, $C_1'$, $A$, $M_1$).

**(d) Where $\tau$ enters (l.403).** Complete for its purpose: nothing gives a threshold or a constant.
- The text-search sentence is exact. My search returns 37 lines with `\tau`; each is either cited in (i)–(iv) (W16:287, 309, 311, 721, 777, 790, 792, 1175, 1190, 1306) or inside one of the five listed ranges.
- A literal search misses dependence carried by $\zeta_i$, so I also read every occurrence of $\zeta$ (W16:430–439, 656–663, 1175–1207, 1229–1253, 1398–1437). Each use is a variance or quadratic-form bound through $v=\tau(1-\tau)\le\frac14$ (including $\mathrm{Var}(\zeta_1^2)=v(1-4v)\le\frac1{16}$ at W16:1181), the range of length $1$, or Cauchy–Schwarz on $\Omega_\zeta$. None depends on $\tau$.
- $\E\zeta_i=0$ (W16:779) is a further use of $F_{Z_i}(0)=\tau$. It is covered by item (iii) and the range l.761–792, and holds for every $\tau$.

**(e) The six merge-own items (`unification.md` §2).** All correct: 1 (T2), 2 ($X_n\le4C_1'n$), 3 (T1, T3–T6 are lower bounds), 4 (T8 without the floor: $\lfloor a\rfloor-r\le a-r$), 5 (the three-way citation split), 6 (the text-search sentence).

**Notes on the paragraph (no claim, no action needed).**
- Item (ii) writes the interval $[-\tau t,(1-\tau)t]$, which is the case $t>0$; for $t<0$ the endpoints swap (W16:777). The length $|t|$ is right.
- "returns $\tau$ at the lines cited in (i)–(iv)": W16:663, 1072 and 1092 are cited but carry $\tau$ only through $\zeta_i$ and $\ell_i$. The completeness claim is unaffected.
- The sweep's nit (Chebyshev cited under (i) only) does not hold: the Chebyshev steps that use interval lengths are W16:1119–1121 and 1310–1316, reached from the cited l.1092 and l.1306.

---

## 3. Fix-introduced claims

### F5 (sweep F3) — fix-introduced, l.389 against l.403. **Minor.**
- **Claim.** The status line says $\tau$ enters the proof "only through" three things. The paragraph that "writes out" that sentence lists four. Its item (iii), the mean increment $m_i(t)=\int_0^t\{F_{Z_i}(s)-\tau\}\,ds$ with $F_{Z_i}(0)=\tau$, is not among the three, and it is on the path of the proof (W16:309–311, used at W16:1130, 1308, 1439). So "only" at l.389 is false as written. The paragraph is the accurate side.
- **Not part of the claim.** The second factor of item (iv), $\{\tau(1-\tau)\}^{-n}$ (W16:721), belongs to the fixed-penalty posterior, which is off the path to Theorem 1 (W16:222, 569). The status line need not list it.
- **Effect.** None on any statement: item (iii) gives no threshold and no constant.
- **Suggested fix (one sentence of l.389).**

```latex
In the proof, $\tau$ enters only through the variance $\tau(1-\tau)\le\frac14$, through intervals whose length does not depend on $\tau$, through the identity $F_{Z_i}(0)=\tau$ (after which only the differences $F_{Z_i}(s)-F_{Z_i}(0)$ appear, and A and B bound them without $\tau$), and through the factor $\min\{\tau,1-\tau\}$ of the evidence bound, which is used for properness only.
```

### F6 (sweep F4) — fix-introduced, l.467 and l.598 against l.75 and l.589. **Minor.**
- **Claim.** l.467 and l.598 say the $\tau$-free choice "was confirmed by the three R1 council reviews (F2, A1, N5) and by the R1 judge". l.75 says "nothing here has been reviewed" and l.589, the intro of the same list as l.598, says "Nothing in this note has been checked". The two readings cannot both hold. The new lines are true as history; the old blanket lines became stale when the new ones were added.
- **A second point, same lines.** What R1 confirmed is the conclusion read from W16:704. The written justification (l.391–404) is new in R2 and is PRE-REVIEW. l.467 and l.598 do not say so.
- **Effect.** None on any statement. No label is upgraded.
- **Suggested fix, confined to the changed lines.** Append to l.467 and to l.598:

```latex
This records the R1 rulings only: the written justification (the paragraph after Theorem~1 (support condition)) is new in Round~2, and every label of this note stays \PRE\ until sign-off.
```

  The alternative is to update l.75 and l.589 at sign-off, when the PRE-REVIEW status is rewritten anyway. Either is enough.

No other fix-introduced claim.

---

## 4. Outside scope (not a claim)

- The header box (l.73–75) still describes the note as the R1 merge; `unification.md` §5 records this.
- "lower end(s) of the support" at l.300 and l.568: listed by the R1 judge as not ruled.
- l.467 "whose thresholds (W16 l.704) are all free of $\tau$" is short for l.389: as written at W16:704, thresholds 7, 8 and 10 involve $x$, and are $\tau$-free after $x\le X_n$.

---

## 5. Verdict

1. **X1–X11 are all RESOLVED.** The X1 paragraph is correct in full against W16: T1–T11 match W16:704, each is free of $\tau$ and of the truth beyond $\overline V^\circ$, the rates hold, and the six merge-own items are right.
2. **Two minor fix-introduced wording claims, F5 and F6** (the sweep's F3 and F4). Neither touches a statement, a constant or a proof step.
3. **Theorem J is ready for sign-off.** F5 and F6 can be applied verbatim in the close-out; no third round is needed.
