# T21-APPX-1 Round 2 council review — Neon (FIXES ONLY; owner rule T23)

**Scope:** FIXES ONLY against `rounds/R1/rulings.md` (X1–X20), `rounds/R2/MERGE_NOTES.md` (items 1–5), `rounds/R2/unification.md` (§§3–7), and `rounds/R2/merged.tex` (558 lines, 23 pp PDF). Verified via `git diff --no-index -U0` that every hunk between R1 and R2 `merged.tex` falls inside `unification.md` §4. All recomputations below were performed strictly by hand (no interpreter invoked). Blind to Fable and Astra R2 reviews. "r:N" = line of R2 `merged.tex`.

---

## 1. X1–X20 Rulings Table

| Fix | Ruling | Check summary (locations in R2 `merged.tex` and `unification.md`) |
|---|---|---|
| **X1** | **RESOLVED** | Prop. D12(a) second sentence (r:398, r:408), (c) last sentence with "$k \ge 1$" (r:400, r:408), (d) boundary CLT proof (r:401, r:410–414, tagged `[A]`, council claim A2), Gaussian example ($\mu_4 = 0.3672\varphi(z_\tau)$ vs $h_\tau = 0.3333\varphi(z_\tau)$, $0.14649$ vs $0.13298$ at r:416), open half-line label and removal from OPEN lists (r:416, r:527, `unification.md` §6), Table 2 caption (r:115), r:66, r:425, r:495, r:510 (with r:492 reverted per `MERGE_NOTES` item 2) all verified. |
| **X2** | **RESOLVED** | Lemma D5(e) statement, proof, and label (r:212–216, r:222, r:224, tagged `[A]`, council claim A1), all 22 mixed-normal Table 3 cells and 23 daggers (r:227, r:233–243), Remark D6 (r:252, r:254), summary sheet (r:61), OPEN list (r:527, `unification.md` §6), r:519, and W2–W3 (r:504–505) all comply. See minor display-precision claim **N1** on r:247 (no table entry or verdict affected). |
| **X3** | **RESOLVED** | Fallback definitions ($P, T, h_*, \tilde D, \tilde C, \tilde G, \tilde E$), recursion ($\tilde m_1, \tilde m_2, \tilde m_3$), and median values ($h_* \approx 0.480771$, $\tilde m_1 \approx 2.07999$, $\tilde m_2 \approx 13.8252$, $\tilde m_3 \approx 230.58 \le 230.6$) added at r:309–313 and propagated to Table 7 (r:469, r:471), C15 (r:549), C19 (r:553), and `unification.md` §6. |
| **X4** | **RESOLVED** | Fourth-derivative identity, bounds on $|F_{uxxx}|$ and $|F_{xxxx}|$, and $\tilde m_4$ formula added at r:477–488, tagged `[A]`, council claim A7; Table 7 (r:470) and OPEN lists (r:527, `unification.md` §6) updated to "sharp value OPEN" and "explicit … OPEN" removed; C21 added at r:555. |
| **X5** | **RESOLVED** | Table 2 last column rounded down (`0.1329`, `0.8865`, `0.9996`, `0.99990`, r:120–123); r:423 gives `0.88653...` and $64(10/3)^7 \approx 2.93 \times 10^5$; C11 (r:545) and `unification.md` §6 updated; r:128 verbatim on mean check loss $= 1$ and $1/\{1+3/(8n)+1/(8n^2)\} = 0.999625, 0.999906$. |
| **X6** | **RESOLVED** | $\sigma_{\rm or}(n)$ formula, $\sigma_{\rm or}(1000) = 0.133031$ (with `0.1330306` and `SF_SPEC.md:68` note), and $\sigma_{\rm or}(4000) = 0.132993$ applied verbatim at r:72, r:122, r:128, r:553, and `unification.md` §6. Rechecked row 3 of Table 2 at `0.13303064`: no other entry moves. |
| **X7** | **RESOLVED** | `804.3` $\to$ `804.4` at r:470, r:541 (C7), and `unification.md` §6. |
| **X8** | **RESOLVED** | `7232.4` $\to$ `7232.3` at r:281, r:540 (C6), and `unification.md` §6. |
| **X9** | **RESOLVED** | $K_{\rm G} = 0.36084\ldots \le 0.3609$ and $A_p(t)$ series with $\cosh$ derivation at r:391 (re-derived by hand: exact); C9 (r:543) updated to `0.34452, 0.36084, 0.36964` ($\le$ `0.3446, 0.3609, 0.3697`); "needs quadrature" / "OPEN" replaced by "not tabulated" at r:391, r:527, `unification.md` §6. |
| **X10** | **RESOLVED** | Non-coverage sentences in the appendix-ready summary paragraph (r:495) match the ruled wording verbatim. |
| **X11** | **RESOLVED** | Remark D6 (r:252) and W3 (r:505) state that all four close daggers stand (with the six-digit values) and delete the "may be dropped" text. |
| **X12** | **RESOLVED** | $\gamma_0 = 0.31342$ and the convex-minimum certificate added at r:171, r:185–189; Table 3 Beta $\fl$ cells at $\tau = 0.75, 0.90, 0.96, 0.97$ match printed entries (r:236, 238, 240, 241); all eight bounds at r:247 and four at r:140; Remark D6 (r:254), W3 (r:505), and C2 (r:536) updated. |
| **X13** | **RESOLVED** | Three hand values corrected at r:247 (`1.4185`, `0.5659`, `5.6515`) and r:535 (`0.89341`); r:140 lists the within-$10^{-4}$ cells with M1 cleaned and `(fix-introduced, X12)` tag; r:195 adds the rounding-rule parenthetical. |
| **X14** | **RESOLVED** | Ratio wording (`34` to `1.6 \times 10^4`, about `150`, within `3%`) applied verbatim at r:74 and `unification.md` §6. |
| **X15** | **RESOLVED** | `<=` forms at r:63, r:309, r:316; `approx` at r:522; `one may take v = ...` at r:403; exact limit range `9.488` to `45.197` at W5 (r:507) and C7 (r:541). |
| **X16** | **RESOLVED** | Beta primary level `b(\kappa) > c_\tau/\sigma_0` added at r:425 and Theorem 1 prior hypotheses ($\Lambda0, \Lambda1$) added at r:426 verbatim. |
| **X17** | **RESOLVED** | $D_0 = B_1 + 4C_DC_1'$ defined at r:86 with `PHASE_A_FINAL, Definition 1, def:Lambda` (verified directly against `PHASE_A_FINAL.tex:162–179`, per `MERGE_NOTES` item 1) and `e^{-(H+c)n}`; raw-unit dependence of $b(\kappa)$ on $\sigma_0$ added at r:425. |
| **X18** | **RESOLVED** | $H_M$ used for (M) at r:65 and r:495; disambiguation sentence for $\kappa$, $\kappa'$ and $k(t)$ added at r:138 (cross-references verified: §§3, 4, 7 and §§1, 4, 5.2). |
| **X19** | **RESOLVED** | W1 (r:503) adds "bounded and"; W6 (r:508) gives the upper-end crossing ranges (`u > 0.985, 0.960, 0.900`); r:519, C13 (r:547), and `unification.md` §6 give `u < 0.827`, `u < 0.442` with exact formula `u < {11 - \kappa/(-\log 0.9)}/10`. |
| **X20** | **RESOLVED** | Table 2 last row (r:124) and Lemma D4 label (`\PROVED; \sF.`, r:203) match the ruled text verbatim. |

