# Which priors on λ give smoothness adaptation?

**PRE-REVIEW · Adviser 2 (Astra) · T-11 · 1 December 2026**

**PROVED under correct asymmetric Laplace (ALD) specification.** Both proposed beta-prime priors give the adaptive bounds of Claim 7b, including when the sampler learns the common scale $\sigma$ with an independent inverse-Gamma prior. Sufficient prior mass on a short interval of penalties for each target smoothness gives the evidence bound used in the proof. The same fit covers all those intervals without knowing the true smoothness or variation. **FALSE under A/B alone.** Both priors admit the inconsistency examples in Claim 5. **FALSE for the full-BV Padilla rate.** Even under correct ALD, one knot rules out that faster rate for both priors (Claim 8b).

## 1. Assumptions on the penalty prior

Fix the working difference order $r=k+1\ge2$. The raw $\lambda$ is the rate of the $n-r$ independent Laplace differences $D^{(r)}\theta$. Their conditional law is normalized at each $\lambda$ and the polynomial nullspace has the same Lebesgue measure at every $\lambda$. Thus $\lambda_{\rm TV}=\lambda/n^{r-1}$. Write $e^2=1/h$ for a target squared $\Delta_n$ radius and $d=ne^2=n/h$ for its evidence budget.

| Target truth class | Required $h$ | Raw penalty scale $h^r$ |
|---|---|---|
| $(s-1)$st derivative of bounded variation, integer $1\le s\le r$ | $h_s=n^{(2s-1)/(2s)}$ | $n^{r(2s-1)/(2s)}$ |
| Theorem 1, arbitrary discrete truth with $V^*=n^{r-1}\lVert D^{(r)}\theta^*\rVert_1\le\bar V$ | $h_r=n^{1-1/(2r)}$ | $L_n=n^{r-1/2}$ |
| Sobolev truth with $\lVert f^{(r)}\rVert_2\le V$ | $h_W=n^{2r/(2r+1)}$ | $n^{2r^2/(2r+1)}$ |

- **L1 (prior law).** For each $n>r$, $G_n$ is a probability measure on $(0,\infty)$ chosen independently of the observations. It may use $n$ and the chosen $r$. For adaptation the same sequence is used for all $s,V,\theta^*$, with no oracle choice. If $\sigma$ is learned in Claim 7b, its prior is independent of $G_n$. **PROVED use:** the setup gives a proper posterior despite the flat nullspace. Claims 3, 7 and 7b integrate their uniform conditional numerator bounds against a measure of total mass one.
- **L2 (mass near the target penalty).** For the requested set of scales there exist $0<c_-<c_+<\infty$, $B<\infty$ and $n_0$ such that for every $n\ge n_0$ and every $h$ in that set,
  $$
  G_n([c_-h^r,c_+h^r])\ \ge\ \exp(-Bn/h).
  $$
  For one class use just its row and order. For simultaneous adaptation use $\{h_1,\ldots,h_r,h_W\}$. The constants may depend on $r$ and the prior sequence and are independent of $n$, the observations, the truth and its variation radius. Fixed window endpoints for individual orders can be enclosed in one common pair because there are finitely many orders. **PROVED use:** the shifted small-ball argument in Claims 3 and 7 costs $O(d)$ uniformly across the window. Multiplication by its $G_n$ mass costs at most another $Bd$ in the log evidence. Claim 7b uses this same denominator. The proof with endpoints $1,2$ extends to fixed positive $c_-,c_+$ by using $c_-$ in the centered small-ball estimate and $c_+^2$ in the quadratic shift bound.
- **L3 (support floor, Claim 3 only).** There exist $c_0>0$ and $n_0$ such that $G_n([c_0 L_n,\infty))=1$ for every $n\ge n_0$. **PROVED use:** under A/B alone at fixed working scale, L1 + L2 at $h_r$ + L3 give Theorem 1 on its bounded-$V^*$ class. L3 supplies a common lower bound in the numerator's variation localization and fine-score estimate. Its upper tail is unrestricted. The floor alone gives no lower bound on the mass near $L_n$.

**Noise conditions for adaptation, separate from L1 and L2.** Assume independent observations at the fitted quantile $\tau$. A/B are the uniform lower and upper linear bounds on local CDF increments at $\theta_i^*$. With L1 and L2, the following two proofs control small penalties even for a prior with full support.

