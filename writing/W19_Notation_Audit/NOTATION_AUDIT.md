# W19 — Notation audit of the proofs

**Auditor:** Claude Fable 5.2 (sub-agent). **Date:** 2026-12-06. **Baseline:** commit `2af5bc8`, 69 pp.
**Result:** 72 pp; 0 errors, 0 undefined references or citations, 0 overfull boxes. Not committed.

**Order audited against.** Every piece of notation used in the paper's proofs must be defined before the proofs begin: in the main text (`methodology.tex`, `theory.tex`, `appendix_assumptions.tex`) or in a notation block at the start of Appendix A. A symbol used in one proof only is fine if it is defined at its first use.

**Scope found.** Every `\begin{proof}` in the paper is in `paper/sections/appendix_theory.tex` (20 lemmas, 2 propositions, the proofs of Theorems 1 and 2). `appendix_pmala.tex` and `appendix_assumptions.tex` contain no theorem, lemma, proposition or proof environment; their derivations were read for overlaps only (Section 2c, tier 3) and were not edited.

**What was done.** One new subsection, **A.1 "Notation and conventions"** (`pf:sec:notation`, `appendix_theory.tex` l.27–104), now holds the shared notation. The old sites keep their formulas as reminders ("Recall that …"). Only `appendix_theory.tex` was edited.

Line numbers: "old" = `appendix_theory.tex` at `2af5bc8`; "new" = working tree. `th` = `theory.tex`, `me` = `methodology.tex` (both at `2af5bc8`, untouched by me).

---

## 1. Audit table

Action codes: **ok** (already defined before use, untouched) · **added** (no definition existed; one was written) · **moved** (definition now in A.1; old site is a reminder) · **indexed** (fixed in a lemma statement or inside a proof, left there; A.1 lists where) · **reported** (double meaning, Section 2).

### 1a. Symbols that needed an action

