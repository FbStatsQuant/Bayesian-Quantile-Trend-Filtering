# W18 correctness review: Theorem J (paper Theorem 2) and its appendix proof

Reviewer: Fable 5.2 (independent correctness reviewer; drafted nothing in the paper), 2026-12-06.

- **Reviewed:** `paper/sections/theory.tex` (Sections 3.4, 3.5) and `paper/sections/appendix_theory.tex`
  (A.11, plus every part of A.1–A.10 that A.11 cites) at commit 807dcb0.
- **Against:** `theory/T32_Joint_Random_Lambda_Proof/FINAL.tex` (Corollary R, Theorem J and their lemmas) and
  `rounds/R2/check_astra.md`. `LEAD_LOG.md` was used as a map only.
- **Method:** every step was re-derived, not compared as text.
- **Not done:** no commit, no push, no R or Python. Only the two files above were edited.

## Result

- **Verdict: correct and faithful.** Theorem 2 is Corollary R in the paper's notation, and A.11 proves it.
- **Mathematical errors: 1, minor, fixed** (a wrong pointer in the closing paragraph of A.11; fix F6).
- **Fixes applied: 8** (4 in `theory.tex`, 4 in `appendix_theory.tex`). None changes a statement, a constant or a proof step.
- **GAPs: none.** No GAP box was added.
- **Build:** `latexmk -pdf` in `paper/`: 70 pages, 0 errors, 0 undefined references or citations, 0 multiply
  defined labels, 0 overfull boxes, 0 underfull boxes. The one remaining warning (`!h` changed to `!ht`) is the
  algorithm float of Section 2 and predates W18. Theorem 2 is still on p.15 and A.11 on pp.46–53.

## Per-item verdicts

### 1. Statement: PASS

Theorem 2 (`thm:joint`) equals Corollary R (`cor:raw`, FINAL.tex l.513–539).

