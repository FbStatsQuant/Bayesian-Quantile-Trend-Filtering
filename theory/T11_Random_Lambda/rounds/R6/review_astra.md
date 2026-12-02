# T-11, R6 — Reviewer 3 (Astra)

Locations refer to the frozen copy `WRITEUP_6cbcd46.tex`.

1. **A triggered L4 can still be satisfied by P3 through L4a.**

   **Location.** Summary (`sec:summary`), lines 94 and 169, especially the revised claim-table row for `prop:tlg`. Compare part (c) at line 647.

   **Claim.** The sweep correctly limits failure of L4a to genuine faster targets, but then identifies L4b as P3's route wherever L4 is triggered. Those ranges differ. Part (c) expressly allows L4a to hold when \(K(\ell_n)/2\le Ax<K(\ell_n)\).

   **Evidence.** Take the default P3 with \(a=\alpha=1\), put \(K_f=K(\ell_n)\), and at a polynomial truth choose the row-(c) target \(x_n=(1-e^{-n})K_f/(4A)\). It lies in the range of line 381 for all large \(n\). Here \(x=4ne_o^2=4x_n\), so the trigger fires. Write \(y_n=\ell_n(1-e^{-n})^{-r}\). By the explicit beta-prime survival function \(\beta/(\beta+y)\), conditioning on the floor gives
   \[
   G_n(K>Ax)=G_n(\lambda<y_n)=\frac{y_n-\ell_n}{\beta+y_n}=O(e^{-n}).
   \]
   For \(Ax\le t<K_f\) this bounds \(G_n(K>t)\) and is smaller than \(e^{-bK_f}\) for every fixed \(b>0\), since \(K_f=O(n^{1/(2r)})\). For \(t\ge K_f\) the tail is zero. The window condition holds by part (b), so \(b\) can be fixed large enough to meet both numerical requirements of L4a. This calculation concerns the existing near-floor case of part (c).

   **Severity.** Minor.  
   **Suggested fix.** At line 169 say “at genuine faster targets its route under A/B is L4b.” Use the same restriction for “cannot satisfy (L4a) at these targets” at line 94.

2. **The row selected for L2 should also be the row in the conclusion of Version \(2'\).**

   **Location.** Summary, line 168, and section `sec:wellspec`, `thm:V2p`, lines 618–623. See the definition of L2 at lines 271–275.

   **Claim.** The revised summary says “the rate of that row,” as the proof requires. The displayed theorem invokes L2, defined for selected rows, and then concludes “for each row of Table.” This leaves the selected rows and the rows of the conclusion unmatched.

   **Evidence.** Take a polynomial truth, exact ALD errors, fixed working scale \(\sigma_0>\sigma_*\), and a point mass at \(n^{r-1/2}\). The prior satisfies L1 and L2 on the discrete working-order row. Proposition `prop:em`(b) gives the global likelihood-ratio assumption. The truth also belongs to the Sobolev row, where the prior fails L2. Applying the printed conclusion to that row would give contraction at \(n^{-2r/(2r+1)}\). Proposition `prop:B` instead gives vanishing expected mass inside a ball of squared radius \(c_0n^{-(2r-1)/(2r)}\), even at this polynomial truth (fixed-scale reduction at line 1407). The former squared radius is little-o of the latter. Reading the theorem as requiring L2 on *all* rows avoids that contradiction but imposes more than its proof or revised summary requires. Lemma `lem:evid`, invoked at line 1966, needs the window for the row being bounded.

   **Severity.** Minor.  
   **Suggested fix.** At line 622 use “for each selected row on which L2 holds.” This also gives all rows when all are selected.

3. **The L2 counterexample preserves rates while losing the absolute evidence bound.**

   **Location.** Section `sec:Lambda`, line 277, immediately after the definition of L2. Compare `prop:L2nn`(b), line 567, and `lem:evid`(a), lines 1949–1952.

   **Claim.** “L2 is a sufficient condition for the evidence bound. It is not necessary in general” points to `prop:L2nn`. That example establishes non-necessity for posterior rates. Its absolute evidence is actually too small to witness non-necessity for the cited evidence bound.

   **Evidence.** Work at the known true ALD scale. Write \(a_n=e^{-n^2}\) and \(D_G\) for normalized-likelihood evidence as at line 2158. The flat integral (E3), line 1574, gives \(D_{G^0}(y)\le e^{Cn}\) uniformly in \(y\). Line 2171 gives \(D_{\delta_{a_n}}(y)\le(2^{r-1}a_n)^{n-r}\). Thus the mixture has \(D_{G_n}(y)\le e^{-n^2+O(n)}\). Under the true law, \(p_*(y)\ge e^{-C'n}\) with probability tending to one (line 2178). Consequently the likelihood-ratio evidence \(D_{G_n}(y)/p_*(y)\) is at most \(e^{-n^2+O(n)}\) on that event, below \(e^{-C_E n/h}\) for every fixed \(C_E\) on every listed row. The posterior still contracts because the same small weight multiplies the useful component in numerator and denominator.

   **Severity.** Minor.  
   **Suggested fix.** Name the object in the second sentence: “L2 is not necessary for the posterior rates, as Proposition `prop:L2nn` shows.”

4. **The floor bounds the unnormalized mass outside \(K_n\). Posterior localization also needs evidence.**

   **Location.** Section `sec:sigma`, line 1411, citing `lem:local`. Compare lines 1618–1620 and 1724–1733.

   **Claim.** The sentence says that confining the posterior to \(K_n\) uses only A, B and the floor. Even for bounded noise and bounded \(V^*\), a floored prior without a suitable evidence bound can put vanishing posterior mass on \(K_n\).

   **Evidence.** At the median and unit working scale, take \(f_i=(i/n)^r\), independent uniform errors on \([-1,1]\), and the point mass at \(\lambda_n=e^{n^2}\). Then \(V^*\le r!\), A and B hold, and the data are uniformly bounded. Write \(U=\|D\theta\|_1\). By (E3) the unnormalized evidence on \(U>n^{-r}\), using the likelihood \(e^{-Q_y(\theta)}\), is at most \(C\,2^{n-r}\exp(-\lambda_n n^{-r}/2)\), by the Gamma tail of \(\lambda_nU\). The total evidence is at least \(c e^{-Cn}\): on the set \(\mathcal G_1\) **centred at zero** from lines 2548–2549 the prior measure is bounded below, \(\|\theta\|_1\le n\), and bounded data give \(Q_y(\theta)\le Cn\). Hence the posterior gives \(U>n^{-r}\) vanishing mass. But the separation inequality at line 2667 gives \(U\ge c_r'n^{1-r}\) throughout a fixed loss ball about \(f\). For large \(n\), \(K_n\) lies inside that ball. Its posterior mass therefore tends to zero. The proof of `thm:A` divides the numerator bound by the window-based denominator at line 1731, as required.

   **Severity.** Minor.  
   **Suggested fix.** State that the floor gives a common unnormalized bound outside \(K_n\) under A/B and \(V^*\le\bar V\), and that the denominator estimate at the admissible target turns it into posterior localization.

**Verdict**  
The two required R5 fixes agree with the displayed results, including the narrowed class in `prop:P12`(d).  
The proved rates stand; four wording or scope corrections remain, one in a displayed theorem's row quantifier.  
**Claims filed: 0 fatal, 0 major, 4 minor.**
