# T32 R2 fix (Fable): change log

PRE-REVIEW. Blind: `rounds/R2/fix_astra.*` was not opened.

- **Start:** a byte copy of `rounds/R1/merged.tex` (587 lines, the object the judge ruled on).
- **Result:** `rounds/R2/fix_fable.tex` (621 lines) and `fix_fable.pdf` (18 pp; pdflatex run three times, no warnings).
- **Rulings applied:** X1–X11 of `rounds/R1/rulings.md`. Every replacement text is the judge's, pasted verbatim.
- **One addition beyond the judge's verbatim text:** the "fix-introduced" justification paragraph for X1, which `FIX_TASK.md` item 1 orders (new l.391–422). See §2.
- **Nothing else changed.** `diff R1/merged.tex R2/fix_fable.tex` gives 22 hunks, at R1 lines 92, 143, 363, 389, 407, 413, 443, 448, 449 (one line added after it), 451, 508, 510, 512, 515, 520, 531, 537, 539, 543, 552, 556, 582. Each is listed below. Every equation, lemma, remark and check-list number is the same as in the R1 build (42 labels compared from the two `.aux` files).

"R1 line" is the line of `rounds/R1/merged.tex` that the ruling names. "R2 line" is the line of `fix_fable.tex`.

## 1. One row per X-item

| X | Ruling | R1 line → R2 line | What changed |
|---|---|---|---|
| **X1(a)** | non-trivial | 443 → 476 | Theorem J, lead-in of the onset list: "$n_0$ is determined by (16), and so depends on exactly the following" → "With $n_{I,j}$ chosen as in item (iv), $n_0$ is determined by (16) and depends only on the following". |
| **X1(b)** | non-trivial | 448 → 481; new line 483 | Item (iv) replaced: $n_{I,j}$ is chosen as in the proof of Theorem 1 (support condition) (W16 Step 7, l.704), depends only on the unit-scale constants, $\kappa$, $\kappa_j'$, $B_{1j}$ and $n_{1j}$, and not on $\tau_j$. One sentence added after the list and before the end of the theorem: "Hence the levels enter $n_0$ only through their smallest spacing $\min_{j<J}(\tau_{j+1}-\tau_j)$, and not otherwise." |
| **X1(c)** | non-trivial | 451 → 485 | Status line of Theorem J, last sentence replaced: the choice of $n_{I,j}$ free of $\tau_j$ is NEW, read from the proof of the EXISTING Theorem 1; confirmed by F2, A1, N5 and the R1 judge; the statement of Theorem 1 is unchanged. |
| **X1(d)** | non-trivial | 389 → 389 | Status line of Theorem 1, last sentence replaced by the judge's six sentences ("Neither is a statement about $n_I$ itself. The proof settles it. … the statement above is not changed."). The statement of Theorem 1 (R1 l.383–387) is untouched. |
| **X1, justification** | ordered by `FIX_TASK.md` item 1 | after 389 → new 391–422 | New unnumbered paragraph "Justification of the choice of $n_I$ free of $\tau$ (NEW, PRE-REVIEW; fix-introduced, X1)". Contents in §2. It is a `\paragraph`, so no counter moves. |
| **X1(e)** | non-trivial | 92 → 92 | Summary, last sentence replaced: $n_0$ depends only on the constants, the window onsets and the smallest spacing; the levels enter through the spacing only. |
| **X1(f)** | non-trivial | 520 → 554 | Table row $n_{I,j}$, Value cell: "chosen as at W16 l.704; it may also depend on $n_{1j}$, and it is free of $\tau_j$". |
| **X1(f)** | non-trivial | 531 → 565 | "none of them is stated with a dependence on $\tau$" → "none of them depends on $\tau$ (see the status line of Theorem 1 (support condition))". |
| **X1(f)** | non-trivial | 582 → 616 | Check-list item 7: everything after the bold title replaced by the judge's text (confirmed by F2, A1, N5 and the judge; item (iv) now says so). |
| **X2** | trivial | 363 → 363 | Proof of Lemma 9, denominator step: "By the support condition $W'=W$, and by $\Lambda1$ and" → "Since $\lambda^*/q=\ell_n$, $W=[\ell_n,\kappa'n^{r-1/2}]\subset[\ell_n,\infty)$, so $W'=W$ as sets; the support condition is not used here. By $\Lambda1$ and". The display and the bound are unchanged. |
| **X3** | trivial | 407 → 440 | Lemma 11 statement: "$\overline f<\infty$" → "$0<\overline f<\infty$". |
| **X3** | trivial | 413 → 446 | Lemma 11 status: the clause "the statement writes $\overline f<\infty$ for $0<\overline f<\infty$, " deleted; "and" placed before "the proof omits", as ruled. |
| **X4** | trivial | 510 → 544 | Table row "$q_j$" → "$q$ at level $j$", with the note that $q_j(\theta;y)$ is the density (5). |
| **X4** | trivial | 512 → 546 | Table row $C_{D,j}$: "$C_{\rm sb}(1+q_j)$" → "$C_{\rm sb}(1+\kappa_j'/\kappa)$". |
| **X4** | trivial | 552 → 586 | Remark 12: "$q_j$" removed from the list of level-specific quantities; "the ratio $\kappa_j'/\kappa$ becomes $\kappa_j'/\kappa_j$" added. |
| **X5** | trivial | 508 → 542; 515 → 549 | Table rows "$\rho_n^2$, $T_n$" and "$\alpha_{n,j}$", Source cell: "(10)" → "display after (10)". The display is not numbered. |
| **X6** | trivial | 531 → 565 | "$C_0$ is the sum of the five $O(1/x)$ terms of Step 7 and is not written in closed form there" → "$C_0/(ne_o^2)$ bounds the sum of the five $O(1/x)$ terms of Step 7 (recall $x=4ne_o^2$), and $C_0$ is not written in closed form there". Same source line as X1(f). |
| **X7** | trivial | 537 → 571 | Illustration: "Only the window term of $C$ and the sequence $s_n$ become common, and $s_n$ is common already." replaced by the judge's two sentences. |
| **X8** | trivial | 539 → 573 | Heading "The onset is large." → "The onset can be large." |
| **X8** | trivial | 543 → 577 | First sentence of the paragraph replaced by the judge's three sentences. The rest of the paragraph is unchanged. |
| **X9** | trivial | 143 → 143 | Prior conditions: the sentence on the raw penalty replaced; it now states the bound $\lambda_{{\rm raw},j}\ge\kappa n^{r-1/2}/\sigma_{0j}$ a.s., and that the support of $G_{n,j}$ may start above $\ell_n$. |
| **X10** | trivial | 556 → 590 | Remark 13(iii): "couples the penalties" → "in general couples the penalties". Remark 13(iv): the last sentence replaced by the judge's text (the normalization on $\mathcal C$ does not exist for this prior; translated boxes). The remark stays "not claimed". |
| **X11** | trivial | 556 → 590 | Remark 13(i): "a bound $2\sum_j\eta_{n,j}$ on the" → "a bound $2\sum_j\eta_{n,j}$, on $\Omega$ and for $n\ge n_0$, on the". Same source line as X10. |

