# T21-APPX-1 · Round 1 · Neon council review (EXHAUSTIVE)

Reviewed: `theory/T21_Natural_Prior/appendix_design_checks/rounds/R1/merged.tex` (518 lines) and `unification.md` (113 lines) at commit `3686195`, against `paper/sections/{appendix_assumptions,simulations,theory}.tex`, `PHASE_A_FINAL.tex`, frozen T-11 `WRITEUP.tex` (`cf5d81e`), `hq/T21_menu/FELIPE_IDEAS_2026-12-03.md:70–75`, `hq/OWNER_RULES.md` O16, `SF_SPEC.md`, `sf_run.R`, `dc1.R`, `Individual_Sampler_PMALA_Augmented.R`, `communications/requests/2026-12-03_R01_design_assumption_checks.md`, `divergence_sol.md`, `sweep.md`, and `proposal_astra.tex`. All recomputations were performed by hand; no interpreter was invoked. Blind to Fable and Astra reviews.

---

## Claims

### N1
- **location**: Section 4, label of Lemma D9 (`merged.tex:297`); Section 7, Table 7 (`merged.tex:444`); `unification.md:60` (C15).
- **claim**: Astra's fallback recursion `$m_2=(2Dm_1+Cm_1^2)/h_*$, $m_3=\{3(D+Cm_1)m_2+3Gm_1^2+Em_1^3\}/h_*$` uses four constants $D, C, G, E$ that are never defined anywhere in `merged.tex`, rendering the fallback bound unverifiable from the merged document alone. Worse, $D$ and $E$ collide with Lemma D9's own local symbols $D=\Phi(\xi+\eta)-\Phi(\xi-\eta)$ (line 290) and $E=e^{2\eta\xi_{\max}}$ (line 283) in the same lemma, and $m_2$ (lines 297, 444) collides with the second-moment bound $m_2$ of Lemma D10 / Tables 5–6.
- **evidence**: `merged.tex` defines $h_*=\varphi(|\zt|+2\eta)/\varsigma$ at line 297, but omits Astra's definitions from `proposal_astra.tex:250–254` ($P=\varphi(0)$, $T=|\zt|+2\eta$, $D=2P/\varsigma$, $C=TP/\varsigma^2$, $G=2TP/\varsigma^2$, $E=(1+T^2)P/\varsigma^3$). Evaluating with those omitted definitions at $\tau=0.50$ ($T=2\eta=0.565685$, $P/\varsigma=0.564190$, $h_*=0.480771$, $m_1=2.079994$, $D=1.128379$, $C=0.451352$, $G=0.902703$, $E=1.489461$) gives $m_2=13.8252$ and $m_3=230.583\le230.6$, confirming the arithmetic once the definitions are restored.
- **severity**: major
- **suggested fix**: Define the four partial-derivative bounds explicitly in line 297 using non-colliding symbols (e.g., $\tilde D=2\varphi(0)/\varsigma$, $\tilde C=T\varphi(0)/\varsigma^2$, $\tilde G=2\tilde C$, $\tilde E=(1+T^2)\varphi(0)/\varsigma^3$ with $T=|\zt|+2\eta$, and $\tilde m_1,\tilde m_2,\tilde m_3$ for the derivative bounds in lines 297 and 444).

