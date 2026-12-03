# PRE-REVIEW — T21 R1 pre-council statement sweep (PLAN_FINAL D8)

**Scope.** `rounds/R1/merged.tex` (working copy at 9352c66) and `rounds/R1/unification.md`, checked against the frozen `git show cf5d81e:theory/T11_Random_Lambda/WRITEUP.tex`. `git diff --stat cf5d81e -- theory/T11_Random_Lambda/WRITEUP.tex` is empty, which confirms the claim in merged.tex l.96. Role: support under OWNER_RULES P4. This sweep checks statements only. It does not check any proof. Where arithmetic is marked "checked", it is hand arithmetic on the displayed formulas, not a review of the proof. No interpreter was run.

**Conventions.** "l.N" is a line of merged.tex. "W:N" is a line of the cf5d81e WRITEUP.tex. Severity: **must-fix** (strengthens a result, or drops a hypothesis that changes its truth), **should-fix** (drops a dependence or a provenance tag that the council needs), **minor** or **nit** (wording only).

---

## Table A — summary versus formal statement

| # | Location (merged.tex unless stated) | Summary text | Formal statement | Finding |
|---|---|---|---|---|
| A-1 | l.276, last paragraph inside the Theorem II environment | "Form (ii) is not uniform over $H$, and cannot be (Section nec, N3)." | N3 = T-11 prop:C(c) (l.384; W:543). It holds at τ = ½ in unit scale, with zero truth, for the class with margins (1,¼,¼), and only for priors with $G_n((0,a_r\log n])>0$ infinitely often. Theorem II holds at every τ. A prior with Λ3S^∞ and no mass below $a_r\log n$ is not touched by N3. | **must-fix.** The conclusion is strengthened inside a theorem: the τ = ½ scope and the prior class of N3 are dropped. Suggested wording: "Form (ii) is not uniform over $H$; at τ = ½, for priors with $G_n((0,a_r\log n])>0$ infinitely often, it cannot be (N3)." l.664 itself says "τ ≠ ½ on the necessity side: nothing is proved." |
| A-2 | l.363 ("What cannot be had"); also prop:neg(b) l.538 and tab:verif row 10, l.560 | "Uniformity over all $H$ together, that is over A/B alone, is impossible for any prior with positive mass near constants: prop:C(c)." prop:neg(b): "fails to be consistent uniformly over the A/B class with margin constants (1,¼,¼)". Row 10: "uniformly over A/B: FALSE". | prop:C(c) (W:543): τ = ½, σ = 1, $\Vs=0$, margins (1,¼,¼); the conclusion is $G_n((0,a_r\log n])=0$ for all large $n$. | **must-fix.** All three places drop τ = ½; l.363 also drops the margin constants. The decision-sheet row l.87 is correct ("A/B, median"). Add "at the median" to each. |
| A-3 | Decision sheet, Necessity, l.73 | "on a bounded law of level $H$, mass above about $e^{-(1-\gamma)Hn}$ on a small window $[c,2c]$, $\gamma=2^{r+2}c$, is fatal." | prop:N(b) (l.411–415): fatal if $-\log g_n\le bn$ along a subsequence with $b<(1-\gamma_c)(\bar H-\epsilon)-C_N(c)$, where $C_N(c)=C(c,r)+\tfrac12-\log2\approx\log(1/c)$. It needs $0<c<2^{-(r+2)}$, $\bar H\ge\tfrac12$, τ = ½, $\sigma_0=1$ and zero truth. "Fatal" means $\E\,\Pi(\Delta_n^2\le\frac14\mid y)\to0$. The law has mean check loss $\bar H$ and lies in \Tc$(\bar H+\epsilon,\,4\bar H^2/(\epsilon^2n))$. | **must-fix.** Dropping the linear term $-C_N(c)\,n$ strengthens the necessity claim: masses between $e^{-(1-\gamma)Hn}$ and $e^{-((1-\gamma)H-C_N)n}$ are not shown to be fatal. The body itself says the result "says something only when $H>C_N(c)/(1-\gamma_c)$, a level of several units" (l.436; $C_N\approx5.5$ at $r=3$, checked). "Level $H$" is also loose. Suggested wording: "mass above $e^{-[(1-\gamma)(\bar H-\epsilon)-C_N(c)]n}$, $C_N(c)\approx\log(1/c)$". |
| A-4 | §H2 Q1, l.574; sheet l.93; unification §2 Q1 | "it gives the headline radius with tail $C/\dn+\pr(n^{-1}\Qs>H)$, hence $C'/\dn$ under (M)". Same for B-row cor:A1L. | cor:A1L(a) (W:459): "For every fixed $H>0$ there are $M$, $C$ and $n_0$, **all depending on $H$**". Its $Q_*=\sum_i\rho_\tau(y_i-\ts_i)$ is in the original coordinates (W:446), with no σ₀. | **must-fix (B-check).** The H-dependence of $M$, $C$ and $n_0$ is dropped. That reads as constants free of $H$, which is exactly the property that separates Theorem II(ii). The summary also uses merged's $\Qs$, defined at l.114 as $\sigma_0^{-1}\sum\rho_\tau$, where cor:A1L's unnormalised $Q_*$ is meant, and with σ learned there is no σ₀. Restore the quantifier and write $\sum_i\rho_\tau(y_i-\ts_i)$. |
| A-5 | §H2 Q1, l.574; sheet l.93 ("cor:A1L covers rows 1–4 under (M)"); unification §2 ("covers the hard-floor items 1–4") | Labelled "\PROVED, \EXI: T-11 cor:A1L … for P4 and the log-uniform law the window computations of Props v3 and v4 hold verbatim with raw constants." | Provenance convention, l.450: a mass computation that T-11 does not display is \NEW. The cor:A1L label (W:469) names P1, P2, P3 and the point mass only. Prop v3's general bound is single-proposer (Fable) (l.481). | **should-fix.** The coverage of items 3–4 under cor:A1L should read "conclusion \EXI\ (cor:A1L), window \NEW (P4 general bound SP Fable)". S13 lists the H2 answers but not this split. |
| A-6 | l.187 ("The fixed-level form carries the noise constant $H$; Λ3S^∞ carries none"); sheet l.63 ("$D_0$ … is explicit"); l.351 | Presents $H$ as the only noise-dependent constant in Λ3S(H). | Def, l.165–171: $D_0=B_1+4C_DC_1'$, with $C_D\ni C_1=\max\{\fu/2,1/L\}$ (noise margins) and $C_1'\ni C_{bv}\Vb^2$ (class radius). Eq. (L3S) and Lemma forms(b) contain $D_0\dn$. | **should-fix.** In the residual form (and in form (b)) the condition also depends on $(L,\fu,\Vb)$, through $D_0$. This drops out only in form (c) and under Λ3S^∞, because $D_0\dn=o(n)$. The D4 reading of the fixed-level form should say this. Note also that the claim "Λ3S^∞ carries none" is correct. |
| A-7 | Sheet flag, l.91 | "$H$ is the average check loss in units of σ₀" | Def T, l.194: "$H$ … bounds the average check loss"; l.351: "it must exceed the average check loss". | minor. The summary turns a bound into an equality. Suggested wording: "$H$ is a level above the average check loss…". |
| A-8 | Sheet row 3, l.81 | "\PROVED; \EXI conclusion (cor:A1(a)), \NEW window" | prop:v3 label, l.481: "the general bound is single-proposer (Fable)"; tab:verif l.553; S5. | minor. The single-proposer tag is dropped on the sheet. |
| A-9 | Sheet negative row, l.86 | "half-Cauchy mass line \NEW" | prop:neg label, l.543: "\NEW, single-proposer (Fable)"; S9; unification §3 says that this tag was added. | minor. The single-proposer tag is dropped on the sheet. |
| A-10 | §flag (i), last bullet, l.358 | "inconsistent on a fixed bounded law in A/B whose average check loss is any $\bar H>(b+C_N(c))/(1-\gamma_c)$" | prop:N(b): τ = ½, σ₀ = 1, zero truth, margins (1,¼,¼), $c<2^{-(r+2)}$, $\bar H\ge\tfrac12$. | minor. The threshold is right, but τ = ½ and the other hypotheses are dropped. The symbol $b$ is also reused: the bullet list defines $b=\liminf(-\log p_n)/n$ (total sub-floor mass), and here $b$ is the exponent of the window $[c,2c]$. |
| A-11 | Sheet Necessity, l.73 | "uniformly over A/B any mass below $a_r\log n$ is fatal" | prop:C(c): the class has τ = ½, $\Vs=0$ and margins (1,¼,¼); "fatal" means that uniform consistency at radius ¼ fails. | nit. τ is covered by the sheet's "(median only)", but the margin constants are not stated. |
| A-12 | Remark rem:sharp, l.255 | "Prop N(a) … shows … a window $[c,2c]$ does collect evidence of order $e^{(1-2^{r+2}c)\Qs-Cn}$ times its prior mass"; "by T-11 lem:under the excess evidence just above the floor **is** $e^{CK(\lambda)}$" | prop:N(a) is an upper bound on $\Pi(\Delta_n^2\le\frac14\mid y)$, which gives a one-sided (lower) bound through eq:evcomp. lem:under (W:1691–1714) bounds from above, in expectation on $\Omega_u$, only the localized numerator $\Nl(K_n)$, for $\lambda\ge\elln$. | nit. Both are paraphrases in a remark that carries no label. Suggested wording: "at least of order" and "is at most $e^{CK(\lambda)}$ on $K_n$". |
| A-13 | §flag, l.349 "(quoted)"; Status, l.96 "word for word" | D4 quote | PLAN_FINAL D4 (hq/T21_menu/PLAN_FINAL.md l.33) contains "This mirrors Large Prior's dimension-dependent deterministic scale." | nit. One sentence is omitted, so the quote is not verbatim. Omitting the parenthetical revision note is acceptable. The content used is unchanged. |
| A-14 | Sheet scope, l.55 | "Noise: Assumptions A and B only" | Theorem II's uniform form and rows 5–7 ("A/B ∩ \Tc") use \Tc. | nit. The \Tc row on l.65 says "used only with Λ3S", so the sheet is readable. Suggested wording: "A and B only for Theorem I; Theorem II adds \Tc for uniformity". |
| A-15 | tab:verif row 8, l.558 | "S$(H)$ for $H<c_a\psi(x)$" | The Gamma's mean and $x$ are not defined in the row ($x$ is defined at l.510 relative to item 5's mean $2\elln$). §flag (i) uses $b=\liminf(-\log p_n)/n$. | nit. State the mean (and $x$) in the row. Then the row is a correct sufficient form by the Chernoff bound and Lemma forms(c). |

