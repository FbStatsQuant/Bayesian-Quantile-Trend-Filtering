# T-11 · Round R5 · Reviewer 3 (Astra)

Frozen source: `WRITEUP_bd4ae74.tex`. Line numbers below refer to that copy.

1. **A finite mean still stands in for the scale-identification hypotheses in the contrast paragraph.**

   **Location.** Section `sec:price`, “The contrast,” line 521, in the sentence beginning “For laws with a finite mean.”  
   **Claim.** R4 Fix 1 is correct at lines 159 and 519 and in the clause about the infinite-mean law at line 521. Later on that same line, the affirmative sentence about finite-mean laws still states the conclusion without the empirical law of large numbers.  
   **Evidence.** A row-wise i.i.d. example suffices. At the median and truth zero, draw each observation uniformly on \([-1,1]\), except with probability \(n^{-2}\), when it is equally likely to equal \(n^2\) or \(-n^2\). The local density on \((-1,1)\) is \((1-n^{-2})/2\), so the margins are uniform. The mean check loss is \(s_n=(1-n^{-2})/4+1/2\to3/4\). With probability at least \(1-1/n\) the sample contains no replacement, whence \(Q_*/n\to1/4\) in probability. With \(\lambda=n^{r-1/2}\) and an IG scale, Corollary `cor:A1L`(a) at \(H=1\) gives trend consistency. The Lipschitz bound and conditional Gamma representation at line 2641 then give posterior concentration of \(\sigma\) at \(1/4\). Thus even a uniformly bounded mean and trend consistency allow the two scales to differ.  
   **Severity.** Minor.  
   **Suggested fix.** Replace this affirmative sentence with “When the trend is consistent, the mean check loss is bounded, and \(Q_*/n-s_n\to0\) in probability, the learned scale tracks \(s_n\).”

2. **The proof summary omits the event that excludes nearly interpolated data.**

   **Location.** Section `sec:notimpl`, proof skeleton of Theorem `thm:AL`, line 694, step (i).  
   **Claim.** The stated \(e^{-n}\) bound on posterior mass outside \([s_-,s_+]\) requires \(\{Q_*\le Hn\}\cap\Omega_S\). The summary asserts it on \(\{Q_*\le Hn\}\) alone.  
   **Evidence.** At \(\tau=1/2\), take truth zero, \(\lambda=n^{r-1/2}\), and i.i.d. errors with half their mass uniform on \([-1,1]\) and a quarter at each of \(\pm1/2\). A and B hold near zero. The sample \(y=(1/2)\mathbf1\) occurs with positive probability and has \(Q_*=n/4\), but \(Dy=0\) and \(Q_y(y)=0\). In fact its posterior scale falls below \(s_-\). Fix \(H=1\) and \(t=s_-/(8e)\). Around the polynomial centre \(y\), (F1) and (F4) give prior measure at least \(c_t n^{r/2}\) to \(\|\theta-y\|_2\le t\sqrt n\): use the projected-difference ball of radius \(t/2\) and a flat-coordinate ball of radius \(t\sqrt n/2\). On this set \(Q_y(\theta)\le nt\). The evidence on \([t,2t]\) is therefore at least \(c_t n^{r/2}\pi([t,2t])(2t)^{-n}e^{-n}\). By (E3), the evidence on \([s_-,\infty)\) is at most \(C s_-^{r-n}\). Their ratio, upper-scale evidence divided by lower-scale evidence, decays at least as fast as \(C_t4^{-n}\). Lemma `lem:scaleloc` at line 2426 and the theorem proof at lines 2474–2476 already use the correct intersection.  
   **Severity.** Minor.  
   **Suggested fix.** Add \(\Omega_S\) to the event in step (i), and mention that Lemma `lem:stencil` bounds the probability of its complement.

3. **The unfloored rescaled Gamma prior uses the working order.**

   **Location.** Section `sec:tradeoffs`, “Floor versus no floor,” lines 1389 and 1396, row “Does the prior encode \(k\)?”  
   **Claim.** The answer “no (\(k\) enters only through \(D\))” is stated for both B0 and B1. It holds for fixed-hyperparameter B0.  
   **Evidence.** Table `tab:sampler`, line 1368, defines B1 by \(\lambda/n^r\sim\operatorname{Gamma}(a,b)\). Its raw rate is \(bn^{-(k+1)}\). At fixed \(n,a,b\), increasing \(k\) by one multiplies the prior mean of \(\lambda\) by \(n\). This is a dependence on the working order in the prior itself, even though the true smoothness \(s\) is unnecessary.  
   **Severity.** Minor.  
   **Suggested fix.** Give separate entries for B0 and B1 in that cell.

4. **The trade-off table assigns the wrong penalty update to B1 and P4.**

   **Location.** Section `sec:tradeoffs`, “Floor versus no floor,” line 1398, row “Sampler.”  
   **Claim.** The row gives “one extra Gamma draw” for B0–B1 and “truncated Gamma draw” for P1–P4.  
   **Evidence.** B1 changes the Gamma rate and introduces no extra block. B0 adds a draw for \(b\). P4's conditional density contains \(\exp\{-b_Kn\lambda^{-1/r}\}\), so a truncated Gamma draw would target a different conditional law. Proposition `prop:gibbs` and Table `tab:sampler` give the actual updates at lines 1367–1372.  
   **Severity.** Minor.  
   **Suggested fix.** List the additional Gamma block for B0, the rate change for B1, the truncated Gamma update for P1–P3 (plus the \(b\) block for P3), and the log-scale slice or adaptive rejection update for P4.

5. **The deterministic bound at \(c=1\) retains a positive term at small variation.**

   **Location.** Section `sec:answers`, Q1, line 1460, “The constant,” interpreting Corollary `cor:A1` at line 338.  
   **Claim.** The sentence says that at \(c=1\) the multiplier is of order \((V^*)^2\), and describes the minimizing \(c\) without excluding \(V^*=0\). Q1 includes polynomial truths.  
   **Evidence.** Substitution gives \(M_0[1+C_{bv}(V^*)^2]\), which tends to \(M_0\) as \(V^*\downarrow0\). At \(V^*=0\) the multiplier for general \(c\) is \(M_0c^{-1/r}\), strictly decreasing with no finite minimizer. For \(V^*>0\), differentiation gives \(c=[(2r-1)C_{bv}]^{-1/2}/V^*\). The comparison for the large VS radius is unaffected.  
   **Severity.** Minor.  
   **Suggested fix.** Give the \(c=1\) order as \(1+(V^*)^2\) and restrict the finite optimizer formula to \(V^*>0\).

**Verdict**  
The displayed contraction and scale-identification results stand on this review.  
The remaining corrections concern one scale-identification summary, one probability event, two prior-comparison entries and Q1 at small variation.  
**Claims filed: 0 fatal, 0 major, 5 minor.**