### N2
- **location**: Section 5.1, Proposition D12 (`prop:sharp`, `merged.tex:379–391`) and Section 5.2 item 3 (`merged.tex:400`).
- **claim**: Proposition D12(a) only proves `(T)(H,t)` for $H=(\bar\mu+\epsilon)/\sigma_0>\bar\mu/\sigma_0$ where $\bar\mu=\sup_n\mu_n$, while part (b) excludes $H<(\liminf_n\mu_n)/\sigma_0$. Neither the statement nor the proof establishes `(T)(H,t)` on the intermediate interval $H\in(h_\tau/\sigma_0,\bar\mu/\sigma_0]$, which is non-empty on the designs. Yet the label (line 391: *"(i) the set of levels for which `(T)` holds with some null sequence is the half-line above $h_\tau/\sigma_0$"*) and Section 5.2 item 3 (line 400: *"By Proposition~\ref{prop:sharp}, some admissible $H$ exists below $b(\kappa)$ if $b(\kappa)>h_\tau/\sigma_0$"*) assert that Proposition D12 proves the full open half-line $(h_\tau/\sigma_0,\infty)$. (The same gap occurs in part (c) for `(M)` on $(h_\tau,\bar\mu]$.)
- **evidence**: For Gaussian noise at $\tau=0.50$, $\mu_n=\varphi(0)(\frac13+\frac{1}{8n}+\frac{1}{24n^2})$ decreases strictly to $h_{0.5}=\varphi(0)/3=0.132981$. At $k=2$ ($n>3$), $\bar\mu=\sup_{n>3}\mu_n=\mu_4=0.146489>0.132981$ (and $\mu_1=0.199471$). For any $H\sigma_0\in(0.132981,0.146489]$—for instance $H\sigma_0=0.14$—part (a) does not apply because $H\sigma_0\le\bar\mu$.
- **severity**: major
- **suggested fix**: Add a two-line extension to Proposition D12(a),(c) and its proof: for any $H>(\limsup_n\mu_n)/\sigma_0$, set $\delta=(H\sigma_0-\limsup_n\mu_n)/2>0$ and pick $N_0$ such that $\mu_n\le\limsup_n\mu_n+\delta$ for all $n\ge N_0$; then `(T)(H,t)` holds with $t_n=v/(\delta^2 n)$ for $n\ge N_0$ and $t_n=1$ for $r<n<N_0$ (admissible under Phase A Definition 3), and `(M)` holds for any $H>\limsup_n\mu_n$ with $C_H=\max\{v/\delta^2,N_0^{1/(2r)}\}$.

### N3
- **location**: Section 1.1, Table 2 (`merged.tex:120–123`); Section 5.2 item 1 (`merged.tex:398`); Section 11, C11 (`merged.tex:507`); `unification.md:56`.
- **claim**: The lower impossibility threshold $h_\tau/\sigma_0$ is rounded *upward* (inward) in all four rows of Table 2 and in line 398, violating the outward-rounding rule of line 140 and making the explicit statement *"no level below $0.887$ is possible [F]"* (line 398) strictly false. In addition, the `0.9997` entry in Table 2 (line 122) exceeds even the nearest 4-decimal rounding. (In the same sentence at line 398, `above 1 until n > 2.9 \times 10^5` is also rounded slightly downward from $2.93\times10^5$.)
- **evidence**: Exact hand values with $h_{0.5}=\varphi(0)/3=0.3989422804/3=0.132980760$:
  - $\sigma_0=1$: $h_{0.5}=0.132981<0.133$ (Table 2: `0.133`).
  - $\sigma_0=0.15$: $h_{0.5}/0.15=0.8865384<0.887$ (Table 2 & line 398: `0.887`). Every $H\in(0.88654,0.887)$ is admissible (with N2), falsifying *"no level below $0.887$ is possible"*.
  - $\sigma_0=0.133030$ (exact $0.13303064$): $h_{0.5}/\sigma_0=0.999630$ (at exact $\sigma_{\rm or}(1000)$: $0.999625$), which rounds to `0.9996` both downward and to nearest, not `0.9997`.
  - $\sigma_0=0.132993$ (exact $0.13299323$): $h_{0.5}/\sigma_0=0.999908$ (at exact $\sigma_{\rm or}(4000)$: $0.999906$), below `0.99991`.
  - At $\sigma_0=0.15$, $(2J)^6=64(10/3)^7=6.4\times10^8/2187=292{,}638\approx2.93\times10^5$, so at $n=2.91\times10^5$ we still have $t_n>1$.