**Locations checked that match their formal statements** (no finding beyond those above):
- **Decision sheet.**
  - Rows Λ0, Λ1, Λ3H, Λ3S$^\infty$ and \Tc (l.60–65) match Def Λ (l.156–172), Lemma forms(c),(e) and Def T / Lemma T(a),(c).
  - Theorem I (l.69) matches thm:I.
  - Theorem II (l.71) matches thm:II (a), (b), (i) and (ii). "Two of seven steps" matches C4 and C5 (l.278, l.625–626).
  - Rows 1, 2, 4, 5, 6 and 7 (l.79–85) match Props v1, v2, v4, v5, v6 and v7. The $p_n$ values are checked: $\psi(\frac12)=0.19315>0.193$; ramp-Pareto $\alpha2^{-a_n}/(a_n+\alpha)\le2^{-a_n}$; Laplace $\le e^{-\elln}$.
  - Row l.87 matches prop:neg(b) and N3.
  - The flag paragraph (apart from A-7) matches §flag.
  - The Q5 and Q3 parts of l.93 match §H2.
- **Status (l.96).** Matches, apart from A-13. The empty git diff is verified.
- **Section intros.**
  - Setting (l.102–120) matches T-11 sec:setting, eq:mix and sec:sigma.
  - The ledger intro (l.124) matches.
  - Reading 1–4 (l.143–146) match; Reading 3 is checked against the proof of cor:A1 (W:1773).
  - The intro to the assumption set (l.152) matches.
  - The paragraph "Which draft form" (l.187) matches Lemma forms(b),(c),(e), apart from A-6.
  - The paragraph on \Tc (l.197) matches Lemma T(a).
