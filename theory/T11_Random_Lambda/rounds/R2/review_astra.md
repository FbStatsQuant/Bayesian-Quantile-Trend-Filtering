# T-11 R2 review · Astra

Frozen text 671e0c6. Line numbers refer to the frozen TeX source.

1. **The row (b) cutoff for dispensing with calibration has the inequality in the wrong direction.**  
   **Location** — Main results, cor:A2, lines 381–384. Definition of the oracle radius, lines 296–300. Proof of row (b), line 1694.  
   **Claim** — R1 Fix 1 gives the correct test \(K(\ell_n)\le Ax\), but calls \(V^*\ge (4A)^{-r}/\kappa\) necessary for that test to pass. This inequality is sufficient.  
   **Evidence** — Write \(v=V^*\), \(d=n^{1/(2r)}\), and \(b_n^2\) for the minimum in line 299. Then \(K(\ell_n)=\kappa^{-1/r}d\) and \(x=4(v^{1/r}d+nb_n^2)\). Take any nonpolynomial trend at each large \(n\) and rescale its amplitude to \(v_0=(4A)^{-r}/\kappa\). Its minimum \(b_n^2\) is strictly positive, since zero would require both \(g=\theta^*\) and \(Dg=0\). Thus \(Ax>K(\ell_n)\) at \(v_0\). Continuity in amplitude and in the positive comparison penalty gives amplitudes just below \(v_0\) with the same strict inequality. These are admissible row (b) truths. Line 1694 gives the actual necessary estimate \(v\ge[4A(1+C_{bv})]^{-r}/\kappa\).  
   **Severity** — Minor.  
   **Suggested fix** — Retain the exact test. Give the lower and upper cutoffs as a necessary and a sufficient criterion, respectively, or keep just the conclusion about floor order up to constants.