| Symbol | First use (old) | Definition: before → after | Action |
|---|---|---|---|
| $y$ (data vector; main text writes $\boldsymbol y$) | l.27 | never stated → A.1 l.35 | added |
| $\mathbb E$ vs $\mathbb E_{\theta^*}$ (main text) | l.27; th l.70 | link never stated → A.1 l.35 | added |
| $\mathrm{pr}$, $\mathbb E$ applied to auxiliary variables (Rademacher signs, Gaussians) | l.175, l.317 | not covered by the l.27 definition → A.1 l.35 | added |
| $\mathbb E_{Q_\lambda}$ | l.398 (proof of Lemma 13) | never defined → A.1 l.35 | added |
| i.i.d. | l.112 | never expanded → A.1 l.35 | added |
| $\mathrm{Gamma}(a,b)$ (shape, rate), $\Gamma(\cdot)$ | l.392, l.803 | implicit (me l.27, density only) → A.1 l.35 | added |
| superscript $c$ (complement) | l.273 | never defined → A.1 l.35 | added |
| Tonelli / Fubini / measurability conventions | l.102, l.139, l.263 | scattered → A.1 l.35 (pointers to A.5, Prop. 1) | added |
| $\mathbf 1(\cdot)$, $\mathbf 1_A$ (indicator; Section 2 writes $\mathbb 1$) | l.27 | never defined → A.1 l.38 | added, reported |
| $\lVert\cdot\rVert_1,\lVert\cdot\rVert_2,\lVert\cdot\rVert_\infty$, $\langle\cdot,\cdot\rangle$ | l.36, l.50 | never defined → A.1 l.38 | added |
| $\lVert\cdot\rVert_{\mathrm{op}}$, $\lVert\cdot\rVert_F$, $\mathrm{tr}$, $\lambda_{\min}$, $I$, $I_m$, $\lvert X\rvert$ | l.74, l.150, l.161, l.178, l.206 | never defined → A.1 l.38 | added |
| $\lVert p\rVert_{\ell_2(W)}$ | l.331 (proof of Lemma 11) | never defined → A.1 l.38 | added |
| $\mathrm{Leb}_r$ | l.75 | never defined → A.1 l.38 | added |
| $(x)_+$ | l.191 | never defined → A.1 l.38 | added |
| $\lesssim$, $\asymp$, $O(\cdot)$, $o(\cdot)$ | l.48, l.379, l.383 | never defined → A.1 l.38 | added |
| $\lVert v\rVert_n$ | l.36 | outline l.36 → A.1 l.38; reminder l.108 | moved |
| $\varepsilon_n$ | l.38 | outline l.38 → A.1 l.32; reminder l.110 | moved |
| $\delta=\theta-\theta^*$, $Z_i$, $\widehat{\mathcal L}$, $\mathcal L$ | l.36–38 | outline → A.1 l.41–45; reminder l.108 | moved |
| $F_i$, $\ell_i(t)$, $m_i(t)$, $\zeta_i$, $C_1$ | l.50 ($\zeta_i$), l.105 | l.105 → A.1 l.45; reminder l.176 | moved |
| $F_i(t)=F_{y_i}(\theta^*_i+t)$ (link to Assumptions A, B) | l.121–122 | never stated → A.1 l.45 | added |
| $F(t-)$ (left limit) | l.121, l.691 | never defined → A.1 l.45 | added |
| $\zeta$ (the vector), "score" | l.50 | named in the outline only → A.1 l.45 | added |
| $\widehat{\mathcal R}$ | l.50 | proof of Lemma 15 (l.446) → A.1 l.45 (pointer to $R_i$, Lemma 2(c)) | added |
| "By B", "Under A and B" (Assumptions A, B) | l.121, l.122 | abbreviation never defined → written out, new l.192–193 | added (expanded), reported |
| $b_p(t)$, $S$, $s_j$, $\mathcal P$, $N$, $P$, $P^\perp$, $Q_\lambda$, $V_r$ | l.47 ($N$, $S$) | l.64, l.68 (after the outline) → A.1 l.48; pointer l.136 | moved |
| Laplace$(\lambda)$ (the name) | l.47, l.175 | never attached to the density → A.1 l.48 | added |
| $(c,u)$ coordinates, $\nu_\lambda$ | l.44, l.47 | Lemma 1(b) l.75 → A.1 l.48; Lemma 1(b) now "Recall that" (l.146) | moved |
| $j_n$ | l.131 | l.131 → A.1 l.48; reminder l.202 | moved |
| $u^*$, $c^*$, $\bar c(u)$ | l.83 | Lemma 1(c) → A.1 l.48; Lemma 1(c) now "Recall that" (l.154) | moved |
| $\Pi(\cdot\mid y)$, $N_\lambda(B)$ | l.42 | outline display, (35), (39) → A.1 l.56–60; later displays restate | moved |
| "rescaled problem" meaning of $G_n,L,\underline f,\bar f,\bar V,\kappa,\kappa'$ | l.59 | end of the reduction only → also A.1 l.60 | added, reported |
| $h$, $J'$, $V_J$, $P_J$ | l.145 | l.145 → A.1 l.63; reminder l.216 | moved |
| $t$, $t_j$, $\Omega_\zeta(J)$ | l.413 | l.413 → A.1 l.63–67; reminder l.484 | moved |
| $A$, $B_\varrho$, $\varphi$ | l.167 | l.167 → A.1 l.67; reminders l.238, l.341 | moved |
| $\mathbf G_w$, $\mathbf b(x)$, $g_r$, $C_s$ | l.204 | l.204–208 → A.1 l.67–71; reminder l.275 | moved |
| $\mathfrak b_n^2(\theta^*;\lambda)$ | l.220 | l.218 → A.1 l.71–75; reminder l.289 | moved |
| $\lambda^*$, $e_o^2$, $x$ | l.222 ($\lambda^*$, before its definition) | l.266 → A.1 l.75–79; reminder l.337 | moved |
| $u^\circ$ | l.48 (outline, undefined there) | proofs of Lemma 9 and Theorem 1 (local) → gloss at l.120 | added |
| $K(\rho,T)$ | l.314 | l.314 → A.1 l.82; reminder l.385 | moved |
| $\rho_n$, $T_n$, $K_n$, $\alpha_n$, $s_0$ | l.49 ($K_n$) | l.352–356 → A.1 l.82–86; reminder l.423 | moved |
| $J$ (knots vs levels), indices $i$, $j$, $l$, $h$ | l.50, l.574 | l.574 only → A.1 l.89 | added, reported |
| $\theta_{ij}$ ($i$th entry of $\theta_j$) | l.642, l.770 | implicit in (21) → A.1 l.89 | added |
| $\theta^*_j$, $V^*_j$, $\sigma_{0j}$, $\Theta$, $\boldsymbol\lambda$, $G_n^\otimes$, $\mathcal C$ | l.574 | th l.107, me l.175, old l.574 → also A.1 l.89; reminder l.645 | moved |
| $\bar w_j$, $\mathcal Z_j$, $\Pi_j$, $\Pi^\otimes$ | l.580–582 | l.580–582 → A.1 l.89–93; reminders l.649, l.653 | moved |
| $\Pi_{\mathcal C}$, $\mathcal Z_{\mathcal C}$ | l.585 | th l.113; (49) → pointer in A.1 l.93 | indexed |
| $\Omega$ (three meanings) | l.431, l.521, l.759 | each at its site → all three listed in A.1 l.104 | indexed, reported |
| $\underline\kappa$ | l.738 | th l.135 (index $h$) and proof l.738 (index $l$) → proof now "As in Section 3.4, let" (l.807) | reminder |
| "$\rho_n,T_n,K_n,\alpha_n$ are defined before Lemma 13" | l.694 | pointer now to A.1 (l.765) | pointer fixed |

