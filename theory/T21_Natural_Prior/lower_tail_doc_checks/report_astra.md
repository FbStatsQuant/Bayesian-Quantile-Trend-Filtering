# Independent Astra audit of Theorem 2 (lower-tail condition)

At the paper's order $k=2$, the truth and likelihood assumptions are **PROVED** for both signals, all three noise families and all eleven quantile levels. P5 and P6 each satisfy the lower-tail condition in **its strong form**, together with the two other prior assumptions. Consequently each candidate covers all 66 design cells at any one fixed working scale, one quantile level at a time. The Gamma prior with exactly linear shape covers a cell precisely when its finite exponent exceeds that cell's limiting mean check loss in working units. The two strict inequalities that give this criterion are checked below.

**Source key.** All references are to commit `40c91db`. **Design** = `theory/T21_Natural_Prior/appendix_design_checks/APPX1_FINAL.tex` (Table 8, `tab:final`, lines 530–554 gives the signed-off labels). **Phase** = `theory/T21_Natural_Prior/PHASE_A_FINAL.tex`. **Brief** = `writing/T21_Brief/ASSUMPTIONS_AND_THEOREMS.tex`, v1.2. **Matrix** = `writing/W11_Compliance_Matrix/COMPLIANCE_MATRIX.tex`. **Paper** = `paper/sections/appendix_assumptions.tex`. **DC1** = `engineering/E_T21_DesignChecks/`. Line references to a table include its data rows.

## Assumption ledger

The empirical rows identify the finite-grid or simulation observation being classified. The analytic claim about every eligible sample size has its own row. The symbols and explicit certificates are given immediately after the ledger.

| Assumption or claim | Design or prior | Status | Source and location |
|---|---|---|---|
| Independent observations on the equally spaced grid with the stated quantiles | VS and S, all three families | PROVED | Design `tab:spec` 95–103. Generator `method/individual/Individual_Sampler_PMALA_Augmented.R`, `simulate_data` 150–170 |
| $V^*\le\overline V$ for every $n>3$ | VS and S, Gaussian | PROVED | Design `lem:V` 269–279, signal and quantile integrals 281–283, `tab:V` 321, 324 |
| Same truth bound | VS and S, Beta | PROVED | Design `lem:V` 269–279, Beta integral 283–292, `tab:V` 316, 322, 325 |
| Same truth bound | VS and S, mixed normal | PROVED | Design `lem:V` 269–279, `lem:q3` 294–309, `tab:V` 323, 326 |
| Grid values of $V^*$ | All six signal–family pairs | EMPIRICAL | Paper `tab:ass:tv` 63–74, all printed numbers reproduced below |
| Further grid values of $V^*$ | VS and S, Gaussian median | EMPIRICAL | DC1 `dc1_tables.md` 3–19, nine sizes below |
| A (lower margin) and B (upper margin) | Both signals, Gaussian | PROVED | Design `lem:elem` 146–155, `lem:G` 159–169, `lem:unit` 257–262 |
| A and B | Both signals, Beta | PROVED | Design `lem:elem` 146–155, `lem:B` 173–195, `lem:unit` 257–262 |
| A and B | Both signals, mixed normal | PROVED | Design `lem:elem` 146–155, `lem:Mx` 205–225, `lem:unit` 257–262 |
| $(T)(H,t)$, primary and sharper pairs, exact set of levels | Both signals, Gaussian and mixed normal | PROVED | Phase `lem:T` 208–223. Design `lem:mom` 339–345, `cor:T` 349–359, `prop:sharp` 395–416, `tab:final` 546–549 |
| Same tail claims, including a sharper sure bound | Both signals, Beta | PROVED | Design `lem:mom` 336–345, `cor:T` 349–359, `prop:sharp` 395–416, sure level 418 |
| Observed exceedance frequencies | Both signals, Gaussian median, $\sigma_0=0.15$ | EMPIRICAL | DC1 `dc1_tables.md` 21–43, e.g. $413/1000$ and $9/1000$ at $H=0.900$ at the first and last sizes |
| $\Lambda0$ | P5 | PROVED | Phase `prop:v5`(a), 568–572 |
| $\Lambda1$, explicit window constants below | P5 | PROVED | Phase `prop:v5`(c), 573, 583–584 |
| $\Lambda3\mathrm S^\infty$ | P5 | PROVED | Phase `prop:v5`(b), 569–572, `lem:gamlow` 374–383 |
| $\Lambda3\mathrm S(H)$ at every fixed finite $H$ | P5 | PROVED | Phase `prop:v5`(b), 572, and `lem:forms`(f), 190–193 |
| $\Lambda0$ | P6, $\alpha=1$ | PROVED | Phase `prop:v6`, 596–605 (normalization) |
| $\Lambda1$, explicit window constants below | P6, $\alpha=1$ | PROVED | Phase `prop:v6`, 601–604 (mass above knee) |
| $\Lambda3\mathrm S^\infty$ | P6, $\alpha=1$ | PROVED | Phase `prop:v6`, 597–604 (exact mass below threshold) |
| $\Lambda3\mathrm S(H)$ at every fixed finite $H$ | P6, $\alpha=1$ | PROVED | Phase `prop:v6`, 601–604, and `lem:forms`(f), 190–193 |
| $\Lambda0$, $\Lambda1$ and the finite exponent | Linear-shape Gamma at the specified threshold | PROVED | Phase `sec:flag` 362–368, `lem:gamlow` 374–394, Gamma window argument in `prop:v5` 583–584 |
| $\Lambda3\mathrm S(H)$ holds exactly for $0\le H<b(\kappa)$ for this Gamma. Its strong form fails | Linear-shape Gamma | PROVED | Phase `prop:three` (R2.2) 398–408, `lem:gamlow` (R2.1) 374–383 and `eq:L3S` 171–180. Equality for this particular Gamma follows below |
| Matching likelihood and prior levels exists exactly when $b(\kappa)>h_\tau/\sigma_0$ | Linear-shape Gamma, each design | PROVED | Design `prop:sharp` 395–416 and `sec:sigma` 424–425, Phase `prop:three` 398–408. The equivalence is proved. Application to an unspecified slope and scale is conditional |