## 2. X1: the justification written in full (fix-introduced)

**Where.** New l.391–422, an unnumbered paragraph placed right after the status line of Theorem 1 (support condition). Label: NEW, PRE-REVIEW; fix-introduced, X1. It changes no statement and adds no hypothesis.

**Why it is there.** The judge's X1(d) text gives the argument in three sentences. `FIX_TASK.md` item 1 asks for the justification "in full: the τ-free thresholds at W16 l.704, and where τ enters the single-level proof", labelled "fix-introduced". This paragraph is that text. It is the only wording in the file that is not the judge's. If the merge or the judge prefers the three-sentence form alone, deleting l.391–422 leaves a document that is X1–X11 verbatim.

**What it says.**

(a) *The eleven thresholds of W16 l.704, each with its dependence.*

| # | Threshold (W16 step) | Depends on |
|---|---|---|
| T1 | $n\ge2r+2$ (Step 3) | $r$ |
| T2 | $r^r\le\kappa'n^{r-1/2}\le(n/2)^r$ (Step 3) | $(r,\kappa')$ |
| T3 | $n\ge(\kappa')^2$ (Step 3) | $\kappa'$ |
| T4 | $n\ge n_1$ (Step 4) | given with the prior |
| T5 | $n\ge n_D(\kappa,r)$ (Step 4) | $(\kappa,r)$; W16 l.1347, T-11 l.1603 |
| T6 | $n\ge n_L$ (Step 5) | $(\kappa,r,L^\circ,\underline f^\circ,\overline f^\circ,\overline V^\circ)$; statement says "only" (W16 l.506, T-11 l.1617); proof at W16 l.1111–1122, 1376–1392 |
| T7 | right side of `eq:out-Kn` $\le1/x$ (Step 5) | suffices $\eta_n\le1/(4C_1'd_n)$: $(r,\underline f^\circ,C_D,B,C_1')$ |
| T8 | $J_o\le m$ (Step 6) | suffices $(\underline f^\circ)^2M_1C_1'd_n/32\le n-r$: $(r,\underline f^\circ,M_1,C_1')$ |
| T9 | $4C_1'd_n\log(2n)/n\le\frac12$ (Step 6) | $(r,C_1')$ |
| T10 | $64/\{(\underline f^\circ)^2n\rho_n^2\}\le1/x$ (Step 7) | suffices $256C_1'd_n\le(\underline f^\circ)^2n\rho_n^2$: $(r,\underline f^\circ,C_1')$ |
| T11 | $4C_1'd_n\le n$ (Step 7) | $(r,C_1')$ |