### 1b. Named constants, thresholds, sets and events fixed inside a lemma or a proof (left in place, indexed in A.1 l.96–103)

| Symbol | Fixed at (new line) | Action |
|---|---|---|
| $c_\infty$, $c_F$, $c_{\mathrm{op}}$ | Lemma 3 (l.219) | indexed |
| $C_{\rm sb}$ | Lemma 4 (l.241) | indexed |
| $\delta_A$, $K$, $c_K$ | Lemma 5 (l.255–257) | indexed |
| $C_{\rm bv}$ | Lemma 7 (l.300) | indexed |
| $C_D$, $n_D$, $\Omega_E$ | Lemma 9 (l.344–346) | indexed |
| $C_I$ | Lemma 11 (l.397) | indexed |
| $n_L$, $\Omega_G$ | Lemma 13 (l.430–434) | indexed |
| $\lambda^*=\kappa'n^{r-1/2}$, $q$, $W$, $C_1'$, $B_2$, $A_0$, $\lambda_0$, $C_f$, $M_1$, $M$ | proof of Theorem 1, "Constants" (l.547–561) | indexed |
| $d_n$, $\mathcal A_n$, $J_o$, $\Omega_o$, $\mathcal E_a$, $a_j=2^jM_1$, $C_{\rm sh}$, $C_o$, $C_\ast$, $C$, $n_0$ | proof of Theorem 1 (l.567–628) | indexed |
| $C_{{\rm ev},j}$ | Lemma 16 (l.671) | indexed |
| $g_0$ | Lemma 19 (l.756) | indexed |
| $s_n$, $\eta_n$, $c_{\sup}$, $n_{\sup}$ | Lemma 20 (l.773–776) | indexed |
| $G_{n,l}'$, $\eta_{n,l}$, $c_l$, $n_{\sup,l}$, $\Omega_l$, $M^{(l)}$, $C^{(l)}$, $n_0^{(l)}$, $M_l$, $C_l$, $A_j$, $U$ | proof of Theorem 2 (l.807–848) | indexed |
| $c_1$, $\gamma_n$ | Proposition 2 (l.876, l.882) | indexed |

### 1c. Defined before the proofs in the main text — ok, untouched

| Symbol | Definition |
|---|---|
| $k$, $n$, $D$, $m$ | me l.17; th l.16 |
| $\tau$, $\rho_\tau$, $\sigma$ | me l.15, l.32, l.38 |
| $\lambda$, $\ell_n$, $\kappa$, $a_0$, $b_0$ | me l.22–24; th l.54 |
| $\theta^*$, $F_{y_i}$, $\mathrm{TV}$, $V^*$, $\Delta_n^2$ | th l.16–19 (restated in A.1 l.41 with $\mathrm{TV}^{(r)}=\mathrm{TV}$) |
| $\sigma_0$, $G_n$, $\Pi(B\mid\boldsymbol y)$, $\lambda_{\mathrm{TV}}$ | th l.23–28 ($\lambda_{\mathrm{TV}}$ is not used in Appendix A) |
| $L$, $\underline f$, $\bar f$, $\bar V$ | th l.33, l.42, l.50 |
| $(\Lambda0)$, $(\Lambda1)$, support condition, $\kappa'$, $B_1$, $n_1$ | th l.56–61 |
| $M$, $C$, $n_0$ | th l.73, l.124 |
| $J$, $\tau_j$, $w_j$, $M_j$, $C_j$, $c_j$ | th l.105–135 |
| $r=k+1$, rate exponent | old l.27 (kept, A.1 l.32) |
| $\Pi_\lambda$, equation (33) | old l.28 (kept, A.1 l.51–55; still the first numbered equation of the appendix, with the same number) |

### 1d. Symbols local to one proof — ok (each is defined at its first use; untouched)

