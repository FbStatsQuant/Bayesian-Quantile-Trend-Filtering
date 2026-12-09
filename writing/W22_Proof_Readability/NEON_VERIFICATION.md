# W22 Mathematical Equivalence Verification (`NEON_VERIFICATION.md`)

- **Baseline (Lean-verified):** `git show 855ccecc:paper/sections/appendix_theory.tex` (645 lines)
- **Rewrite (working tree):** `paper/sections/appendix_theory.tex` (882 lines)
- **Main text statements checked (unchanged):** `paper/sections/theory.tex`, `paper/sections/appendix_assumptions.tex`
- **Label & reference audit:** All 51 baseline `\label`s preserved; 7 labels added (`pf:sec:spline`, `pf:sec:mass`, `pf:sec:den`, `pf:sec:local`, `pf:eq:interp-w`, `pf:eq:cover`, `pf:eq:thm1-l`); 0 removed; 0 unresolved references across all 340 `\ref`/`\eqref` occurrences; 0 inline `%` comment hazards.

## Overall Verdict: **FAIL**

- **Errors:** 1 (Issue 1, a single reversed integration-order phrase added in the proof of Lemma `pf:lem:qshift` at line 297; the formula and all subsequent steps are valid, so the fix is a one-phrase edit).
- **Imprecise:** 5 (Issues 2–6, all in newly added lead-in/opening intuition sentences).
- **Minor:** 2 (Issues 7–8, wording only).

Every lemma, proposition, and theorem statement is mathematically identical to the Lean-verified baseline; every proof strategy and non-trivial step is preserved; every constant (including the $0.48 \to c_\gamma$ replacement in Lemma `pf:lem:sb` and all constants feeding `theory.tex`, notably $c_{(j)}$) is valid; and no conclusion is weakened (in particular, $n^p\eta_n\to0$ for every $p>0$ in Lemma `pf:lem:sup` is kept at full strength). Fixing Issue 1 will bring the rewrite to **PASS WITH FIXES** (or **PASS** if the 5 imprecise lead-in phrases are also tightened).

---

## Per-Unit Verification Table

| Unit | Statement identical | Strategy preserved | Constants valid | Issues |
|---|---|---|---|---|
| Appendix opening & A.1 (`pf:sec:notation`) | yes (N/A) | yes (N/A) | yes | None |
| A.2 Outline of Theorem 1 (`pf:sec:outline`) | yes (N/A) | yes | yes | None |
| A.3 Reduction to $\sigma_0=1$ (`pf:sec:reduction`) | yes (N/A) | yes | yes | None |
| A.4 Lemma 1 (`pf:lem:coord`, Coordinates) | yes | yes | yes | Issue 4 (imprecise, lead-in), Issue 7 (minor, proof of (a)) |
| A.4 Lemma 2 (`pf:lem:check`, Check loss) | yes | yes | yes | None (see Note 3 below) |
| A.5 Posterior as a mixture (`pf:sec:mix`) | yes (N/A) | yes | yes | None |
| A.6 Lemma 3 (`pf:lem:F`, Spline approximation) | yes | yes | yes | Issue 3 (imprecise, lead-in) |
| A.7 Lemma 4 (`pf:lem:sb`, Small ball) | yes | yes | yes | None (see Note 1 below) |
| A.7 Lemma 5 (`pf:lem:qshift`, Quadratic shift) | yes | yes | yes | **Issue 1 (error, proof line 297)** |
| A.7 $g_r$ paragraph & Lemma 6 (`pf:lem:smooth`, Smoothed truth) | yes | yes | yes | None |
| A.7 Lemma 7 (`pf:lem:bias`, Bias functional) | yes | yes | yes | Issue 8 (minor, lead-in) |
| A.8 Lemma 8 (`pf:lem:jc`, Evidence from prior mass) | yes | yes | yes | None (see Note 3 below) |
| A.8 Lemma 9 (`pf:lem:den`, Denominator) | yes | yes | yes | Issue 5 (imprecise, lead-in) |
| A.9 Lemma 10 (`pf:lem:width`, Width) | yes | yes | yes | None |
| A.9 Lemma 11 (`pf:lem:interp`, Interpolation) | yes | yes | yes | None |
| A.9 Lemma 12 (`pf:lem:conc`, Concentration) | yes | yes | yes | None |
| A.9 Lemma 13 (`pf:lem:local`, Uniform localization) | yes | yes | yes | Issue 2 (imprecise, lead-in) |
| A.10 Lemma 14 (`pf:lem:score`, Score events) | yes | yes | yes | Issue 6 (imprecise, subsection opening) |
| A.10 Lemma 15 (`pf:lem:shell`, Shells) | yes | yes | yes | None |
| A.11 Proof of Theorem 1 (`pf:sec:main`) | yes (in `theory.tex`) | yes | yes | None |
| A.12 Outline & setup (`pf:sec:joint`) | yes (N/A) | yes | yes | None |
| A.12 Lemma 16 (`pf:lem:tp`, Product conditioned on $\mathcal C$) | yes | yes | yes | None |
| A.12 Lemma 17 (`pf:lem:gap`, Separation of the true curves) | yes | yes | yes | None |
| A.12 Lemma 18 (`pf:lem:sup`, Supremum-norm concentration) | yes | yes | yes | None (see Note 2 below) |
| A.12 Proof of Theorem 2 (`thm:joint`) | yes (in `theory.tex`) | yes | yes | None |
| A.13 Proposition (`pf:prop:exprior`, Truncated Gamma prior) | yes | yes | yes | None |