---

## 2. Fix-Introduced Claims

### **N1 (fix-introduced)**
- **Location:** `rounds/R2/merged.tex`, line r:247 (X2 / C20, mixed-normal lower bounds list).
- **Claim:** The six-digit list of Lemma D5(e) lower bounds at r:247 ("evaluate to approximately $0.539499$, $0.410691$, $0.217875$, $0.164578$, $0.125030$, $0.103750$, $0.081230$, $0.057160$, $0.030916$") is slightly inaccurate in the sixth decimal place at five levels—most noticeably at the median ($a_\tau = 0.50$), where `0.539499` exceeds the exact value `0.5394967` (`0.539497` to six places) by $2.3 \times 10^{-6}$, and by $0.5\text{--}0.7 \times 10^{-6}$ at $a_\tau = 0.05, 0.04, 0.02, 0.01$ (`0.125029`, `0.103749`, `0.057159`, `0.030917`).
- **Evidence:** Direct hand Taylor expansion of $10\{\Phi(a + h_1) - \Phi(a)\}$ with $h_1 = \sqrt{1.84}/10 = 0.1356465997$: at $a = 0$,
  $$10\{\Phi(h_1) - \tfrac12\} = 10\varphi(0)\Bigl(h_1 - \frac{h_1^3}{6} + \frac{h_1^5}{40} - \frac{h_1^7}{336} + \cdots\Bigr) = 3.989422804 \times 0.1352317624 = 0.53949668.$$
  (Full nine-level recomputation is in Section 3 below.)
