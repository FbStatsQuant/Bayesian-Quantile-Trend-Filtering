# Paper Check Report (`neonP`) — W21 / T1 (Proof of Theorem 1)

Checked against `paper/sections/appendix_theory.tex` (lines 1–889), `paper/sections/theory.tex`, `writing/W21_Proof_Shortening/BRIEF.md`, `writing/W21_Proof_Shortening/COORDINATION.md`, `writing/W21_Proof_Shortening/T1/paper_proof.tex`, `writing/W21_Proof_Shortening/T1/PAPER_DIFF.md`, and `writing/W21_Proof_Shortening/T1/tools/notation_edit.py`. Also verified a full LaTeX build outside `paper/` via `tools/build_paper.sh ~/lean-build/w21/T1/paper/neonP` (`Output written on main.pdf (76 pages)`, `0` errors, `0` undefined references or citations).

**Summary:** 0 ERROR, 0 GAP, 4 NIT.

---

## Findings (most serious first)

1. **[NIT] `notation_edit.py` states that C4 is already agreed with T2, whereas C4 is still open in `COORDINATION.md`.**
   - **Place:** `writing/W21_Proof_Shortening/T1/tools/notation_edit.py`, line 4 (cf. `writing/W21_Proof_Shortening/COORDINATION.md`, line 84, and `writing/W21_Proof_Shortening/T1/PAPER_DIFF.md`, lines 41, 45, 53).
   - **What is wrong:** The docstring of `notation_edit.py` claims: `"Both edits are agreed with the T2 lead (COORDINATION.md, C3 and C4)"`. However, in `COORDINATION.md`, item C4 (which proposes edit N2/D4 and D6) is still marked `**Status:** open. T2's answer:` with no reply from T2 yet. `PAPER_DIFF.md` accurately marks D4, D6, and N2 as `"Proposed to T2 (C4, ...)"`. Under `BRIEF.md` (Ownership — Shared), shared notation edits require both leads to write `"agreed"` in `COORDINATION.md` before adoption.
   - **Evidence:** `notation_edit.py:4` vs. `COORDINATION.md:84` (`**Status:** open. T2's answer:` blank).
   - **Suggested fix:** Update `notation_edit.py:4` to `"N1 is agreed with the T2 lead (COORDINATION.md, C3); N2 is proposed to T2 (C4)."` until T2 records agreement under C4 (and obtain T2's sign-off on C4 before final integration).

2. **[NIT] Lemma `pf:lem:den` uses `A`, `B_\varrho`, and `\varphi` without a local pointer after Lemma `pf:lem:qshift` locally shadows `A`.**
   - **Place:** `writing/W21_Proof_Shortening/T1/paper_proof.tex`, lines 204–221 (cf. old `paper/sections/appendix_theory.tex`, line 341).
   - **What is wrong:** Edit D1 removed old line 341 (`Recall also $A=n^{-1/2}\Pp S$, $B_\varrho$ and $\varphi$ from Appendix~\ref{pf:sec:notation}.`) without adding a pointer inside Lemma `pf:lem:den`. The most recent use of `A` in the proof is Lemma `pf:lem:qshift` (line 132), where `A` is locally bound to `"any real matrix with columns a_1,\dots,a_m"`. In Lemma `pf:lem:den`, `A` reappears at line 216 (`\|A(u-u^\circ)\|_2 \le \varepsilon/2`), line 218 implicitly uses `\|A(u-u^\circ)\|_2 = \nn{\Pp S(u-u^\circ)}`, and `B_{\varepsilon/2}` appears at line 221 before line 221 states `Let $a_j=n^{-1/2}\Pp s_j$ be the columns of $A$`. While Appendix A.1 (line 67) fixes these symbols globally, removing the pointer right after the local rebinding in `pf:lem:qshift` makes line 216 slightly abrupt.
   - **Evidence:** `paper_proof.tex:132` rebinds `A`; `paper_proof.tex:216` uses `A` and `221` uses `B_{\varepsilon/2}` before `a_j = n^{-1/2}\Pp s_j` is stated mid-line at `221`.
   - **Suggested fix:** Add a brief pointer at line 205 or line 212, e.g., `"With $A=n^{-1/2}\Pp S$, $B_\varrho$ and $\varphi$ as in Appendix~\ref{pf:sec:notation}, ..."`.

3. **[NIT] `"as above"` in Lemma `pf:lem:qshift` now points to a cross-reference rather than an explicit definition.**
   - **Place:** `writing/W21_Proof_Shortening/T1/paper_proof.tex`, line 132 (cf. line 118 and old `paper/sections/appendix_theory.tex`, line 238).
   - **What is wrong:** Lemma `pf:lem:qshift` states: `"Let $A$ be any real matrix with columns $a_1,\dots,a_m$, and define $B_\varrho$ and $\varphi$ as above for this $A$."` In the original text, old line 238 wrote out `B_\varrho=\{u\in\R^m:\|Au\|_2\le\varrho\}` and `\varphi(\varrho)=-\log\Ql(B_\varrho)` immediately before Lemma `pf:lem:sb`. After D1 replaced old line 238 by a pointer in Lemma `pf:lem:sb` (line 118: `"Let $A=n^{-1/2}\Pp S$, $B_\varrho$ and $\varphi$ be as in Appendix~\ref{pf:sec:notation}"`), `"as above"` no longer points to a formula in the subsection.
   - **Evidence:** `paper_proof.tex:118` contains no formulas for `B_\varrho` or `\varphi`; `paper_proof.tex:132` still says `"as above"`.
   - **Suggested fix:** Change `"as above"` at `paper_proof.tex:132` to `"as in Appendix~\ref{pf:sec:notation}"`.

4. **[NIT] `PAPER_DIFF.md` omits one minor rewrite in `pf:sec:mix` (old line 202) and has small count/line-number slips in D1 and D2.**
   - **Place:** `writing/W21_Proof_Shortening/T1/PAPER_DIFF.md`, lines 17, 35, 37 (cf. `paper_proof.tex`, line 82, and old `paper/sections/appendix_theory.tex`, lines 156, 202, 279, 596, 600).
   - **What is wrong:**
     - (a) Old line 202 (`has a constant Jacobian; recall that $j_n>0$ is the absolute value of its determinant, which does not depend on $\lambda$. Then` $\to$ `has a constant Jacobian, whose determinant has the absolute value $j_n>0$ for every $\lambda$; so` at `paper_proof.tex:82`) is not listed in D1, D5, or the Lemma map row for A.5.
     - (b) D2 (`PAPER_DIFF.md:37`) states `"The three citations 'Lemma shell(b)' become 'Lemma shell'"`, whereas old `appendix_theory.tex` had **two** citations of `Lemma~\ref{pf:lem:shell}(b)` (lines 596 and 600; the other citation on line 600 and the one on line 104 already omitted `(b)`).
     - (c) D1 (`PAPER_DIFF.md:35`) lists old lines `154` and `275–278`; the actual touched lines are `154–156` (since `\bar c(u)=c^{*}-N^\top S(u-u^{*})` was removed from `\eqref{pf:eq:pyth}` on line 156) and `275–279` (since `and $C_s=1+r/g_r$.` was on line 279).
   - **Evidence:** Word-diff of `appendix_theory.tex:106-628` against `paper_proof.tex`, and regex search for `Lemma~\\ref\{pf:lem:shell\}(?:\([ab]\))?` in old `appendix_theory.tex` (hits: L104 `Lemma~\ref{pf:lem:shell}`, L596 `Lemma~\ref{pf:lem:shell}(b)`, L600 `Lemma~\ref{pf:lem:shell}`, L600 `Lemma~\ref{pf:lem:shell}(b)`).
   - **Suggested fix:** Add old line 202 to D1 (or mention it in the A.5 row), change `"three"` to `"two"` in D2, and update `154` $\to$ `154–156` and `275–278` $\to$ `275–279` in D1.

---

## Checked and Found Correct

### 1. Mathematics of every changed step

- **D2 (Lemma `pf:lem:shell`, `paper_proof.tex:350-377`).** Re-derived line by line:
  - Knight's identity (Lemma `pf:lem:check`(c)) gives $-\Lh(\delta) = \langle\zeta,\delta\rangle - \Rh(\delta)$ with $\Rh(\delta)\ge0$, and Cauchy--Schwarz in $L^2(\nul)$ gives $\Nl(\mathcal E) \le I_1^{1/2} I_2^{1/2}$ with $I_1 = \int_{\mathcal E} e^{2\langle\zeta,\delta\rangle}\,d\nul$, $I_2 = \int_{\mathcal E} e^{-2\Rh(\delta)}\,d\nul$.
  - Since $(I-P_J)N = 0$ (Lemma `pf:lem:F`), $\langle\zeta,\delta\rangle = \langle P_J\zeta,\delta\rangle + \langle t,u\rangle - \langle t,u^*\rangle$. On $\Omega \subset \Omega_\zeta(J)\cap\{|\langle t,u^*\rangle|\le\xi\}$ and $\mathcal E \subset \{\|\delta\|_2^2 \le 2ay_0\}$, $|\langle P_J\zeta,\delta\rangle| \le \sqrt{2(J+r)ay_0}$ and $|\langle t,u^*\rangle|\le\xi$.
  - By \eqref{pf:eq:pyth}, $\mathcal E \subset \{\|c-\bar c(u)\|_2 \le \sqrt{2ay_0}\}$; \eqref{pf:eq:vol} and the Laplace$(\lambda)$ MGF $(1-v^2/\lambda^2)^{-1}$ at $v=2t_j$ give $\int_{\mathcal E} e^{2\langle t,u\rangle}\,d\nul \le V_r(2ay_0)^{r/2}\prod_{j=1}^m (1-4t_j^2/\lambda^2)^{-1}$ whenever $4t_j^2<\lambda^2$. On $\Omega_\zeta(J)$, $4t_j^2/\lambda^2 \le 4c_F^2h^{2r-1}\log(2n)/\lambda^2 \le 1/2$ by hypothesis; using $-\log(1-z)\le 2z$ on $[0,1/2]$ and $\|t\|_2^2 \le c_F^2 m h^{2r-1}$ gives $\exp(8\|t\|_2^2/\lambda^2) \le e^{8\beta_J}$, yielding $I_1 \le \bar I_1 := V_r(2ay_0)^{r/2}\exp\{2\sqrt{2(J+r)ay_0} + 2\xi + 8\beta_J\}$ on $\Omega$.
  - On $\mathcal E$, $\|\delta\|_\infty \le s_0 \le \min\{L, 3\fl/(4\fu)\}$ and $\|\delta\|_2^2 > ay_0$, so Lemma `pf:lem:check`(d),(e) and independence give $\E e^{-2\Rh(\delta)} \le e^{-\Lm(\delta)} \le e^{-(\fl/2)ay_0}$; Tonelli and Lemma `pf:lem:coord`(c) give $\E I_2 \le V_r(2ay_0)^{r/2} e^{-(\fl/2)ay_0}$. Jensen gives $\E[\Nl(\mathcal E)\ind_\Omega] \le \bar I_1^{1/2}(\E I_2)^{1/2} = V_r(2ay_0)^{r/2}\exp\{-\frac{\fl}{4}ay_0 + \sqrt{2(J+r)ay_0} + \xi + 4\beta_J\}$.
  - **Match claim in `PAPER_DIFF.md`:** True (modulo the minor count slip "three" vs. "two" in Finding 4).

- **D3 (`A_0`, `\lambda_0`, `M_1`, `paper_proof.tex:392-400, 433-437`).** Re-derived line by line:
  - With $\ell_n = \kappa n^{r-1/2}$, $\lambda^* = \kappa' n^{r-1/2}$, $q = \kappa'/\kappa \ge 1$, and $n e_o^2 \ge \kappa'^{-1/r} n\en^2 > 0$: $n\ell_n^{-1/r} = \kappa^{-1/r} n\en^2 = q^{1/r}\kappa'^{-1/r}n\en^2 \le q\,n e_o^2 < 4q\,n e_o^2 = qx$. Raising $\ell_n^{-1/r} < qx/n$ to $2r > 0$ gives $\lambda^{-2} \le \ell_n^{-2} < (qx/n)^{2r}$ for all $\lambda \ge \ell_n$.
  - In the shell bound (line 435), with $m < n$, $h \le 512 n/(\fl^2 M_1 x)$, and $C_f = 4c_F^2(512/\fl^2)^{2r-1}$:
    $4\beta_{J_o} \le 4c_F^2 n \bigl(\frac{512n}{\fl^2 M_1 x}\bigr)^{2r-1}\bigl(\frac{qx}{n}\bigr)^{2r} = C_f q^{2r} M_1^{-(2r-1)} x$ (exponents: $n^{1+(2r-1)-2r}=n^0$, $x^{-(2r-1)+2r}=x^1$). By the third entry of \eqref{pf:eq:M1}, $M_1 \ge (C_f q^{2r})^{1/(2r-1)}$, so $4\beta_{J_o} \le x$. Dividing by $n$ and multiplying by $\log(2n)$ gives $4c_F^2 h^{2r-1}\log(2n)/\lambda^2 \le x\log(2n)/n \le 1/2$ once $4C_1' n^{1/(2r)}\log(2n) \le n/2$.
  - Confirmed that no step in the proof uses $A_0 \ge r$, $A_0 \ge 2$, or $A_0 \ge c_{\op}^{1/r}$; the first, second, and fourth entries of \eqref{pf:eq:M1} handle $J_o$, $c_{\op}\{128/(\fl^2 M_1)\}^r$, and $C_D+B_2+2+r$ independently. `M_1` depends only on $(k, L, \fl, \fu, \kappa, \kappa', B_1)$, and $M$ also on $\Vb$.
  - **Match claim in `PAPER_DIFF.md`:** True.

- **D4 (`pf:eq:uniform-proper` without `pf:eq:ratio`, `paper_proof.tex:32-35, 50-54`, and N2).** Re-derived line by line:
  - Since $\nul$ is the pushforward of $\mathrm{Leb}_r \otimes \Ql$ under $(c,u)\mapsto Nc+Su$ and $-\Lh(Nc+Su-\thetas) = \sum_i \rho_\tau(Z_i) - \sum_i \rho_\tau(y_i-(Nc+Su)_i)$, Tonelli's theorem gives $\Nl(\R^n) = \exp\{\sum_i\rho_\tau(Z_i)\}\int\!\int\exp\{-\sum_i\rho_\tau(y_i-(Nc+Su)_i)\}\,dc\,d\Ql(u)$ directly, with no Jacobian factor needed (since $\nul$ is defined as the pushforward, while the Jacobian $j_n^{-1}$ enters the Lebesgue density of $\nul$ in `pf:sec:mix` line 82, which is unchanged).
  - The bound $\rho_\tau(x) \ge a|x|$ ($a = \min\{\tau,1-\tau\}>0$), $\|y-Nc-Su\|_1 \ge \|P(y-Nc-Su)\|_2 = \|c-N^\top(y-Su)\|_2$, translation invariance of Lebesgue measure, $\Ql(\R^m)=1$, and strict positivity of the integrand yield \eqref{pf:eq:uniform-proper}.
  - **Match claim in `PAPER_DIFF.md`:** True.

- **D6 (Lemma `pf:lem:den` with `W`, `paper_proof.tex:204-240, 402`).** Re-derived line by line:
  - Under the added hypothesis $\lambda^*/q \ge \ell_n$, every $\lambda \in W = [\lambda^*/q, \lambda^*]$ satisfies $\lambda \ge \ell_n = \kappa n^{r-1/2}$, so $W \cap [\ell_n,\infty) = W$.
  - All constants and exponents in the proof ($\varepsilon = 2e_o$, $x = n\varepsilon^2 \ge 4$, $\|\delta\|_2^2 \le \frac54 x$, $\lambda\varepsilon \ge \kappa n^{r-1}$, $\delta_A \le n^{r-2} \le \lambda(\varepsilon/2)/2$ for $n\ge 4/\kappa$, $K \le \frac{8}{\kappa n} C_{\rm sb}\{1+(8\sqrt n/\kappa)^{2/(2r-1)}\} \to 0$, $c_K \le 2$ for $n\ge n_D(\kappa,r)\ge\max\{r+2,4/\kappa\}$, $n(2/(\lambda\varepsilon))^{2/(2r-1)} \le q^{2/(2r-1)} n\varepsilon^2/4 \le qx$, $2\lambda^2\|u^\circ\|_2^2 \le x/2$, $C_D = \frac54 C_1 + \frac32 + C_{\rm sb}(1+q)$, $\pr(\Omega_E^c)\le 5/(4x)$) hold identically with $W$ in place of $W'$.
  - In its sole application (`paper_proof.tex:402`), $\lambda^*/q = \ell_n$, so $\lambda^*/q \ge \ell_n$ holds without invoking the support condition (preserving `appendix_theory.tex:790`).
  - **Match claim in `PAPER_DIFF.md`:** True.

- **D7 (`pf:eq:Omegao` and `C_o`, `paper_proof.tex:424-427, 457`).** Re-derived line by line:
  - Lemma `pf:lem:score` at $J = J_o$ gives $\pr(\Omega_\zeta(J_o)^c) \le \frac{4}{9(J_o+r)} + \frac{1}{2n} + \frac{8r}{3J_o} \le (\frac49 + \frac{8r}{3})\frac{1}{J_o} + \frac{1}{2n}$, and Chebyshev gives $\pr(|\langle t,u^*\rangle|>x) \le \frac{1}{4x}$.
  - Using $J_o \ge (\fl^2/256)M_1 x$ (line 413) and, when $x \le n$, $\frac{1}{2n} \le \frac{1}{2x}$ (combining with $\frac{1}{4x}$ to give $\frac{3}{4x}$), we get $\pr(\Omega_o^c) \le C_o/x$ with $C_o = (\frac49 + \frac{8r}{3})\frac{256}{\fl^2 M_1} + \frac34$.
  - At line 461, the threshold $4C_1' n^{1/(2r)}\log(2n) \le n/2$ (together with $x \le 4C_1' n^{1/(2r)}$ and $\log(2n) > 1/2$ for $n\ge 1$) guarantees $x \le n$, and $C_o$ depends only on $(r, \fl, M_1)$, hence only on $(k, L, \fl, \fu, \kappa, \kappa', B_1)$.
  - **Match claim in `PAPER_DIFF.md`:** True.

### 2. Nothing lost

- Every removed `"Recall that ..."` definition in D1 is verified present in `paper/sections/appendix_theory.tex` lines 27–104:
  - $\delta, Z_i, \Lh, \Lm$ (lines 41–43); $\nn{v}$ (line 38); $\en^2, n\en^2$ (line 32); $\nul$ (line 48); $\Nl$ (line 58 / N2);
  - $b_p, S, s_j, \cP, N, P, \Pp, \Ql, V_r, j_n, u^*, c^*, \bar c(u)$ (line 48);
  - $F_i, \ell_i, m_i, \zeta_i, \zeta, C_1$ (line 45);
  - $h, J', V_J, P_J, t, \Omega_\zeta(J)$ (lines 63–66);
  - $A, B_\varrho, \varphi$ (line 67); $\mathbf G_w, \mathbf b, g_r, C_s$ (lines 68–71); $\bb_n^2$ (lines 72–75); $e_o^2, x$ (lines 75–79);
  - $K(\rho,T)$ (line 82); $\rho_n^2, T_n, K_n, \alpha_n, s_0$ (lines 83–86).
- All four non-repetitive facts preserved as claimed in D1: `h\le 2n/J` and `\dim V_J \le J+r` (line 95), proof that $g_r \in (0,1]$ (line 152), compactness/convexity/symmetry of $K(\rho,T)$ (line 245), and $K_n$ independent of $\lambda$ (line 284).
- Case-sensitive grep across all `paper/**/*.tex` and the assembled `appendix_theory.tex` confirms zero remaining uses of `\Pi_\lambda`, `pf:eq:post`, `pf:eq:ratio`, `\lambda_0`, `A_0` (in `appendix_theory.tex`; `appendix_pmala.tex` uses `A_0` for an unrelated Hessian matrix), `Balls and shells`, `pf:lem:shell}(a)`, `pf:lem:shell}(b)`, `six steps`, or `four parts`.
- Every removed remark (D5: old lines 206, 210, 442, 545; D2: old line 540 monotonicity sentence) is unused by any subsequent step. All other changes are accounted for in `PAPER_DIFF.md` except the minor wording trim on old line 202 (Finding 4).

### 3. References

- Automated check across the entire `paper/` tree and the assembled `appendix_theory.tex` (lines 1–105 with N1/N2 + `paper_proof.tex` + lines 629–889): zero missing labels, zero duplicate labels, and `build_paper.sh` reported `0` undefined references or citations. Only `pf:eq:ratio` (in lines 106–628) and `pf:eq:post` (in N2) were removed; neither is cited anywhere.
- Every citation from lines 643–889 (Theorem 2 proof and truncated Gamma prior) into lines 1–628 was checked at both ends:
  - `pf:sec:notation` (L645, L765): unchanged definitions for Theorem 2 and $\rho_n, T_n, K_n, \alpha_n$.
  - `pf:eq:uniform-proper` (L664): exact same display at `paper_proof.tex:33-35`.
  - `pf:sec:mix` (L673): still defines $j_n>0$ as the absolute value of the Jacobian determinant (`paper_proof.tex:82`).
  - `pf:lem:coord`(b) (L677, L681): still states the linear bijection $\theta=Nc+Su$ with constant Jacobian and proves $\sum_i \rho_\tau(y_i-\theta_i) \ge a\|c-N^\top(y-Su)\|_2$ (`paper_proof.tex:32, 50-52`).
  - `pf:eq:mix` (L765, L790), `pf:lem:interp` (L765), `pf:lem:den` (L765), `pf:lem:local` (L765, L788, L790, L797): all labels, constants ($C_I, C_D, n_D, \Omega_E, n_L, \Omega_G$), and the proof of $\rho_n^{2r-2}T_n \to 0$ match verbatim.
  - `pf:sec:main`, `pf:eq:eo`, `pf:eq:den`, `pf:eq:out`, `pf:eq:M1` (L765, L771, L788, L790, L795, L832): all labels, bounds ($4\kappa'^{-1/r}n^{1/(2r)} \le x \le 4C_1' n^{1/(2r)}$, $5/(4x)$, $64/(\fl^2 n\rho_n^2)$), and the conditions on $n$ defining $n_{\sup}$ match; `\eqref{pf:eq:den}` still does not use the support condition (`appendix_theory.tex:790`).
  - `pf:sec:reduction` (L807, L815, L832, L889) and `pf:lem:jc` (L832): unchanged verbatim.
- Citations in lines 1–105 (after N1 and N2) and inside `paper_proof.tex` all resolve to existing labels whose content matches the citing text.

### 4. BRIEF item 6 compliance

- **Theorem assumptions and statement:** Completely unchanged. `paper/sections/theory.tex` is untouched; Assumptions A and B, $V^*\le\Vb$, ($\Lambda0$), ($\Lambda1$), the support condition, fixed $\sigma_0 > 0$, and the constant dependencies of $M$, $C$, $n_0$ are identical.
- **Lemma statements:** Twelve of the fifteen lemmas are completely unchanged in statement. Three lemmas have narrow trims that no use depends on:
  - Lemma `pf:lem:coord`(b) drops the unused identity `\eqref{pf:eq:ratio}` for $\Pi_\lambda$; all uses (bijection, constant Jacobian, `\eqref{pf:eq:uniform-proper}`) are unchanged.
  - Lemma `pf:lem:den` adds the hypothesis $\lambda^*/q \ge \ell_n$ and replaces $W' = W \cap [\ell_n,\infty)$ by $W$ (dropping the remark `"Under the support condition, G_n(W')=G_n(W)"`); in its sole application (`paper_proof.tex:402`), $\lambda^*/q = \ell_n$, so no use is affected.
  - Lemma `pf:lem:shell` drops part (a) (bounding $\Nl$ on a ball and the $s=1$ MGF) and retains part (b) with identical hypotheses and bound; no use depends on part (a).
- **Chain of steps:** Identical to the current proof (reduction to $\sigma_0=1$, coordinates and check loss, mixture representation, spline approximation, small ball and quadratic shift, smoothed truth and bias functional, evidence and denominator, width/interpolation/concentration/localization, score events and shells, and final assembly).

### 5. Readability

- Zero leftover `"Recall"` occurrences in `paper_proof.tex` (verified by case-insensitive grep).
- Every modified sentence in `paper_proof.tex` and `notation_edit.py` parses cleanly.
- The only minor readability issues found are the dropped pointer to `A, B_\varrho, \varphi` in Lemma `pf:lem:den` and the stale `"as above"` in Lemma `pf:lem:qshift` (Findings 2 and 3).