| Proof | Local symbols |
|---|---|
| Lemma 1 (coordinates) | $a=\min\{\tau,1-\tau\}$, $H$, $\varrho(u)$ |
| Lemma 2 (check loss) | $R_i(t)$ (statement (c)), $t,t',s$ |
| Lemma 3 (spline) | $e_j$, $p_i(x)$, $q_j$, $a$, $t_l$, $x$, $\omega_l$, $d_p$, $E$ |
| Lemma 4 (small ball) | $V$, $V_j$, $g$, $\mu_q$, $\gamma_q$, $G_V$, $\mathcal V$, $\tilde b$, $b_{\rm ev}$, $K_\varrho$, $t_q$, $\vartheta_r$, $\beta_r$, $x$ |
| Lemma 5 (quadratic shift) | $\pi$, $\mathbb E_B$, $f_j$, $j'$, $A_{-j}$, $Q_{-j}$, $g(t)$, $\Lambda(s)$, $e_{j'}$, $w$ |
| Lemma 6 (smoothed truth) | $u_w$, $W_j$, $a_j$, $x_l$, $K^{(j)}$, $d_j$; $H$ in the paragraph on $g_r$ |
| Lemma 7 (bias) | $c_0$, $w$ |
| Lemma 8 (evidence) | $W'$, $x$, $\mathcal G$, $v_0$, $C_2$, $Z_0$, $\bar\nu$, $\bar{\mathcal L}$, $\bar\ell_i$ |
| Lemma 9 (denominator) | $\varepsilon=2e_o$, $u^\circ$, $\mathcal G$, $a_j$, $v_0$ |
| Lemma 10 (width) | $\xi$ (Rademacher) |
| Lemma 11 (interpolation) | $a$, $T$, $s$, $i_0$, $C_0$, $W$, $w$, $\delta_W$, $p$, $S_w$, $u_W$, $\varrho_w$, $v$, $C'$, $x^*$ |
| Lemma 12 (concentration) | $K$, $G_K$, $G_K^{(i)}$, $Z_i'$, $\ell_i'$, $\widehat{\mathcal L}^{(i)}$, $\hat\delta$ |
| Lemma 13 (localization) | $G_{K_n}$, $J_n$, $t(\delta)$, $\hat\delta$, $A_1$, $A_2$, $\Gamma$, $\bar t$, $\vartheta$, $\gamma$ |
| Lemma 14 (score events) | $v=\tau(1-\tau)$, $Q$, $W$, $b$ |
| Lemma 15 (balls and shells) | $y_0$, $a$, $\xi$, $\Omega$, $\beta_J$, $\mathcal B$, $\mathcal E$, $s$, $I_1$, $I_2$, $\bar I_1$ |
| Lemma 16 (evidence at a penalty) | $a_j=\min\{\tau_j,1-\tau_j\}$ |
| Lemma 19 (separation) | $F=F_{y_i}$, $d$ |
| Theorem 2 | $\sigma=\sigma_{0j}$ ("Expectation" step), $\vartheta$, $l'$ |
| Proposition 2 | $\gamma_n$, $t$ |

Lemmas 17, 18 and Proposition 1 introduce no local symbols.

---

## 2. Double meanings and renaming proposals

Nothing was renamed. A.1 now states the context-dependent readings of $J$, $\Omega$, the indicator, $y$, $\mathbb E$ and the rescaled constants, so each is at least declared before the proofs.

### 2a. Already open with Felipe (listed, not acted on)

1. **$\ell_j$ vs $\ell_n$.** Box bounds $\ell_j$ (me l.191, Appendix C) vs lower bound $\ell_n$ of the penalty.
2. **$M_j$ vs $M_j$.** Metric $M_j$ (me l.207, l.242) vs constants $M_j$ of Theorem 2 (th l.133).
3. **$w_j$ vs $w_{ij}$.** Integrand $w_j(\theta,\lambda)$ (th l.109) vs weights $w_{ij}$ (me l.200). The audit adds a third reading: $w_j$ is also the $j$th coordinate of the integration variable $w$ in the proof of Lemma 5 (new l.262).

### 2b. New — shared symbols with two meanings (tier 1: a rename is worth considering)

