# T32 Council R1 · Astra

Reviewed the complete 16-page proof at `e21797a`, including the further remarks. Source comparisons use the paper at `4257cdc`, T-11 at `cf5d81e`, and W16 at `f2be79b`. Line numbers below refer to `merged.tex` unless another source is named.

## Claims

### A1. The single-level onset can be chosen independently of the quantile level

**Location.** Summary line 92, Theorem 1 status line 389, Theorem J lines 443–451, table line 520, and check 7 at line 582. **Severity.** Minor for the bound, material to the requested exact dependence.

**Claim.** The proof supplies a common choice of $n_I$ over levels with the same unit-scale inputs. The individual $\tau_j$ caveat can be resolved. The wording “depends on exactly” also asserts more than a list of sufficient inputs establishes.

**Evidence.** At the comparison penalty, write $d_n=n^{1/(2r)}$ and $X_n=4C_1'd_n$. Then $4(\kappa')^{-1/r}d_n\le x\le X_n$. W16 lines 592–612 choose $A,M_1,C_D,B,C_1'$ from the listed inputs. Line 704 exhausts the remaining thresholds. The window, bias, denominator and localization onsets are $n_1,n_b,n_D,n_L$. In Step 5, bounding the right side of W16 (eq:out-Kn) by $\eta_n$ and requiring $X_n\eta_n\le1$ gives the required $1/x$ uniformly. For Steps 6–7 it suffices that $(\underline f^\circ)^2M_1 X_n/128\le n-r$, $X_n\log(2n)/n\le1/2$, $64X_n\le(\underline f^\circ)^2n\rho_n^2$, and $X_n\le n$. All hold eventually without using $\tau$ or the particular truth. T-11 line 1773 independently specializes `thm:A` with (L4) vacuous. The level-dependent properness constant of Lemma 1 enters none of these thresholds.

**Suggested fix.** Specify that $n_{I,j}$ is chosen by this proof. With the other parameters fixed, the only input involving the levels in the resulting $n_0$ is the minimum adjacent spacing, through $g_0$. Use “can be chosen to depend only on” throughout. Formula (16) still defines a least integer once the component thresholds have been chosen.

### A2. The support bound need not be the endpoint of the support

**Location.** Section 2, line 143. **Severity.** Minor.

