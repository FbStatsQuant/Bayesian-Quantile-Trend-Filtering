# T21 Round 1 — Astra council review

Reviewed the 25-page PDF, its TeX source and the unification record at `e25b86f`. Line numbers below refer to `merged.tex`. Frozen line references refer to T-11 `WRITEUP.tex` at `cf5d81e`.

### A1. A matching necessary exponent for total mass below the specified floor has a counterexample

**Location.** Lines 73, 255, 437, 610, 667 and unification §§1, 3. **Severity.** Major.

**Claim and evidence.** The OPEN label conflates two different questions. At the specified level $\ell_n=\kappa n^{r-1/2}$, take $G_n=(\delta_{\ell_n/2}+\delta_{\ell_n})/2$. It satisfies the stated window condition at $\ell_n$, yet $p_n=1/2$ for every $n$. Apply Theorem I with lower constant $\kappa/2$, upper constant $\kappa$, and window mass one. It gives the headline rate uniformly over A/B, hence also over each smaller tail class. Even convergence of this $p_n$ to zero is unnecessary for contraction. The example also has a genuinely floor-free version: mix in weight $e^{-n^2}$ of a fixed exponential law. At $\ell_n/2$, leakage is at most $e^{-n^2}$ and Theorem II(ii) applies on each tail class, while mass below the original floor still tends to $1/2$. This concerns trend contraction; Theorem II(a) separately controls posterior mass below its own floor.

**Suggested fix.** Label a universal necessary decay rate for total mass at a *prescribed* comparison floor FALSE. Keep OPEN the behavior of mass at genuinely smaller orders, for example penalties above $\log n$ but $o(n^{r-1/2})$, or state a converse with an explicit quantifier over the analysis floor. The necessity results at constant windows survive.

### A2. Finite leakage exponents have a boundary case and depend on the analysis floor

**Location.** Lines 91, 351–357, 510, 558, 609 and unification §1, conflict 2. **Severity.** Major.

**Claim and evidence.** For $b=\liminf(-\log p_n)/n$ at a fixed floor, the text correctly gives sufficient coverage for $H<b$ and failure of its hypothesis for $H>b$. “Covered only for $H<b$” wrongly decides equality. For fixed $b>0$, $p_n=e^{-bn-\sqrt n}$ meets the residual condition at $H=b$ for $r\ge2$, whereas $p_n=e^{-bn}$ fails there. Both are realized by putting weights $p_n,1-p_n$ below and at the floor. There is a second distinction for the linear-shape Gamma row. At analysis floor $x$ times the same prior mean, the sufficient exponent is $c_a\psi(x)$, unbounded as $x\downarrow0$. Its window from $x$ to 2 times the mean has mass tending to one. Thus the *same prior* covers each preassigned finite $H$ by Theorem II(i) with a possibly different fixed floor and radius constant.

**Suggested fix.** Give the three cases $H<b,H=b,H>b$ at the named floor. Distinguish failure of the residual test there from inability to certify that prior by another floor. This latter construction does not supply the common radius constant of II(ii).

### A3. The proof retains a polynomial factor that the “weakest” interpretation discards

**Location.** Lines 96, 187, 318–323, 608 and unification §1, conflict 1. **Severity.** Major for the interpretation of the critical assumption.

**Claim and evidence.** The stated $\Lambda3\mathrm S(H)$ is sufficient. The first inequality in Step 5 actually bounds the good-event posterior mass by $C d_n^{-r/2}p_n e^{Hn+D_0d_n}$, since $x\ge4\kappa'^{-1/r}d_n$. Hence $p_n e^{Hn+D_0d_n}=O(d_n^{r/2-1})$ already gives the advertised $O(1/d_n)$ tail with an adjusted constant. For example, $p_n=e^{-Hn-D_0d_n}$ does that for every $r\ge2$ and fails Definition 1. The exponent arithmetic after discarding the factor is correct.

**Suggested fix.** Describe the named condition as the residual condition adopted after replacing $(2/\sqrt{x})^r$ by one. Delete claims that the proof needs that condition. Weakening the theorem is unnecessary.

### A4. The displayed probability envelopes sometimes violate Definition 3

**Location.** Lines 65, 190, 197, 200–206, 215, 411 and unification §3. **Severity.** Minor.

