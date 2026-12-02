# T-11 Round R1 Review — Reviewer 2 (Neon)

- **Document reviewed:** Frozen copy `theory/T11_Random_Lambda/rounds/R1/base/WRITEUP_82b7bb0.tex` (with cross-checks against `THEOREM_SHEET_v2.tex`, `rounds/R0/audit_astra.md`, `rounds/R0/head_rulings.md`, and `paper/sections/appendix_theory.tex`).
- **Scope:** Core subset (`thm:AL`, `cor:A2L`, `thm:A`, `cor:A1`, `cor:A2`, `cor:A1L`, `thm:V1`, `prop:B`, `prop:B1`, `prop:C`, `prop:D`, `prop:fg`, `prop:tlg`, all supporting lemmas in §9, Summary §1, and claim-table rows).
- **R0 non-duplication:** All 18 findings in `rounds/R0/audit_astra.md` (accepted in `rounds/R0/head_rulings.md`) are excluded below unless a fix as described in `THEOREM_SHEET_v2.tex` is insufficient.
- **Padilla Lemmas 19 & 24 check:** Confirmed zero reliance on Madrid Padilla & Chatterjee (2022) Lemma 19 or Lemma 24 anywhere in the proofs in scope.

---

## Independent Step-by-Step Scrutiny of `thm:AL`, `cor:A2L`, and Supporting Lemmas

Because `thm:AL` and `cor:A2L` are the headline results and share a model-family lineage with the R0 audit, every supporting lemma and proof step was re-derived from first principles against `paper/sections/appendix_theory.tex` facts `(F1)`–`(F8)`.

### 1. Supporting lemmas for `thm:AL`