2. **The original-unit rate threshold for P4 omits a scale factor.**  
   **Location** — Main results, cor:A2P4, lines 700–704 and 742. Unit conversion at line 293 and proof at lines 1704 and 2398.  
   **Claim** — The condition in the statement is valid in unit-scale coordinates. Line 704's translation can certify an original-coordinate Gamma rate below what that statement requires.  
   **Evidence** — If the original rate on \(K=n\lambda^{-1/r}\) is \(b_{\rm raw}\), the unit-scale penalty is \(\lambda'=\sigma_0\lambda\), so \(K'=\sigma_0^{-1/r}K\). The rate on \(K'\) is \(b_{\rm raw}\sigma_0^{1/r}\), also after truncation at the transformed floor. Hence the required original rate is \(b_{\rm raw}\ge2\sigma_0^{-1/r}b_*(k,\sigma_0\underline f_{\rm raw})\). Line 704 drops \(\sigma_0^{-1/r}\), which exceeds one for the fixed scales used in the plan. The original-coordinate proof already includes it.  
   **Severity** — Minor.  
   **Suggested fix** — Name the coordinate system of the Gamma rate in the threshold and onset discussion, and use the conversion above for a rate specified in original units.

3. **The learned-scale tail at an adaptive target can hold when (M) fails.**  
   **Location** — Summary, cor:A1L and thm:AL, lines 100, 106, 448–450 and 674–682.  
   **Claim** — R1 Fix 4 distinguishes contraction from a polynomial tail, but “the tail \(C/(ne_o^2)\) needs (M)” still overstates necessity at adaptive targets.  
   **Evidence** — Take the zero truth, the median, \(d=n^{1/(2r+1)}\), and independent errors in row \(n\). Each error is uniform on \([-1,1]\) except with probability \(1/(nd)\), when it takes either sign of \(n^2\) with equal probability. The local margin constants can be fixed across \(n\). Without a rare observation \(Q_*/n\le1/2\); with one, \(Q_*/n\ge n/2\). The probability of at least one is \(1-(1-1/(nd))^n\sim1/d\). Thus (M) fails for every fixed \(H\), since \(d=o(n^{1/(2r)})\). Use fixed-rate P4 above the threshold for \(H=1\), and \(\lambda^*=n^{2r^2/(2r+1)}\). The bias vanishes, \(ne_o^2=d\), and the P4 window and tail estimates apply. Line 680 gives the claimed \(O(1/d)\) posterior tail at this target.  
   **Severity** — Minor.  
   **Suggested fix** — State that (M) suffices simultaneously over admissible targets. At a specified target the displayed proof needs only \(\Pr(Q_*/n>H)=O(1/(ne_o^2))\). Restrict the sharp uniform power-moment statement to the floor-order tail addressed by prop:sharp.

4. **The calibration table turns a lower threshold into a bounded interval.**  
   **Location** — Main results, par:hq3 and cor:A2, lines 386–389. G1/G2, tab:g1, line 995, and tab:l4b, lines 1060 and 1073–1078.  
   **Claim** — “At a fixed \(\sigma_0\approx0.3\) to \(0.5\) only” misstates the fixed-scale calibration, even taking the indicative grid values at face value.  
   **Evidence** — The condition is \(\sigma_0>\tau(1-\tau)/\underline f\). At the median the two estimated lower endpoints are 0.32 and 0.46. For example, 0.40 is below the second endpoint, whereas 1 exceeds both. This monotonicity concerns calibration alone. Row (b)'s separate window condition is invariant under the change of units (line 1087).  
   **Severity** — Minor.  
   **Suggested fix** — Call 0.32 and 0.46 indicative lower thresholds, name the corresponding noise designs, and keep the window test separate. The distinction between a deliberately fixed scale and the sampled Gaussian median scale survives this correction.

5. **The paper's designs admit positive fixed-scale results for three unfloored candidates.**  
   **Location** — G1/G2, sec:gaps and tab:g1, lines 993, 996, 998 and 1037. Main results, thm:V2p, lines 615–622. Further results, prop:em, lines 1168 and 1179.  
   **Claim** — Line 1037 rules out coverage under the paper's noise with either fixed or sampled scale for all four unfloored candidates. This contradicts the note's own fixed-scale theorem.  
   **Evidence** — The paper's Gaussian and mixed-normal errors have uniformly bounded scales, and its Beta errors are bounded. Their centered errors have a common exponential moment on each design, and line 1056 supplies A/B. By prop:em(a) every sufficiently large fixed scale satisfies (em). Applying thm:V2p gives all its rows for Gn and B0, and the working-order rows for Gg by lem:grow(a). In contrast, the exact-ALD result for the current fixed-rate G comes from prop:fg at its slower rate. Its failure of L2 on all the rows prevents the application of thm:V1 that the last sentence suggests.  
   **Severity** — Major.  
   **Suggested fix** — State the fixed-scale coverage by prior and retain the open status for the sampled-scale designs. The fixed-scale existence argument gives no certification at the pilot's prescribed 0.15.

6. **The unfloored growing-shape Gamma has a matching lower bound under exact ALD.**  
   **Location** — G1/G2, lem:grow and tab:g1, lines 959–965, 996 and 1136. Further results, prop:knot, lines 1208–1215. Proofs, lem:evid, lem:contrast and prop:fg, lines 1840–1848, 1902–1911 and 2100.  
   **Claim** — The entry “no lower bound either” overlooks a direct application of prop:knot and, more generally, the same numerator estimate used for prop:fg.  
   **Evidence** — Set \(h=n^{1-1/(2r)}\), \(d=n/h\). Already for \(c=3/2,\ a_n=n\), Gamma concentration gives \(G_n([h^r,2h^r])\to1\); prop:knot at \(s=r\) gives a displayed lower bound without any modification. For the full Gg row, take arbitrary fixed \(c>0,\ a_n\ge c_an\) and any truth in the working bounded-variation class. Lemmas grow(a) and evid give a denominator at least \(e^{-C_Ed}\) except with probability \(C/d\), for known or IG scale. For the ball of squared radius \(u^2=c_0/h\), split at \(U=2ch^r\). Above \(U\), use the flat-section volume \(V_r(2nu)^r\) and \(G_n((U,\infty))\le e^{-c_an\psi(2)}\). Below \(U\), lem:contrast multiplies the volume by \(\exp\{-c_r n/[1+(2c\sqrt{c_0})^{1/(r-1/2)}h]\}\). Its blocks fit since \(h=o(n)\). Choose \(c_0>0\) small enough that this exponent is at most \(-(C_E+3)d\) for large \(n\). Exact specification gives expected ball numerator equal to its mixed prior measure by line 2100. Dividing on the evidence event and charging its complement yields expected posterior mass in the ball \(O(1/d)\); the polynomial volume is absorbed since \(\log n=o(d)\). This holds on polynomial truths as well.  
   **Severity** — Major.  
   **Suggested fix** — Record the exact-ALD spread lower bound for Gg beside its upper bound. The proof uses exact specification in the numerator, so the single-law question under general noise remains separate.

7. **The Sobolev upper bound does not give the saturation asserted in the answer to Meng.**  
   **Location** — Summary and Answers, thm:V1, lines 126, 1346 and 1367. Proofs, lem:trans, eq:approx and the scope of steps 1–7, lines 1757–1761, 1946–1951, 2027 and 2038.  
   **Claim** — The answer says a random penalty gives “no gain beyond order \(r\)” and calls the Sobolev rate exact for a smoother truth. The cited theorem gives a class upper bound. Even the same beta-prime posterior can be proved faster on a smoother subclass.  
   **Evidence** — Take exact ALD, a fixed beta-prime prior and any polynomial truth of degree at most \(r-1\). Choose \(h=n^p\) with \(2r/(2r+1)<p<1\) and \(d=n/h\). The global polynomial is reproduced on each block and \(D\theta^*=0\), so both terms in eq:approx vanish. The centered ball in lem:trans with \(w=0\) costs \(O(d)\) in log mass, and the window \([h^r,2h^r]\) costs \(O(\log n)=o(d)\) by line 2038. These give the evidence estimate exactly as in lines 1851–1853. The remaining conditions listed at line 2027 hold. Thus the V1 proof gives squared radius \(O(n^{-p})\) and tail \(O(1/d)\), including for learned scale.  
   **Severity** — Major.  
   **Suggested fix** — Describe \(2r/(2r+1)\) as the exponent proved uniformly on the working Sobolev class. A saturation assertion for smoother subclasses would need a specified class and a lower bound there.

8. **The pairing table predicts finite-grid slopes for a statistic the theorems do not bound.**  
   **Location** — Summary and G1/G2, sec:pairing, thm:A, cor:A1L, prop:B and prop:fg, lines 96, 136, 1098, 1104–1117 and 1126.  
   **Claim** — Entries such as “slope \(\approx-5/6\), and no steeper” and “slope flattens toward \(-1/4\)” go beyond the theorems. The claim about which slopes the proposed grid can separate has no uncertainty calculation.  
   **Evidence** — Line 1098 defines the measured slope through squared error. The headline and learned-scale bounds control expected posterior mass outside a ball in \(\Delta_n^2\); prop:B excludes posterior mass inside a smaller ball. Spread gives no lower bound on the error of a posterior center. For example, a distribution symmetric about the truth can have positive spread and zero error of its mean. Even a sharp asymptotic exponent for the same loss would leave both the onset and a two-point pilot slope undetermined. Line 121 itself limits prop:fg to its fixed-\(b_0\) asymptotic regime.  
   **Severity** — Major.  
   **Suggested fix** — Label the numbers as asymptotic exponents of the specified posterior quantity. Identify the fitted summary and loss in the empirical column. Remove finite-grid direction, speed-limit and distinguishability claims inferred from those bounds. Mark V-c explicitly “pending (gated)” alongside the other planned checks.

9. **The F.3 exact-ALD design has the same Sobolev upper exponent for VS and S.**  
   **Location** — G1/G2, sec:pairing, lines 1043 and 1116–1118. Main results, thm:V1, tab:rates, lines 284–287.  
   **Claim** — Even if the prediction column were relabelled as posterior bounds, assigning VS only the \(-5/6\) exponent in F.3 and S the \(-6/7\) exponent misses the stronger bound available for VS.  
   **Evidence** — At the median and the common ALD scale specified for F.3, the quantile truths are the design functions in line 1043. VS is a sine plus a Gaussian bump and a constant, and S is a sine. Both have a continuous third derivative on \([0,1]\) and hence a finite \(W^{3,2}\) radius independent of \(n\). The fixed beta-prime window holds on the Sobolev row. V1 therefore gives squared radius \(O(n^{-6/7})\) for both designs, with potentially different constants and onsets. For the Gaussian median design the same class inclusion applies to growing-rate P4: failure of the row (b) window on VS does not disable row (a) for all sufficiently large \(n\).  
   **Severity** — Major.  
   **Suggested fix** — Give the Sobolev benchmark on both F.3 designs. For P4 distinguish the eventual row (a) bound, including its \(\beta_n\) factor, from the row (b) window calculation at the planned floor.

**Verdict** — The fixed-scale floor-order theorem and its learned-scale bridge survive this review.  
The candidate-prior coverage, the answer on saturation and the empirical pairings need correction before sign-off.  
**Claims filed: 9 — 0 fatal, 5 major, 4 minor.**