- **PROVED (Claim 7b).** Independent ALD errors at the fitted $\tau$ with a common true scale $\sigma_*>0$ suffice. Fix $\sigma=\sigma_*$ or learn it using any independent $\mathrm{IG}(A_\sigma,B_\sigma)$ with fixed positive parameters. For $\lambda<\delta h^r$, disjoint block contrasts make the probability of passing the data test exponentially small in $d$, uniformly in $\lambda$, for sufficiently small fixed $\delta>0$. At larger $\lambda$, blockwise polynomial projection bounds the trend error. Integrating the two bounds gives expected posterior mass $O(1/d)$ outside $\Delta_n^2\le M/h$ and, for learned scale, $|\sigma-\sigma_*|\le M/\sqrt h$.
- **CONDITIONAL (Claim 7, misspecified likelihood).** Fix $\sigma_0>0$. Write $Z_i=Y_i-\theta_i^*$, $H(z)=\min(z^2,|z|)$ and $\rho_\tau$ for the check loss. Besides A/B, require a common $\gamma>0$ such that for every $n>r$, $1\le i\le n$ and $z\in\mathbb R$,
  $$
  \mathbb E\exp\{-[\rho_\tau(Z_i-z)-\rho_\tau(Z_i)]/\sigma_0\}
       \le \exp[-\gamma H(z)].
  $$
  Independence then bounds the expected likelihood ratio at every $\lambda$, giving the same trend conclusion. Under A/B, such a fixed scale exists precisely when $\sup_{i,n}\mathbb E\exp(t|Z_i|)<\infty$ for some $t>0$. All sufficiently large fixed scales then work. Choosing a certified scale requires a conservative noise bound (for example tail and margin constants), independently of $s,V$. At the exactly correct ALD scale the expected ratio is one and Claim 7b applies directly. For the paper's specific non-ALD designs with $\sigma$ learned, the adaptive guarantee is **OPEN**.

## 2. Checks for the six priors

**PROVED.** Gamma parameters below are shape and rate. “L2 all” includes the rougher BV orders and the Sobolev class. A check for a family means the stated specification guarantees the condition.

| Raw penalty law | L1 | L2 at the working scale $h_r$ | L2 all | L3 (Claim 3 only) |
|---|---|---|---|---|
| $\mathrm{Gamma}(a_0,b_0)$, fixed $a_0,b_0>0$ | Met, fixed probability law | Not met, log cost $\asymp b_0L_n\gg n/h_r$ | Not met, log cost $\asymp b_0h^r\gg n/h$ at each required $h$ | Not met, full support |
| Two-level Gamma $(a,\alpha,\beta)=(1,1,1000)$ | Met, fixed proper hierarchy | Met, window mass $\asymp 1000/L_n$ | Met, log cost $O(\log n)$ at every $h$ | Not met, full support |
| Two-level Gamma $(1,1,1)$ | Met, fixed proper hierarchy | Met, window mass $\asymp 1/L_n$ | Met, log cost $O(\log n)$ at every $h$ | Not met, full support |
| $\lambda/n^r\sim\mathrm{Gamma}(a,b)$, fixed $a,b>0$ | Met, data-free rescaling | Met, window mass $\asymp(h_r/n)^{ra}$ | Met, log cost $O(\log n)$ at every $h$ | Not met, full support |
| Any data-free probability law supported on $[c_0L_n,\infty)$ | Met, by definition | Not met in general, e.g. all mass at $n^{2r}$ for large $n$ | Not met, every $h_s^r$ with $s<r$ lies below the floor by a diverging factor | Met, by support |
| $\mathrm{Gamma}(n,0.01)$, air fit | Met, shape set by design size | Not met, $L_n\gg n$ and the upper tail has log cost $\gtrsim L_n$ | Not met, already fails at $h_r$ | Not met, full support |

**PROVED (window checks).** Put $x=h^r$. For $\lambda\mid b\sim\mathrm{Gamma}(1,b)$ and $b\sim\mathrm{Gamma}(1,\beta)$, integrating the conditional survival probability gives $\Pr(\lambda>x)=\beta/(\beta+x)$. Hence
$$
G([c_-x,c_+x])=
\frac{\beta(c_+-c_-)x}{(\beta+c_-x)(\beta+c_+x)}.
$$
Changing $\beta$ from 1 to 1000 changes the prior median and the finite-sample window mass. Both costs grow as $\log x+O(1)$, while even the smallest required $d$ grows as $n^{1/(2r+1)}$. For the rescaled Gamma, integrate its density between $c_-(h/n)^r$ and $c_+(h/n)^r$, both tending to zero. For the fixed-rate Gamma, integrating its density over $[c_-x,c_+x]$ gives log cost $b_0c_-x+O(\log x)$, and $x/d=h^{r+1}/n\to\infty$ since $h\ge\sqrt n$ and $r\ge2$. For the air prior, exponential Markov at $0.01/2$ bounds that window mass by $2^n\exp(-0.01c_-x/2)$, sufficient whenever $x\gg n$. At $r=2,s=1$ alone, $x=n$ and a window containing $100n$ in its interior does get mass tending to one by concentration. For the floor row, specifying positive constant mass on $[c_0L_n,CL_n]$ for fixed $C>c_0$ suffices for working-scale L2.

