# T32 Round 2 — Neon council review (FIXES ONLY)

**Reviewer:** Neon (independent, blind to R2 Fable and Astra reviews).
**Object reviewed:** `theory/T32_Joint_Random_Lambda_Proof/rounds/R2/merged.tex` (603 lines, commit `98c63e9`), compared via `git diff --no-index` against `rounds/R1/merged.tex` (23 hunks, matching `rounds/R2/unification.md` §3 exactly), checked against `rounds/R1/rulings.md` (X1–X11), `rounds/R2/sweep.md`, W16 (`writing/W16_Theorem1_Proof/THEOREM1_PROOF.tex` at `f2be79b`), `paper/sections/appendix_theory.tex` at `4257cdc`, and `theory/T21_Natural_Prior/PHASE_A_FINAL.tex` l.235.
**Scope:** Fixes only (owner rule T23). No interpreter was run; nothing was committed or pushed.

---

## 1. X1–X11 compliance table

All 23 hunks of `diff rounds/R1/merged.tex rounds/R2/merged.tex` sit inside the ranges listed in `unification.md` §3, and every ruled replacement in `rounds/R1/rulings.md` §2 appears verbatim with the replaced R1 text removed.

| Item | R2 line(s) | Ruling | Verification summary |
|---|---|---|---|
| **X1** | 92, 389, 390–404, 458, 463, 465, 467, 536, 547, 598 | **RESOLVED** | All six ruled edits X1(a)–(f) are verbatim; "depends on exactly" is replaced by "depends only on"; Theorem J now states that the levels enter $n_0$ only through $\min_{j<J}(\tau_{j+1}-\tau_j)$, with Theorem 1 (support condition) unchanged; the fix-introduced justification paragraph (l.391–404) establishes the $\tau$-free choice of $n_I$ from W16. Three minor fix-introduced wording/bookkeeping issues in the changed lines are filed separately below (N1 for F3, N2 for F4, N3 at l.403). |
| **X2** | 363 | **RESOLVED** | Replaces the erroneous support-condition attribution with the set identity $W=[\ell_n,\kappa'n^{r-1/2}]\subset[\ell_n,\infty)\implies W'=W$, matching W16 l.636. |
| **X3** | 422, 428 | **RESOLVED** | Restores `$0<\fu<\infty$` in Lemma 11 and removes the now-false parenthetical note in its status line; matches `paper/sections/appendix_theory.tex` (`pf:lem:gap`, `4257cdc`) up to the stated notation changes. |
| **X4** | 526, 528, 568 | **RESOLVED** | `$q_j$` is reserved exclusively for the density \eqref{eq:q} (verified across all occurrences of `q_j` in `merged.tex`); the table and Remark 12 write out `$\kappa_j'/\kappa$` and `$\kappa_j'/\kappa_j$`. |
| **X5** | 524, 531 | **RESOLVED** | Source cells for `$\rho_n^2$, $T_n$` and `$\alpha_{n,j}$` now cite `display after \eqref{eq:consts}` (matching l.294–296) without renumbering equations. |
| **X6** | 547 | **RESOLVED** | Correctly states that `$C_0/(ne_o^2)$` bounds the sum of the five $O(1/x)$ terms of W16 Step 7 (with $x=4ne_o^2$, matching W16 l.696–702). |
| **X7** | 553 | **RESOLVED** | Restricts "only" to the displayed terms of $M$ and $C$ and lists the other quantities that become common ($\kappa'/\kappa$, $B_j=B_1(\kappa')^{1/r}$, \eqref{eq:nb}, and $s_n$). |
| **X8** | 555, 559 | **RESOLVED** | Heading softened to "The onset can be large", the universal "met only at sample sizes far above practical ones" claim is replaced by a qualified statement noting the unevaluated dependence on $(C_{\rm int},\max_j\sigma_{0j},g_0)$, and the separate $n_{I,j}$ remark accurately cites T21 l.235 at $\kappa=10^{-4}$. |
| **X9** | 143 | **RESOLVED** | Accurately states the raw-penalty support condition as $\lambda_{{\rm raw},j}\ge\kappa n^{r-1/2}/\sigma_{0j}$ a.s. (a guaranteed lower bound) and notes that the support of $G_{n,j}$ may start above $\ell_n$. |
| **X10** | 572 | **RESOLVED** | Remark 13(iii) adds "in general"; Remark 13(iv) drops the false renormalization factor and proves rigorously that the fixed-penalty product prior gives $\cC$ infinite mass via the disjoint constant-shift translates $2h(1,\dots,1)$ ($h=1,2,\dots$) of the bounded ordered box of Lemma 2(c), using $D(1,\dots,1)=0$. |
| **X11** | 572 | **RESOLVED** | Remark 13(i) qualifies Fable's `cor:tv`(b) bound $2\sum_j\eta_{n,j}$ with "on $\Omega$ and for $n\ge n_0$", matching \eqref{eq:Cc} and Lemma 10. |

