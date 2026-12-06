# W21 — the paper's joint-sampler text matches the built code (E30)

**Writer:** Claude Fable 5.2 (sub-agent). **Date:** 2026-12-06. **Baseline:** commit `7ecdf5a` (paper text of `85acf79`), 77 pp.

**Result:** 77 pp. Build with `latexmk -g` in `paper/` (MiKTeX): 0 errors, 0 LaTeX warnings, 0 undefined references or citations, 0 overfull or underfull boxes, 0 BibTeX warnings. **Not committed, not pushed.**

**Files edited:**
- `paper/sections/methodology.tex` (Section 2.6, Algorithm 2, Section 2.7);
- `paper/sections/appendix_pmala.tex` (C.3, C.4, C.5, C.6);
- `writing/W18_Joint_Theorem/MISMATCH_LIST.md` (F row 1 updated; section J appended);
- `paper/main.pdf` rebuilt.

Not touched: `theory.tex`, `appendix_theory.tex`, every numerical section, the abstract, the introduction and the discussion. No number of a reported result changed. No R or Python compute was run; code was read only.

**Sources** (names as in the spec):
- `SPEC` = `engineering/E30_Joint/JOINT_LAMBDA_SPEC.md` (sha256 `5fe5f25f…`)
- `JF` = `engineering/E30_Joint/sampler/Joint_Sampler_Floored.R` (`78e7300d…`)
- `JK` = `engineering/E30_Joint/sampler/prox_box_sqrt.cpp` (`5fa071fa…`)
- `H` = `engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R`
- `K` = `engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp`
- `B` = `method/joint/prox_box_metric.cpp`
- `RUN` = `engineering/E30_Joint/joint_run.R`

Line numbers `M:` and `A:` are those of `methodology.tex` and `appendix_pmala.tex` **after** W21.

**A note on SPEC §6.** Its paper line references (M:263, M:217–238, A:73, A:77, A:79) are those of the paper before W19b. W19b and W20 had already rewritten the joint text toward the E30 design, with the details marked "to confirm". So for each of the five items W21 did two things: it checked the text at HEAD against the code, line by line, and it changed what still differed or was missing. Each item below says which is which.

---

## 1. Changes, by SPEC §6 item

### Item 1 — the start

| Where | Before | After | Source |
|---|---|---|---|
| A:102 (C.5, start) | "… with $\sigma_j^{(0)}$ and $z_j^{(0)}$ defined in the same way at $\tau_j$ and with $\lambda_j^{(0)}=\mu_c\ell_n$ at every level." | "…, with $\lambda_j^{(0)}=\mu_c\ell_n$ at every level, and with $\delta_j^{(0)}=0.2$." | SPEC §4; JF:214 |

**Already matching, checked, not changed:**
- $\theta_j^{(0)}=\theta^{\mathrm{rm}}+\hat q_{\tau_j}\mathbf 1$ with one running median for all levels, window $\max(5,2\lfloor n/40\rfloor+1)$ (A:102; M:231; Algorithm 2 line 1). Code: JF:203–204 calls H `pilot_fit` (H:259–265); ordered start asserted at JF:213.
- $\sigma_j^{(0)}$ = mean check loss (H:264); $z_j^{(0)}$ drawn from its conditional, level by level (JF:205).
- $\lambda_j^{(0)}=\mu_c\ell_n$, $\mu_c\in\{1.01,10,100,1000\}$, the same at every level (RUN:27, 51; JF:206).
- The old start $\by+s_y\{\Phi^{-1}(\tau_j)-\dots\}\mathbf 1$, $\sigma^{(0)}=1$ is in C.7 only, as the start of the extreme runs. Unchanged.

Left out of the paper: the code clamps $\lambda_j^{(0)}$ to at least $1.01\,\ell_n$ (JF:208). It never binds with the multiples used.

### Item 2 — the interweaving subspace

