# W21 / T2 Paper Review — neonC

Target reviewed: `writing/W21_Proof_Shortening/T2/paper_proof.tex` (137 lines) and `writing/W21_Proof_Shortening/T2/PAPER_DIFF.md`, against `paper/sections/appendix_theory.tex` (lines 643–866 and supporting sections) and `paper/sections/theory.tex` (lines 103–146).

---

## 1. Verdict on A (Correct and complete): **Yes** (with one wording fix)

Every step of the shortened proof is mathematically sound, every constant agrees with `theory.tex` lines 123–142, and there are no mathematical errors or missing hypotheses in `paper_proof.tex`. One clause on line 4 is stated too weakly for the conclusion drawn from it (**should fix**), and adoption into `paper/` requires the two companion edits in `pf:sec:notation` already flagged in `PAPER_DIFF.md` §3 (**must fix at adoption**).

### Findings for A

1. **[Should fix] Line 4 — "for each $y$ and each $\lambda$" omits uniformity in $\lambda$.**
   - *Where:* `paper_proof.tex`, line 4: `the bound \eqref{pf:eq:uniform-proper} used there holds for each $y$ and each $\lambda$, so this needs only that $G_n$ is a probability distribution on $(0,\infty)$.`
   - *What is wrong:* Pointwise finiteness "for each $\lambda$" does not imply finiteness after integrating against an arbitrary probability distribution $G_n$ on $(0,\infty)$ (which has no moment assumption). What makes $0<\mathcal Z_j<\infty$ hold for every probability distribution $G_n$ on $(0,\infty)$—and what bridges the data-independence phrasing in Appendix `pf:sec:mix` when $y$ is fixed in Lemma `pf:lem:tp`(a)–(c)—is that \eqref{pf:eq:uniform-proper} bounds $\Nl(\R^n)$ **uniformly in $\lambda>0$** for each fixed $y$.
   - *Fix:* Replace `holds for each $y$ and each $\lambda$` with `holds for each $y$, uniformly in $\lambda>0$`.