- **Severity:** **minor** (display-level only). The text explicitly says "approximately", every certified three-digit entry in Table 3 rounds down with margin $\ge 2.9 \times 10^{-5}$, and no Table 3 cell, dagger, or admissibility verdict changes.
- **Suggested fix:** Either update `0.539499` $\to$ `0.539497` (and the four 1-ulp sixth-digit entries to `0.125029`, `0.103749`, `0.057159`, `0.030917`), or print the nine lower bounds to five places (`0.53950, 0.41069, 0.21788, 0.16458, 0.12503, 0.10375, 0.08123, 0.05716, 0.03092`), matching the precision of the $\fu^*$ list immediately preceding it.

### Check of stale-restatement updates and H1 status lines (no claims)
- **Stale restatements (`unification.md` §3):** All seven updates (`r:536` C2, `r:541` C7, `r:545` C11, `r:553` C19, `r:252` Remark D6, `r:144` §3 opening, `r:436` Cor. D13 label) are internally consistent with the fixed body values and provenance tags (including `unification.md` §7 A1–A6).
- **H1 status lines (`r:52`, `r:533`) and H2 (`r:49`):** `r:49` correctly names Round 2; `r:52` and `r:533` cleanly separate R1-recomputed items (C1–C19, citing `rounds/R1/rulings.md` §3) from R2 fix-introduced items (X1, X2, X4, X12, C20–C21, and stale-restatement updates), consistent with `MERGE_NOTES.md` item 5 and with `r:252`, `r:504`.

---

## 3. Recompute Verdicts (by hand)