**Claim and evidence.** Definition 3 requires $t_n\in[0,1]$ for *every* $n>r$. Neither $C_H/d_n$, $2J/d_n$ nor $4\bar H^2/(\epsilon^2 n)$ has this property for arbitrary permitted constants. For $\bar H=1,\epsilon=0.1,n=10$, the last expression is 40. The probability inequalities, (M) implication, truncation proof and inconsistency argument are sound.

**Suggested fix.** Adopt $t_n=\min(1,\text{displayed bound})$ throughout, as line 197 already does, or allow nonnegative null sequences in Definition 3. In part (d), one common $t$ for a family requires uniform integrability across that family or another common tail bound. T-11's row-wise convergence gives an envelope for each individual sequence.

### A5. A high-probability level does not bound the mean check loss

**Location.** Lines 91, 194, 351, 374 and 666. **Severity.** Major.

**Claim and evidence.** (T) bounds the chance that the realized average exceeds $H$ and allows its expectation even to diverge. At the median and unit scale, give each independent observation probability $1/2$ of a uniform draw on $[-1,1]$, and divide the remaining probability symmetrically between signs. Put total probability $n^{-3}$ at magnitude $n^5$ and the rest of the outer mass at magnitude 2. The margins are $(1,1/4,1/4)$, the truth is zero, and $P(Q_*>n)\le n^{-2}$. The expected average check loss is at least $n^2/2$. Conversely, a deterministic upper bound allows equality in the threshold. The proof does not require $\sigma_0$ to approximate a mean.

**Suggested fix.** Define $H$ everywhere by its exceedance probability. Reserve comparisons with a mean for examples that establish concentration, and specify the direction of any scale effect.

### A6. The sharpness remark turns a restricted expectation into an evidence bound

**Location.** Line 255, `rem:sharp`. **Severity.** Major.

**Claim and evidence.** Frozen lines 1691–1697 and 1700–1714 bound $E[1_{\Omega_u}N_\lambda(K_n)]$ for $\lambda\ge\ell_n$ with $K(\lambda)>Ax$, at the stated onsets. They give neither an all-data bound on $N_\lambda(K_n)$ nor a bound on the full evidence just below the floor. At this manuscript's headline comparison the under-smoothing region is empty. Also, the lower bound for small constant windows is a median, unit-scale, zero-truth calculation from the *denominator step* of `eq:evcomp` (frozen lines 2223–2228), not a consequence of a posterior-ratio upper bound alone.

**Suggested fix.** Quote the restricted expectation and its domain. Describe evidence near the sub-floor boundary as a question. Cite the restricted denominator calculation directly for the small-window lower bound.

### A7. A Chernoff upper bound on leakage cannot rule out earlier coverage

**Location.** Lines 365–374, 510, 601 and S14. **Severity.** Major.

**Claim and evidence.** The table entries are correctly rounded values of the displayed lower bounds on $b_n$. For item 5 they give $-\log p_n\ge a_n\psi(1/2)$. Solving this inequality for a *sufficient* sample size does not give “$n_S(H)$ grows at least like” that size, or exclude a smaller practical $n$. Likewise it does not by itself show item 5 fails the hypothetical G-L condition. For a two-sided calculation let $Y\sim\Gamma(a,1)$, $a=a_n$. Integrating its density on $[a/2-1,a/2]$ and using Stirling gives $P(Y<a/2)\ge c\,a^{-1/2}e^{-a\psi(1/2)}$ for large $a$. Together with Chernoff this gives $-\log p_n=a_n\psi(1/2)+O(\log a_n)$. The rounded $0.193$ differs from the exact $\log 2-1/2$ in an exponential-in-$H$ comparison.

**Suggested fix.** Keep the table as sufficient leading-order checks at the stated floor. Give the lower probability bound if retaining a necessary asymptotic or G-L nonmembership comparison. Fix $C_R$ and define the minimal onset if bounding it from below. An onset chosen in an existence statement is nonunique. G-L itself remains OPEN.

### A8. The comparison following the first necessity corollary uses its mean as a tail threshold

**Location.** Line 402 and lines 429–436. **Severity.** Minor.

**Claim and evidence.** At the boundary $T_n=2H-1$ of Corollary 10, the row can be one fixed nondegenerate bounded i.i.d. law with mean check loss $H'=H/2$. Then $P(Q_*>nH')\to1/2$ by the central limit theorem, so Definition 3 need not hold at $H'$. The construction gives a deterministic threshold at $H$ and gives vanishing tails at $H'+\delta$ for every fixed $\delta>0$ by bounded variance. Also, the comparison invoking Proposition 11 with $\bar H=H-\epsilon$ requires $H-\epsilon\ge1/2$. Its sufficient side still requires the window and the other hypotheses of Theorem II.