**Claim and evidence.** The lower bound on the raw penalty is $\ell_n/\sigma_{0j}$. Its actual support can start higher. For instance $G_{n,j}=\delta_{\kappa'_j n^{r-1/2}}$ with $\kappa'_j>\kappa$ satisfies every prior condition. Even with distinct scales, the actual raw endpoints can coincide if $\kappa'_j/\sigma_{0j}$ is constant.

**Suggested fix.** Describe the level-specific *guaranteed lower bounds* on the raw penalties.

### A3. The denominator window identity is a set identity

**Location.** Lemma 9 proof, line 363. **Severity.** Minor.

**Claim and evidence.** The sentence attributes $W'=W$ to the support condition. That condition concerns the measure $G_n$. Here $\lambda^*/q=\ell_n$, so $W\subset[\ell_n,\infty)$ and $W'=W$ for every law, exactly as W16 line 636 explains.

**Suggested fix.** Cite the left endpoint. The use of the support condition in the numerator at line 359 is correct.

### A4. Conditioning the flat prior on the order cone has infinite normalizing mass

**Location.** Remark 13(iv), line 556. **Severity.** Minor for Theorem J, which conditions a proper posterior.

**Claim and evidence.** The proposed alternative model is described as carrying a penalty-dependent normalizing factor. For the prior actually defined here, at fixed positive penalties the restricted prior has infinite mass. Take the strictly ordered box used at line 222. It has positive finite prior mass. Translate *all* its curves by $2h\mathbf 1$, $h=1,2,\ldots$. The boxes are disjoint, remain ordered, and have identical prior mass because $D\mathbf 1=0$. Their union has infinite mass. The posterior tilt in Remark 13(iii), in contrast, uses the order probability under proper fixed-penalty posteriors and is well defined. That factor can induce dependence, with degenerate priors giving immediate exceptions to unconditional wording about coupling.

**Suggested fix.** State that conditional prior normalization on the cone requires a changed model, for example proper priors on the polynomial coordinates. Such a model can have a finite normalization depending on the penalties. Retain the posterior-tilt identity.

### A5. Boundary cases need their own row-count and prior convention

**Location.** Remark 13(ii), line 556, and check 3. **Severity.** Minor.

**Claim and evidence.** Line 110 defines $m=n-r$ only for $n>r$. For the small-$n$ remark, the paper explicitly extends this to $m=\max(n-r,0)$ (methodology, line 17). For $m>0$, almost-sure positivity is the stipulated domain for a normalized conditional Laplace law. It does not follow as a necessary condition for positivity of the *formal joint normalizer* from the zero weight at $\lambda=0$. If the weight alone is extended by zero and $G=(\delta_0+\delta_b)/2$, $b>0$, the single-level normalizer equals half the positive finite evidence at $b$. The zero component contributes no mass. At $\lambda=0$ there is no normalized Laplace law of that rate.

**Suggested fix.** Give the no-row convention explicitly and distinguish the prior's domain from the algebraic boundary calculation, or omit the out-of-scope extension.

### A6. The ordered sup-norm bound needs its event and onset

**Location.** Remark 13(i), line 556. **Severity.** Minor.

**Claim and evidence.** The description of the bound $2\sum_j\eta_{n,j}$ omits the qualifiers on Fable's `cor:tv`(b). For $E=\{\exists j:\|\theta_j-\theta_j^*\|_\infty>\sigma_{0j}s_n\}$ the proof gives $\Pi_{\mathcal C}(E\mid y)\le\Pi^\otimes(E\mid y)/\Pi^\otimes(\mathcal C\mid y)\le2\sum_j\eta_{n,j}$ on $\Omega$ for $n\ge n_0$. The bound by one on $\Omega^c$ is all the transfer supplies there. The total-variation identity itself holds for every $y$.

**Suggested fix.** In the sentence describing part (b), insert “on the same event, for $n\ge n_0$.” It can stay a remark.

### A7. The practical-onset assertion lacks a parameter specification

**Location.** Section 6, lines 539–543. **Severity.** Minor.

**Claim and evidence.** The leading power and the $r=3$ example are correct. They do not imply that the half-gap condition is met *only* far above practical sample sizes. For example, take uniform data on $[0,H]$, levels $1/4,3/4$, $L=H/4$, and both marginal density bounds $1/H$. Then $g_0=H/4$. At any specified $n>r$, the displayed half-gap inequality holds once $H\ge8(\max_j\sigma_{0j})s_n$. This addresses the half-gap condition specifically. Other thresholds still govern Theorem J.

**Suggested fix.** Say that the proof can require very large $n$, particularly for small $\kappa$ or small gaps. T21 line 235 discusses a particular $\kappa$.

### A8. The constants table and its illustration misidentify several quantities

**Location.** Section 6, lines 508–515, 531 and 537, with line 161 for notation. **Severity.** Minor.

**Claim and evidence.** Equation (10) defines $C_1,C_D,B,C_1'$. The formulas for $\rho_n^2,T_n,\alpha_n$ follow it in an unnumbered display. The table also assigns the symbol $q_j$ to $\kappa'_j/\kappa$ after (5) has assigned it to the marginal weight $q_j(\theta;y)$. With common window constants, the ratios $\kappa'/\kappa$, the $B_j=B_1(\kappa')^{1/r}$ and the bias-range thresholds are common too. Finally W16 lines 696–702 bound five terms by constants times $1/x$, with $x=4ne_o^2$. Their sum is a bound of order $1/x$, whereas $C_0$ is a constant in a bound $C_0/(ne_o^2)$.

**Suggested fix.** Point the three sequence entries to the display after (10), give the ratio a distinct name, and qualify the illustration to refer to the explicit window contribution in $C$. Describe $C_0$ as a constant bounding the collected five contributions after conversion to $1/(ne_o^2)$.

### A9. Proposition 3(b) proves data measurability for trend events

**Location.** Proposition 3 title and lines 232–240. **Severity.** Minor.

**Claim and evidence.** Part (a) defines the posterior on $(\Theta,\Lambda)$. Part (b) establishes measurability in $y$ for events on the trend space. That suffices for every expectation in Theorem J. The title can also be read as a statement about the full joint posterior kernel, and (b) omits general Borel restrictions involving $\Lambda$.