---

## Full List of Issues

### Error

1. **Reversed integration order in justification of $f_j(0)$ — `paper/sections/appendix_theory.tex:297` (Lemma `pf:lem:qshift`, proof, "The density at zero")**
   - **Severity:** **error**
   - **Baseline (`855ccecc`, lines 233, 241):** Stated `so $g(0)=e^{\Lambda(\varrho)}$` (line 233) and `Hence $f_j(0)=(\lambda/2)g(0)/\Ql(B)\le c_K\lambda$` (line 241), without claiming an integration order.
   - **Rewrite (`appendix_theory.tex:297`):** `Define $g(t)=Q_{-j}\{\|A_{-j}v+ta_j\|_2\le\varrho\}$ for real $t$ and $\Lambda(s)=\log Q_{-j}\{\|A_{-j}v\|_2\le s\}$ for $s>0$, so that $g(0)=e^{\Lambda(\varrho)}$ and, integrating over the coordinate $j$ first, $f_j(0)=(\lambda/2)g(0)/\Ql(B)$.`
   - **Why it matters:** The phrase "integrating over the coordinate $j$ first" is mathematically wrong. The marginal density $f_j(t)$ of $w_j$ under $\Ql(\cdot\mid B)$ is obtained by integrating out the *other* $m-1$ coordinates $v$ (under $Q_{-j}$), leaving coordinate $j$ unintegrated: $f_j(t) = (\lambda/2)e^{-\lambda|t|}g(t)/\Ql(B)$, hence $f_j(0)=(\lambda/2)g(0)/\Ql(B)$. Integrating over coordinate $j$ first would eliminate $w_j$ rather than yield its marginal density. (The formula $f_j(0)=(\lambda/2)g(0)/\Ql(B)$ itself and the rest of the proof are unaffected; replacing "integrating over the coordinate $j$ first" with "integrating out the other coordinates" resolves the error completely.)

### Imprecise

2. **Misleading convexity claim for $A_2$ and mixing $\theta$/$\delta$ coordinates — `paper/sections/appendix_theory.tex:484` (Lemma `pf:lem:local`, lead-in)**
   - **Severity:** **imprecise**
   - **Baseline:** No lead-in paragraph before Lemma `pf:lem:local`.
   - **Rewrite (`appendix_theory.tex:484`):** `Part (a) says that the trends of $K_n$ are uniformly close to the truth, and part (b) that, on an event $\Omega_G$ of high probability, the numerator of the posterior outside $K_n$ is exponentially small for all the penalties $\lambda\ge\ell_n$ at once. The key to (b) is convexity: along the ray from the truth through $\delta$, the loss grows at least linearly beyond the boundary of $K_n$, where it is controlled by Lemma~\ref{pf:lem:conc}. The lower bound $\lambda\ge\ell_n$ is used for the trends that leave $K_n$ through their total variation...`
   - **Why it matters:** Two imprecisions in the new intuition paragraph:
     1. Convexity gives $\Lh(\delta)\ge t(\delta)\Lh(\hat\delta)$ for $t(\delta)>1$, which ensures linear *growth* only on $A_1$ (where $\Lh(\hat\delta)\ge\alpha_n>0$). On $A_2$, $\Lh(\hat\delta)$ is only bounded below by $-\alpha_n$ and may be negative, so convexity only prevents $\Lh(\delta)$ from *decreasing* faster than linearly ($\Lh(\delta)\ge-\alpha_n t(\delta)$).
     2. $K_n$ is a set of error vectors $\delta=\theta-\thetas$, not trends $\theta$, and the ray is from $0$ through $\delta$ (or from $\thetas$ through $\theta$), not "from the truth through $\delta$".

