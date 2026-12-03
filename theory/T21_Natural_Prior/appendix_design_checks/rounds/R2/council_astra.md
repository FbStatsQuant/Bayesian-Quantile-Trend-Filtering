# T21-APPX-1 · Astra · Round 2

**Fixes-only verdict.** Sixteen fixes are resolved. Four need local corrections before WD handoff. All three-place mixed-normal margins, all four restored Beta entries, all 23 daggers, and the verdicts for all 66 design cells stand.

The review is against the requested `dd5e3a8` source and its 23-page PDF. The reviewed files match that revision in the shared checkout. Line references below are to R2 `merged.tex`. The numerical checks were done by hand.

## X1–X20

| Fix | Ruling | Evidence |
|---|---|---|
| X1 | RESOLVED | r:398–416, 425, 436. The finite initial segment is covered in both conditions. The boundary exceedance tends to \(1/2\). The strict half-line and the finite-exponent criterion follow. |
| X2 | NOT RESOLVED | r:212–254, 554. D5(e), the certified table and all dagger decisions pass. Several six-place evaluations of the lower chord at r:247 need correction (A1). |
| X3 | RESOLVED | r:309–313, 469, 471, 549, 553. The four partial-derivative bounds have definitions and scale factors. The recursion bounds derivatives of the quantile and gives \(\tilde m_3\le230.6\) at the median. |
| X4 | RESOLVED | r:470, 477–488, 527, 555. The fourth derivative and every coefficient in \(\tilde m_4\) check. Only sharpness remains open. |
| X5 | RESOLVED | r:120–123, 128, 423, 545. The four exclusion cutoffs round down. At scale \(0.15\) the exact cutoff is \(\varphi(0)/0.45\), and \(64(10/3)^7\simeq 292638\). |
| X6 | RESOLVED | r:72, 122, 128, 553. Multiplying \(\varphi(0)\) by \(1/3+1/(8n)+1/(24n^2)\) gives scales \(0.13303064\ldots\) and \(0.1329932\ldots\) at the two pilot sizes. |
| X7 | RESOLVED | r:470, 541. The median Beta addend near \(804.345\) is covered by \(804.4\). |
| X8 | RESOLVED | r:281, 540. Subtracting the sine term gives \(7267.2793-34.9025\simeq7232.3768\) before the negligible Gaussian tail correction. The lower bound \(7232.3\) is safe. |
| X9 | RESOLVED | r:391, 527, 543, 553. The even terms of the shifted-normal integral give the stated nonnegative series. The mixed moment has a compact one-dimensional maximum. The Gaussian median ceilings use outward rounding. |
| X10 | RESOLVED | r:495. The fitted Gamma puts asymptotic mass one below the growing floor. The paragraph gives the separate prior and fixed-scale reasons and describes the learned-scale corollary correctly. |
| X11 | NOT RESOLVED | r:252, 505. The four close daggers stand. The new assertion that every one of their gaps is *at most* \(0.00014\) fails for the Beta entry at \(0.93\) (A2). |
| X12 | RESOLVED | r:140, 171, 185–189, 236–241, 247, 505, 536. The certificate has positive slack. Each of the four restored entries lies strictly below its analytic lower bound. |
| X13 | RESOLVED | r:140, 195, 247, 535. The three ruled evaluations read \(1.4185,0.5659,5.6515\), and \(\Phi(1.24485)\simeq0.89341\). The text distinguishes the grid and analytic rounding conventions. |
| X14 | RESOLVED | r:74. The stated factors distinguish the quantile addend from the signal. For example \(323.7/9.49\simeq34.1\), \(230.6/1.52\simeq152\), and \(166.4/161.7<1.03\). |
| X15 | RESOLVED | r:63, 309, 316, 403, 507, 522, 541. The inequalities point outward, the variance envelope is an available choice of \(v\), and W5 distinguishes the limiting and grid values. |
| X16 | RESOLVED | r:425–426. The sufficient primary levels distinguish the two normal families from Beta. Theorem 1 retains the data-free prior, support and window hypotheses. |
| X17 | NOT RESOLVED | r:86, 425. The \(D_0\) formula, its dependence and the Phase A Definition 1 citation pass. The new raw-prior sentence asserts an actual change of exponent at every change of scale (A3). |
| X18 | RESOLVED | r:65, 138, 495. The WD paragraph distinguishes \(H_M\) and \(H\). The notation paragraph identifies the two uses of \(\kappa\) and of \(k\). |
| X19 | NOT RESOLVED | r:503, 508, 519, 547. W1 and the exact lower-end cutoff pass. W6's strict upper-end inequality at \(\tau=0.96\) includes design points that do not cross (A4). |
| X20 | RESOLVED | r:124, 203. The learned-scale row keeps A, B and the original-unit radius and identifies (M) among the tail conditions. D4 has its PROVED and [F] tags. |

