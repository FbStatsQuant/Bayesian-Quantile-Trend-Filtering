# T33 / R-T1: review of the proof of Theorem 1 (`thm:contraction`)

- **Paper version:** commit `cd4a9e9`, read only through `git show cd4a9e9:paper/sections/<file>`. All line numbers are at `cd4a9e9`.
- **Reviewed:** `theory.tex` §3.1–3.3 (l.14–94); `appendix_theory.tex` A.1–A.11 (l.27–628) and A.13 (l.869–889). `methodology.tex` was read only to check the model definitions the theorem refers to (`eq:prior_theta` l.19, `eq:hyperpriors` l.26, `eq:ald` l.36).
- **Not opened:** any earlier review, council, judge, sweep or check file; the other reviewer's output. The two permitted references (W16, T21) were not needed and were not opened either: every step below was re-derived from the paper's own text.
- **Tools:** none beyond reading. No interpreter, no LaTeX compile.

## Verdict

**Theorem 1 is correct as stated and as proved.** I re-derived every lemma, the proposition and the main proof, including every constant and threshold, and found no ERROR and no GAP. The findings are 2 PRECISION and 6 NIT; none affects the validity of the theorem, and no change is required for correctness.

| Class | Count |
|---|---|
| ERROR | 0 |
| GAP | 0 |
| PRECISION | 2 |
| NIT | 6 |

## Findings

### T1-01 — PRECISION — Theorem 1 is asymptotic, and the paper says so only for Theorem 2
- **Location:** `theory.tex` l.80 (paragraph after the theorem) and l.150 (§3.5); the source is `appendix_theory.tex` l.454 (Lemma `pf:lem:local`, the event).
- **What:** the threshold $n_L$ must make $\E G_{K_n}\le(\fl/8)n\rho_n^2$, i.e. $J_n+r\le\{\fl/(32(1+2^rc_F))\}^2\,n\rho_n^2$. Since $J_n\ge(4/\kappa)^{1/r}n^{2/(2r+1)}$ and $n\rho_n^2=n^{2/(2r+1)}\log n$, the proof needs
  $$\log n\ \ge\ (4/\kappa)^{1/r}\,\{32(1+2^rc_F)/\fl\}^2$$
  (in the rescaled constants, $\kappa\to\sigma_0\kappa$, $\fl\to\sigma_0\fl$). At the defaults $k=2$ ($r=3$, $c_\infty=90$, $c_F=\sqrt3\cdot90$), $\kappa=10^{-4}$, $\sigma_0=1$ this is $\log n\gtrsim5\times10^{10}/\fl^2$ (my arithmetic, by hand). This is the $n_0$ that *this proof* delivers, not a lower bound on the true threshold.
- **Why it matters:** the theorem is true, but §3.3 says nothing about the size of $n_0$, while §3.5 (l.150) says the theorems "cover the penalty as the samplers treat it" at $\kappa=10^{-4}$. The Scope remark (l.145) makes the asymptotic caveat for Theorem 2 only. A referee will ask for the same caveat on Theorem 1.
- **Proposed fix:** add after l.80, e.g.: "Theorem~\ref{thm:contraction} is asymptotic: the sample size $n_0$ that the proof provides increases rapidly as $\kappa$ decreases, through the localization step, and the theorem does not describe the posterior at smaller sample sizes."

### T1-02 — PRECISION — "The conditions involve $n$ and $k$ only"
- **Location:** `theory.tex` l.64, last sentence.
- **What:** the conditions also involve the constants $\kappa$, $\kappa'$, $B_1$, $n_1$. The intended (and true) claim is the second half: they do not involve $\Vb$ or the constants of Assumptions A and B.
- **Proposed fix:** "The conditions involve $n$, $k$ and the constants $\kappa$, $\kappa'$, $B_1$ and $n_1$; they do not involve $\Vb$ or the constants of Assumptions~\ref{ass:A} and~\ref{ass:B}."

### T1-03 — NIT — "the $\tau$-quantile" before uniqueness
- **Location:** `theory.tex` l.16; compare `appendix_theory.tex` l.192, which correctly says "a $\tau$-quantile".
- **What:** uniqueness of $\thetas_i$ follows from Assumption A (strict growth at $\thetas_i$), stated later. Harmless.
- **Proposed fix (optional):** at l.39 append "In particular the $\tau$-quantile $\thetas_i$ is unique."