3. **Number of knots in $V_J$ stated as $J$ instead of $J'\le J$ — `paper/sections/appendix_theory.tex:214` (A.6, lead-in to Lemma `pf:lem:F`)**
   - **Severity:** **imprecise**
   - **Baseline:** No lead-in paragraph before Lemma `pf:lem:F` (A.1 line 58 defines $V_J$ as having $J'=\lfloor m/h\rfloor$ equally spaced knots).
   - **Rewrite (`appendix_theory.tex:214`):** `The next lemma shows that a discrete spline with $J$ equally spaced knots reproduces $s_j$ exactly, except on a window of at most $rh$ indices around $j$...`
   - **Why it matters:** With $h=\lceil m/J\rceil$, the number of knots of $V_J$ is $J'=\lfloor m/h\rfloor$, which can be strictly less than $J$ (e.g., $m=10, J=4$ gives $h=3, J'=3$). Saying "$J'$ equally spaced knots" or "at most $J$ equally spaced knots" matches A.1 (line 58) and the proof of Lemma `pf:lem:F`.

4. **Overstatement of where `\eqref{pf:eq:vol}` is used — `paper/sections/appendix_theory.tex:132` (Lemma `pf:lem:coord`, lead-in)**
   - **Severity:** **imprecise**
   - **Baseline:** No lead-in paragraph before Lemma `pf:lem:coord`.
   - **Rewrite (`appendix_theory.tex:132`):** `Its identity \eqref{pf:eq:vol} is how the flat coordinate is integrated out in every later bound: each time it contributes the volume of a ball of $\R^r$, and these volumes cancel between the numerator and the denominator.`
   - **Why it matters:** In Lemma `pf:lem:local`(b) ("mass of $A_1$", lines 512–514), the flat coordinate $c$ is integrated out directly via $\int_{\R^r} e^{-\gamma\|c-\bar c(u)\|_2}\,dc = r!V_r\gamma^{-r}$ rather than via `\eqref{pf:eq:vol}`, and in `\eqref{pf:eq:out}` only $V_r$ cancels while $(\sqrt x/2)^{-r}$ is bounded by $2^r$. Saying "in most later bounds" (or "in the denominator, localization, and shell bounds") is more accurate.

5. **"of order $x$" vs. "at most of order $x$" — `paper/sections/appendix_theory.tex:386` (Lemma `pf:lem:den`, lead-in)**
   - **Severity:** **imprecise**
   - **Baseline:** No lead-in paragraph before Lemma `pf:lem:den`.
   - **Rewrite (`appendix_theory.tex:386`):** `The radius $e_o$ is such that the small-ball exponent, the cost of the shift and the squared distance from the center to the truth are all of order $x=4ne_o^2$, uniformly over the window.`
   - **Why it matters:** These quantities are bounded *above* by multiples of $x$ ("at most of order $x$"), not necessarily $\asymp x$; e.g., when $\thetas\in\cP$, $u^*=u^\circ=0$, so the shift cost and distance from the center to the truth are $0$.

6. **Omission of $\langle t, u^*\rangle$ and "of order $1/J$" vs. "at most of order $1/J$" — `paper/sections/appendix_theory.tex:533` (A.10, opening paragraph)**
   - **Severity:** **imprecise**
   - **Baseline:** No opening paragraph before Lemma `pf:lem:score`.
   - **Rewrite (`appendix_theory.tex:533`):** `On a shell the score $\zeta$ enters through three quantities, all defined with a spline projector $P_J$: the norm of its coarse part $P_J\zeta$, and the supremum norm and the Euclidean norm of the vector $t=S^\top(I-P_J)\zeta$, which pairs its fine part with the differences. The event $\Omega_\zeta(J)$ of Appendix~\ref{pf:sec:notation} bounds the three, and the first lemma shows that it fails with probability of order $1/J$.`
   - **Why it matters:** On a shell, $\zeta$ also enters through $\langle t, u^*\rangle$ (bounded by $\xi$ in Lemma `pf:lem:shell` and controlled via $\Omega_o$ in A.11), and Lemma `pf:lem:score` gives an upper bound of order $1/J$ ("fails with probability at most of order $1/J$").

### Minor