| Element | Paper | Corollary R | Verdict |
|---|---|---|---|
| Prior of each $\lambda_j$ | one $G_n$ with ($\Lambda0$), ($\Lambda1$), support condition; constants $\kappa,\kappa',B_1,n_1$; $\ell_n=\kappa n^{(2k+1)/2}$; independent across levels | same, on the raw penalty | same |
| Scales | fixed $\sigma_{0j}>0$, may differ | same | same |
| Posterior | `eq:joint-post`, with $w_j$ carrying $\lambda^m$ | same with $(\lambda/2)^m$ | same: the factor $2^{-mJ}$ cancels in the ratio |
| Link to the model | marginal of `eq:joint_target` at $\sigma_j=\sigma_{0j}$, $\lambda_j\sim G_n$ | same | checked against `eq:posterior` in `methodology.tex`: integrating $z_j$ out at fixed $\sigma_j$ leaves $w_j$ times the prior of $\lambda_j$ |
| Loss, rate, tail | $\max_j\Delta_n^2$; $n^{-(2k+1)/(2k+2)}$; $n^{-1/(2k+2)}$ | $n^{-1+1/(2r)}$; $n^{-1/(2r)}$, $r=k+1$ | same |
| $c_j$ | $\tfrac5{16}(\sigma_{0j}\kappa')^{1/(k+1)}+64/(\sigma_{0j}\underline f)^2$ | $c_{S,j}$ | same |
| $M$, $C$ | $\max_jM_j$; $\sum_j(2C_j+c_j)$ | $\max_j\max\{\sigma_{0j},\sigma_{0j}^2\}M_{I,j}$; $\sum_j\{2C_{I,j}+c_{S,j}\}$ | same, by the reading below |
| Dependence | $M$, $C$ free of the levels; $n_0$ may depend on $n_1$ and depends on the levels only through $\min_{j<J}(\tau_{j+1}-\tau_j)$ | same | same |

**The lead's reading of $M_j$, $C_j$ (J2): correct.** Re-derivation through `pf:sec:reduction`:

1. Put $\tilde\kappa_j=\kappa\min_l\sigma_{0l}/\sigma_{0j}\le\kappa$. $G_n$ satisfies the three conditions with
   $(\tilde\kappa_j,\kappa',B_1,n_1)$: the support condition because $(0,\tilde\kappa_jn^{r-1/2})\subset(0,\ell_n)$;
   ($\Lambda1$) because the window only grows and $\kappa'\ge\tilde\kappa_j$; ($\Lambda0$) is unchanged.
   So Theorem 1 applies at level $\tau_j$ and scale $\sigma_{0j}$ with $\tilde\kappa_j$ in place of $\kappa$.
2. The reduction turns this into the scale-1 problem with margins
   $(L/\sigma_{0j},\sigma_{0j}\underline f,\sigma_{0j}\bar f,\bar V/\sigma_{0j})$ and prior constants
   $(\sigma_{0j}\tilde\kappa_j,\sigma_{0j}\kappa',B_1,n_1)=(\kappa_T,\sigma_{0j}\kappa',B_1,n_1)$.
   This is exactly the unit-scale problem that defines $M_{I,j}$, $C_{I,j}$ in Corollary R.
3. The reduction multiplies $M$ by $\max\{\sigma_0,\sigma_0^2\}$ and leaves $C$ and $n_0$ unchanged.
   Hence $M_j=\max\{\sigma_{0j},\sigma_{0j}^2\}M_{I,j}$ and $C_j=C_{I,j}$.

The reading is also robust. Theorem 1 is an existence statement, so "the constants of Theorem 1" means those
its proof constructs, as in T32. The proof of Theorem 2 uses only the bound
$\E\,\Pi_j(A_j\mid y)\le C_jn^{-1/(2r)}$ for $n\ge n_0^{(j)}$, so any admissible single-level triple would do;
only the claim that $n_0$ is free of the levels needs the choice made at the end of `pf:sec:main`.

### 2. Reduction step (Corollary R to Theorem J): PASS

First paragraph of the proof, re-derived:

- $G_{n,l}'$ (law of $\sigma_{0l}\lambda$) satisfies ($\Lambda0$).
- Support: $\sigma_{0l}\lambda\ge\sigma_{0l}\kappa n^{r-1/2}\ge\underline\kappa n^{r-1/2}$ almost surely.
- ($\Lambda1$): $\sigma_{0l}\kappa'\ge\sigma_{0l}\kappa\ge\underline\kappa$, and
  $[\underline\kappa,\sigma_{0l}\kappa']n^{r-1/2}\supset\sigma_{0l}\cdot[\ell_n,\kappa'n^{r-1/2}]$, so the mass is at
  least $\exp\{-B_1n^{1/(2r)}\}$ for $n\ge n_1$.
- Independence: each $\sigma_{0l}\lambda_l$ is a function of $\lambda_l$ alone.
- Consequence checked: in the rescaled problem $q=\sigma_{0l}\kappa'/\underline\kappa\ge1$ and
  $\lambda^*/q=\underline\kappa n^{r-1/2}$, so the window of `pf:sec:main` starts at the lower bound, as that proof needs.
- $T_n=4\sqrt n/\underline\kappa$, $K_n$ and $s_n$ are the same at every level.

### 3. New lemmas and proposition: PASS (all six)

| Paper | T32 | What I re-derived | Verdict |
|---|---|---|---|
| Lemma 16 (`pf:lem:ev`) | `lem:ev` | $\lambda^me^{-\lambda\|u\|_1}du=2^m\,dQ_\lambda$; $\sum_i\rho_{\tau_j}(y_i-\theta_i)\ge a_j\|c-N^\top(y-Su)\|_2$; $\int e^{-\gamma\|c\|_2}dc=r!V_r\gamma^{-r}$. The factor $2^m$ is right for the paper's $\lambda^m$ and cancels in every ratio. | PASS |
| Lemma 17 (`pf:lem:tp`) | `lem:tp` | (a) positivity, Borel, $0<\mathcal Z_j\le C_{{\rm ev},j}$, finiteness a.e.; (b) Tonelli and the product law; (c) the box $\prod_j\{j<\theta_{ij}<j+1\}\subset\mathcal C$ for the $\mathcal C$ of `eq:joint_order` (closed, weak inequalities). | PASS |
| Proposition 1 (`pf:prop:proper`) | `prop:proper` | (a) from Lemmas 16, 17; (b) measurability by Tonelli, $\mathcal C$ closed. | PASS |
| Lemma 18 (`pf:lem:cond`) | `lem:cond` | one line from `pf:eq:tp`. | PASS |
| Lemma 19 (`pf:lem:gap`) | `lem:gap` | continuity at $\theta^*_{ij}$ from B, $F(\theta^*_{ij})=\tau_j$, $d>0$, and $d\le L\Rightarrow\tau_{j+1}-\tau_j\le\bar fd$. Uses B at level $\tau_j$ only. | PASS |
| Lemma 20 (`pf:lem:sup`) | `lem:sup` | The conditions in $n_{\sup}$ are exactly those behind `pf:eq:eo`, `pf:eq:den`, `pf:eq:out`. Factor $2^r$: $(\sqrt x/2)^{-r}\le2^r$ for $x\ge1$. $\pr(\Omega_E^c)\le5/(4x)\le\tfrac5{16}\kappa'^{1/r}n^{-1/(2r)}$. $n\rho_n^2\ge n^{1/(2r)}$ since $2/(2r+1)\ge1/(2r)$ and $\log n\ge1$. Exponent of $\rho_n^{2r-2}T_n$ is $-(4r^2-8r+1)/(2(2r+1))$; at $r=3$ the leading term of $s_n$ is $n^{-13/70}(\log n)^{2/5}$. $n^p\eta_n\to0$. | PASS |
| Proof of Theorem 2 | Steps 0–4 and proof of `cor:raw` | scale conversion of the supremum-norm event; ordering from $\sigma_{0l}s_n\le g_0/2$; $\Pi^{\otimes}(\mathcal C^c\mid y)\le\sum_l\eta_{n,l}\le\tfrac12$ on $\Omega$; factor 2 in the transfer; inclusion $A_j/\sigma\subset\{\Delta_n^2>M^{(j)}\varepsilon_n^2\}$; the final sum. | PASS |

The lead's change of order (T32 Step 0(ii) moved into "Expectation") and the citation of `pf:eq:den`,
`pf:eq:out` in place of T32's re-derivation (J4) change nothing.

### 4. EXISTING inputs from A.1–A.10: PASS

| Input | What T32 uses | The paper's statement gives it? |
|---|---|---|
| `pf:lem:bias`(b), through `pf:eq:eo` | $\kappa'^{-1/r}n^{1/(2r)}\le ne_o^2\le C_1'n^{1/(2r)}$ under $n\ge2r+2$, $r^r\le\kappa'n^{r-1/2}\le(n/2)^r$; lower bound for all $n$ | Yes. Same conditions, same $C_1'$. $x\ge4$ needs $n\ge\kappa'^2$, which is in $n_{\sup}$. |
| `pf:lem:jc` | inside `pf:lem:den` only | Yes (more general). |
| `pf:lem:den` | $\lambda^*=\kappa'n^{r-1/2}$, $q=\kappa'/\kappa$, $n_D(\kappa,r)$, $\pr(\Omega_E^c)\le5/(4x)$ | Yes. Needs $ne_o^2\ge1$ and $n\ge n_D$; the $m\ge2$ erratum is already built into $n_D\ge r+2$. |
| `pf:lem:local` | (a) $\sup_{K_n}\|\delta\|_\infty\le s_n$; (b) the bound for **every** $\lambda\ge\ell_n$ on one event $\Omega_G$, $n_L(\kappa,r,L,\underline f,\bar f,\bar V)$ | Yes, identical, uniform in $\lambda\ge\ell_n$. $\Omega_G$ depends on the data and $K_n$ only. |
| `pf:eq:den`, `pf:eq:out` | W16 `eq:out-Kn` with exponent $(C_D+B_2)x$ | Yes, identical, including $2^r$. Range: $n\ge\max\{n_1,n_D,n_L,\kappa'^2\}$. |
| `pf:sec:reduction` | `lem:scale` and the constants $(\sigma_0\kappa,\sigma_0\kappa',B_1,n_1)$, margins, $\max\{\sigma_0,\sigma_0^2\}$ | Yes. |
| Theorem 1 | bound for the scale-1 problem with $(\underline\kappa,\sigma_{0l}\kappa',B_1,n_1)$, uniform over the class, $M$, $C$ free of $\tau$ | Yes. |
| $n_0$ of Theorem 1 free of $\tau$ | T32's T1–T11 | Yes. I went through every threshold listed at the end of `pf:sec:main` and inside `pf:lem:den` and `pf:lem:local`; none involves $\tau$ or the truth beyond $\bar V$. The four-ways sentence in A.11 matches T32 (Y1, Y2). |

### 5. The two renames in A.1–A.10: PASS

Checked with `git diff 807dcb0~1 807dcb0` on `appendix_theory.tex`. Outside A.11 exactly four lines changed.

- **$j\to j_n$** (`pf:sec:mix`, l.131): three tokens, all renamed. No Jacobian "$j$" remains. Every other $j$ in
  A.1–A.10 is an index.
- **$s_n\to\gamma_n$** (proof of the truncated Gamma proposition, l.809 and l.811): seven tokens, all renamed
  (the lead's log says six; the count is seven, nothing was missed). No $s_n$ remains outside A.11.
  $\gamma_n$ is used nowhere else in the appendix.
- The other two changed lines are the head paragraph and the closing sentence of A.12; both are correct.
- No other line of A.1–A.10 changed, so nothing else changed meaning.

### 6. Main-text claims: PASS, with four wording fixes

| Claim | Verdict |
|---|---|
| "Reduces to Theorem 1 at $J=1$" | **Accurate with the stated qualification.** See below. Wording fixed (F3). |
| Unequal scales | Correct: the conditions on $G_n$ survive a decrease of $\kappa$, so Theorem 1 applies with $\kappa\min_l\sigma_{0l}/\sigma_{0j}$; with equal scales this is $\kappa$. |
| Rate and tail comparison | Correct. Precision fix on what $c_j$ bounds (F2). |
| Proof sketch | Correct and matches A.11. |
| Shared penalty | Correct that it is not covered. "Not a truncated product" softened to "not, in general" (F4). |
| $\sigma$ note (Section 3.5) | Correct: both theorems are at fixed scales; neither covers a random $\sigma$. |
| Scope remark | Correct: $n^{-13/70}$ at $k=2$, dependence on small $\kappa$ and on the spacing. |

**$J=1$.** T32 states Theorem J for $J\ge2$ and is silent on $J=1$. The paper's sentence does not need T32:

- At $J=1$, `eq:joint_order` imposes no constraint, so $\mathcal C=\R^n$ and $\Pi_{\mathcal C}$ is `eq:post-random`.
  Hypotheses, loss, rate and order of the bound are then those of Theorem 1.
- $M=M_1$ with $\kappa\sigma_{01}/\sigma_{01}=\kappa$, so $M$ is Theorem 1's constant.
- The displayed $C$ gives $2C_j+c_j$ at $j=1$, larger than Theorem 1's, and `pf:eq:n0` adds
  $\sigma_{01}s_n\le L/2$ (with $g_0=L$, the minimum over an empty set of spacings) and $\eta_{n,1}\le\tfrac12$.
- I also checked that the proof of Theorem 2 goes through verbatim at $J=1$ (no step uses $J\ge2$), so the
  displayed bound is true there, only weaker than Theorem 1.

So "reduces to Theorem 1; only $C$ and $n_0$ differ" is accurate.

## Fixes applied

| # | File, location | Change | Reason |
|---|---|---|---|
| F1 | `theory.tex`, statement of Theorem 2 | "They depend only on ..." became "The constants $M$ and $C$ depend only on ..." | "They" followed a sentence about $M_j$, $C_j$; the dependence claim of Corollary R is about $M$ and $C$. |
| F2 | `theory.tex`, comparison paragraph | "the $c_j$, each of which bounds the probability ..." became "where $c_j\,n^{-1/(2k+2)}$ bounds the probability of an exceptional event of the data at level $j$" | $c_j$ is the constant of the bound, not the bound. |
| F3 | `theory.tex`, comparison paragraph, $J=1$ sentences | "$2C_1+c_1$ in place of the constant $C_1$ ..., and an $n_0$ with one more requirement" became "twice the constant $C$ of Theorem 1 plus the constant $c_j$ of the level, and the $n_0$ of the proof would carry additional requirements" | (i) $c_1$ is already the prior-mass constant of Section 3.2. (ii) The appendix names two added requirements, not one. (iii) The main text displays no expression for $n_0$. |
| F4 | `theory.tex`, Remark (Scope) | "is then not a truncated product" became "is then not, in general, a truncated product" | For a degenerate $G_n$ a shared penalty is also an independent one. |
| F5 | `appendix_theory.tex`, proof of Theorem 2, after `pf:eq:MC` | Added: "The subscript is the level: $M_l$ and $C_l$ are not the constants $M_1$ of (`pf:eq:M1`) and $C_1$ of Lemma `pf:lem:jc`." | In this appendix $M_1$ and $C_1$ already mean something else; at $l=1$ the symbols collide. |
| F6 | `appendix_theory.tex`, closing paragraph of A.11 | "the second of them is the only place where the spacing ... enters" became "the first of them, through $g_0$, ..." | **Error.** Of the last two conditions of `pf:eq:n0`, the spacing enters the first ($(\max_l\sigma_{0l})s_n\le g_0/2$), not the second ($\sum_l\eta_{n,l}\le\tfrac12$). |
| F7 | same paragraph | "the $c_l$, which bound the probabilities of the events $\Omega_l^c$" became "where $c_l\,n^{-1/(2r)}$ bounds the probability of $\Omega_l^c$" | Same as F2. |
| F8 | same paragraph | "$2C^{(1)}+c_1$ in place of $C^{(1)}$" became "$2C^{(l)}+c_l$ in place of $C^{(l)}$, with $l=1$" | $c_1$ is the constant of the truncated Gamma proposition in A.12. |

## GAPs

None.

## Notes for Theory and for the lead

1. **Notation, the lead's call.** The statement's families $M_j$, $C_j$, $c_j$ collide at $j=1$ with
   $M_1$ (`pf:eq:M1`), $C_1=\max\{\bar f/2,1/L\}$ and the prior-mass constant $c_1$ (Section 3.2, A.12).
   F3, F5 and F8 remove every explicit collision. A rename of the families would be cleaner, but it touches
   the statement, so I left it.
2. **"The constants of Theorem 1"** are existence constants, in the paper as in T32. See item 1: the proof needs
   only an admissible triple per level, with $n_0^{(l)}$ chosen as at the end of `pf:sec:main` for the
   level-freeness of $n_0$.
3. **$J=1$.** T32's proof of Theorem J holds verbatim at $J=1$. Theory could state Theorem J for $J\ge1$; the
   paper does not depend on it.
4. **$\eta_{n,1}\le\tfrac12$ at $J=1$.** If the threshold for `pf:eq:out` in Theorem 1 is taken as T32's T7
   ($4C_1'n^{1/(2r)}\eta_n\le1$), then $\eta_n\le\tfrac14$ already, and the only new requirement at $J=1$ is
   $\sigma_{01}s_n\le L/2$. The paper leaves that threshold unspecified, so "additional requirements" is the safe wording.
5. **Unequal scales (lead's question 2).** Following Corollary R is correct. The level-specific form is T32's
   unclaimed `rem:kappaj` and must not be used.
6. **$J\ge2$** is stated in the setting of Section 3.4, not inside the statement of Theorem 2. Theorem 1 relies
   on its section's setting in the same way, so I left it.

## Follow-up check (2026-12-06, after the HQ and TD rulings)

Checked the lead's uncommitted edits to `theory.tex` and `appendix_theory.tex` (`git diff d968d9e`).
Note: this follow-up supersedes item 6 ("Reduces at $J=1$") and fixes F3 and F8 above, whose text TD's ruling removed.

**Verdict: correct and consistent, after two small fixes.**

- **Statement.** "$J\ge2$" is in the statement. The dependence and uniformity sentences are in the statement,
  as in Theorem 1. The statement is now an existence statement with no formulas; it is still Corollary R once
  read with the paragraph that follows it.
- **Constants paragraph.** Display and definition of $M_j$, $C_j$, $c_j$ are unchanged and correct. See R1.
- **$J=1$ sentence.** TD's sentence is correct: at $J=1$, `eq:joint_order` imposes no constraint, `eq:joint-post`
  is `eq:post-random`, and Theorem 1 applies. It claims nothing about Theorem 2 at $J=1$.
- **Leftovers.** No remaining claim about $J=1$ constants or onset in either file, and no reference to the cut
  overview (searched both files for "J=1", "four steps", "overview", "reduces"). The only other "$J=1$" in the
  paper are about the sampler (`methodology.tex` l.213, `appendix_pmala.tex`) and are unaffected.
- **Flow of A.11.** Reads correctly without the overview. Nothing before Lemma 20 used $s_n$ or $g_0$ from the
  overview; each is defined where it is first used (Lemma 19, Lemma 20). The closing paragraph of A.11 is
  correct as it now ends.

| # | File, location | Change | Reason |
|---|---|---|---|
| R1 | `theory.tex`, paragraph after Theorem 2 | "The constants of Theorem 2 are" became "Theorem 2 holds with the constants" | The statement now only asserts that constants exist; the display gives values with which the bound holds, and $c_j$ is not a constant of the statement. |
| R2 | `appendix_theory.tex`, proof of Theorem 2, after `pf:eq:MC` | "In the notation of Theorem 2" became "In the notation of Section 3.4" (`sec:joint-result`) | $M_l$, $C_l$ are no longer in the statement; they are defined in the paragraph after it. |

**Build:** `latexmk -pdf` in `paper/`: 69 pages, 0 errors, 0 undefined references or citations, 0 overfull boxes.
The one warning (`!h` changed to `!ht`) predates W18. Nothing committed.