| # | Symbol | Meanings | Proposal |
|---|---|---|---|
| 1 | $\Omega$ | (i) any event in the hypothesis of Lemma 15; (ii) $\Omega_E\cap\Omega_G\cap\Omega_o$ in the proof of Theorem 1; (iii) $\bigcap_l\Omega_l$ in the proof of Theorem 2, where $\Omega_l$ is $\Omega_E\cap\Omega_G$ of level $l$ and **not** the $\Omega$ of (ii) at level $l$ | proof of Theorem 2: $\Omega_l\to\Omega_{\sup,l}$, $\Omega\to\Omega_{\sup}$ (matches $c_{\sup}$, $n_{\sup,l}$) |
| 2 | $b_0$ | prior rate $b_0$ (me l.24; Proposition 2) vs the function $b_0(t)$, i.e. $b_p$ at $p=0$, in Pascal's rule (34) | binomial functions $b_p\to\mathsf b_p$, or write $\binom tp_{+}$ |
| 3 | $M_1$, $C_1$, $c_1$, $B_1$, $B_2$ | $M_1$ of (44), $C_1=\max\{\bar f/2,1/L\}$, $c_1$ of Proposition 2, $B_1$ of $(\Lambda1)$ and $B_2=B_1\kappa'^{1/r}$ vs the level-indexed $M_j$, $C_j$, $c_j$ at $j=1$ (Theorem 2) and the boxes $B_j$ at $j=1,2$ (me l.193). The proof of Theorem 2 already has a sentence for the first three (new l.832) | $M_1\to M_\circ$; $C_1\to C_{\mathcal L}$, $C_1'\to C_e$; $c_1\to c_G$; $B_2\to B_1'$; boxes are covered if overlap 2a.2 is resolved |
| 4 | $J$ | number of knots (A.2–A.11) vs number of levels (Sections 2–3, A.12–A.13). Declared at A.12 and now in A.1 | knots $J\to J_{\rm kn}$ (and $J_o\to J_{{\rm kn},o}$), or keep with the declaration |
| 5 | $x$ | $x=4ne_o^2$ (Lemmas 9, 20, Theorem 1) vs free $x>0$ in Lemma 8 (instantiated with it), vs locals in the proofs of Lemmas 3, 4, 6, 11, vs the argument of $\mathbf b(x)$ and of the proximal map $T(x)$ (Section 2) | $x\to x_n$ |
| 6 | $t$ | fine score $t=S^\top(I-P_J)\zeta$ (Lemmas 14, 15, Theorem 1) vs the real argument of $\ell_i,m_i,R_i,F_i,b_p$, vs $t(\delta)$, $\bar t$ (Lemma 13), $t_q$, $t_l$, and the sweep index $t$ (Section 2) | fine score $t\to\tilde\zeta$ |
| 7 | $\ell_i(t)$, $m_i(t)$ | loss increments $\ell_i$ vs $\ell_n$ (and overlap 2a.1); mean increments $m_i$ vs the number of rows $m$ | $\ell_i\to\widehat{\mathcal L}_i$, $m_i\to\mathcal L_i$, so that $\widehat{\mathcal L}=\sum_i\widehat{\mathcal L}_i$ and $\mathcal L=\sum_i\mathcal L_i$ |
| 8 | $\lambda^*$ | "comparison penalty", while the star marks the truth on $\theta^*$, $u^*$, $c^*$, $V^*$ | $\lambda^*\to\lambda_{\rm c}$ |
| 9 | $h$ | knot spacing $h=\lceil m/J\rceil$ vs shift $h\in\mathbb R^m$ (Lemma 5) vs level index $h$ in $\underline\kappa=\kappa\min_{1\le h\le J}\sigma_{0h}$ (th l.135; the proof writes $l$) | Section 3.4: index $h\to l$ (one character, main text); Lemma 5: $h\to z$ |
| 10 | $K$ | set $K(\rho,T)$, $K_n$; generic compact $K$ (Lemma 12, instantiated with $K_n$); constant $K$ of Lemma 5; integer $K_\varrho$ and kernel $K^{(j)}$ (local) | Lemma 5: $K\to k_A$; proof of Lemma 4: $K_\varrho\to q_\varrho$ |
| 11 | $W$ | window of penalties $W$, $W'$ (outline, Lemmas 8, 9, Theorem 1) vs windows of indices $W$, $W_j$ (proofs of Lemmas 6, 11) vs matrix $W=(I-P_J)S$ (proof of Lemma 14) vs $W=\mathrm{diag}(w)$ (Section 2) | index windows $W\to I_w$; proof of Lemma 14: $W\to F_J$ |
| 12 | $A$, $B$ | matrix $A=n^{-1/2}P^\perp S$ and generic $A$ (Lemma 5) vs Borel sets $A$, $A_j$ (A.12) vs $A_1,A_2$ (Lemma 13), $A_0$ (Theorem 1), $\mathcal A_n$; Borel set $B$ vs ball $B_\varrho$ vs $\mathcal B$ vs $B_1,B_2$ vs boxes $B_j$; and, until this pass, "A", "B" as abbreviations of the Assumptions | A.12: sets $A,A_j\to\mathcal U,\mathcal U_j$ (their union is already $U$) |
| 13 | $a_j$ | columns of $A$ (Lemma 5, proof of Lemma 9); $a_j=2^jM_1$ (Theorem 1); $a_j=\min\{\tau_j,1-\tau_j\}$ (Lemma 16); window offsets (proof of Lemma 6). Also $a$: $\min\{\tau,1-\tau\}$, shell index, $\lVert\delta\rVert_n$ | Lemma 16: $a_j\to\underline\tau_j$; Theorem 1: shells indexed by $2^jM_1$ directly |
| 14 | $N$ vs $N_\lambda$ vs $Q$ | basis $N$ of $\mathcal P$ vs numerator measure $N_\lambda$; the same basis is called $Q$ in me l.263 and Appendix C, while $Q_\lambda$ is the Laplace law in Appendix A ($Q$ is also the quantile function in th l.21 and a matrix in the proof of Lemma 14) | Section 2.7 / Appendix C: $Q\to N$; $N_\lambda\to\mathfrak N_\lambda$ |
| 15 | $\kappa,\kappa',L,\underline f,\bar f,\bar V,G_n$ | constants of the model vs constants of the rescaled problem (A.4–A.11 and Lemma 20). Declared at the end of A.3 and now in A.1 | keep; or a tilde on the rescaled constants |
| 16 | $\mathbf 1$ | indicator in Appendix A; all-ones vector in Section 2 and Appendix C, where the indicator is $\mathbb 1$ | set the macro `\ind` to `\mathbbm 1` (one line, no text change) |
| 17 | $o$ vs $0$ subscripts | $e_o,J_o,\Omega_o,C_o$ next to $A_0,\lambda_0,s_0,y_0,v_0,Z_0,g_0,n_0,C_0,c_0$ | $o\to\circ$ (as in $u^\circ$) |