Where a threshold involves $x$ (T7, T8, T10), it is replaced by the sufficient condition from $x\le4C_1'd_n$; W16 writes T9 and T11 that way already. So no threshold depends on the truth beyond $\overline V^\circ$.

(b) *The constants in them.* $C_{\rm sb},C_s,C_{bv},C_{\rm int},c_F,c_{\rm op}$ depend only on $r$ (W16 l.323, 336, 356, 397, 477). $C_1,C_D,B,C_1',A,C_f,M_1$ depend only on $(k,L^\circ,\underline f^\circ,\overline f^\circ,\overline V^\circ,\kappa,\kappa',B_1)$ (W16 Table, l.619–629). No $\tau$.

(c) *Where τ enters the single-level proof, and why it makes no threshold.*
- Variance: $\tau(1-\tau)$ is used only through $\le\frac14$ (W16 l.309; used at l.663, l.1175).
- Interval lengths and Lipschitz constant: $\rho_\tau$ is 1-Lipschitz; $\ell_i(t)\in[-\tau t,(1-\tau)t]$, length $|t|$; $\zeta_i\in[\tau-1,\tau]$, length 1 (W16 l.761–777, 1190, 1306). The contraction, Efron–Stein, Chebyshev and Hoeffding steps use the lengths only (W16 l.1072, 1092, 1190, 1306).
- Mean of the increment: $m_i(t)=\int_0^t\{F_{Z_i}(s)-\tau\}ds$ with $F_{Z_i}(0)=\tau$, so only the difference $F_{Z_i}(s)-F_{Z_i}(0)$ enters, which A and B bound without $\tau$ (W16 l.309–311, 790–792).
- Evidence bound: $\min\{\tau,1-\tau\}$ (W16 l.287, 731–741) and $\{\tau(1-\tau)\}^{-n}$ (l.721) are used only to show a normalizer is finite.
- A text search of the W16 source for $\tau$ returns only l.84–311, 576, 581, 721–741, 761–792, 1175, 1190, 1306, all covered above.

(d) *The sources agree.* T-11 `thm:A` has $\tau$ only in its (L4b) case (T-11 l.325, 1740); `cor:A1`(a) is Case 2 with (L4) vacuous (l.1773). The paper at `4257cdc`: `thm:main` "not on $\tau$" (`theory.tex` l.61); `thm:joint` "and not otherwise on $\tau_1,\dots,\tau_J$" (l.101).

(e) *Conclusion.* Take $n_I$ as the least integer from which T1–T11 hold in the sufficient forms. It depends only on $(k,L^\circ,\underline f^\circ,\overline f^\circ,\overline V^\circ,\kappa,\kappa',B_1,n_1)$, not on $\tau$, and Theorem 1 holds for $n\ge n_I$ by its proof. In (16), $s_n$, $\eta_{n,j}$, $n_{S,j}$ are free of the levels, so only $g_0$ depends on them, through the smallest spacing.

**What I did and did not verify for X1.** I read W16 l.571–705 in full and the lemma proofs at the lines cited, and ran a text search for $\tau$ over the whole W16 source. I did not re-derive the proofs of T-11 `lem:den`, `lem:local` or Theorem 1; they stay EXISTING, used as proved. I read the paper with `git show 4257cdc:`, not from the working tree.

## 3. Things deliberately left alone

- The title line still reads "T32, Round 1: merged proof", and the header box still describes the R1 merge. No X-item orders a change, so both stand.
- `rounds/R1/unification.md` is not edited; the rulings say it stays as the R1 record.
- The loose phrase "lower end of the support" at R1 l.300 and l.552 (noted by the judge as not ruled) is unchanged.
- The four NITPICK rulings (F3 on $B$, A5, A9, N6) required no action and got none.
- No label was upgraded. The only new label is "NEW … fix-introduced, X1" on the justification paragraph, and the NEW marks inside the judge's own X1(c) and X1(d) text.

## 4. Rules followed

No interpreter was run. `paper/` was not edited. Nothing was committed or pushed. Only `rounds/R2/fix_fable.{tex,pdf,md}` were written.