7. **Forward difference wording for the $r$-th step — `paper/sections/appendix_theory.tex:156` (Lemma `pf:lem:coord`(a), proof)**
   - **Severity:** **minor**
   - **Baseline (`855ccecc`, line 149):** `Applying \eqref{pf:eq:pascal} $r$ times to $i\mapsto b_{r-1}(i-j-1)$ gives $\ind(i=j)$ for $1\le i,j\le m$`
   - **Rewrite (`appendix_theory.tex:156`):** `By \eqref{pf:eq:pascal}, one forward difference of $i\mapsto b_p(i-j-1)$ lowers $p$ by one. Applying this $r$ times to the column $s_j$, whose entries are $b_{r-1}(i-j-1)$, gives $(Ds_j)_i=\ind(i=j)$ for $1\le i,j\le m$.`
   - **Why it matters:** Wording only: the first $r-1$ differences lower $p$ from $r-1$ to $0$, and the $r$-th difference uses the $p=0$ identity of `\eqref{pf:eq:pascal}` ($b_0(t+1)-b_0(t)=\ind(t=-1)$).

8. **Asymmetric mention of the $n^{-1}$ factor — `paper/sections/appendix_theory.tex:326` (Lemma `pf:lem:bias`, lead-in)**
   - **Severity:** **minor**
   - **Baseline:** No lead-in paragraph before Lemma `pf:lem:bias`.
   - **Rewrite (`appendix_theory.tex:326`):** `the first term in its definition is the squared distance from the truth to a center $g$, and the second is, up to the factor $n^{-1}$, the cost $\lambda^2\|Dg\|_2^2$ of the shift to $g$.`
   - **Why it matters:** Wording only: the first term $n^{-1}\|\thetas-g\|_2^2$ is the squared *empirical* distance (also carrying $n^{-1}$), whereas only the second term mentions the factor $n^{-1}$.

---

## Verification Notes on Required Checkpoints