- **severity**: minor
- **suggested fix**: Round lower impossibility thresholds downward (`0.1329`, `0.8865` or `0.886`, `0.9996`, `0.99990`), change line 398 to *"no level below $0.8865$ is possible"* (or `0.886`), and update `2.9\times10^5` to `2.93\times10^5`.

### N4
- **location**: Summary sheet (`merged.tex:72`); Section 1.1, Table 2 & text (`merged.tex:122, 128`); Section 11, C19 (`merged.tex:515`); `unification.md:11, 38`.
- **claim**: The text reports $\sigma_{\rm or}(1000)=0.133030$ and claims *"both printed values were recomputed by hand here [mg]"* (line 128), but the exact value of the displayed formula $\sigma_{\rm or}(n)=(2\pi)^{-1/2}\{\frac14+(n+1)(2n+1)/(24n^2)\}$ at $n=1000$ rounds to `0.133031`, not `0.133030`.
- **evidence**: $\frac14+\frac{1001\cdot2001}{24\cdot10^6}=\frac13+\frac{1}{8000}+\frac{1}{24\cdot10^6}=0.333458375$. Multiplying by $(2\pi)^{-1/2}=0.39894228040$ gives $0.1329807601+0.0000498678+0.0000000166=0.1330306445$, which rounds to `0.133031` (`SF_SPEC.md:68` prints `0.133030`, a 1-ulp truncation/5-place-$\varphi(0)$ slip; `sf_run.R:34` computes the exact double-precision value). At $n=4000$, $0.1329807601+0.0000124669+0.0000000010=0.1329932281$, which does round to `0.132993`. All certified margin, $\Vb/\sigma_0$, $H$, and $2J$ bounds in Row 3 of Table 2 remain admissible at $0.13303064$.
- **severity**: minor
- **suggested fix**: Display `0.133031` (noting that `SF_SPEC.md:68` prints `0.133030` truncated) and keep Row 3's worked bounds, which remain valid at the exact value.

### N5
- **location**: Section 7, Table 7 (`merged.tex:445`); Section 11, C7 (`merged.tex:503`); `unification.md:52`.
- **claim**: The certified $k=3$ ($r=4$) Beta quantile-curve addend at the median ($\tau=0.50$) is printed as `804.3` (`\PROVED, pre-review`), which is rounded *inward* below the true integral $\int_0^1|q_{0.5}^{(4)}(u)|\,du$.
- **evidence**: At $\tau=0.50$, $\kappa=\ln2=0.69314718$, and $B'(s)=s^3(24-36s+12s^2-s^3)e^{-s}>0$ on $[\kappa/11,\kappa]$, so $\int_0^1|q_{0.5}^{(4)}|=q'''(1)-q'''(1/11)$. Exact hand evaluation gives $q'''(1)=1000\kappa(6-6\kappa+\kappa^2)e^{-\kappa}=346.57359\times2.3215699=804.59483$ and $q'''(1/11)=1000\kappa\cdot11^{-4}(6-6\kappa/11+\kappa^2/121)e^{-\kappa/11}=0.25008$, hence $\int_0^1|q_{0.5}^{(4)}|=804.34475>804.3$.
- **severity**: minor
- **suggested fix**: Replace `804.3` with the outward-rounded certified value `804.4` in `merged.tex:445, 503` and `unification.md:52`.

### N6
- **location**: Section 4 (`merged.tex:269`), Section 5.1 (`merged.tex:375`), Section 11 (`merged.tex:502, 505`), `unification.md:51`.
- **claim**: Two further numerical bounds are rounded inward (to nearest) instead of outward (contrary to line 140): (a) the lower bound on $\int_0^1|f_{\rm VS}'''|$ at line 269 is printed as `7232.4`, whereas the decomposition yields strictly less than $7232.4$; (b) at line 375, $K_{\rm G}$ at the Gaussian median ($k=2$) is written `= 0.3608`, whereas the exact value is $0.360844>0.3608$ (and similarly at $k=1,3$ in C9: $0.34452, 0.36964$), so `0.3608` is slightly inward if substituted as an upper moment bound $H_0$ (the downstream $H=3.783$ at $\sigma_0=0.15$ in line 398 remains valid since $1+0.360844^{6/7}/0.15=3.78271\le3.783$).
- **evidence**: (a) $3840+15360e^{-3/2}=7267.2793$ and $32(2-\sin2)=34.9025$, so their difference is $7232.3768<7232.4$ (and restricting the bump integral to $[-2,2]$ subtracts a tiny positive tail). (b) $2^{-7/12}\Gamma(13/12)/\sqrt\pi=0.667420\times0.958286\times0.564190=0.360844>0.3608$.
- **severity**: minor
- **suggested fix**: Change `7232.4` to `7232.3` (lines 269, 502; `unification.md:51`) and write $K_{\rm G}\approx0.3608$ (or $\le0.3609$ as an admissible upper bound) at line 375.