2. **[Must fix at adoption, outside `paper_proof.tex`] Broken cross-references in `pf:sec:notation` if lines 643–866 are replaced alone.**
   - *Where:* `paper/sections/appendix_theory.tex`, line 35 (`Proposition~\ref{pf:prop:proper}`) and line 101 (`Lemma~\ref{pf:lem:ev}`, $C_{{\rm ev},j}$, $G_{n,l}'$, $M^{(l)}$, $C^{(l)}$).
   - *What is wrong:* `paper_proof.tex` removes those labels and symbols. (Verified by grep over all `.tex` files under `paper/`: no other file or line references any removed label or symbol.)
   - *Fix:* Apply both companion edits in `PAPER_DIFF.md` §3 (both are now agreed with T1 in `COORDINATION.md` C3 and C5).

3. **[Optional] Lines 69 & 82 — dependence of $n_{\sup}$ is not stated in Lemma `pf:lem:sup`.**
   - *Where:* `paper_proof.tex`, line 69 (statement of Lemma `pf:lem:sup`), line 82 (proof), and line 136 (Conclusion).
   - *What is wrong:* Line 69 states what $s_n$ and $\eta_n$ depend on, without mentioning $n_{\sup}$ or $\tau$-independence, whereas line 136 cites Lemma `pf:lem:sup` for the fact that $n_{\sup,l}$ depends only on the same constants and $n_1$ and not on $\tau_l$. This is already verifiable from the explicit definition of $n_{\sup}$ on line 65 together with Lemmas `pf:lem:den` ($n_D(\kappa,r)$) and `pf:lem:local` ($n_L(\kappa,r,L,\fl,\fu,\Vb)$), and it was equally implicit in the old proof (old lines 784, 863).
   - *Fix:* State the dependence of $n_{\sup}$ (and $\tau$-independence) in Lemma `pf:lem:sup`; exact text in §3 (Terseness item T2).

4. **[Optional] Lines 38–39 — two small implicit steps in the proof of Lemma `pf:lem:tp`(a)–(b).**
   - *Where:* Line 38 (`the integrand on the left is nonnegative and jointly Borel`) and line 39 (`whose right side lies in $(0,\infty)$ because each $\mathcal Z_j$ does`).
   - *What is wrong:* Line 38 uses that $\mathcal C$ is closed (hence $B\cap\mathcal C$ is Borel) before that fact is stated on line 41; line 39 omits `and $0<\Pi^{\otimes}(\mathcal C\mid y)\le 1$` (already established by part (a) and the previous sentence). Both are inherited verbatim from the old proof (lines 708, 713).
   - *Fix:* Mention `$\mathcal C$ is closed` in (a) and `and $0<\Pi^{\otimes}(\mathcal C\mid y)\le 1$` in (b); exact text in §3 (C2, T1).

5. **[Optional] Line 4 — order of identifying $\Pi_j$ and proving $0<\mathcal Z_j<\infty$.**
   - *Where:* `paper_proof.tex`, line 4, sentences 2 and 3.
   - *What is wrong:* Sentence 2 concludes that $\Pi_j(\cdot\mid y)$ equals the posterior \eqref{eq:post-random} one sentence before Sentence 3 establishes $0<\mathcal Z_j<\infty$ (same order as old lines 653 and 660).
   - *Fix:* State $0<\mathcal Z_j<\infty$ before `so $\Pi_j(\cdot\mid y)$ is...`; exact text in §3 (C1).

---

## 2. Verdict on B (Same proof under the same assumptions): **Yes**

No assumption of Theorem~\ref{thm:joint} is added, dropped, strengthened, or weakened, and the proof follows the exact same strategy and chain of steps (product conditioned on $\mathcal C$ $\to$ curve separation $\to$ single-level sup-norm concentration $\to$ Theorem~\ref{thm:contraction} per level $\to$ constants and onset $\to$ $\Pi^{\otimes}(\mathcal C\mid y)\ge 1/2$ on $\Omega_{\sup}$ $\to$ conditioning transfer $\to$ expectation and conclusion).

### Differences from the old proof (numbered findings)

1. **[Optional / note A1] Removal of Lemma `pf:lem:ev` and the explicit bound $C_{{\rm ev},j}$ (and the explicit product bound in old Proposition `pf:prop:proper`(a)).**
   - *Difference:* Old text proved $0<\int\Psi_j(\theta,\lambda)\,d\theta \le C_{{\rm ev},j}$ (uniform in both $\lambda$ and $y$) by repeating the coordinate substitution of Lemma `pf:lem:coord`(b) at scale $\sigma_{0j}$, then integrated over $G_n$ to get $0<\mathcal Z_j\le C_{{\rm ev},j}$ and $\mathcal Z_{\mathcal C}\le \prod_j C_{{\rm ev},j}$. New text cites Appendix `pf:sec:mix` at scale $\sigma_{0j}$ directly for $0<\mathcal Z_j<\infty$.
   - *Assessment:* Same underlying bound (\eqref{pf:eq:uniform-proper} + Appendix `pf:sec:reduction`). Subtlety: Appendix `pf:sec:mix` states data-independence of $G_n$, whereas Lemma `pf:lem:tp`(a)–(c) fixes $y$ and drops data-independence; mathematically \eqref{pf:eq:uniform-proper} does not use data-independence (or any law of $y$), so once Finding A1 ("uniformly in $\lambda>0$") is fixed, the citation is completely valid.
   - *Still needed in `paper/`?* **No.** Grep across `paper/` confirms `pf:lem:ev` and $C_{{\rm ev},j}$ appear nowhere outside lines 643–866 and notation line 101. Neither $C_{{\rm ev},j}$ nor $y$-uniformity of $\mathcal Z_j$ is used anywhere.

2. **[Optional] Merger of Proposition `pf:prop:proper` and Lemma `pf:lem:cond` into Lemma `pf:lem:tp`(b), (c), (d).**
   - *Difference:* Same hypotheses and conclusions (minus $\prod_j C_{{\rm ev},j}$). In part (d), Borel measurability of $y\mapsto\Pi_j(A\mid y)$ is obtained as the cylinder case $\Pi^{\otimes}(\theta_j\in A\mid y)$ rather than by a separate ratio $\int_A\bar\Psi_j/\mathcal Z_j$.
   - *Assessment:* Same Tonelli and conditioning arguments; no change in logic or assumptions.

3. **[Optional] Removal of `pf:eq:sn` and weakening of "$n^p\eta_n\to 0$ for every $p>0$" to "$\eta_n\to 0$" in Lemma `pf:lem:sup`.**
   - *Difference:* Old Lemma `pf:lem:sup` displayed the expanded formula \eqref{pf:eq:sn} for $s_n$, cited the *proof* of Lemma `pf:lem:local`(a) for $s_n\to 0$, and proved $n^p\eta_n\to 0$ for every $p>0$ (using $\alpha_n=o(n)$ and $\alpha_n/\log n\to\infty$). New Lemma `pf:lem:sup` drops \eqref{pf:eq:sn}, cites the *statement* of Lemma `pf:lem:local`(a) for $s_n\to 0$, weakens the helper claim to $\eta_n\to 0$, and adds explicit one-line justifications for the dependence of $s_n$ and $\eta_n$.
   - *Assessment:* Weakens only an internal helper lemma's unused extra conclusion; Theorem~\ref{thm:joint} and its proof chain are unchanged.
   - *Still needed in `paper/`?* **No.** Grep confirms `pf:eq:sn` is never cited outside old line 817, and only $\eta_{n,l}\to 0$ is used (for \eqref{pf:eq:n0}).

4. **[Optional] Commuting "decrease $\kappa$" with "rescale by $\sigma_{0l}$" (Step 1), and invoking Theorem~\ref{thm:contraction} directly at scale $\sigma_{0l}$ (Steps 3 & 7).**
   - *Difference:* Old proof rescaled first ($G_{n,l}'$ with $\sigma_{0l}\kappa$), then decreased $\sigma_{0l}\kappa$ to $\underline\kappa$, applied Theorem~\ref{thm:contraction} at $\sigma_0=1$ to get $M^{(l)}, C^{(l)}, n_0^{(l)}$, identified $M_{(l)}=\max\{\sigma_{0l},\sigma_{0l}^2\}M^{(l)}$ and $C_{(l)}=C^{(l)}$, and repeated the inequality $\Delta_n^2(\sigma v)\le \max\{\sigma,\sigma^2\}\Delta_n^2(v)$ in the Expectation step. New proof decreases $\kappa$ to $\underline\kappa/\sigma_{0l}$ first, applies Appendix `pf:sec:reduction` once to get the exact same rescaled problem $(\underline\kappa,\sigma_{0l}\kappa',B_1,n_1)$ for Lemma `pf:lem:sup`, and invokes Theorem~\ref{thm:contraction} directly at scale $\sigma_{0l}$ with $\underline\kappa/\sigma_{0l}$ in Steps 3 and 7.
   - *Assessment:* Same mathematical proof under the same assumptions. The two operations commute ($\sigma_{0l}(\underline\kappa/\sigma_{0l})=\underline\kappa$), and Theorem~\ref{thm:contraction} at scale $\sigma_{0l}$ is proved by Appendix `pf:sec:reduction`, so $M_{(l)}, C_{(l)}, n_0^{(l)}$ are identical to the old constants and match `theory.tex` lines 131–135 directly.

5. **[Optional] Removal of the closing comparison paragraph (old line 866).**
   - *Difference:* Old line 866 compared $M$, $C$, $n_0$ of Theorems 1 and 2 after `\end{proof}`.
   - *Still needed in `paper/`?* **No.** Every point in it is already stated in `theory.tex` lines 131–142 and in the Conclusion paragraph (line 136).

### Check of `PAPER_DIFF.md`

Every substantive row of `PAPER_DIFF.md` §1 accurately matches old to new. Minor bookkeeping notes (optional):
- Row 13 cites notation line 30 for "Orders and rate" (actually lines 31–32); Row 14 cites `theory.tex` l.110–112 and notation l.90 (actually `theory.tex` l.108–110 and notation l.89).
- §3(B) (line 85) says the line-35 edit is "not yet agreed with T1"; `COORDINATION.md` C5 now records T1's agreement.

---

## 3. List for C (Shorter still, and places that are too terse)

### Further cuts / merges without losing rigor (all rated **optional** unless tied to A1)

- **C1 (Line 4, saves ~12 words and also fixes A1 & A5 — should fix for A1):**
  Replace Sentences 2–3 of line 4:
  > By Tonelli's theorem, for Borel $A\subset\R^n$, $\int_A\bar \Psi_j(\theta)\,d\theta$ and $\mathcal Z_j$ are the two integrals of \eqref{eq:post-random} at the level $\tau_j$ and the scale $\sigma_{0j}$, so $\Pi_j(\cdot\mid y)$ is that posterior, the posterior of Theorem~\ref{thm:contraction} at that level; we call it the single-level posterior. By Appendix~\ref{pf:sec:mix} at the scale $\sigma_{0j}$, $0<\mathcal Z_j<\infty$ for every $y$; the bound \eqref{pf:eq:uniform-proper} used there holds for each $y$ and each $\lambda$, so this needs only that $G_n$ is a probability distribution on $(0,\infty)$.

  with:
  > By Tonelli's theorem, for Borel $A\subset\R^n$, $\int_A\bar \Psi_j(\theta)\,d\theta$ and $\mathcal Z_j$ are the two integrals of \eqref{eq:post-random} at level $\tau_j$ and scale $\sigma_{0j}$. By Appendix~\ref{pf:sec:mix} at scale $\sigma_{0j}$ (where \eqref{pf:eq:uniform-proper} holds for each $y$, uniformly in $\lambda>0$), $0<\mathcal Z_j<\infty$ for every $y$ and every probability distribution $G_n$ on $(0,\infty)$, so $\Pi_j(\cdot\mid y)$ is the single-level posterior \eqref{eq:post-random} of Theorem~\ref{thm:contraction}.

  *Why nothing is lost:* Keeps every citation and claim, fixes the missing uniformity in $\lambda$, and establishes $0<\mathcal Z_j<\infty$ before identifying the ratio $\Pi_j$.

- **C2 (Line 38, proof of Lemma `pf:lem:tp`(a), saves ~20 words and fixes A4 — optional):**
  Replace the final sentence of line 38:
  > For the first, the integrand on the left is nonnegative and jointly Borel in $(\Theta,\blambda)$, so Tonelli's theorem allows the integral over $\blambda$ to be taken first; for fixed $\Theta$, because $G_n^{\otimes}$ is a product measure and the integrand is a product of nonnegative functions of the single coordinates $\lambda_j$, that integral is $\prod_j\int \Psi_j(\theta_j,\lambda_j)\,G_n(d\lambda_j)=\prod_j\bar \Psi_j(\theta_j)$, an identity in $[0,\infty]$.

  with:
  > For the first, $\mathcal C$ is closed, so the integrand is nonnegative and jointly Borel in $(\Theta,\blambda)$; by Tonelli's theorem, integrating over the product measure $G_n^{\otimes}$ first turns $\prod_j\Psi_j(\theta_j,\lambda_j)$ into $\prod_j\int \Psi_j(\theta_j,\lambda_j)\,G_n(d\lambda_j)=\prod_j\bar \Psi_j(\theta_j)$ in $(0,\infty]$.

  *Why nothing is lost:* Keeps Tonelli, product measure, and coordinatewise factorization, while explicitly justifying Borel measurability of $\mathcal C$ and avoiding $0\cdot\infty$ ambiguity.

- **C3 (Line 34, closing sentence of Lemma `pf:lem:tp`, saves ~20 words — optional):**
  Replace line 34:
  > Thus the posterior of $\Theta$ under \eqref{pf:eq:joint} is the product of the $J$ single-level posteriors, conditioned on $\mathcal C$. The independence of the penalties is used in the first equality of \eqref{pf:eq:tonelli}; neither \textup{($\Lambda1$)} nor the support condition is used.

  with:
  > The independence of the penalties is used in the first equality of \eqref{pf:eq:tonelli}; neither \textup{($\Lambda1$)} nor the support condition is used.

  *Why nothing is lost:* The first sentence only paraphrases \eqref{pf:eq:tp} and repeats `theory.tex` line 116.

- **C4 (Lines 73–78, proof of Lemma `pf:lem:sup`, saves ~25 words and 1 display — optional):**
  Replace lines 73–78:
  > Let $n\ge n_{\sup}$ and $\mathcal A_n=\{\theta:\ \theta-\thetas\in K_n\}$, as in Appendix~\ref{pf:sec:main}. By Lemma~\ref{pf:lem:local}(a), $\|\theta-\thetas\|_\infty>s_n$ implies $\theta\notin\mathcal A_n$; this is the first inequality of \eqref{pf:eq:sup}.
  >
  > \emph{The posterior bound.} The conditions that define $n_{\sup}$ are those under which \eqref{pf:eq:eo}, \eqref{pf:eq:den} and \eqref{pf:eq:out} are derived in Appendix~\ref{pf:sec:main}. So \eqref{pf:eq:den} holds on $\Omega_E$, and \eqref{pf:eq:out}, the only one of the two that uses the support condition, holds on $\Omega_E\cap\Omega_G$. By \eqref{pf:eq:mix}, these two bounds and $x\le4C_1'n^{1/(2r)}$, which is \eqref{pf:eq:eo}, on $\Omega_E\cap\Omega_G$
  > \[
  > \Pi(\mathcal A_n^c\mid y)\le\frac1{d_n}\int G_n(d\lambda)\,\Nl(\mathcal A_n^c)\le\eta_n .
  > \]

  with:
  > Let $n\ge n_{\sup}$ and $\mathcal A_n=\{\theta:\ \theta-\thetas\in K_n\}$, as in Appendix~\ref{pf:sec:main}. By Lemma~\ref{pf:lem:local}(a), $\|\theta-\thetas\|_\infty>s_n$ implies $\theta\notin\mathcal A_n$, giving the first inequality of \eqref{pf:eq:sup}. Under $n\ge n_{\sup}$, the derivations of \eqref{pf:eq:eo}, \eqref{pf:eq:den} and \eqref{pf:eq:out} in Appendix~\ref{pf:sec:main} all apply, so \eqref{pf:eq:den} holds on $\Omega_E$ and \eqref{pf:eq:out} on $\Omega_E\cap\Omega_G$; by \eqref{pf:eq:mix} and $x\le4C_1'n^{1/(2r)}$ from \eqref{pf:eq:eo}, on $\Omega_E\cap\Omega_G$ we have $\Pi(\mathcal A_n^c\mid y)\le d_n^{-1}\int G_n(d\lambda)\,\Nl(\mathcal A_n^c)\le\eta_n$.

  *Why nothing is lost:* The dropped parenthetical (`the only one of the two that uses the support condition`) is unused since the lemma assumes the support condition; every equation citation and step remains intact.

- **C5 (Line 92, Step 2 "The supremum norm at each level", saves ~18 words — optional):**
  Replace the first sentence of line 92:
  > Apply Lemma~\ref{pf:lem:sup} to the rescaled problem of level $l$, with $(L,\fl,\fu,\Vb)$ replaced by $(L/\sigma_{0l},\sigma_{0l}\fl,\sigma_{0l}\fu,\Vb/\sigma_{0l})$ and $(\kappa,\kappa')$ by $(\underline\kappa,\sigma_{0l}\kappa')$.

  with:
  > Apply Lemma~\ref{pf:lem:sup} to the rescaled problem of level $l$.

  *Why nothing is lost:* Those exact rescaled constants were just defined two sentences earlier on line 90.

- **C6 (Lines 101–104, Step 3 "Theorem~\ref{thm:contraction} at each level", saves ~30 words and 1 display, and fixes a comma splice — optional):**
  Replace lines 101–104:
  > \emph{Theorem~\ref{thm:contraction} at each level.} By the first step, Theorem~\ref{thm:contraction} applies at the level $\tau_l$ and the scale $\sigma_{0l}$ with $\underline\kappa/\sigma_{0l}$ in place of $\kappa$; its proof at this scale is the reduction to the rescaled problem of level $l$. Let $M_{(l)}$, $C_{(l)}$ and $n_0^{(l)}$ be its constants; $M_{(l)}$ and $C_{(l)}$ are those of Section~\ref{sec:joint-result}. They depend only on $k$, $L$, $\fl$, $\fu$, $\Vb$, $\sigma_{0l}$, $\underline\kappa/\sigma_{0l}$, $\kappa'$ and $B_1$, $n_0^{(l)}$ depends also on $n_1$, and none of the three depends on $\tau_l$. For $n\ge n_0^{(l)}$,
  > \[
  > \E\,\Pi_l\bigl(\theta:\ \Delta_n^2(\theta-\thetas_l)>M_{(l)}\en^2\bigm|y\bigr)\le C_{(l)}\,n^{-1/(2r)} .
  > \]

  with:
  > \emph{Theorem~\ref{thm:contraction} at each level.} By the first step, Theorem~\ref{thm:contraction} applies at level $\tau_l$ and scale $\sigma_{0l}$ with $\underline\kappa/\sigma_{0l}$ in place of $\kappa$, yielding constants $M_{(l)}$, $C_{(l)}$ (those of Section~\ref{sec:joint-result}) and $n_0^{(l)}$. They depend only on $k$, $L$, $\fl$, $\fu$, $\Vb$, $\sigma_{0l}$, $\underline\kappa/\sigma_{0l}$, $\kappa'$ and $B_1$; $n_0^{(l)}$ depends also on $n_1$, and none depends on $\tau_l$.

  *Why nothing is lost:* The removed clause (`its proof at this scale...`) is commentary rather than a needed step, the removed display merely copies Theorem~\ref{thm:contraction}'s statement and is already written out in the Expectation step (line 131), and replacing the comma before `$n_0^{(l)}$` with a semicolon fixes a comma splice.

- **C7 (Line 114, Step 4 "Constants", saves 8 words — optional):**
  Replace:
  > By a union bound, which needs no independence between the events $\Omega_{\sup,l}$, $\pr(\Omega_{\sup}^c)\le\sum_lc_{(l)}\,n^{-1/(2r)}$.

  with:
  > By a union bound, $\pr(\Omega_{\sup}^c)\le\sum_lc_{(l)}\,n^{-1/(2r)}$.

  *Why nothing is lost:* A union bound never requires independence.

- **C8 (Line 136, Step 8 "Conclusion", saves ~45 words — optional):**
  Replace line 136:
  > \emph{Conclusion.} The set $U$ is the event that $\Delta_n^2(\theta_j-\thetas_j)>M\en^2$ for at least one $j$, that is, that the maximum over $j$ exceeds $M\en^2$. Since $\en^2=n^{-(2k+1)/(2k+2)}$ and $2r=2k+2$, the last display is the bound of the theorem. Every constant comes from Theorem~\ref{thm:contraction} and Lemma~\ref{pf:lem:sup} at the $J$ levels, and those depend on the law of $y$ only through $(L,\fl,\fu,\Vb)$; so the bound is uniform over the class. By \eqref{pf:eq:MC}, $M$ and $C$ depend only on $k$, $J$, $(L,\fl,\fu,\Vb)$, $\kappa$, $\kappa'$, $B_1$ and $\sigma_{01},\dots,\sigma_{0J}$, and not on the levels. The integer $n_0$ is determined by \eqref{pf:eq:n0}. The sequences $s_n$ and $\eta_{n,l}$ and the thresholds $n_{\sup,l}$ and $n_0^{(l)}$ depend only on the same constants and on $n_1$, and not on the levels; so the levels enter $n_0$ only through $g_0$, that is, through their smallest spacing $\min_{j<J}(\tau_{j+1}-\tau_j)$.

  with:
  > \emph{Conclusion.} Since $U=\{\Theta:\ \max_{1\le j\le J}\Delta_n^2(\theta_j-\thetas_j)>M\en^2\}$, $\en^2=n^{-(2k+1)/(2k+2)}$ and $2r=2k+2$, the last display is the bound of Theorem~\ref{thm:joint}. By \eqref{pf:eq:MC}, Theorem~\ref{thm:contraction} and Lemma~\ref{pf:lem:sup}, $M$ and $C$ depend only on $k$, $J$, $L$, $\fl$, $\fu$, $\Vb$, $\sigma_{01},\dots,\sigma_{0J}$, $\kappa$, $\kappa'$ and $B_1$, and not on $\tau_1,\dots,\tau_J$. In \eqref{pf:eq:n0}, $s_n$, $\eta_{n,l}$, $n_{\sup,l}$ and $n_0^{(l)}$ depend only on the same constants and on $n_1$, so the levels enter $n_0$ only through $g_0$, hence through $\min_{j<J}(\tau_{j+1}-\tau_j)$. Since none of $M$, $C$ and $n_0$ depends on the law of $y$ beyond $(L,\fl,\fu,\Vb)$, the bound is uniform over the class.

  *Why nothing is lost:* Removes the double paraphrase of $U$ and the repeated dependence list while keeping every dependence claim and explicitly tying uniformity to all three of $M$, $C$, $n_0$.

### Places that are slightly too terse (with text to add)

- **T1 (Line 39, proof of Lemma `pf:lem:tp`(b) — optional):**
  Replace `whose right side lies in $(0,\infty)$ because each $\mathcal Z_j$ does;` with `whose right side lies in $(0,\infty)$ because each $\mathcal Z_j$ does and $0<\Pi^{\otimes}(\mathcal C\mid y)\le 1$;`.

- **T2 (Lines 69 & 82, Lemma `pf:lem:sup` — optional):**
  On line 69, replace:
  > The sequence $s_n$ depends only on $\kappa$ and $r$, and $\eta_n$ only on $r$, $L$, $\fl$, $\fu$, $\Vb$, $\kappa$, $\kappa'$ and $B_1$.

  with:
  > The sequence $s_n$ depends only on $\kappa$ and $r$, $\eta_n$ only on $r$, $L$, $\fl$, $\fu$, $\Vb$, $\kappa$, $\kappa'$ and $B_1$, and $n_{\sup}$ only on these constants and $n_1$; none depends on $\tau$.

  And at the end of line 82, add:
  > Since $n_D$ and $n_L$ depend only on $(\kappa,r)$ and $(\kappa,r,L,\fl,\fu,\Vb)$ (Lemmas~\ref{pf:lem:den} and~\ref{pf:lem:local}), this also gives the dependence of $n_{\sup}$.

- **T3 (Line 4 — should fix, already in A1/C1):**
  Add `uniformly in $\lambda>0$` in place of `and each $\lambda$`.

---

## 4. Verification provenance

- **Verified directly against the cited source text:**
  - `writing/W21_Proof_Shortening/BRIEF.md` ("What is fixed" and item 6).
  - `paper/sections/theory.tex` lines 1–153 (in particular \eqref{eq:post-random}, Assumptions~\ref{ass:A}–\ref{ass:B}, ($\Lambda0$)–($\Lambda1$) and support condition, Theorem~\ref{thm:contraction}, \eqref{eq:joint-post}, Theorem~\ref{thm:joint}, and the constants paragraph lines 131–146).
  - `paper/sections/methodology.tex` lines 180–205 (definition of $\mathcal C$ in \eqref{eq:joint_order}).
  - `paper/sections/appendix_theory.tex`: notation (lines 27–104), reduction to $\sigma_0=1$ (line 131), Lemma `pf:lem:coord` and \eqref{pf:eq:uniform-proper} (lines 141–174), mixture section `pf:sec:mix` (lines 200–210), Lemma `pf:lem:bias` (lines 295–313), Lemma `pf:lem:den` (lines 343–380), Lemma `pf:lem:interp` (lines 396–404), Lemma `pf:lem:local` (lines 429–479), proof of Theorem~\ref{thm:contraction} (lines 543–629, including \eqref{pf:eq:eo}, \eqref{pf:eq:M1}, \eqref{pf:eq:den}, \eqref{pf:eq:out}), and the full old proof of Theorem~\ref{thm:joint} (lines 643–866).
  - `writing/W21_Proof_Shortening/COORDINATION.md` (C1–C5, including T1's agreement to C3, C4, C5).
  - Full-repo grep across `paper/**/*.tex` for all removed labels and symbols (`pf:lem:ev`, `pf:prop:proper`, `pf:lem:cond`, `pf:eq:sn`, `C_{{\rm ev}`, `G_{n,l}'`, `M^{(l)}`, `C^{(l)}`).
- **Read only (not independently verified):**
  - `T1/paper_proof.tex` line numbers cited in `PAPER_DIFF.md` §4 (relied on `COORDINATION.md` C5 for T1's commitment to keep those two facts).
  - Word/character/page counts and LaTeX compilation results in `PAPER_DIFF.md` §5 (not re-run or re-compiled).