- **Label paragraphs.**
  - Lemma T label (l.215): the constant pairs are checked against prop:moment(a) with Lemma T(a): $(2+H_0)/\sigma_0$ and $2H_0/\dn$.
  - Theorem I label (l.226).
  - Floor tuning-free paragraph (l.228).
  - lem:ev label (l.252).
  - Theorem II label (l.278).
  - rem:not, rem:tight and rem:oracle; the last two are flagged as not round-1 claims.
  - cor:N label (l.402): $b$ in terms of $H'$ and the factor $2\cdot4^{\ell_c}$ are checked.
  - prop:N label (l.427).
  - Labels of v1–v7.
  - prop:neg label (l.543), apart from A-9.
- **§flag.**
  - (i), bullets 1–3 match Lemma forms(c),(d) and Lemma T(c), including $U<b\sigma_0/(1-\at)$.
  - (ii) (l.361) matches thm:II(ii).
  - The onset table (l.365–374) is checked: 1.08/1.53/1.97, 3.9/5.5/7.1, 0.1/3.2/100.
- **Other sections.**
  - The Necessity intro and N1–N4 (l.378–386, 441–444) match prop:C and prop:B.
  - "Sufficient and necessary" (l.429–438) matches prop:N(b) and Lemma forms(c). $C_N(2^{-(r+5)})=\log\frac98+(r+4)\log2+\frac12\approx5.47$ at $r=3$ (checked).
  - The D4 tests (l.448) match PLAN D4 and "Natural".
  - Provenance (l.450).
  - "The analysis level is free" (l.510): $\psi(0.1)=1.4026$.
  - tab:verif rows 1–7 and 9, with the note on l.564.
  - §H2 Q5, Q3 (onset $n\ge(\beta/\kappa)^{2/(2r-1)}$: 39.8 and 631 at $k=2$, checked) and G-L.
  - §conf items 1–6.
  - The check-list tables l.622–651 match divergence_sol.md l.47–55 and the body tags.
  - §open l.659–666.