| Where | Before | After | Source |
|---|---|---|---|
| M:285 (§2.7) | "… with $P_q$ the projection of the individual step. Holding …" | "… with $P_q$ the projection of the individual step; within a sweep the dimension $q$ is the same at every level. Holding …" | JF:271 (`Ps[[(it - 1) %% length(Ps) + 1]]`: indexed by the sweep, not the level) |
| A:86 (C.4, constrained version) | "The current value $\eta=\log\lambda$ lies in this set. The reconstructed trend is also checked against the box, so that rounding cannot produce a crossing, and is never clipped. If the interval is empty …" | "The current value $\eta=\log\lambda$ lies in this set. The dimension $q$ follows the cycle of the individual step and is the same at every level of a sweep, and the slice update has the settings of the individual step. At every value of $\eta$ that the slice update tries, $\lambda'=e^\eta$ is also compared with $\ell_n$ and the reconstructed trend with the box, and the density is set to zero if either fails, so that rounding can produce neither a penalty below $\ell_n$ nor a crossing; the trend is never clipped. If the interval is empty …" | SPEC §3 step 5; JF:128–133 (range, the direct check of $\lambda'$ against $\ell_n$, the box check), JF:137–145 (slice: width 1, 30 steps, shrinkage, abort below $10^{-10}$) |

**Already matching, checked, not changed:**
- $p_j=P_q\theta_j$ on the cubic-spline spaces, $q$ cycling through 10, 20, 40 (M:285; A:59–78). JF:193–194 with H `asis_q_grid` (H:455–466) and `asis_projector` (H:400–418).
- The curve (23), the density (54) with coefficient $a_0+q-k-1$, the interval (55) and the range $\max\{\log\ell_n,\log\lambda-\log\varphi_+\}\le\eta\le\log\lambda-\log\varphi_-$. JF:108–113, 126–135.
- "Empty or degenerate interval, or a non-finite current density: unchanged." JF:127, 138.
- Weights from the newly drawn $z_j$ and the current $\sigma_j$. JF:271.

### Item 3 — Algorithm 2

| Where | Before | After | Source |
|---|---|---|---|
| M:255 (Algorithm 2, new line 18, after the loop over levels) | no line | "**if** $t=T_{\mathrm{burn}}$ **then** set each number of directions $n_{\mathrm{dir},j}$ from the burn-in draws of $\lambda_j$" | SPEC §3 step 8; JF:299–303 |
| M:229 (§2.6, step 5) | "Each level has its own step size, updated toward acceptance 0.5 during the burn-in and held fixed afterwards." | the same, plus "Each level also has its own number $n_{\mathrm{dir},j}$ of line-draw directions, set once, at the end of the burn-in, from the burn-in draws of $\lambda_j$." | the same |

**The three omissions that SPEC §6 lists were already repaired** (W19b, change 12). Checked against JF:229–303; the order of Algorithm 2 is the code's order:

| Algorithm 2 line | Code |
|---|---|
| 4: fix $B_j$ from the latest neighbors | JF:231–232 (lower: this sweep; upper: previous sweep; held for the whole level update) |
| 5–6: warm-up step if $t\le H$ | JF:235–240 |
| 8–10: box P-MALA; reject outside $B_j$ without computing the reverse map | JF:241–250; JK:92, 103–109 |
| 11: line draws within $B_j$, $z_j$ integrated out, only if $t>H$ | JF:254–258 |
| 13: $z_j$ | JF:260 |
| 14: $\lambda_j$ only if $t>H$ | JF:262–268 (`hold` = 200: H:273 with `lambda_hold_extra = 0`) |
| 15: interweaving only if $t>H$ | JF:270–277 |
| 16: $\sigma_j$; $\delta_j$ update only if $H<t\le T_{\mathrm{burn}}$ | JF:280–287 |
| 18 (new): direction counts at $t=T_{\mathrm{burn}}$ | JF:299–303 |

The hard checks (ordering, lower bound) are not algorithm lines; they are in the safeguards of C.5, as for Algorithm 1.

### Item 4 — the z clamp

The individual sampler's sentence in safeguard (i) is unchanged, as ordered.

| Where | Before | After | Source |
|---|---|---|---|
| A:130 (C.5, safeguard (i)), new sentence after the individual one | — | "The joint sampler uses the same floor on $\lvert y_i-\theta_{ij}\rvert$ and the same form of the inverse Gaussian draw, but it does not restrict the draws $z_{ij}$ to an interval; instead, the run stops with an error if a draw $z_{ij}$ is not a finite positive number or if its weight $w_{ij}$ is not finite." | SPEC §3 step 3, §6 item 4; JF:56–67 (`draw_z_e30`: `pmax(abs(e), 1e-100)`, H `rinvgauss`, no clamp, stop on a non-finite or non-positive $z$ or a non-finite $1/(\omega^2\sigma z)$); RUN:52 (`z_mode = "noclamp"`, `z_guard = "stop"`) |
| A:132 (C.5, last paragraph), new last sentence | — | "The joint sampler does not clip the latent draws: of (i), only the floor on the residual applies to it, which changes the draw of $z_{ij}$ only where $\lvert y_i-\theta_{ij}\rvert<10^{-100}$." | JF:57 |
| M:231 (§2.6) | "For $J=1$ the joint sampler reduces to the individual sampler." | "…, except for one numerical safeguard on the latent draws (Appendix C.5)." | At $J=1$ the code runs H's own routines (JF:233, 244, 255, 273) but draws $z$ without the clipping (JF:198, 260). The plain sentence would now contradict safeguard (i). |

### Item 5 — the δ adaptation

**Already matching; no change.** A:110: "From sweep $H+1$ to the end of the burn-in … After the burn-in $\delta$ is held fixed … In the joint sampler each level has its own $\delta_j$, and a proposal outside $B_j$ counts as $\alpha_t=0$." Code: JF:284–287 (`it > warm && it <= gibbs_burn`; gain $t^{-0.6}$, target 0.5, bounds $[10^{-8},10^2]$); JF:80 and 85 (a support rejection gives $\log\alpha=-\infty$, so $\min(1,\alpha)=0$). M:229 and Algorithm 2 line 16 say the same.

---

## 2. Extra changes (beyond the five items)

| # | Where | Before | After | Source |
|---|---|---|---|---|
| E1 | A:123–128 (C.5, line draws, joint part) | One sentence: "… for each direction, $t$ is restricted to the interval on which $\theta_j+tu$ stays in $B_j$, computed from the trend left by the preceding direction, and $z_j$ is redrawn immediately afterwards." | The conditional along the line is the individual one times $\mathbb 1_{B_j}(\theta_j+tu)$; $t$ is drawn by the same inversion from the density restricted to $[t_-,t_+]$, with a display of $t_-$ and $t_+$; $\theta$ is the trend left by the preceding direction; $t_-\le0\le t_+$; if $t_-=t_+$ the trend is unchanged along that direction; $z_j$ redrawn right after; level $j$ uses the first $n_{\mathrm{dir},j}$ directions, 40 in the burn-in, then the rule with the median $\tilde\lambda_j$ of the draws of $\lambda_j$ over the same sweeps. | SPEC §3 steps 2, 3, 8; JK:116–123 (interval), JK:137–149 (per direction, from the current trend; singleton gives $t=0$), K:399–455 (`line_core` on $[lo,hi]$); JF:195–196, 254–260, 299–303; H:485–500 (the directions of a smaller count are the first columns of those of a larger one) |
| E2 | A:130 (C.5, end of the safeguards) | "The joint sampler also verifies after every update of a level that the trend lies in its box, and a violation stops the run." | "The joint sampler also verifies that the trend of level $j$ lies in its box after the warm-up step, the P-MALA move, the line draws and the interweaving step, and again at the end of the update of the level, and that $\lambda_j\ge\ell_n$ after the draw of $\lambda_j$ and after the interweaving step; a violation stops the run. In its line draws, an interval with $t_+<t_-$ stops the run, and a draw of $t$ for which rounding puts $\theta_j+tu$ outside $B_j$ is discarded, so the trend is left unchanged along that direction and is never clipped." | SPEC §3 "Hard checks", step 2; JF:221–227, 240, 250, 258, 267, 277, 290; JK:141, 145–146 |
| E3 | A:132 | "… covers (ii) and (iii), which change only the proposal, and the box check, which never triggers when the kernels are implemented correctly." | "… and the checks of the box and of the lower bound $\ell_n$, which never trigger when …" | follows E2 |
| E4 | A:56–57 (C.3, Determinism) | "The forward and reverse maps of a move use the same box, metric, step size and rule." | "… and rule; they share the factorization of the stage 1 system, and the iterations of the reverse map start from its own input alone. As in the individual sampler, the metric is not capped, and one square-root factor $M=LL^\top$ gives the noise of (21) and both norms of (22) (Appendix C.5). The clipping of stage 2 acts on the mean of the proposal only; the trend itself is never clipped." | SPEC §3 step 1; JF:77 (`cap = Inf`); JK:82 (one system factor per move), JK:32–54 (reverse map: its own unbounded output is its only start; clip of the interior-point output), JK:87–100 (one factor for the noise and both norms) |
| E5 | A:139 (C.6) | — | "The joint sampler uses the same constants at every level and is run with four chains of 30,000 sweeps and a burn-in of 10,000; a chain has the same multiple $\mu_c$ at all levels." | SPEC §5; RUN:27, 50–52 |
| E6 | Comments (not rendered) | A:94–95: "… its proposal details and safeguards are to be confirmed against the joint build." | Replaced by a W21 comment that cites SPEC sections and JF/JK lines (A:95–101). New comments at M:220–222, A:56, A:79–80, A:138. | — |

**New symbols** (none collides with `NOTATION_AUDIT.md`, the W19b list or the W20 renames; $\Psi_j$ is not used):

| Symbol | Meaning | Where |
|---|---|---|
| $n_{\mathrm{dir},j}$ | number of line-draw directions of level $j$ | M:229, Algorithm 2 line 18, A:128 |
| $\tilde\lambda_j$ | burn-in median of $\lambda_j$ used by the rule | A:128 |
| $t_-,\ t_+$ | ends of the interval of a boxed line draw (as $\varphi_-,\varphi_+$ in C.4) | A:123–130 |
| $z_{ij}$ | entry $i$ of $z_j$ (as $\theta_{ij}$, $w_{ij}$, $r_{ij}$) | A:130, 132 |

**Checked and left unchanged** (already the code):
- Box P-MALA: metric of level $j$, proposal (21), ratio (22), rejection outside $B_j$ with no truncation constant (M:263–283; JF:72–87; JK:72–112).
- C.3, stages 1 and 2: unbounded ADMM first, with the same penalty $0.1(\bar w+c)/\gamma$, cold start and 150 iterations; interior-point method started from the clipped stage 1 output, $\varepsilon=10^{-8}$, at most 100 iterations (JF:49, 78–79; JK:38–54).
- Warm-up in the box (A:107–108): ADMM with $M=W$, $\varrho=\mathrm{median}(w_i)$, at most 300 iterations, used if converged to $10^{-6}$ and inside the box; otherwise the interior-point method with $\varepsilon=10^{-8}$ and 200 iterations; $\lambda_j$ held (JF:235–240; H:266–280).
- Exact truncated draw of $\lambda_j$ (M:198–201; C.1): JF:264 calls H `rtgamma_lower` with rate `b[j]` $=b_0n^{-(k+1)}$ (JF:186) and lower bound $\ell_n=\kappa n^{k+1/2}$ (JF:184; H:502).
- $\sigma_j$ and the burn-in reset (v): JF:280–283.
- Safeguard (iv): JF:83, 288–289.
- C.7 (the earlier joint sampler) and C.8 (both paragraphs): unchanged, as ordered.
- Abstract, introduction, discussion: their joint sentences ("each trend is … restricted to lie between the trends at the adjacent levels", "draws that never cross") describe the code correctly. `simulations.tex:92` already says that an earlier version was run.

---

## 3. Re-derivations

Notation: $b=b_0n^{-(k+1)}$, $m=n-k-1$, $w_{ij}=1/(\omega_{\tau_j}^2\sigma_jz_{ij})$, $r_{ij}=y_i-\psi_{\tau_j}z_{ij}$. All are OK.

### R1. The target and the $\lambda_j$ conditional — OK

The target (18) is
$$\pi_{\mathcal C}(\Theta,Z,\boldsymbol\lambda,\boldsymbol\sigma\mid\by)\propto\mathbb 1_{\mathcal C}(\Theta)\prod_{j=1}^J\pi_j(\theta_j,z_j,\lambda_j,\sigma_j\mid\by),$$
and each $\pi_j$ (7) contains $\lambda_j^{a_0+m-1}\exp\{-\lambda_j(b+\lVert D\theta_j\rVert_1)\}\,\mathbb 1(\lambda_j\ge\ell_n)$.

- **Prior of the penalties.** The factor $\lambda_j^{a_0-1}e^{-b\lambda_j}\mathbb 1(\lambda_j\ge\ell_n)$ is the same at every level and the product has no cross term: independent $\lambda_j$, one truncated Gamma law, one $\ell_n$. Code: one rate for all levels (JF:186), one `ell` (JF:184).
- **Conditional.** As a function of $\lambda_j$, (18) is the display above times factors free of $\lambda_j$; $\mathbb 1_{\mathcal C}$ depends on $\Theta$ only. Hence
$$\lambda_j\mid\Theta,\by\ \sim\ \mathrm{Gamma}\bigl(a_0+m,\ b+\lVert D\theta_j\rVert_1\bigr)\ \text{on }[\ell_n,\infty),$$
independent over $j$, with no box term and no $\sigma_j$. Code: `rtgamma_lower(a0 + m, b[j] + SD, ell)` with `SD` $=\lVert D\theta_j\rVert_1$ of the current trend (JF:261, 264).
- **Box.** Given the other levels, $\mathbb 1_{\mathcal C}$ restricts $\theta_j$ to $B_j=[\theta_{j-1},\theta_{j+1}]$ componentwise. The code fixes the two bounds before the level's update and does not change them until it ends (JF:231–232), so each move of level $j$ is a move on the conditional of $(\theta_j,z_j,\lambda_j,\sigma_j)$ given the other levels.
- **Theorem 2's setting.** Integrating $z_j$ out of $\pi_j$ at a fixed scale gives the theorem's integrand times the prior density of $\lambda_j$; the $\Theta$-marginal of (18) at fixed scales is the theorem's posterior with $G_n$ the truncated Gamma. Unchanged by W21.

### R2. The interweaving density on its subspace, with the box and $\lambda_j\ge\ell_n$ — OK

Fix level $j$, drop the index, and condition on $(z,\sigma)$ and the other levels. The conditional of $(\lambda,\theta)$ is
$$\pi(\lambda,\theta)\propto\lambda^{a_0+m-1}\exp\Bigl\{-b\lambda-\lambda\lVert D\theta\rVert_1-\tfrac12\sum_iw_i(\theta_i-r_i)^2\Bigr\}\,\mathbb 1(\lambda\ge\ell_n)\,\mathbb 1_B(\theta).$$

- **Coordinates.** $\theta=p+v$, $p=P_q\theta$ (dimension $q$), $v=(I-P_q)\theta$ (dimension $n-q$); $\eta=\log\lambda$, $s=\lambda v$. Then $d\lambda\,dv=e^{\eta}\,d\eta\cdot e^{-(n-q)\eta}\,ds$.
- **Density in $(\eta,p,s)$.**
$$\log\pi=(a_0+m-1)\eta+\eta-(n-q)\eta-be^\eta-\lVert e^\eta Dp+Ds\rVert_1-\tfrac12\sum_iw_i\{p_i+e^{-\eta}s_i-r_i\}^2+\text{const}$$
on the set $\{\eta\ge\log\ell_n\}\cap\{p+e^{-\eta}s\in B\}$. The coefficient of $\eta$ is $a_0+m-(n-q)=a_0+q-k-1$.
- **The two indicators restrict the range of $\eta$ and add no factor.** The Jacobian is that of the individual step.
- **The move** redraws $\eta$ given $(p,s)$. At the current point $s=\lambda v$, so $p+e^{-\eta}s=p+(\lambda/\lambda')v=\theta(\lambda')$ and $Ds=\lambda Dv$: this is (54) at level $j$.
- **Range.** With $\varphi=\lambda/\lambda'=e^{\log\lambda-\eta}$, $p+\varphi v\in B$ iff $\underline\theta_i\le p_i+\varphi v_i\le\bar\theta_i$ for all $i$. For $v_i\ne0$ this is the interval between $(\underline\theta_i-p_i)/v_i$ and $(\bar\theta_i-p_i)/v_i$; for $v_i=0$ it is the condition $p_i\in[\underline\theta_i,\bar\theta_i]$. Intersecting with $(0,\infty)$ gives $[\varphi_-,\varphi_+]$. $\varphi$ decreases in $\eta$, so
$$\max\{\log\ell_n,\ \log\lambda-\log\varphi_+\}\ \le\ \eta\ \le\ \log\lambda-\log\varphi_- .$$
The current point ($\varphi=1$, $\eta=\log\lambda\ge\log\ell_n$) is in the set.
- **Code.** JF:108–113 computes $\varphi_-=\max(0,\min(e_1,e_2))$ and $\varphi_+=\min(\infty,\max(e_1,e_2))$ over the $v_i\ne0$, and returns an empty interval if some $v_i=0$ has $p_i$ outside its bounds. JF:128 sets `eta_lo = max(eta0 - log(phi_+), log(ell))` and `eta_hi = eta0 - log(phi_-)`. JF:134–135 evaluates $(a_0+q-k-1)\eta-be^\eta-\lVert e^\eta Dp+\lambda Dv\rVert_1-\tfrac12\sum_iw_i(\theta_i(e^\eta)-r_i)^2$, with `q_jac` the rank of the projector actually used (H:416). Same expression, same range.
- **Cycle over $q$.** Each of the three kernels leaves the conditional invariant; the cycle is fixed and indexed by the sweep.

### R3. The line-draw interval in the box — OK

Fix level $j$, drop the index, fix $(\lambda,\sigma)$ and integrate $z$ out. Given the other levels,
$$p(\theta\mid\lambda,\sigma,\text{rest})\propto\exp\Bigl\{-\sigma^{-1}\sum_i\rho_\tau(y_i-\theta_i)-\lambda\lVert D\theta\rVert_1\Bigr\}\mathbb 1_B(\theta).$$
Along $\theta+tu$ the log density is the concave piecewise linear function of C.5 on the set $\{t:\ \underline\theta_i\le\theta_i+tu_i\le\bar\theta_i\ \forall i\}$.

- $u_i>0$: $(\underline\theta_i-\theta_i)/u_i\le t\le(\bar\theta_i-\theta_i)/u_i$.
- $u_i<0$: $(\bar\theta_i-\theta_i)/u_i\le t\le(\underline\theta_i-\theta_i)/u_i$.
- $u_i=0$: no condition on $t$ (the condition $\theta_i\in[\underline\theta_i,\bar\theta_i]$ holds).

Hence $t\in[t_-,t_+]$ with
$$t_-=\max\Bigl\{\max_{u_i>0}\frac{\underline\theta_i-\theta_i}{u_i},\ \max_{u_i<0}\frac{\bar\theta_i-\theta_i}{u_i}\Bigr\},\qquad t_+=\min\Bigl\{\min_{u_i>0}\frac{\bar\theta_i-\theta_i}{u_i},\ \min_{u_i<0}\frac{\underline\theta_i-\theta_i}{u_i}\Bigr\}.$$
Since $\theta\in B$, every lower end is $\le0$ and every upper end is $\ge0$, so $t_-\le0\le t_+$. An infinite bound gives an infinite end. This is JK:116–123.

- **The draw.** `line_core` drops the breakpoints at or below $t_-$ (keeping their slope changes), keeps those below $t_+$, and draws by inversion from the piecewise exponential density on $[t_-,t_+]$ (K:407–454): the exact conditional. With $t_-=t_+$ the conditional is a point mass at 0 (JK:142).
- **Sequence.** Each direction's interval is computed from the trend left by the preceding direction (JK:140, 147), so each draw is a Gibbs draw on the current conditional.
- **With $z$.** If $(\theta_j,z_j)$ is distributed as the conditional given $(\lambda_j,\sigma_j)$ and the other levels, then $\theta_j$ is distributed as its $z_j$-marginal, the line draws preserve that marginal, and $z_j\sim p(z_j\mid\theta_j,\sigma_j)$ restores the joint conditional. The code draws $z_j$ right after the line draws and uses the old $z_j$ nowhere in between (JF:254–260). The box does not enter the $z_j$ conditional.
- **Count.** $n_{\mathrm{dir},j}$ depends on burn-in draws only and is fixed before the first retained sweep (JF:299–303), so the retained sweeps apply fixed kernels.

### R4. The box P-MALA move — OK (text unchanged)

Target $\exp\{-U_j(\theta_j)\}\mathbb 1_{B_j}(\theta_j)$; proposal $\mathcal N(\widehat T_B(\theta_j),\delta_jM_j^{-1})$ with $\widehat T_B$ a deterministic function of its input given $(z_j,\lambda_j,\sigma_j,\delta_j,B_j)$ and $M_j$ free of $\theta_j$. The Metropolis–Hastings ratio is (22) inside the box and 0 outside. The Gaussian normalizing constants cancel because the two proposals share $\delta_jM_j^{-1}$; the proposal is not truncated, so no truncation constant appears. Code: JF:82 with `q_fwd`, `q_rev` from one factor (JK:93–107).

---

## 4. Target: discrepancies for HQ

**None found.** In the retained sweeps every move of the code is a kernel for the conditional of (18) given the other levels: box P-MALA (R4), boxed line draws followed by the $z_j$ draw (R3), the truncated draw of $\lambda_j$ (R1), the boxed interweaving step with the lower bound (R2), and the conjugate draw of $\sigma_j$. The penalties are independent with one truncated Gamma prior and one $\ell_n$; the box is the fixed-level box of (19). This is the target of Theorem 2, up to the learned $\sigma_j$, which the paper states (M:202; Section 3.5).

Four numerical devices act only through floating-point rounding or on a set of negligible probability. They are not changes of the target; the paper now states the first three, and the fourth was stated already.

1. **Floor on the residual in the $z_j$ draw** (JF:57): $\lvert y_i-\theta_{ij}\rvert$ is replaced by $10^{-100}$ below that value. A:130 and A:132 state it.
2. **Overflow stop** (JF:60–63): a run with a non-finite or non-positive $z_{ij}$, or a non-finite weight, stops. A:130.
3. **Rounding rule of the boxed line draws** (JK:145–146): if rounding puts $\theta_j+tu$ outside the box, that draw is discarded. A:130. E30's six-level test counted 0 such events (`engineering/E30_Joint/LOG.md`, test (d)).
4. **Slice abort** (JF:145): the interweaving step leaves the state unchanged if the slice interval shrinks below $10^{-10}$. Same as the individual sampler (A:77).

**One switch that would change the text.** The code has a second overflow mode, `z_guard = "log"`, which substitutes a value and counts instead of stopping; the design reserves it for a production run that HQ approves (`DESIGN_SPEC.md` §3.6). The runner uses `"stop"` (RUN:52), and the paper describes `"stop"`. If HQ ever approves `"log"`, safeguard (i) must be reworded.

**Scope of the code's exactness claim:** retained sweeps only (JF:20; `DESIGN_SPEC.md` §5). The warm-up step, the hold of $\lambda_j$, the reset of $\sigma_j$, the adaptation of $\delta_j$ and the setting of $n_{\mathrm{dir},j}$ are burn-in devices. The paper says the same (A:108, 110, 123, 132).

---

## 5. "To confirm against E30" items

### Closed by the spec

| Item (W19b LOG §5; W20 POLISH_LOG §9 item 7) | SPEC | Paper after W21 |
|---|---|---|
| Uncapped square-root metric in the box move | §3 step 1 | Stated for the joint sampler at A:57 (E4). |
| Line draws within $B_j$, before $z_j$ | §3 steps 2–3 | A:123–128 with the interval and the degenerate case (E1); Algorithm 2 lines 11, 13. |
| $\delta_j$ held fixed after the burn-in | §3 step 7, §6 item 5 | Confirmed; no change (item 5). |
| Number of directions per level, from the draws of $\lambda_j$ | §3 step 8 | Added: M:229, Algorithm 2 line 18, A:128 (item 3, E1). This settles W19b's open question "whether the paper should say that each level has its own number of directions": it does, because the code does. |
| Pilot-fit start, $\lambda_j^{(0)}=\mu_c\ell_n$, $\lambda_j$ held in the warm-up | §4, §3 step 4 | Confirmed; $\delta_j^{(0)}=0.2$ added (item 1). |
| Interweaving on the spline cycle $q=10,20,40$ | §3 step 5 | Confirmed; common $q$ per sweep and the direct check of $\lambda'$ added (item 2). |
| Joint safeguards: overflow guard on $z_j$ | §3 step 3 | A:130 (item 4). |
| Joint safeguards: rounding guard of the boxed line draws | §3 step 2 | A:130 (E2). |
| Joint safeguards: hard check $\lambda_j\ge\ell_n$ | §3 "Hard checks" | A:130 (E2). |
| Safeguard (v) worded for both samplers | §3 step 6 | Confirmed (JF:282). |
| The z clamp "stated for the individual sampler only" | §6 item 4 | The joint behaviour is now stated next to it (item 4). |
| Provenance comment "to be confirmed against the joint build" (A:92 before W21) | — | Replaced by the W21 comment with spec sections and code lines. No `.tex` comment contains "E30" by name; there was none to update. |

### Still open (the spec does not settle them)

1. **Validation.** There is no `JOINT_RESULT.md`. E30's PC tests passed; the three-level reference test and the validation runs are pending (`engineering/E30_Joint/LOG.md`, last line). W19b's caveat stands: if validation makes E30 drop or change a piece, the paper follows.
2. **Exactness tests of the joint sampler in Appendix C.8.** Not added, as ordered. The "Joint sampler, earlier version" paragraph is unchanged. The last sentence of "Individual sampler, current version" ("the tests of the joint sampler of Section 2.6, run at $J=1$, are to cover this combination") is unchanged and still a promise.
3. **Rerun rule for a joint production fit.** C.6 says, for the individual sampler, that a fit failing a convergence check is rerun once with 60,000/20,000. SPEC §5 gives no such rule for the joint sampler (the validation plan has an extension rule for the validation runs only). The new joint sentence states the chains and sweeps and no rerun rule.
4. **The individual and the joint sampler now differ in safeguard (i)** (clipping of $z$ in one, none in the other). The paper states both. Whether the individual code should drop the clipping is for HQ and Engineering; if it does, safeguard (i) and its caveat shrink to the residual floor, and M:231 returns to its plain form.
5. **The prior is still provisional** (the comment at `eq:hyperpriors`). The joint code takes its prior from the same table as the individual one (RUN:48–52), so a change of the selected prior changes both in the same way. The spec lists other arms (P1, G, G5; P3 and P4 ported, not validated); the paper describes the truncated Gamma arm only.
6. **`theory.tex`, Section 3.5** was not touched. Its sentence about the targets of the samplers of Section 2 is consistent with Section 4 above.

---

## 6. MISMATCH_LIST edits

`writing/W18_Joint_Theorem/MISMATCH_LIST.md`:

- **F row 1, updated in place.** Lead sentence now: "Updated by W21 (2026-12-06): the joint sampler code is now floored (E30 built and tested); its validation is pending, and the joint runs are still to be redone with it." The row names the code and the spec, says that W21 checked the text against them, and says that the three-level reference test and the validation runs are not done and that there is no `JOINT_RESULT.md`. The old lead sentence is quoted at the end of the row. The row stays open.
- **New section J, four rows:**
  1. the description matches the code, and no reported run uses it;
  2. Appendix C.8 reports no exactness test of the joint sampler of Section 2.6;
  3. the rerun rule of C.6 is the individual sampler's, and the spec gives none for the joint sampler;
  4. the two samplers differ in safeguard (i), and the "$J=1$" sentence says so.

---

## 7. Checks

- **Build:** `latexmk -g` in `paper/`: 77 pages; `main.log` has no error, no warning, no overfull or underfull box, no undefined reference or citation; `main.blg` has 0 warnings.
- **Rendering:** pages 11–12 (Sections 2.6–2.7, Algorithm 2) and 64–68 (C.3–C.6) were read in the PDF. Algorithm 2's new line 18 fits on one line. The display of $t_-$, $t_+$ fits the text width.
- **Diff:** `git diff --numstat` on `paper/sections/`: `methodology.tex` +7 −3 (three edited text lines, one new algorithm line, a 3-line comment); `appendix_pmala.tex` +23 −8 (seven edited text lines, seven new lines of text and display, nine comment lines). No label, equation number, table or figure changed; the new display is unnumbered.
- **Numbers:** added tokens are 0.2 ($\delta_j^{(0)}$), 40 (burn-in directions per level), 30,000 and 10,000 (joint run length), and $10^{-100}$ (the residual floor, already in the paper). No number was removed or changed.
- **Style:** the rendered text has no "hard floor" or "soft floor", no arm label, no repo path and no internal label; "support condition" is not needed in the new sentences. No asymptotic caveat was added.