### X1 — Proposition D12(a), (c), (d) and Gaussian example (`r:398, 400–401, 408–414, 416`)
- **Verdict: checked-correct.**
- **D12(a) second sentence (`r:398, r:408`):** With $H\sigma_0 > \limsup_n \mu_n \ge 0$, $\delta = (H\sigma_0 - \limsup_n \mu_n)/2 > 0$, and $N_0$ chosen so $\mu_n \le \limsup_n \mu_n + \delta$ for $n \ge N_0$, we have $\epsilon_n = H\sigma_0 - \mu_n \ge \delta$. Chebyshev gives $\pr(\sum_i X_i > H\sigma_0 n) \le nv/(\epsilon_n n)^2 \le v/(\delta^2 n)$ for $n \ge N_0$, while $t_n = 1$ is trivial for $n < N_0$; verified against `PHASE_A_FINAL.tex:199` (Definition 3 admits $t_n \in [0,\infty)$ with $t_n \to 0$).
- **D12(c) last sentence (`r:400, r:408`):** At $\sigma_0 = 1$, for $n \ge N_0$, $v/(\delta^2 n) \le (v/\delta^2)n^{-1/(2r)} \le C_H n^{-1/(2r)}$ since $r = k+1 \ge 2$; for $1 \le n < N_0$, $C_H n^{-1/(2r)} \ge (N_0/n)^{1/(2r)} > 1$.
- **D12(d) boundary CLT (`r:401, r:410–414`):** Checked all four steps:
  1. $m(u) = \E\rho_\tau(\varepsilon_u - q_\tau(u))$ is $C^\infty[0,1]$ in all three families (polynomial in Gaussian; smooth in $b = 11-10u \in [1,11]$ in Beta; smooth via the implicit function theorem with $\partial_q F = f_u > 0$ in mixed normal). Right-endpoint Riemann error satisfies $|\mu_n - h_\tau| \le \sum_{i=1}^n \int_{(i-1)/n}^{i/n} (\sup|m'|)(i/n - u)\,du = \sup|m'|/(2n)$.
  2. $s^2(u) = \mathrm{Var}\,\rho_\tau(\varepsilon_u - q_\tau(u))$ is continuous on $[0,1]$ by dominated convergence (density bounded by $11$ on $[0,1]$ for Beta; Gaussian envelopes for Gaussian/mixed normal) and strictly positive everywhere (each $\varepsilon_u$ has a Lebesgue density while $\{x:\rho_\tau(x-q)=c\}$ has at most 2 points), so $B_n^2/n \to v_* = \int_0^1 s^2 > 0$.
  3. $\E|X_i - \E X_i|^3 \le 4(\E X_i^3 + (\E X_i)^3) \le 8\E X_i^3 \le 8\E|Z_i|^3 \le c_3 < \infty$ uniformly across $i, n$.
  4. Lyapunov ratio $\le nc_3/B_n^3 = O(n^{-1/2}) \to 0$, and shift $|n(h_\tau - \mu_n)/B_n| \le \sup|m'|/(2B_n) \to 0$; by continuity of $\Phi$, $\pr(\sum_i X_i > h_\tau n) \to 1 - \Phi(0) = \frac12$, refuting both (T) at $h_\tau/\sigma_0$ and (M) at $h_\tau$.
- **Gaussian example (`r:416`):** $\mu_n = \varphi(z_\tau)\{\frac13 + \frac{1}{8n} + \frac{1}{24n^2}\}$ (from $\frac{1}{4}(1 + \frac{1}{n^3}\sum_{i=1}^n i^2)$) decreases in $n$. At $k=2$ ($n \ge 4$), $\mu_4/\varphi(z_\tau) = \frac13 + \frac{1}{32} + \frac{1}{384} = \frac{47}{128} = 0.3671875 \approx 0.3672$ vs $1/3 \approx 0.3333$; at the median ($\varphi(0) = 0.39894228$), $\mu_4 = 0.1464866 \approx 0.14649$ vs $h_\tau = 0.1329808 \approx 0.13298$. Confirmed.

### X2 / C20 — Lemma D5(e), mixed-normal margins, Table 3 entries and 23 daggers (`r:212–216, 222, 227, 233–243, 247`)
- **Verdict: checked-correct on proof, all 9 $\fu^*$, all 22 Table 3 entries, all 23 daggers, and all admissibility verdicts; minor claim N1 on six-digit display of $\fl$ bounds at r:247.**
- **Proof (`r:222`):** For $T_u = \Phi^{-1} \circ F_u$, $T_u(q_\tau(u)) = z_\tau$ and $T_u'(x) = f_u(x)/h(F_u(x)) \in [\sqrt{1.84}, \sqrt{2}]$ by Lemma D4 with Lemma D5(a) ($\alpha = 1.84, \beta = 2$). Integrating from $q$ to $q + z$ and applying $\Phi$ gives the two-sided inequality for either sign of $z$, with equality on the right at $u = 1$ (a design point for every $n$, where $F_1 = N(-\delta,\varsigma^2)$ has $T_1' \equiv \sqrt{2}$). Symmetry $z_\tau = -a \le 0$, convexity of $\Phi$ on $(-\infty,0]$, and concavity on $[0,\infty)$ give $\fl^* \ge \{\Phi(a+\sqrt{1.84}L)-\Phi(a)\}/L$ for all $a \ge 0$, $\fu^* = \{\Phi(a)-\Phi(a-\sqrt{2}L)\}/L$ for $a \ge \sqrt{2}L$ (every non-median level, attained at $u=1, |z|=L$), and $\fu^* = 1/\sqrt{\pi}$ at $a = 0$. Airtight.
- **Hand recomputation of all 18 values** via 6-term Taylor series around $a = |z_\tau|$ with $h_2 = \sqrt{2}/10 = 0.14142136$ and $h_1 = \sqrt{1.84}/10 = 0.13564660$:

