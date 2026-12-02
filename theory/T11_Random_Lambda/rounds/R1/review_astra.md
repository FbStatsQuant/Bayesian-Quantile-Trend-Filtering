# T-11 · R1 independent review · Astra

The locations below refer to the frozen source at `82b7bb0`. I find no counterexample to the displayed inequalities in the core theorems and propositions. Two deductions change the answers about which prior conditions are necessary.

### 1. L2 is unnecessary in general, even for simultaneous adaptation over V1's full list of classes

**Location.** §1, lines 94–100. §3, `thm:V1` and `prop:tlg`, lines 533–542 and 565–576. §9.3, `lem:evid`, lines 1381–1394. §10, O6, line 2106.

**Claim.** R0 F7's proposed ruling that general necessity of L2 is OPEN is insufficient. Under V1's exact ALD model and L1's allowance of a sequence of data-free laws, the answer is negative. One proper prior sequence fails L2 on **every** listed row and retains V1's trend and scale bounds on **all** those rows.

**Evidence.** Take a fixed beta-prime law \(G^0\) from `prop:tlg` and set \(a_n=e^{-n^2}\) and \(G_n=a_nG^0+(1-a_n)\delta_{a_n}\). Every fixed-width multiplicative window around a listed \(h^r\) eventually misses the atom, so its mass is at most \(e^{-n^2}\), whereas \(d=n/h\le n\).

Write \(D_\lambda(y)\) for the marginal evidence using the **normalized** ALD likelihood and the common flat measure from §2. At every \(\sigma>0\), integration of \(\prod_i p_{\theta_i,\sigma}(y_i)\) against \(d\theta\) gives 1. The prior density in line 184 is bounded by \(J_n(\lambda/2)^m\), and Hadamard's inequality gives \(J_n=\sqrt{\det(DD^\top)}\le (2^r)^m\). Hence \(D_{a_n}(y)\le (2^{r-1}a_n)^m\), also after integrating the scale. In contrast, on the evidence event of `lem:evid`, \(D_{G^0}(y)\ge p_*(y)e^{-C_Ed}\), where \(p_*(y)\) is the true joint density. Under exact ALD, \(Q_*/\sigma_*\sim{\rm Gamma}(n,1)\). Thus except with probability \(e^{-cn}\), \(Q_*/\sigma_*\le2n\) and \(p_*(y)\ge e^{-C n}\), uniformly in the trend.

On the intersection, the posterior odds of the atom against the beta-prime component are at most
\[
\frac{(1-a_n)D_{a_n}(y)}{a_nD_{G^0}(y)}
 \le \exp\{-(m-1)n^2+O(n)+C_Ed\}.
\]
The complement has probability \(O(1/d)\). Conditional on the beta-prime component the posterior is precisely the original V1 posterior. Adding the expected posterior weight of the atom therefore preserves the \(O(1/d)\) tail on every row. The argument covers the known and IG scale cases with the same sequence \(G_n\).

**Severity.** Major.

**Suggested fix.** Give the counterexample when answering the owner's necessity question. Keep L2 as a sufficient evidence condition and retain the exact fixed-Gamma conclusion. Any remaining open necessity question should specify additional restrictions on the hyperpriors, or a relative evidence condition. This construction uses exact ALD and does not challenge C(c)'s uniform A/B counterexample.

### 2. At B1's truth the fixed-scale comparison holds for every floored prior

**Location.** §1, lines 88–89. §3, `cor:A1`, `cor:A2L` and `prop:B1`, lines 334–340, 373–388 and 436–444. §9.2, `lem:den` and `thm:A`, lines 1059–1071 and 1187–1229.

**Claim.** R0 F2 correctly identifies a missing hypothesis in the citation to A1. Its proposed restriction to priors with floor-window mass loses the stronger same-law comparison that the proof actually supports. The relevant feature is \(D\theta^*=0\), which also applies to A2L's polynomial row.