### N7
- **location**: Section 8, Appendix-ready summary (`merged.tex:457`).
- **claim**: The sentence *"The prior fitted in the simulations, an untruncated Gamma law for $\lambda$ with $\sigma$ learned, does not meet the support condition, so the paper's own configuration is covered by neither theorem and no conclusion follows for the paper's fits"* misstates the logical reason why Theorem 2 does not cover the paper's configuration. Theorem 2 does not assume the support condition; a fixed untruncated Gamma prior with learned $\sigma$ fails Theorem 2 because $\sigma$ is learned and because a fixed Gamma prior does not satisfy the lower-tail condition at any $H>0$. Also, "neither theorem" is slightly ambiguous in context (Theorem 1 vs Theorem 2 vs the learned-scale corollary just mentioned).
- **evidence**: `merged.tex:86` (Theorem 2 assumes the lower-tail condition, not the support condition), `merged.tex:432` (`cor:A1L` assumes the support condition), and `PHASE_A_FINAL.tex:647` (fixed untruncated Gamma fails $\Lambda3\mathrm{S}(H)$ for every $H>0$).
- **severity**: minor
- **suggested fix**: Reword to: *"The prior fitted in the simulations, a fixed untruncated Gamma law for $\lambda$ with $\sigma$ learned, meets neither the support condition nor the lower-tail condition (and learns $\sigma$), so the paper's own configuration is covered by none of Theorem~1, Theorem~2, or the learned-scale corollary, and no conclusion follows for the paper's fits."*

*(Editorial nit, not a numbered claim: the Summary sheet at `merged.tex:63` says "$V^*\le\bar V$, every $n$, $k=2$", whereas Lemma D8 and Table 4 correctly state "every $n>3$".)*

---

## Recompute check table (C1–C19)

