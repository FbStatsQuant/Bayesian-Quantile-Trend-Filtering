# T21-LT-CHECK: independent audit (Fable)

**Auditor:** Fable 5.2 (claude-personal). **Date:** Sat 2026-12-05. **Repo state:** `main` at `40c91db`, clean working tree.
**Task:** `theory/T21_Natural_Prior/lower_tail_doc_checks/AUDIT_TASK.md`, step 1 (blind).

**Blindness.** I did not open `report_astra.md`. When this report was written the folder held only `AUDIT_TASK.md`.

**Method.** I read every source in full and checked each cited statement against its file, label and line. No interpreter was used. Every number that is not copied from a source is hand arithmetic; each one is marked **[hand]** and collected in Section 5, so that the second auditor can recompute it.

**Names.** Theorem 1 (support condition) and Theorem 2 (lower-tail condition) are Theorems I and II of `PHASE_A_FINAL.tex`. The lower-tail condition **at level $H$** is that file's $\Lambda3\mathrm S(H)$; **its strong form** is $\Lambda3\mathrm S^\infty$.

---

## 1. Verdict

1. **Truth class.** $V^*\le\overline V$ is **PROVED** for VS and S under all three noise families, at $k=2$, for every $n>3$ and at all eleven levels $\tau$ (66 cells). The printed `tab:ass:tv` values and the DC1 values lie below the certified radii, with one DC1 entry that must not be quoted (Section 7, F3).
2. **Likelihood conditions.** Assumptions A and B are **PROVED** in all 33 pairs of noise family and level. (T)$(H,t)$ is **PROVED** at every fixed $\sigma_0>0$ with the primary pairs and with the sharper pairs, and the admissible levels are **PROVED** to be exactly $H>h_\tau/\sigma_0$.
3. **Prior conditions.** For P5 and P6, $\Lambda0$, $\Lambda1$, the lower-tail condition in its strong form and the condition at every level $H$ are **PROVED**. For the linear-shape Gamma the condition at level $H$ is **PROVED** for $H<c_a\psi(\tfrac12)$ and **PROVED** to fail for $H>c_a\psi(\tfrac12)$.
4. **No item rests on empirical evidence alone.** Empirical support exists only for Gaussian noise at $\tau=0.5$ (DC1) and, for $V^*$, in the paper's `tab:ass:tv`.
5. **Gaps: four, none needing an ED job** (Section 6).
   - G1: the sources give no explicit $n_1$ for $\Lambda1$ ("for large $n$"). I derive it by hand: $(\kappa',B_1,n_1)=(4\kappa,1,r+1)$ for P5 and P6.
   - G2: the linear-shape Gamma at the boundary level $H=c_a\psi(\tfrac12)$ is not decided in a reviewed source.
   - G3: the linear-shape Gamma has no displayed proof of $\Lambda1$ with constants, and no ruled value of $c_a$; its coverage of our designs is conditional.
   - G4: Theorem 2 fixes $\sigma_0$; the production setting learns $\sigma$ (approved type-1 gap, no theorem).

---

## 2. Symbols

All probabilities $\mathbb P$ and expectations $\mathbb E$ are under the **true law of $y$**. The asymmetric Laplace density is the working likelihood only; the data are never assumed to follow it.

**Data and truth.**
- $\tau\in(0,1)$: quantile level. $k\ge1$: working order; here $k=2$. $r=k+1=3$. $n>r$: sample size.
- $y_1,\dots,y_n$: independent observations, $y_i=f(u_i)+\varepsilon_i$, $u_i=i/n$.
- $f$: the signal, $f_{\rm VS}(u)=2+\sin(4u-2)+2\exp\{-30(4u-2)^2\}$ or $f_{\rm S}(u)=\sin(2\pi u)$.
- $F_u$: distribution function of the noise at design point $u$; $q_\tau(u)=F_u^{-1}(\tau)$.
- $\theta^*_i=f(u_i)+q_\tau(u_i)$: the $\tau$-quantile of $y_i$ (the truth). $Z_i=y_i-\theta^*_i=\varepsilon_i-q_\tau(u_i)$.
- $D^{(r)}$: the $r$-th forward difference matrix. $V^*=n^{r-1}\lVert D^{(r)}\theta^*\rVert_1$. $\overline V$: the class radius.
- Noise families: Gaussian $\varepsilon_i\sim N(0,s(u_i)^2)$, $s(u)=(1+u^2)/4$; mixed normal $\varepsilon_i\sim u_iN(-\delta,\varsigma^2)+(1-u_i)N(\delta,\varsigma^2)$ with $\delta=0.2$, $\varsigma^2=0.5$; Beta $\varepsilon_i\sim\mathrm{Beta}(1,b(u_i))$, $b(u)=11-10u$.
- $\varphi,\Phi$: standard normal density and distribution function. $z_\tau=\Phi^{-1}(\tau)$. $a_\tau=\min(\tau,1-\tau)$, $c_\tau=\max(\tau,1-\tau)$.

**Margins and tails.**
- A and B: there are fixed $L>0$, $\underline f>0$, $\overline f<\infty$ with $\underline f\lvert z\rvert\le\lvert F_i(\theta^*_i+z)-F_i(\theta^*_i)\rvert\le\overline f\lvert z\rvert$ for all $n$, $i$ and $\lvert z\rvert\le L$; $F_i$ is the distribution function of $y_i$.
- $\rho_\tau(x)=x(\tau-\mathbf 1\{x<0\})$: the check loss. $\sigma_0>0$: the fixed working scale.
- $Q_*=\sigma_0^{-1}\sum_{i=1}^n\rho_\tau(y_i-\theta^*_i)$: the check loss of the data at the truth, in units of $\sigma_0$.
- (T)$(H,t)$: for a level $H\in[0,\infty)$ and a sequence $t_n\ge0$ with $t_n\to0$, $\mathbb P(Q_*>Hn)\le t_n$ for every $n>r$.
- (M): in the original units, $\mathbb P\bigl(n^{-1}\sum_i\rho_\tau(y_i-\theta^*_i)>H_M\bigr)\le C_Hn^{-1/(2r)}$ for every $n$, with fixed $H_M,C_H$.
- $d_n=n^{1/(2r)}$; $p=1+\tfrac1{2r}$ ($=\tfrac76$ at $k=2$).
- $m_2$: a bound on $\sup_{i,n}\mathbb E Z_i^2$. $J=(\sqrt{m_2}/\sigma_0)^p$.
- $m(u)=\mathbb E\rho_\tau(\varepsilon_u-q_\tau(u))$: mean check loss at design point $u$. $\mu_n=n^{-1}\sum_{i\le n}m(u_i)$. $h_\tau=\int_0^1m(u)\,du=\lim_n\mu_n$. $\overline m_\tau=\sup_um(u)$. $v$: a bound on $\sup_{i,n}\mathrm{Var}\,\rho_\tau(Z_i)$.

**Prior.**
- $\lambda_{\rm raw}$: the raw penalty. $\lambda=\sigma_0\lambda_{\rm raw}$: the unit-scale penalty. $G_n$: the prior law of $\lambda$.
- $\kappa>0$: fixed constant. $\ell_n=\kappa n^{r-1/2}$: the rate-level penalty. $p_n=G_n((0,\ell_n))$.
- $\Lambda0$: $G_n$ is a probability law on $(0,\infty)$ that does not depend on the data.
- $\Lambda1$: there are fixed $\kappa'\ge\kappa$, $B_1\ge0$, $n_1$ with $G_n([\ell_n,\kappa'n^{r-1/2}])\ge\exp(-B_1d_n)$ for every $n\ge n_1$.
- Lower-tail condition at level $H$: there are $C_R<\infty$, $n_S$ with $p_n\exp\{Hn+D_0d_n\}\le C_R/d_n$ for $n\ge n_S$; $D_0=B_1+4C_DC_1'$ is the explicit constant of `PHASE_A_FINAL.tex` l.171–179.
- Its strong form: $-\log p_n/n\to\infty$ (with $-\log0=\infty$).
- Class-free form (Lemma 2(f)): $(-\log p_n-Hn)/d_n\to\infty$ implies the condition at level $H$ with $C_R=1/e$.
- $\psi(x)=x-1-\log x$; $\psi(\tfrac12)=\log2-\tfrac12=0.193147$, $\psi(2)=1-\log2=0.306853$.
- $a_n=n\log(en)$, natural logarithm.
- **P5:** $G_n=\mathrm{Gamma}(a_n,b_n)$, shape $a_n$, rate $b_n=a_n/(2\ell_n)$, mean $2\ell_n$.
- **P6:** density $g_n(\lambda)=\dfrac{a_n\alpha}{a_n+\alpha}\,\dfrac1\lambda\min\Bigl\{\bigl(\tfrac\lambda{\varrho_n}\bigr)^{a_n},\bigl(\tfrac\lambda{\varrho_n}\bigr)^{-\alpha}\Bigr\}$ with knee $\varrho_n=2\ell_n$ and $\alpha=1$.
- **Linear-shape Gamma:** $\mathrm{Gamma}(c_an,\,c_an/(2\ell_n))$ with a fixed $c_a>0$; mean $2\ell_n$.
- $b(\kappa)=\liminf_n(-\log p_n)/n$: the exponent of the mass below $\ell_n$.

