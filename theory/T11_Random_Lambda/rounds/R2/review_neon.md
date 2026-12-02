# T-11 · Round R2 · Independent Review (Neon)

**Document reviewed:** `theory/T11_Random_Lambda/rounds/R2/base/WRITEUP_671e0c6.tex` (frozen copy).  
**Scope:** Priority 1 (all new/changed statements and proofs since R1: `prop:L2nn`, `prop:P12`, `cor:A1`(b), `cor:A2`, `cor:A2P4`, `lem:grow`, `par:hq3`), Priority 2 (changed parts of the R1 core subset and verification of R1 Fixes 1–7), Priority 3 (framing honesty in §1 Summary, §1 Claim Table, §5 `sec:g1g2`, §5.6 `sec:pairing`, and §3.10 `sec:changes`). No R or Python was run; all checks are by hand.

---

## Numbered Claims

### 1. Missing factor $\sigma_0^{-1/r}$ in the original-coordinate rate threshold of `cor:A2P4` (and coordinate slip in its proof)

- **Location:** `cor:A2P4` label, §3.8 (`sec:notimpl`), line 704; and Proof of Corollary~\ref{cor:A2P4}, §10.2 (`sec:pf-floor`), line 1704. (Compare `rem:relaxed`, §3.8 line 696 and §10.6 line 2398; `cor:A2L`(i), §3.8 line 711; and §3.8 line 742.)
- **Claim:** The label of Corollary~\ref{cor:A2P4} (line 704) states that Case (i) needs the rate threshold $2b_*(k,\underline f)$ in unit-scale coordinates, *"in the original coordinates $2b_*(k,\sigma_0\underline f)$"*. That original-coordinate conversion is wrong: it omits the factor $\sigma_0^{-1/r}$, contradicting the corollary's own proof at line 1704, Remark~\ref{rem:relaxed}, and Corollary~\ref{cor:A2L}(i). In addition, line 1704 invokes Remark~\ref{rem:relaxed} with an unintroduced $\sigma_0$ *"in the original coordinates"* inside a proof whose statement is in unit-scale coordinates.
- **Evidence:** Under the fixed-scale reduction of §8.2 (`sec:sigma`, line 1307), the unit-scale penalty is $\lambda' = \sigma_0 \lambda$, so the unit-scale effective dimension is $K(\lambda') = n(\sigma_0\lambda)^{-1/r} = \sigma_0^{-1/r} K(\lambda)$. If in original coordinates the prior P4 puts $K(\lambda) \sim \mathrm{Gamma}(s_K, b_K)$ truncated to $K(\lambda) \le K(\ell_n)$ (as in `cor:A2L` line 709 and Table~\ref{tab:sampler} line 1272), then the induced law of $K(\lambda') = \sigma_0^{-1/r} K(\lambda)$ is $\mathrm{Gamma}(s_K, \sigma_0^{1/r} b_K)$ truncated to $K(\lambda') \le K(\sigma_0\ell_n)$. Hence the unit-scale condition $b_K^{\mathrm{unit}} \ge 2b_*(k, \sigma_0\underline f)$ becomes
  $$
  \sigma_0^{1/r} b_K \ge 2b_*(k, \sigma_0\underline f) \iff b_K \ge 2\sigma_0^{-1/r} b_*(k, \sigma_0\underline f).
  $$
  When $\sigma_0 < 1$, $\sigma_0^{-1/r} > 1$, so $2b_*(k,\sigma_0\underline f)$ is strictly below the required threshold. Indeed, the write-up's own proof at line 1704 writes $b_n \ge \max\{1, 2\sigma_0^{-1/r} b_*(k,\sigma_0\underline f)\}$ *"in the original coordinates"*, matching Remark~\ref{rem:relaxed} (line 2398: $b \ge \sigma_0^{-1/r}b_*(k,\sigma_0\underline f)$ with $b = b_K/2$) and Corollary~\ref{cor:A2L}(i) (line 711: $\beta \ge 2s_-^{-1/r} b_*(k, s_-\underline f)$). Note also that in §3.8 line 742, the fixed-scale onset bound $b_n \gtrsim 180/(\sigma_0\underline f)$ holds for the unit-scale rate $b_n^{\mathrm{unit}}$; in original coordinates it likewise carries $\sigma_0^{-1/r}$.
