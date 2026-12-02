# T-11 · R7 · Reviewer 3

Frozen manuscript reviewed: `WRITEUP_cf5d81e.tex`. Line numbers below refer to that copy.

1. **The faster-target theorem uses a window at the target alone.**  
   **Location.** Summary, `sec:summary`, line 117, paragraph answering the owner's question. Compare `thm:AL`, lines 674–681, and `cor:A2L`, lines 712–725.  
   **Claim.** Describing faster-target mass and under-smoothing control as conditions “in addition” to the three headline prior conditions carries the floor-order window into the answer. This adds a hypothesis absent from the faster-target theorem and excludes its named growing-rate P4 example.  
   **Evidence.** Write \(d=n^{1/(2r)}\). For fixed \(\kappa'>\kappa\), the floor-order window maps into \(K\ge(\kappa')^{-1/r}d\). Under P4 its probability is at most \(2^{v+1}\exp[-\beta_n(\kappa')^{-1/r}d/2]\), by the Gamma tail bound and truncation probability at least \(1/2\) used at line 1813. If \(\beta_n=\log\log n\) eventually, this is below \(e^{-B_1d}\) for every fixed \(B_1\) eventually. Yet Corollary A2L(ii)(a) applies on its square-summable class under A/B and (M). The target window is the one in line 676.  
   **Severity.** Minor.  
   **Suggested fix.** Say that L1 and L3 persist, that the window moves to the admissible comparison target, and that the appropriate under-smoothing condition applies when triggered.

2. **The floor constant enters the prior.**  
   **Location.** “What the prior needs”, `sec:notimpl`, line 744, summarising `cor:A1` and `cor:A1L`.  
   **Claim.** The final sentence includes \(\kappa\) among the quantities on which “the prior does not” depend.  
   **Evidence.** Take P1 with otherwise identical \(a_0,b_0\) and two floor constants \(0<\kappa_1<\kappa_2\). The interval \([\kappa_1n^{r-1/2},\kappa_2n^{r-1/2})\) has positive probability under the first prior and zero under the second, directly from `prop:P12`, lines 345–348. This matters for what a user must supply.  
   **Severity.** Minor.  
   **Suggested fix.** Say that the user sets \(\kappa\) in the prior and can choose it without knowing \(\bar V\) or the margins.

3. **At \(s=1\) the no-floor rate has a different source.**  
   **Location.** Meng's Q2, `sec:answers`, line 1470, compared with `tab:rates`, line 285, and `prop:q1`, lines 1335–1338.  
   **Claim.** R6 Fix 2 supplies the prior and noise hypotheses, but the revised sentence attributes \(n^{-(2s-1)/(2s)}\) to the paper's Theorem 1 “at the true order” for the entire range \(1\le s<r\).  
   **Evidence.** The true-order difference penalty has \(k=s-1\). For a BV step signal, \(s=1\) gives \(k=0\). The paper assumes \(k\ge1\) and identifies the localization step that uses it (paper theory section, lines 16 and 70). The \(n^{-1/2}\) bound here follows from the BV row of V1 or V2′ at the fitted order. The manuscript itself records the \(k\ge1\) restriction at line 546.  
   **Severity.** Minor.  
   **Suggested fix.** Call it the rate of the truth's BV row. The comparison with the paper's Theorem 1 at \(k=s-1\) applies for \(s\ge2\).

4. **The deterministic penalty attains the comparison rate at some admissible targets in row (c).**  
   **Location.** Meng's Q3, `sec:answers`, line 1477, sentence citing `prop:B` after “at admissible targets”. Compare `cor:A2`, lines 378–384.  
   **Claim.** The sentence says the deterministic posterior “provably does not” contract at the rate of the comparison penalty in those rows. Proposition B excludes only radii of strictly smaller order than the floor-order radius.  
   **Evidence.** At a polynomial truth choose \(x_n=(2\kappa)^{-1/r}n^{1/(2r)}\), the included upper endpoint of row (c). Then \(\lambda^*=(n/x_n)^r=2\ell_n\), and the deterministic prior at \(\ell_n\) has mass one in \([\lambda^*/2,\lambda^*]\). Here \(ne_o^2=x_n\) and (L4) is vacuous. Corollary A1 gives this deterministic posterior the comparison radius \(O(x_n/n)\) and tail \(O(1/x_n)\) at a fixed scale.  
   **Severity.** Minor.  
   **Suggested fix.** Attach the deterministic exclusion to the targets whose comparison radius is \(o(n^{-1+1/(2r)})\).

5. **The variance term of the oracle bound is described as a general spread formula.**  
   **Location.** “The mode is PQTF”, `sec:padilla`, lines 1488 and 1510. See also `sec:further`, line 1265, and the heuristic in `sec:freq`, line 812.  
   **Claim.** Line 1488 identifies \(\lambda^{-1/r}\) as the spread of the Laplace prior at Padilla's penalty. Lines 1265 and 1510 describe it as posterior spread. The prior small-ball inequalities and the posterior lower bounds cited there establish neither general identification.  
   **Evidence.** Use one contrast \(g=D^\top a\) from lines 2028–2034 with block length \(l=\lfloor n/(r+1)\rfloor\). Under the proper difference prior, \(X=\langle g,\theta\rangle/n=\langle a,u\rangle/n\) has standard deviation \(\sqrt{2}\|a\|_2/(n\lambda)\asymp n^{r-1/2}/\lambda\) and density bounded by a constant times its reciprocal. This contrast eliminates every flat polynomial coordinate. At \(\lambda=cn^{r-1/2}\) the density bound is constant. For any trend centre \(z\), \(\Delta_n^2(\theta-z)\le t\) implies \(|X-\langle g,z\rangle/n|\le2^r(\sqrt t+t)\) by line 1571. Thus the difference-prior probability that this necessary condition holds tends to zero at **every** shrinking \(t\), including \(M\lambda^{-1/r}\). At Padilla's smaller penalty the standard deviation is even larger. Proposition B establishes posterior spread at the floor order under its concentration hypothesis. A point mass at Padilla's penalty lies below that floor and outside the window of Proposition `prop:knot`.  
   **Severity.** Minor. The distinction changes the explanation of the benchmark. The displayed contraction theorems use the small-ball estimates directly.  
   **Suggested fix.** Identify \(K(\lambda)/n\) as the variance term in the oracle radius. Qualify interpretations of posterior spread by the hypotheses of the two lower bounds. If evaluating that term at the full Padilla penalty of line 1486, its logarithmic factor is \((\log n)^{-1/[r(2r+1)]}\).

6. **The prediction above the O1 threshold is part of the conjecture itself.**  
   **Location.** Simulation proposal, `sec:open`, line 2740, compared with O1 at line 2720.  
   **Claim.** The R6 Group B edit describes *both* predictions for \(K(\lambda)\) as unproved even if O1 held. That qualification applies to the predicted orders below the threshold.  
   **Evidence.** For \(\beta>2r\), O1 explicitly conjectures that the posterior of \(\lambda\) “stays at the floor”. In the proposed experiment \(r=3\). Thus concentration at the floor for \(\beta>6\), in the same asymptotic sense, is precisely the upper branch of O1 under the one-to-one map \(K(\lambda)=n\lambda^{-1/r}\). O1 gives no corresponding \(n^{1/7}\) or \(O(1)\) order below the threshold. P2 is continuous, so exact equality to the floor at finite \(n\) would have posterior probability zero.  
   **Severity.** Minor.  
   **Suggested fix.** Describe the upper branch as O1's conjectured concentration near the floor and the two lower-branch orders as additional heuristics.

**Verdict.** The R6 fixes restore the targeted prior, scale and window qualifications.  
The six remaining claims concern interpretation and attribution. They leave the displayed rate bounds intact.  
**Claims filed:** 0 fatal, 0 major, 6 minor.