**Source short names.**
- **PA** = `theory/T21_Natural_Prior/PHASE_A_FINAL.tex` (Phase A final; settled by its round-2 judge).
- **AX** = `theory/T21_Natural_Prior/appendix_design_checks/APPX1_FINAL.tex` (signed off by its round-2 judge, commit `f648ec7`). Lemmas D1–D13, Tables 1–8.
- **T11** = `theory/T11_Random_Lambda/WRITEUP.tex` (frozen at `cf5d81e`; empty diff confirmed).
- **PAPER** = `paper/sections/appendix_assumptions.tex` (read only).
- **DC1** = `engineering/E_T21_DesignChecks/RESULT.md`, `dc1_tables.md`, `dc1_plots.pdf`.
- **BRIEF** = `writing/T21_Brief/ASSUMPTIONS_AND_THEOREMS.tex` (v1.2). **W11** = `writing/W11_Compliance_Matrix/COMPLIANCE_MATRIX.tex`.

---

## 3. The table: assumption × design/prior × status × source

Status is one of **PROVED**, **EMPIRICAL**, **GAP**. Where an item is PROVED and also has numerical support, the numbers are in the last column.

### 3.1 Truth class, $k=2$, every $n>3$, all eleven $\tau$

| ID | Assumption | Design | Status | Source | Certified radius; empirical numbers |
|---|---|---|---|---|---|
| T0 | $V^*\le\int_0^1\lvert Q^{(r)}\rvert$ for every $n>r$, $Q=f+q_\tau\in C^r[0,1]$ | all | PROVED | AX `lem:V` (D8), l.269–279 | two independent proofs |
| T1 | $V^*\le\overline V$ | VS, Gaussian | PROVED | AX l.281, l.283; Table 4 l.321 | $\overline V=7302.2$ at every $\tau$. PAPER `tab:ass:tv` l.69: $7275.6$ ($n=500$), $7282.8$ ($n=16{,}000$). DC1 l.20–27 ($\tau=0.5$): $7254.6,7275.6,7280.9,7282.2,7282.6,7282.7,7282.8,7282.8$ at $n=250,\dots,64{,}000$ |
| T2 | $V^*\le\overline V$ | VS, Beta | PROVED | AX l.283–292; Table 4 l.316, l.322 | $\overline V=7302.2+c_{\rm B}(\tau)\le7347.4$. PAPER l.70: $7282.9$–$7310.8$; $7290.6$–$7319.5$. DC1: not run |
| T3 | $V^*\le\overline V$ | VS, mixed normal | PROVED | AX `lem:q3` (D9), l.294–313; Table 4 l.323 | $\overline V=7302.2+c_{\rm M}(\tau)$: $\le7303.8$ at the median, $\le8378$ over all levels. PAPER l.71: $7275.5$–$7275.9$; $7282.7$–$7283.1$. DC1: not run |
| T4 | $V^*\le\overline V$ | S, Gaussian | PROVED | AX l.281, l.283; Table 4 l.324 | $\overline V=16\pi^2\le157.92$ at every $\tau$ (the exact limit). PAPER l.72: $156.4$; $157.9$. DC1 l.20–27 ($\tau=0.5$): $154.92,156.42,157.17,157.54,157.73,157.82,157.87,157.90$ at $n=250,\dots,64{,}000$ |
| T5 | $V^*\le\overline V$ | S, Beta | PROVED | AX l.283–292; Table 4 l.325 | $\overline V=157.92+c_{\rm B}(\tau)\le203.2$. PAPER l.73: $141.8$–$177.1$; $143.5$–$179.2$. DC1: not run |
| T6 | $V^*\le\overline V$ | S, mixed normal | PROVED | AX `lem:q3`, l.294–313; Table 4 l.326 | $\overline V=157.92+c_{\rm M}(\tau)$: $\le159.5$ at the median, $\le1233$ over all levels. PAPER l.74: $156.3$–$156.6$; $157.8$–$158.1$. DC1: not run |
| T7 | unit-scale radius $\overline V/\sigma_0$ | all | PROVED | PA l.116; AX l.274 | e.g. $48{,}682$ (VS) and $1052.8$ (S) at $\sigma_0=0.15$, AX Table 2 l.121 |

### 3.2 Likelihood conditions

Each row serves VS and S, because $Z_i$ does not involve the signal (AX l.132).