1. **Changed constant in Lemma `pf:lem:sb` (`appendix_theory.tex:262-272`):**
   - Verified: for $\gamma\sim N(0,1)$, the density on $[-1,1]$ is at least $(2\pi)^{-1/2}e^{-1/2}$, so $\pr(|\gamma|\le t)\ge 2t(2\pi)^{-1/2}e^{-1/2}=c_\gamma t$ for $0<t\le1$ and $\pr(|\gamma|\le t)\ge \pr(|\gamma|\le1)\ge c_\gamma$ for $t>1$, where $c_\gamma=\sqrt{2/\pi}\,e^{-1/2}\approx0.48394\in(0,1)$.
   - Since $c_\gamma>0.48$, $\beta_r=r+\log(\max\{1,\sqrt{2r-1}/2\}/c_\gamma)>0$ is strictly smaller than the baseline's $\beta_r$, and $C_{\rm sb}=\max\{\log(8/3)+\beta_r,\,6\beta_r(64c_F^2/(2r-1))^{1/(2r-1)}\}$ still depends only on $r$ and satisfies every downstream use (Lemma `pf:lem:den`, Appendix `pf:sec:main`, Lemma `pf:lem:sup`).
   - Verified that **no other constant** changed anywhere in A.1–A.13; in particular, $5/(4x)$, $64/(\fl^2 n\rho_n^2)$, $c_{\sup}$, and $c_{(j)}=\frac{5}{16}(\sigma_{0j}\kappa')^{1/(k+1)}+\frac{64}{(\sigma_{0j}\fl)^2}$ match `paper/sections/theory.tex` exactly.

2. **No weakening in Lemma `pf:lem:sup` (`appendix_theory.tex:759-791`):**
   - Verified: both the statement (`n^p\eta_n\to0$ for every $p>0$`) and the proof retain the full claim, including $n^{1/(2r)}=o(\alpha_n)$, $\alpha_n=o(n)$, $\alpha_n/\log n\to\infty$, $\sqrt n\rho_n/\alpha_n=4/(\fl\sqrt n\rho_n)\to0$, $\sqrt n\rho_n\le n$, and the resulting prefactor bounds $1$ and $(2n)^r$.

3. **Lemma `pf:lem:jc` citing Lemma `pf:lem:check`(a) without Assumptions A and B (`appendix_theory.tex:173, 353-384`):**
   - Verified: parts (a) and (c) of Lemma `pf:lem:check` are purely deterministic properties of $\rho_\tau(u)=\max\{\tau u,(\tau-1)u\}$ and $\ell_i(t)=\rho_\tau(Z_i-t)-\rho_\tau(Z_i)$, independent of the distribution of $y_i$. Moving this note from the proof of Lemma `pf:lem:jc` (baseline line 284) to the lead-in of Lemma `pf:lem:check` (rewrite line 173) is mathematically valid and preserves Lemma `pf:lem:check`'s statement verbatim.

4. **Dropped Lean/measure-theoretic housekeeping:**
   - Verified: the dropped Tonelli/Fubini/Borel-measurability remarks (A.1, A.4, A.5, A.8, A.9, A.10, A.11, A.12) and "is Pythagoras" (Lemma `pf:lem:coord`(c)) are genuinely elementary and covered by the standing sentence in A.1 (line 35), while every non-trivial justification (the boundedness $|\Lh(\delta)|\le\sqrt{C_2nx}$ in Lemma `pf:lem:jc`, the boundedness of $G_K$ in Lemma `pf:lem:conc`, the fixed-$y$ properness in A.12, and measurability Lemma `pf:lem:tp`(d)) is retained.

---

## Re-check (2026-12-09, after T1 fixes and reassembly)

- **File re-verified:** `paper/sections/appendix_theory.tex` (875 lines; A.12–A.13 unchanged at lines 650–875).
- **Label & reference audit:** All 51 baseline labels preserved, 7 added labels intact, 0 removed, 0 unresolved references, 0 inline `%` comments.

### Per-Item Status

| # | Original severity | Location (current) | Status | Verification |
|---|---|---|---|---|
| 1 | **error** | `appendix_theory.tex:293` (`pf:lem:qshift`) | **resolved** | Now reads *"integrating out the other coordinates, $f_j(t)=(\lambda/2)e^{-\lambda|t|}g(t)/\Ql(B)$; in particular $f_j(0)=(\lambda/2)g(0)/\Ql(B)$."* Integration order and marginal density formula are exact. |
| 2 | imprecise | `appendix_theory.tex:480` (`pf:lem:local` lead-in) | **resolved** | Distinguishes $\delta\in K_n$ from trends $\theta$, starts the ray at $0$, and claims linear growth only when leaving through the empirical norm ($A_1$) vs. at most linear decrease when leaving through TV ($A_2$). |
| 3 | imprecise | `appendix_theory.tex:214` (A.6 lead-in) | **resolved** | Now states *"the space $V_J$ of discrete splines, which has $J'\le J$ equally spaced knots"*, matching A.1 and Lemma `pf:lem:F`. |
| 4 | imprecise | `appendix_theory.tex:132` (`pf:lem:coord` lead-in) | **resolved** | Now states *"in most of the later bounds"* and *"the factor $V_r$ cancels between the numerator and the denominator."* |
| 5 | imprecise | `appendix_theory.tex:382` (`pf:lem:den` lead-in) | **resolved** | Now reads *"are all at most of order $x=4ne_o^2$"*. |
| 6 | imprecise | `appendix_theory.tex:529` (A.10 opening) | **resolved** | Now lists all four quantities (including $\langle t,u^*\rangle$, noting it is bounded in Appendix `pf:sec:main`) and states *"fails with probability at most of order $1/J$"*. |
| 7 | minor | `appendix_theory.tex:156` (`pf:lem:coord`(a)) | **resolved** | Explicitly separates $p\ge1$ (lowers $p$ by one) from $p=0$ (turns $b_0(i-j-1)$ into $\ind(i=j)$). |
| 8 | minor | `appendix_theory.tex:322` (`pf:lem:bias` lead-in) | **resolved** | Places *"up to the common factor $n^{-1}$"* ahead of both terms. |

### Re-inlined Displays Check

- **Lemma `pf:lem:sb` (`appendix_theory.tex:268`):** Re-inlined $K_\varrho\le1+6\{64c_F^2/(2r-1)\}^{1/(2r-1)}\{n^{r-1/2}/(\lambda\varrho)\}^{2/(2r-1)}$ is mathematically identical to both the prior displayed version and baseline `855ccecc` (line 220).
- **Lemma `pf:lem:shell` (`appendix_theory.tex:563`):** Re-inlined definitions $I_1=\int_{\mathcal E}e^{2\langle\zeta,\delta\rangle}\,d\nul$, $I_2=\int_{\mathcal E}e^{-2\Rh(\delta)}\,d\nul$, and $\Nl(\mathcal E)\le I_1^{1/2}I_2^{1/2}$ are mathematically identical to both the prior displayed version and baseline `855ccecc` (line 408).

### Final Overall Verdict: **PASS**

- **Remaining errors:** 0
- **Remaining imprecise:** 0
- **Remaining minor:** 0

The rewritten `paper/sections/appendix_theory.tex` is mathematically equivalent to the Lean-verified baseline `855ccecc` across all of A.1–A.13, Theorem 1, Theorem 2, and Proposition `pf:prop:exprior`.
