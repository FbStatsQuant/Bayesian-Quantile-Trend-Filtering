# T21-LT-CHECK: check dossier for the stand-alone document on Theorem 2 (lower-tail condition)

**For:** the Writing Department. **Written by:** Fable 5.2 (claude-personal), Sat 2026-12-05, from two blind audits (`report_fable.md`, `report_astra.md`) and the rulings in `REVIEW_LOG.md`. **Repo:** `main` at `40c91db`.

**Result.** Every assumption that the document uses is PROVED for our designs and for the candidate priors P5 and P6, at any fixed working scale. Three rows are EMPIRICAL displays that support proved rows. There is one GAP: a learned scale with P5 or P6. No ED job is needed.

Symbols are defined in Section 2. No interpreter was used; numbers that are not copied from a source are hand arithmetic and are marked in Section 6.

---

## 1. The table: assumption × design or prior × status × source

Sources: **PA** = `theory/T21_Natural_Prior/PHASE_A_FINAL.tex`. **AX** = `theory/T21_Natural_Prior/appendix_design_checks/APPX1_FINAL.tex` (lemmas D1–D13, Tables 1–8). **T11** = `theory/T11_Random_Lambda/WRITEUP.tex`. **PAPER** = `paper/sections/appendix_assumptions.tex`. **DC1** = `engineering/E_T21_DesignChecks/RESULT.md`. Numbers after "l." are line numbers.