### 2c. New — lower priority

**Tier 2: a shared symbol against a symbol local to one proof (each local is defined at its use).**
$y_0$ (Lemma 15) vs the data $y$ · $\xi$: Rademacher signs (Lemmas 10, 12, 13) vs scalar $\xi\ge0$ (Lemma 15) vs $\xi\sim N(0,I)$ (me l.147) · $s$: columns $s_j$, constant $s_0$, sequence $s_n$, exponent $s\in\{1,2\}$, $s=\lVert\delta\rVert_\infty$ · $V$: $V^*$, $\bar V$, $V_r$, space $V_J$, mixing variables $V$, $V_j$ (proof of Lemma 4) · $G$: priors $G_n$, $G_n'$, $G_{n,l}'$ vs suprema $G_K$, $G_{K_n}$ vs matrix $G_V$ vs $\mathbf G_w$ vs set $\mathcal G$ · $g$: $g\in\mathbb R^n$ (bias functional), $g\sim N(0,1)$, $g(t)$, $g_r$, $g_0$ · $\Gamma$: gamma function vs $\Gamma=\lambda\lVert u\rVert_1$ (proof of Lemma 13) · $\Lambda$: conditions $(\Lambda0)$, $(\Lambda1)$ vs $\Lambda(s)$ (proof of Lemma 5) · $q$: $\kappa'/\kappa$ vs index of singular values vs $q_j$ · $p$: polynomial, index of $b_p$, exponent in $n^p\eta_n$ · $E$: matrix in the proof of Lemma 3 vs $\mathbb E$, $\mathcal E$ · $I$: identity vs integrals $I_1,I_2$ · $H$: function (Lemma 1(c)) vs matrix (before Lemma 6) · $Z_0$ (proof of Lemma 8) vs $Z_i$ · $z$: real argument in Lemma 8 vs latent $z_i$ · $\varepsilon=2e_o$ (proof of Lemma 9) vs $\varepsilon_n$ · $d$: $d_n$, $d_j$, $d_p$, $d$ (Lemma 19) · $\sigma=\sigma_{0j}$ (alias in the proof of Theorem 2) vs the model's $\sigma$ · $F$: $F_i$, $F_{y_i}$, local $F$, Frobenius subscript · $c$: coordinates $c$, $c^*$ vs constants $c_0,c_1,c_\infty,c_F,c_K,c_l$ vs complement superscript · index $j$: differences, levels, and the shell index in $a_j=2^jM_1$.

