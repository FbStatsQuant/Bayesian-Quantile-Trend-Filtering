# T31: feasibility of "joint quantiles with random λ"

Assessment only, 2026-12-06, for the Theory head. No proof is written here and the paper is not edited. Scope: fixed working scales $\sigma_{0j}$ only; the data are never assumed to follow the working (asymmetric Laplace) likelihood.

**Verdict.** Feasible, low risk, about 2–3 pages. HQ's readings 1 and 2 are correct. On reading 3: the fixed-$\lambda$ supremum-norm bound is *not* uniform over large $\lambda$, and it is not needed. The bound for the $\lambda$-mixture is already inside the proof of Theorem 1 (support condition).

## Notation

- $n$: sample size; $k\ge1$: trend order; $r=k+1$; $m=n-r$; $D$: the $m\times n$ difference matrix of order $r$; $d_n=n^{1/(2r)}$.
- $\tau_1<\dots<\tau_J$: fixed levels. $\theta_j\in\mathbb R^n$: trend at level $\tau_j$; $\theta^*_j$: the vector of true $\tau_j$-quantiles of $y_1,\dots,y_n$; $\Theta=(\theta_1,\dots,\theta_J)$; $\mathcal C=\{\Theta:\theta_{i1}\le\dots\le\theta_{iJ}\text{ for all }i\}$.
- $\sigma_{0j}>0$: fixed scale at level $j$. $\lambda_j=\sigma_{0j}\lambda_{\mathrm{raw},j}$: the penalty in the unit-scale coordinates of level $j$; $G_{n,j}$: its prior law. $\ell_n=\kappa n^{r-1/2}$ with $\kappa>0$ fixed.
- Prior conditions (T21 `PHASE_A_FINAL.tex:162-171`). $\Lambda0$: $G_{n,j}$ is a probability law on $(0,\infty)$ that does not depend on the data. $\Lambda1$: $G_{n,j}([\ell_n,\kappa'n^{r-1/2}])\ge e^{-B_1d_n}$ for fixed $\kappa'\ge\kappa$, $B_1\ge0$. Support condition: $G_{n,j}((0,\ell_n))=0$.
- $\rho_\tau(u)=u(\tau-\mathbf 1\{u<0\})$. $\nu_\lambda$: the prior measure of $\theta$ given $\lambda$ (flat on $\ker D$, independent Laplace($\lambda$) coordinates of $D\theta$). $N^{(j)}_\lambda(B)=\int_B\exp\{-\sum_i[\rho_{\tau_j}(y_i-\theta_i)-\rho_{\tau_j}(y_i-\theta^*_{ij})]\}\,d\nu_\lambda(\theta)$.
- $\Pi^G_j(B\mid y)=\int G_{n,j}(d\lambda)N^{(j)}_\lambda(B)\big/\int G_{n,j}(d\lambda)N^{(j)}_\lambda(\mathbb R^n)$: the random-$\lambda$ posterior of $\theta_j$ alone (T-11 `eq:mix`, l.229-232). $\Pi_\lambda=N_\lambda(\cdot)/N_\lambda(\mathbb R^n)$: the fixed-$\lambda$ posterior.
- $\Delta_n^2(v)=n^{-1}\sum_i\min\{|v_i|,v_i^2\}$. Assumptions A and B: constants $(L,\underline f,\bar f)$. $V^*_j=n^k\|D\theta^*_j\|_1\le\bar V$.
- $\rho_n^2=n^{-(2r-1)/(2r+1)}\log n$; $T_n=4n^r/\ell_n=(4/\kappa)\sqrt n$; $K_n=\{\delta:n^{-1/2}\|\delta\|_2\le\rho_n,\ n^{r-1}\|D\delta\|_1\le T_n\}$; $\alpha_n=(\underline f/4)n\rho_n^2$; $C_{\rm int}$: the interpolation constant of the paper's Lemma interp, which depends only on $r$.
- From the proof of Theorem 1 (support condition), at one level: $x=4ne_o^2$, where $e_o^2$ is the oracle squared radius at the comparison penalty $\kappa'n^{r-1/2}$, and $x\le4C_1'd_n$ with $C_1'$ a constant; $C_D$ and $B$: the constants of the denominator bound; $\Omega_E$: the event on which that bound holds (T-11 `lem:den`); $\Omega_G$: the localization event (T-11 `lem:local`).
- T-11 line numbers refer to `git show cf5d81e:theory/T11_Random_Lambda/WRITEUP.tex`. W16 is `writing/W16_Theorem1_Proof/THEOREM1_PROOF.tex` (untracked working copy).

**Target statement.** Under A and B at every level with common constants, $V^*_j\le\bar V$, and priors $G_{n,1},\dots,G_{n,J}$ that are independent across levels and each satisfy $\Lambda0$, $\Lambda1$ and the support condition: $\mathbb E\,\Pi^G_{\mathcal C}\bigl(\max_j\Delta_n^2(\theta_j-\theta^*_j)>Mn^{-1+1/(2r)}\mid y\bigr)\le Cn^{-1/(2r)}$ for $n\ge n_0$.

## (a) Step by step

| Step | Status | Where |
|---|---|---|
| 0. Joint target as a truncated product | **New, short.** `eq:joint_target` puts $\mathbf 1_{\mathcal C}$ on $\Theta$ only (`methodology.tex:179-185`), and each factor carries its own $\lambda_j$ with the factor $\lambda_j^m$ (`methodology.tex:53-59`). Integrating $\lambda_1,\dots,\lambda_J$ out by Tonelli gives $\Pi^G_{\mathcal C}(B\mid y)=\Pi^{\otimes,G}(B\cap\mathcal C\mid y)/\Pi^{\otimes,G}(\mathcal C\mid y)$ with $\Pi^{\otimes,G}=\bigotimes_j\Pi^G_j$. This replaces `eq:joint-fixed` (`theory.tex:89-91`). **HQ reading 1: verified.** | new lemma, about 8 lines |
| 1. Lemma cond | Carries over; one sentence changes. Each $\Pi^G_j$ has a Lebesgue density that is positive everywhere (a mixture of positive densities; normaliser in $(0,\infty)$ by W16 Step 2, l.564-575), so $\Pi^{\otimes,G}(\mathcal C\mid y)>0$. The inequality is verbatim. | `appendix_theory.tex:367-376` |
| 2. Lemma gap | Verbatim. It concerns the law of the data only. | `appendix_theory.tex:378-392` |
| 3. Lemma sup | Replaced by a random-$\lambda$ version; see (b). No new mathematics. | `appendix_theory.tex:396-411` |
| 4. Constraint, transfer, union bound | Verbatim, with $\Pi_j\to\Pi^G_j$ and Theorem 1 (support condition) in place of `thm:main`. | `appendix_theory.tex:413-440` |
| 5. Measurability of $y\mapsto\Pi^G_{\mathcal C}(B\mid y)$ | Carries over; Tonelli in one more variable ($\lambda$). | `appendix_theory.tex:433`; W16 l.575 |
| 6. General scales | Same pattern, level by level. Theorem 1 is already stated in unit-scale coordinates at a fixed $\sigma_0$. The constraint and the separation $g_0$ of the true curves (Lemma gap) stay in original coordinates; the supremum-norm radius $s_{n,j}$ of (b) at level $j$ converts as $\sigma_{0j}s_{n,j}$. | `appendix_theory.tex:442` |
| 7. Closing remark on the effect of the constraint | Carries over: $\sup_B\lvert\Pi^G_{\mathcal C}-\Pi^{\otimes,G}\rvert=\Pi^{\otimes,G}(\mathcal C^c\mid y)$. | `appendix_theory.tex:450` |

## (b) The random-$\lambda$ Lemma sup

**It goes through, by the route of T-11 `lem:local` plus `lem:den`.** Both are already used, in exactly this combination, in Steps 4–5 of the proof of Theorem 1 (support condition) (W16 l.577-618; T-11 l.1725-1734). On $\Omega_E\cap\Omega_G$:

$$\Pi^G_j\bigl(\|\theta_j-\theta^*_j\|_\infty>s_n\bigm|y\bigr)\le\Pi^G_j\bigl(\theta_j-\theta^*_j\notin K_n\bigm|y\bigr)\le\eta^G_n:=r!\Bigl\{\Bigl(\tfrac{4\sqrt n\rho_n}{\alpha_n}\Bigr)^re^{-\alpha_n/2}+(2\sqrt n\rho_n)^re^{-n/4}\Bigr\}e^{(C_D+B)x}.$$

- $s_n=C_{\rm int}\{\rho_n+(\rho_n^{2r-2}T_n)^{1/(2r-1)}\}\to0$ (T-11 `lem:local`(a), l.1618). It is the paper's radius at $c=\kappa$.
- $\eta^G_n\to0$ faster than any power of $n$, because $x=O(n^{1/(2r)})$ and $\alpha_n\asymp n^{2/(2r+1)}\log n$.
- $\Pr\{(\Omega_E\cap\Omega_G)^c\}\le5/(4x)+64/(\underline f^2n\rho_n^2)\le C'n^{-1/(2r)}$.

So the new lemma is a restatement of W16 `eq:out-Kn` (l.614-618), about 10 lines. **HQ reading 2: correct, and the piece already exists.**

**HQ reading 3, the upper range of $\lambda_j$.**
1. The numerator bound is uniform on $[\ell_n,\infty)$. In T-11 `lem:local`(b) (l.1619-1629), $\lambda$ enters only through $\ell_n/\lambda\le1$; a larger $\lambda$ makes prior draws smoother and helps. The set $K_n$ uses the lower end $\ell_n$ only.
2. The *fixed-*$\lambda$ posterior $\Pi_\lambda$ does **not** localise uniformly over large $\lambda$. As $\lambda\to\infty$ it concentrates on polynomials of degree at most $k$, which stay a fixed supremum distance from a non-polynomial $\theta^*_j$ (heuristic; not proved here). `lem:local`(b) bounds the unnormalised $N_\lambda(K_n^c)$; for huge $\lambda$ the normaliser $N_\lambda(\mathbb R^n)$ is itself exponentially small.
3. The mixture is safe because its denominator is bounded below once, through the window mass $\Lambda1$ (`lem:den`, l.1589-1610). No upper-tail condition on $G_{n,j}$ is used; `cor:A1`(a) (l.334-336) has none.
4. A posterior for $\lambda_j$ near $200\,\ell_n$ is not an obstacle. It is still of order $n^{r-1/2}$, and the theorem asks for *prior* mass on the window, not posterior mass.

**Where the risk lies.** Only in the choice of route. Do not condition on $(\lambda_1,\dots,\lambda_J)$ and mix the fixed-$\lambda$ `thm:joint`: item 2 breaks the fixed-$\lambda$ Lemma sup, and under the joint target the posterior of $\lambda_j$ is tilted by $\Pi^{\otimes}_\lambda(\mathcal C\mid y)$. Integrate $\lambda$ out first (step 0), then truncate.

## (c) Anything else

- **Properness: holds, with a changed statement.** $0<\int_{\mathcal C}\prod_jq_j\,d\Theta\le\prod_j\int q_j\,d\theta_j<\infty$, where $q_j$ is the unnormalised Lebesgue density of $\Pi^G_j$. This holds for every $n>r$ and all probability laws $G_{n,j}$ on $(0,\infty)$; the support condition is not needed (T-11 l.232; W16 l.571-575). The paper's "every $n\ge1$ and all $\lambda_j\ge0$" (`theory.tex:92`) becomes "every $n>r$ and all data-free probability laws on $(0,\infty)$". The proof must keep the factor $(\lambda/2)^m$: the paper's bound `pf:eq:proper` (`appendix_theory.tex:27-30`) drops it and does not transfer as written. The density $q_j$ can be $+\infty$ on the null set $\{D\theta_j=0\}$ when $G_{n,j}$ has no $m$-th moment; this is harmless.
- **Measurability.** No issue (step 5).
- **Independence across levels is required.** Step 0 needs the product prior $\bigotimes_jG_{n,j}$, which `eq:joint_target` has. A shared or coupled penalty is not covered.
- **Form of the target.** Step 0 uses the truncation of the joint density, as in `eq:joint_target`. A model that renormalises the prior of $\Theta$ given the penalties on $\mathcal C$ would add a penalty-dependent constant and is a different object.
- **Onset.** $n_0$ also needs $\sigma_{0j}s_{n,j}\le g_0/2$, where $g_0=\min\{L,\min_j(\tau_{j+1}-\tau_j)/\bar f\}$ is the separation of the true curves, and $s_n\propto(4/\kappa)^{1/(2r-1)}n^{-13/70}(\log n)^{2/5}$ at $r=3$. At $\kappa=10^{-4}$ this is far above practical $n$. The caveat is already attached to Theorem 1 (`PHASE_A_FINAL.tex:235`) and to the paper's Scope remark (`theory.tex:112-114`); it is not new, but it must be stated.
- **Theorem 2 (lower-tail condition).** Not requested; sketch only. The same route appears to work. By `PHASE_A_FINAL.tex:289-332`, the posterior mass of penalties below $\ell_n$ is $O(1/d_n)$ on $\Omega_E$ intersected with the event that the check loss at the truth is at most $Hn$ ($H$ the level of that theorem). The supremum-norm bound then holds with $\eta_n=O(1/d_n)$, and the tail gains the probability of the complement of that event at each level. Not checked beyond those lines.

## (d) Effort

**Doable today** as a draft.
- New lemmas: **1** genuinely new (step 0), plus **1** restated from the proof of Theorem 1 (the random-$\lambda$ supremum-norm lemma).
- Reused with a word change: Lemma cond. Verbatim: Lemma gap, the transfer and the union bound.
- Length: **2–3 pages** (statement 0.5; two lemmas 0.75; proof 1; scales and remarks 0.5).
- If the T23 proof protocol applies (a new result), the reviewed version lands **tomorrow**.

## (e) Recommended route

1. State the joint random-$\lambda$ posterior from `eq:joint_target` with independent $G_{n,j}$ and fixed $\sigma_{0j}$; prove step 0.
2. Extract the random-$\lambda$ supremum-norm lemma from Steps 4–5 of the Theorem 1 proof (W16 l.604-618), with $s_n$, $\eta^G_n$ and $\Omega_E\cap\Omega_G$ as in (b).
3. Copy the proof of `thm:joint` (`appendix_theory.tex:413-448`) with $\Pi_j\to\Pi^G_j$, $\eta_n\to\eta^G_{n,j}$ and Theorem 1 (support condition) at each level.

This would close the "one quantile level" deviation of T-11 (l.436) at fixed scales. Where the result is placed is the Theory head's call.

**What I did not re-derive.** T-11 `lem:den`, `lem:local` and `lem:shell` are taken as proved (T-11 v1, clean round R7). I traced only where $\lambda$ and the level index enter. Confidence that the route closes: high.