**PROVED (Gibbs implementation).** For either beta-prime choice, the added block is $b\mid\lambda\sim\mathrm{Gamma}(2,\beta+\lambda)$ and the centered penalty block is $\lambda\mid\theta,b\sim\mathrm{Gamma}(1+n-r,b+\|D^{(r)}\theta\|_1)$. Conditional on $b$ the original ASIS update and the $\theta$ P-MALA step apply. A generic law above a floor is a mathematical class; a directly samplable example for Claim 3 is a fixed Gamma on $\lambda/L_n$ truncated below $c_0$, which gives a truncated Gamma penalty block.

## 3. Which conditions are necessary?

- **PROVED (Claim 5, fixed-scale uniformity under A/B).** Fix $\sigma_0=1$, $\tau=1/2$ and any $0<\lambda_1<\lambda_2$ with $2^r\lambda_2<1/16$. Uniform consistency over the stated A/B class requires $G_n([\lambda_1,\lambda_2])=0$ eventually on each such fixed interval. Indeed, on any subsequence where this mass $p_n$ is positive, Claim 5 takes the outer noise components to distance $T_n=n+|\log p_n|$ with the same local margin constants. The likelihood gain near the observations dominates both the penalty and $|\log p_n|$. Thus even arbitrarily thin full support fails this uniform assertion. For both beta-prime choices, a single bounded iid law already gives inconsistency at fixed scale; a different bounded iid law does so with an independent $\mathrm{IG}(0.1,0.1)$ scale. **OPEN:** the minimal growing floor, if one is required at all. Claim 5 does not establish necessity of L3's power $r-1/2$.
- **PROVED (Claims 6 and 7b, fixed Gamma).** Even at correct ALD, fixed positive $a_0,b_0$ give the slower squared order $(b_0/n)^{1/(r+1)}$ on the bounded working class, with known or learned scale. Matching the Gamma-tail cost $b_0\ell$ to the centered small-ball cost $n\ell^{-1/r}$ gives the evidence scale $\ell=(n/b_0)^{r/(r+1)}$. Claim 6 bounds the posterior mass in a smaller ball; Claim 7b gives the matching upper rate. **OPEN:** a converse requiring L2 for the adaptive rate for arbitrary $G_n$. The fixed-shape theorem supplies no sharp rate for the air prior.
- **PROVED (Claim 8b, necessity for the *faster* full-BV target).** At a single order-$r$ knot under exact ALD, working-scale L2 bounds the evidence below by $\exp(-Cd_r)$ with high probability, $d_r=n/h_r$. Disjoint contrasts at small $\lambda$ and a contrast crossing the knot at large $\lambda$ bound the expected posterior mass inside $\Delta_n^2\le c/h_r$ by $O(1/d_r)$ for small fixed $c>0$. This excludes the faster full-BV Padilla squared rate $n^{-2r/(2r+1)}(\log n)^{1/(2r+1)}$. The proof applies along any subsequence with the same window bound. Thus attaining that target within this global Laplace-difference family would **require** $-\log G_n([c_-L_n,c_+L_n])/d_r\to\infty$ for every fixed $0<c_-<c_+$. **OPEN:** whether any prior violating window thickness in this way achieves that faster goal.
- **PROVED scope of sufficiency.** L1 specifies the Bayesian model. L2 supplies evidence for the adaptive upper bounds. L3 is a sufficient extra support restriction for Claim 3 under A/B alone. Claims 7 and 7b prove it dispensable under their noise assumptions. **OPEN:** a necessary-and-sufficient characterization of adaptive priors, or of joint-scale adaptation under misspecification. The exponential-moment equivalence above characterizes Claim 7's likelihood condition, not all noise laws permitting contraction.

Proof source: [A2_astra.tex](A2_astra.tex).