**Tier 3: Appendix A against Sections 2–3 and Appendices B–C (different sections, no shared proof).**
$\delta$: $\theta-\theta^*$ vs P-MALA step size · $u$: $D\theta$ vs $u_i\sim N(0,1)$ (me l.40), upper bounds $u_j$, design points $u_i=i/n$, directions $u$ · $r$: $k+1$ vs pseudo-responses $r_i$ · $T$, $T_n$ vs proximal map $T$ · $U$ (proof of Theorem 2) vs potential $U$ · $L$ (Assumptions) vs Cholesky factor $L$ · $Z_i$ vs $Z=(z_1,\dots,z_J)$ · $\alpha_n$ vs acceptance ratio $\alpha$ · $\gamma$, $\gamma_n$, $\gamma_q$ vs proximal parameter $\gamma$ · $\varrho$: radius vs ADMM penalty · $\varphi$: small-ball exponent vs $\lambda/\lambda'$ (Appendix C) vs normal density (Appendix B) · $\eta_n$ vs $\eta=\log\lambda'$ · $\beta_J$ vs $\beta$ · $\mu_q$ vs $\mu$, $\mu_l$, $\mu_c$ · $\nu_\lambda$ vs dual variable $\nu$ · $\lambda_0$ (Theorem 1) vs $\lambda^{(0)}$ · $P_J$ vs $P_q$ · $\lambda'$: rescaled penalty (A.3) vs new value (Section 2.7) · $A$, $A_0$, $N$ in Appendix C.

**Same object, two notations** (declared in A.1 unless noted): $y=\boldsymbol y$ · $\mathbb E=\mathbb E_{\theta^*}$ · $\mathrm{TV}^{(r)}=\mathrm{TV}$ · $\mathbf 1=\mathbb 1$ · $F_i(t)=F_{y_i}(\theta^*_i+t)$ · $N$ (Appendix A) $=Q$ (Section 2.7), not declared · $M_l,C_l,c_l$ (proof) $=M_j,C_j,c_j$ (Section 3.4), declared at new l.832.

**Outside the proofs, not edited:** Appendix B uses $z_\tau$ and $\varphi$ (normal quantile and density) without defining them (l.61, l.83); Appendix C uses $W_j$ (l.75) without stating that it is $W$ at level $j$.

---

## 3. Every edit

All in `paper/sections/appendix_theory.tex`; line numbers are those of the working tree. `paper/main.pdf` was rebuilt. No other file was touched.

| # | Line | Edit |
|---|---|---|
| 1 | 25 | Roadmap: added "Appendix A.1 collects the notation that the proofs share." |
| 2 | 27–104 | New `\subsection{Notation and conventions}\label{pf:sec:notation}` with ten paragraphs: orders and rate; data, probability, integration; vectors, matrices, order symbols; the truth and the losses; coordinates and the prior of the trend; posteriors; splines, prior mass, bias; localization; several quantile levels; constants, thresholds, events. The former opening paragraph (old l.27–32, with equation (33) = `pf:eq:post`) is inside it, word for word (l.32, l.41, l.51–56) |
| 3 | 108 | Outline: "Write $\delta=\dots$" → "Recall that $\delta=\dots$" |
| 4 | 120 | Outline, step 2: "a smoothed truth," → "a smoothed truth with differences $u^\circ$," |
| 5 | 136 | Old l.64 and l.68 (definitions of $b_p$, $S$, $\mathcal P$, $N$, $P$, $P^\perp$, $Q_\lambda$, $V_r$) moved to l.48; replaced by one "Recall from Appendix A.1 …" sentence. Pascal's rule `pf:eq:pascal` stays here |
| 6 | 146 | Lemma 1(b): "Let $\nu_\lambda$ be the image of …" → "Recall that $\nu_\lambda$ is the image of …" |
| 7 | 154 | Lemma 1(c): "Let $u^*=\dots$" → "Recall that $u^*=\dots$" |
| 8 | 176 | "Let $F_i(t)=\dots$. Put $C_1=\dots$" → "Recall that $F_i(t)=\dots$, and that $C_1=\dots$" |
| 9 | 192 | Proof of Lemma 2(b): "By B," → "By Assumption B," |
| 10 | 193 | Proof of Lemma 2(d): "Under A and B," → "Under Assumptions A and B," |
| 11 | 202 | "let $j_n>0$ be the absolute value …" → "recall that $j_n>0$ is the absolute value …" |
| 12 | 216 | "For an integer $1\le J\le m$ let $h=\dots$" → "Recall that, for an integer $1\le J\le m$, $h=\dots$" |
| 13 | 238 | "Let $A=\dots$" → "Recall that $A=\dots$" |
| 14 | 275 | "For integers $w\ge r$ let" → "Recall that, for integers $w\ge r$," |
| 15 | 289–293 | "For a penalty $\lambda>0$ let … , the *bias functional* at $\lambda$." → "Recall that, for a penalty $\lambda>0$, … is the bias functional at $\lambda$." (the emphasis is now at the definition, l.75) |
| 16 | 337–341 | "For a comparison penalty $\lambda^*>0$ let … We call $e_o^2$ …" → "Recall that, for a comparison penalty $\lambda^*>0$, … and that $e_o^2$ is …"; "defined before Lemma 4" → "from Appendix A.1" |
| 17 | 385 | "For $\rho,T>0$ let $K(\rho,T)=\dots$, a compact convex symmetric set." → "Recall that, for $\rho,T>0$, $K(\rho,T)=\dots$; it is a compact convex symmetric set." |
| 18 | 423 | "Let" → "Recall that" (display of $\rho_n$, $T_n$, $K_n$, $\alpha_n$, and $s_0$) |
| 19 | 484 | "For $1\le J\le m$ let $t=\dots$" → "Recall that, for $1\le J\le m$, $t=\dots$" |
| 20 | 645 | A.12 opening: "For each level $j$, … We write $\Theta$ … ; the prior …" → "Recall from Appendix A.1 that, for each level $j$, …; that $\Theta$ …; and that the prior …" |
| 21 | 649 | "For Borel $A\subset\mathbb R^n$ let" → "Recall that, for Borel $A\subset\mathbb R^n$," |
| 22 | 653 | "Let $\Pi^\otimes=\dots$ be the product …, a probability measure" → "Recall that $\Pi^\otimes=\dots$ is the product …; it is a probability measure" |
| 23 | 765 | Before Lemma 20: "are defined before Lemma 13" → "are those of Appendix A.1" |
| 24 | 807 | Proof of Theorem 2: "Let $\underline\kappa=\dots$" → "As in Section 3.4, let $\underline\kappa=\dots$" |