### T1-04 — NIT — overloaded symbols
- **Location:** A.1 fixes $x=4ne_o^2$ (l.77), $t=S^\top(I-P_J)\zeta$ (l.63), $h=\lceil m/J\rceil$ (l.63), $W$ (l.100). The same letters are reused with other meanings: $x$ in Lemma `pf:lem:jc` (l.319, a free $x>0$ in a *statement*), in the proof of `pf:lem:sb` (l.251), in `pf:lem:F` (l.228) and `pf:lem:interp` (l.403, $x^{*}$); $t$ as a real argument throughout A.4 and as $t(\delta)$, $\bar t$ in `pf:lem:local`; $h\in\R^m$ in `pf:lem:qshift` (l.255); $K$ as a constant (`pf:lem:qshift`), a set (`pf:lem:conc`), $K(\rho,T)$, $K_\varrho$, $K^{(j)}$; $W$ as $(I-P_J)S$ in `pf:lem:score` (l.498) and as a window in `pf:lem:interp`; $\xi$ as Rademacher signs (l.388, l.411) and as a threshold (l.502); $a_j$ as columns of $A$, window offsets (l.286) and shell levels (l.594); $\varepsilon=2e_o$ (l.352) next to $\en$.
- **Why:** every use is locally defined and I found no place where the clash changes the meaning; A.1 l.29 covers local symbols. The one a reader trips on is the free $x$ in the statement of `pf:lem:jc`.
- **Proposed fix (optional):** in `pf:lem:jc` and its proof rename $x\to z$ (it is applied at $z=x$ in l.379); in `pf:lem:qshift` rename the shift $h\to\eta$.

### T1-05 — NIT — $C_2$ is not quantified in Lemma `pf:lem:jc`
- **Location:** `appendix_theory.tex` l.319.
- **Proposed fix:** "Let $W'\subset(0,\infty)$ be a Borel set, $x>0$, $C_2>0$, and $\mathcal G\subset\R^n$ …".

### T1-06 — NIT — $A_0$ carries three unused terms
- **Location:** `appendix_theory.tex` l.555.
- **What:** the proof uses only $A_0\ge q$ (l.557, l.598). The entries $r$, $2$, $c_{\op}^{1/r}$ are never used in A.11, and $A_0$ does not occur in A.12 (lines 100 and 555–598 are its only occurrences). They are harmless: they only enlarge $M_1$.
- **Proposed fix (optional):** "Let $A_0=q$"; then at l.563 "$A_0$ only on $(\kappa,\kappa')$". If changed, $M$ changes value, so leave it if any text quotes the constant.

### T1-07 — NIT — \eqref{pf:eq:out} does not need $\Omega_E$
- **Location:** `appendix_theory.tex` l.570 ("we get on $\Omega_E\cap\Omega_G$").
- **What:** $d_n$ is deterministic, so \eqref{pf:eq:out} holds on $\Omega_G$ alone; $\Omega_E$ enters only when $d_n$ is used as a lower bound for the denominator (assembly, l.617). The statement as written is true, only weaker than what is shown.
- **Proposed fix (optional):** "we get on $\Omega_G$".

### T1-08 — NIT — sign convention of $D$
- **Location:** `appendix_theory.tex` l.167 ("$D$ is the $r$-th forward difference") against `methodology.tex` l.17 ("the difference operator of order $k+1$", no formula).
- **What:** $DS=I_m$ holds for the forward difference $(D\theta)_i=\sum_{l=0}^r(-1)^{r-l}\binom rl\theta_{i+l}$. With the opposite sign $DS=(-1)^rI_m$, and nothing else changes ($S\to(-1)^rS$; $\Ql$ is symmetric).
- **Proposed fix (optional):** in A.1 l.32 add "$(\Dr\theta)_i=\sum_{l=0}^r(-1)^{r-l}\binom rl\theta_{i+l}$, $i=1,\dots,m$; the sign is immaterial."

## What was re-derived (all found correct)

**§3.1–3.3 (`theory.tex`).**
- Posterior \eqref{eq:post-random} is the $\theta$-marginal of the model of `methodology.tex` at $\sigma=\sigma_0$, $\lambda\sim G_n$: the prior l.19 is $\propto\lambda^m e^{-\lambda\|D\theta\|_1}$ with no $\sigma$, so the $\lambda^m$ factor is right.
- Properness claim (l.28): follows from \eqref{pf:eq:uniform-proper}, for every $y$ and every probability $G_n$ on $(0,\infty)$; checked at general $\sigma_0$ through A.3.
- Assumption B $\Rightarrow$ $F_{y_i}$ continuous at $\thetas_i$ $\Rightarrow$ $F_{y_i}(\thetas_i)=\tau$ (l.48). Density remarks (l.39, l.48) hold.
- $\ell_n/n^k=\kappa n^{1/2}$; $n\cdot n^{-(2k+1)/(2k+2)}=n^{1/(2k+2)}$ (l.54, l.64).
- Truncated-Gamma paragraph (l.66) matches Proposition `pf:prop:exprior`; at $a_0=b_0=1$, $\kappa=10^{-4}$, $k=2$ the prior is $\mathrm{Gamma}(1,n^{-3})$ on $[10^{-4}n^{5/2},\infty)$.
- Theorem statement: hypotheses used in A.11 are exactly those stated; the conclusion proved is the one stated; dependence of $M$, $C$, $n_0$ as claimed; no constant involves $\tau$ (the only $\tau$-dependent bound, \eqref{pf:eq:uniform-proper}, is used for properness only).
- Remark (comparison): the balance $\lambda^{-1/(k+1)}=\lambda^{(2k+1)/(k+1)}n^{-(2k+1)}$ gives $\lambda\asymp n^{(2k+1)/2}$ and the rate; the mode statement is right. The cited rates of other papers and the misspecification remark are outside the listed scope and were **not** checked against their sources; nor was "Assumption A is their condition" (l.30).