## Design and analytic radius

Let $n$ be the sample size, $i=1,\ldots,n$, $u_i=i/n$, $r=k+1=3$, and $D=D^{(r)}$ the unscaled $r$-th forward-difference matrix. Take one $\tau$ in $\{0.05,0.25,0.50,0.75,0.95,0.90,0.93,0.96,0.97,0.98,0.99\}$. At $u\in[0,1]$, write $\varepsilon_u$ for noise with distribution function $F_u$ and $q_\tau(u)=F_u^{-1}(\tau)$ for its quantile. Independent observations have $y_i=f(u_i)+\varepsilon_i$, where $\varepsilon_i$ has the law of $\varepsilon_{u_i}$. The signal $f$ is either $f_{\rm VS}(u)=2+\sin(4u-2)+2\exp\{-30(4u-2)^2\}$ or $f_{\rm S}(u)=\sin(2\pi u)$. Thus $Q(u)=f(u)+q_\tau(u)$ and $\theta_i^*=Q(u_i)$. All data probabilities $\mathbb P$ and expectations $\mathbb E$ refer to the true law of $y$. The asymmetric Laplace density supplies the working likelihood. (Design `tab:spec` 95–103, `sec:not` 130–138. Phase `sec:setting` 110–116.)

Write $\varphi,\Phi$ for the standard normal density and distribution function and $z_\tau=\Phi^{-1}(\tau)$. The Gaussian standard deviation is $s(u)=(1+u^2)/4$ with zero mean. Beta noise has law $\mathrm{Beta}(1,b(u))$, $b(u)=11-10u$. The mixed normal has weights $u,1-u$, respective means $-\delta,+\delta$ with $\delta=0.2$, and common variance $\varsigma^2=0.5$.