| ID | Assumption | Design or prior | Status | Source |
|---|---|---|---|---|
| **Truth class** ($k=2$, eleven levels $\tau$) | | | | |
| T1 | $V^*\le\int_0^1\lvert Q'''\rvert$ for every $n>3$ | any $Q=f+q_\tau\in C^3[0,1]$ | PROVED | AX `lem:V` (D8), l.269–279 |
| T2 | $V^*\le\overline V=7302.2$ for every $n>3$ | VS, Gaussian | PROVED | AX l.281, l.283; Table 4, l.321 |
| T3 | $V^*\le\overline V=7347.4$ for every $n>3$ | VS, Beta | PROVED | AX l.283–292; Table 4, l.316, l.322 |
| T4 | $V^*\le\overline V=8378$ for every $n>3$ | VS, mixed normal | PROVED | AX `lem:q3` (D9), l.294–313; Table 4, l.323 |
| T5 | $V^*\le\overline V=16\pi^2\le157.92$ for every $n>3$ | S, Gaussian | PROVED | AX l.281, l.283; Table 4, l.324 |
| T6 | $V^*\le\overline V=203.2$ for every $n>3$ | S, Beta | PROVED | AX l.283–292; Table 4, l.325 |
| T7 | $V^*\le\overline V=1233$ for every $n>3$ | S, mixed normal | PROVED | AX `lem:q3`, l.294–313; Table 4, l.326 |
| T8 | computed $V^*$ lies below the radius at $n=500$ and $n=16{,}000$ | all six pairs of signal and noise, eleven $\tau$ | EMPIRICAL | PAPER `tab:ass:tv`, l.61–77 (numbers in Section 3.1) |
| T9 | computed $V^*$ rises to its limit for $n=250$ to $64{,}000$ | VS and S, Gaussian, $\tau=0.5$ | EMPIRICAL | DC1 l.18–27 (numbers in Section 3.1) |
| **Likelihood conditions** (each row serves VS and S) | | | | |
| L1 | independent observations on the equally spaced grid | all | PROVED (by construction) | AX Table 1, l.90–106; generator `method/individual/Individual_Sampler_PMALA_Augmented.R`, l.149–170 |
| L2 | A and B with $L=0.1$ | Gaussian, eleven $\tau$ | PROVED | AX `lem:elem` (D1), l.146–157; `lem:G` (D2), l.159–169; Table 3, l.226–245 |
| L3 | A and B with $L=0.1$ | Beta, eleven $\tau$ | PROVED | AX `lem:elem`, l.146–157; `lem:B` (D3), l.173–195; Table 3 |
| L4 | A and B with $L=0.1$ | mixed normal, eleven $\tau$ | PROVED | AX `lem:elem`, l.146–157; `lem:Mx` (D5), l.205–224; Table 3 |
| L5 | A and B for $y/\sigma_0$ with $(L/\sigma_0,\sigma_0\underline f,\sigma_0\overline f)$; radius $\overline V/\sigma_0$ | all, every fixed $\sigma_0>0$ | PROVED | AX `lem:unit` (D7), l.257–263; PA l.116 |
| L6 | (T)$(H,t)$, primary pair | Gaussian | PROVED | AX `cor:T`(a) (D11), l.349–359; `lem:mom` (D10), l.336–347; PA `lem:T`(b) (Lemma 4), l.211, l.220 |
| L7 | (T)$(H,t)$, primary pair | mixed normal | PROVED | same as L6 |
| L8 | (T)$(H,t)$, primary pair | Beta | PROVED | AX `cor:T`(b), l.356; `lem:mom`(a), l.338; PA `lem:T`(c), l.213 |
| L9 | (T)$(H,t)$, sharper pairs | all three families | PROVED | AX `prop:sharp`(a) (D12), l.398, l.403; l.418; Table 5, l.361–380 |
| L10 | (T)$(H,t)$ holds with some $t_n\to0$ **if and only if** $H>h_\tau/\sigma_0$ | all three families | PROVED | AX `prop:sharp`(a),(b),(d), l.398–401; Table 8, l.548 |
| L11 | simulated $Q_*/n$ concentrates at $h_\tau/\sigma_0$; exceedance frequencies fall to zero | Gaussian, $\tau=0.5$, $\sigma_0=0.15$ | EMPIRICAL | DC1 l.63–71 (numbers in Section 3.3) |
| **Prior conditions** | | | | |
| P1 | $\Lambda0$ | P5 | PROVED | PA `prop:v5`(a), l.571 |
| P2 | $\Lambda1$ with $(\kappa',B_1,n_1)=(4\kappa,\log2,4)$ | P5 | PROVED | PA `prop:v5`(c), l.573, l.584; T11 `lem:grow`(b), l.967; the last line of arithmetic is in Section 3.6 |
| P3 | lower-tail condition, its strong form | P5 | PROVED | PA `prop:v5`(b), l.572; `lem:gamlow` (R2.1), l.374–396 |
| P4 | lower-tail condition at level $H$, for every $H<\infty$ | P5 | PROVED | PA `lem:forms`(f) (Lemma 2(f)), l.190; `prop:v5`(b), l.572 |
| P5 | $\Lambda0$ | P6 | PROVED | PA `prop:v6`, l.596–604 |
| P6 | $\Lambda1$ with $(\kappa',B_1,n_1)=(4\kappa,\log4,4)$ | P6 | PROVED | PA `prop:v6`, l.601, l.604; Section 3.7 |
| P7 | lower-tail condition, its strong form | P6 | PROVED | PA `prop:v6`, l.601, l.604 |
| P8 | lower-tail condition at level $H$, for every $H<\infty$ | P6 | PROVED | PA `lem:forms`(f), l.190; `prop:v6`, l.601 |
| P9 | $\Lambda0$ | linear-shape Gamma | PROVED | PA `tab:verif`, row 8, l.646 |
| P10 | $\Lambda1$ with $(\kappa',B_1,n_1)=(4\kappa,\log2,\max\{4,\lceil\log4/(c_a\psi(\tfrac12))\rceil\})$ | linear-shape Gamma | PROVED | T11 `lem:grow`(b), l.967; PA l.584 (the same argument as P2); `tab:verif` l.646 |
| P11 | lower-tail condition at level $H$ holds **if and only if** $H<c_a\psi(\tfrac12)$ | linear-shape Gamma | PROVED | PA l.366; `lem:gamlow` (R2.1), l.374–396; `prop:three`(a) (R2.2), l.401; the case $H=c_a\psi(\tfrac12)$ is Section 3.8 |
| P12 | the strong form **fails** | linear-shape Gamma | PROVED | PA `lem:forms`(d),(e), l.188–189, with $b(\kappa)=c_a\psi(\tfrac12)<\infty$ |
| P13 | a level usable for both (T) and the prior exists **if and only if** $c_a\psi(\tfrac12)>h_\tau/\sigma_0$ | linear-shape Gamma, each design cell | PROVED (a conditional statement) | AX l.425; `prop:sharp` (D12), l.395–416; PA `prop:three`, l.398–410 |
| **Scale** | | | | |
| S1 | one fixed $\sigma_0>0$ | fixed-scale arms | PROVED (by construction) | AX Table 2, l.114–126 |
| S2 | one fixed $\sigma_0>0$ | the production setting ($\sigma$ learned), P5 and P6 | **GAP** | PA l.686; `hq/OWNER_RULES.md`, rule E32 (Section 4) |

---

## 2. Symbols

$\mathbb P$ and $\mathbb E$ always refer to the **true law of $y$**. The asymmetric Laplace density is the working likelihood only; the data are never assumed to follow it.

**Data and truth.**
- $\tau\in(0,1)$: the quantile level, one of $0.05,0.25,0.50,0.75,0.95,0.90,0.93,0.96,0.97,0.98,0.99$.
- $k=2$: the working order. $r=k+1=3$. $n>r$: the sample size. $u_i=i/n$.
- $y_i=f(u_i)+\varepsilon_i$, independent. $f$ is $f_{\rm VS}(u)=2+\sin(4u-2)+2\exp\{-30(4u-2)^2\}$ or $f_{\rm S}(u)=\sin(2\pi u)$.
- Noise at design point $u$: Gaussian $N(0,s(u)^2)$ with $s(u)=(1+u^2)/4$; mixed normal $u\,N(-\delta,\varsigma^2)+(1-u)\,N(\delta,\varsigma^2)$ with $\delta=0.2$ and $\varsigma^2=0.5$; Beta$(1,b(u))$ with $b(u)=11-10u$.
- $F_u$: the distribution function of the noise at $u$. $q_\tau(u)=F_u^{-1}(\tau)$. $Q=f+q_\tau$.
- $\theta^*_i=Q(u_i)$: the truth, the $\tau$-quantile of $y_i$. $Z_i=y_i-\theta^*_i$.
- $D^{(r)}$: the $r$-th forward difference matrix. $V^*=n^{r-1}\lVert D^{(r)}\theta^*\rVert_1$. $\overline V$: the radius of the truth class.
- $\varphi$, $\Phi$: the standard normal density and distribution function. $z_\tau=\Phi^{-1}(\tau)$. $a_\tau=\min(\tau,1-\tau)$. $c_\tau=\max(\tau,1-\tau)$.

**Likelihood conditions.**
- A and B: there are fixed $L>0$, $\underline f>0$, $\overline f<\infty$ with $\underline f\lvert z\rvert\le\lvert F_i(\theta^*_i+z)-F_i(\theta^*_i)\rvert\le\overline f\lvert z\rvert$ for all $n$, all $i$ and all $\lvert z\rvert\le L$, where $F_i$ is the distribution function of $y_i$.
- $\rho_\tau(x)=x(\tau-\mathbf 1\{x<0\})$: the check loss. $\sigma_0>0$: the fixed working scale.
- $Q_*=\sigma_0^{-1}\sum_{i=1}^n\rho_\tau(y_i-\theta^*_i)$: the check loss of the data at the truth, in units of $\sigma_0$.
- (T)$(H,t)$: for a level $H\in[0,\infty)$ and a sequence $t=(t_n)$ in $[0,\infty)$ with $t_n\to0$, $\mathbb P(Q_*>Hn)\le t_n$ for every $n>r$.
- $d_n=n^{1/(2r)}=n^{1/6}$. $p=1+\tfrac1{2r}=\tfrac76$.
- $m_2$: a bound on $\sup_{i,n}\mathbb E Z_i^2$. $J=(\sqrt{m_2}/\sigma_0)^p$.
- $m(u)=\mathbb E\rho_\tau(\varepsilon_u-q_\tau(u))$, with $\varepsilon_u\sim F_u$: the mean check loss at $u$. $\mu_n=n^{-1}\sum_{i\le n}m(u_i)$. $h_\tau=\int_0^1m(u)\,du=\lim_n\mu_n$. $\overline m_\tau=\sup_um(u)$. $v$: a bound on $\sup_{i,n}\mathrm{Var}\,\rho_\tau(Z_i)$.

**Prior conditions.**
- $\lambda_{\rm raw}$: the raw penalty. $\lambda=\sigma_0\lambda_{\rm raw}$: the unit-scale penalty. $G_n$: the prior law of $\lambda$.
- $\kappa>0$: a fixed constant. $\ell_n=\kappa n^{r-1/2}$: the rate-level penalty. $p_n=G_n((0,\ell_n))$.
- $\Lambda0$: for every $n>r$, $G_n$ is a probability law on $(0,\infty)$ that does not depend on the data.
- $\Lambda1$: there are fixed $\kappa'\ge\kappa$, $B_1\ge0$ and $n_1$ with $G_n([\ell_n,\kappa'n^{r-1/2}])\ge\exp(-B_1d_n)$ for every $n\ge n_1$.
- **Lower-tail condition at level $H$** (PA: $\Lambda3\mathrm S(H)$): there are $C_R<\infty$ and $n_S$ with $p_n\exp\{Hn+D_0d_n\}\le C_R/d_n$ for every $n\ge n_S$. $D_0=B_1+4C_DC_1'>0$ is the explicit constant of PA l.171–179; it depends on $\kappa$, $\kappa'$, $B_1$ and on the unit-scale margins and radius.
- **Its strong form** (PA: $\Lambda3\mathrm S^\infty$): $-\log p_n/n\to\infty$, with $-\log0=\infty$.
- **Class-free form** (PA Lemma 2(f)): if $(-\log p_n-Hn)/d_n\to\infty$, the condition at level $H$ holds with $C_R=1/e$.
- $b(\kappa)=\liminf_n(-\log p_n)/n$: the exponent of the mass below $\ell_n$.
- $\psi(x)=x-1-\log x$. $\psi(\tfrac12)=\log2-\tfrac12=0.1931$. $\psi(2)=1-\log2=0.3069$. Logarithms are natural.
- $a_n=n\log(en)$.
- **P5:** $G_n=\mathrm{Gamma}(a_n,\,a_n/(2\ell_n))$ (shape, rate); mean $2\ell_n$.
- **P6:** the ramp-Pareto law with density $g_n(\lambda)=\dfrac{a_n\alpha}{a_n+\alpha}\,\dfrac1\lambda\,\min\Bigl\{\bigl(\tfrac{\lambda}{\varrho_n}\bigr)^{a_n},\bigl(\tfrac{\lambda}{\varrho_n}\bigr)^{-\alpha}\Bigr\}$, knee $\varrho_n=2\ell_n$, $\alpha=1$.
- **Linear-shape Gamma:** $G_n=\mathrm{Gamma}(c_an,\,c_an/(2\ell_n))$ with a fixed $c_a>0$; mean $2\ell_n$.

---

## 3. Justifications

### 3.1 Truth class

**The analytic radius.** For $Q\in C^3[0,1]$ and $\theta^*_i=Q(i/n)$ (AX `lem:V`),
$$V^*=n^2\lVert D^{(3)}\theta^*\rVert_1\ \le\ \int_0^1\lvert Q'''\rvert\ \le\ \int_0^1\lvert f'''\rvert+\int_0^1\lvert q_\tau'''\rvert\qquad\text{for every }n>3,$$
and $V^*$ tends to the first integral as $n\to\infty$.
- Signal: $\int_0^1\lvert f_{\rm VS}'''\rvert\le7302.2$; $\int_0^1\lvert f_{\rm S}'''\rvert=16\pi^2=157.914$.
- Gaussian noise: $q_\tau(u)=z_\tau(1+u^2)/4$ is quadratic, so it adds $0$ at every $\tau$ and $n$.
- Beta noise: the addend $c_{\rm B}(\tau)=\int_0^1\lvert q_\tau'''\rvert$ has a closed form (AX l.287–292); it is at most $45.20$ over the eleven levels (largest at the median).
- Mixed-normal noise: the addend is at most $c_{\rm M}(\tau)$ of AX `lem:q3`: $1.52$ at the median, $1075$ over the eleven levels. This bound is crude; the paper's numerical estimate of the addend is $0.17$ to $1.22$ (PAPER l.79). A sharp certified value is open in AX. It is not needed: the assumption asks only for a finite radius.

| Signal | Noise | Certified $\overline V$, all eleven $\tau$, every $n>3$ | PAPER, $n=500$ | PAPER, $n=16{,}000$ |
|---|---|---|---|---|
| VS | Gaussian | $7302.2$ | $7275.6$ | $7282.8$ |
| VS | Beta | $7347.4$ | $7282.9$–$7310.8$ | $7290.6$–$7319.5$ |
| VS | mixed normal | $8378$ ($7303.8$ at the median) | $7275.5$–$7275.9$ | $7282.7$–$7283.1$ |
| S | Gaussian | $16\pi^2\le157.92$ | $156.4$ | $157.9$ |
| S | Beta | $203.2$ | $141.8$–$177.1$ | $143.5$–$179.2$ |
| S | mixed normal | $1233$ ($159.5$ at the median) | $156.3$–$156.6$ | $157.8$–$158.1$ |

The PAPER columns are ranges over the eleven levels. One radius, $\overline V=8378$, serves all 66 cells. In unit-scale coordinates the radius is $\overline V/\sigma_0$.

**DC1** (Gaussian, $\tau=0.5$; deterministic): $V^*$ for VS is $7254.6$, $7275.6$, $7280.9$, $7282.2$, $7282.6$, $7282.7$, $7282.8$, $7282.8$ at $n=250$, $500$, $1000$, $2000$, $4000$, $8000$, $16{,}000$, $64{,}000$; for S it is $154.92$, $156.42$, $157.17$, $157.54$, $157.73$, $157.82$, $157.87$, $157.90$. Both sequences increase and stay below the radius. DC1 matches the paper's table to the printed digit at $n=500$ and $16{,}000$. Do not quote DC1's entries at $n=256{,}000$ (Section 5, W3).

### 3.2 Assumptions A and B

Write $c$ for any chord slope $\lvert F_u(q_\tau(u)+z)-\tau\rvert/\lvert z\rvert$ with $0<\lvert z\rvert\le L=0.1$. AX `lem:elem` gives, for every $u\in[0,1]$ and every $\tau$:

| Noise | $\underline f$ | $\overline f$ |
|---|---|---|
| Gaussian | $2\varphi(\lvert z_\tau\rvert+0.4)$ | $4\varphi(0)\le1.596$ |
| Beta | $\min\{1-\tau,\,10\tau\}$ | $11$ |
| mixed normal | $\sqrt2\,\varphi(\lvert z_\tau\rvert+0.7072)$ | $\pi^{-1/2}\le0.5642$ |

These prove A and B in all 33 pairs of family and level. The Beta bound covers chords that cross an end of the support. Sharper certified constants are in AX Table 3 (exact for Gaussian and Beta, and for the mixed-normal $\overline f$). At the median they are $(\underline f,\overline f)=(0.792,1.596)$, $(1.000,8.19)$ and $(0.539,0.565)$ for Gaussian, Beta and mixed normal. For $y/\sigma_0$ the constants are $(L/\sigma_0,\sigma_0\underline f,\sigma_0\overline f)$.

### 3.3 The tail condition (T)$(H,t)$ at a fixed $\sigma_0$

**Primary pairs** (AX `cor:T`).

| Noise | $m_2$ | $H$ | $t_n$ |
|---|---|---|---|
| Gaussian | $(1+z_\tau^2)/4$ | $1+\sqrt{m_2}/\sigma_0$ | $2J\,n^{-1/(2r)}$ |
| mixed normal | $\tfrac12+(0.4+\lvert z_\tau\rvert/\sqrt2)^2$ | $1+\sqrt{m_2}/\sigma_0$ | $2J\,n^{-1/(2r)}$ |
| Beta | not needed: $\lvert Z_i\rvert\le1$ | $c_\tau/\sigma_0$ | $0$ |

For the normal families $\sup_{i,n}\mathbb E\lvert Z_i\rvert^p\le m_2^{p/2}$ and PA Lemma 4(b) applies; for Beta, PA Lemma 4(c). The values of $\sqrt{m_2}$ by level are in AX Table 5.

**Sharper pairs** (AX `prop:sharp`(a)). For any $\epsilon>0$, by Chebyshev's inequality,
$$H=\frac{\overline m_\tau+\epsilon}{\sigma_0},\qquad t_n=\frac{v}{\epsilon^2n}.$$

| Noise | $\overline m_\tau$ | $v$ |
|---|---|---|
| Gaussian | $\varphi(z_\tau)/2$ | $c_\tau^2m_2$ |
| mixed normal | at most $0.7072\,\varphi(z_\tau)+0.0223$ | $c_\tau^2m_2$ |
| Beta | at most $\tfrac{11}{12}\tau(1-\tau)$ | $\tfrac14\tau^2(1-\tau)^{2/11}$ |

Beta also has the sure pair $H=\tau(1-\tau)^{1/11}/\sigma_0$, $t_n=0$ (AX l.418). A third option for the normal families replaces $m_2^{p/2}$ by the exact moment $K=\sup_{i,n}\mathbb E\lvert Z_i\rvert^p$ in the primary pair (AX l.386–391); at the Gaussian median $K\le0.3609$.

**The admissible range.** (T)$(H,t)$ holds with some sequence $t_n\to0$ if and only if $H>h_\tau/\sigma_0$ (AX `prop:sharp`; Table 8 l.548):
- for $H>h_\tau/\sigma_0$ put $\epsilon_0=(H\sigma_0-h_\tau)/2$; then $t_n=v/(\epsilon_0^2n)$ from some $N_0$ on, and $t_n=1$ before;
- for $H<h_\tau/\sigma_0$ the exceedance probability tends to $1$;
- at $H=h_\tau/\sigma_0$ it tends to $\tfrac12$ (Lyapunov's central limit theorem).

Values of $h_\tau$: Gaussian $h_\tau=\varphi(z_\tau)/3$, that is $0.13298$, $0.10593$, $0.05850$, $0.04476$, $0.03438$, $0.02872$, $0.02268$, $0.01614$, $0.00888$ at $a_\tau=0.5$, $0.25$, $0.10$, $0.07$, $0.05$, $0.04$, $0.03$, $0.02$, $0.01$. Mixed normal: $0.6782\,\varphi(z_\tau)\le h_\tau\le0.7072\,\varphi(z_\tau)+0.0223$. Beta: $h_\tau\le\tfrac{11}{12}\tau(1-\tau)$. The last two have no closed form (optional job J1).

**Worked example** (Gaussian, $\tau=0.5$, $\sigma_0=0.15$; AX l.423): the boundary is $h_\tau/\sigma_0=0.8865$; the primary pair is $H=4.334$, $t_n=8.15\,n^{-1/6}$; the exact-moment pair has $H=3.783$; the sharper pair with $\epsilon=0.1$ is $H=1.997$, $t_n=6.25/n$.

**Which pair to print.** Both are valid. The primary pair is simple, but in the normal families its level is never below $1$ and its $t_n$ is below $1$ only for $n>(2J)^{2r}$; in the example that is $n>2.93\times10^5$. The sharper pair has $t_n=O(1/n)$, below the rate term of Theorem 2. Print the sharper pair beside the primary one (see also Section 3.6, last item).

**DC1** (Gaussian, $\tau=0.5$, $\sigma_0=0.15$, $1000$ noise draws per $n$; a display, not a proof).

| $n$ | mean of $Q_*/n$ | frequency of $Q_*/n>0.900$ | $>0.933$ | $>1.000$ |
|---|---|---|---|---|
| $250$ | $0.8917$ | $0.413$ | $0.173$ | $0.006$ |
| $500$ | $0.8904$ | $0.395$ | $0.077$ | $0.001$ |
| $1000$ | $0.8873$ | $0.279$ | $0.020$ | $0.000$ |
| $2000$ | $0.8867$ | $0.196$ | $0.002$ | $0.000$ |
| $4000$ | $0.8868$ | $0.114$ | $0.000$ | $0.000$ |
| $8000$ | $0.8867$ | $0.045$ | $0.000$ | $0.000$ |
| $16{,}000$ | $0.8865$ | $0.009$ | $0.000$ | $0.000$ |

The mean settles at the proved boundary $0.8865$, and the frequencies fall to zero at three levels just above it. The numbers agree with the analysis: the exact mean $\mu_n/\sigma_0$ is $0.8879$ at $n=250$ and $0.8865$ at $n=16{,}000$; the standard deviation of $Q_*/n$ in raw units is $0.10295/\sqrt n$, that is $0.00651$ and $0.00081$ against DC1's $0.00650$ and $0.00081$; and at the level $1.000$ Chebyshev's bound $221/n$ lies above every observed frequency. DC1 covers no other family and no other level, and it does not test the primary pair or A and B.

### 3.4 Side remark: (M) and a learned scale

(M) is the condition $\mathbb P\bigl(n^{-1}\sum_i\rho_\tau(y_i-\theta^*_i)>H_M\bigr)\le C_Hn^{-1/(2r)}$ for every $n$, with fixed $H_M$, $C_H$, in the original units. It holds in all 66 cells (AX `cor:M`, l.433–436), and it implies (T)$(H_M/\sigma_0,\,C_H/d_n)$ at every fixed $\sigma_0$ (PA Lemma 4(a)). It is the data condition of the learned-scale corollary T11 `cor:A1L`, which needs the support condition of Theorem 1. So it covers neither P5 nor P6 (Section 4).

### 3.5 What generalises beyond the exact designs

- *Truth.* AX `lem:V` holds for every order $r\ge1$, every $n>r$ and every $Q\in C^r[0,1]$ on the equally spaced grid.
- *A and B.* They hold whenever the noise densities are bounded above and away from zero near the quantile, uniformly over the design; a chord that crosses an end of a bounded support can be handled directly, as for Beta noise. No moment is needed.
- *(T).* PA Lemma 4 is free of the design: a bound on $\sup_{i,n}\mathbb E\lvert Z_i\rvert^p$ gives a pair with $t_n=O(n^{-1/(2r)})$; bounded errors give $t_n=0$; uniformly integrable check losses with a common mean bound give some $t_n\to0$ with no rate. AX `prop:sharp`(a)–(c) is also free of the design: with independent errors and check-loss variances at most $v$, every $H>\limsup_n\mu_n/\sigma_0$ is admissible with $t_n=O(1/n)$, and no $H<\liminf_n\mu_n/\sigma_0$ is. Only the exclusion of the boundary level uses the three designs.
- *What does not carry over.* (T) is not implied by A and B. Errors with no finite mean check loss (Cauchy, for instance) satisfy A and B, yet $Q_*/n$ is not bounded in probability, so no level is admissible; Theorem 1 (support condition) still applies to them. This Cauchy remark is a standard fact and is not in a reviewed source.
- *Uniformity.* A bound that is uniform over several laws needs common margins, a common radius and the same pair $(H,t)$.

### 3.6 P5

Let $Y=\lambda\,a_n/(2\ell_n)\sim\mathrm{Gamma}(a_n,1)$. Then $\lambda<\ell_n$ iff $Y<a_n/2$, and $\lambda\le4\ell_n$ iff $Y\le2a_n$. The Chernoff bounds for the Gamma law are $\mathbb P(Y\le a_nx)\le e^{-a_n\psi(x)}$ for $x<1$ and $\mathbb P(Y\ge a_nx)\le e^{-a_n\psi(x)}$ for $x>1$.

- **$\Lambda0$.** The parameters depend only on $n$, $k$ and $\kappa$.
- **$\Lambda1$.** $G_n([\ell_n,4\ell_n])\ge1-e^{-a_n\psi(1/2)}-e^{-a_n\psi(2)}$. For $n\ge4$: $a_n\ge4\log(4e)=9.55>8$ and $8\psi(\tfrac12)=1.545>\log4$, so each exponential is below $\tfrac14$ and the mass is at least $\tfrac12\ge e^{-(\log2)d_n}$, because $d_n\ge1$. Hence $(\kappa',B_1,n_1)=(4\kappa,\log2,4)$. (For other orders $k\ge1$ the same triple holds with $n_1=r+1$: at $n=3$ the mass is at least $0.5587$.)
- **Strong form.** $p_n\le e^{-\psi(1/2)\,n\log(en)}$, so $-\log p_n/n\ge0.193\log(en)\to\infty$. The bound is two-sided: $-\log p_n=\psi(\tfrac12)\,n\log(en)+O(\log n)$ (PA `lem:gamlow`).
- **At level $H$.** For every fixed $H<\infty$,
$$\frac{-\log p_n-Hn}{d_n}\ \ge\ n^{1-1/(2r)}\bigl\{\psi(\tfrac12)\log(en)-H\bigr\}\ \longrightarrow\ \infty,$$
so the class-free form gives the condition at level $H$ with $C_R=1/e$. PA Lemma 2(e) gives it with $C_R=1$.
- **The onset grows fast with $H$.** By PA `prop:v5`(f), with $C_R=1$ the condition at level $H$ cannot start before $n=\exp\{(H-1.117)/\psi(\tfrac12)-1\}$. In the worked example of Section 3.3 this is about $6.3\times10^6$ at the primary level $H=4.333$, and about $35$ at the sharper level $H=1.997$. So for P5 the primary pair says nothing at practical $n$.

### 3.7 P6 ($\alpha=1$)

All masses are exact integrals of $g_n$.
- **$\Lambda0$.** $\int_0^{\varrho_n}\lambda^{-1}(\lambda/\varrho_n)^{a_n}d\lambda=1/a_n$ and $\int_{\varrho_n}^\infty\lambda^{-1}(\lambda/\varrho_n)^{-1}d\lambda=1$, so $g_n$ integrates to one; the parameters are data-free.
- **$\Lambda1$.** $G_n([\ell_n,4\ell_n])\ge G_n([\varrho_n,2\varrho_n])=\dfrac{a_n}{2(a_n+1)}\ge\dfrac14$ for $a_n\ge1$, and $\tfrac14\ge e^{-(\log4)d_n}$. Hence $(\kappa',B_1,n_1)=(4\kappa,\log4,4)$. A sharper value: the exact mass is $\tfrac12+(\tfrac12-2^{-a_n})/(a_n+1)>\tfrac12$, which gives $B_1=\log2$.
- **Strong form.** $p_n=\dfrac{2^{-a_n}}{a_n+1}$ exactly, so $-\log p_n=a_n\log2+\log(a_n+1)\ge(\log2)\,n\log(en)$.
- **At level $H$.** $(-\log p_n-Hn)/d_n\ge n^{1-1/(2r)}\{(\log2)\log(en)-H\}\to\infty$ for every fixed $H<\infty$.
- **A difference from P5.** The window mass of P6 tends to $\tfrac12$, not to $1$: the prior keeps a Pareto tail above the knee.

**A common triple.** $(\kappa',B_1,n_1)=(4\kappa,\log4,4)$ serves both P5 and P6.

### 3.8 The linear-shape Gamma: the "at level $H$" example

- **$\Lambda0$ and $\Lambda1$.** As for P5 with $a_n=c_an$: once $c_an\,\psi(\tfrac12)\ge\log4$ the window mass is at least $\tfrac12$, so $(\kappa',B_1,n_1)=(4\kappa,\log2,\max\{4,\lceil\log4/(c_a\psi(\tfrac12))\rceil\})$; note $\log4/\psi(\tfrac12)=7.18$.
- **The exponent is finite.** For $c_an\ge4$ (PA `lem:gamlow`), with $c_\Gamma=\sqrt{2/\pi}\,e^{-2-1/48}$,
$$\psi(\tfrac12)\,c_an\ \le\ -\log p_n\ \le\ \psi(\tfrac12)\,c_an+\tfrac12\log(c_an)+\log(1/c_\Gamma),$$
so $-\log p_n/n\to b(\kappa)=c_a\psi(\tfrac12)=0.1931\,c_a$. The strong form fails.
- **$H<c_a\psi(\tfrac12)$: the condition holds.** The class-free quotient is at least $(c_a\psi(\tfrac12)-H)\,n/d_n\to\infty$.
- **$H>c_a\psi(\tfrac12)$: it fails**, for every choice of $(\kappa',B_1,C_R,n_S)$ (PA `prop:three`(a)).
- **$H=c_a\psi(\tfrac12)$: it fails.** The condition would need $-\log p_n\ge Hn+D_0d_n+\log d_n-\log C_R$ for all large $n$. The display above leaves at most $\tfrac12\log(c_an)+\log(1/c_\Gamma)$ above $Hn$, while $D_0>0$ and $d_n/\log n\to\infty$. (For a general prior the exponent alone does not decide this case, PA `prop:three`(b); for this Gamma the two-sided bound does.)
- **What the example shows.** Theorem 2 applies to this prior only on the noise classes whose level is below $c_a\psi(\tfrac12)$: the guarantee is conditional on the class. P5 removes the restriction by letting the shape grow faster than $n$.
- **On our designs.** The levels usable for both (T) and the prior are $h_\tau/\sigma_0<H<c_a\psi(\tfrac12)$. The interval is non-empty iff $c_a\psi(\tfrac12)>h_\tau/\sigma_0$; for Gaussian noise this is $c_a>1.726\,\varphi(z_\tau)/\sigma_0$. At the Gaussian median: $c_a>0.689$ at $\sigma_0=1$ (for instance $c_a=1$, $H=0.16$, since $0.1330<0.16<0.1931$) and $c_a>4.59$ at $\sigma_0=0.15$ (so $c_a=1$ is not covered there).
- **Cautions.** This prior is an example, not a menu item, and $c_a$ has no ruled default. The exponent refers to the analysis level $\ell_n$, half the mean. Two related statements in PA are deferred and unreviewed and must not be used (PA l.768–779, items 1 and 2).

### 3.9 The unit-scale conversion

Theorem 2 is stated for $G_n$, the law of $\lambda=\sigma_0\lambda_{\rm raw}$. If $\lambda_{\rm raw}$ follows P5, P6 or the linear-shape Gamma with constant $\kappa_{\rm raw}$, then $\lambda$ follows the same law with $\kappa=\sigma_0\kappa_{\rm raw}$ and the same $a_n$, $\alpha$, $c_a$, because each is a scale family in $\lambda/\ell_n$. Sections 3.6 to 3.8 hold for every fixed $\kappa>0$. The product default is $\kappa_{\rm raw}=10^{-4}$.

### 3.10 Where each assumption enters the proof of Theorem 2

- $\Lambda0$ and $\Lambda1$: the prior conditioned on $\lambda\ge\ell_n$ keeps both, so Theorem 1 (support condition) applies to it, with A, B and $V^*\le\overline V$ (PA l.306–310).
- $\Lambda0$ alone: for every data vector the evidence of the penalties below $\ell_n$ is at most $p_n\,r!\,V_r\,a_\tau^{-r}e^{Q_*}$, where $V_r$ is the volume of the unit ball of $\mathbb R^r$ (PA `lem:ev`, l.243–259; l.322–325).
- $\Lambda1$, A, B and $V^*\le\overline V$: the lower bound on the total evidence (PA l.312–320).
- (T)$(H,t)$: on $\{Q_*\le Hn\}$, and on the event where the lower bound on the total evidence holds, the posterior mass of the penalties below $\ell_n$ is at most a constant times $p_n\exp\{Hn+D_0d_n\}$. The first event fails with probability at most $t_n$, the second with probability of order $1/d_n$ (PA l.327–336).
- The lower-tail condition **at the same level $H$**: it makes that ratio at most $C_R/d_n$.

The triples of Sections 3.6 to 3.8 certify $\Lambda1$ only. The sample size $n_0(H)$ from which Theorem 2 holds is separate and is not a number: $D_0$ contains constants of T11 that are not evaluated (T11 l.1157).

---

## 4. GAP list and ED jobs

**G1. A learned scale with P5 or P6.**
- *What is missing.* Theorem 2 is a statement at one fixed $\sigma_0$. With $\sigma$ learned and P5 or P6, no theorem applies: PA labels it OPEN (l.686), and the learned-scale corollary needs the support condition.
- *Standing.* Felipe accepted it as a type-1 gap (`hq/OWNER_RULES.md`, rule E32). The document should state it.
- *ED job.* None. It is a theory item.

**No other gap.** In the fixed-scale setting every assumption has a proof.

**ED jobs: none required.** Three optional jobs would add numbers the writer may want; no status depends on them.

- **J1 (optional): the admissible range as numbers.** For the three families and the eleven levels, compute $h_\tau=\int_0^1m(u)\,du$ and $\overline m_\tau=\max_{u\in[0,1]}m(u)$, with $m(u)=s(u)\varphi(z_\tau)$ (Gaussian); $m(u)=2\delta u(1-u)\{\Phi(\tfrac{q+\delta}{\varsigma})-\Phi(\tfrac{q-\delta}{\varsigma})\}+\varsigma^2f_u(q)$, $q=q_\tau(u)$ found by root-finding on $F_u(q)=\tau$ and $f_u$ the mixture density (mixed normal); $m(u)=(1-\tau)\,q\,b/(b+1)$ with $b=11-10u$, $q=1-(1-\tau)^{1/b}$ (Beta). Adaptive quadrature, relative tolerance $10^{-10}$; a grid of $10^5$ points for the maximum. Print six significant digits and $h_\tau/\sigma_0$ at $\sigma_0=1$ and $0.15$. Checks: Gaussian $h_\tau=\varphi(z_\tau)/3$, $\overline m_\tau=\varphi(z_\tau)/2$; mixed normal inside $[0.6782\,\varphi(z_\tau),\,0.7072\,\varphi(z_\tau)+0.0223]$; Beta below $\tfrac{11}{12}\tau(1-\tau)$. Deterministic; one CPU; seconds.
- **J2 (optional): DC1 for the other cells.** Rerun part (2) of `dc1.R` with `noise_id` in `Normal`, `Beta`, `Mixed` and all eleven $\tau$: $n\in\{250,500,1000,2000,4000,8000,16000\}$, $1000$ draws per $n$ (seeds 100001–101000), $\sigma_0=0.15$ and raw units. Report mean, sd, q95, q99 and max of $Q_*/n$, and the exceedance frequencies at $1.02$, $1.05$ and $1.13$ times $h_\tau/\sigma_0$ (from J1) and at $(\overline m_\tau+0.1)/\sigma_0$. Rerun part (1) for all 66 cells at the same $n$ and print $V^*$ beside the radius of Section 3.1.
- **J3 (optional): a sharper mixed-normal radius.** For the eleven $\tau$, evaluate $q_\tau'''$ from the implicit identity of AX l.309 at the $N=10^5$ midpoints $u_j$, and report $N^{-1}\sum_j\lvert q_\tau'''(u_j)\rvert+\tilde m_4/(4N)$, with $\tilde m_4$ the bound of AX l.486. This is an upper bound for $c_{\rm M}(\tau)$ up to floating-point error.

---

## 5. Notes for the writer

- **W1. Cite `APPX1_FINAL.tex`.** It is signed off (commit `f648ec7`). The brief v1.2 and the W11 matrix were written before that and still call it "pre-review" or "not landed"; their line numbers up to l.527 agree with the final file.
- **W2. Margin constants.** Do not quote them from the paper's `tab:ass:margins`: 23 printed entries are on the non-admissible side of the exact constant (AX Table 3). Use AX Table 3 or the elementary constants of Section 3.2.
- **W3. One DC1 entry to leave out.** For S at $n=256{,}000$ DC1 prints $V^*=157.92$, above the proved bound $16\pi^2=157.914$. This is rounding error in the third differences; DC1 itself reports cancellation at that $n$ for VS. Quote DC1 only for $n\le64{,}000$. DC1's "limit" row ($7287.0$, $157.83$) is a finite-difference estimate, not the analytic limit.
- **W4. DC1's figure.** The title of the right panel of `dc1_plots.pdf` is clipped and reads "M = 100"; the run used $1000$ draws. Do not reuse the figure as it is.
- **W5. One value of $C_R$.** The strong form gives $C_R=1$, the class-free form $C_R=1/e$. Both are valid; use one throughout, since $C_-$ and $n_S$ change with it.
- **W6. $n_1$ is not $n_0$.** $n_1=4$ is the onset of $\Lambda1$ only.
- **W7. Scope sentences.** The checks are for one level $\tau$ at a time and say nothing about the joint fit. A hypothesis that holds says nothing about the sample size from which the theorem's bound applies. The paper's current fits (a fixed Gamma prior that is not truncated below, with $\sigma$ learned) are covered by neither Theorem 1 nor Theorem 2 (AX l.457, l.495).
- **W8. One $\sigma_0$ for all $n$.** The theorem fixes one $\sigma_0$. The SF pilots use one value per sample size ($0.133031$ at $n=1000$, $0.132993$ at $n=4000$); each size is its own fixed-scale comparison (AX l.128).
- **W9. Numbering.** "Theorem 1" and "Theorem 2" are the T21 names; in the paper as it stands Theorem 2 is the result for several levels (AX l.510). PA's Lemma 2 is `lem:forms` and its Lemma 4 is `lem:T`.
- **W10. A rounding point.** AX Table 2 (l.120) prints $0.1329$ for $h_\tau/\sigma_0$ at $\sigma_0=1$; print $0.1330$, because the admissible levels are those above $h_\tau/\sigma_0=0.13298$.

---

## 6. Provenance of what is new in this dossier

Everything else is copied from a signed-off source at the lines given.

| Item | Where | Derived by | Standing |
|---|---|---|---|
| Explicit triples $(\kappa',B_1,n_1)$ for P5, P6 and the linear-shape Gamma | 3.6, 3.7, 3.8 | both auditors, blind | one line of arithmetic from a sourced bound; not printed in any source |
| The linear-shape Gamma fails at $H=c_a\psi(\tfrac12)$ | 3.8 | both auditors, blind, by the same deduction | new in this audit; not council-checked |
| Thresholds on $c_a$ and the example $c_a=1$, $H=0.16$ | 3.8 | Fable (thresholds), Astra (example); they agree | hand arithmetic |
| The sharper window mass of P6, $B_1=\log2$; the value $0.5587$ at $n=3$ for P5 | 3.6, 3.7 | Fable only | hand arithmetic; optional |
| The onset figures $6.3\times10^6$ and $35$ for P5 | 3.6 | Fable only | hand arithmetic from PA `prop:v5`(f) |
| The list of Gaussian $h_\tau$ | 3.3 | Fable only | divisions of the $\varphi(z_\tau)$ of AX l.247 |
| The DC1 cross-checks (mean, standard deviation, Chebyshev) | 3.3 | Fable only | hand arithmetic |
| The Cauchy remark | 3.5 | Fable only | standard fact, not sourced |
| The rounding diagnosis of DC1's $157.92$ | W3 | Fable only | the bound is proved; the cause is an order-of-magnitude estimate |
