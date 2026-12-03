# T21-APPX-1 · Astra · Round 1

Review of `merged.tex` and its 20-page PDF at `3686195`. Locations below are TeX source lines. The four **data** checks hold on the 66 benchmark cells. I would return the appendix for corrections before sending its numerical claims or WD notes to the paper.

## Findings

**A1 · Major · Lines 212, 215, 238–242, 467, 481, 489 (mixed-normal margins).** The upper extremum is known at **every** benchmark level. Four printed upper constants are too small. Put \(T_u(x)=\Phi^{-1}(F_u(x))\). Lemma D4 gives
\[
 \sqrt{1.84}\le T_u'(x)=f_u(x)/h(F_u(x))\le\sqrt2,\qquad T_u(q)=z_\tau .
\]
Thus on either side of \(q\), the absolute increment at distance \(d\) is bounded above by the increment for a single Gaussian of SD \(1/\sqrt2\) on the same side at distance \(d\). At \(u=1\) there is equality. For \(a=|z_\tau|>0\) in the table, \(a>\sqrt2L\), so the largest chord goes toward the mode and has length \(L\). The exact upper constant is \(10[\Phi(a)-\Phi(a-\sqrt2/10)]\). At the median it is \(1/\sqrt\pi\), approached as \(d\downarrow0\). The following hand values are ordered by \(a_\tau=.50,.25,.10,.07,.05,.04,.03,.02,.01\):
\[
 .56419,\quad .4699,\quad .2712,\quad .2104,\quad .1636,\quad
 .1378,\quad .1099,\quad .0792,\quad .0445\ \text{(approximately)} .
\]
Consequently the printed uppers at \(\tau=.90,.93,.98,.99\) need respectively **.272, .211, .080, .045** if used as outward constants. The other printed uppers suffice, including the symmetric partners of .25 and .05. As an independent sign test I used
\[
 \frac{\sqrt2\varphi(a)}{c}\int_0^c e^{at-t^2/2}\,dt,\qquad c=\sqrt2/10.
\]
The lower comparison gives \(\underline f^*\ge10[\Phi(a+\sqrt{1.84}/10)-\Phi(a)]\). For example it exceeds .125 at \(a=1.64485\), .081 at \(a=1.88079\), and .057 at \(a=2.05375\). Those printed lower entries are also admissible. Keep D5's conservative bounds if desired. Correct the blanket OPEN verdict, the assertion that the printed mixture entries are uncontradicted, and the statement that the mixture extrema sit in the interior. The upper extremum is already witnessed by a design endpoint.

**A2 · Major · Lines 66, 115, 379–400, 483, 489 (sharp level and cutoff).** \(h_\tau/\sigma_0\) is an **infimum**, and for these designs the boundary fails. Write \(m(u)=E X(u)\), \(s_X^2(u)=\operatorname{Var} X(u)\), \(X(u)=\rho_\tau(\varepsilon_u-q(u))\). The three explicit mean formulas give \(m\in C^1[0,1]\), including the mixture by the implicit function theorem. Hence \(\mu_n-h_\tau=O(n^{-1})\). The check loss is nonconstant at every \(u\). Its variance is continuous by dominated convergence in the component integrals, with \(n^{-1}\sum_i s_X^2(i/n)\to v_*>0\). The centered third absolute moments are uniformly bounded, by bounded support or the bounded-scale Gaussian envelopes. The Lyapunov ratio is \(O(n^{-1/2})\), so the independent triangular-array CLT gives
\[
 P(Q_*/n>h_\tau)\longrightarrow 1/2 .
\]
Both (T) and (M) fail at equality. For **every** \(H\sigma_0>h_\tau\), including levels below \(\bar\mu\), take \(\delta=(H\sigma_0-h_\tau)/2\), use \(t_n=v/(n\delta^2)\) eventually and \(1\) at the finitely many earlier sizes. This step is missing from the implication after D12(a), which used \(\sup_n\mu_n\). The compatible levels form the **open** half-line. At \(b(\kappa)=h_\tau/\sigma_0\) no common level exists for these designs, although the *prior alone* can go either way at its exponent. State the cutoff as \(b(\kappa)>h_\tau/\sigma_0\), which also covers \(b(\kappa)=0\) without division. Retain the other prior hypotheses.