For $Q$ three times continuously differentiable, Design `lem:V` bounds the sum of absolute differences by the integral of the absolute derivative. In the iterated-integral expression for each forward difference, the last integration intervals have disjoint interiors as the starting index varies. This gives, at every $n>3$,
$$
 V^*=n^2\lVert D^{(3)}\theta^*\rVert_1
 \le \int_0^1 |Q'''(u)|\,du
 \le \int_0^1 |f'''(u)|\,du+\int_0^1 |q_\tau'''(u)|\,du .
$$
Here $\lVert\cdot\rVert_1$ sums absolute coordinates. The signal terms are bounded by $7302.2$ for VS and equal $16\pi^2\le157.92$ for S. For Gaussian noise $q_\tau=s z_\tau$ is quadratic and its third differences vanish identically. For Beta, $q_\tau=1-(1-\tau)^{1/b(u)}$. Its integrated absolute third derivative is at most $45.20$ over the eleven levels (the level-specific integral is evaluated in Design 287–292, 316). For the mixture, the strictly positive density along $F_u(q_\tau(u))=\tau$ gives a smooth quantile curve. Implicit differentiation gives the explicit upper bound in Design `lem:q3` 294–309, at most $1.52$ at the median and $1075$ across the eleven levels.

| Signal | Noise | Certified $\overline V$, all eleven levels, original units | Paper $n=500$, printed range | Paper $n=16000$, printed range |
|---|---|---:|---:|---:|
| VS | Gaussian | $7302.2$ | $7275.6$ | $7282.8$ |
| VS | Beta | $7347.4$ | $7282.9$–$7310.8$ | $7290.6$–$7319.5$ |
| VS | Mixed normal | $8378$ | $7275.5$–$7275.9$ | $7282.7$–$7283.1$ |
| S | Gaussian | $16\pi^2$ | $156.4$ | $157.9$ |
| S | Beta | $203.2$ | $141.8$–$177.1$ | $143.5$–$179.2$ |
| S | Mixed normal | $1233$ | $156.3$–$156.6$ | $157.8$–$158.1$ |

A single radius $8378$ therefore works in all cells in original units. At a fixed deterministic scale $\sigma_0>0$, the theorem uses $y/\sigma_0,\theta^*/\sigma_0$ and radius $\overline V/\sigma_0$. Paper `tab:ass:tv` 63–74 supplies the two empirical columns. Design `tab:V` 316–330 supplies the certified column.

**DC1.** The Gaussian median was run on both signals. The rows below combine deterministic values of $V^*$ with empirical frequencies for the realised loss $Q_*=\sigma_0^{-1}\sum_{i=1}^n\rho_\tau(y_i-\theta_i^*)$, where $\rho_\tau(z)=z(\tau-\mathbf1_{\{z<0\}})$ is the check loss and $\mathbf1$ denotes the indicator. At each of the first seven sizes DC1 used $1000$ noise draws. Both signals used the same draws and $y_i-\theta_i^*=\varepsilon_i-q_\tau(u_i)$, so each frequency applies to both. The three columns count $Q_*/n>H$ at original thresholds $0.135,0.140,0.150$ divided by $0.15$. A zero records zero observed exceedances.

| $n$ | $V^*$, VS | $V^*$, S | $H=0.900$ | $H=0.140/0.15$ | $H=1.000$ |
|---:|---:|---:|---:|---:|---:|
| $250$ | $7254.6$ | $154.92$ | $0.413$ | $0.173$ | $0.006$ |
| $500$ | $7275.6$ | $156.42$ | $0.395$ | $0.077$ | $0.001$ |
| $1000$ | $7280.9$ | $157.17$ | $0.279$ | $0.020$ | $0.000$ |
| $2000$ | $7282.2$ | $157.54$ | $0.196$ | $0.002$ | $0.000$ |
| $4000$ | $7282.6$ | $157.73$ | $0.114$ | $0.000$ | $0.000$ |
| $8000$ | $7282.7$ | $157.82$ | $0.045$ | $0.000$ | $0.000$ |
| $16000$ | $7282.8$ | $157.87$ | $0.009$ | $0.000$ | $0.000$ |
| $64000$ | $7282.8$ | $157.90$ | — | — | — |
| $256000$ | $7283.3$ | $157.92$ | — | — | — |

DC1's numerical integral estimates were $7287.0$ and $157.83$. The run flags cancellation in the fourth significant digit for VS at $n=256000$. The raw standard deviation of the average loss fell from $0.00650$ to $0.00081$, and the working-scale $99$th percentile fell from $0.9879$ to $0.8996$. The Beta and mixed-normal finite-grid evidence comes from the paper. (DC1 `RESULT.md` 7–16, 18–44, 48–75, `dc1_tables.md` 3–43, accompanying two-panel `dc1_plots.pdf`.)

## Likelihood conditions at one fixed working scale

**A and B.** At raw displacement $0<|z|\le L=0.1$, define the chord $c_u(z)=[F_u(q_\tau(u)+z)-\tau]/z$. A requires $c_u(z)\ge\underline f>0$ and B requires $c_u(z)\le\overline f<\infty$, uniformly over the grid and all $n$. The shift by the signal cancels. Design `lem:elem` 146–155 gives the following choices over the full interval $0\le u\le1$.

| Noise | $\underline f$ | $\overline f$ |
|---|---:|---:|
| Gaussian | $2\varphi(\lvert z_\tau\rvert+4L)$ | $4\varphi(0)$ |
| Beta | $\min\{1-\tau,\tau/L\}$ | $11$ |
| Mixed normal | $\varphi(\lvert z_\tau\rvert+(2\delta+L)/\varsigma)/\varsigma$ | $\varphi(0)/\varsigma$ |

The Beta proof includes displacements crossing either support endpoint. The constants for the scaled data are $(L/\sigma_0,\sigma_0\underline f,\sigma_0\overline f)$. For tighter margins use the certified columns in Design `tab:AB` 227–243. Its $23$ daggered grid entries round to the inadmissible side of an extremum. The formulas above suffice even where the admissibility of a printed mixed-normal lower margin remains open. (Design `rem:round` 249–254, `lem:unit` 257–262, `tab:final` 537–545.)

**Primary tail pairs.** Let $Z_i=y_i-\theta_i^*$, $X_i=\rho_\tau(Z_i)$, $c_\tau=\max\{\tau,1-\tau\}$, $d_n=n^{1/(2r)}=n^{1/6}$, and $p=1+1/(2r)=7/6$. The condition $(T)(H,t)$ means $\mathbb P(Q_*>Hn)\le t_n$ for every $n>r$, for a fixed $H\ge0$ and a nonnegative sequence $t=(t_n)$ tending to zero. It bounds the probability of a realised loss excursion. With $m_2$ a uniform upper bound on $\mathbb E Z_i^2$, put $J=(\sqrt{m_2}/\sigma_0)^p$. The primary pairs are
$$
\begin{array}{lll}
\text{Gaussian} & m_2=(1+z_\tau^2)/4 & (H,t_n)=(1+\sqrt{m_2}/\sigma_0,\,2J/d_n),\\
\text{mixed normal} & m_2=1/2+(0.4+|z_\tau|/\sqrt 2)^2 & (H,t_n)=(1+\sqrt{m_2}/\sigma_0,\,2J/d_n),\\
\text{Beta} & |Z_i|\le1 & (H,t_n)=(c_\tau/\sigma_0,\,0).
\end{array}
$$
For the normal families $\mathbb E|Z_i|^p\le m_2^{p/2}$ and Phase `lem:T`(b) applies. For Beta both the noise and its quantile belong to $[0,1]$, giving `lem:T`(c). (Phase `def:T` 198–203, `lem:T` 208–220. Design `lem:mom` 336–345, `cor:T` 349–359.)

**Sharper pairs and the boundary.** Write $m(u)=\mathbb E\rho_\tau(\varepsilon_u-q_\tau(u))$, $h_\tau=\int_0^1m(u)\,du$, $\bar m_\tau=\sup_{0\le u\le1}m(u)$, $\mu_n=n^{-1}\sum_i m(u_i)$. Let $v$ bound $\mathrm{Var}(X_i)$ uniformly. For any $\epsilon>0$, Chebyshev gives the pair
$$
 H=(\bar m_\tau+\epsilon)/\sigma_0,\qquad t_n=v/(\epsilon^2 n).
$$
Any upper bound for $\bar m_\tau$ in this display also suffices.

| Noise | Mean-loss quantities in original units | $v$ |
|---|---|---:|
| Gaussian | $h_\tau=\varphi(z_\tau)/3,\quad \bar m_\tau=\varphi(z_\tau)/2$ | $c_\tau^2m_2$ |
| Beta | $m(u)=(1-\tau)q_\tau(u)b(u)/(b(u)+1),\quad\bar m_\tau\le11\tau(1-\tau)/12$ | $\tau^2(1-\tau)^{2/11}/4$ |
| Mixed normal | $h_\tau=\int_0^1m(u)\,du,\quad\bar m_\tau\le0.7072\varphi(z_\tau)+0.0223$ | $c_\tau^2m_2$ |

Beta also has the sure pair $(H,t_n)=(\tau(1-\tau)^{1/11}/\sigma_0,0)$, by bounding the check loss separately on each side of its quantile. For either normal family one can also tighten the primary moment pair by using $J=K/\sigma_0^p$, $K=\sup_{i,n}\mathbb E|Z_i|^p$, in $(1+J^{1/p},2J/d_n)$. Design 386–391 gives its exact integral or one-dimensional maximization, including $K\le0.3609$ at the Gaussian median. The primary and sharper pairs above retain the sequence belonging to their stated level. (Design `tab:T` 362–378, `sec:alt` 382–391, `prop:sharp` 395–408, 418.)

The exact admissible interval on these designs is **$H>h_\tau/\sigma_0$**. For any such $H$, let $\epsilon_0=(H\sigma_0-h_\tau)/2$ and take an integer $N_0$ such that $\mu_n\le h_\tau+\epsilon_0$ for all $n\ge N_0$. The right-grid sums converge, so this exists. Use $t_n=1$ before $N_0$ and $t_n=v/(\epsilon_0^2n)$ thereafter. Below the boundary the exceedance probability tends to one. At equality it tends to $1/2$ because the independent triangular array satisfies Lyapunov's central limit theorem, its total variance grows proportionally to $n$, and its centering error $\mu_n-h_\tau$ is $O(1/n)$. For example, at the Gaussian median and $\sigma_0=0.15$, the boundary is $\varphi(0)/0.45\simeq0.88654$. The primary pair is approximately $(4.334,8.15\,n^{-1/6})$ with outward rounding. With $\epsilon=0.1$ the sharper pair allows $H=1.997,\ t_n=6.25/n$. (Design `prop:sharp` 395–416 and `sec:sigma` 423.)

**Beyond the paper's designs.** On an equally spaced grid, every $C^r[0,1]$ quantile trend has the integrated-derivative radius of Design `lem:V` 269–279. Uniformly positive lower and finite upper local density bounds imply the two chord margins, and direct chord bounds can also handle a support endpoint. For independent observations, bounded residuals yield a sure tail pair, a uniform $p$-moment yields the primary moment pair, and uniform integrability of the check losses with a common mean bound yields some vanishing sequence. Uniform variance bounds and convergence of average means give the strict-above-limit Chebyshev construction. Exclusion at equality in the three designs uses the centering, variance and central limit checks above. Uniform statements across laws require common margin and radius constants and the same $H,t$. (Phase `def:T` 198–206, `lem:T` 208–223. Design `prop:sharp` 395–414.)

## Prior certificates at the same threshold

In working units the penalty is $\lambda=\sigma_0\lambda_{\rm raw}$, where $\lambda_{\rm raw}$ multiplies the absolute differences of the unscaled trend. $G_n$ denotes its law. Fix a deterministic $\kappa>0$, put $\ell_n=\kappa n^{r-1/2}$, and define $p_n=G_n((0,\ell_n))$. When starting from the harness default $\kappa_{\rm raw}=10^{-4}$, use $\kappa=\sigma_0\kappa_{\rm raw}$ in these formulas. (Phase `sec:setting` 114–122. Brief `sec:setting` 78. Matrix `tab:prior` 350–355, 372–383.)

- $\Lambda0$ requires a data-independent probability law on $(0,\infty)$ for each $n>r$.
- $\Lambda1$ requires $G_n(W_n)\ge e^{-B_1d_n}$ for every $n\ge n_1$, where $W_n=[\ell_n,\kappa'n^{r-1/2}]$ with fixed $\kappa'\ge\kappa$, $B_1\ge0$ and integer $n_1>r$.
- At level $H$, $\Lambda3\mathrm S(H)$ requires $p_n e^{Hn+D_0d_n}\le C_R/d_n$ for every $n\ge n_S$, for some finite residual constant $C_R$ and integer onset $n_S$. $D_0>0$ is the fixed denominator constant determined by the working-unit margins, radius, order and the chosen window constants (exact formula in Phase `def:Lambda` 171–179).
- Its strong form, $\Lambda3\mathrm S^\infty$, is $(-\log p_n)/n\to\infty$, with $-\log0=+\infty$. Lemma 2(f) gives a class-free sufficient test at level $H$. If $(-\log p_n-Hn)/d_n\to\infty$, the quotient eventually exceeds $D_0+1$ for each fixed $D_0$, giving a residual at most $e^{-d_n}\le1/(e d_n)$. Thus $C_R=1/e$ works. Under its strong form, Lemma 2(e) also gives the common choice $C_R=1$, with an onset allowed to depend on $H$. Here $e$ is the natural exponential base and all logarithms are natural. (Phase `def:Lambda` 162–181, `lem:forms` 184–193.)

**P5.** With $a_n=n\log(en)$, take $G_n=\mathrm{Gamma}(a_n,a_n/(2\ell_n))$ in shape–rate parameterization. Its mean is $2\ell_n$ and its deterministic positive parameters give $\Lambda0$. Write $\psi(x)=x-1-\log x$ for $x>0$ and $s_*=\psi(1/2)=\log2-1/2>0.193$. The Gamma Chernoff bounds at half and twice the mean give
$$
 p_n\le e^{-a_ns_*},\qquad
 G_n([\ell_n,4\ell_n])\ge1-e^{-a_ns_*}-e^{-a_n\psi(2)}.
$$
Here $\psi(2)=1-\log2>s_*$. At $n\ge4$, $a_n\ge4\log(4e)>8$ and $8s_*>\log4$, so the window mass is at least $1/2$. One explicit choice is **$(\kappa',B_1,n_1)=(4\kappa,\log2,4)$** at $k=2$, since $d_n\ge1$. The exponent per observation is bounded below by $s_*\log(en)\to\infty$. At each fixed finite $H$,
$$
 \frac{-\log p_n-Hn}{d_n}
 \ \ge\ n^{1-1/(2r)}\{s_*\log(en)-H\}\ \longrightarrow\ \infty .
$$
This verifies both lower-tail rows, the second by Lemma 2(f). The explicit triple is a conservative specialization of the cited window bound. (Phase `prop:v5`(a)–(c), 568–574, 583–584. Matrix `tab:prior` 372.)

**P6.** Put $\varrho_n=2\ell_n$ (the knee), use the same $a_n$, and fix the upper-tail exponent $\alpha=1$. Its density at $\lambda>0$ is
$$
 g_n(\lambda)=\frac{a_n}{a_n+1}\frac{1}{\lambda}
 \min\{(\lambda/\varrho_n)^{a_n},\,(\lambda/\varrho_n)^{-1}\}.
$$
The two unnormalized integrals are $1/a_n$ and $1$. This proves normalization and the parameters are data-independent. Direct integration gives
$$
 p_n=\frac{2^{-a_n}}{a_n+1},\qquad
 G_n([\ell_n,4\ell_n])\ge G_n([\varrho_n,2\varrho_n])
   =\frac{a_n}{2(a_n+1)}\ge\frac14 .
$$
Consequently **$(\kappa',B_1,n_1)=(4\kappa,\log4,4)$** works at $k=2$. The exact exponent is $-\log p_n=a_n\log2+\log(a_n+1)$. Dividing by $n$ proves its strong form. Subtracting $Hn$ and dividing by $d_n$ gives a lower bound $n^{1-1/(2r)}\{\log2\,\log(en)-H\}\to\infty$ at every fixed finite $H$, as required by Lemma 2(f). (Phase `prop:v6` 596–606. Matrix `tab:prior` 374.)

**Linear-shape Gamma at level $H$.** Fix $c_a>0$ and use shape $a_n=c_an$, rate $a_n/(2\ell_n)$. It has $\Lambda0$. The same two Chernoff bounds give $\Lambda1$ with $\kappa'=4\kappa,\ B_1=\log2,\ n_1=\max\{4,\lceil\log4/(c_as_*)\rceil\}$, where the ceiling rounds up to an integer. Lemma R2.1 gives, once $c_an\ge4$,
$$
 s_*c_an\le-\log p_n
 \le s_*c_an+\tfrac12\log(c_an)+\log(1/c_\Gamma),
 \qquad c_\Gamma=\sqrt{2/\pi}\,e^{-2-1/48}.
$$
Hence $b(\kappa)=\liminf_n(-\log p_n)/n=c_as_*<\infty$ at this $\ell_n$, so its strong form fails. For $H<b(\kappa)$, the class-free quotient is at least $(b(\kappa)-H)n/d_n\to\infty$. For $H>b(\kappa)$, Proposition R2.2(a) proves failure at this threshold. At $H=b(\kappa)$, Proposition R2.2(b) shows that the exponent alone cannot decide the condition for general priors. **For this exact Gamma, equality fails.** The upper bound in the display leaves only $O(\log n)$ above $Hn$. The defining inequality would require at least $D_0d_n+\log d_n-\log C_R$ above $Hn$ for a fixed $C_R>0$, and $D_0>0,\ d_n/\log n\to\infty$. This last conclusion is a deduction from the two-sided bound, independent of the sufficiency test in Lemma 2(f). (Phase `lem:gamlow` 374–394, `prop:three` 398–408, `eq:L3S` 171–179. Brief `sec:ass` 163–175.)

Thus the usable levels for this Gamma in a particular cell are exactly $h_\tau/\sigma_0<H<c_as_*$. For instance, at the Gaussian median one may take $c_a=1,\ \sigma_0=1,\ H=0.16$, since $\varphi(0)/3<0.16<\log2-1/2$. At the same slope and $\sigma_0=0.15$, the lower endpoint exceeds $0.8865$, and the interval is empty. Both statements concern the specified threshold, with the mean twice that threshold in working units. The condition for a nonempty interval is analytic even when a decimal for $h_\tau$ is unavailable. (Design `prop:sharp` 395–416, `sec:sigma` 423–425. Phase `sec:flag` 362–370.)

## What the assumptions give the proof

Condition $G_n$ on $\lambda\ge\ell_n$. The conditioned law retains $\Lambda0$ and the window mass bound, and Theorem 1 (support condition) applies with A, B and the certified radius. For the complementary penalties the deterministic evidence envelope of Phase `lem:ev` 243–259 bounds the integrated numerator by $p_n r!V_r[\min(\tau,1-\tau)]^{-r}e^{Q_*}$, where $V_r$ is the unit Euclidean ball volume in dimension $r$. The window supplies the denominator bound. On $Q_*\le Hn$, the quotient is controlled by the residual at the **same** $H$. On the complement, $(T)(H,t)$ contributes $t_n$. These steps use the normalized product Laplace law on trend differences conditional on $\lambda$ and flat measure on the polynomial null space, as specified in the working model. (Phase `sec:setting` 114–128, `eq:split`–`eq:num` 298–330, conclusion 332–342.)

In working units let $\Delta_n^2(v)=n^{-1}\sum_i\min\{|v_i|,v_i^2\}$ for an error vector $v$. For a draw $\theta$ of the scaled trend, Theorem 2 (lower-tail condition) bounds the expected posterior probability of $\Delta_n^2(\theta-\theta^*/\sigma_0)>M d_n/n$ by $C/d_n+t_n$. It also bounds the expected posterior probability of $\lambda<\ell_n$ by that order. Here $M,C$ are fixed theorem constants. Under its strong form they can be chosen independently of $H$, while the starting sample size $n_0(H)$ can vary. The window start $n_1=4$ above certifies only $\Lambda1$. The theorem's uniformity concerns a class with common constants and a common pair $(H,t)$. (Phase `thm:II` 269–285, 338–342. Brief `thm:II` 200–224.)

## GAP list

**Fixed-scale audit.** All required assumptions for P5 and P6 have analytic certificates. The paper and DC1 supply supporting numerical displays. The exact mixed-normal variation addend and the admissibility of some printed margin estimates remain open, but the certified radius and margins already cover those cells. No new Engineering computation is needed for this document. (Design `tab:final` 537–549.)

**Learned scale, outside the fixed-scale claim — GAP.** The learned-scale corollary uses the raw-unit moment condition $(M)$, namely $\mathbb P(n^{-1}\sum_i X_i>H_M)\le C_H/d_n$ with fixed constants $H_M,C_H$. Design `cor:M` 429–436 proves it on all three families. A contraction theorem allowing a learned $\sigma$ with P5 or P6 remains missing. The same fixed-scale distinction applies to the paper's own fits, which also use different Gamma priors. This is a theoretical gap. (Matrix `tab:sigma` 429–430, 438–449. Brief 249–251.)