- **`lem:bias` (§9.1, lines 1000–1010):** Pass. Part (a) uses $\theta - S u^* \in \ker D$; part (b) sets $w = \lceil \lambda^{1/r} \rceil \in [r, m]$ for $r^r \le \lambda \le (n/2)^r$ and applies `(F6)` (`pf:lem:smooth`) to obtain $C_{bv} = C_s^2(2^{2r-1}+1)$; parts (c)–(d) are immediate.
- **`lem:jc` (§9.1, lines 1012–1027) and `lem:den` (§9.2, lines 1051–1072):** Pass. Under $n e_o^2 \ge 1$ ($x = 4 n e_o^2 \ge 4$) and $\lambda \in W' = [\lambda^*/q, \lambda^*] \cap [\ell_n, \infty)$, $\lambda \varepsilon \ge \kappa n^{r-1}$ verifies $\delta_A \le n^{r-2} \le \lambda\varepsilon/4$ (`pf:lem:qshift`, using $r \ge 2$) and $K \le (8/(\kappa n)) C_{sb}\{1 + (8\sqrt n/\kappa)^{2/(2r-1)}\} \le 1$ for $n \ge n_D(\kappa, r)$, giving $c_K \le 1.5/(1-e^{-2}) < 2$. With $\lambda^* \ge (2/\varepsilon)^{2r}$, $(2/(\lambda\varepsilon))^{2/(2r-1)} \le q^{2/(2r-1)} \varepsilon^2/4 \le q x / n$, so $-\log Q_\lambda(u^\circ + B_{\varepsilon/2}) \le C_{pr} x$ uniformly on $W'$. `lem:jc`'s variance bound $\mathrm{Var}(\bar\ell_i) \le \int \mathrm{Var}(\ell_i(\delta_i)) d\bar\nu \le \int \delta_i^2 d\bar\nu$ holds by Jensen/Cauchy–Schwarz and independence of $Z_i$.
- **`lem:cden` (§9.6, lines 1830–1838):** Pass. Because $\bar\nu$ does not depend on $t$ or the data, Jensen gives $Z_t(\R^n) \ge G_n(W') v_0 e^{-t\bar L}$ for all $t > 0$ via the single variable $\bar L$. On $\Omega_Z = \{\bar L \le (\frac54 C_1 + 1)x\}$ (where the RHS is positive), $t\bar L \le (\frac54 C_1 + 1)x/s_-$ holds simultaneously for all $t \in (0, 1/s_-]$ regardless of the sign of $\bar L$, with $\pr(\Omega_Z^c) \le 5/(4x)$.
- **`lem:stencil` (§9.6, lines 1794–1804):** Pass. By Assumption B and $t_0 = \min\{L/2, a_\tau/(4\fu)\}$, $\pr(y_i < \thetas_i - t_0) \ge F_i(\thetas_i - 2t_0) \ge \tau - 2\fu t_0 \ge a_\tau/2$ and $\pr(y_i > \thetas_i + t_0) \ge 1 - \tau - \fu t_0 \ge a_\tau/2$. The $P = \lfloor n/(r+1) \rfloor \ge n/(2(r+1))$ disjoint stencils give $\pr(|(Dy)_{j_p}| > t_0/2 \mid W_p) \ge a_\tau/2$ independently, so Hoeffding yields $\pr(N \le P a_\tau/4) \le e^{-P a_\tau^2/8} \le e^{-a_\tau^2 n/(16(r+1))}$. The dichotomy $Q_y(\theta) \ge c_S n$ or $\|D\theta\|_1 \ge c_S n$ holds with $c_S = \min\{1, a_\tau c_0 2^{-(r+1)}\} = \min\{1, a_\tau^2 t_0 2^{-(r+5)}/(r+1)\}$, matching the formula in `thm:AL` (line 301).
- **`lem:scaleloc` (§9.6, lines 1806–1828):** Pass. On $\{Q_* \le Hn\} \cap \Omega_S$: (i) integrating over $\sigma \in [1,2]$, $\lambda \in W'$, $\theta \in \mathcal G$ gives $\mathcal E((0,\infty)) \ge \pi([1,2]) e^{-(H+3)n}$ via $2^{-n} > e^{-n}$ and $1$-Lipschitzness of $\rho_\tau$; (ii) `(E3)` gives $\int e^{-Q_y/\sigma} dc \le r! V_r (\sigma/a_\tau)^r$, bounding $\mathcal E((s_+, \infty))$ by $r! V_r a_\tau^{-r} s_+^{r-n}$ and yielding $e^{-3n}$ after division; (iii) on $\{Q_y \ge c_S n\}$ and $\sigma < s_- \le 1/32 < c_S/2$, $\sigma^r \cdot \sigma^{-n} e^{-c_S n/(2\sigma)} \le s_-^{-n} e^{-c_S n/(2s_-)}$ by monotonicity, and $-\log s_- - c_S/(2s_-) + H + 3 = \log(4v) - v - 5 < -2$ for $v = H + 8 + |\log c_S| \ge 8$; (iv) on $\{\|u\|_1 \ge c_S n\}$, $Q_\lambda(\|u\|_1 \ge c_S n) \le 2^m e^{-c_S n \ell_n/2}$ uniformly in $\lambda \ge \ell_n$, and the IG moment $\int \pi(d\sigma) \sigma^{r-n} = b_\sigma^{-(n-r)} \Gamma(a_\sigma + n - r)/\Gamma(a_\sigma) \le e^{C n \log n}$ is dominated by $n \ell_n = \kappa n^{r+1/2}$. The threshold $n_0$ depends only on the listed parameters.
- **`lem:local` (§9.2, lines 1078–1092):** Pass. Verified against `appendix_theory.tex` `pf:prop:local`: $K_n$, $\Omega_G$, and the ray split $A_1, A_2$ are $\lambda$-free; on $A_1$, $Q_\lambda$ is a probability measure; on $A_2$, $\Gamma = \lambda \|u\|_1 \sim \Gam(m,1)$ is $\lambda$-free and $t(\delta) \le \Gamma/(4n) + \frac12$ for all $\lambda \ge \ell_n$ once $n \ge (\kappa \Vb/2)^2$.
- **`lem:shell` (§9.2, lines 1096–1110) and `lem:under` (§9.2, lines 1153–1183):** Pass (modulo R0 Finding 12 on the stand-alone $n_L$ threshold in `lem:under`(ii)). Verified all constants $C_t, M_2, C_3, b_*$; verified $2^{r/2} e^{-r} \le 2 e^{-2} < \frac12$ for $r \ge 2$; verified the tail-integration identity in lines 1179–1181 using $c = C_3 + 1 = b_*/2 \le b/2$.
- **`lem:num` (§9.6, lines 1763–1792):** Pass with a minor proof-wording defect (**Claim 3** below, distinct from R0 Finding 12). Crucially, every bound in `lem:num` holds uniformly in $m_0$ (which grows with $B_n$ in `thm:AL`) provided $m_0$ meets its lower bound and $m_0 x \le C_x n^{1/(2r)} \log n$.

### 2. Proof of `thm:AL` (§9.6, lines 1840–1890)

- **Step 1 (convexity reduction, lines 1851–1855):** Pass. $\Pi(E \mid y) \le \frac{\int_I w(d\sigma) Z_{1/\sigma}(E)}{\int_I w(d\sigma) Z_{1/\sigma}(\R^n)} + \Pi(\sigma \notin I \mid y)$ is exact. For each $\theta$, $t \mapsto e^{-t \Lh(\theta - \thetas)}$ is convex, and $Z_t(E) \le Z_t(\R^n) < \infty$ by `(E3)`, so $t \mapsto Z_t(E)$ is finite and convex on $(0,\infty)$ and attains its supremum over $[1/s_+, 1/s_-]$ at an endpoint: $\sup_{\sigma \in I} Z_{1/\sigma}(E) \le Z_{1/s_-}(E) + Z_{1/s_+}(E)$. Because $s_-, s_+$ are deterministic, taking expectations introduces no illegal exchange of $\sup$ and $\E$.
- **Step 2 (denominator, line 1857):** Pass. By `lem:cden`, (L2), and (L3), $G_n(W') = G_n([\lambda^*/q, \lambda^*]) \ge e^{-B n e_o^2} = e^{-(B/4)x}$, so $\inf_{\sigma \in I} Z_{1/\sigma}(\R^n) \ge \mathrm{den}_0 = V_r (\sqrt x/2)^r e^{-(D_0 + B/4)x}$ on $\Omega_Z$.
- **Step 3 (scale localization, lines 1859–1862):** Pass (with R0 Finding 12's factor-of-4 correction). On $\mathcal G$, $\|\theta - \thetas\|_1 \le \sqrt{5nx/4} \le n$ and $G_n(W') \inf_{W'} \nu_\lambda(\mathcal G) \ge V_r e^{-(C_{pr}+B/4)x} \ge e^{-n}$ for $n \ge n_0(r, q, C_x)$, because $x \ge 4$ and $(1+B)x \le 4 C_x n^{1/(2r)} \log n$.
- **Step 4 (two endpoint numerators, lines 1864–1884):** Pass.
  - Rescaling $\theta = s\theta'$ gives Jacobian $s^n \cdot s^{-m} = s^r$, rescaled margins $(L/s, s\fl, s\fu)$, rescaled floor $s\kappa$, and $K(\lambda') = s^{-1/r} K(\lambda)$.
  - With $x_s = \max(1, s^{-2}) x \ge x \ge 4$ and $m_0 = M_s(1+B)$, $u^\circ/s$ satisfies \eqref{eq:Hx} at $x_s$, and $m_0 x_s \le C'_x n^{1/(2r)} \log n$ with $C'_x$ independent of $B, b$.
  - Event inclusion: $H(sz) \le \max(s, s^2) H(z)$ and $\max(s^2, 1/s) / \max(s, s^2) = \max(1, s^{-2})$ for both $s < 1$ and $s \ge 1$, giving $E/s \subset \{\Delta_n^2(\delta') > m_0 x_s / n\}$.
  - Outside $K_n$: $(s\fl/8) n \rho_n^2 \gg (D_0 + B/4) x$ since $\frac{1}{2r} < \frac{2}{2r+1}$.
  - Shells ($K(\lambda') \le A_s x_s$): fourth term of $M_s$ gives $(s\fl/16) m_0 \ge (D_0 + 2 + r)(1+B) \ge D_0 + B/4 + 2$ and $\ge r$; splitting $e^{-(s\fl/16) m_0 x_s} = e^{-(s\fl/32) m_0 x_s} \cdot e^{-(s\fl/32) m_0 x_s}$ yields $\sup_{m_0 > 0} m_0^{r/2} e^{-(s\fl/32) m_0} = (16r/(e s \fl))^{r/2}$ independent of $B$ (and valid even when $m_0 < 1$ at $s_+$), times $e^{-rx/2} \le C/x$.
  - Under-smoothing ($K(\lambda') > A_s x_s$): if $K(\ell_n) \le Ax$, then $K(s\ell_n) \le s^{-1/r} Ax \le A_s x_s$, so $\Lambda_u^{(s)} = \emptyset$. Otherwise `(L4a')` applies at $z = s^{1/r} z' \ge Ax$ for all $z' \ge A_s x_s$; both endpoints satisfy $b s^{1/r} \ge b s_-^{1/r} \ge b_*(k, s_-\fl) \ge b_*(k, s\fl)$ (using $s_+ > 1 > s_-$ and monotonicity of $b_*$); and $b s^{1/r} A_s x_s / 2 \ge bAx/2 \ge (D_0 + B/4 + 2)x$.
- **Step 5 (assembly, lines 1885–1890):** Pass (with R0 Finding 12's factor-of-4 correction in line 1889). Every constant dependency claimed in lines 299–304 holds.

### 3. Proof of `cor:A2L` (§9.6, lines 1903–1914)

- **Support and truncation:** In both cases (i) and (ii), $\beta_n \ge 1$ (in (i), $s_- \le 1/32 < 1$ and $b_* > 4$, so $\beta > 8 > 1$), hence $\E Y = v/\beta_n \le v$ and $\pr(Y \le K(\ell_n)) \ge \frac12$ for large $n$.
- **Tail:** $\E e^{(\beta_n/2)Y} = 2^v$ gives $G_n(K > z) \le 2^{v+1} e^{-(\beta_n/2)z}$ for all $z > 0$ ($b = \beta_n/2$, $C_G = 2^{v+1}$).
- **Window:** In all three rows, $\lambda^*/2 \ge \ell_n$ (for large $n$ in (a); for all $n$ in (b), (c)), so $[u, 2^{1/r} u] \subset (0, K(\ell_n)]$ with $u = K(\lambda^*) \le n e_o^2 = x/4$ and $u \ge 1$ for large $n$. Integrating the $\Gam(v, \beta_n)$ density over $[u, 2^{1/r}u]$ and dividing by $\pr(Y \le K(\ell_n)) \le 1$ gives $G_n([\lambda^*/2, \lambda^*]) \ge c_{v,r} (\beta_n u)^v e^{-2^{1/r} \beta_n u} \ge e^{-C_{v,r} \beta_n x/4}$ with $C_{v,r} = 2 + |\log c_{v,r}|$ (using $\beta_n u \ge 1$ and $2^{1/r} \le 2$), giving $B = C_{v,r} \beta_n$.
- **`(L4a')` and size conditions:** $A = C_{v,r} + 4(D_0 + 2)$ gives $bA/2 = (\beta_n/4) C_{v,r} + \beta_n(D_0 + 2) \ge B/4 + D_0 + 2$ for all $\beta_n \ge 1$; $\beta_n/2 \ge s_-^{-1/r} b_*(k, s_-\fl)$ holds by assumption in (i) and eventually in (ii); and $(1 + B) n e_o^2 \le C_x' n^{1/(2r)} \log n$ holds in all three rows because $\beta_n \le \log n$. All constants in row (b) are uniform in $\Vs \in [(\log n)^{2r} n^{-1/2}, 1/(4\kappa)]$, and in row (c) uniform in $z_n \in [(\log n)^2, (2\kappa)^{-1/r} n^{1/(2r)}]$.
- **Asymptotic remark (not a defect):** While mathematically sound, the onset $n_0$ of case (ii) is astronomically large for slowly growing $\beta_n$ (e.g., $\beta_n = \log\log n$), because $s_-$ is small and $2 s_-^{-1/r} b_*(k, s_-\fl)$ is already $\gtrsim 10^{10}$ under standard Gaussian median noise at $k=2$.

### 4. Verification of remaining core items and R0 fixes

- **`thm:A` (§3.2, §9.2), `cor:A1` (§3.2, §9.2):** Pass (modulo R0 Finding 9 on `lem:lr`(a) and Finding 12 on `lem:under`). Verified `cor:A1`'s point-mass constant $M_0$ is indeed free of $c$ and $\Vs$.
- **`cor:A2` (§3.2, §9.2):** **Defect found (Claim 1 below)** — the stated polynomial density lower bound is mutually inconsistent with `(L4a)` on the non-vacuous triggered regime; this defect also persists in `THEOREM_SHEET_v2.tex`.
- **`cor:A1L` (§3.2, §9.6):** Pass under `(M)`; **minor omission (Claim 4 below)** in the without-`(M)` clause regarding $H$-dependence of $n_0$ (and $C$ as proved), also persisting in `THEOREM_SHEET_v2.tex`.
- **`thm:V1` (§3.6, §9.3) and `lem:trans`, `lem:mass`, `lem:evid`, `lem:contrast`:** Pass (modulo R0 Finding 10 already accepted). Verified all three rows of \eqref{eq:approx}, blockwise polynomial projection bounds, Doob maximal inequality in \eqref{eq:priorblock}, scale contrast concentration, and prior-predictive Tonelli identity \eqref{eq:predictive}.
- **`prop:B` (§3.4, §9.2) and `lem:rsb`:** Pass.
- **`prop:B1` (§3.3, §9.7):** Pass. Verified uniformity over all data-free $G_n$ on $[\ell_n, \infty)$, IG moment bound, free-intercept Lipschitz density bound, and bounded truncation.
- **`prop:C` and `prop:D` (§3.4, §9.4) and `lem:crit`:** Pass (modulo R0 Findings 5 & 6 already accepted). Verified adjacency of high/low blocks in `prop:C`(b) via triangle inequality on $\|D^{(1)}\tilde\theta\|_1 \le 2T N_b$, uniform probability bounds in `prop:C`(c), check-loss ball volume $(\gamma_1 n)^n/(n! t^n)$ in `lem:crit`, and all numerical bounds in `prop:D`(a)–(c).
- **`prop:fg` (§5, §9.3):** Pass. Verified all conditions to invoke `thm:V1` Steps 1–7 at $h = (n/b_0)^{1/(r+1)}$ and the two-sided lower bound via `lem:contrast`.
- **`prop:tlg` (§3.6, §9.3):** Pass (modulo R0 Finding 13 already accepted).
- **R0 fixes check:** Spot-checked R0 Findings 2, 4, 5, 6, 7, 9, 10, 11, 12, 13 as reflected in `THEOREM_SHEET_v2.tex`; all are mathematically valid, except that `THEOREM_SHEET_v2.tex` retains Claims 1 and 4 below.

---

## Numbered Claims (New Findings Only)

### Claim 1
- **Location:** `WRITEUP_82b7bb0.tex` §3.2 `cor:A2` (lines 342–358), §1 Claim Table row `cor:A2` (line 118), and §9.2 proof (lines 1237–1245); also persists in `THEOREM_SHEET_v2.tex` §3 `cor:A2` (lines 94–95).
- **Claim:** As stated, `cor:A2` assumes *both* a polynomial density lower bound $g_n(\lambda) \ge c_G n^{-\gamma}/\lambda$ on $[\ell_n, n^r]$ (fixed $c_G, \gamma > 0$) *and* `(L4)` when triggered, and carries the label "`\PROVED` under (L4a), `\COND` under (L4b)" (and in `THEOREM_SHEET_v2.tex`, "`PROVED` under L4a or a vacuous trigger; `CONDITIONAL` under L4b"). However, no prior satisfying that density lower bound can satisfy `(L4a)` in row (a) or throughout the non-vacuous triggered regime of rows (b) and (c). Hence the "`\PROVED` under `(L4a)`" branch of `cor:A2` is vacuously empty under its own stated hypotheses, while the only prior that actually uses `(L4a)` (P4) violates the density lower bound and is treated only in a separate paragraph after the corollary.
- **Evidence:** Let $G_n$ have density $g_n(\lambda) \ge c_G n^{-\gamma}/\lambda$ on $[\ell_n, n^r]$. In all three rows of `cor:A2`, $x = 4 n e_o^2 \ge 4(\log n)^2$ and $A \ge 2$, so $\lambda_A := (n/(Ax))^r < n^r$. Whenever $K(\ell_n) > Ax$, we have $\lambda_A \in (\ell_n, n^r)$ and
  \[
  G_n\bigl(K(\lambda) > Ax\bigr) = G_n\bigl([\ell_n, \lambda_A)\bigr) \ge \int_{\ell_n}^{\lambda_A} \frac{c_G n^{-\gamma}}{\lambda}\,d\lambda = c_G r\, n^{-\gamma} \log\frac{K(\ell_n)}{Ax}.
  \]
  Meanwhile `(L4a)` requires $G_n(K(\lambda) > t) \le C_G e^{-bt}$ for all $t \ge Ax$ (with fixed $b \ge b_*(k, \fl) > 0$).
  - In **row (a)**, $x \le 8 B_S^{2/(2r+1)} n^{1/(2r+1)}$ whereas $K(\ell_n) = \kappa^{-1/r} n^{1/(2r)} \gg x$. Thus $t = K(\ell_n)/2 \ge Ax$ for all large $n$, giving
    \[
    G_n\bigl(K(\lambda) > K(\ell_n)/2\bigr) \ge c_G r (\log 2)\, n^{-\gamma} \;\gg\; C_G \exp\!\left(-\frac{b}{2\kappa^{1/r}} n^{1/(2r)}\right),
    \]
    so `(L4a)` fails for every large $n$ (the exact same mechanism used in `prop:tlg`(c), line 1573, to rule out `(L4a)` for P3).
  - In **rows (b) and (c)**, $x \ge 4(\log n)^2$, so $C_G e^{-bAx} \le C_G e^{-4bA(\log n)^2}$ decays faster than every inverse power of $n$. Whenever $K(\ell_n)/(Ax) \ge 1 + n^{-\gamma-1}$ (in particular whenever $\Vs = o(1)$ in row (b) or $x_n = o(n^{1/(2r)})$ in row (c)), $G_n(K > Ax) \gtrsim n^{-2\gamma-1} \gg C_G e^{-bAx}$, contradicting `(L4a)` for all large $n$.
  - Conversely, prior P4 has $\lambda$-density $\propto \lambda^{-v/r-1} \exp(-b_K n \lambda^{-1/r})$ on $[\ell_n, \infty)$, which at $\lambda = \ell_n$ decays as $\exp(-b_K \kappa^{-1/r} n^{1/(2r)})$ and therefore violates $g_n(\lambda) \ge c_G n^{-\gamma}/\lambda$; the proof in line 1245 accordingly bypasses `cor:A2`'s density hypothesis and checks L2 directly.
- **Severity:** **major**
- **Suggested fix:** Split `cor:A2` explicitly into two disjoint prior hypotheses with honest labels: (i) under the polynomial density lower bound $g_n(\lambda) \ge c_G n^{-\gamma}/\lambda$ on $[\ell_n, n^r]$ (covering P2 and P3), require `(L4b)` (or vacuous trigger) and label `\COND` on $\sigma_0 \fl > \tau(1-\tau)$; (ii) under prior P4 ($K(\lambda) \sim \Gam(v, b_n)$ conditioned on $K \le K(\ell_n)$, fixed $b_n = b \ge 2 b_*(k, \fl)$ with $F_n = 1$, or growing $1 \le b_n \le \log n$ with $F_n = b_n$ via `rem:relaxed`), state the three rows directly as `\PROVED` via `(L4a)`. Apply the same split to `THEOREM_SHEET_v2.tex` lines 94–95.

---

### Claim 2
- **Location:** `WRITEUP_82b7bb0.tex` §1 Summary, "The main result" bullet 1 (line 86), and §1 Claim Table row `cor:A2` (line 118).
- **Claim:** The headline summary (line 86) claims that under P4 with $\beta_n \to \infty$, the posterior attains "$\Vs{}^{1/r} n^{-1+1/(2r)}$ without knowledge of $\Vs$" while stating that "Nothing in the prior depends on $\Vs$, on the margin constants or on the noise scale. The prior uses $k$, through the exponent of the floor, and constants $(\kappa, v)$ that may be chosen freely." This omits the oracle-type side condition $\Vs \le 1/(4\kappa)$ (equivalently $\kappa \le 1/(4\Vs)$) required by row (b) of `cor:A2L` (and `cor:A2`).
- **Evidence:** Row (b) of `cor:A2L` (line 384) and `cor:A2` (line 350) requires $(\log n)^{2r} n^{-1/2} \le \Vs \le 1/(4\kappa)$. If $\kappa$ is chosen freely without knowing $\Vs$ and $\kappa \Vs > 1/4$ (for example $\kappa = 1$ on the paper's VS signal with $\Vs \approx 7283$), row (b) does not apply; by `rem:kappaV` (lines 409–416), the squared radius picks up the factor $1 + C_{bv}(4\kappa \Vs)^{2-1/r}$, giving $\beta_n \kappa^{2-1/r} (\Vs)^2 n^{-1+1/(2r)}$—reverting to the $(\Vs)^2$ scaling of the deterministic rule $\lambda = \kappa n^{r-1/2}$ rather than $\Vs{}^{1/r} n^{-1+1/(2r)}$. Sections 3.2 (line 405) and 8.3 (line 992) explicitly acknowledge that $\kappa \Vs \le 1/4$ is an oracle-type side condition, contradicting the unqualified promise in §1 line 86 (and Claim Table line 118).
- **Severity:** **major**
- **Suggested fix:** In §1 line 86 (and Claim Table line 118), state explicitly that the $\beta_n \Vs{}^{1/r} n^{-1+1/(2r)}$ bound holds for $\Vs \le 1/(4\kappa)$ (without knowing $\Vs$ within that regime), while for $\kappa \Vs > 1/4$ the floor binds and the bound carries the additional factor $1 + C_{bv}(4\kappa \Vs)^{2-1/r}$ (`rem:kappaV`).

---

### Claim 3
- **Location:** `WRITEUP_82b7bb0.tex` §9.6, proof of `lem:num`, paragraph "The size restriction" (line 1789).
- **Claim:** Line 1789 justifies $x \log(2n)/m \le 1/2$ and $\pr(\Omega_G^c), \pr(\Omega_o^c), \pr(\Omega_u^c) \le C/x$ by writing "each at most a multiple of $1/x$ when $x \le C_x n^{1/(2r)} \log n$". However, `lem:num` assumes $m_0 x \le C_x n^{1/(2r)} \log n$ (line 1770), which does *not* imply $x \le C_x n^{1/(2r)} \log n$ when $m_0 < 1$—a case that genuinely occurs at the upper endpoint $s_+ = e^{H+6}$ of `thm:AL`.
- **Evidence:** In `lem:num` (line 1770), $m_0$ is bounded below only by $\max\{256(r+1)/\fl^2, 512 c_{op}^{1/r}/\fl^2, (C_f A^{2r})^{1/(2r-1)}\}$, which is strictly smaller than $1$ whenever $\fl$ is sufficiently large. In `thm:AL` Step 4 at $s = s_+ = e^{H+6}$, the rescaled margin is $s_+ \fl = e^{H+6} \fl$, so all four terms of $M_{s_+}$ (line 1847) decay exponentially in $H$ (the first three as $e^{-2H}$, the fourth as $D_0/(s_+ \fl) \lesssim H e^{-H}$); for fixed $B$ and large $H$, $m_0 = M_{s_+}(1+B) < 1$, and $m_0 x \le C_x n^{1/(2r)} \log n$ does not yield $x \le C_x n^{1/(2r)} \log n$. The statement of `lem:num` and its use in `thm:AL` still hold, because $m_0 \ge 256(r+1)/\fl^2$ always implies $x \le \frac{C_x \fl^2}{256(r+1)} n^{1/(2r)} \log n$, and $n_N$ is allowed to depend on $(\fl, r, C_x)$ (furthermore, $\fl^2$ cancels in $\frac{64 x}{\fl^2 n \rho_n^2} \le \frac{C_x}{4(r+1)} n^{1/(2r) - 2/(2r+1)}$).
- **Severity:** **minor**
- **Suggested fix:** Replace "$x \le C_x n^{1/(2r)} \log n$" in line 1789 with "$x \le \frac{C_x \fl^2}{256(r+1)} n^{1/(2r)} \log n$ (from $m_0 \ge 256(r+1)/\fl^2$ and $m_0 x \le C_x n^{1/(2r)} \log n$)", noting that all required bounds hold for $n \ge n_N(\kappa, r, L, \fl, \fu, \Vb, A, C_x)$ with $C_N$ still depending only on $r$.

---

### Claim 4
- **Location:** `WRITEUP_82b7bb0.tex` §3.2 `cor:A1L` (line 368) and §9.6 proof (line 1901); also persists in `THEOREM_SHEET_v2.tex` §3 `cor:A1L` (line 98).
- **Claim:** The final sentence of `cor:A1L` says: "Without (M), the same bound holds for every fixed $H > 0$ with $\pr(n^{-1} Q_* > H)$ added on the right and $M$ depending on $H$." As proved, however, not only $M$ but also the onset $n_0$ and the constant $C$ depend on $H$.
- **Evidence:** The proof of `cor:A1L` (line 1901) invokes `thm:AL` directly at the cutoff $H$. In `thm:AL` (line 299), $M$, $C$, and $n_0$ all depend on $H$: $n_0$ depends on $H$ through `lem:scaleloc` ($s_\pm(H)$) and `lem:num` at $s_\pm(H)$, and $C$ depends on $H$ through the shell bound in Step 4 (line 1878, prefactor involving $s_\pm(H)$ and $\sup_{u>0} u^{r/2} e^{-(s_\pm\fl/32)u}$). While $C$ in `cor:A1L` *could* be made free of $H$ by absorbing the exponentially small shell term $O_H(e^{-cx})$ into $n_0(H)$ (using $x \asymp n^{1/(2r)} \to \infty$), line 1901 does not perform that step, and $n_0$ unavoidably depends on $H$ in any case.
- **Severity:** **minor**
- **Suggested fix:** State in `cor:A1L` (line 368 and `THEOREM_SHEET_v2.tex` line 98) that $M$, $C$, and $n_0$ depend on $H$ (or add the one-line absorption of the exponentially small shell term into $n_0(H)$ in line 1901 if a cutoff-free $C$ is desired, while still stating that $M$ and $n_0$ depend on $H$).

---

## Overall Verdict

Both headline results `thm:AL` and `cor:A2L` **hold as displayed** under their stated hypotheses: every supporting lemma (`lem:stencil`, `lem:scaleloc`, `lem:cden`, `lem:num`, `lem:local`, `lem:shell`, `lem:under`, `lem:den`, `lem:jc`, `lem:bias`) and proof step checks out independently, with only a minor proof-wording fix in `lem:num` (Claim 3) beyond R0 Finding 12.
Across the remaining core subset, every other `PROVED`/`FALSE` proof holds, except that `cor:A2` as stated (including in `THEOREM_SHEET_v2.tex`) combines a polynomial density lower bound with `(L4a)`—making its `PROVED` `(L4a)` branch vacuously empty—and §1 overstates row (b)'s oracle-free $\Vs$-adaptation by omitting $\Vs \le 1/(4\kappa)$.
Revise `cor:A2`, the §1 summary of row (b), and the two minor proof/constant qualifications (Claims 1–4; 0 fatal, 2 major, 2 minor); no mathematical flaw blocks the headline learned-scale theory.