| $a_\tau$ | $\varphi(a)$ | $\fu^*$ (Neon) | r:247 $\fu^*$ | Table 3 $\fu$ | $\fl$ bound (Neon) | r:247 $\fl$ | Table 3 $\fl$ |
|---:|---:|---:|---:|---|---:|---:|---|
| $.50$ | $.3989423$ | $.564190$ | $.56419$ | `.565 (.565^a)` | `.539497` | `.539499` (**N1**) | `.539 (.540)` |
| $.25$ | $.3177766$ | $.469931$ | $.46993$ | `.470 (.470)` | `.410691` | `.410691` | `.410 (.411)` |
| $.10$ | $.1754983$ | $.271160$ | $.27116$ | `.272 (.271^\dagger)` | `.217875` | `.217875` | `.217 (.218)` |
| $.07$ | $.1342679$ | $.210414$ | $.21041$ | `.211 (.210^\dagger)` | `.164578` | `.164578` | `.164 (.165)` |
| $.05$ | $.1031356$ | $.163638$ | $.16364$ | `.164 (.164)` | `.125029` | `.125030` (**N1**) | `.125 (.125)` |
| $.04$ | $.0861738$ | $.137792$ | $.13779$ | `.138 (.138)` | `.103749` | `.103750` (**N1**) | `.103 (.104)` |
| $.03$ | $.0680420$ | $.109847$ | $.10985$ | `.110 (.110)` | `.081230` | `.081230` | `.081 (.081)` |
| $.02$ | $.0484181$ | $.079171$ | $.07917$ | `.080 (.079^\dagger)` | `.057159` | `.057160` (**N1**) | `.057 (.057)` |
| $.01$ | $.0266521$ | $.044471$ | $.04447$ | `.045 (.044^\dagger)` | `.030917` | `.030916` (**N1**) | `.030 (.031)` |

- **Dagger count (Table 3, `r:233–243`):** Gaussian $\fl$ (9) + Gaussian $\fu$ (4) + Beta $\fl$ (2) + Beta $\fu$ (4) + Mixed $\fu$ (4) = **23 daggers**, matching r:227 and W3 (r:505).

### X4 / C21 — Fourth-derivative identity and $\tilde m_4$ at $k = 3$ (`r:470, 477–488, 555`)
- **Verdict: checked-correct.**
- Differentiating $0 = F_x q''' + 3(F_{ux} + F_{xx} q')q'' + 3F_{uxx}q'^2 + F_{xxx}q'^3$ with $F_{uu} = F_{uux} = F_{uuxx} = 0$ yields:
  $$F_x q'''' = -4(F_{ux} + F_{xx}q')q''' - 3F_{xx}q''^2 - 12F_{uxx}q'q'' - 6F_{xxx}q'^2q'' - 4F_{uxxx}q'^3 - F_{xxxx}q'^4,$$
  verified term by term and independently on the test equations $(1+u)e^q = \tau$ and $e^q + u(q+1) = 1$.
- At $x = q_\tau(u)$, $|(x\pm\delta)/\varsigma| \le |z_\tau| + 2\eta = T$, giving $|F_{uxxx}| = \varsigma^{-3}|\varphi''(t_1)-\varphi''(t_2)| \le 2(1+T^2)P/\varsigma^3 = 2\tilde E$ and $|F_{xxxx}| = \varsigma^{-4}|u\varphi'''(t_1)+(1-u)\varphi'''(t_2)| \le (T^3+3T)P/\varsigma^4$ (since $|\varphi'''(t)| = |t^3 - 3t|\varphi(t) \le (T^3+3T)P$). Substituting $\tilde D, \tilde C, \tilde G, \tilde E, \tilde m_1, \tilde m_2, \tilde m_3$ and dividing by $h_* = \varphi(T)/\varsigma$ reproduces r:486 exactly.