**Suggested fix.** Compare first-order coefficients using a positive slack and then let the slack decrease, or retain the deterministic threshold. Add the hypotheses to the two-line comparison. The formula for $b(H,c)$ and the corollary itself are correct.

### A9. Uniformity across finite tail levels and unrestricted A/B have different sequence classes

**Location.** Lines 276, 363 and the decision sheet at line 73. **Severity.** Minor.

**Claim and evidence.** Some A/B sequences lie outside every finite-level class, for example one fixed symmetric heavy-tailed law with infinite mean absolute error and linear CDF near its median. Its average nonnegative check loss tends to infinity in probability by truncation. The uniform impossibility across $H$ still follows: at each adverse index $n$ in N3, repeat that row's bounded one-observation law at all sample sizes. The resulting sequence belongs to $(T)((T_n+1)/2,0)$ and gives exactly the same risk at the selected $n$. For N3 the mass window can be $[c_n,2c_n]$ with moving $c_n$, including $c_n\to0$. A single exceptional finite index is also harmless to consistency.

**Suggested fix.** Give the bounded-row extension instead of identifying the union with all A/B. Write “positive mass at or below $a_r\log n$ infinitely often” on the sheet, and use $c_n$ in the N3 explanation.

### A10. The ramp-Pareto update is not always a mixture of two Gamma distributions

**Location.** Lines 513–522 and Table 2, row 6. **Severity.** Major for the stated sampling rule.

**Claim and evidence.** The upper conditional kernel is $\lambda^{m-\alpha-1}e^{-U\lambda}$ on $[\varrho_n,\infty)$. The proposition allows $\alpha=m$ or $\alpha>m$. For $U>0$ the restricted kernel is integrable, but a Gamma law with nonpositive shape does not exist. Also $\Gamma(m,U)$ at line 493 needs a limiting bounded-interval power density when $U=0$. For the ramp prior at $U=0$ the upper kernel is integrable only for $m<\alpha$. The null event $D\theta=0$ has posterior probability zero under the continuous model; it can occur at initialization. None of these issues affects the verified prior masses.

**Suggested fix.** State the two scalar kernels and weight each by its integral, including its branch prefactor. Use the Gamma sampler when shape and rate allow it and a scalar sampler otherwise. Give the almost-sure qualification at $U=0$. For D4, $\log(\lambda/\varrho_n)$ has an asymmetric Laplace density with rates $a_n,\alpha$, which identifies the standard family directly. Specify a numerical default for the otherwise free $\alpha$ if declaring the menu entry ready with no user settings.

### A11. A data-free leakage exponent alone does not verify D4 for the prior

**Location.** Lines 91, 353–361, 609 and unification §1, conflict 2. **Severity.** Minor.

**Claim and evidence.** A law can place $e^{-bn}$ (or $e^{-n^2}$) at $\ell_n/2$ for fixed $b$, and all remaining mass at $s(F)\ell_n$ for a noise-dependent $s(F)\in[1,2]$. Its exponent carries no noise constant and its window mass is large, yet its specification uses one. D4 also concerns the coordinate, other hyperparameters and their defaults.

**Suggested fix.** Give the positive D4 judgment for the particular noise-independent menu specifications. For an arbitrary prior, say only that a fixed exponent meets the exponent-related clause.

### A12. The log-uniform family omits initial indices admitted by the theorem

**Location.** Lines 156, 162 and 483–488. **Severity.** Minor.

**Claim and evidence.** The formula defines a probability distribution only for $n>\kappa^2$, while $\Lambda0,\Lambda3\mathrm H$ require one at every integer $n>r$. For example $r=2,\kappa=3,n=4$ gives a reversed interval. The default $10^{-4}$ and the asymptotic window computation are unaffected.

**Suggested fix.** Put $G_n=\delta_{\ell_n}$ at the missing indices, or restrict the specification of $\kappa$ so there are none.

### A13. The H2 convexity objection applies to the original normalization only

**Location.** Line 579 and unification §2, Q1. **Severity.** Minor.