- **Severity:** `minor`
- **Suggested fix:** Change line 704 from *"in the original coordinates $2b_*(k,\sigma_0\underline f)$"* to *"in the original coordinates $2\sigma_0^{-1/r}b_*(k,\sigma_0\underline f)$"*. At line 1704, either apply Remark~\ref{rem:relaxed} at $\sigma_0 = 1$ (staying in the unit-scale coordinates of `cor:A2P4`, giving $b_n \ge \max\{1, 2b_*(k,\underline f)\}$) and state the original-coordinate conversion $2\sigma_0^{-1/r}b_*(k,\sigma_0\underline f)$ once for both cases (i) and (ii), or note explicitly that line 742 refers to the unit-scale rate.

---

### 2. Reversed necessity/sufficiency threshold for the vacuous `(L4)` region of `cor:A2` row (b)

- **Location:** `cor:A2` label, §3.2 (`sec:headline`), line 384; proof at §10.2 (`sec:pf-floor`), line 1694.
- **Claim:** The new split label of Corollary~\ref{cor:A2} (line 384) asserts that `(L4)` is vacuous ($K(\ell_n) \le Ax$) in row (b) *"only when $V^* \ge (4A)^{-r}/\kappa$"*. That inequality is sufficient for $K(\ell_n) \le Ax$, not necessary: because $e_o^2$ includes the nonnegative bias term $\mathfrak b_n^2(\theta^*;\lambda^*)$, the trigger can be vacuous for strictly smaller $V^*$.
- **Evidence:** In row (b), $\lambda^* = n^{r-1/2}/V^*$, $K(\ell_n) = \kappa^{-1/r} n^{1/(2r)}$, and $x = 4ne_o^2$ with
  $$
  (V^*)^{1/r} n^{1/(2r)} \le ne_o^2 = (V^*)^{1/r} n^{1/(2r)} + n\mathfrak b_n^2(\theta^*;\lambda^*) \le (1 + C_{bv})(V^*)^{1/r} n^{1/(2r)}
  $$
  (line 1694). Thus $V^* \ge (4A)^{-r}/\kappa$ implies $Ax \ge 4A(V^*)^{1/r}n^{1/(2r)} \ge \kappa^{-1/r}n^{1/(2r)} = K(\ell_n)$ (sufficient). Conversely, $K(\ell_n) \le Ax$ implies only $\kappa^{-1/r}n^{1/(2r)} \le 4A(1+C_{bv})(V^*)^{1/r}n^{1/(2r)}$, i.e.,
  $$
  V^* \ge \{4A(1+C_{bv})\}^{-r}/\kappa.
  $$
  Whenever $\mathfrak b_n^2(\theta^*;\lambda^*) > 0$ (for example, a scaled single-knot truth of order $r$), $Ax$ exceeds $4A(V^*)^{1/r}n^{1/(2r)}$ and $K(\ell_n) \le Ax$ can hold on $[\{4A(1+C_{bv})\}^{-r}/\kappa,\ (4A)^{-r}/\kappa)$. (By contrast, in row (c) $\mathfrak b_n^2 = 0$, so $x_n \ge \kappa^{-1/r}n^{1/(2r)}/(4A)$ is exact.)
- **Severity:** `minor`
- **Suggested fix:** At line 384, replace *"only when $V^* \ge (4A)^{-r}/\kappa$"* with *"only when $V^* \ge \{4A(1+C_{bv})\}^{-r}/\kappa$ (and always when $V^* \ge (4A)^{-r}/\kappa$)"*. The qualitative conclusion (*"for targets within a constant factor of the floor, where the rate is the floor-order rate up to constants"*) remains intact.

---

### 3. Invalid implication in the R1 advisory Ne3 clause added to the proof of `lem:num`

