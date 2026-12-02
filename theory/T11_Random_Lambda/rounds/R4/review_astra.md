# T-11 R4 · Standing reviewer 3

Frozen text 3a720ee. Line numbers refer to the frozen TeX source.

1. **Gg does not satisfy the hypothesis of the all-rows counterexample.**  
   **Location** — Summary and Answers, thm:V1 and par:poly, lines 126 and 1467. See the definition of L2 at lines 271–275, lem:grow(d) at line 971, and the implementation record at line 3004.  
   **Claim** — R3 Fix 2 correctly scopes the positive polynomial result to the beta-prime prior. Its new final sentence uses Gg to refute a statement about priors with L1 and L2 “on the rows of” the rates table. Gg is a counterexample if only the working-order window is required. It is outside the class if all listed windows are required.  
   **Evidence** — On the Sobolev row the ratio of the window scale to the Gg mean grows as \(n^{1/[2(2r+1)]}/c\). Lem:grow(d) proves that this window fails L2 for the Gg candidate; it also proves failure on each BV row with \(s<r\). The Gg lower bound and the positive beta-prime result are both unaffected.  
   **Severity** — Minor.  
   **Suggested fix** — End both passages after the correctly scoped beta-prime result. To keep the Gg example, say “L1 and L2 **on the working-order row alone** do not imply this polynomial rate.”

2. **The DET paragraph still quotes a ratio that its source corrected.**  
   **Location** — G1/G2, sec:pairing, DET-oracle item at line 1219 and V-b at line 1201. Source: ENG_THEORY_PLAN.md, lines 435–441, at task commit 36348de.  
   **Claim** — The corrected three-of-four comparison agrees with the four reported means. The last sentence of the same item still gives the old “30 to 130 times” figure for \(c=1\), immediately after the revised “11 to 150 times” figure.  
   **Evidence** — The cited log explicitly replaces 30–130 with 11–150 because the old range omitted VS at \(n=250\). The write-up itself gives about 0.153 there for the baseline and 0.0137–0.0141 for the learned arms, a ratio of about 11.  
   **Severity** — Minor.  
   **Suggested fix** — Delete the final sentence of line 1219. The first sentence already gives the corrected comparison.

3. **Finite mean and trend consistency do not suffice for the learned scale to track the mean check loss.**  
   **Location** — Summary claim table, tab:status, line 159; Main results, prop:scaleid(b), lines 511–519 and 521; fixed versus learned scale discussion at line 1413.  
   **Claim** — The statement at line 514 correctly requires \(Q_*/n-s_n\to0\) in probability. The claim table and the explanatory text omit that assumption when describing what is proved. It does not follow from independent observations, bounded mean check loss and posterior trend consistency.
   
   **Evidence** — Take the median and zero truth. Independently for each \(i\), draw a uniform \(U_i\) on \([-1,1]\). With probability \((i+1)^{-2}\), replace it by either sign of \((i+1)^2\), equiprobably. All observations have the same median and common admissible A/B constants. The mean check loss of observation \(i\) is \(\{1-(i+1)^{-2}\}/4+1/2\), so \(s_n\to3/4\). Almost surely only finitely many replacements occur. The strong law for the underlying uniforms therefore gives \(Q_*/n\to1/4\) almost surely. With deterministic \(\lambda=n^{r-1/2}\) and an IG scale, cor:A1L(a) with \(H=1\) gives posterior trend consistency since \(\Pr(Q_*/n>1)\to0\). By line 2641 the per-observation fitted check loss differs from \(Q_*/n\) by a quantity tending to zero in posterior probability. The displayed IG conditional then concentrates at \(1/4\), whereas the asserted population target tends to \(3/4\). This example uses one fixed sequence of independent laws and uniformly bounded first moments.  
   **Severity** — Major.  
   **Suggested fix** — Restore “\(Q_*/n-s_n\to0\) in probability” alongside trend consistency and \(\sup_ns_n<\infty\) wherever the general implication is summarized. For the paper's Gaussian design, bounded second moments supply the missing law of large numbers. The displayed proposition needs no change.

4. **The Gamma-cap inequality in the claim table misses its upper-tail condition.**  
   **Location** — Summary, tab:status, prop:cap row at line 189; Further results, prop:cap, lines 1317–1322 and proof at line 2347.  
   **Claim** — The table prints the exponential bound without \(x=b_0cn^{k+1/2}/A_n>1\). As a finite-sample bound it fails without that restriction.  
   **Evidence** — Fix \(n>r\) and a data vector. As \(c\downarrow0\), the posterior probability on the left tends to one because the prior and posterior are supported on positive penalties. On the right, \(x\downarrow0\) and \(x-1-\log x\to\infty\), so the expression tends to zero. The proposition and its proof correctly restrict \(x\).  
   **Severity** — Minor.  
   **Suggested fix** — Include the definition and condition \(x>1\) in the claim-table cell, or quote just the unconditional posterior-mean cap there.

5. **The G1/G2 introduction assigns the working-order truth condition to every guarantee above a floor.**  
   **Location** — G1/G2, sec:g1g2, line 945; Further results, prop:high at lines 1281–1285 and prop:bv(b) at lines 1326–1331.  
   **Claim** — The blanket statement that “every guarantee above a floor” assumes \(V^*\le\bar V\) conflicts with the note's own rough-truth result for a floored prior.  
   **Evidence** — Take \(r\ge2\), the unit step \(s=1\), exact ALD, and P1. Prop:P12 supplies the window and support required by prop:high, which yields the vanishing squared radius \(n^{-1/(2r)}\). On this very truth prop:bv(b) gives \(V^*\asymp n^{r-1}\) along even \(n\). No fixed \(\bar V\) bounds it.  
   **Severity** — Minor.  
   **Suggested fix** — Limit the sentence to the headline and its faster within-working-order rows. Prop:high states its own BV-order-\(s\) class and noise assumptions.

6. **The current claim table and lemma label give the wrong review status for lem:grow(c).**  
   **Location** — Summary, tab:status, line 193; G1/G2, label immediately after the proof of lem:grow at line 1012.  
   **Claim** — Both present-tense entries say part (c) has yet to undergo a blind round. That was its status before R3.  
   **Evidence** — R3 rulings, §1 and §5, explicitly record that all three reviewers verified part (c) independently and that the proof stood. The R4 implementation record confirms that the proof is unchanged. A pending closure decision for the full document is distinct from whether this lemma has been reviewed.  
   **Severity** — Minor.  
   **Suggested fix** — At those two current occurrences write “new after R2; reviewed in R3.” The clearly identified historical status paragraph may retain the original wording.

**Verdict** — R3 Fixes 1 and 3 are resolved. Fix 2 scopes the positive result correctly but misstates which windows its Gg example meets.  
The displayed scale-identification proposition is sound; its general summary drops an essential law-of-large-numbers assumption.  
**Filed 6 claims — 0 fatal, 1 major, 5 minor.**