**Claim and evidence.** The IG-independent raw-$\lambda$ corollary does not cover $\psi=\sigma\lambda$ independent of $\sigma$. Its particular $Z_t$ argument cannot be copied verbatim. But with $t=1/\sigma$, the difference-coordinate density is $t^m(\psi/2)^m e^{-t\psi\Vert u\Vert _1}$. Absorb $t^m$ into the mixing weight. The remaining integrand at fixed $(\psi,c,u)$ is proportional to $\exp[-t\{\widehat L+\psi\Vert u\Vert _1\}]$, convex in $t$. Its positive integral retains the endpoint inequality whenever finite. Scale localization and a common denominator would still need a new proof.

**Suggested fix.** Qualify the claim that convexity is “lost.” Keep the learned-$\psi$ guarantee OPEN and the raw-$\lambda$ product recommendation. Also restore A/B, $V^*\le\bar V$ and fixed positive IG parameters when listing the hypotheses of `cor:A1L` in §9 and the handoff.

### A14. The P3 finite-sample approximation requires stronger separation

**Location.** Lines 593–594. **Severity.** Minor.

**Claim and evidence.** For $q=4$ the exact mass is $3\ell_n/(\beta+4\ell_n)$. The approximation $3\ell_n/\beta$ needs $4\ell_n\ll\beta$. At $\ell_n=\beta/2$ the mass is $1/2$ and the approximation is $3/2$, although $\ell_n<\beta$. The density is asymptotically Pareto and comparable to a Pareto density for $\lambda\ge\beta$; it is not an exact Pareto from that point. The integer onsets for $\ell_n\ge\beta$ in the example are 40 and 631.

**Suggested fix.** Use the exact formula before onset and describe the tail as asymptotically Pareto. Keep the proposed raw $\beta=1000$ and its provenance.

### A15. The exact P2 default mass lacks its NEW provenance

**Location.** Lines 450, 455–457 and the §11 independent-check list. **Severity.** Minor.

**Claim and evidence.** Frozen `prop:P12(b)` displays the general lower bound. The exact conditional-exponential identity $1-\exp(-3\kappa/\sqrt n)$ in item 1 is a separate Astra calculation. Memorylessness gives this identity directly by subtracting the floor from the upper endpoint and multiplying by the rate $n^{-r}$. The blanket EXISTING label and “both proposals” obscure this distinction.

**Suggested fix.** Mark the exact default identity NEW, checked here, and retain EXISTING for the general bound and conclusion. For H2, menu **item 2 is P3**. Its general floored window is EXISTING at frozen line 648. **Items 3 and 4 are P4 and log-uniform**. The “conclusion EXISTING, window NEW” correction in the actual merger is right for those two. The exact general-$\beta$ P3 specialization is NEW under the stated convention.

### A16. Two ledger shortcuts obscure the role of the comparison window

**Location.** Lines 124–145. **Severity.** Minor.

**Claim and evidence.** The general oracle denominator uses $G_n([\lambda^*/q,\lambda^*]\cap[\ell_n,\infty))$. This is T21's $\Lambda1$ only at the headline comparison. For example a point mass at $\ell_n$ satisfies $\Lambda1$ and gives zero mass to $[n^r/2,n^r]$ eventually. Also line 132 describes the posterior as a $G_n$-mixture of the $N_\lambda$. These are unnormalized measures. The mixing weights for normalized conditional posteriors are proportional to $N_\lambda(\mathbb R^n)G_n(d\lambda)$, as equation (1) itself correctly states.

**Suggested fix.** Name the general oracle-window hypothesis in the ledger and identify its headline specialization. Describe the posterior as the normalized integral of $N_\lambda$.

### A17. The scope summaries mix two different necessity results and two different review scopes

**Location.** Lines 73, 339–345, 378, 441–442, 502, 559 and 668–670. **Severity.** Minor.

**Claim and evidence.** The text says nothing is proved away from the median “on the necessity side,” but N4 is explicitly a spread lower bound at every $\tau$ in the paper's setting. Table 2's ninth headline-rate row omits the median qualification. D1 excludes law-by-law statements and D2 excludes faster rows in the first deliverable. Remark 8 actually asserts a pointwise deduction, and item 5(e) is a proved lower bound on the headline radius. Neither is an additional uniform contraction or adaptation theorem.

**Suggested fix.** Scope “median only” to the sub-floor inconsistency results. Keep N4 and item 5(e) identified as headline spread bounds. Retain out-of-round observations as explicitly separate notes or omit them from the R1 decision.

### A18. The asserted prior dependence of the onset omits the window constants

**Location.** Lines 261–276, 301 and 329–333. **Severity.** Minor.