| Item | Tag | Status | Hand checks performed (all without interpreters) |
|---|---|---|---|
| C1 | F | recomputed-correct | Verified Lemma D2 proof (convexity on $(-\infty,0]$, monotonicity in $1/s$, attainment). Recomputed by Taylor/Simpson: $\tau=.50$ ($\fl^*=0.79260$, $\fu^*=1.59577$); $\tau=.98$ ($\fl^*=0.07894$); $\tau=.90$ ($\fu^*=0.89010$); $\tau=.93$ ($\fl^*=0.23110$, $\fu^*=0.71010$); $\tau=.95$ ($\fu^*=0.56593$); $\tau=.96$ ($\fl^*=0.14453$, $\fu^*=0.48398$). |
| C2 | F | recomputed-correct | Verified Lemma D3 proof (shape, $\chi'>0$, $\tilde\chi'<0$, $t^*\approx0.86985$, $\gamma\approx0.313467$; tangent certificate at $t_0=0.87$: $e^{0.87}=2.386911$, $k(0.87)=0.272716$, $k'(0.87)=0.313527$, $\gamma_0=0.313$). Recomputed $q_{11}(.05)=0.004652$, $\fu^*(.05)=10.7477$, $q_{11}(.25)=0.025814$, $\fu^*(.25)=9.6847$, $\fl^*(.93)=0.39586$, $\fl^*(.95)=0.30450$, $\fu^*(.96)=1.19507$, $\fl^*(.97)=0.20006$, $\fu^*(.97)=1$. |
| C3 | F | recomputed-correct | Verified Lemma D4 ($I\,I''=(\log f)''$, vanishing at endpoints, max principle) and Lemma D5 (curvature $[-2,-1.84]$, slope $m_\tau=\sqrt2|\zt|+1$). Recomputed $\tau=.50$ ($\fl=0.51497\to.514$; exact $u=\frac12$ chord $=0.54041\approx0.5404$) and $\tau=.99$ ($\varphi(\zt)=0.02665$, $m_\tau L=0.4290$, $\fl=0.02940\to.029$, $\fu=0.04707\to.048$). |
| C4 | F | recomputed-correct | Verified all 19 daggers against Table 3 and W3, including 5-place hand checks of all four `0.0001`-gap cells (Gaussian $\fl$ at $.98$: $0.07894<0.079$; Gaussian $\fu$ at $.90$: $0.89010>0.890$; Gaussian $\fu$ at $.93$: $0.71010>0.710$; Beta $\fl$ at $.93$: $0.39586<0.396$—all four genuinely non-admissible) and of the two tight unmarked Gaussian $\fu$ cells ($0.56593<0.566$ at $.95$; $0.48398<0.484$ at $.96$). |
| C5 | FA | recomputed-correct | Verified both proofs of Lemma D8: Peano-kernel / B-spline partition of unity on $[1/n,1]$ and convergence as $n\to\infty$; Astra's iterated-integral disjoint-interval proof. |
| C6 | F | **N6** | Verified $\mathrm{TV}(\psi')=18.7927$, $\mathrm{TV}(\psi'')=60(2+8e^{-3/2})$, $\mathrm{TV}(\psi''')=3262.63$, extrema $1.380119$ and $0.374897$, and upper bounds $161.7$, $7302.2$, $4.18\times10^5$. Lower bound `7232.4` is inward-rounded from $7232.377$ (**N6**). |
| C7 | F | **N5** | Verified turning point $s_1=3-\sqrt3$, $A(w_1)=0.419936/\kappa^3$, $c_{\rm B}$ at $\tau=.05$ ($9.488\to9.49$), $.50$ ($45.197\to45.20$), $.75$ ($22.261\to22.27$), $k=1$ bound $3.412\le3.42$, and $k=3$ formula. Median $k=3$ value `804.3` is inward-rounded from $804.345$ (**N5**). |
| C8 | F | recomputed-correct | Re-derived $\xi''$ and $\xi'''$ identities from scratch and verified all five bounds $R_1,R_2,R_3,\Gamma_1,\Gamma_2$. Recomputed $c_{\rm M}(.50)=1.5158\le1.52$, $c_{\rm M}(.99)=1074.5\le1075$, $k=1$ median $0.3605\le0.37$, and $|q''(1)-q''(0)|=0.22454\approx0.2245$. Printed $0.17$–$1.22$ is properly labelled a numerical estimate. |
| C9 | F | **N6** | Verified Beta support, sure bound $\tau(1-\tau)^{1/11}$, attainment wording (suprema of essential ranges), both $m_2$, all three mean check-loss identities, and Gaussian median moments ($0.34452, 0.36084, 0.36964$ with $\Gamma(\frac98)=0.94174$, $\Gamma(\frac{13}{12})=0.95829$, $\Gamma(\frac{17}{16})=0.96758$). Line 375 `= 0.3608` is nearest-rounded below $0.360844$ (**N6**). |
| C10 | F | recomputed-correct | Spot-checked Tables 5 and 6 at $\tau=.05, .50, .99$ (Gaussian $\sqrt{m_2}=0.5000, 1.2661$, $H_0=0.4455, 1.3169$; mixed normal $\sqrt{m_2}=0.8125, 2.1638$, $H_0=0.7848, 2.4609$, $\bar m_{.50}=0.30437\le0.3044$; Beta sure bounds $0.04977\to0.0498$, $0.46947\to0.4695$, $0.65135\to0.6514$; factor $0.95/0.04977=19.09\approx19$). |
| C11 | F | **N2, N3** | Verified Proposition D12(a)–(c), variance bounds, mean-loss bounds, and $\sigma_0=0.15$ values ($J=4.0740\le4.075$, $2J=8.148\le8.15$, $H=4.334$, $t_{500}=2.892$, Chebyshev $H=1.9965\le1.997$, $t_n=6.25/n$). Proof gap on $(h_\tau/\sigma_0,\bar\mu/\sigma_0]$ (**N2**); cutoff `0.887` rounded inward from $0.88654$ and `2.9\times10^5` slightly below $2.93\times10^5$ (**N3**). |
| C12 | F | recomputed-correct | Verified convexity of $F_b$ for $0<b<1$, upper chord bound $(1-\tau)^{1-1/b}$ (finite for $b\ge b_{\min}>0$, diverging as $b\to0^+$ once $1-q_b\le L$), and distinction from pointwise density bound. |
| C13 | F | recomputed-correct | Verified $C_1=10\sigma_0$, invariance of $\fl L$ and $\fu/\fl$, worked unit-margin conversion, Beta support-crossing cutoffs ($u<0.827\approx0.83$ at $\tau=.25$, $u<0.442\approx0.44$ at $\tau=.50$), exact $k=0$ (informational) mixed-normal integral $2\delta=0.4$, and W4 provenance. |
| C14 | A | recomputed-correct | Verified all three parts of Lemma D1 (Gaussian, mixed normal, and Beta including the support-crossing proof of $\min\{1-\tau,\tau/L\}$ at $L=0.1$). |
| C15 | A | **N1** | Verified iterated-integral proof, $k=0$ radius (properly labelled informational only), VS triple $(8, 16+8\sqrt{960}e^{-1/2}, 64+3840+15360e^{-3/2})$, and Beta derivative suprema. Mixed-normal recursion constants $D,C,G,E$ are undefined in `merged.tex` and collide with local symbols (**N1**). |
| C16 | A | recomputed-correct | Verified exact mixed-normal moment $K_{\rm X}$, solved weight $\omega(w)$, density/continuity supremum argument, intermediate bound $\varsigma^p A_p(|\zt|+2\eta)$, and shifted Gaussian integral $A_p$. |
| C17 | A | recomputed-correct | Verified $b=\frac12$ counterexample: rationalization yields $1/(\sqrt{1-q}+\sqrt{1-q-z})\le1/(1-\tau)$ inside $[0,1]$, and chords crossing either endpoint have strictly smaller slope. |
| C18 | A | **N4** | Verified $\sigma_{\rm or}(n)$ formula, scope of SF comparison, unit penalty convention, Lemma 2(f) test at $H=b(\kappa)$, and `cor:A1L` prior qualifications. At $n=1000$, $\sigma_{\rm or}(1000)=0.13303064$ rounds to `0.133031`, not `0.133030` (**N4**). |
| C19 | mg | **N3, N4** | Recomputed all 27 elementary lower constants of Table 3 (all 27 exact); Astra's VS values $7331.3, 166.4$ and bump terms $7267.28, 150.34$ (exact); Astra's Beta suprema $323.7, 7374.7, 2.6\times10^5$ and median $m_3=230.583\le230.6$ (exact given Astra's definitions); Table 2 margins, $\Vb/\sigma_0$, $H$, $2J$, $J=4.687, 4.689$, and $H=3.783$ from $K_{\rm G}$ (all exact). Exceptions: $\sigma_{\rm or}(1000)=0.133030$ (**N4**) and upward-rounded $h_\tau/\sigma_0$ column (**N3**). |

---

## Verdicts on Notes for WD (W1–W9)

- **W1 (`l.57`, "Assumption B would fail for a design that reaches $b<1$"):** **CORRECT.** The paper sentence is genuinely FALSE; both Astra's $b=\frac12$ counterexample and Fable's general $(1-\tau)^{1-1/b}$ bound are proved, and the suggested replacement wording is accurate.
- **W2 (`tab:ass:margins` labels):** **CORRECT.** The four caption suprema, Beta $\fl=0.500$ ($\tau=.05$) and $1.000$ ($\tau=.25,.50$), and the closed forms of Lemmas D2–D3 are accurately characterized.
- **W3 (`tab:ass:margins` outward rounding):** **CORRECT.** All 19 daggered cells and 4 conservative Beta cells match Table 3; furthermore, 5-place hand checks confirm that all four `0.0001`-gap daggers (Gaussian $\fl$ at $.98$, Gaussian $\fu$ at $.90,.93$, Beta $\fl$ at $.93$) are genuinely on the non-admissible side and should be kept.
- **W4 (`l.57`, "$s(u)\in[0.25,0.5]$"):** **CORRECT.** Accurate nit; on $u_i=i/n\in(0,1]$ the range is $(0.25,0.5]$ and $1.596$ is a limit as $u\to0$.
- **W5 (`l.79`, "between $9.5$ and $45.1$"):** **CORRECT.** Exact limit range is $9.488$ to $45.197$, which rounds to $9.5$–$45.2$ in the limit (`45.1` is the $n=16{,}000$ grid value).
- **W6 (`l.57`, upper end of Beta support):** **CORRECT.** Distance $1-q_b\ge1-\tau$ holds with equality at $u=1$ and falls below $L=0.1$ for $\tau>0.9$, where right chords cross $1$.
- **W7 (`l.30`, "Assumptions hold in all $33$ combinations"):** **CORRECT.** Supported by two independent proofs (Lemma D1; Lemmas D2–D5), pre-review.
- **W8 (New material & Theorem 2 collision):** **CORRECT.** Accurately notes the scope of `(T)`/`(M)`, non-coverage of the paper's configuration, and the Theorem 2 collision with `thm:joint` (`theory.tex:96`); apply **N7** to tighten the corresponding sentence in Section 8.
- **W9 (Names and order):** **CORRECT.** Accurately cites `FELIPE_IDEAS_2026-12-03.md:70–75` and `OWNER_RULES` O16, with no retired names or wrong T27 attribution.

---

## Overall verdict

All 66 design verdicts (A/B, $V^*\le\bar V$, `(T)`, and `(M)`) are mathematically sound and survive exhaustive hand verification, with zero fatal defects, no scope-rule breaches (no ALD data assumed, $k=0$ consistently marked informational only, paper-facing names and $k=2$ O16 attribution clean), and all nine WD notes W1–W9 accurate.
Two major issues require fixes before sign-off: restoring and disambiguating Astra's undefined fallback constants $D,C,G,E$ (and $m_2$) in Lemma D9 (**N1**), and closing the two-line proof gap in Proposition D12 on $H\in(h_\tau/\sigma_0,\bar\mu/\sigma_0]$ (**N2**).
Five minor fixes tighten outward rounding (`0.887` and Table 2 $h_\tau/\sigma_0$ in **N3**, `804.3` in **N5**, `7232.4`/`0.3608` in **N6**), correct the 1-ulp $\sigma_{\rm or}(1000)$ recomputation (`0.133031`, **N4**), and sharpen the non-coverage wording in the Section 8 summary (**N7**).