| ID | Assumption | Design | Status | Source | Constants; empirical numbers |
|---|---|---|---|---|---|
| L0 | independence, fixed equispaced design | all | PROVED (by construction) | AX Table 1 `tab:spec`, l.90–106 | the generator draws one independent $\varepsilon_i$ per $u_i=i/n$ |
| L1 | A and B, $L=0.1$, original units | Gaussian, 11 levels | PROVED | AX `lem:elem` (D1) l.146–157; `lem:G` (D2) l.159–169; Table 3 l.226–245 | exact: $\underline f=10\{\Phi(\lvert z_\tau\rvert+0.2)-\Phi(\lvert z_\tau\rvert)\}$, $\overline f=10\{\Phi(\lvert z_\tau\rvert)-\Phi(\lvert z_\tau\rvert-0.4)\}$ ($4\varphi(0)$ at the median). Median: $(0.792,1.596)$ |
| L2 | A and B, $L=0.1$ | Beta, 11 levels | PROVED | AX `lem:elem` l.146–157; `lem:B` (D3) l.173–195; Table 3 | $\underline f=\min\{1,10\tau\}$ for $\tau\le\tfrac12$; $10(1-\tau)\{1-(1-\tau)^{\gamma_0}\}$, $\gamma_0=0.31342$, for $\tau\ge\tfrac34$; $\overline f$ by level in Table 3. Median: $(1.000,8.19)$ |
| L3 | A and B, $L=0.1$ | mixed normal, 11 levels | PROVED | AX `lem:elem` l.146–157; `lem:Mx` (D5) l.205–224; Table 3 | $\underline f=10\{\Phi(\lvert z_\tau\rvert+\tfrac{\sqrt{1.84}}{10})-\Phi(\lvert z_\tau\rvert)\}$ (a bound); $\overline f=10\{\Phi(\lvert z_\tau\rvert)-\Phi(\lvert z_\tau\rvert-\tfrac{\sqrt2}{10})\}$ (exact; $\pi^{-1/2}$ at the median). Median: $(0.539,0.565)$ |
| L4 | unit-scale form $(L/\sigma_0,\sigma_0\underline f,\sigma_0\overline f)$ | all | PROVED | AX `lem:unit` (D7) l.257–263 | Gaussian median at $\sigma_0=0.15$: $(0.666,0.1188,0.2394)$, AX Table 2 l.121 |
| L5 | (T)$(H,t)$, primary pair | Gaussian | PROVED | AX `cor:T`(a) (D11) l.349–359; `lem:mom`(b),(d) (D10) l.336–347; PA `lem:T`(b) l.211, l.220 | $H=1+\sqrt{m_2}/\sigma_0$, $t_n=2J\,n^{-1/(2r)}$, $m_2=(1+z_\tau^2)/4$. Median, $\sigma_0=0.15$: $H=4.334$, $t_n=8.15\,n^{-1/6}$ (AX l.423) |
| L6 | (T)$(H,t)$, primary pair | mixed normal | PROVED | AX `cor:T`(a) l.349–359; `lem:mom`(c),(d) | same formulas with $m_2=\tfrac12+(0.4+\lvert z_\tau\rvert/\sqrt2)^2$ |
| L7 | (T)$(H,t)$, primary pair | Beta | PROVED | AX `cor:T`(b) l.356; `lem:mom`(a); PA `lem:T`(c) l.213 | $H=c_\tau/\sigma_0$, $t_n=0$ ($\lvert Z_i\rvert\le1$) |
| L8 | (T)$(H,t)$, sharper pair | all three | PROVED | AX `prop:sharp`(a) (D12) l.398, l.403; Table 5 l.361–380 | $H=(\overline m_\tau+\epsilon)/\sigma_0$, any $\epsilon>0$, $t_n=v/(\epsilon^2n)$; constants in Section 4.2. Gaussian median, $\sigma_0=0.15$, $\epsilon=0.1$: $H=1.997$, $t_n=6.25/n$ (AX l.423) |
| L9 | (T), sure Beta level | Beta | PROVED | AX `lem:mom`(a) l.338; l.418 | $H=\tau(1-\tau)^{1/11}/\sigma_0$, $t_n=0$ |
| L10 | admissible range: (T)$(H,t)$ holds with some $t_n\to0$ **iff** $H>h_\tau/\sigma_0$ | all three | PROVED | AX `prop:sharp`(a) second sentence, (b), (d), l.398–401; label l.416; Table 8 l.548 | Gaussian: $h_\tau=\varphi(z_\tau)/3$; median $0.13298$, so $h_\tau/\sigma_0=0.8865$ at $\sigma_0=0.15$. Empirical (DC1 l.63–71, Gaussian, $\tau=0.5$, $\sigma_0=0.15$, $1000$ draws per $n$): mean of $Q_*/n$ is $0.8917,0.8904,0.8873,0.8867,0.8868,0.8867,0.8865$ at $n=250,\dots,16{,}000$; exceedance frequency at $H=0.900$: $0.413,0.395,0.279,0.196,0.114,0.045,0.009$; at $H=0.933$: $0.173,0.077,0.020,0.002,0,0,0$; at $H=1.000$: $0.006,0.001,0,0,0,0,0$ |
| L11 | (M) (side remark, learned $\sigma$ only) | all three | PROVED | AX `cor:M` (D13) l.433–436; Table 6 l.438–455 | normal families $H_M=2+m_2^{p/2}$, $C_H=2m_2^{p/2}$; Beta $H_M=c_\tau$, $C_H=0$ |

### 3.3 Prior conditions