**Claim and evidence.** The statement that $n_0$ depends on the prior through $(n_1,n_S)$ is valid only *after fixing the other prior constants*. For instance the displayed sufficient $n_0$ includes $\kappa'^2$, the index ensuring $r^r\le\kappa'n^{r-1/2}\le(n/2)^r$, and $n_I$ for the chosen window. Those may vary even with common $n_1,n_S$. The following sentence already imposes the requisite common constants.

**Suggested fix.** State this qualification explicitly and retain $H$-independence of $M,C_I$ and the common-$C_R$ conclusion of form (ii).

## Independent checks

| Item | Result | Independent calculation or source check |
|---|---|---|
| C1 | checked-correct | Subtracting the truth check loss gives $\widehat L=Q_y-Q_*$. The positive integrand permits integration first in the flat coordinate. |
| C2 | checked-correct | With $v=y-Su$, $Q_y\ge a_\tau\Vert v-Nc\Vert _1\ge a_\tau\Vert N^\top v-c\Vert _2$ since $N^\top N=I_r$. |
| C3 | checked-correct | Translation followed by radial integration gives $rV_r\Gamma(r)a_\tau^{-r}=r!V_ra_\tau^{-r}$, independent of $u,\lambda,y,n$. |
| C4 | checked-correct | Frozen 1589–1609. At the chosen comparison $W'=W$ even for a leaky prior. For each $\lambda\in W'$, $\lambda\varepsilon\ge\kappa n^{r-1}$ allows (F5) at radius $\varepsilon/2$ and bounds its $c_K$ by 2 eventually. The resulting common deterministic set has $\nu_\lambda(\mathcal G)\ge V_r(\sqrt{x}/2)^r e^{-[C_{sb}(1+q)+1/2]x}$ and squared distance at most $5x/4$. Frozen 1550–1562 restrict the positive full integral to $W'\times\mathcal G$, normalize that data-free restriction, then apply Jensen and Chebyshev. Its mass is finite by the finite flat section, and positive by the window. At unit scale the additional exponent is $(5C_1/4+1)x$ and failure probability at most $5/(4x)$. Nothing uses support of $G_n$ outside $W'$. |
| C5 | checked-correct | Write $D=D^++D^->0$. For every $y$, $(A^++A^-)/D=(D^+/D)(A^+/D^+)+A^-/D\le A^+/D^++D^-/D=\Pi^+(B\mid y)+\pi^-(y)$. Only $D^+>0,\ 0\le A^-\le D^-$ are needed. This also covers $D^-=0$. |
| C6 | checked-correct | $G_n^+(W)=G_n(W)/(1-p_n)\ge G_n(W)$ from $n_1$ onward. The early-index completion is proper and data-free. Frozen 321–325, 332–335 and 1773 give $B=B_1\kappa'^{1/r}$, $A=\max(r,2,c_{op}^{1/r},q)$, with L4 vacuous. Neither the radius constant nor the hard-floor tail constant depends separately on $p_n$. |
| C7 | checked-correct | $B_1d_n+C_Dx\le(B_1+4C_DC'_1)d_n$. The bad-event term $5/(4x)\le5\kappa'^{1/r}/(16d_n)$. With the declared residual the good-event term is at most $r!a_\tau^{-r}C_R/d_n$. An extra $d_n$ gives $e^{-d_n}\le1/(e d_n)$. A3 concerns only the claim of minimality. |
| S1 | checked-correct | For fixed $c$ the block-size constraint is eventual. Substitution of $b(H,c)$ gives $T_n+1\le2H$, hence $Q_*\le Hn$. Frozen 2248–2250 give the failure bound at each large index, so the subsequence and uniform-consistency consequence follow. A8 concerns the commentary afterward. |
| S2 | checked-correct | Frozen 2218–2228. The small loss ball has average absolute norm at most $1/4+\sqrt{1/4}=3/4$. At $\tilde\theta=y$, $\lambda_a=c,\lambda_b=2c$, the bracket is $C_N(c)$ and $2c\Vert Dy\Vert _1\le2^{r+2}cQ_*$. This gives the stated all-data inequality. |
| S3 | A4 | At $T=4\bar H-1\ge1$, the CDF increment on $[-1,1]$ is $z/4$ about zero, including the endpoint case. $E\lvert Y\rvert=(T+1)/2$. The loss has mean $\bar H$ and second moment at most $4\bar H^2$. Chebyshev gives both one-sided bounds. The strict exponent gap beats $V_rn^r$, giving convergence in expectation along the subsequence. Clip the displayed $t_n$. |
| S4 | checked-correct | The unnormalized branches integrate to $1/a_n,1/\alpha$. Their normalized left tail at half the knee is $\alpha 2^{-a_n}/(a_n+\alpha)$; the knee-to-twice-knee mass is $a_n(1-2^{-\alpha})/(a_n+\alpha)$. A10 concerns the posterior draw only. |
| S5 | checked-correct | Integrating the Gamma density on $[q^{-1/r}K_0,K_0]$ from below gives $e^{-b_KK_0}(b_KK_0)^{s_K}(1-q^{-s_K/r})/\Gamma(s_K+1)$. Conditioning can only increase this mass. At unit shape and rate, the exact ratio is $(e^{-4^{-1/r}K_0}-e^{-K_0})/(1-e^{-K_0})$. |
| S6 | checked-correct | Divide the unconditioned left-window mass $(e^{-\ell_n}-e^{-2\ell_n})/2$ and right-tail mass $e^{-2\ell_n}/2$ by $1-e^{-2\ell_n}/2$. The central window tends to one and $\ell_n/n\to\infty$ for $r\ge2$. |
| S7 | A12 | For $n>\kappa^2,\ \kappa<\kappa'\le\sqrt n$, logarithmic interval lengths give exactly $\log(\kappa'/\kappa)/\log(\sqrt n/\kappa)$, of log cost $o(d_n)$ for fixed $\kappa'>\kappa$. Complete the early-index law. |
| S8 | checked-correct | Choose, for example, $\kappa'=4\kappa$. Frozen `lem:grow(e)` gives $G_n^+((\kappa'n^{r-1/2},\infty))\le2e^{-\chi a_n}$. Since $a_n/d_n\to\infty$, frozen `prop:B` applies uniformly to the retained posterior. C5 and II(a) add $C_-/d_n+t_n$ to the bound for its small ball, including polynomial truths. |
| S9 | checked-correct | The decreasing half-Cauchy density gives window mass at least $2cs_n/[\pi(s_n^2+4c^2)]$. For $s_n\asymp n^h$ this is bounded below by a constant times $n^{-\lvert h\rvert}$, including $h=0$. |
| S10 | checked-correct | Parts (a)–(e) follow from the zero-mass convention, $d e^{-d}\le e^{-1}$, $d_n=o(n)$, and taking logs. At every $H$, a diverging leakage exponent overwhelms $D_0d_n+\log d_n$ with $C_R=1$; conversely the liminf dominates every finite $H$. A2 concerns the summaries. |
| S11 | A4 | In unit units $E X_i^p\le J$. The union bound at $n$ costs $Jn^{1-p}$; truncation at $n$, independence and Chebyshev cost another $Jn^{1-p}$ at $H=1+J^{1/p}$. The resulting bound is $2J/d_n$, to be clipped for Definition 3. |
| S12 | checked-correct | The unfloored survival is $\beta/(\beta+u)$. Dividing the survival at $q\ell_n$ by that at $\ell_n$ and subtracting from one gives $(q-1)\ell_n/(\beta+q\ell_n)$ for every $n$. |
| S13 | A7, A13, A14 | Frozen 454–469 cover raw $\lambda\perp\sigma$ under the independent IG model with the raw hard floor and window. The H-dependent constants and unscaled check loss are correct. The item-number/P3/P4 provenance split is as recorded in A15. The raw defaults, $\kappa_u=\sigma_0\kappa,\ \beta_u=\sigma_0\beta,\ b_{0,u}=b_0/\sigma_0,\ b_{K,u}=\sigma_0^{1/r}b_K$ check. G-L stays OPEN; the gap in the Gamma comparison is A7. |
| S14 | A7 | At $n=10^2,10^3,10^4$, $\log(en)=1+(2,3,4)\log10$. Multiplication by $0.193$ and $0.693$ gives the two printed rows to their precision. The last row is $10^{-4}n^{3/2}$ at $r=3$. These are rounded bounds, not necessary finite-sample cutoffs. |

**Verdict, Theorems I and II.** The hard-floor restatement and all seven steps of the fixed-scale soft-floor proof check. The named residual suffices.  
**Verdict, necessity and menu.** The two median constant-window results and the menu mass computations check. A universal converse for total mass at the prescribed floor is false.  
**Disposition.** Revise before acceptance, particularly the floor and level quantifiers, the onset inference and the ramp-Pareto sampler. Learned-scale soft-floor theory remains OPEN.