---

## 2. Audit of the X1 justification paragraph (l.390–404) against W16

Checked line by line against `writing/W16_Theorem1_Proof/THEOREM1_PROOF.tex` at `f2be79b` (identical to the working copy):

1. **Eleven thresholds T1–T11 vs W16 l.704 (l.392–400): checked-correct.**
   - T1 ($n\ge 2r+2$), T2 ($r^r\le\kappa'n^{r-1/2}\le(n/2)^r$), T3 ($n\ge(\kappa')^2$) match Step 3 (W16 l.592, l.597, l.704; only the order of T2 and T3 differs) and give \eqref{eq:nb}.
   - T4 ($n\ge n_1$) and T5 ($n\ge n_D(\kappa,r)$) match Step 4 (W16 l.636, l.704, l.1347; $n_D\ge\max\{r+2,4/\kappa\}$ uses only $C_{\rm sb}$ and $\kappa$, free of $\tau$).
   - T6 ($n\ge n_L(\kappa,r,\Lo,\flo,\fuo,\Vbo)$) matches Step 5 (W16 l.506, l.704; checking W16 l.1100–1162 and l.1373–1393 confirms $n_L$ uses only $(\kappa,r,\Lo,\flo,\fuo,\Vbo)$, free of $\tau$).
   - T7 ($X_n\eta_n\le 1$), T8 ($(\flo)^2M_1X_n/128\le n-r$), T9 ($X_n\log(2n)/n\le\frac12$), T10 ($64X_n\le(\flo)^2n\rho_n^2$), and T11 ($X_n\le n$) match the remaining five thresholds at W16 l.704 (Steps 5–7), with every bracketed parameter list accurate and free of $\tau$. Reading W16 Steps 1–7 in full (l.571–705) confirms no unlisted threshold exists ($J_o\ge 1$ holds from $x\ge 4$ and $M_1\ge 256(r+1)/\fl^2$; $2^{r/2}e^{-4r}\le\frac12$ holds for all $r\ge 2$).

2. **Use of $4\le x\le X_n=4C_1'\dn$ and eventuality rates (l.391, l.396–401): checked-correct.**
   - Under T1–T3, Lemma 6 (W16 `eq:eo-bounds`, l.593–597) gives $4\le x\le X_n=4C_1'\dn$.
   - Since $C_D>0$ and $B\ge 0$, $e^{(C_D+B)x}\le e^{(C_D+B)X_n}$, so RHS of W16 `eq:out-Kn` $\le\eta_n$; hence T7 gives RHS $\le 1/X_n\le 1/x$.
   - T8 gives $J_o=\lfloor(\flo)^2M_1x/128\rfloor-r\le(\flo)^2M_1x/128-r\le(\flo)^2M_1X_n/128-r\le m-r<m$.
   - T9 and T11 are W16 l.704's own $X_n$-forms and imply $x\log(2n)/n\le\frac12$ and $x\le n$. T10 implies $64/\{(\flo)^2n\rho_n^2\}\le 1/X_n\le 1/x$.
   - Eventuality rates at l.401 all hold for $r\ge 2$: $\kappa'n^{r-1/2}\to\infty$ ($r-1/2\ge 3/2$), $\sqrt n/(2^r\kappa')\to\infty$, $X_n\le 4C_1'n$ with $n\eta_n\to 0$ (Lemma 9 at $p=1$), $\dn\log(2n)=o(n)$ ($1/(2r)\le 1/4<1$), and $\dn=n^{1/(2r)}=o(n^{2/(2r+1)}\log n)=o(n\rho_n^2)$ (since $2r+1<4r$).