### X12 — $\gamma_0 = 0.31342$ certificate and Beta $\fl$ cells (`r:140, 185–189, 236–243, 247`)
- **Verdict: checked-correct.**
- **Certificate (`r:185–189`):** $g(t) = k(t) - \gamma_0 t$ has $g''(t) = Le^t/(1-Le^t)^2 > 0$ on $(0, \log 10)$, with unique stationary point $Le^{t_0} = \gamma_0/(1+\gamma_0) \approx 0.23863 \in (0.1, 1)$. By hand from $\log 2, \log 3, \log 5$:
  - $\log(1+\gamma_0) = \log(4/3) + \log(1 - 0.014935) = 0.2876820725 - 0.0150476500 = \mathbf{0.27263442}$ (`0.2726344` at r:187, exact);
  - $\log(3.1342) = \log(25/8) + \log(1 + 0.002944) = 1.1394342832 + 0.0029396749 = 1.14237396$, so $t_0 = \log(3.1342) - \log(1.31342) = 0.86973954$, and $\gamma_0 t_0 = 0.31342 \times 0.86973954 = \mathbf{0.27259377}$ (`0.2725938` at r:187, exact);
  - Minimum $g(t_0) = 0.27263442 - 0.27259377 = 4.066 \times 10^{-5} \approx \mathbf{4.1 \times 10^{-5}} > 0$. Exact.
- **Four target Beta $\fl$ cells (and the other four at `r:247`)** via $10(1-\tau)\{1 - e^{-\gamma_0\kappa}\}$ with $\gamma_0 = 0.31342$:
  - $\tau = 0.75$: $0.8810167 \to \mathbf{0.881017} \ge 0.881$ (exact match; admissible);
  - $\tau = 0.90$: $0.5140630 \to \mathbf{0.514063} \ge 0.514$ (exact match; admissible);
  - $\tau = 0.96$: $0.2541462 \to \mathbf{0.254146} \ge 0.254$ (exact match; admissible);
  - $\tau = 0.97$: $0.2000413 \to \mathbf{0.200041} \ge 0.200$ (exact match; admissible);
  - Other four at r:247: $\tau = 0.93 \to 0.3958214$ (`0.395821`); $\tau = 0.95 \to 0.3044755$ (`0.304475`, safe-side); $\tau = 0.98 \to 0.1413134$ (`0.141313`); $\tau = 0.99 \to 0.0763865$ (`0.076387`). All confirmed.

---

## 4. Outside Scope (not a claim)

None.

---

## 5. Verdict

All 20 Round 1 fixes (X1–X20) are **RESOLVED**, and every fix-introduced proof, formula, certificate, table cell, dagger, stale restatement, and status line checks out by hand.
The only fix-introduced finding (**N1**, minor) is a $2.3 \times 10^{-6}$ sixth-digit discrepancy in the median mixed-normal lower bound (`0.539499` vs `0.539497`, plus four $\le 7\times 10^{-7}$ sixth-digit slips) in the prose list at r:247, which affects no Table 3 entry, dagger, or verdict.
**Ready for WD** (with optional 1-line cleanup of N1 at sign-off; no Round 3 needed).
