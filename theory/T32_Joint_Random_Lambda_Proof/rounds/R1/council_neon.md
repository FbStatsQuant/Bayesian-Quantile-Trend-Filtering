# T32 Round 1 Council Review — Neon (EXHAUSTIVE)

Reviewed: `theory/T32_Joint_Random_Lambda_Proof/rounds/R1/merged.tex` (16 pp) and `rounds/R1/unification.md`, against `paper/sections/` at `4257cdc`, `theory/T11_Random_Lambda/WRITEUP.tex` at `cf5d81e`, `writing/W16_Theorem1_Proof/THEOREM1_PROOF.tex` at `f2be79b`, `theory/T21_Natural_Prior/PHASE_A_FINAL.tex`, `theory/T31_Joint_Random_Lambda/FEASIBILITY.md`, both R1 proposals, `divergence_sol.md`, and `sweep.md`.

Scope rules checked (all pass): fixed $\sigma_{0j}$ only; Theorem~2 (lower-tail condition), learned $\sigma$, and faster rows excluded; T31 integrate-then-truncate route used throughout (no condition-then-mix); no "hard/soft floor" wording; no ALD-generated data assumption; all NEW claims marked PRE-REVIEW.

---

## Claims

### N1
- **location:** §4.3, proof of Lemma~\ref{lem:sup}, l.363 (`Denominator` paragraph).
- **claim:** The proof asserts "By the support condition $W'=W$". This is inaccurate: the support condition $G_n((0,\ell_n))=0$ yields the measure identity $G_n(W')=G_n(W)$ for a general window $W$, not the set equality $W'=W$; and for the specific window $W=[\lambda^*/q,\lambda^*]=[\ell_n,\kappa' n^{r-1/2}]$ in Lemma~\ref{lem:den} (l.319), $W'=W\cap[\ell_n,\infty)=W$ holds purely as a set identity without invoking the support condition.
- **evidence:** Compare l.319 ($W=[\ell_n,\kappa' n^{r-1/2}]\subset[\ell_n,\infty)$) and l.564 ("Support condition: to integrate Lemma~\ref{lem:local}(b) over $G_n$ in Lemma~\ref{lem:sup}, and Theorem~1") with l.363; W16 l.636 likewise notes explicitly that $W'=W$ holds as sets without invoking the support condition.
- **severity:** minor
- **suggested fix:** Replace "By the support condition $W'=W$" on l.363 with "Since $W=[\ell_n,\kappa' n^{r-1/2}]\subset[\ell_n,\infty)$, we have $W'=W$".

### N2
- **location:** §5, Lemma~\ref{lem:gap}, l.407 and l.409.
- **claim:** Lemma~\ref{lem:gap} states "with the constants $L>0$ and $\fu<\infty$", omitting "$0<$" on $\fu$. Read standalone (it assumes only Assumption~B, not Assumption~A), $\fu=0$ is allowed by l.407 and causes division by zero in $g_0=\min\{L,\min_{1\le j<J}(\tau_{j+1}-\tau_j)/\fu\}$ on l.409 (and $\fu<0$ would make $g_0<0$).
- **evidence:** Substituting $\fu=0$ into l.409 makes $(\tau_{j+1}-\tau_j)/\fu$ undefined. Both §2 (l.118) and the source statement `pf:lem:gap` (`paper/sections/appendix_theory.tex` at `4257cdc`, l.379) require $0<\fu<\infty$.
- **severity:** minor
- **suggested fix:** Change `$\fu<\infty$` on l.407 to `$0<\fu<\infty$` (and remove the corresponding wording-difference note in the status line on l.413).

### N3
- **location:** §6, constants table, rows `$\rho_n^2, T_n$` (l.508) and `$\alpha_{n,j}$` (l.515).
- **claim:** Both rows cite `\eqref{eq:consts}` as their source, but `\eqref{eq:consts}` (l.288–293) defines only $C_1, C_D, B, C_1'$. The quantities $\rho_n^2, T_n, \alpha_n$ are defined in the unnumbered display on l.295 immediately after `\eqref{eq:consts}`.
- **evidence:** Inspecting l.288–296: `\label{eq:consts}` covers only the `equation` block on l.288–293; l.295 is an unnumbered `\[ ... \]` display.
- **severity:** minor
- **suggested fix:** Either include l.295 inside `\eqref{eq:consts}`, assign l.295 its own equation label, or change the Source entries on l.508 and l.515 to `§\ref{sec:single} (after \eqref{eq:consts})`.

### N4
- **location:** §6, "The single-level constants, for information", l.531.
- **claim:** The text states "$C_I=C_0(\kappa')^{1/r}$, where $C_0$ is the sum of the five $O(1/x)$ terms of Step~7 and is not written in closed form there." In W16 Step~7 (l.696–702), the five terms are bounded by $O(1/x)$ with $x=4ne_o^2$, while $C_0$ is the constant in $C_0/(ne_o^2)$. Thus $C_0$ is one quarter of the sum of the five $1/x$-coefficients, not the sum of the five $O(1/x)$ terms themselves.
- **evidence:** In W16 l.696–702, the five terms $\pr(\Omega_E^c)+\pr(\Omega_G^c)+\pr(\Omega_o^c)+1/x+C_{\rm sh}/x$ are bounded by $(\tfrac{5}{4}+1+C_o+1+C_{\rm sh})/x = \tfrac{1}{4}(\tfrac{13}{4}+C_o+C_{\rm sh})/(ne_o^2)$ because $x=4ne_o^2$, giving $C_0=\tfrac{1}{4}(\tfrac{13}{4}+C_o+C_{\rm sh})$.
- **severity:** minor
- **suggested fix:** Reword l.531 to "where $C_0/(ne_o^2)$ bounds the sum of the five $O(1/x)$ terms of Step~7 (with $x=4ne_o^2$) and $C_0$ is not written in closed form there."

### N5
- **location:** §5, Theorem~J onset item (iv) (l.448); also §1 Summary (l.92), §4.4 Theorem~1 status (l.389), §6 table (l.520), and §8 check-list item~\ref{chk:tau} (l.582).
- **claim:** Theorem~J item (iv) leaves open a possible dependence of $n_{I,j}$ (and hence $n_0$) on each $\tau_j$ because the W16/T21 statement of Theorem~1 does not explicitly exclude $\tau$ from $n_I$. Direct verification of the proofs of Theorem~1 (support condition) in W16 (`f2be79b`) and T-11 (`cf5d81e`) confirms that $n_I$ is **free of $\tau$** and depends only on $(k,\Lo,\flo,\fuo,\Vbo,\kappa,\kappa',B_1,n_1)$. Therefore the levels $\tau_1,\dots,\tau_J$ enter $n_0$ only through the minimum spacing $\min_{j<J}(\tau_{j+1}-\tau_j)$ via $g_0$.
- **evidence:** In W16 Part~III (Steps~1–7, l.571–705), every threshold collected at l.704 — $2r+2$, $(\kappa')^2$, $r^r\le\kappa' n^{r-1/2}\le(n/2)^r$, $n_1$, $n_D(\kappa,r)$, $n_L(\kappa,r,\Lo,\flo,\fuo,\Vbo)$, RHS of `eq:out-Kn` $\le 1/x$, $J_o\le m$, $4C_1' n^{1/(2r)}\log(2n)/n\le\frac12$, $64/((\flo)^2 n\rho_n^2)\le 1/x$, and $4C_1' n^{1/(2r)}\le n$ — depends solely on $(k,\Lo,\flo,\fuo,\Vbo,\kappa,\kappa',B_1,n_1)$. Across all supporting lemmas in W16 (`lem:coord`, `lem:check`, `lem:F`, `lem:sb`, `lem:qshift`, `lem:smooth`, `lem:bias`, `lem:jc`, `lem:den`, `lem:width`, `lem:interp`, `lem:conc`, `lem:local`, `lem:score`, `lem:shell`), $\tau$ enters only via $\min(\tau,1-\tau)>0$ for finiteness of the properness bound (never in any constant or onset), $\mathrm{Var}(\zeta_i)=\tau(1-\tau)\le 1/4$, and interval length $1$ for $\zeta_i\in\{\tau-1,\tau\}$ (both $\tau$-free). In T-11 at `cf5d81e`, `thm:A` (l.325) lists no $\tau$ in $n_0$ outside the (L4b) branch, which `cor:A1`(a) (l.1773) does not use.
- **severity:** minor
- **suggested fix:** In the Theorem~1 status line (l.389), record that W16 l.704 and T-11 `thm:A` l.325 / `cor:A1`(a) l.1773 establish that $n_I$ depends only on $(k,\Lo,\flo,\fuo,\Vbo,\kappa,\kappa',B_1,n_1)$ and not on $\tau$; then delete the last two sentences of Theorem~J item (iv) (l.448) and remove the "possibly on each $\tau_j$" caveat in Summary (l.92) and Table (l.520).

### N6
- **location:** §5, Lemma~\ref{lem:cond}, status line (l.401).
- **claim:** Lemma~\ref{lem:cond} is marked `\EXI, adapted, \PROVED` without `\PRE`, whereas the header box (l.75) states "all are PRE-REVIEW" and the adaptation relies directly on the pre-review NEW Lemma~\ref{lem:tp}. (The attribution `EXISTING, adapted` from paper `pf:lem:cond` is itself appropriate.)
- **evidence:** Compare l.401 with l.75 ("all are PRE-REVIEW") and l.355 (where Lemma~\ref{lem:sup} includes `\PRE`).
- **severity:** minor
- **suggested fix:** Add `\PRE` to the status line of Lemma~\ref{lem:cond} on l.401.

---

## Independent-check table

| Check-list item | Status / Claim ID | Notes |
|---|---|---|
| 1. Level-specific $\kappa_j$ (`chk:kappaj`, Remark~\ref{rem:kappaj}) | `checked-correct` | Appropriately labelled OPEN / sketch only / not claimed. If promoted, replacing $\kappa$ by level-specific $\kappa_j$ (so $T_{n,j}, K_{n,j}, s_{n,j}, q_j, C_{D,j}, \eta_{n,j}, n_{D,j}, n_{L,j}, n_{S,j}$ and $M_{I,j}, C_{I,j}, n_{I,j}$ use $\kappa_j$, with $\max_j \sigma_{0j} s_{n,j}\le g_0/2$) goes through with $(\kappa_j)_{j\le J}$ replacing $\kappa$ in the dependence lists of $M, C, n_0$. |
| 2. Ordered-posterior sup-norm bound `cor:tv`(b) (`chk:tv`, Remark~\ref{rem:other}(i)) | `checked-correct` | Not claimed; both the TV identity $\sup_B|\PiC(B\mid y)-\Pot(B\mid y)|=\Pot(\cC^c\mid y)\le\sum_j\eta_{n,j}$ and the $2\sum_j\eta_{n,j}$ bound on $\PiC(\exists j:\|\theta_j-\ts_j\|_\infty>\sigma_{0j}s_n\mid y)$ on $\Omega$ are correct if restored. |
| 3. Density and properness remarks (`chk:density`, Lemma~\ref{lem:tp}(a), Remark~\ref{rem:other}(ii)) | `checked-correct` | Replacing pointwise finiteness off $\{D\theta=0\}$ by a.e.\ finiteness via $Z_j<\infty$ in Lemma~\ref{lem:tp}(a) is clean and sufficient; Remark~\ref{rem:other}(ii) on $n\le r$ and $\lambda=0$ is accurate and not claimed. |
| 4. Explicit envelope $\eta_n\le e^{-\alpha_n/4}$ (`chk:env`) | `checked-correct` | Dropped; Lemma~\ref{lem:sup} retains only $n^p\eta_n\to 0$, which is cleanly proved and sufficient. |
| 5. Penalty posterior and model remarks (`chk:tilt`, Remark~\ref{rem:other}(iii)–(iv)) | `checked-correct` | Not claimed; the penalty marginal density proportional to $\{\prod_j\int w_j\,d\theta\}\Pi^\otimes_\Lambda(\cC\mid y)$ is exact, the large-$\lambda$ fixed-penalty remark is honestly marked heuristic, and the non-product / renormalized-prior scope exclusions are accurate (noting that for the flat-on-$\ker D$ prior the prior mass of $\cC$ is infinite, so renormalizing on $\cC$ applies only to proper priors). |
| 6. Solved onset $n_b$ (`chk:nb`, Lemma~\ref{lem:eo} status) | `checked-correct` | \eqref{eq:nb} holds iff $n\ge\max\{2r+2,(r^r/\kappa')^{2/(2r-1)},4^r(\kappa')^2\}$: for $r\ge 2$, $4^r\ge 16>1$ makes $n\ge(\kappa')^2$ redundant once $n\ge 4^r(\kappa')^2$. |
| 7. Is Theorem~1's onset $n_I$ free of $\tau$? (`chk:tau`) | **N5** | Confirmed **free of $\tau$** from W16 l.704 and T-11 `thm:A` l.325 / `cor:A1`(a) l.1773; Theorem~J item~(iv) can drop its last two sentences. |
| 8. Label of Lemma~\ref{lem:cond} (`chk:label`) | **N6** | Attribution `EXISTING, adapted` (from paper `pf:lem:cond`, resting on NEW Lemma~\ref{lem:tp}) is right; add `\PRE` on l.401. |
| 9. The core, derived by both proposers (`chk:core`) | **N1**, **N2** | Lemma~\ref{lem:tp}, Proposition~\ref{prop:proper} (with $(\lambda/2)^m$ and Borel measurability), Lemma~\ref{lem:scale}, Lemma~\ref{lem:sup} ($\eta_n$, $c_S$, $s_n\to 0$, $n^p\eta_n\to 0$), and Theorem~J Steps~0–4 are mathematically sound; only minor slips N1 (l.363) and N2 (l.407). |
| 10. EXISTING inputs used as proved (`unification.md` §4 item 10 / `chk:core`) | `checked-correct` | T-11 `lem:den` (with `lem:jc`), T-11 `lem:bias`(b) via Lemma~\ref{lem:eo}, T-11 `lem:local`, and Theorem~1 (support condition) are faithfully restated without strengthening; the `lem:den` $m\ge 2$ erratum is covered by $n\ge 2r+2\ge r+2$. |

---

## Verdict

The proof of Theorem~J in `merged.tex` is mathematically sound and complete, with **0 fatal**, **0 major**, and **6 minor** findings (`N1`–`N6`).
Every core component — truncated-product identity, $(\lambda/2)^m$-preserving properness and measurability, uniform random-$\lambda$ supremum-norm localization, transfer/union-bound step, constants $(M,C)$, and scope discipline — passes exhaustive verification.
Accept pending the six minor edits (`N1`–`N6`), including tightening Theorem~J's onset item~(iv) once `N5` (confirming $n_I$ is $\tau$-free) is adopted.