3. **Completeness of where $\tau$ enters W16 (l.403): mathematically complete; minor wording slips in N3.**
   - A full search of W16 (`f2be79b`) for `tau` returns exactly 37 lines: l.84, 90, 92, 94, 131, 141, 201 (model/assumptions/statement); l.238, 261, 262, 302 (definitions); l.287 (cited in (iv)); l.309, 311 (cited in (i), (iii)); l.576, 581 (reduction/mixture); l.721 (cited in (iv)); l.728, 731, 737, 741 (`lem:coord`(b) ratio and properness proof); l.761, 766–768, 772–774, 777, 779, 784, 786, 790, 792 (check-loss lemma proof, with 777, 790, 792 cited in (ii)–(iii)); l.1175 (cited in (i); note l.1181 uses $\mathrm{Var}(\zeta_1^2)=v(1-4v)\le 1/16\le 1/4$, which still depends only on $v=\tau(1-\tau)\le 1/4$); l.1190 (cited in (ii)); l.1306 (cited in (ii), where the Chebyshev step of `lem:jc` at l.1310–1316 uses the interval length $|z|$ of $\ell_i(z)$—so `sweep.md` l.96's nit about Chebyshev at l.663 is unnecessary).
   - No occurrence of $\tau$ is missed, and none produces a threshold or constant. Two minor precision slips in l.403 are recorded as N3 below.

4. **The six merge-own wording items (`unification.md` §2):**
   - Item 1 (l.401, T2 limits): **checked-correct.**
   - Item 2 (l.401, `$X_n\le 4C_1'n$` for T7): **checked-correct.**
   - Item 3 (l.401, "T1 and T3–T6 are lower bounds on $n$"): **checked-correct.**
   - Item 4 (l.397, T8 without floor symbols): **checked-correct** ($J_o=\lfloor(\flo)^2M_1x/128\rfloor-r\le(\flo)^2M_1x/128-r\le m-r\le m$).
   - Item 5 (l.402, F1 citation split): **checked-correct** (all W16 lines l.323, 336, 356, 397, 477, 498 and Table l.619–629 verified verbatim).
   - Item 6 (l.403, F2 text-search sentence): mathematically complete (all 37 lines covered); minor wording precision issue folded into **N3**.

---

## 3. Fix-introduced claims

### N1 — Status-line "only through" list is narrower than the justification paragraph (sweep flag F3) — **fix-introduced**

- **Location:** `merged.tex` §3.3, status line of Theorem 1 (support condition), l.389 (changed by X1(d)), against §3.3 X1 justification paragraph, l.403 (fix-introduced).
- **Claim:** l.389 asserts that in the proof of Theorem 1 (support condition), $\tau$ enters *"only through the variance $\tau(1-\tau)\le\frac14$, through intervals whose length does not depend on $\tau$, and through the factor $\min\{\tau,1-\tau\}$ of the evidence bound, which is used for properness only."* This three-item "only" list is incomplete against W16 and directly contradicts l.403 right below it (which states *"This paragraph writes out the remark that ends the status line above"* and then lists **four** ways).
- **Evidence:** In W16, $\tau$ also enters through (a) the mean increment $m_i(t)=\int_0^t\{F_{Z_i}(s)-\tau\}\,ds$ and the remainder second moment $\E R_i(t)^2=\int_0^t 2(t-s)\{F_{Z_i}(s-)-\tau\}\,ds$, where $F_{Z_i}(0)=\tau$ reduces both to the difference $F_{Z_i}(s)-F_{Z_i}(0)$ bounded by A and B without $\tau$ (W16 l.309–311, l.784–792; listed as item (iii) at `merged.tex` l.403), and (b) the fixed-penalty properness factor $\{\tau(1-\tau)\}^{-n}$ (W16 l.721; listed in item (iv) at `merged.tex` l.403). Because l.389 uses the exhaustive qualifier "only through", omitting item (iii) and the second properness factor makes l.389 factually incomplete and inconsistent with l.403.
- **Severity:** minor (summary wording only; the conclusion that $n_I$ can be chosen free of $\tau$ is unaffected).
- **Suggested fix:** Update the sentence at l.389 to list all four ways from l.403: *"In the proof, $\tau$ enters only through the variance $\tau(1-\tau)\le\frac14$, through $1$-Lipschitzness and intervals whose length does not depend on $\tau$, through the difference $F_{Z_i}(s)-\tau=F_{Z_i}(s)-F_{Z_i}(0)$ in $m_i$ and $\E R_i^2$, and through the properness factors $\min\{\tau,1-\tau\}$ and $\{\tau(1-\tau)\}^{-n}$, which are used for properness only."*

### N2 — "Confirmed by the R1 council and judge" contradicts the document's pre-review statements (sweep flag F4) — **fix-introduced**

- **Location:** `merged.tex` §4, status line of Theorem J, l.467 (changed by X1(c)), and §8, check-list item 7, l.598 (changed by X1(f)), against the header box l.75 and check-list intro l.589.
- **Claim:** The new R2 text at l.467 (*"It was confirmed by the three R1 council reviews (F2, A1, N5) and by the R1 judge"*) and l.598 (*"Confirmed in R1 by F2, A1 and N5, each from W16 l.704, and by the judge"*) directly contradicts the standing pre-review declarations at l.75 (*"all are \PRE... nothing here has been reviewed"*) and l.589 (*"Nothing in this note has been checked"*), and sits inside a status line at l.467 that is itself tagged `\PRE`.
- **Evidence:** l.589 says *"Nothing in this note has been checked"*, and nine lines later l.598 declares check-list item 7 *"Confirmed in R1 by F2, A1 and N5 ... and by the judge"*. Even noting that R1 confirmed the underlying mathematical fact from W16 l.704 while the R2 wording (and l.391–404) is pre-review, the two pairs of statements cannot both be literally true in the same file.
- **Severity:** minor (review-status bookkeeping only; no mathematical effect on Theorem J or its proof).
- **Suggested fix:** Either (a) keep the pre-review convention strictly by replacing the "Confirmed..." sentences at l.467 and l.598 with neutral pointers to the R2 justification (*"Introduced in R2 under X1 from W16 l.704; justified in the paragraph following Theorem 1 (support condition), \PRE"*), or (b) in close-out after R2 sign-off, update the header box (l.73–75) and §8 intro (l.589) to reflect the final review status consistently.

### N3 — Minor precision slips in l.403 (interval orientation for $t<0$ and wording of the text-search sentence) — **fix-introduced**

- **Location:** `merged.tex` §3.3, X1 justification paragraph, l.403 (fix-introduced, including merge-own item 6).
- **Claim:** Two minor precision slips appear in l.403:
  1. Item (ii) writes *"the increment $\ell_i(t)$ in $[-\tau t,(1-\tau)t]$, intervals of lengths $1$ and $|t|$"*. For $t<0$, $-\tau t>(1-\tau)t$, so $[-\tau t,(1-\tau)t]$ is empty as an ordered closed interval; the actual interval is $[(1-\tau)t,-\tau t]$ (as W16 l.777 states explicitly).
  2. The text-search sentence writes *"returns $\tau$ at the lines cited in (i)--(iv) and, besides those, only in ... in the properness proof (l.728--741) ..."*. Five lines cited in (i)–(iv) (l.310, l.663, l.791, l.1072, l.1092) contain no literal `\tau` (they use Lemma `lem:check`), and l.728 is the ratio-identity step of `lem:coord`(b) immediately preceding the uniform-properness proof (l.731–741).
- **Evidence:** Direct inspection of W16 (`f2be79b`) l.777 (explicitly distinguishing $t\ge 0$ and $t<0$), l.728–741, and the 37-line search for `tau` in W16. Every single occurrence of $\tau$ in W16 is covered and none gives a threshold.
- **Severity:** minor (notational/citation precision only; no mathematical gap).
- **Suggested fix:** In (ii), write *"and the increment $\ell_i(t)$ in $[-\tau t,(1-\tau)t]$ for $t\ge 0$ (and $[(1-\tau)t,-\tau t]$ for $t<0$)"*; in the text-search sentence, write *"among the lines cited in (i)--(iv)"* and *"in the proof of Lemma `lem:coord`(b) (l.728--741)"*.

---

## 4. Outside scope (not a claim)

- `merged.tex` l.73 (unchanged): the header box still calls the note the merge of the R1 proposals and points to `unification.md` for R1 conflicts while l.66 says "Round 2: merged proof" (already noted in `unification.md` §5).
- `merged.tex` l.300 and l.568 (unchanged text): the loose phrase "lower end(s) of the support" remains, as noted in R1 `rulings.md` ("Not ruled") and `unification.md` §5.

---

## 5. Verdict

**Theorem J is mathematically ready for sign-off.** All eleven R1 rulings (X1–X11) are RESOLVED, and the fix-introduced X1 justification paragraph (l.391–404) is mathematically sound against W16 (`f2be79b`), confirming that $n_I$ can be chosen free of $\tau$ and that the levels enter $n_0$ only through their smallest spacing. The only remaining findings are three minor fix-introduced wording/bookkeeping slips (N1 [F3] at l.389, N2 [F4] at l.467/l.598, and N3 at l.403), which can be corrected in a trivial close-out pass with no further council round.