**Suggested fix.** For a Borel set $H$ in the joint space, insert $\mathbf 1_H(\Theta,\Lambda)$ in the numerator of (4). Tonelli against the fixed measure $d\Theta\,G_n^\otimes(d\Lambda)$ gives a Borel function of $y$, and the denominator is positive, finite and Borel.

### A10. Lemma 11's standalone separation statement drops positivity of the divisor

**Location.** Lines 406–415. **Severity.** Minor.

**Claim and evidence.** Under the global convention in line 118, $\bar f>0$ and the proof is correct. Read by itself under B alone, Lemma 11 says only $\bar f<\infty$ before dividing by $\bar f$. The cited paper `pf:lem:gap` explicitly supplies $0<\bar f<\infty$.

**Suggested fix.** Restore the source hypothesis. The A/B class and the half-gap in Theorem J are already correct.

## Independent checks

The TeX checklist combines the last two rows into item 9. The unification checklist numbers them separately.

| Item | Ruling | Verification |
|---|---|---|
| 1. Level-specific $\kappa_j$ sketch | checked-correct | Appropriately left open in the note. Substitution makes $T_{n,j},K_{n,j},s_{n,j},\eta_{n,j},n_{S,j}$ level-specific. The indicated maximum of the original-unit radii is the required half-gap test. |
| 2. Ordered-posterior sup-norm bound | A6 | The claimed constant follows on the event and at the sample sizes specified in the original corollary. |
| 3. Density and boundary properness | A5 | Finiteness of $Z_j$ gives finite density almost everywhere, including for mixing laws without moments. |
| 4. Dropped exponential envelope | checked-correct | $\alpha_n/\log n\to\infty$, $d_n=o(\alpha_n)$ and $\alpha_n=o(n)$ establish every retained polynomial limit. |
| 5. Penalty marginal and alternative models | A4 | Integrating over the ordered trends gives the product of evidences times the fixed-penalty posterior order probability. The large-penalty observation is identified as heuristic. |
| 6. Solved onset $n_b$ | checked-correct | The lower bias-range inequality gives $n\ge(r^r/\kappa')^{2/(2r-1)}$. The upper gives $n\ge4^r(\kappa')^2$, which also implies $n\ge(\kappa')^2$. Take the maximum with $2r+2$. |
| 7. Level dependence of the onset | A1 | W16's thresholds admit simultaneous choices over the fixed margin and variation class. |
| 8. Conditioning lemma provenance | checked-correct | The cylinder inequality is the paper's `pf:lem:cond`. Its application uses the new marginal identity and positivity in Lemma 2. |
| 9. Product, properness, sup-norm arithmetic, scales and transfer | A3, A9 | Tonelli factorizes over the product penalty prior because the order indicator depends on $\Theta$ alone. Integrating the normalized $(\lambda/(2\sigma))^m$ factor in the difference coordinates leaves the bound $j_n r!V_r(\sigma/a)^r$. Scaling yields $\sigma^r j_n$ times the centered evidence factor. The uniform numerator, integrated denominator, and $4(\kappa')^{-1/r}d_n\le x\le4C_1'd_n$ give the stated $\eta_n,c_S$. On the common data event the product order mass is at least $1/2$. Its complement is charged once, giving precisely $M=\max_j[\max(\sigma_{0j},\sigma_{0j}^2)M_{I,j}]$ and $C=\sum_j(2C_{I,j}+c_{S,j})$. |
| 10. Existing one-level inputs | checked-correct | At `cf5d81e`, `lem:bias`(b) applies under (12), and the shift uses $m=n-r\ge2$. In `lem:jc` the deterministic small ball has squared radius at most $5x/4$ and the mixing law is data-free. Signed loss increments on that ball are absolutely bounded by $\sqrt{5nx/4}$ in sum, justifying the expectation interchange by Fubini. `lem:den` gives one event for the window-integrated evidence. `lem:local` gives one data event simultaneously for every $\lambda\ge\ell_n$. This is uniformity of the unnormalized numerator. The denominator is bounded once after mixing. `cor:A1`(a) applies with the stated rescaled inputs and no upper-tail restriction. |

## Verdict

Theorem J's uniform maximum-loss bound, its constants $M,C$, and its transfer proof are correct under the stated fixed-scale assumptions.  
The onset can be chosen uniformly in the individual $\tau_j$, with minimum adjacent spacing entering only through $g_0$.  
Accept the proof subject to the minor corrections above, including the boundary and prior-normalization remarks.