- **Location:** `lem:num`, proof, §10.6 (`sec:pf-learned`), line 2296; statement at lines 2270–2288; invoked in Proof of Theorem~\ref{thm:AL}, lines 2375–2377.
- **Claim:** The parenthetical clause added to resolve R1 advisory Ne3 (line 2296) states that the probabilities $\pr(\Omega_G^c)$, $\pr(\Omega_o^c)$, and $\pr(\Omega_u^c)$ are each at most a multiple of $1/x$ *"when $x \le C_x n^{1/(2r)}\log n$ (which follows from the hypothesis on $m_0 x$, because $m_0 \ge 256(r+1)/\underline f^2$; clause added after R1, advisory Ne3)"*. That implication is false whenever $\underline f > 16\sqrt{r+1}$, because $256(r+1)/\underline f^2 < 1$ does not force $m_0 \ge 1$.
- **Evidence:** The hypotheses of Lemma~\ref{lem:num} (line 2277) are $m_0 x \le C_x n^{1/(2r)}\log n$ and
  $$
  m_0 \ge \max\Bigl\{\frac{256(r+1)}{\underline f^2},\ \frac{512\,c_{op}^{1/r}}{\underline f^2},\ (C_f A^{2r})^{1/(2r-1)}\Bigr\},
  $$
  where every term in the maximum scales as $1/\underline f^2$. Dividing by $m_0 \ge 256(r+1)/\underline f^2$ yields
  $$
  x \le \frac{\underline f^2}{256(r+1)}\,C_x n^{1/(2r)}\log n,
  $$
  not $x \le C_x n^{1/(2r)}\log n$. This is not a vacuous corner case: in Step 4 of the proof of Theorem~\ref{thm:AL} (lines 2375–2377), Lemma~\ref{lem:num} is invoked at the upper scale endpoint $s_+ = e^{H+6}$ with rescaled lower margin $s_+\underline f = e^{H+6}\underline f$; for instance at $r=3$, $H=1$, $\underline f = 0.5$, we have $s_+\underline f \approx 548 \gg 32 = 16\sqrt{r+1}$ and $256(r+1)/(s_+\underline f)^2 \approx 3.4\times 10^{-3} \ll 1$. The lemma's conclusion is unaffected because $n_N$ is allowed to depend on $(r,\underline f,C_x)$, so $x \le \{\underline f^2/(256(r+1))\}C_x n^{1/(2r)}\log n = o(n\rho_n^2)$ still gives the $O(1/x)$ bound for $n \ge n_N$.
- **Severity:** `minor`
- **Suggested fix:** Replace *"when $x \le C_x n^{1/(2r)}\log n$ (which follows from the hypothesis on $m_0 x$, because $m_0 \ge 256(r+1)/\underline f^2$; ...)"* at line 2296 with *"when $x \le \{\underline f^2/(256(r+1))\}C_x n^{1/(2r)}\log n$ (which follows from $m_0 x \le C_x n^{1/(2r)}\log n$ and $m_0 \ge 256(r+1)/\underline f^2$)"*.

---

### 4. Stale pre-R1 statement in §3.10 claiming *"the concrete prior of the headline is P4"*

- **Location:** §3.10 (`sec:changes`), paragraph *"Changes relative to the theorem sheet"* (`par:changes`), item 6, line 832.
- **Claim:** Item 6 of `par:changes` ends with the sentence: *"The sheet's sentence `A concrete prior satisfying Assumption \Lambda is the two-level Gamma' is kept; the concrete prior of the headline is P4."* This directly contradicts the R1 restructuring and the owner's rule (`OWNER_RULES.md` §0).
- **Evidence:** Because the R1 edit inserted *"(Superseded after R1; see the last item of this list.) Now the sheet's Version 2 at a fixed scale leads, Theorem~\ref{thm:AL} is in Section~\ref{sec:notimpl}, and Version 1 is the well-specified special case."* immediately before the old closing sentence, that closing sentence now reads as describing the current text. Everywhere else in the document (Status line 64; Summary lines 85–88, 109; §3.2 line 318; `prop:P12` label line 363; §3.8 line 659; §3.10 item 11 line 837; §5.8 line 1153), P4 is explicitly *not* a headline prior because it is unimplemented and has not been run, and the concrete priors of the headline are P1 and P2.
- **Severity:** `minor`
- **Suggested fix:** Replace *"the concrete prior of the headline is P4"* at line 832 with *"the concrete priors of the headline are P1 and P2 (Proposition~\ref{prop:P12}); P4 is in Section~\ref{sec:notimpl} as an unimplemented prior"* (and likewise update *"the Theory head's instruction after A2d"* in the preceding sentence to reference item 11).