| ID | Assumption | Prior | Status | Source | Constants |
|---|---|---|---|---|---|
| P5-0 | $\Lambda0$ | P5 | PROVED | PA `prop:v5`(a), l.571 | data-free Gamma law on $(0,\infty)$ |
| P5-1a | $\Lambda1$ holds with $\kappa'=4\kappa$, any fixed $B_1>0$, some $n_1$ | P5 | PROVED | PA `prop:v5`(c), l.573; T11 `lem:grow`(b), l.967 | $G_n([\ell_n,4\ell_n])\ge1-e^{-a_n\psi(1/2)}-e^{-a_n\psi(2)}\to1$ |
| P5-1b | explicit triple $(\kappa',B_1,n_1)$ | P5 | **GAP** (G1; closed by hand, no compute) | not printed in any source; derivation in Section 5, A1 | $(4\kappa,\,1,\,r+1)$ **[hand]**; $B_1=\log2$ also works |
| P5-3s | lower-tail condition, strong form | P5 | PROVED | PA `prop:v5`(b), l.572; `lem:gamlow` (R2.1), l.374–396 | $\psi(\tfrac12)a_n\le-\log p_n\le\psi(\tfrac12)a_n+\tfrac12\log a_n+\log(1/c_\Gamma)$, $c_\Gamma=\sqrt{2/\pi}\,e^{-2-1/48}$ |
| P5-3H | lower-tail condition at level $H$, every $H<\infty$, by the class-free form | P5 | PROVED | PA `lem:forms`(f), l.190; `prop:v5`(b), l.572; also `lem:forms`(e), l.189 | $(-\log p_n-Hn)/d_n\ge n^{1-1/(2r)}\{\psi(\tfrac12)\log(en)-H\}\to\infty$; $C_R=1/e$ |
| P6-0 | $\Lambda0$ | P6 | PROVED | PA `prop:v6`, l.596–604 | normalising constant $a_n\alpha/(a_n+\alpha)$ |
| P6-1a | $\Lambda1$ holds with $\kappa'=4\kappa$, any fixed $B_1>0$, some $n_1$ | P6 | PROVED | PA `prop:v6`, l.601, l.604 | $G_n([\ell_n,4\ell_n])\ge a_n(1-2^{-\alpha})/(a_n+\alpha)\ge\tfrac12(1-2^{-\alpha})$ for $a_n\ge\alpha$ |
| P6-1b | explicit triple $(\kappa',B_1,n_1)$ at $\alpha=1$ | P6 | **GAP** (G1; closed by hand, no compute) | not printed in any source; Section 5, A2 | $(4\kappa,\,1,\,r+1)$ **[hand]**; $B_1=\log2$ also works |
| P6-3s | lower-tail condition, strong form | P6 | PROVED | PA `prop:v6`, l.601, l.604 | $p_n=\alpha2^{-a_n}/(a_n+\alpha)$ exactly; $\le2^{-n\log(en)}$ |
| P6-3H | lower-tail condition at level $H$, every $H<\infty$, by the class-free form | P6 | PROVED | PA `lem:forms`(f), l.190; `prop:v6`, l.601 | $(-\log p_n-Hn)/d_n\ge n^{1-1/(2r)}\{(\log2)\log(en)-H\}\to\infty$; $C_R=1/e$ |
| LG-0 | $\Lambda0$ | linear-shape Gamma | PROVED | PA Table `tab:verif`, row 8, l.646 | data-free Gamma law |
| LG-1 | $\Lambda1$ with $\kappa'=4\kappa$ | linear-shape Gamma | PROVED | T11 `lem:grow`(a), l.966 (with $c=2\kappa$); PA `tab:verif` l.646 ("yes") | $G_n([\ell_n,4\ell_n])\ge1-4/(c_an)$. Explicit triple: **GAP** (G3), Section 5, A6 |
| LG-3a | condition at level $H$ holds for $H<c_a\psi(\tfrac12)$ | linear-shape Gamma | PROVED | PA l.366; `lem:gamlow` (R2.1) l.374–396; `prop:three`(a) (R2.2) l.401; `tab:verif` l.646, l.652 | $b(\kappa)=c_a\psi(\tfrac12)$, as a limit |
| LG-3b | condition at level $H$ fails for $H>c_a\psi(\tfrac12)$ | linear-shape Gamma | PROVED | PA `prop:three`(a) l.401; `lem:forms`(d) l.188 | for every $(\kappa',B_1,C_R,n_S)$ |
| LG-3c | the boundary $H=c_a\psi(\tfrac12)$ | linear-shape Gamma | **GAP** (G2) | PA `prop:three`(b) l.402 says the exponent alone decides nothing | hand derivation: it **fails** (Section 5, A7) |
| LG-3s | strong form | linear-shape Gamma | PROVED to **fail** | PA `lem:forms`(d),(e) l.188–189 with $b(\kappa)<\infty$ | this is why it is the "at level $H$" example |
| LG-D | some level $H$ satisfies both (T)$(H,t)$ on a design and the condition at level $H$ **iff** $c_a\psi(\tfrac12)>h_\tau/\sigma_0$ | linear-shape Gamma × designs | PROVED (a conditional statement; the source labels the coverage COND) | AX l.425; `prop:sharp` (D12) | Gaussian median: $c_a>0.6885/\sigma_0$ **[hand]** |
| S0 | fixed scale $\sigma_0$ | fixed-$\sigma$ arms | PROVED (by construction) | AX Table 2 l.114–126 | $\sigma_0=0.15$ (E-21 arms, DC1); $\sigma_{\rm or}(n)$ per size in the SF pilots |
| S1 | fixed scale $\sigma_0$ | production (learned $\sigma$), P5 and P6 | **GAP** (G4; type 1, approved) | PA l.686 (labelled OPEN there); `hq/OWNER_RULES.md` rule E32 | no theorem; not an ED matter |

---

## 4. Justifications

### 4.1 Truth class

**The analytic radius.** AX `lem:V` (D8): for $Q\in C^r[0,1]$ and $\theta^*_i=Q(i/n)$, $V^*\le\int_0^1\lvert Q^{(r)}(x)\rvert\,dx$ for every $n>r$, and $V^*$ tends to the right side. With $Q=f+q_\tau$ the right side is at most $\int_0^1\lvert f^{(r)}\rvert+\int_0^1\lvert q_\tau^{(r)}\rvert$. At $r=3$:

- **VS signal.** $\int_0^1\lvert f_{\rm VS}'''\rvert\le34.90+7267.28=7302.18\le7302.2$ (AX l.281). I recomputed both terms **[hand]**: with $x=4u-2$, $16\int_{-2}^2\lvert\cos x\rvert\,dx=32(2-\sin2)=34.90$, and $32\cdot60\,(2+8e^{-3/2})=7267.28$, where $2+8e^{-3/2}$ is the total variation of $t\mapsto(t^2-1)e^{-t^2/2}$.
- **S signal.** $\int_0^1\lvert f_{\rm S}'''\rvert=(2\pi)^3\cdot\tfrac2\pi=16\pi^2=157.914$ (AX l.281).
- **Gaussian quantile curve.** $q_\tau(u)=z_\tau(1+u^2)/4$ is quadratic, so $q_\tau'''=0$ and the curve adds nothing, at every $\tau$ and $n$ (AX l.283).
- **Beta quantile curve.** $c_{\rm B}(\tau)=\int_0^1\lvert q_\tau'''\rvert$ in closed form (AX l.287–292), at most $9.49,36.91,45.20,22.27,23.98$ at $\tau=0.05,0.25,0.50,0.75,0.95$ and $22.56,23.88,23.50,22.36,20.11,15.60$ at $\tau=0.90,\dots,0.99$ (AX l.316). I recomputed the median value **[hand]**: $100\log2\,\{A(1)-A(\tfrac1{11})\}=69.31\times0.65206=45.197$.
- **Mixed-normal quantile curve.** $c_{\rm M}(\tau)$ of AX `lem:q3` (D9): at most $1.52$ at the median, $15.4$ at $\tau=0.25,0.75$, $217$ at $\tau=0.05,0.95$, $1075$ at $\tau=0.99$ (AX l.309). This bound is crude: the paper's numerical estimate of the same quantity is $0.17$ to $1.22$ (PAPER l.79). AX leaves a sharp certified value open (AX l.313, Table 8 l.545). The assumption $V^*\le\overline V$ needs only a finite radius, so this is not a gap; it costs constants, because $\overline V$ enters them as $(\overline V/\sigma_0)^2$ (AX l.330).

**Empirical support.** Every printed `tab:ass:tv` value is below its certified radius (PAPER l.69–74, against AX Table 4). DC1 reproduces the two Gaussian rows to the printed digit at $n=500$ and $n=16{,}000$ (DC1 `RESULT.md` l.34–37) and shows $V^*$ increasing to its limit for $n$ from $250$ to $64{,}000$. DC1 covers Gaussian noise at $\tau=0.5$ only. Its left plot panel shows $V^*/\text{limit}$ rising to within $0.1\%$ of $1$ by $n=2000$.

### 4.2 Likelihood conditions

**A and B.** Two independent arguments prove them in all 33 pairs (AX l.144). The elementary one (AX `lem:elem`, D1) needs no extremum and gives, for $L=0.1$: Gaussian $2\varphi(\lvert z_\tau\rvert+0.4)\le c\le4\varphi(0)$; mixed normal $\sqrt2\,\varphi(\lvert z_\tau\rvert+0.7072)\le c\le\pi^{-1/2}$; Beta $\min\{1-\tau,10\tau\}\le c\le11$, where $c$ is any chord slope $\lvert F_u(q_\tau(u)+z)-\tau\rvert/\lvert z\rvert$. The sharp constants are in AX Table 3. The unit-scale form is AX `lem:unit` (D7).

**(T)$(H,t)$ at a fixed $\sigma_0$: the primary pairs** (AX `cor:T`, D11).
- Gaussian and mixed normal: $\sup_{i,n}\mathbb E\lvert Z_i\rvert^p\le m_2^{p/2}$ (Lyapunov), so PA `lem:T`(b) gives $H=1+\sqrt{m_2}/\sigma_0$ and $t_n=2J\,n^{-1/(2r)}$ with $J=(\sqrt{m_2}/\sigma_0)^p$. Here $m_2=(1+z_\tau^2)/4$ (Gaussian) and $m_2=\tfrac12+(0.4+\lvert z_\tau\rvert/\sqrt2)^2$ (mixed normal). $\sqrt{m_2}$ by level is in AX Table 5.
- Beta: $\lvert Z_i\rvert\le1$, so PA `lem:T`(c) gives $H=c_\tau/\sigma_0$ and $t_n=0$.
- I rechecked the truncation proof of PA `lem:T`(b) (l.220) line by line, and the worked example at $\sigma_0=0.15$ **[hand]**: $J=(10/3)^{7/6}=4.074$, $2J=8.15$, $(2J)^6=2.93\times10^5$.

**The sharper pairs** (AX `prop:sharp`(a), D12). For any $\epsilon>0$: $H=(\overline m_\tau+\epsilon)/\sigma_0$ and $t_n=v/(\epsilon^2n)$, by Chebyshev's inequality, with
- Gaussian: $\overline m_\tau=\varphi(z_\tau)/2$, $v=(1-a_\tau)^2m_2$;
- mixed normal: $\overline m_\tau\le0.7072\,\varphi(z_\tau)+0.0223$, $v=(1-a_\tau)^2m_2$;
- Beta: $\overline m_\tau\le\tfrac{11}{12}\tau(1-\tau)$, $v=\tfrac14\tau^2(1-\tau)^{2/11}$; and the sure level $H=\tau(1-\tau)^{1/11}/\sigma_0$ with $t_n=0$ (AX l.418).

I re-derived the three mean check-loss identities **[hand]**: $m(u)=s(u)\varphi(z_\tau)$ (Gaussian); $m(u)=2\delta u(1-u)D+\varsigma^2f_u(q)$ with $D=\Phi((q+\delta)/\varsigma)-\Phi((q-\delta)/\varsigma)$ (mixed normal); $m(u)=(1-\tau)q_bb/(b+1)$ with $q_b=1-(1-\tau)^{1/b}$ (Beta). They agree with AX l.403.

**The admissible range.** AX `prop:sharp`: (a, second sentence) every $H>h_\tau/\sigma_0$ is admissible, with $t_n=O(1/n)$ from some $N_0$ on; (b) no $H<h_\tau/\sigma_0$ is admissible; (d) at $H=h_\tau/\sigma_0$ the exceedance probability tends to $\tfrac12$, so the boundary is excluded. Hence the admissible set is exactly $H>h_\tau/\sigma_0$ (AX Table 8, l.548). Values of $h_\tau$:
- Gaussian: $h_\tau=\varphi(z_\tau)/3$, that is $0.13298$, $0.10593$, $0.05850$, $0.04476$, $0.03438$, $0.02872$, $0.02268$, $0.01614$, $0.00888$ at $a_\tau=0.5$, $0.25$, $0.10$, $0.07$, $0.05$, $0.04$, $0.03$, $0.02$, $0.01$ **[hand]**, from the $\varphi(z_\tau)$ of AX l.247.
- Mixed normal: $0.6782\,\varphi(z_\tau)\le h_\tau\le0.7072\,\varphi(z_\tau)+0.0223$ (AX l.403); no closed form.
- Beta: $h_\tau\le\tfrac{11}{12}\tau(1-\tau)$ (AX l.403); no closed form and no printed lower bound.

**Primary against sharper: which to print.** Both pairs are valid. The primary pair is never below $H=1$ in the two normal families, and its $t_n$ is below $1$ only for $n>(2J)^{2r}$ (AX l.384); in the worked example that is $n>2.93\times10^5$. The sharper pair has $t_n=O(1/n)$, below the rate term $C/d_n$ of Theorem 2. For a prior with the strong form both are usable, because the condition holds at every level. See also Section 5, A5.

**DC1 as empirical support for (T).** DC1 simulates $Q_*/n$ for Gaussian noise at $\tau=0.5$, with $\sigma_0=0.15$ and $1000$ draws per $n$. The numbers are in row L10. They agree with the analysis in three ways **[hand]**:
- the finite-$n$ mean $\mu_n=\varphi(0)\{\tfrac13+\tfrac1{8n}+\tfrac1{24n^2}\}$ gives $0.13318$ at $n=250$ and $0.13298$ at $n=16{,}000$, DC1's "exact E" column;
- $\mathrm{sd}(Q_*\sigma_0/n)=\sqrt{(1-2/\pi)\,(7/60)/(4n)}=0.10295/\sqrt n$, that is $0.00651$ at $n=250$ and $0.00081$ at $n=16{,}000$, against DC1's $0.00650$ and $0.00081$;
- at the level $H\sigma_0=0.150$, Chebyshev's inequality with $v=0.0625$ and $\epsilon_n=0.150-\mu_n\ge0.0168$ gives $t_n\le221/n$, that is $0.88$ at $n=250$ and $0.014$ at $n=16{,}000$; DC1's frequencies are $0.006$ and $0$.

DC1 does not test the primary pair, does not test A and B, and covers no other family or level.

**(M), as a side remark only.** (M) holds in all 66 cells (AX `cor:M`, D13), and PA `lem:T`(a) turns any (M) pair into (T)$(H_M/\sigma_0,\,C_H/d_n)$. (M) is the data condition of the learned-$\sigma$ corollary T11 `cor:A1L`. That corollary needs the support condition, so it covers neither P5 nor P6; with $\sigma$ learned and the lower-tail condition nothing is proved (PA l.686).

**What generalises beyond the exact designs.**
- *Truth.* AX `lem:V` holds for every order $r\ge1$, every $n>r$ and every curve $Q\in C^r[0,1]$ on the equispaced grid; nothing in it is special to VS or S.
- *A and B.* The elementary argument of AX `lem:elem` uses only that a chord is an average of densities that are bounded above and away from zero near the quantile, uniformly over the design, or else a chord that crosses an end of the support. Any family with those properties passes. A and B need no moment.
- *(T).* PA `lem:T` is design-free. A bound on $\sup_{i,n}\mathbb E\lvert Z_i\rvert^p$ with $p=1+\tfrac1{2r}$ gives a pair with $t_n=O(n^{-1/(2r)})$ (part (b)); bounded errors give $t_n=0$ (part (c)); uniformly integrable check losses give some $t_n\to0$ with no rate (part (d)). AX `prop:sharp`(a)–(c) is design-free as well: for independent errors whose check losses have variances at most $v$, every $H>\limsup_n\mu_n/\sigma_0$ is admissible with $t_n=O(1/n)$ and no $H<\liminf_n\mu_n/\sigma_0$ is. Only part (d), the exclusion of the boundary level, uses the designs (a central limit theorem).
- *What does not generalise.* (T) is not implied by A and B (PA l.206). Errors without a finite mean check loss, such as Cauchy errors, satisfy A and B, but $Q_*/n$ is then not bounded in probability, so no level $H$ is admissible and Theorem 2 gives no vanishing bound; Theorem 1 still applies. (The Cauchy statement is a standard fact and is not in a reviewed source.)
- *Other settings of the same designs.* The checks hold at every fixed $\sigma_0>0$, one level $\tau$ at a time. Orders $k=1$ and $k=3$ are in AX Table 7; $k=0$ is outside the theorems.

### 4.3 Prior conditions

**P5.** $Y=b_n\lambda\sim\mathrm{Gamma}(a_n,1)$, and $\lambda<\ell_n$ iff $Y<a_n/2$; $\lambda\le4\ell_n$ iff $Y\le2a_n$.
- $\Lambda0$: a Gamma law whose parameters depend only on $(n,k,\kappa)$.
- $\Lambda1$: the Chernoff bounds $\mathbb P(Y\le a_nx)\le e^{-a_n\psi(x)}$ ($x<1$) and $\mathbb P(Y\ge a_nx)\le e^{-a_n\psi(x)}$ ($x>1$) at $x=\tfrac12$ and $x=2$. I re-derived both from the moment generating function **[hand]**.
- Strong form: $-\log p_n\ge\psi(\tfrac12)\,n\log(en)$, so $-\log p_n/n\ge0.193\log(en)\to\infty$. The bound is two-sided by PA `lem:gamlow`; I rechecked its proof and the constant $c_\Gamma=0.10575$ **[hand]**.
- At level $H$: the strong form gives the condition at every $H$ with $C_R=1$ (PA `lem:forms`(e)). The class-free form (f) gives it with $C_R=1/e$: its quotient is at least $n^{1-1/(2r)}\{\psi(\tfrac12)\log(en)-H\}$.

**P6** ($\alpha=1$). All masses are exact integrals of the density; I recomputed them **[hand]**.
- $\Lambda0$: $\int_0^{\varrho_n}\lambda^{-1}(\lambda/\varrho_n)^{a_n}d\lambda=1/a_n$ and $\int_{\varrho_n}^\infty\lambda^{-1}(\lambda/\varrho_n)^{-\alpha}d\lambda=1/\alpha$.
- $p_n=G_n((0,\varrho_n/2))=\alpha2^{-a_n}/(a_n+\alpha)$.
- $\Lambda1$: $G_n([\ell_n,4\ell_n])\ge G_n([\varrho_n,2\varrho_n])=a_n(1-2^{-\alpha})/(a_n+\alpha)$.
- Strong form: $-\log p_n=a_n\log2+\log\{(a_n+\alpha)/\alpha\}\ge(\log2)\,n\log(en)$.
- At level $H$: as for P5, with $\log2$ in place of $\psi(\tfrac12)$.
- A difference from P5 that the document should not blur: for P6 the window mass tends to $\tfrac12$ at $\alpha=1$, not to $1$; the prior keeps a Pareto tail above the knee.

**The two priors under the unit-scale conversion.** Theorem 2 is stated for $G_n$, the law of $\lambda=\sigma_0\lambda_{\rm raw}$. Both families are scale families in $\lambda/\ell_n$: if $\lambda_{\rm raw}$ is P5 or P6 with constant $\kappa$, then $\sigma_0\lambda_{\rm raw}$ is P5 or P6 with constant $\kappa_u=\sigma_0\kappa$, the same $a_n$ and the same $\alpha$ **[hand]** (PA l.658 gives the map $\kappa_u=\sigma_0\kappa$). All of the above holds for every fixed $\kappa>0$, so the choice of coordinates changes constants and onsets only.

**The linear-shape Gamma: the "at level $H$" example.** $a_n=c_an$ and mean $2\ell_n$.
- PA `lem:gamlow` (for $c_an\ge4$) gives $\psi(\tfrac12)c_an\le-\log p_n\le\psi(\tfrac12)c_an+\tfrac12\log(c_an)+\log(1/c_\Gamma)$, hence $-\log p_n/n\to c_a\psi(\tfrac12)$: the exponent is $b(\kappa)=c_a\psi(\tfrac12)=0.1931\,c_a$, a finite number.
- PA `prop:three`(a): the condition at level $H$ holds for $H<c_a\psi(\tfrac12)$ and fails for $H>c_a\psi(\tfrac12)$. The strong form fails.
- So Theorem 2 applies to this prior at level $H$ only on the classes with $H<c_a\psi(\tfrac12)$: the guarantee is conditional on the noise class. PA labels this COND (l.370, `tab:verif` l.646).
- On our designs an admissible level below $c_a\psi(\tfrac12)$ exists iff $c_a\psi(\tfrac12)>h_\tau/\sigma_0$ (AX l.425). For Gaussian noise this is $c_a>1.7258\,\varphi(z_\tau)/\sigma_0$ **[hand]**. At the median: $c_a>0.689$ at $\sigma_0=1$, $c_a>4.59$ at $\sigma_0=0.15$, $c_a>5.18$ at $\sigma_0=0.133031$.
- The primary pairs cannot be used with this prior unless $c_a\psi(\tfrac12)>1+\sqrt{m_2}/\sigma_0$ for the normal families (AX l.425).
- The exponent belongs to the prior and the analysis level together: at the level $x$ times the mean, $0<x<1$, the exponent is at least $c_a\psi(x)$ (PA l.594, l.646). Only $x=\tfrac12$ has a two-sided bound in a reviewed source.

---

## 5. Items derived in this audit (hand arithmetic; not in a reviewed source)

Each item is a single derivation by me. The second auditor's report is the independent check.

**A1. $\Lambda1$ for P5, explicit.** By PA `prop:v5`(c), $G_n([\ell_n,4\ell_n])\ge1-e^{-a_n\psi(1/2)}-e^{-a_n\psi(2)}$, which increases with $a_n$. Since $r\ge2$, $n\ge3$ and $a_n\ge a_3=3(1+\log3)=6.2958$. Then $e^{-a_3\psi(1/2)}=e^{-1.2160}=0.2964$ and $e^{-a_3\psi(2)}=e^{-1.9319}=0.1449$, so
$$G_n([\ell_n,4\ell_n])\ \ge\ 0.5587\ >\ \tfrac12\ >\ e^{-1}\ \ge\ e^{-d_n}\qquad\text{for every }n>r,$$
because $d_n\ge1$. Hence $\Lambda1$ holds with $(\kappa',B_1,n_1)=(4\kappa,1,r+1)$ for every $k\ge1$, and also with $B_1=\log2$. At $k=2$ ($n\ge4$, $a_4=9.5452$) the mass is at least $1-0.1582-0.0535=0.7883$. $B_1=0$ is not available, because the mass is below $1$.

**A2. $\Lambda1$ for P6 at $\alpha=1$, explicit.** By PA `prop:v6`, $G_n([\ell_n,4\ell_n])\ge a_n/\{2(a_n+1)\}$, increasing in $a_n$; at $a_3=6.2958$ it is $0.4315>e^{-1}\ge e^{-d_n}$. Hence $(\kappa',B_1,n_1)=(4\kappa,1,r+1)$ for every $k\ge1$. The exact mass is
$$G_n([\ell_n,4\ell_n])=1-\frac{a_n2^{-\alpha}}{a_n+\alpha}-\frac{\alpha2^{-a_n}}{a_n+\alpha},\qquad\text{at }\alpha=1:\quad\frac12+\frac{\tfrac12-2^{-a_n}}{a_n+1}>\frac12,$$
so $B_1=\log2$ also works from $n_1=r+1$. For a general $\alpha>0$ the source bound $\tfrac12(1-2^{-\alpha})$ gives $B_1=\log\{2/(1-2^{-\alpha})\}$ for every $n$ with $a_n\ge\alpha$.

**A3. The class-free form for P5 and P6.** For any prior with the strong form, $(-\log p_n-Hn)/d_n=n^{1-1/(2r)}\{-\log p_n/n-H\}\to\infty$ for every $H$; so the hypothesis of PA `lem:forms`(f) holds at every level. The two explicit lower bounds are in rows P5-3H and P6-3H.

**A4. A sufficient onset for the condition at level $H$.** PA `lem:forms`(b) needs $-\log p_n\ge Hn+(D_0+1)d_n$. Since $d_n\le n$, this holds for P5 once $\psi(\tfrac12)\log(en)\ge H+D_0+1$, that is
$$n\ \ge\ \exp\Bigl\{\frac{H+D_0+1}{\psi(1/2)}-1\Bigr\}\quad\text{(P5)},\qquad n\ \ge\ \exp\Bigl\{\frac{H+D_0+1}{\log2}-1\Bigr\}\quad\text{(P6)}.$$
$D_0$ has no numerical value in any source: it contains the constants $C_{sb}$ and $C_{bv}$ of T11, and T11 l.1157 says $C_{sb}$ "is not evaluated". So $n_S(H)$ exists but is not a number.

**A5. The primary pair and P5.** PA `prop:v5`(f) bounds the onset from below: $n_S^{\min}(H)\ge\exp\{(H-c_1)/\psi(\tfrac12)-1\}$ with $c_1=\tfrac1e+\tfrac13\log^+(C_R/c_\Gamma)$. With $C_R=1$: $\log(1/c_\Gamma)=2.2466$ and $c_1=1.1168$. For the Gaussian median at $\sigma_0=0.15$:
- primary level $H=4.333$: $n_S^{\min}\ge\exp(15.65)\approx6.3\times10^6$;
- sharper level $H=1.997$: $n_S^{\min}\ge\exp(3.55)\approx35$.

So for P5 the primary pair is valid but empty at any practical $n$: its $t_n$ exceeds $1$ below $n=2.93\times10^5$ (AX l.423), and the prior condition at that level cannot start before $n\approx6\times10^6$. For P6 the source table (PA l.416–424) gives $-\log p_n/n\ge3.9,\,5.5,\,7.1$ at $n=10^2,10^3,10^4$, so the level $4.33$ is reached, to leading order, between $n=10^2$ and $10^3$. These are bounds on the onset of the hypothesis only; they are not statements about when the posterior contracts.

**A6. $\Lambda1$ for the linear-shape Gamma, explicit.** T11 `lem:grow`(a) gives $G_n([\ell_n,4\ell_n])\ge1-4/(c_an)\ge\tfrac12$ for $n\ge8/c_a$, hence $(\kappa',B_1,n_1)=(4\kappa,\log2,\max\{r+1,\lceil8/c_a\rceil\})$. The Chernoff bounds give a smaller onset: at $c_an\ge5$ the mass is at least $1-0.3807-0.2156=0.4037>e^{-1}$, hence $(4\kappa,1,\max\{r+1,\lceil5/c_a\rceil\})$.

**A7. The linear-shape Gamma at the boundary level fails.** Let $H=c_a\psi(\tfrac12)$, so $Hn=\psi(\tfrac12)a_n$. The lower bound of PA `lem:gamlow` gives $p_ne^{Hn}\ge c_\Gamma(c_an)^{-1/2}$. Hence
$$d_n\,p_n\exp\{Hn+D_0d_n\}\ \ge\ c_\Gamma\,(c_an)^{-1/2}\,d_n\,e^{D_0d_n}\ \longrightarrow\ \infty,$$
because $D_0=B_1+4C_DC_1'>0$ ($C_D\ge\tfrac32$, $C_1'>0$) and $e^{D_0n^{1/(2r)}}$ outgrows $\sqrt n$. So the condition at level $H=c_a\psi(\tfrac12)$ fails for every $(C_R,n_S)$: for this family the condition at level $H$ holds **iff** $H<c_a\psi(\tfrac12)$.

**A8. The growing-shape family.** For $\mathrm{Gamma}(a_n,a_n/(2\ell_n))$ with $a_n\ge4$, PA `lem:gamlow` gives $-\log p_n=\psi(\tfrac12)a_n+O(\log a_n)$. So the strong form holds iff $a_n/n\to\infty$, and the exponent is finite iff $a_n=O(n)$ along a subsequence. P5 is the case $a_n=n\log(en)$; the linear-shape Gamma is the case $a_n=c_an$.

**A9. Rechecks listed in Section 4:** the VS and S radii; the Beta addend at the median; the three mean check-loss identities; the truncation proof of PA `lem:T`(b); the constant $c_\Gamma$; the DC1 mean, standard deviation and Chebyshev comparison; the Gaussian $h_\tau$ list; the thresholds on $c_a$; the scale-family remark.

---

## 6. GAP list

**G1. $\Lambda1$: no explicit $n_1$ in a reviewed source (P5, P6).**
- *What is missing.* PA `prop:v5`(c) and `prop:v6` give $\kappa'=4\kappa$ and "any $B_1>0$ for large $n$". The stand-alone document needs one fixed triple, because $M$, $C_I$ and $D_0$ depend on $B_1$ and the onset on $n_1$.
- *Proposed closure.* A1 and A2: $(\kappa',B_1,n_1)=(4\kappa,1,r+1)$ for both priors, for every $k\ge1$. Each is three lines from a sourced bound and can be written into the document.
- *ED job.* None. No new numbers are needed; the arithmetic needs only a second check.

**G2. The linear-shape Gamma at $H=c_a\psi(\tfrac12)$.**
- *What is missing.* PA `prop:three`(b) shows that the exponent alone does not decide the boundary level. No reviewed source decides it for this family.
- *Proposed closure.* A7 shows that it fails. Until that is checked, the document should state the example for $H<c_a\psi(\tfrac12)$ and for $H>c_a\psi(\tfrac12)$ only.
- *ED job.* None.

**G3. The linear-shape Gamma is an example, not a candidate prior.**
- *What is missing.* (i) $\Lambda1$ has no displayed derivation with constants in PA; `tab:verif` row 8 says "yes" only. A6 supplies it from T11 `lem:grow`(a). (ii) $c_a$ has no ruled default, and the prior is not on the menu (PA l.646). (iii) Its coverage of our designs is conditional: at $\sigma_0=0.15$ the Gaussian median needs $c_a>4.59$.
- *What must not be used.* Two related statements are deferred and unreviewed (PA l.768–779, items 1 and 2): the two-sided bound at a general fraction $x$ of the mean, and coverage at every finite $H$ through an analysis level that depends on $H$.
- *ED job.* None.

**G4. Fixed $\sigma_0$ against the production setting.**
- *What is missing.* Theorem 2 is a fixed-scale statement. With $\sigma$ learned and P5 or P6 no theorem applies (PA l.686: OPEN). Felipe accepted this as a type-1 gap (`hq/OWNER_RULES.md`, rule E32).
- *Also.* The SF pilots use $\sigma_{\rm or}(n)$, one value per size ($0.133031$ at $n=1000$, $0.132993$ at $n=4000$), while the theorem fixes one $\sigma_0$ for all $n$; each size is its own fixed-scale comparison (AX l.128).
- *ED job.* None; this is a theory item (track G-L).

**No ED job is required by any status in this report.** Three optional jobs follow. They would add numbers that the writer may want to print; no status depends on them.

- **J1 (optional): the admissible range as numbers.** Compute $h_\tau=\int_0^1m(u)\,du$ and $\overline m_\tau=\max_{u\in[0,1]}m(u)$ for the three families at the eleven levels $\tau\in\{0.05,0.25,0.50,0.75,0.95,0.90,0.93,0.96,0.97,0.98,0.99\}$, with $m(u)=s(u)\varphi(z_\tau)$ (Gaussian), $m(u)=2\delta u(1-u)D+\varsigma^2f_u(q_\tau(u))$ (mixed normal; $q_\tau(u)$ by root-finding on $F_u(q)=\tau$), and $m(u)=(1-\tau)q_bb/(b+1)$, $b=11-10u$ (Beta). Use adaptive quadrature with relative tolerance $10^{-10}$ and a grid of $10^5$ points for the maximum. Print six significant digits, and $h_\tau/\sigma_0$ at $\sigma_0\in\{1,\,0.15\}$. Checks: Gaussian $h_\tau=\varphi(z_\tau)/3$ and $\overline m_\tau=\varphi(z_\tau)/2$; mixed normal inside $[0.6782\varphi(z_\tau),\,0.7072\varphi(z_\tau)+0.0223]$; Beta below $\tfrac{11}{12}\tau(1-\tau)$. Deterministic, one CPU, seconds.
- **J2 (optional): DC1 for the other cells.** Rerun `dc1.R` part (2) with the generator's Beta and mixed-normal noise and all eleven $\tau$ (Gaussian too): $n\in\{250,500,1000,2000,4000,8000,16000\}$, $1000$ draws per $n$ (seeds 100001–101000), $\sigma_0=0.15$ and raw units. Report mean, sd, q95, q99 and max of $Q_*/n$, and exceedance frequencies at the levels $1.02$, $1.05$ and $1.13$ times $h_\tau/\sigma_0$ (from J1) and at the sharper level $(\overline m_\tau+0.1)/\sigma_0$. Rerun part (1) for all 66 cells at the same $n$ (stop at $16{,}000$; see F3) and print $V^*$ beside the certified radius of AX Table 4.
- **J3 (optional): a sharper mixed-normal radius.** For the eleven $\tau$, evaluate $q_\tau'''(u)$ from the implicit identity of AX l.309 at the $N=10^5$ midpoints $u_j$ and report $\frac1N\sum_j\lvert q_\tau'''(u_j)\rvert+\tilde m_4/(4N)$, with $\tilde m_4$ the bound of AX l.486. The second term makes the midpoint sum an upper bound for $c_{\rm M}(\tau)$, up to floating-point error in the evaluations.

---

## 7. Flags for the writer

**F1. Cite `APPX1_FINAL.tex`, not `rounds/R2/merged.tex`.** BRIEF (commit `a175866`) and W11 (commit `74d7e00`) predate the sign-off of AX (commit `f648ec7`). BRIEF l.233 still says "the final file has not landed yet"; W11 l.230 still says "pre-review" and that the round-2 judge was cancelled. Both are out of date: the judge ruled and AX is final (`ROUND_LOG.md` l.338–346). Lines 1–527 have the same numbers in the two files. The open items in W11 Table `tab:open` are closed by the close-out items K1–K5; I verified K1–K4 in the text (AX l.247, l.252, l.425, l.508).

**F2. Do not quote margin constants from the paper's `tab:ass:margins`.** 23 of its printed entries are on the non-admissible side of the exact constant (AX Table 3 daggers; Table 8 l.541). Use the certified entries of AX Table 3 or the elementary constants of AX `lem:elem`.

**F3. One DC1 entry exceeds a proved bound.** For S at $k=2$ and $n=256{,}000$ DC1 prints $V^*=157.92$ (`RESULT.md` l.28), while $V^*\le16\pi^2=157.914$ is proved for every $n$. DC1 diagnoses floating-point cancellation at very large $n$ for other columns (l.41–42), not for this one. The excess (at least $0.001$) is of the size that rounding noise in third differences produces at this $n$ **[hand, order of magnitude]**. Quote DC1's $V^*$ only for $n\le64{,}000$. DC1's "limit" row is a finite-difference estimate ($157.83$ for S, below the exact $157.914$), not the analytic limit.

**F4. DC1's plot title is clipped.** The right panel of `dc1_plots.pdf` reads "M = 100"; the run used $1000$ draws. The plotted values match the $1000$-draw table (maximum $1.028$ at $n=250$, which is $0.15424/0.15$). Do not reuse the figure as it is.

**F5. Print the sharper pair beside the primary pair** (Section 4.2 and A5).

**F6. Two valid values of $C_R$.** The strong form gives $C_R=1$ (PA `lem:forms`(e)); the class-free form gives $C_R=1/e$ (PA `lem:forms`(f)). $C_-$ and $n_S$ change with the choice. Use one throughout.

**F7. Numbering.** "Theorem 1" and "Theorem 2" are the T21 names; in the paper as it stands Theorem 2 is the result for several levels (AX l.510). "Lemma 2" and "Lemma 4" are PA's `lem:forms` and `lem:T`.

**F8. Scope sentences the document needs.** Every check is for one level $\tau$ at a time; nothing concerns the joint fit. That a hypothesis holds says nothing about the onset $n_0$ (AX l.84). The paper's current fits (untruncated fixed Gamma, learned $\sigma$) are covered by neither theorem (AX l.457, l.495).

**F9. A trivial rounding point.** AX Table 2 (l.120) prints $h_\tau/\sigma_0=0.1329$ at $\sigma_0=1$; $h_\tau=0.13298$, and AX l.416 rounds it up to $0.1330$. Since the admissible levels are those above $h_\tau/\sigma_0$, print $0.1330$.