- **unification.md.**
  - §1 rows 1–6.
  - §2: Q5, Q3 and G-L; Q1 apart from A-4 and A-5.
  - §3 both lists. The Astra bounded-error constant "$H=b$" is the same as merged's "$H=U/\sigma_0$", with $b=U/\sigma_0$ (proposal_astra.tex l.56).
  - §4 tables. "Remarks 8, 9" and "Lemma 2/4" match merged's shared counter.

---

## Table B — the cf5d81e check of T-11 labels

"Faithful" means the label exists at cf5d81e and the merged text does not strengthen it. It also means the hypotheses match, and any paraphrase is accurate.

| T-11 label | cf5d81e line | merged.tex location | Faithful? | Note |
|---|---|---|---|---|
| sec:setting | W:205 | l.100–120 | yes | Data, A/B, working model, flat polynomial measure and properness: as frozen. |
| sec:Lambda | W:266 | l.108 | yes | The unit-scale convention matches W:293. |
| eq:mix | W:229 | l.116–120, ledger l.132 | yes | Frozen at σ = 1; merged works in unit-scale coordinates, which is equivalent. "Proper for every probability law" is at W:232. |
| sec:sigma | W:1406 | l.108, l.570 | yes (nit) | Margins $(L/\sigma_0,\sigma_0\fl,\sigma_0\fu)$, radius $\Vb/\sigma_0$, the factor $\max\{\sigma_0,\sigma_0^2\}$, $\kappa_u=\sigma_0\kappa$ and the K-rate $\sigma_0^{1/r}$: all at W:1408. $b_{0,u}=b_0/\sigma_0$ is in the proof of prop:P12(c) (W:1795). $\beta_u=\sigma_0\beta$ is not displayed in T-11; it follows from the reduction (correct). |
| thm:A | W:320 | ledger title l.122; Theorem I label l.226 | yes | The constants "only on $(k,L,\fl,\fu,q,A,C_G)$", with $n_0$ also depending on $\kappa,\Vb,\Upsilon$ and the onset, are quoted correctly (Case 2, W:1742–1769). |
| cor:A1(a) | W:335 (block W:332–342) | Theorem I l.219–226; sheet l.69; rows 2–4 | yes | Hypotheses A/B, L1, L3, $\Vs\le\Vb$, the window $e^{-B_1n^{1/(2r)}}$ with $\kappa'\ge\kappa$, $B_1\ge0$, and the conclusion all match. The additions (uniformity over A/B, the constant list) are disclosed in the label and traced to thm:A and to the proof at W:1773 ($B=B_1\kappa'^{1/r}$, $A=\max\{r,2,c_{op}^{1/r},q\}$). |
| cor:A1(b) | W:340 | not cited | — | — |
| cor:A1L | W:456 (preamble W:454) | §H2 Q1 l.574, Q5 l.581, G-L l.594; sheet l.93; unification §2 | **partly** | Original coordinates, IG σ independent of λ, L1 and L3 with any fixed κ on raw λ, the floor-order window, every τ: all faithful. **Dropped: in part (a), "$M$, $C$, $n_0$ all depending on $H$" (W:459). The notation $\Qs$ ≠ T-11's $Q_*$.** This is A-4. The extension to P4 and the log-uniform law is not in T-11's label (W:469); see A-5. |
| cor:A2P4 | W:704 | prop:v3 label l.481 | yes | "Treats the faster rows; its proof computes the mass of other windows" ($[\lambda^*/2,\lambda^*]$ at the cor:A2 targets, W:1813). The noise-dependent threshold $b_K\ge2b_*(k,\fl)$ is case (i). |
| prop:P12(a)(b)(c) | W:344 (a W:351, b W:352, c W:353) | prop:v1 l.452–457; sheet row 1 | yes | $c_1=(b_0\kappa)^{a_0}\{(\kappa'/\kappa)^{a_0}-1\}e^{-b_0\kappa'}/\Gamma(a_0+1)$ and $B_1=1$ are verbatim. The unit-scale restatement with $(b_0,\kappa)$ rescaled is the proof of (c) (W:1795). The exact default $1-e^{-3\kappa n^{-1/2}}$ is new and correct (memoryless). |
| prop:tlg(b) | W:648 (statement W:636) | prop:v2 l.459–469; sheet row 2; §H2 Q3 l.588–591 | yes | The joint-floored density, the marginal bound $\alpha2^{-(a+\alpha)}\elln^\alpha\lambda^{-\alpha-1}$ once $\elln\ge\beta$, and the window bound $2^{-(a+\alpha)}\{1-(\kappa/\kappa')^\alpha\}$ are verbatim. "Any fixed $a,\alpha,\beta>0$" and "proposed default (1,1,1000)" are at W:637–638. The exact general-β mass $(q-1)\elln/(\beta+q\elln)$ is new at the merge, and it is consistent with W:640. |
| prop:moment(a) | W:476 | Lemma T label l.215 | yes | $H=2+H_0$, $C_H=2H_0$; mapped through Lemma T(a) correctly. |
| prop:moment(c) | W:478 | Lemma T(d) l.206, l.213 | yes | UI with $\sup\E X_i\le H_0$ gives $\pr(n^{-1}Q_*>H_0+1)\to0$; conversion $H=(H_0+1)/\sigma_0$. (T-11 also has an averaged form; it is not needed.) |
| (M) | W:448 | Def T remark l.197; Lemma T(a) l.200; sheet l.65 | yes | — |
| prop:B | W:527 | N4 l.441–442; prop:v5(e) l.506 | yes | Constants depend on $(k,L,\fl,\fu,\Vb,\kappa,\kappa')$; prior on $[\kappa n^{r-1/2},\infty)$; upper tail $\le\min\{\frac12,e^{-C_Bn^{1/(2r)}}\}$; conclusion; "every fixed σ₀ by sec:sigma" (W:534); all τ (paper's Theorem 1). |
| prop:C(a) | W:539 | N1 l.380; prop:neg l.537 | yes | $B_U=8(r+2)$, $\lambda_1=2^{-r}/B_U$, margins, conclusion. |
| prop:C(b) | W:541 | N2 l.382; prop:neg | yes | $\ell_c$, $C(c,r)$, $T_0$, the three-component law, margins (1,¼,¼). |
| prop:C(c) | W:543 | N3 l.384; cor:N; l.363; sheet l.73, l.87 | yes at N3 | N3 is verbatim. The summaries elsewhere drop τ = ½: A-1, A-2, A-11. The $T_n$ formula used at l.363 and in the proof of cor:N matches W:543. Laws bounded by $T_n+1$, and the per-$n$ subsequence argument, match W:2238–2250. |
| prop:C label | W:546 | N3 label l.386; prop:neg label l.543 | yes | The three refuted claims, "a fixed law on $[c,\infty)$ with positive mass on $[c,2c]$ meets it", and "nothing for τ ≠ ½". |
| prop:D | W:548 | l.439 | yes | Learned σ, no floor; "not used" is correct. |
| prop:L2nn | W:559 | l.439 | yes | Exact-ALD setting ("other noise hypotheses"); not used. |
| lem:den | W:1589 | ledger l.133; Step 3 l.307–311; C4 | yes | It assumes (L1) only. $W'=W\cap[\elln,\infty)$, $n_D(\kappa,r)$, $\pr(\Omega_E^c)\le5/(4x)$, $C_D=\frac54C_1+\frac32+C_{sb}(1+q)$, and "Under (L3), $G_n(W')=G_n(W)$" are verbatim. The trace (l.311) matches the proof (W:1603–1609): λ ≥ ℓ_n is used for (F5) via $n^{r-2}\le\lambda\varepsilon/4$, and then lem:jc. |
| lem:jc | W:1550 | ledger l.133; Step 3 trace l.311 | yes | Jensen under $Z_0^{-1}\ind_{W'}\ind_{\mathcal G}G_n\nul$ (W:1558) is as described. |
| lem:local(b) | W:1619 (lemma W:1616) | ledger l.134 | yes | "For every λ ≥ ℓ_n", with $K_n$ built from $T_n=4n^r/\elln$ (W:1614). "Order $e^{-cn\rho_n^2}$" is a fair paraphrase of $r!V_r\{(2\sqrt n\rho_n/\alpha_n)^re^{-\alpha_n/2}+(\sqrt n\rho_n)^re^{-n/4}\}$. |
| lem:shell(b) | W:1638 (lemma W:1634) | ledger l.135 | yes (nit) | The displayed bound $V_r(2ax)^{r/2}e^{-(\fl/8)ax+2x}$ "uniformly in λ ≥ λ_A" is not the lemma's statement. It is the lemma specialised in the proof of thm:A, "Second term" (W:1757–1761; $J=J_o$, $y_0=\xi=x$). Faithful as a description of the step. Cite "lem:shell(b) as used in the proof of thm:A". |
| lem:under(ii) | W:1695 (lemma W:1691) | ledger l.136; rem:sharp l.255 | yes (nit) | The bound $6C_Gr!V_r(2M_2)^{r/2}e^{-(b/2)Ax}$, the use of (L4a) only through the tail and $b\ge b_*$ (W:1686), and $\Lambda_u=[\elln,\lambda_A)$ all match. The lemma also assumes (L1) and (L3) (W:1692); the ledger lists only (L4a), which is harmless because $\Lambda_u\subset[\elln,\infty)$. For the rem:sharp paraphrase, see A-12. |
| lem:lr(c) | W:1658 (lemma W:1653) | ledger l.137 | yes | For every λ > 0; constant $(2\pi/c_H)^{r/2}$; it needs $\fl>\tau(1-\tau)$ (a noise condition), as stated. |
| lem:bias(b) | W:1540 | Step 3 l.303–306 (eq:x); Theorem II label l.278 | yes (nit) | $n\ge2r+2$ and $r^r\le\lambda\le(n/2)^r$ are verbatim. The upper bound $ne_o^2\le C_1'\dn$ comes from (b). The lower bound $\kappa'^{-1/r}\dn\le ne_o^2$ comes from the definition of $e_o^2$, not from (b). The two appear together in the proof of cor:A1 (W:1773). The name $C_1'$ is from W:1844. |
| lem:grow(a),(b),(e) | W:966, W:967, W:974 (lemma W:963) | prop:v5 proof l.506, label l.508; sheet row 5 | yes | (b) with $c=2\kappa$ at $x=\frac12,2$; (a) gives $1-4/a_n$; (e): "κ′ > max(κ, c)", $2e^{-\chi a_n}$, and the prop:B tail when $a_n/n^{1/(2r)}\to\infty$. All match. |
| eq:evcomp | W:2219 | prop:N(a) proof l.419–423; S2 | yes | The display is verbatim. $U=\{n^{-1}\|\theta\|_1\le1\}$ = merged's $\{\|\theta\|_1\le n\}$. The quantifiers (every $y$, every $\tilde\theta$, $0<\lambda_a\le\lambda_b$, $g>0$) match. |
| thm:AL | W:673 | §H2 Q1 l.575; G-L l.594 | yes | It assumes L3 (W:674). "Step 1 … convexity in 1/σ" matches proof Step 1 (W:2467–2471); the skeleton numbers it (iii). The constants $s_\pm$ are irrelevant here. |
| lem:scaleloc | W:2422 | G-L l.594 | yes | Its small-scale "large penalty term" step uses λ ≥ ℓ_n (W:2441). |
| tab:sampler | W:1362 | v1–v3 labels | yes | Draws for P2, P3 and P4 match, as does the floor on the joint P3 density (remark (ii), W:1379). |
| E2, E3, F5 | W:1574, W:1575, W:253 | prop:N proof; lem:ev label; Step 3 trace | yes | — |

**Notation collisions (nit, for the council).** merged's $D_0=B_1+4C_DC_1'$ (l.165) is not T-11's $D_0$ of thm:AL / lem:cden (W:690, W:2452). merged's $C_I$, the Theorem I tail constant, is not T-11's $C_I$, the interpolation constant (F7, W:255). Neither is a fidelity error, but a reader cross-reading T-11 could conflate them.

**Labels requested and present at cf5d81e:** all of them. No label is missing. No merged restatement strengthens a T-11 statement, except the dropped H-dependence in cor:A1L(a) (A-4).

---

## Fix before the council (the head decides: send to the merger, or forward as known items)

**Must-fix**
1. **A-1** — Theorem II, l.276: "cannot be (N3)" needs "at τ = ½, for priors with $G_n((0,a_r\log n])>0$ infinitely often".
2. **A-2** — l.363, prop:neg(b) l.538, tab:verif row 10 l.560: add τ = ½ (and the margins (1,¼,¼) at l.363).
3. **A-3** — Decision sheet necessity, l.73: restore $-C_N(c)$ in the exponent (and $c<2^{-(r+2)}$, "fatal" = consistency fails). As written it strengthens prop:N(b).
4. **A-4** (= B cor:A1L) — §H2 Q1 l.574, sheet l.93 and unification §2: restore "$M$, $C$, $n_0$ depend on $H$" from cor:A1L(a). Replace $\Qs$ by T-11's unnormalised $\sum_i\rho_\tau(y_i-\ts_i)$.

**Should-fix (or forward as known items)**
5. **A-5** — cor:A1L coverage of items 3–4 should read "conclusion \EXI, window \NEW (P4 general bound SP Fable)".
6. **A-6** — Λ3S(H) in residual form depends on $(L,\fu,\Vb)$ through $D_0$; the summaries at l.187, l.63 and l.351 name only $H$.

The minor items and nits (A-7 to A-15, and the B nits) can go to the merger as a batch or be ignored.

**Counts:** Table A: 15 findings (3 must-fix, 3 should-fix, 9 minor or nit). Table B: 6 findings (1 partly faithful, which is the same defect as A-4 and is counted in the must-fix list once; 4 nit rows on sec:sigma, lem:shell(b), lem:under(ii) and lem:bias(b); 1 notation-collision nit). All other labels are faithful.