**A3 · Major · Lines 400–401, 432, 457 (which assumptions suffice).** The last sentence of item 3 in §5.2 drops \(\Lambda0,\Lambda1\); the data checks plus support alone do not suffice for Theorem 1. For instance a deterministic prior concentrated at \(e^n+\ell_n\) meets support but has zero mass in every fixed rate-level window for large \(n\). Restore the data-free and window hypotheses, with mass at least \(e^{-B_1 d_n}\) in \([\ell_n,\kappa'n^{r-1/2}]\). In the previous item the displayed primary obstruction for \(b(\kappa)\le1\) applies only to the **normal families**. For example at the Beta median at \(\sigma_0=1\), the primary level is \(1/2\), compatible with exponent \(3/4\). The appendix-summary caveat about the actual learned-scale Gamma fit is correct.

**A4 · Minor · Lines 115–128, 398, 507, 514–515 (scale calculations).** The oracle equals
\[
 \varphi(0)\{1/3+1/(8n)+1/(24n^2)\}.
\]
It gives .13303064… and .13299323…; the former rounds to **.133031** at six places. The SF spec prints .133030, and its runner uses the formula. At \(n=1000\), \(h/\sigma_{\rm or}=1/[1+3/(8n)+1/(8n^2)]=.9996250\ldots\), which rounds to **.9996**. Under the size-specific scale the finite-row **mean** ratio is exactly 1; the last column is instead the limiting \(h\) divided by that row's fixed scale. At .15 the cutoff is \(\varphi(0)/.45=.886538\ldots\), so “no level below .887 is possible” is false, e.g. .8868 works by A2. \(J=(10/3)^{7/6}\simeq4.074\), and \((2J)^6=64(10/3)^7\simeq292638\). Quote the symbolic thresholds, with approximate signs on display decimals. Do not propagate rounded cutoffs into strict inequalities.

**A5 · Minor · Lines 140, 169, 185, 191, 215, 235–242, 467, 497 (hand precision).** The Gaussian/Beta dagger directions survive recomputation, including all four contested signs. The stated five-place interpolation procedure alone does not certify the signs at the claimed precision. For example \(\Phi(1.24485)\simeq.893406\) rounds to .89341, and the Gaussian upper at the quartile is about 1.41854. Also \(\tau/q_{11}\simeq9.6847\) at .25 was explicitly rounded **up** to 9.69 in the paper. The “one exception to agreement to printed precision” needs the original caption's different rounding rules. Give bounds or use the exact expressions. For the tangent in D3(b), take bounded coefficients and split the sign of \(t-.87\), or minimize \(k(t)-.313t\) directly at \(Le^t=.313/1.313\); the latter minimum \(\log(1.313)-.313\log(.313/(.1\cdot1.313))\) is strictly positive (about .0004). The displayed approximate tangent coefficients should not be used as exact lower coefficients without an error allowance.

**A6 · Minor · Lines 74, 269, 300, 314, 444–450 (variation arithmetic and meaning).** The VS bump total variations quoted are over the **whole line**. For the upper bound this is legitimate. For the stated lower bound, one must subtract the omitted tails and round down. The reverse-triangle computation even on the whole line gives \(3840+15360e^{-3/2}-32(2-\sin2)=7232.376\ldots\), below 7232.4. On \([-2,2]\) the bump term loses \(64|\psi''(2)|=64(14340)e^{-120}\). Use 7232.3, or pair \(x,-x\) and use \(|a+b|+|a-b|\ge2|b|\) to obtain the stronger lower bound given by the truncated bump term alone. The primary radii for sums of curves are upper bounds; sharpness is not established. The “two or more orders” comparison does not apply generally (7302.2 versus 7331.3 for VS, 161.7 versus 166.4 at \(k=1\), and no change for the sinusoid). Also mark the Beta addends as approximate evaluations of an exact formula. For example the lower endpoint is about 9.488, not literally at least 9.49.

**A7 · Major · Lines 283–297, 436–446, 489, 511 (mixture derivative bounds).** The fallback uses \(D,C,G,E\) without defining its bounds in the merge, and both \(D\) and \(E\) already mean different quantities in D9. With \(P=\varphi(0)\), \(d=1/\sqrt2\), \(T=|z_\tau|+2\eta\), they are \(D=2P/d,\ C=TP/d^2,\ G=2TP/d^2,\ E=(1+T^2)P/d^3\) for \(|F_{xu}|,|F_{xx}|,|F_{xxu}|,|F_{xxx}|\). Use distinct symbols. The stated OPEN on **any explicit** \(k=3\) bound is also unnecessary. One further differentiation of \(F(q(u),u)=\tau\), using linearity in \(u\), yields the following explicit bound on \(\int|q^{(4)}|\):
\[
 \frac{4(D+Cm_1)m_3+3Cm_2^2+
       6(Em_1^2+2Gm_1)m_2+
       (T^3+3T)P\,m_1^4/d^4+8Em_1^3}{h_*}.
\]
Here \(|F_{xxxx}|\le(T^3+3T)P/d^4\) and \(|F_{xxxu}|\le2E\), including at \(u=0,1\). The \(m_j\) are the fallback derivative bounds, not raw second moments. A *tight* addend may still be left open.

**A8 · Minor · Lines 375, 489, 505 (exact moments).** The Gaussian absolute moment away from the median already has an exact convergent expression at every listed level. Expanding \(\cosh(tx)\) in the displayed \(A_p\) integral gives
\[
 A_p(t)=\frac{2^{p/2}e^{-t^2/2}}{\sqrt\pi}
   \sum_{j\ge0}\frac{\Gamma(j+(p+1)/2)}{(2j)!}(2t^2)^j .
\]
All terms are nonnegative. Exact \(K_X\) is likewise defined by the proved compact maximum; a decimal evaluation or enclosure has a different status. Replace “exact moments OPEN / need quadrature” by “decimal values not tabulated”; retain the mixture maximization when required. \(K_G=.36084\ldots\) at \(k=2,\tau=.5\), so .3608 is an approximation, not a certified upper \(H_0\).

**A9 · Minor · Lines 465, 481, 508–509 (shape range and support crossings).** The proposed WD sentence about staying away from zero also needs the existing upper bound on \(b\). If arbitrary Beta designs are meant, \(b\to\infty\) makes \(f_b(q_b)=b(1-\tau)^{1-1/b}\to\infty\) and breaks B. Within \(0<b<1\) the argument and the failure along \(b\downarrow0\) are correct. Write “if \(0<b_{\min}\le b\le11\)” for the proposed extension. The exact crossing criterion is \(u<(11-\kappa/[-\log(.9)])/10\); the two cutoffs are .82695… and .44212…, so the strict “\(u<.83\)” includes points which do not cross. Use approximate signs for both. For W6, \(1-\tau<L\) describes a crossing at \(u=1\), and near that endpoint, not at every \(u\).

**A10 · Minor · Lines 61, 212, 235, 297, 346, 386, 446, 484 (bounds versus identities).** In the summary table the median Gaussian upper supersedes the nonmedian formula. Write a piecewise expression: substituting \(z=0\) into the preceding formula gives 1.554… instead of \(4\varphi(0)\). In D12 take \(v\) **equal** to the listed variance envelope, i.e. \(\sup\operatorname{Var}X_i\le v\); an arbitrary upper bound \(v\) in its hypotheses need not itself be at most the proposed envelope. Use \(\approx\) for endpoint differences and \(\le\) for the upward \(c_M\) evaluations. Table 7's caption identifies the entries with the integrals, but its \(k=0\) Gaussian entry is the derivative supremum \(|z|/2\); the integral is \(|z|/4\). The looser bound is valid in that informational row.

**A11 · Minor · Lines 103, 108, 132, 157, 191, 238–242, 457 (scope and provenance).** A finite-\(n\) design is discrete. An interior extremum in the continuous extension, e.g. Beta at \(b=\kappa/t^*\), need only be approached by the union of grids. State this once when asserting attainment. The generators implement the mixed quantile by a numerical root (`method/individual/Individual_Sampler_PMALA_Augmented.R:161–162` and the analogous joint routine). The uniform proof is for the population quantile. It does not certify differences of a saved numerical truth with arbitrary root errors: an error bounded by \(e\) in each coordinate can contribute up to \(2^r n^r e\) to the scaled difference norm. Identify the tabulated historical results as numerical and keep the proof on the population design. Also restrict the literal “only (M) applies” in Table 2 to the two **tail checks**; A/B and the radius in raw units are also hypotheses of `cor:A1L`. For Lemma D4 supply its proof label/provenance if each lemma is to carry one. The 66-cell data conclusion, the single-quantile restriction, the fixed-scale convention, the O16 default, and the learned-scale exclusion in the appendix paragraph are sound.

**A12 · Minor · Lines 86, 399–401 (dependence of the lower-tail condition).** The rate \(p_ne^{Hn+D_0d_n}=O(d_n^{-1})\) is transcribed correctly, but \(D_0\) is never defined here. A reader could interpret it as an arbitrary positive number. Phase A fixes \(D_0=B_1+4C_D C'_1\), with \(C'_1\) using the unit-scale radius and \(C_D\) the unit-scale margin parameters. Identify that constant or cite Phase A's definition at the formula. When writing a cutoff in \(\sigma_0\), specify that \(b(\kappa)\) is for the law of \(\sigma_0\lambda_{\rm raw}\) at the named **unit** floor. If a raw prior is held fixed as \(\sigma_0\) varies, that exponent can itself change.

## Hand recomputations

The following calculations use population quantiles, raw units and \(L=.1\), unless a scale is displayed. Numerical lists are working approximations; inequalities in the derivations specify the admissible side.

**Gaussian chords (C1, C4).** Reflect to \(z_\tau=-a\). All nonzero \(a\)'s exceed .4. Convexity of \(\Phi\) on the negative half-line selects \(-L,L\). Both endpoint increments increase with \(1/s\), by differentiation with \(L\) fixed. Thus the outward increment at \(s=.5\) is the minimum, and the inward increment at \(s\downarrow.25\) is the supremum. At \(a=0\) the minimum is at \(s=.5, |z|=.1\), while the upper value requires \(s\downarrow.25,\ |z|\downarrow0\). My two CDF ordinates, in the row order indicated, were as follows. The second ordinate in the median row is the zero-displacement anchor; the upper there is obtained from the density.

| \(a_\tau\) | \(\Phi(a+.2)\) | \(\Phi(a-.4)\), or median anchor | Admissible lower, upper |
|---|---:|---:|---:|
| .50 | .57926 | .50000 | .792, 1.596 |
| .25 | .80907 | .60815 | .590, 1.419 |
| .10 | .93077 | .81099 | .307, .891 |
| .07 | .95311 | .85899 | .231, .711 |
| .05 | .96747 | .89341 | .174, .566 |
| .04 | .97445 | .91160 | .144, .484 |
| .03 | .98127 | .93067 | .112, .394 |
| .02 | .98789 | .95091 | .078, .291 |
| .01 | .99424 | .97297 | .042, .171 |

For close signs it is safer to integrate \(\varphi(a)e^{\pm at-t^2/2}\) from 0 to .2 or .4 before rounding. In particular the .98 lower is about .07894, and the .90 and .93 uppers about .89010 and .7101. The .96 Gaussian upper is about .48398, on the safe side of .484. This reproduces all nine Gaussian lower and four Gaussian upper daggered **cells** after symmetry.

**Beta chords (C2, C4).** On the positive half-line the extended CDF is concave. The longest right chord gives its smallest right slope. To the left, a chord increases in slope until it hits 0 and then has slope \(\tau/d\). For the right chord put \(t=\kappa/b,\ k=-\log(1-Le^t)\). On \(Le^t<1\), the quantity to maximize is \(-bk(t)\), with derivative \(\chi=tk'-k\), \(\chi'=tk''>0\) in \(t\). The endpoint signs give one root. At .87, \(Le^t\simeq.2386911,\ \chi\simeq .000053,\ \chi'\simeq .358\), so \(t^*\simeq .86985,\ k(t^*)/t^*\simeq .31347\); the direct .313 certificate is in A5. For the largest supported left chord the exponent is \(b\log(1+Le^{\kappa/b})\). Its derivative has \(t\)-derivative \(-tLe^t/(1+Le^t)^2<0\), hence its second \(b\)-derivative is positive. Only the two endpoints need checking. At small levels \(q_{11}\simeq .0046522,.0258139,.0610691\); at \(b=1\) the unit slope is available. At large levels I used \(10(1-\tau)[(1+.1e^{\kappa/11})^{11}-1]\) for the \(b=11\) limit, followed by a maximum with 1. The right-hand minimum uses \(10(1-\tau)[1-e^{-\gamma\kappa}]\).

| \(\tau\) | Lower extremum, approx. | Upper extremum, approx. | Certified lower, upper |
|---|---:|---:|---:|
| .05 | .5 | 10.7477 | .500, 10.75 |
| .25 | 1 | 9.6847 | 1.000, 9.69 |
| .50 | 1 | 8.1875 | 1.000, 8.19 |
| .75 | .8811 | 5.652 | .880, 5.66 |
| .90 | .5141 | 2.592 | .513, 2.60 |
| .93 | .3959 | 1.917 | .395, 1.92 |
| .95 | .3045 | 1.442 | .304, 1.45 |
| .96 | .2542 | 1.1951 | .253, 1.20 |
| .97 | .2001 | 1 | .199, 1.00 |
| .98 | .1413 | 1 | .141, 1.00 |
| .99 | .0764 | 1 | .076, 1.00 |

There are two Beta lower and four Beta upper daggers. The four extra conservative lowers at .75, .90, .96 and .97 follow from using .313 before flooring. This gives 19 Gaussian/Beta daggers in total. The paper's caption and the older T07 correction support the 2,000-point grid provenance and the four original analytic upper exceptions.

**Mixture chords (C3).** \(I=f\circ F^{-1}\) has \(I'=(\log f)'\circ F^{-1}\), \(II''=(\log f)''\circ F^{-1}\). Strong concavity gives Gaussian tail decay and thus zero endpoint limits. At an interior negative minimum of \(I-\sqrt\alpha h\) one has \(I''\le-\alpha/I<-\sqrt\alpha/h\), impossible; reverse inequalities at a positive maximum for \(\beta\). The derivative of the component log-sum gives posterior signed weight \(w\in[-1,1]\), hence curvature \(-2+.16(1-w^2)\). The quantile bracket and \(2|x|+.4\) give \(m=\sqrt2a+1\). I expanded \(g_\pm(v)=1\pm v/2+v^2/6\pm v^3/24+\cdots\), \(v=.1m\). The nine **D5 envelope** pairs, floored/ceiled to the displayed precision, are
\[
 (.514,.565),(.391,.497),(.207,.287),(.156,.223),(.119,.174),
 (.098,.146),(.077,.117),(.054,.084),(.029,.048)
\]
in the Gaussian worksheet order. The .05 lower product is close to its floor, about \(.13990\times .85069=.11901\). At \(u=.5,\tau=.5\), \(q=0\) and the chord is \([\Phi(.424264)-\Phi(.141421)]/.2\simeq.5404\). These calculations validate D5's inequalities while A1 gives the exact upper-column verdict.

**Differences and signals (C5–C6).** Let \(M_r\) be the convolution of \(r\) unit-interval indicators. The fundamental theorem of calculus applied \(r\) times gives the kernel in line 265 with mass 1. Its full set of integer translates sums to 1 almost everywhere, so the partial sum over \(1\le i\le n-r\) is at most 1 on \([1/n,1]\). Alternatively, with the first \(r-1\) offsets fixed, integration over the last offset visits disjoint intervals. Both give the claimed scaling \(h^{r-1}\). Uniform continuity bounds the normalized local difference minus \(Q^{(r)}(ih)\) by its modulus of continuity at \(rh\). Multiplication by \(h\) and summation gives the Riemann-sum limit. The same bound works on \(f+q\), and positive homogeneity divides the radius by \(\sigma_0\).

For \(t=\sqrt{60}\,x\), the extrema of the first three Gaussian derivatives are those of \((-1)^j{\rm He}_j(t)e^{-t^2/2}\). Their consecutive jumps over the line sum to \(4\sqrt{60}e^{-1/2}\), \(60(2+8e^{-3/2})\), and \(4(60)^{3/2}(A+B)\), respectively. At \(t^2=3\mp\sqrt6\), \(A,B=\sqrt6\sqrt{3\mp\sqrt6}\exp[-(3\mp\sqrt6)/2]\simeq1.38012,.37490\). The VS multipliers are \(2\cdot4^{r-1}\). The sine integrals in \(x\) are \(2(1-\cos2)\) for even \(r\) and \(2(2-\sin2)\) for odd \(r\). This gives upper bounds 161.7, 7302.2 and \(4.18\cdot10^5\) at \(r=2,3,4\); see A6 for the lower bound. For S, \(4(2\pi)^{r-1}\) gives all four orders including the informational \(r=1\).

**Beta variation (C7).** \(s=\kappa/b\) increases from \(\kappa/11\) to \(\kappa\). The endpoint and turning values of \(q''\) are obtained from \(100\kappa^{-2}s^3(2-s)e^{-s}\); its internal critical point is \(s_1=3-\sqrt3\), since \(3+\sqrt3>-\log .01\). The numerator there is \((84\sqrt3-144)e^{-(3-\sqrt3)}\simeq.41994\). With \(l=100\kappa(2-\kappa/11)e^{-\kappa/11}/1331,\ R=100\kappa(2-\kappa)e^{-\kappa}\), my scalar calculation was \(R-l\) on the first three levels, and \(200(.419936\ldots)/\kappa^2-R-l\) on the remainder. In increasing \(\tau\) order, my one-decimal evaluations are \(9.5,36.9,45.2,22.3,22.6,23.9,24.0,23.5,22.4,20.1,15.6\). At the median it is about 45.197; a safe ceiling is 45.20. The eleven caption decimals can be used as conservative working approximations via the exact endpoint formula; they are not identities. At \(r=2\), \(q'=10s^2 e^{-s}/\kappa\) turns at \(s=2\); summing its jumps gives exactly the two expressions at line 450. The largest listed-level value is about 3.412 (median), below 3.42. At \(r=4\), \(q'''=1000 B(s)/\kappa^3\) as printed. \(B'\) has the sign of \(24-36s+12s^2-s^3\), positive throughout the median interval. Its endpoint difference gives about **804.35**; 804.3 is a rounded description, use 804.4 if giving an upper bound. For W5, at the median the discrete third differences have one sign and telescope to the difference of the two endpoint second differences. The leading finite-grid correction to 45.197 is \(-[q'''(1)+2q'''(0)]/n\), about \(-.0503\) at 16,000. This explains 45.1 at that grid.

**Mixture variation (C8).** Implicit differentiation with \(\xi'=-\rho_1\) first gives \(\xi''=2\rho_1\rho_2-\rho_1^2\gamma_1\). Differentiating once more gives, in the printed term order, coefficients \(-6,+9,-3,-3,+1\). The five bounds follow from \(D\le2\eta\varphi(\xi)e^{\eta|\xi|}\), \(g\ge\varphi(\xi)e^{-\eta^2/2-\eta|\xi|}\), \(\max(\varphi_1,\varphi_2)/\min(\varphi_1,\varphi_2)\le E\), \(D''=-\xi D'-\eta(\varphi_1+\varphi_2)\), and density-weighted component slopes and curvatures. In the median, quartile, .05 and .01 tail rows, \(E\) is about \(1.174,1.719,2.976,4.375\) and \(R_1\) about \(.691,1.012,1.752,2.576\). Summing the five positive terms before multiplying by \(1/\sqrt2\) gives about \(2.14,21.65,306.6,1519.5\), consistent with ceilings \(1.52,15.4,217,1075\). The second derivative envelope at the median is about .361, below .37. For a reproducible endpoint check set \(c=2\eta,\ A_\pm=\int_0^c\exp(\pm zt-t^2/2)\,dt\). Then
\[
 q''(0)/d=2A_-(e^{-cz-c^2/2}-1)+z A_-^2,\quad
 q''(1)/d=2A_+(1-e^{cz-c^2/2})+z A_+^2.
\]
The absolute endpoint difference is about .2245 and .1429 at median and quartiles. These apply at those levels only. The historical .17–1.22 is a numerical range for the curve contribution, distinct from a certified uniform ceiling.

**Supports, moments and sharp levels (C9–C11).** At design \(b\), the Beta endpoints for \(Z\) are \(-q_b,\rho_b\), with \(q_b\le\tau\). Hence the positive-end loss \(\tau\rho_b\) is at least the negative-end loss \((1-\tau)q_b\). The two suprema are exactly \(\max(\tau,\rho_{11})\) and \(\tau\rho_{11}\), over essential ranges, even where endpoints have zero probability. The Gaussian second moment is \(s^2(1+z^2)\); the mixture second moment is \(d^2+u(q+\delta)^2+(1-u)(q-\delta)^2\). They give the two stated envelopes. Using \(E\rho_\tau(X-q)=\tau EX-E[X1_{\{X\le q\}}]\), the Gaussian truncated first moment gives \(s\varphi(z)\), and the two mixture terms give \(d^2f_u(q)+2\delta u(1-u)D\). For Beta, \(E[X1_{\{X\le q\}}]=[1-(1-q)^b(1+bq)]/(b+1)\), giving \(bq(1-\tau)/(b+1)\). The mixture maximum component CDF separation is \(2\Phi(\eta)-1=\operatorname{erf}(.2)\simeq.22270\). Using \(d\varphi(z)+.1\operatorname{erf}(.2)\) before rounding suffices for the displayed mean-loss upper entries, including .3044 at the median.

For the Gaussian median, \(\log\Gamma(1+x)=-\gamma_E x+\sum_{j\ge2}(-1)^j\zeta(j)x^j/j\) at \(x=1/8,1/12,1/16\) gives \(\Gamma(1+x)\simeq.94174,.95829,.96758\). Multiplication by \(2^{-p/2}/\sqrt\pi\) gives .3445, .3608, .3696 to four decimal places. The exact formula is preferable when a one-sided bound matters.

For the normal-family tail tables I used \(G=(1+a^2)/4,\ X=.66+.4\sqrt2\,a+a^2/2\). A square-root upper \(B\) and a \(7/12\)-power upper \(K\) can be compared without fractional exponentiation by \(B^2\ge G,X\) and \(K^{12}\ge(G,X)^7\), respectively, using the matching column only. My four-place upper values are shown here in the same order as the chord worksheet. The (M) columns are \(2+K,2K\) exactly when formed with these upper values.

| \(a_\tau\) | \(\sqrt G\), up | \(G^{7/12}\), up | \(\sqrt X\), up | \(X^{7/12}\), up |
|---|---:|---:|---:|---:|
| .50 | .5000 | .4455 | .8125 | .7848 |
| .25 | .6032 | .5544 | 1.1266 | 1.1491 |
| .10 | .8128 | .7852 | 1.4854 | 1.5866 |
| .07 | .8914 | .8745 | 1.6075 | 1.7398 |
| .05 | .9625 | .9564 | 1.7156 | 1.8771 |
| .04 | 1.0081 | 1.0095 | 1.7841 | 1.9648 |
| .03 | 1.0651 | 1.0764 | 1.8689 | 2.0742 |
| .02 | 1.1422 | 1.1678 | 1.9827 | 2.2222 |
| .01 | 1.2661 | 1.3169 | 2.1638 | 2.4609 |

For Beta the primary coefficients are \(1-a_\tau,0\). The alternative sure levels before division by \(\sigma_0\), rounded up at four places in increasing \(\tau\) order, are .0498, .2436, .4695, .6612, .7301, .7303, .7236, .7165, .7053, .6868, .6514. The improvement factor at .05 is \(19e^{-\log(.95)/11}\simeq19.09\). At .15, Gaussian median, the primary level is \(13/3\), \(2J\simeq8.148\), and \((2J)500^{-1/6}\simeq2.89\). The exact-moment level is \(1+K_G^{6/7}/.15\simeq3.783\). For \(\epsilon=.1\), \(v=.25(.25)=.0625\) gives \(6.25/n\) and \((\varphi(0)/2+.1)/.15\simeq1.99647\), safely at most 1.997. D12(a)–(c) follow from \(\operatorname{Var}\sum X_i\le nv\), the positive mean gap in (b), and \(n^{-1}\le n^{-1/(2r)}\). For Beta, Popoviciu gives \(v=(\tau\rho_{11})^2/4\). A2 and A4 specify the strict cutoff.

**Other source and arithmetic checks (C12–C19).** On \(0<b<1\) the CDF is convex inside the support. A left chord is bounded by \(f_b(q)\), and a right chord by \((1-\tau)/(1-q)=(1-\tau)^{1-1/b}\), which dominates \(f_b(q)=b(1-\tau)^{1-1/b}\). Outside the support the numerator is fixed and the denominator increases. Along \(b\downarrow0\) taking displacement \(1-q=(1-\tau)^{1/b}<L\) makes the upper endpoint slope diverge. At \(b=1/2\), rationalization gives \(1/[\sqrt{1-q}+\sqrt{1-q-z}]\le 1/(1-\tau)\). This also explains precisely why the density blowup and the chord condition differ.

In unit coordinates the chord is \(\sigma_0 c_u(\sigma_0z)\). Thus \(\underline f L\) and \(\overline f/\underline f\) are invariant; \(C_1=\sigma_0\max(\bar f/2,10)=10\sigma_0\). At .15 the certified triple is \((2/3,.1188,.2394)\) or the restricted radius .666. In the two SF rows the displayed margin triples round conservatively; the VS radii are ceilings of \(7302.2/\sigma_0\) and the S values bound \(16\pi^2/\sigma_0\). At the two exact SF scales the primary \(H\)'s are about 4.759 and 4.760, and the \(2J\)'s about 9.374 and 9.377. For the informational first derivative, the mixture quantile strictly decreases because \(D/g>0\); its endpoints differ by \(2\delta=.4\).

For the elementary margins, both normal formulas integrate a pointwise density floor over the chord. With \(q\) bracketed by the two component quantiles the largest relevant displacement in SDs is \(a+.5/d\). For Beta a supported right chord uses \(1-(1-h/\rho_b)^b\ge h/\rho_b\); below support the ratio is \(\tau/h\); above it is \((1-\tau)/h\). This gives \(\min(1-\tau,\tau/L)\). The nine elementary Gaussian floors (same order as above) are .736, .447, .194, .137, .098, .078, .059, .039, .019, and the nine mixture floors are .439, .217, .078, .052, .035, .027, .019, .012, .005. The asymmetric Beta column in increasing \(\tau\) order is .50, .75, .50, .25, .10, .07, .05, .04, .03, .02, .01. In particular the printed elementary decimal columns need no changed side.

The fallback VS triple follows by adding sine bounds \(4,16,64\) to bump bounds \(4,8\sqrt{960}e^{-1/2},3840+15360e^{-3/2}\); the last two bump contributions are about 150.34 and 7267.28. The totals are bounded by 8, 166.4 and 7331.3. In the same order the Beta supremum bounds are \(10\kappa,\ 200\kappa+100\kappa^2,\ 6000\kappa+6000\kappa^2+1000\kappa^3\). The last gives about 323.68, 7374.63, and \(2.53\times10^5\) at .05, .50, .99, so the displayed ceilings suffice. At the mixture median \(h_*=e^{-.16}/\sqrt\pi\simeq.48077,\ m_1\simeq2.080,\ m_2\simeq13.83,\ m_3\simeq230.6\) with the constants in A7.

For the exact mixture moment, as \(u\) runs from 0 to 1, \(w=q/d\) decreases continuously from \(z+\eta\) to \(z-\eta\). Solving the affine quantile equation for \(u\) gives the displayed \(\omega(w)\), including 0 and 1 at the endpoints. Density of the union of design grids makes the supremum the compact maximum. The shifted normal moment is even, nondecreasing for \(t\ge0\) (e.g. by symmetry and convexity), and Lyapunov gives the last second-moment inequality. The SF spec fixes one oracle scale per comparison, and the individual and joint generator files match the three stated laws. Phase A Definition 3 and Lemmas 2(f), 4 agree with lines 86, 318 and 411; in particular (M) gives (T) by equality of events with \(H=H_M/\sigma_0\). The frozen T-11 corollary uses raw \(\lambda\), the independent IG prior, support and the window, with A/B, \(V^*\le\bar V\) and (M). The fixed-scale results instead concern \(\sigma_0\lambda_{\rm raw}\). No ALD data law enters any of these computations.

## Independent-check table

| Item | Result | What controls the verdict |
|---|---|---|
| C1 | A5 | Exact Gaussian extrema pass; some auxiliary CDF digits do not. |
| C2 | A5 | Beta endpoint and stationary-point formulas pass; make the numerical certificate one-sided. |
| C3 | A1 | D4, curvature, D5 products and median chord pass; upper-column verdict changes. |
| C4 | A1, A5 | All 19 Gaussian/Beta dagger directions pass; four more printed mixture uppers fail. |
| C5 | recomputed-correct | Peano kernel, disjoint intervals, convergence and scaling. |
| C6 | A6 | Forward triangle bounds pass; the quoted reverse-triangle decimal needs repair. |
| C7 | A6, A10 | Correct symbolic variations and 45.20 ceiling; distinguish approximations from bounds in the captions. |
| C8 | A7, A10 | Third derivative and numerical ceilings pass; specify fallback constants and endpoint rounding. |
| C9 | A8, A10 | Support suprema, both second moments, all three mean identities and rounded Gaussian median moments pass. |
| C10 | recomputed-correct | Second-moment envelopes, tables of primary pairs and the approximately nineteenfold Beta improvement. |
| C11 | A2, A3, A4, A10 | D12(a)–(c) pass; close the boundary argument and fix the numeric and prior qualifications. |
| C12 | A9 | The restriction \(0<b<1\) matters in the general WD wording. |
| C13 | A4, A9 | Conversion, invariants, endpoint and mixture integral pass; distinguish exact and rounded cutoffs. |
| C14 | recomputed-correct | Three elementary margin proofs including both support crossings. |
| C15 | A7, A10 | Valid fallbacks once constants are defined and derivative suprema distinguished from integrals. |
| C16 | A8 | Exact maximum, weight, Gaussian integral and induced pairs pass; quadrature is optional. |
| C17 | recomputed-correct | Rationalized \(b=1/2\) bound extends over both endpoints. |
| C18 | A3, A4, A12 | Fixed-size comparison, transformed penalty, Lemma 2(f), and raw learned-scale corollary pass; correct the first SF decimal and identify the fixed-level constant. |
| C19 | A4, A7 | Elementary columns, bump terms, Beta and mixture fallbacks pass; repair the SF worked example. |

## Notes for WD

- **W1 — revise.** The \(b=1/2\) counterexample is decisive; retain a finite upper bound on \(b\) in the proposed general replacement (A9).
- **W2 — correct as original provenance.** Four upper entries were analytic in the caption; the three additional Beta lower values are exact. Gaussian and Beta closed forms are available, and A1 now gives all mixture upper forms.
- **W3 — revise.** The 19 Gaussian/Beta changes and four extra conservative Beta lower replacements have the stated directions. The four close Gaussian/Beta daggers should stand. Add the four mixture upper changes in A1 or retain the original grid decimals as estimates.
- **W4 — correct, optional.** The paper's closed interval is a valid enclosure. The attained range on the union of grids excludes \(1/4\); 1.596 is the outward decimal of the limiting supremum \(4\varphi(0)\).
- **W5 — correct.** At one decimal the limiting range is 9.5–45.2. Reserve 45.1 for the finite-grid estimate.
- **W6 — correct with location.** The minimum distance is \(1-\tau\), attained at \(u=1\). For \(\tau>.9\) some design points cross the upper support end at \(L=.1\).
- **W7 — correct.** The elementary proof suffices for A/B at the 33 family-level pairs, for both signals.
- **W8 — correct.** The paper's present Theorem 2 is the joint result. The T21 checks concern single levels, and the paper's untruncated learned-scale fit is outside the stated contraction results.
- **W9 — correct.** The theorem names, both lower-tail forms, and O16's default \(k=2\) match HQ. The \(k=0\) calculations are informational only.

## Three-line verdict

**Data checks pass** for both signals, the three noise laws and all eleven levels.  
**Return for correction** before endorsing the printed margins, boundary and coverage claims, or treating the supplemental mixture bound as open.  
**Paper scope is sound** for the learned-scale Gamma exclusion; the suggested WD wording and numerical certificates need the changes above.