**Edits that touch a statement or a proof, wording only.** 6 and 7 (statement of Lemma 1: "Let" → "Recall that"), 9 and 10 (proof of Lemma 2: an abbreviation written out), 24 (proof of Theorem 2: three words added). No formula, bound, constant, hypothesis or proof step changed in any of them; `git diff --word-diff` shows only the words listed.

**Two facts stated in A.1 that were implicit before** (l.45): $F_i(t)=F_{y_i}(\theta^*_i+t)$, and the form of Assumptions A and B in terms of $F_i$. Both are identities that the proof of Lemma 2(d) already used; no hypothesis is added.

---

## 4. Checks

- **Build:** `latexmk` in `paper/` (MiKTeX): 72 pages, 0 errors, 0 undefined references, 0 undefined citations, 0 overfull boxes, 0 BibTeX warnings. The only warning is the old Section 2 float specifier.
- **Labels:** all 173 labels of the baseline `main.aux` still exist. Every equation, lemma, proposition, theorem, table, figure and section number is unchanged, with one exception: the eight labelled subsections of Appendix A moved up by one (`pf:sec:outline` A.1 → A.2, `pf:sec:reduction` A.2 → A.3, `pf:sec:coord` A.3 → A.4, `pf:sec:mix` A.4 → A.5, `pf:sec:shells` A.9 → A.10, `pf:sec:main` A.10 → A.11, `pf:sec:joint` A.11 → A.12, `pf:sec:prior` A.12 → A.13). One label is new (`pf:sec:notation`, A.1). No label was moved to another object.
- **Hard-coded numbers:** none in the rendered text of any `.tex` file (grep for `A.<n>`, `Lemma <n>`); every cross-reference is a `\ref`, so the shift resolves by itself. Repo documents that cite "A.11" for the joint proof now mean A.12.
- **No bulk script** was run on the paper; every change was a single targeted edit, checked with `git diff --word-diff`.
- **No compute** (no R, no Python). **No commit, no push.**

## 5. Points for the Writing head

1. **Numbering.** A.1 is a numbered subsection, so the old A.1–A.12 are now A.2–A.13. If the old numbers must stay, `\subsection*` restores them, but the five `\ref{pf:sec:notation}` pointers (l.25, 136, 341, 645, 765) would then need rewording.
2. **Length.** The paper grows from 69 to 72 pages; A.1 is three pages (pp. 30–32).
3. **Reminders kept with their formulas.** At each old site the formula stays and the verb changed to "Recall that". If shorter is preferred, the reminders at l.216, 238, 275, 289, 337, 385, 423 and 484 can be cut to a pointer.
4. **Lemma 1 and two proofs were touched in wording** (edits 6, 7, 9, 10, 24). Revert them if statements and proofs must stay byte-identical; the cost is that $\nu_\lambda$, $u^*$, $c^*$ are then defined twice and "By B" stays undefined.
5. **Concurrent work.** `writing/W19b_Lambda_Methodology/` and `writing/W20_Polish/` appeared while this audit ran. This audit changed only `appendix_theory.tex` and rebuilt `main.pdf`; if another task edits the paper, rebuild after merging. The line numbers quoted for `theory.tex` and `methodology.tex` are those of `2af5bc8`.
