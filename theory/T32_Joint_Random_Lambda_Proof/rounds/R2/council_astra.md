# T32 Round 2 · Astra council review

**Theorem J is ready for mathematical sign-off.** All eleven R1 rulings are resolved. Five minor findings concern the wording introduced by the fixes. Line numbers below refer to the R2 merge at `98c63e9`. I compared the 23 changed hunks with the R1 rulings, checked the supplied 17-page PDF, and traced X1 to W16 at `f2be79b`.

## Rulings on X1–X11

| Fix | Ruling | Independent check |
|---|---|---|
| X1 | RESOLVED | Lines 92, 389–404, 458–467, 536, 547 and 598 give a sufficient, level-uniform choice of $n_{I,j}$. At fixed inputs, the only level dependence in (16) is the minimum adjacent spacing in $g_0$. The threshold check follows below. A1–A4 concern the explanation and its review history. |
| X2 | RESOLVED | Line 363 uses $\lambda^*/q=\ell_n$, so intersecting $W$ with $[\ell_n,\infty)$ gives $W$ for every prior. This is W16 line 636. |
| X3 | RESOLVED | Lines 422 and 428 restore $0<\bar f<\infty$ and correct the provenance. The hypothesis matches the paper’s separation lemma at `4257cdc`, appendix line 379, including positivity of the divisor in $g_0$. |
| X4 | RESOLVED | Lines 526, 528 and 568 use $\kappa'_j/\kappa$ in the table and $\kappa'_j/\kappa_j$ in the level-specific extension. The notation $q_j(\theta;y)$ consistently denotes the density at line 161. |
| X5 | RESOLVED | Lines 524 and 531 point to the unnumbered display after (10). Line 295 defines all three quantities, with the level-specific $\underline f^\circ=\sigma_{0j}\underline f$ for $\alpha_{n,j}$. |
| X6 | RESOLVED | Line 547 uses the correct denominator. The five terms at W16 lines 696–700 sum to at most $(5/4+1+C_o+1+C_{\rm sh})/x$. Since $x=4ne_o^2$, one may take $C_0=(13/4+C_o+C_{\rm sh})/4$. |
| X7 | RESOLVED | In the display at line 551, the common window contribution sums to $5J(\kappa')^{1/r}/16$. Line 553 also identifies the common ratio, $B_j$ and conditions (12). The scale-dependent terms retain their level index. |
| X8 | RESOLVED | Lines 555–559 qualify the half-gap onset. Its size depends on the multiplicative constants and $g_0$. T21 line 235 supports the separate statement about the single-level onset at $\kappa=10^{-4}$. |
| X9 | RESOLVED | Line 143 divides the almost-sure lower bound by the positive $\sigma_{0j}$. A point mass at $\kappa'_j n^{r-1/2}$ with $\kappa'_j>\kappa$ illustrates why the actual support can start higher. |
| X10 | RESOLVED | In line 572(iii) the tilt couples penalties in general. In (iv) the box at line 222 has finite positive prior mass for each fixed positive penalty vector. Its disjoint simultaneous translates stay ordered and have equal mass because $D\mathbf 1=0$. Their union has infinite mass. A5 concerns the added assertion about a different prior. |
| X11 | RESOLVED | Line 572(i) supplies both qualifications. On $\Omega$ for $n\ge n_0$, a union bound using (18) bounds the product mass of the union of sup-norm tails by $\sum_j\eta_{n,j}$. Equation (20) gives product mass at least $1/2$ to the order cone. Conditioning gives the claimed factor two. |

## Independent check of the X1 justification

W16 lines 590–597 give $(\kappa')^{-1/r}d_n\le ne_o^2\le C'_1d_n$. Under T1–T3, $n\ge(\kappa')^2$ makes the lower bound at least one. Thus $4\le x=4ne_o^2\le X_n=4C'_1d_n$ uniformly over the allowed truths.

| Item | W16 line 704 and the corresponding R2 condition | Result |
|---|---|---|
| T1 | Step 3 requires $n\ge 2r+2$. | checked-correct |
| T2 | Step 3 requires $r^r\le\kappa'n^{r-1/2}\le(n/2)^r$. For fixed $\kappa'>0$, the middle term diverges and the ratio of the upper bound to it is $\sqrt n/(2^r\kappa')\to\infty$. | checked-correct |
| T3 | Step 3 requires $n\ge(\kappa')^2$. The order of T2 and T3 in the list has no effect. | checked-correct |
| T4 | Step 4 requires $n\ge n_1$, the supplied window onset. | checked-correct |
| T5 | Step 4 requires $n\ge n_D(\kappa,r)$. W16 line 1347 constructs this threshold. | checked-correct |
| T6 | Step 5 requires $n\ge n_L(\kappa,r,L^\circ,\underline f^\circ,\bar f^\circ,\bar V^\circ)$. W16 line 506 gives precisely these inputs. T-11 at `cf5d81e`, lines 1603 and 1617, supports T5 and T6. | checked-correct |
| T7 | In W16 lines 645–649 the sole $x$ on the right is in $e^{(C_D+B)x}$ with $C_D+B>0$. Substituting $X_n$ gives $\eta_n$ at R2 line 304. Then $X_n\eta_n\le1$ gives $\eta_n\le1/X_n\le1/x$. Line 349 gives $n\eta_n\to0$ and $X_n\le4C'_1 n$. | checked-correct |
| T8 | Put $a=(\underline f^\circ)^2M_1/128$. W16 line 654 defines $J_o=\lfloor ax\rfloor-r$. Under $aX_n\le m=n-r$, $J_o\le ax-r\le aX_n-r\le m$. The stronger sufficient condition holds eventually since $X_n=o(n)$. | checked-correct |
| T9 | Step 6 requires $X_n\log(2n)/n\le1/2$. The left side tends to zero since $d_n=n^{1/(2r)}$ and $r\ge2$. | checked-correct |
| T10 | $64X_n\le(\underline f^\circ)^2n\rho_n^2$ implies $64/((\underline f^\circ)^2n\rho_n^2)\le1/X_n\le1/x$. Here $n\rho_n^2=n^{2/(2r+1)}\log n$ and $1/(2r)<2/(2r+1)$. | checked-correct |
| T11 | Step 7 requires $X_n\le n$, which holds eventually since $X_n=o(n)$ and implies $x\le n$. | checked-correct |

Each row is free of $\tau$ at the specified inputs, including the supplied $n_1$. Taking the least integer after which all eleven hold proves line 404. W16’s Case 2 uses no (L4b) branch (T-11 line 1773). The fixed-penalty paper’s single-level and joint dependence clauses at `4257cdc`, theory lines 61 and 101, agree with this reading.

| Merge wording in §2 of the unification record | Independent check |
|---|---|
| 1. T2 eventuality | checked-correct by the ratio in T2. |
| 2. $X_n\le4C'_1n$ | checked-correct since $d_n\le n$ for $n\ge1$. |
| 3. T1 and T3–T6 are lower bounds on $n$ | checked-correct. Each right side is fixed once its inputs are fixed. |
| 4. T8 omits the floor in the upper bound | checked-correct because $\lfloor ax\rfloor\le ax$. The bound is sufficient for W16’s integer-valued $J_o$. |
| 5. Split citations for the constants | checked-correct. W16 lines 323, 336, 356, 397 and 477 give the five $r$-only constants, line 498 gives $C_1$, and lines 621–627 give the inputs for $C_D,B,C'_1,A,M_1$. |
| 6. Revised inventory of literal $\tau$ occurrences | checked-correct for coverage. All 37 source lines containing the literal command fall within the cited lines or ranges. Some citations point to downstream uses through symbols such as $v$. A literal search alone cannot verify those uses. See A3. |

## Fix-introduced claims

**A1 · fix-introduced · minor · line 389 (sweep F3 sustained).** The phrase “enters only through” omits the centering $F_{Z_i}(0)=\tau$. W16 lines 309–312 and 784–792 use it to bound the mean increment and the remainder’s second moment through CDF differences. These are distinct from bounds on the lengths of the score and loss intervals. The summary also lists only one of the two properness bounds in line 403(iv). W16 line 287 includes the finite, data-dependent likelihood multiplier $\exp\{\sum_i\rho_\tau(Z_i)\}$, and line 721 uses $\{\tau(1-\tau)\}^{-n}$. Replace the exclusive list with the precise conclusion that the score, loss and margin estimates used for the rate have level-uniform bounds and the properness factors impose no sample-size threshold.

**A2 · fix-introduced · minor · line 403(ii).** The interval $[-\tau t,(1-\tau)t]$ reverses its endpoints for $t<0$. At $t=-1$ and $\tau=1/2$ it reads $[1/2,-1/2]$. W16 line 777 gives the endpoints separately for each sign. Say that $\ell_i(t)$ lies between $-\tau t$ and $(1-\tau)t$, a distance $|t|$ apart. Every subsequent range bound then applies to both signs.

**A3 · fix-introduced · minor · line 403(i)–(ii).** The description of what W16 uses is too restrictive. With $v=\tau(1-\tau)$, W16 lines 1175–1183 evaluate $\operatorname{Var}(\zeta_i^2)=v(1-4v)$ using the centered Bernoulli score law. The proof uses this moment identity and a uniform bound, then applies Chebyshev to a quadratic form. W16 line 663 also uses a variance bound, and line 1072 uses the Lipschitz property of the *map* $t\mapsto\ell_i(t)$ in Rademacher contraction. A range bound for each fixed $t$ alone does not supply that property. Credit the uniform score moment bounds, distinguish contraction from the range arguments at lines 1088, 1190 and 1310–1316, and qualify “no … constant” as “no $\tau$-dependent rate constant or onset.” These uses all allow the same $n_I$.

**A4 · fix-introduced · minor · lines 467 and 598 (sweep F4 sustained as a status-wording issue).** R1 did substantiate the $\tau$-free choice. The unqualified declarations at lines 75 and 589 that nothing here has been reviewed or checked now encompass a claim expressly described as confirmed. The R1 finding and the review of this R2 derivation are separate events. In the changed lines, attribute the earlier decision to the R1 object, for example, “The R1 judge ordered this clarification in X1 on the basis of R1 claims F2, A1 and N5. Lines 391–404 supply the R2 justification.” Keep the R2 status tag.

**A5 · fix-introduced · minor · line 572(iv).** The translated boxes establish infinite mass for this note’s prior. The further assertion that a replacement prior’s normalizing constant “then depends on $\Lambda$” need not hold. For example, take each level’s proper conditional density proportional to $e^{-\lambda_j\|D\theta_j\|_1}$ on $(j,j+1)^n$. These laws depend on their penalties, yet every joint draw is ordered, so the mass used to condition the proper product on $\mathcal C$ is exactly one for every $\Lambda$. Say that this mass *can* depend on $\Lambda$, or omit the assertion about replacement priors.

## Outside scope (not a claim)

The previously recorded support-endpoint wording at lines 300 and 568 lies outside the ruled substitutions.

## Verdict

All eleven R1 issues are resolved, including the strengthened onset clause.  
Theorem J is ready for mathematical sign-off with the stated $M$, $C$ and $n_0$.  
Correct A1–A5 in the explanatory and status text before signing off the document.