**Evidence.** In unit-scale coordinates take \(\lambda^*=\ell_n\), \(x=4K(\ell_n)\) and the witness \(u^\circ=0\). In the common set \(\mathcal G\) of line 1063, the flat section has volume \(V_r(\sqrt x/2)^r\). Its remaining prior factor is the **centered** probability \(Q_\lambda(B_{\varepsilon/2})\). Writing the innovations as \(U/\lambda\) for standard Laplace \(U\) shows this probability is nondecreasing in \(\lambda\). The lower bound in line 1069 at \(\lambda=\ell_n,q=1\) therefore holds on the entire support. Apply `lem:jc` to \(W'=[\ell_n,\infty)\), whose mass is one. This gives line 1189 with \(B=0\). All supported penalties have \(K(\lambda)\le x/4\), so the under-smoothing term is empty. The outside-localization and shell bounds in lines 1192–1196 and 1219–1227 give the floor-order radius and tail uniformly over all floored priors. Rescaling covers any fixed positive working scale. B1 already gives the opposite learned-scale conclusion under the same law for exactly these priors.

The same observation sharpens the interpretation of growing-rate P4 on polynomial truths. For the row (c) target take \(K(\lambda^*)=z_n\) and \(x=4z_n\). On \([\lambda^*,\infty)\) the same centered mass bound applies. Under P4 this half-line has mass at least \(1/2\) eventually, since the unconditioned Gamma variable has mean \(v/\beta_n\), \(z_n\ge(\log n)^2\), and the truncation endpoint exceeds \(z_n\). Thus the denominator and coarse scale localization in `thm:AL` use a bounded evidence cost, while P4's under-smoothing tail still has \(b=\beta_n/2\). Lines 1857–1887 now give radius \(M z_n/n\) and tail \(C/z_n\). The factor \(\beta_n\) in the stated upper bound is valid but avoidable in this row.

**Severity.** Major.

**Suggested fix.** Add the centered-ball argument to support the same-law comparison for the two posteriors at zero. Retain R0's independent qualifications for marginal MAP and for general truths. If keeping A2L's common multiplier for presentation, qualify line 403's statement about what unknown noise costs on the polynomial row.

### 3. An admissible oracle target can still give a nonvanishing tail bound

**Location.** §1, lines 84–87 and claim-table row 115. §3, `thm:AL`, lines 286–307, and `thm:A`, lines 320–325.

**Claim.** R0 F7's distinction between every target and admissible targets addresses the window and size hypotheses. A further distinction is needed when describing the oracle **inequality** as fixed-multiplier **contraction**. Admissibility allows \(ne_o^2=1\).

**Evidence.** Take a polynomial truth, \(G_n=\delta_{n^r}\), \(\lambda^*=n^r\), \(q=1\), \(B=0\), and bounded median noise satisfying A/B and (M). Then \(K(\lambda^*)=1\), \(e_o^2=1/n\), L3 holds eventually, and the triggered tail inequalities hold with zero left-hand side for \(z\ge Ax>1\). The upper bound in line 297 is \(C\), even though the target and prior meet the hypotheses. More generally, at any fixed multiplier the vanishing posterior-tail statement cannot hold uniformly over constant truths at squared radius \(M/n\), even in the median ALD location model. The balls about the constant vectors \(0\) and \(4\sqrt{M/n}\,\mathbf 1\) are disjoint for large \(n\) by (E1), applied to their coordinate means. The two product laws have bounded KL divergence by line 1017, so their testing errors cannot both vanish. Uniformly vanishing expected posterior tails would give such a test by comparing the two ball masses.

**Severity.** Minor. The displayed bounds and all three listed adaptive rows survive.

**Suggested fix.** Describe A and AL as oracle inequalities for all admissible targets. For a shrinking radius with a vanishing tail under (M), state \(ne_o^2\to\infty\) and \((1+B)e_o^2\to0\); the second already follows from the size restriction. All three A2L rows meet both conditions.

### 4. P3 can satisfy L4a even when its trigger fires

**Location.** §3, `prop:tlg`(c), line 578. §9.3, proof at line 1573. The trigger for `thm:A` is in §3, lines 260–266.

**Claim.** The proof shows failure when \(Ax<K(\ell_n)/2\). The stated assertion about P3 is unconditional. Even a strict trigger \(Ax<K(\ell_n)\) does not imply failure at that target.

**Evidence.** Use P3 with \(a=\alpha=\beta=1\), and write \(K_f=K(\ell_n)\). Its conditional density is \((1+\ell_n)/(1+\lambda)^2\) for \(\lambda\ge\ell_n\). For \(0<\epsilon<1/2\),
\[
G_n\{K>(1-\epsilon)K_f\}
 =\frac{\ell_n[(1-\epsilon)^{-r}-1]}{1+\ell_n(1-\epsilon)^{-r}}
 \le 1-(1-\epsilon)^r\le r\epsilon.
\]
Fix an allowed \(A\) and a sufficiently large constant \(b\). At a polynomial truth choose the target with \(K(\lambda^*)=(1-\epsilon_n)K_f/(4A)\), \(\epsilon_n=e^{-2bK_f}\). Then \(Ax=(1-\epsilon_n)K_f<K_f\). For \(Ax\le z<K_f\) the tail is at most \(r e^{-2bK_f}\le r e^{-bz}\), and above \(K_f\) it is zero. The target is a fixed-factor multiple of the floor asymptotically, its \(q=2\) window has mass bounded below, and the size restriction holds. For example L2 holds with \(B=1\) eventually, so \(b\) can also meet the numerical L4a thresholds.

**Severity.** Minor.

**Suggested fix.** Use the theorem sheet's qualified wording that P3 fails to supply L4a *in general*. For targets separated from the floor as in line 1573, its mass above \(K_f/2\) is bounded below by a positive constant. This explains the failure for the genuine higher-order targets.

### 5. The opening omits the known gap in the benchmark's localization argument

**Location.** §1, lines 69–82, comparing the benchmark to `thm:AL` and `thm:A`. See also the comparison in §8, lines 973–985, and the independent Bayesian localization in §9.2, `lem:local`, lines 1078–1091.

**Claim.** The summary presents the structural role of the PQTF multiplier as an established step of the published proof. The caveat at line 82 says only that the author did not check all of the appendices. There is a specific defect in the step the summary interprets.

**Evidence.** Appendix C.3 of the benchmark explicitly uses Lemma 24 for (37), then invokes it again in deriving (40) for the restricted set. The project's T07 breakdown, §8, documents the failed comparison underlying this use. The Bayesian ray and localization bounds at lines 1078–1091 instead use the paper's own interpolation and empirical-process bounds. [Madrid Padilla and Chatterjee, Appendix C.3](https://arxiv.org/pdf/2007.07472#page=31)

**Severity.** Minor. This affects the account of the benchmark and supplies no dependency of the core Bayesian proofs on Lemmas 19 or 24.

**Suggested fix.** Quote Theorem 3 as the published target, identify the gap in its proposed localization step, and identify the independent result used for Bayesian localization.

### 6. The fixed-scale counterexample includes an order outside the cited paper theorem

**Location.** §3, `prop:C`, lines 487–497. §2, line 164. §9.2, `lem:local`, line 1080.

**Claim.** The last sentence of line 497 attributes uniform deterministic-penalty contraction to the paper's Theorem 1 over all cases of C. C permits \(r=1\), while the paper assumes \(k\ge1\), hence \(r=k+1\ge2\).

**Evidence.** At \(r=1\) the displayed sufficient condition for sup-norm localization contains \(\rho_n^{2r-2}T_n=T_n\asymp\sqrt n\). The cited proof explicitly uses \(r\ge2\) there. C's evidence comparisons themselves work for \(r=1\).

**Severity.** Minor.

**Suggested fix.** Keep C at \(r\ge1\). Restrict its final comparison with the paper's Theorem 1 to \(r\ge2\).

**Verdict — revise the necessity and same-law conclusions before release.**  
**The core inequalities stand. L2 can fail on every V1 row while adaptation holds, and B1's fixed-scale comparison needs no floor-window mass at its polynomial truth.**  
**Claims filed — 6 total, 0 fatal, 2 major, 4 minor.**
