# T21 Round 2 — Astra council review

Reviewed the changed ranges of the 31-page R2 manuscript at commit `436d109` against the R1 judge's X1–X18, HQ's D4 and frozen T-11 at `cf5d81e`. Line numbers refer to R2 merged.tex. W denotes the frozen T-11 WRITEUP.tex.

## Fix rulings

| Fix | Ruling | Verification |
|---|---|---|
| X1 | RESOLVED | Line 199 admits nonnegative envelopes tending to zero. All four displayed sequences qualify, and clipping at one gives the same class of laws. |
| X2 | RESOLVED | Lines 557, 564, 566 and 666 cover every integer \(n>r\), including \(n=\kappa^2\) when applicable. The conditional draw agrees with the early prior. |
| X3 | RESOLVED | Line 285 agrees with the maximum in line 340. The prior enters through \(\kappa,\kappa',B_1,n_1,n_S\). With those other quantities fixed, \(H\) enters through \(n_S\). |
| X4 | RESOLVED | Lines 89, 597, 606–610 and 644 give the default, both kernel prefactors, the normalized branch probabilities and the scalar draw at the shape boundary. |
| X5 | RESOLVED | The half-mean lower bound supplies the missing direction at lines 366, 425, 572 and 689. Lines 576–590 bound the minimal onset for fixed \(C_R>0\). |
| X6 | RESOLVED | Lines 647 and 652 specify the median and use \(2c<\ell_n\), which puts both endpoints of the closed window strictly below the floor. |
| X7 | RESOLVED | Lines 78 and 763 identify N4 as a posterior spread bound at every \(\tau\). The median restriction applies to the named sub-floor results. See W 527–546. |
| X8 | RESOLVED | Line 448 gives the class of the witnesses in lines 444–446, including \(\tau=1/2,\ \sigma_0=1,\ \theta^*=0\) and margins \((1,1/4,1/4)\). |
| X9 | RESOLVED | Lines 96, 622 and 637–645 separate the two D4 judgments. Rows 1–4 qualify on both. The naturality entries for rows 5–7 give the weak smoothing interpretation, non-standard family with scalar draw, and unassessed witness, respectively. |
| X10 | RESOLVED | Lines 68, 190, 193, 196, 360 and 696 distinguish the prior-only sufficient test at fixed \(H\) from the residual with unit-scale class constants. The retained polynomial factor has the stated order. |
| X11 | NOT RESOLVED → A1 | Both counterexamples prove the FALSE label at a prescribed floor. The new scope annotation at line 511 misclassifies N3. |
| X12 | RESOLVED | Lines 362–371, 398–410, 646, 652 and 697 give the trichotomy at a named floor, the window requirement for invoking Theorem II, and the two sufficient Gamma thresholds. The equality witnesses include \(b=0\). |
| X13 | RESOLVED | Lines 96, 203, 360, 425 and 761 define the level by exceedance. Concentration at a finite mean justifies a threshold a fixed positive distance above it. At fixed raw loss threshold, the unit-scale level varies as \(1/\sigma_0\). |
| X14 | RESOLVED | Line 264 uses the denominator at \(\tilde\theta=y\). Multiplication by \(e^{Q_*}\) and \(2c\lVert Dy\rVert_1\le 2^{r+2}cQ_*\) give the stated evidence bound (W 2216–2228). The separate expectation in W 1712–1714 is restricted to \(\Omega_u\) and \(K(\lambda)>Ax\) above the floor. W 1773 gives \(K(\ell_n)\le Ax\) at this target. |
| X15 | RESOLVED | Lines 554 and 666 distinguish the general headline window from the P4 calculation at target \(4\ell_n\). The latter uses \([2\ell_n,4\ell_n]\), \(\kappa V^*>1/4\) and the cited P4 hypotheses (W 393–400, 704–715, 2688–2694). |
| X16 | RESOLVED | Line 681 uses the exact increasing mass and decreasing threshold. The comparisons at 30, 150 and 200 establish the claimed bounds for the first admissible onset. |
| X17 | RESOLVED | Lines 530 and 743–752 add E1–E5 with the ruled attributions. For E1, a rate-\(n^{-r}\) exponential conditioned above \(\ell_n\) puts \(1-e^{-3\kappa n^{-1/2}}\) on \([\ell_n,4\ell_n]\). W 352 displays the general lower bound. The exact value carries the NEW tag. |
| X18 | RESOLVED | Line 662 restores the hypotheses of W 454–463. Line 667 labels the convexity sketch unchecked and unclaimed, identifies the two remaining proof steps, and retains OPEN. |

## A1. The new scope annotation puts N3 among the fixed-window results

**Location.** Fix-introduced, X11, Proposition R2.3 label, line 511.

**Claim.** The parenthetical list of “necessity results at constant windows” includes N3. This understates the range of the necessity result that survives the prescribed-floor counterexamples.

**Evidence.** In W 543, equivalently R2 line 435, take \(c_n=a_r\log n\). This satisfies the window condition eventually and diverges. A prior can put positive mass at \(c_n\) and all its remaining mass at \(\ell_n\). Every fixed window \([c,2c]\) is then empty eventually, yet N3 applies and rules out uniform consistency over its median A/B class. Example R2.3(a) has no such low mass eventually. Example (b) has it but only claims contraction over each fixed tail class. Both proofs stand.

**Severity.** Minor.

**Suggested fix.** Replace the sentence at line 511 with “N1, N2, Corollary 10 and Proposition 11 continue to apply at constant windows. N3 continues to rule out positive mass at or below \(a_r\log n\) infinitely often under uniform consistency over its median A/B class.”

## Independent checks on the fix-introduced statements

| Fix-introduced item and changed lines | Result | Independent calculation or source check |
|---|---|---|
| Lemma 2(f) and slack, 68, 190, 193, 196 | checked-correct | The quotient eventually exceeds \(D_0+1\) for each fixed finite \(D_0\). The residual is then at most \(e^{-d_n}\le 1/(ed_n)\), also when \(p_n=0\). A strict exponent gap gives a numerator of at least \(\eta n\) eventually, and \(n/d_n\to\infty\). From line 314, \(2/\sqrt{x}\le\kappa'^{1/(2r)}d_n^{-1/2}\). Raising to power \(r\) gives the stated factor. |
| Lemma R2.1 and \(c_\Gamma\), 366, 374–396 | checked-correct | For \(Y\sim\mathrm{Gamma}(a,1)\), Markov applied to \(e^{-Y}\) gives \(e^{a/2}2^{-a}\). For real \(a\ge4\), the density increases on the unit interval ending at \(a/2\). Its left endpoint value, using the stated Stirling bound, is at least \(\sqrt{2/\pi}\,a^{-1/2}e^{-a\psi(1/2)}e^{1-1/(12a)}(1-2/a)^{a-1}\). The last power is at least \(e^{-2(a-1)/(a-2)}\ge e^{-3}\), giving exactly \(c_\Gamma=\sqrt{2/\pi}\,e^{-2-1/48}\). Rescaling by the rate and continuity at the floor justify both logarithmic inequalities. For \(a_n=c_an\), division by \(n\) gives \(b(\kappa)=c_a\psi(1/2)\). |
| Proposition 16(b), second sentence, 88, 572, 584, 592, 594 | checked-correct | \(n>r\ge2\) implies \(a_n=n(1+\log n)>4\), and \(\log a_n=O(\log n)\). The lower bound on \(p_n\) supplies the upper bound on \(-\log p_n\). The upper-tail and lower-tail Chernoff bounds are in W 967 and 980. At a different fixed fraction \(0<x<1\), line 594 asserts only the Chernoff lower bound on the exponent. |
| Proposition 16(f) and onset, 425, 576–580, 586–592 | checked-correct | Superexponential decay makes \(d_np_ne^{Hn+D_0d_n}\to0\) for each fixed \(H,D_0\), so a smallest admissible integer exists for every \(C_R>0\). At that integer, \(Hn-\log C_R\le-\log p_n\). Part (b), \(a_n\le n^2\), \((\log n)/n\le1/e\), and \(n\ge3\) give \(H\le\psi(1/2)\log(en)+1/e+\frac13\log^+(C_R/c_\Gamma)\). Inversion gives the displayed lower bound for the onset of the hypothesis. |
| Conditional G-L comparison, 689 | checked-correct | At the specified floor the ratios \((-\log p_n)/(n\log n)\) tend to \(\log 2-1/2\) and \(\log 2\) in items 5 and 6. For the witness the ratio is at least \(\kappa n^{r-3/2}/\log n\to\infty\). These comparisons concern the hypothetical threshold only. |
| Proposition R2.2, 362–370, 398–410, 646, 652 | checked-correct | The strict cases follow from the liminf test and its necessary inequality at that same floor. For both equality witnesses, \(1-p_n\ge1/2\ge e^{-d_n}\) and \(-\log(p_n)/n\to b\). At \(H=b\) the residual times \(d_n\) is \(\tfrac12 d_ne^{D_0d_n-\sqrt n}\to0\) or \(\tfrac12 d_ne^{D_0d_n}\to\infty\), since \(d_n=o(\sqrt n)\). The half weight keeps the window nonempty at \(b=0\). For row 8, W 967 gives the threshold \(H<c_a\psi(x)\) for \(0<x<1\). A window with upper endpoint twice the mean has mass tending to one by the two Chernoff tails. |
| Proposition R2.3(a), 491–497, 504–507 | checked-correct | At the prescribed floor, the strict sub-floor event and the singleton window each have mass \(1/2\). At the analysis floor \(\ell_n/2\), the sub-floor mass is zero and the closed window ending at \(\ell_n\) has mass one. W 334–335 applies with constants \((\kappa/2,\kappa,0)\), uniformly for the stated truths and A/B laws at the fixed \(\tau\). |
| Proposition R2.3(b), 498–504, 509–511 | checked-correct for the counterexample; A1 for its scope annotation | The exponential component puts positive mass below every \(c>0\). At the prescribed floor the mass differs from \(1/2\) by at most \(e^{-n^2}/2\). At half that floor the leakage is at most \(e^{-n^2}\), and the window holds at least \(1-e^{-n^2}\ge e^{-(\log2)d_n}\). With \(C_R=1\), Theorem II(ii) gives common \(M,C\) and onset \(n_0(H)\) on each stated tail class. |
| Log-uniform branch and draw, 557, 564, 566, 666 | checked-correct | If \(r<n\le\kappa^2\), the prior and conditional both concentrate at \(\ell_n\), including when the two formal endpoints coincide. Otherwise the interval has positive log length \(\log(\sqrt n/\kappa)\). Multiplication by \(\lambda^m e^{-U\lambda}\) gives the stated truncated Gamma kernel. The same split applies to raw \(\kappa\) in Q1. |
| Ramp-Pareto kernels and weights, 89, 597, 606–610, 644 | checked-correct | With \(\alpha=1\), the kernels are \(\varrho_n^{-a_n}\lambda^{m+a_n-1}e^{-U\lambda}\) below the knee and \(\varrho_n\lambda^{m-2}e^{-U\lambda}\) above. Their integrals \(I_\pm\) include these prefactors, so the normalized weights are \(I_\pm/(I_-+I_+)\). For \(m=1,\ U>0\) the upper integral is finite even with power \(-1\). For \(m>1\) its Gamma shape is \(m-1\). In general at \(U=0\) the upper integral converges exactly for \(m<\alpha\). The posterior assigns zero probability to the proper subspace \(D\theta=0\). The log-ratio change of variable gives densities proportional to \(e^{a_n z}\) on \(z<0\) and \(e^{-\alpha z}\) on \(z\ge0\). |
| H2 Q1, 98, 656, 662, 666–668, 760 | checked-correct | W 454–469 supplies raw independence, a fixed positive IG prior, the raw hard floor and window, A/B, bounded variation radius and every fixed \(\tau\). The constants in (a) depend on \(H\), and (M) supplies the tail in (b). Rows 1–4 meet those prior conditions. Rows 5–7 lack the hard floor. The product choice matches the ruling. |
| H2 Q5 and D4 quotation, 98, 358, 521, 674–675 | checked-correct | At fixed scale, \(\kappa_u=\sigma_0\kappa=1.5\times10^{-5}\) at \(0.15\). Under \(y\mapsto cy\), using the same raw penalty on the rescaled data gives effective floor \(c\kappa\) in the original units for \(c>0\). The ruling includes both the data-free units convention and disclosure of the unit dependence. Line 358 reproduces the two added HQ clauses through the T22 errata sentence, with the heading parenthesis omission identified. The earlier revision note is also explicitly omitted. |
| H2 Q3, 98, 681, 683 | checked-correct | W 637–648 gives the family and raw default. At \(a=\alpha=1\), taking the survival ratio conditional on \(\lambda\ge\ell_n\) gives \(1-(\beta+\ell_n)/(\beta+q\ell_n)\). At \(q=4\), \(k=2\), the values are approximately \(0.498\) for \((n,\beta)=(30,1)\), and \(0.0745,\ 0.138\) for \((150,1000),(200,1000)\). They lie respectively above, below and above \(e^{-n^{1/6}}\). At \(n=100,\beta=1000\), the mass is \(30/1040\). The ratio \(\beta/\kappa=10^7\) survives conversion of units. |
| X18 sketch and §13, 667, 768–780 | checked-correct for labels | The sketch explicitly says “unchecked, not claimed” and keeps the option OPEN. The §13 heading and introduction apply the unreviewed, unclaimed designation to all seven entries. |

## Outside scope (not a claim)

The exponent-only wording on the decision sheet (line 96) carries forward R1 A11, which the judge made optional under X12. The per-specification D4 rulings are present.

## Verdict

Seventeen fixes are resolved. X11 has one minor scope correction at line 511.  
Both prescribed-floor counterexamples and all other fix-introduced proofs and bounds check out.  
The remaining edit concerns the description of N3. Theorem II and the H2 product rulings stand.