## Fix-introduced claims

**A1 — fix-introduced, X2, r:247 (C20 at r:554). Minor.** The six-place mixed-normal lower-chord list exceeds the precision of several of its hand values. At the median the analytic expression itself gives
\[
 \sqrt{1.84}\,\varphi(0)
 \left(1-\frac{0.0184}{6}+\frac{0.0184^2}{40}
             -\frac{0.0184^3}{336}+\cdots\right)
 =0.5394967\ldots .
\]
The first omitted term in parentheses is less than \(4\times10^{-11}\). Thus \(0.539499\) is too high by more than two units in the displayed last place. At \(a_\tau=.05,.04,.02,.01\) I get respectively \(0.1250293\ldots,0.1037493\ldots,0.05715947\ldots,0.03091660\ldots\). Replace the approximate six-place list with the nearest values in the C20 table below. Keep the three-place certified entries and the five-place \(0.12503\) at r:140.

**A2 — fix-introduced, X11, r:252. Minor.** For the Beta lower extremum at \(\tau=.93\), subtracting the displayed *rounded* extremum \(0.39586\) from \(0.396\) understates the gap. A one-sided hand check uses the same \(t_0\) as X12. Since \(\gamma=\min_t k(t)/t\),
\[
 \gamma\le \frac{k(t_0)}{t_0}
 =0.31342+\frac{k(t_0)-0.31342t_0}{t_0}<0.31346676.
\]
Write \(B(g)=0.7(1-0.07^g)\). Here \(B(0.31342)<0.39582140\) and \(0<B'(g)<0.81\) for \(g\ge0.31342\). Hence \(B(\gamma)<0.39582140+0.81(0.00004676)<0.39585928\). The gap exceeds \(0.00014072\). Delete the asserted maximum or describe the largest gap as *about* \(0.00014\). All four signs and W3 stand.

**A3 — fix-introduced, X17, r:425. Minor.** Computing \(b(\kappa)\) from the law of \(\sigma_0\lambda_{\rm raw}\) is required. Its numerical value can stay constant. For example, write \(\ell_n=\kappa n^{r-1/2}\). A data-free raw prior can put mass \(e^{-cn}\) at \(1\) and the balance at \(2\ell_n\), with \(c>0\). For every fixed \(1\le\sigma_0\le2\), the transformed lower atom eventually lies below the floor and the upper atom lies in \([2\ell_n,4\ell_n]\). Thus \(p_n=e^{-cn}\) eventually and \(b(\kappa)=c\) throughout that scale interval, even with a valid comparison window. Change “itself changes with \(\sigma_0\)” to “can depend on \(\sigma_0\).” The strict coverage criterion stands.

**A4 — fix-introduced, X19, r:508 (W6). Minor.** The upper distance is \((1-\tau)^{1/(11-10u)}\). It is strictly below \(0.1\) exactly when
\[
 u>\frac{11+\log_{10}(1-\tau)}{10}.
\]
At \(\tau=.96\) the threshold is \(0.960205999\ldots\). For example \(u=15361/16000=0.9600625\) meets the printed \(u>0.960\), but its distance exceeds \(0.1\). Give the exact inequality in W6 and mark the decimals as approximations. If only sufficient three-place thresholds are wanted, \(u>.985,\ u>.961,\ u>.900\) work at the three stated levels.

## Independent recomputations

### X1 · D12(a), (c), (d) · checked-correct

Let \(S_n=\sum_iX_i\). For \(H\sigma_0>\limsup\mu_n\), take half the gap as \(\delta\). Eventually \(nH\sigma_0-E S_n\ge n\delta\) and \(\operatorname{Var}(S_n)\le nv\), giving \(P(S_n>nH\sigma_0)\le v/(n\delta^2)\). Before \(N_0\) use 1. Phase A Definition 3 admits that sequence. In original units take \(\sigma_0=1\). For \(r=k+1,\ k\ge1\), \(n^{-1}\le n^{-1/(2r)}\) and \(N_0^{1/(2r)}n^{-1/(2r)}\ge1\) on the initial segment. This gives exactly the maximum in (c).

For the boundary, cellwise integration of \(|m(i/n)-m(u)|\le\|m'\|_\infty(i/n-u)\) gives \(|n\mu_n-nh_\tau|\le\|m'\|_\infty/2\). The Gaussian scale and the Beta mean formulas are smooth on the closed design interval. For the mixture, \(F_x(u,q)>0\) and the implicit quantile is smooth up to both ends. Each check loss has strictly positive variance. Continuity of its second moment follows by bounded support for Beta and Gaussian domination for the two normal families. Thus \(B_n^2=\sum_i\operatorname{Var}(X_i)\sim n\int_0^1s^2(u)\,du\), with positive integral. The centered third absolute moments have a uniform bound for each family and level, giving Lyapunov ratio \(O(n^{-1/2})\). The standardized boundary tends to zero, so the strict exceedance tends to \(1/2\). Combined with (b), the admissible sets are exactly \(H>h_\tau/\sigma_0\) for (T) and \(H_M>h_\tau\) for (M).

The Gaussian grid sum uses \(\sum i^2=n(n+1)(2n+1)/6\). At \(n=4\) its scale factor is \(47/128=0.3671875\), against \(1/3\) in the limit. At the median these give \(0.14649\) and \(0.13298\) to five places.

### X2 · D5(e) and C20 · proof, Table 3 and daggers checked-correct; r:247 has A1

For \(T=\Phi^{-1}\circ F_u\), D4 gives \(c_-=\sqrt{1.84}\le T'\le c_+=\sqrt 2\). Integrating from the quantile sandwiches \(T(q+z)-z_\tau\) between the signed increments \(c_-z,c_+z\). Monotonicity of \(\Phi\) gives the absolute comparison for both signs. At \(u=1\) the transport is affine with slope \(c_+\). At \(a=|z_\tau|\) the outward Gaussian density is everywhere at most its inward counterpart at equal distance. Its average over the outward segment decreases with length. The inward average increases up to \(L\) for every non-median level since \(a\ge c_+L\). Consequently
\[
 B=10[\Phi(a+c_-/10)-\Phi(a)],\qquad
 U=10[\Phi(a)-\Phi(a-c_+/10)] .
\]
Here \(B\) is a lower bound and \(U\) the exact upper extremum. At the median the latter is the limiting chord \(c_+\varphi(0)=1/\sqrt\pi\). This distinguishes attainment in \(u\) from the limit in \(z\).

For the decimals, \(\Phi(a)=1-a_\tau\) exactly. I expanded \(\Phi(x+h)\) at a nearby tabulated normal point, integrating \(\varphi(x)e^{-xs-s^2/2}\) from \(0\) to \(h\). The first terms after division by \(\varphi(x)\) are \(h-xh^2/2+(x^2-1)h^3/6+(3x-x^3)h^4/24+(x^4-6x^2+3)h^5/120\). For example the outward arguments at .05 and .02 are \(1.78050023\) and \(2.18939551\). Expanding about \(1.8\) and \(2.2\) gives CDFs \(0.96250293\ldots\) and \(0.985715947\ldots\).

| \(\tau\) | \(B\), nearest six places | \(U\), nearest five places | Elementary lower | Certified lower (printed) | Certified upper (printed) |
|---|---:|---:|---:|---:|---:|
| .05, .95 | .125029 | .16364 | .035 | .125 (.125) | .164 (.164) |
| .25, .75 | .410691 | .46993 | .217 | .410 (.411) | .470 (.470) |
| .50 | .539497 | .56419 | .439 | .539 (.540) | .565 (.565) |
| .90 | .217875 | .27116 | .078 | .217 (.218) | .272 (.271†) |
| .93 | .164578 | .21041 | .052 | .164 (.165) | .211 (.210†) |
| .96 | .103749 | .13779 | .027 | .103 (.104) | .138 (.138) |
| .97 | .081230 | .10985 | .019 | .081 (.081) | .110 (.110) |
| .98 | .057159 | .07917 | .012 | .057 (.057) | .080 (.079†) |
| .99 | .030917 | .04447 | .005 | .030 (.031) | .045 (.044†) |

The three distinct printed lower values .125, .081, .057 are certified. The bound alone does not decide the other printed lowers. The mixed-normal upper column contributes four daggers, the Gaussian columns \(9+4\), and the Beta columns \(2+4\), for 23. The analytic median upper rounds upward to .565 as marked in Table 3.

### X4 · fourth derivative and C21 · checked-correct

Apply \(D=\partial_u+q'\partial_x\) along the quantile curve. Since \(F\) is affine in \(u\), applying \(D\) to the third identity and collecting terms gives
\[
 0=F_xq^{(4)}+4(F_{ux}+F_{xx}q')q'''
       +3F_{xx}(q'')^2+12F_{uxx}q'q''
       +6F_{xxx}(q')^2q''+4F_{uxxx}(q')^3+F_{xxxx}(q')^4 .
\]
In particular the \(12\) comes from \(3+3+6\), and the \(4\) on \(F_{uxxx}\) from \(3+1\). The third derivative of each component CDF in \(x\) is \(\varphi''(t)/\varsigma^3\). Differencing the components gives \(|F_{uxxx}|\le2\tilde E\). The fourth derivative is a weighted average of \(\varphi'''(t)/\varsigma^4\), bounded by \(K=(T^3+3T)P/\varsigma^4\). With \(m_j=\tilde m_j\), division by \(F_x\ge h_*\) yields the numerator
\[
 4(\tilde D+\tilde C m_1)m_3+3\tilde C m_2^2+
 6(\tilde E m_1^2+2\tilde Gm_1)m_2+8\tilde E m_1^3+K m_1^4 .
\]
This is r:486 term for term. The interval has length one, so the same constant bounds the integral used in Table 7.

### X12 · certificate and Beta cells · checked-correct

Put \(g=.31342\) and \(t_0=\log(10g/(1+g))\). The second derivative of \(k(t)-gt\) is \(Le^t/(1-Le^t)^2>0\), and \(Le^{t_0}=g/(1+g)\) lies in \((L,1)\). For the first operand, use \(1+g=(21/16)(1+.00092/1.3125)\). For \(t_0\), use \(10g=3.125(1+.002944)\). The logarithm series gives
\[
 \log(1+g)=.2726344223\ldots,\quad t_0=.8697395358\ldots,\quad
 gt_0=.2725937653\ldots .
\]
The minimum therefore exceeds \(0.00004065\). Both seven-place operands and the sign in r:187 pass.

Substituting \(w=1-\tau\) gives the bound \(10w[1-\exp(g\log w)]\). For example at \(w=.25\), the exponent magnitude is \(.4344923787\ldots\), giving \(.8810167\ldots\). At \(w=.03\), the magnitude exceeds \(\log 3\) by \(.00041309\ldots\), giving \(.2000413\ldots\).

| \(\tau\) | .75 | .90 | .93 | .95 | .96 | .97 | .98 | .99 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Bound, hand approximation | .881017 | .514063 | .395821 | .30447550 | .254146 | .200041 | .141313 | .076387 |
| Certified table entry | .881 | .514 | .395 | .304 | .254 | .200 | .141 | .076 |

At .95 the unrounded bound is \(.3044755004\ldots\), so the reported .304475 is a valid downward six-place value. At .75, .90, .96 and .97 the analytic lower bounds exceed the four restored table entries by approximately \(0.0000167, 0.0000630, 0.0001462, 0.0000413\), respectively.

## Stale restatements and H1

| Changed restatement | Independent check |
|---|---|
| r:144, 252 | D5(e) supplies the exact mixed-normal upper and its attribution. The expanded dagger scope counts 23. R1 rulings §3 supports the historical Gaussian/Beta recomputation. The new X11 maximum at r:252 is separately ruled in A2. |
| r:436, 545 | D12(b)/(c) excludes levels below the mean limit and (d) excludes equality, in original units for (M). At scale .15, \((2J)^6=64(10/3)^7\) and the downward four-place cutoff is .8865. |
| r:536 | The convex minimum at \(t_0\) certifies .31342, as recomputed above. |
| r:541 | Substitution of \(\kappa=-\log(.95),\log2\) in \(100\kappa[A(1)-A(1/11)]\) reproduces the limit endpoints near 9.488 and 45.197. The supplemental ceiling is 804.4. |
| r:553 | At the mixture median \(h_*=e^{-.16}/\sqrt\pi\), giving \(\tilde m_1\simeq2.080,\tilde m_2\simeq13.83,\tilde m_3\simeq230.58\). The Gaussian moment \(2^{-7/12}\Gamma(13/12)/\sqrt\pi\simeq.36084\) gives the worked \(H\simeq3.783\); the pilot scales agree with X6. |
| H1, r:52, 533 | Both describe R2 pre-review. R1 rulings §3 records the non-author recomputations of C1–C19. Both lines reserve the changed items for R2, and r:554–555 identify C20 and C21. |

**Outside scope (not a claim).** None.

## Three-line verdict

**WD handoff should wait for A1–A4.** All four corrections are local to changed R2 text.  
**The mathematics supporting the design verdicts stands.** The boundary is excluded, the exact mixed-normal upper margins and fourth-derivative bound hold, and the Beta certificate passes.  
**All 66 design verdicts, all certified Table 3 cells and all 23 daggers stand.**