---

### 5. Internal contradiction on the asymptotic slope of VS under Theorem~\ref{thm:V1} in `tab:pairing`

- **Location:** §5.6 (`sec:pairing`), Table~\ref{tab:pairing}, row *"Beta-prime adapts under exact ALD, and $\sigma$ contracts (Thm.~\ref{thm:V1})"*, line 1116. (Compare Table~\ref{tab:pairing} line 1114 and §5.5 `sec:vss`, line 1043 and Table~\ref{tab:vss} line 1063.)
- **Claim:** Row 6 of Table~\ref{tab:pairing} (line 1116) lists the prediction of Theorem~\ref{thm:V1} on arm F.3 (VS and S with exact ALD noise at $\tau = 0.5$ and common scale $\sigma_* = 0.118$) as *"VS $\approx -5/6$; S $\approx -6/7$; $|\sigma - \sigma_*|$ shrinks"*. Assigning slope $-5/6$ to VS and $-6/7$ to S contradicts both `tab:vss` (line 1063) and row 4 of `tab:pairing` itself (line 1114), or else draws an unsupported finite-$n$ crossover prediction from asymptotic upper bounds.
- **Evidence:** By line 1043, $f_{\rm VS}(u) = 2 + \sin(4u-2) + 2\exp\{-30(4u-2)^2\}$, which is $C^\infty[0,1]$ and therefore belongs to the Sobolev space $W^{3,2}[0,1]$ (as Table~\ref{tab:vss} line 1063 explicitly acknowledges: *"VS is smooth, with much larger constants; its $B_S$ is not computed here"*). Under exact ALD noise with common scale $\sigma_* = 0.118$ at $\tau = 0.5$, the true quantile curve is $\theta^*_i = f_{\rm VS}(i/n) \in W^{3,2}[0,1]$. Thus Theorem~\ref{thm:V1} (Sobolev row of Table~\ref{tab:rates}) proves the asymptotic squared rate $n^{-6/7}$ (slope $-6/7$) for *both* VS and S—which is indeed what Table~\ref{tab:pairing} writes two lines earlier at line 1114 (*"$-0.833$ against $-0.857$ on VS and S: not separable at feasible $n$"*). Theorem~\ref{thm:V1} gives no finite-$n$ prediction that VS's larger Sobolev norm causes it to display slope $-5/6$ instead of $-6/7$ on the pilot grid.
- **Severity:** `minor`
- **Suggested fix:** Change the prediction at line 1116 to state that asymptotically Theorem~\ref{thm:V1} gives the Sobolev upper bound $-6/7$ on both S and VS (and $-5/6$ under the coarser BV-order-3 bound; the two are not separable at feasible $n$, and VS has a much larger Sobolev norm), plus $|\sigma - \sigma_*|$ shrinking.

---

### 6. Finite-$n$ slope-separation prediction drawn from the asymptotic exact-ALD bound `prop:fg` in §5.6 (`sec:pairing`)