**A.1–A.3.** Notation consistent with the main text ($r=k+1$, $m=n-r$, $\ell_n=\kappa n^{r-1/2}$, $T_n=(4/\kappa)\sqrt n$). Reduction: change of variables, $\lambda^m d\theta=\sigma_0^{\,r}\lambda'^m d\theta'$, constants $(\sigma_0\kappa,\sigma_0\kappa',B_1,n_1)$ and $(L/\sigma_0,\sigma_0\fl,\sigma_0\fu,\Vb/\sigma_0)$, and $\Delta_n^2(\sigma_0v)\le\max\{\sigma_0,\sigma_0^2\}\Delta_n^2(v)$ all hold.

**A.4.** Pascal's rule with the indicator; $DS=I_m$; bijection and inverse; \eqref{pf:eq:ratio}; \eqref{pf:eq:uniform-proper}; Pythagoras \eqref{pf:eq:pyth}; \eqref{pf:eq:vol}. Lemma `pf:lem:check`: all six cases of Knight's identity; $m_i(t)=\int_0^t\{F_i(s)-\tau\}ds$ for both signs of $t$ (left limits handled correctly); $\E R_i^2\le\fu|t|^3/3$ for both signs; $\E e^{-2R_i}\le e^{-m_i}$ exactly when $|t|\le\min\{L,3\fl/(4\fu)\}$.

**A.5.** Density of $\nul$, the mixture \eqref{pf:eq:mix}, properness, and Borel measurability of $y\mapsto\Pi(B\mid y)$ (Tonelli on a jointly measurable nonnegative integrand; denominator in $(0,\infty)$).

**A.6 (Lemma `pf:lem:F`).** All three cases, including $a\ge1$, $x\in[0,r-1]$, the support claims, the Lagrange-weight bound $|\omega_l|\le\binom{r-1}l$ via $d_{p+1}\le p$, $\|e_j\|_\infty\le c_\infty h^{r-1}$, the Schur test, and $c_{\op}^2=3rc_F^2$.

**A.7.** Lemma `pf:lem:sb`: scale mixture; Markov; Eckart–Young with the rank-$\le J$ approximant $n^{-1/2}(P_J-P)S\,\mathrm{diag}(V^{1/2})$; $\tilde b$, $b_{\rm ev}=8\cdot6^{2r-1}c_F^2n^{2r-1}/\lambda^2$; $\mu_q\le b_{\rm ev}q^{-2r}$ (checked $q=1,2,3$ and $q\ge4$); tail $\le\varrho^2/8$; $t_q\ge\vartheta_r(q/K_\varrho)^r$; $0.48$; $\beta_r$; the bound on $K_\varrho$. Lemma `pf:lem:qshift`: symmetrization, AM–GM, Jensen, $f_j(0)\le c_K\lambda$ through the neighbour shift and the concavity chain. $g_r\in(0,1]$. Lemma `pf:lem:smooth`: reproduction, $\|K^{(j)}\|_2$, $\|K^{(j)}\|_1$, support and size of $d_j$. Lemma `pf:lem:bias`: (a), and in (b) $r\le w\le m$, both displayed bounds and the exponent $(r-\tfrac12)(2-\tfrac1r)-(2r-1)=-(2r-1)/(2r)$.

**A.8.** Lemma `pf:lem:jc`: $Z_0\in(0,\infty)$, Jensen, integrability for Fubini, $\E\bar{\mathcal L}\le C_1C_2x$, $\mathrm{Var}(\bar{\mathcal L})\le C_2x$, Chebyshev. Lemma `pf:lem:den`: \eqref{pf:eq:ucirc}; $\|\delta\|_2^2\le\tfrac54x$ on $\mathcal G$; $\delta_A\le n^{r-2}$; hypothesis of `pf:lem:qshift` at $\varrho=\varepsilon/2$; $K\to0$ with a threshold depending on $(\kappa,r)$ only; $c_K\le2$; $n(2/(\lambda\varepsilon))^{2/(2r-1)}\le qx$; $C_D=\tfrac54C_1+\tfrac32+C_{\rm sb}(1+q)$. (The uses of $r\ge2$ here and in `pf:lem:F` are conveniences of the crude bound $\varepsilon\ge2n^{-1/2}$, so "the substantive use of $r\ge2$" at l.448 is accurate.)

**A.9.** Lemma `pf:lem:width` (including $\sqrt2h^{r-1/2}\le2^rn^{r-1/2}J^{-(r-1/2)}$); `pf:lem:interp` (all three regimes, $C_I=\sqrt{C_0}+2^{r-1}C'$); `pf:lem:conc` (symmetrization with $\mu_i=-m_i$, contraction factor, one-sided Efron–Stein; the pointwise bound needs no measurable selection of $\hat\delta$). Lemma `pf:lem:local`: exponent $-(4r^2-8r+1)/(2(2r+1))$ (for $k=2$: $n^{-13/14}(\log n)^2$, hence the $n^{-13/70}$ of the Scope remark); $T_n/\rho_n$; $J_n$; Chebyshev constant $64/\fl^2$; the ray argument on $A_1$ and $A_2$; $\int e^{-\gamma\|c\|_2}dc=r!V_r\gamma^{-r}$; $A_2\subset\{\Gamma>2n\}$ for $n\ge(\kappa\Vb/2)^2$; the Gamma moment generating function and $1-\log2>1/4$. $n_L$ depends only on $(\kappa,r,L,\fl,\fu,\Vb)$.

**A.10.** Lemma `pf:lem:score`: variance of the quadratic form ($\mathrm{Var}(\zeta_1^2)=v(1-4v)$), the three probabilities $\tfrac4{9(J+r)}$, $\tfrac1{2n}$, $\tfrac{8r}{3J}$. Lemma `pf:lem:shell`: decomposition of $\langle\zeta,\delta\rangle$, Laplace moment generating function, $-\log(1-z)\le2z$ on $[0,\tfrac12]$, Cauchy–Schwarz and Jensen in (b); the event $\Omega$ multiplies only the deterministic factor $\bar I_1$.

**A.11.** \eqref{pf:eq:eo}; \eqref{pf:eq:window}; $\lambda_0<\ell_n$; each of the four terms of $M_1$ is used exactly where claimed and suffices; $J_o\ge(\fl^2/256)M_1x$; $\|(I-P_{J_o})Su^{*}\|_2\le\sqrt x$; \eqref{pf:eq:Omegao}; shell cover of $\{\Delta_n^2>4M_1e_o^2\}\cap\mathcal A_n$; $4\beta_{J_o}\le x$; hypothesis of `pf:lem:shell`; $(8a)^{r/2}$; geometric ratio $\le\tfrac12$; assembly. The list of thresholds in $n_0$ (l.628) is complete, and each is free of the truth and of $\tau$ because $4\kappa'^{-1/r}n^{1/(2r)}\le x\le4C_1'n^{1/(2r)}$.

**A.13.** Rescaling to $\mathrm{Gamma}(a_0,1)$, window $[\gamma_n,(\kappa'/\kappa)\gamma_n]$, the bound $c_1n^{-a_0/2}$ for every $a_0>0$ (also $a_0<1$), the exact exponential case, and the dependence of $n_1$.

**Measurability, properness, normalisation.** $\Pi_\lambda$, $\Pi$, $\bar\nu$ and $\Ql(\cdot\mid B)$ are probability measures where the proof uses them as such; $\Omega_E$, $\Omega_G$, $\Omega_o$ are events; every interchange of $\E$, $\int G_n(d\lambda)$ and $\sum_j$ is of a nonnegative jointly measurable integrand, except the one Fubini step in `pf:lem:jc`, whose integrability is shown.

**External results taken as cited** (hypotheses checked at the point of use): Andrews–Mallows scale mixture; Eckart–Young; Prékopa and Borell (log-concavity of marginals and of $s\mapsto\mu(sC)$); van der Vaart–Wellner Lemma 2.3.6; Ledoux–Talagrand Theorem 4.12; Boucheron–Lugosi–Massart Theorem 3.1; Hoeffding; the Schur test.

## Summary

Counts: **ERROR 0, GAP 0, PRECISION 2, NIT 6.**

Theorem 1 is correct as stated and proved at `cd4a9e9`. No change is needed for correctness. The one change I recommend before submission is T1-01 (say in §3.3 that Theorem 1 is asymptotic, as the Scope remark already does for Theorem 2); T1-02 is a one-sentence rewording; the NITs are optional.