- **Location:** §5.6 (`sec:pairing`), Table~\ref{tab:pairing}, row *"The current Gamma prior is slow under exact ALD (Prop.~\ref{prop:fg})"*, line 1117; and the sequencing paragraph below Table~\ref{tab:pairing}, line 1126. (Compare `prop:fg` label, §6 line 1199, and Summary, §1 lines 119, 121.)
- **Claim:** The sequencing paragraph at line 1126 states that *"The first slope readings, on $n \in \{250, 500, 1000\}$, are directional only: they can separate $-5/6$ from a flattening toward $-1/4$, not $-5/6$ from $-2/3$; a verdict needs $n \ge 2000$"*, and line 1117 states *"F.3: G; S is the informative signal"* with prediction *"slope flattens toward $-1/4$"* without caveat. This draws a finite-$n$ separation/onset expectation from the purely asymptotic bound `prop:fg`, contradicting `prop:fg`'s own N9 caveat (line 1199), and conflates the exact-ALD bound with the Gaussian first pilot.
- **Evidence:**
  1. Proposition~\ref{prop:fg} is strictly asymptotic (*"for all large $n$"*, with unquantified $M, c_0, C, n_0$). Its own label (line 1199, HQ audit N9) explicitly states that it *"must not be read as a description of the paper's fits"* and that any finite-$n$ comparison of $(b_0/n)^{1/4}$ against $(V^*)^{1/3} n^{-5/6}$ at $n = 500$ (the basis for calling S *"the informative signal"* over VS) is **PROVISIONAL** because all constants are omitted. Neither `prop:fg` nor any other result in the note predicts that flattening toward $-1/4$ is already observable on $n \in \{250, 500, 1000\}$ or settled at $n \ge 2000$.
  2. In line 1126, the *"first pilot"* just defined in the opening sentence runs **Gaussian** noise at $n \in \{250, 1000\}$ (the exact-ALD arm F.3 is deferred until after the first pilot reads). Under Gaussian noise with $\sigma$ learned and no floor, nothing is proved for G (open item O2(iv)), so no theorem predicts a flattening toward $-1/4$ in the Gaussian first pilot at all.
- **Severity:** `minor`
- **Suggested fix:** At line 1117, qualify *"S is the informative signal"* as a PROVISIONAL heuristic (cross-referencing the N9 caveat of `prop:fg`, line 1199) and clarify that `prop:fg` gives an asymptotic exponent $-1/4$ with no proved finite-$n$ onset. At line 1126, separate the Gaussian first pilot (where G has no proved rate, O2(iv)) from the deferred exact-ALD arm F.3, and state that whether $n \in \{250, 500, 1000\}$ or $n = 2000$ reaches the asymptotic regime of `prop:fg` is not predicted by the theorem (only that if flattening occurs, a grid of that span is wide enough in $\log n$ to distinguish an empirical slope near $-1/4$ from one near $-5/6$, unlike $-5/6$ vs $-6/7$).

---

## Verification Notes (Scope Checked Without Defect)

- **Priority 1 items verified clean:** `prop:L2nn` (R1 Fix 2), `prop:P12`, `cor:A1`(b) (including the centred small-ball exponent $n(2/(\ell_n\varepsilon))^{2/(2r-1)} = x/4$ at line 1668), `lem:grow` (all four parts), and `par:hq3` (both independent conditions, hand arithmetic, and adviser caveat).
- **R1 Fixes 1–7 verified:** Fixes 1, 2, 3, 4, 5, 6, and 7 are implemented across statements, labels, and tables and resolve the R1 defects, subject only to the minor slips documented in Claims 1–4 above. No proof uses Padilla & Chatterjee (2022) Lemma 19 or Lemma 24. Every slope check in `tab:pairing` is labelled `pending` (or `gated` / `proof only` / `no check planned` where no check runs), and `prop:cap` is not used to make any finite-$n$ slope prediction.

---

## Verdict

No fatal or major mathematical errors were found: every new R2 proof (`prop:L2nn`, `prop:P12`, `cor:A1`(b), `lem:grow`) and every displayed inequality of the core theorems and propositions holds as proved, and R1 Fixes 1–7 resolve their targets.  
Six minor defects remain: three small algebraic/logical slips (`cor:A2P4` missing $\sigma_0^{-1/r}$ in its original-coordinate label, `cor:A2` reversing necessity/sufficiency in row (b)'s vacuous-trigger boundary, and `lem:num`'s added Ne3 clause failing when $\underline f$ is large) and three framing/pairing inconsistencies (stale "headline is P4" at line 832, VS's `-5/6` vs `-6/7` contradiction in `tab:pairing`, and a finite-$n$ flattening expectation from asymptotic `prop:fg` in the Gaussian pilot paragraph).  
Once these six minor edits are made, the write-up is mathematically sound and honestly framed.
