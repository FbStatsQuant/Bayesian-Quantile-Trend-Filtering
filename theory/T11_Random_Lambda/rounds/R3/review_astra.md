# T-11 R3 · Standing reviewer 3

Frozen text 52474ba. All TeX line numbers refer to this copy.

1. **The Gg row has a spread lower bound under A/B at every fixed scale.**  
   **Location** — G1/G2, lem:grow(c) and sec:g1g2-confirm, lines 966–970, 1012, 1031 and 1236. Proofs of prop:B and lem:contrast, lines 1843–1855 and eq:smallupper.  
   **Claim** — The new exact-ALD proof is valid, but the closing claim at line 1236 that there is still no lower bound under A/B misses the linearly growing shape specified in the table.  
   **Evidence** — Work at unit scale by rescaling. Write \(d=n^{1/(2r)}\), \(W_+=\{\lambda\ge\rho_n/2\}\), and \(E=\{n\Delta_n^2\le c_0d\}\). Conditional on \(W_+\) the posterior is the floored Ggf posterior. Lem:grow(e) and prop:B give \(\mathbb E\Pi(E\mid y,W_+)\le C/d\). The full posterior contribution from that component is at most this conditional probability. On the complementary component no control of the response tails is needed: on \(E\), splitting the coordinates at displacement one gives \(\|\theta-\theta^*\|_1\le\sqrt{nc_0d}+c_0d=o(n)\). The fixed-scale likelihood ratio is thus at most \(e^{o(n)}\) for **every** data vector by Lipschitz continuity of check loss. The flat-section bound of lem:contrast gives prior volume at most \(V_r(2n)^r\) at each penalty. By lem:grow(b) the complementary component has mass at most \(e^{-c_an\psi(1/2)}\). Its ball numerator is therefore exponentially small. The full denominator is at least \(e^{-Cd}\) off an event of probability \(C/d\), by lem:evid(a) on the working-order window. This gives the claimed \(O(1/d)\) bound for the full posterior on \(E\). The single-law inconsistency question concerns the opposite direction of contraction and is unaffected.  
   **Severity** — Major.  
   **Suggested fix** — Retain lem:grow(c) as written and add this fixed-scale corollary for the Gg table row. Here the assumption \(a_n\ge c_an\) pays for the discarded lower tail.

2. **The Gg posterior with sampled scale contracts on the paper’s three noise designs.**  
   **Location** — G1/G2, tab:g1 and sec:gaps, lines 1031, 1072–1076, 1097–1099. Main results, cor:A1L. Proof of thm:AL, line 2474.  
   **Claim** — Fix 9 leaves Gg in the blanket “nothing is proved for any of the four” at sampled scale. On these designs the floored result transfers to the unfloored Gg by an evidence bound.  
   **Evidence** — Use the normalized ALD sampling density. Let \(d=n^{1/(2r)}\), and choose fixed \(H\) from (M). On \(S=\{Q_*\le Hn\}\) the full evidence is at least \(e^{-C_Hn}\): use just the window \([\rho_n/2,2\rho_n]\) of mass at least \(1/2\), the prior neighborhood from lines 1596–1606 and 2474 of mass at least \(e^{-O(d)}\) with \(\|\theta-\theta^*\|_1\le n\), and \(\sigma\in[1,2]\) of fixed positive IG mass. There \(Q_y(\theta)\le(H+1)n\). This denominator bound is independent of the cutoff chosen next.
   
   Let \(F\) bound the true one-dimensional densities globally, as it does for all three designs (line 1097). For a fixed \(\lambda\), let \(m_\lambda(y)\) be the normalized model evidence including the common flat polynomial measure. Then \(\mathbb E_*[1_Sm_\lambda(Y)]\le F^n V_r(Hn/a_\tau)^r\), uniformly in \(\lambda\). To see this, integrate the model over \(y\in S\) first. Given differences, model noise and scale, a model draw has the form \(Nz+Su+\epsilon\), with Lebesgue measure \(dz\) and \(N^\top N=I_r\). Membership in \(S\) implies \(\|N^\top(y-\theta^*)\|_2\le \|y-\theta^*\|_1\le Hn/a_\tau\). The admissible \(z\)'s occupy at most the stated ball volume. The remaining model measures are probability measures. This argument accounts for the improper polynomial prior.
   
   Choose a fixed \(t\in(0,1/2)\) so small that \(c_a\psi(t)>C_H+\log(\max(F,1))+2\). Lem:grow(b), the denominator bound and the preceding integral give \(\mathbb E_*\Pi(\lambda<t\rho_n\mid Y)\le\Pr(S^c)+e^{-n}=O(1/d)\). Conditional on \(\lambda\ge t\rho_n\) the posterior is exactly Ggf with fixed floor constant \(tc\) and a working-order window. Cor:A1L gives the floor-order radius and \(O(1/d)\) tail there. Adding the two contributions proves the same bound for Gg. The cutoff is used only in the proof.  
   **Severity** — Major.  
   **Suggested fix** — State this design-specific transfer for Gg at sampled scale. The argument uses a global density bound and (M), so it leaves the uniform A/B counterexample intact.

3. **A fixed-rate Gamma also has a result under (em) at its slower scale.**  
   **Location** — G1/G2, tab:g1 and sec:gaps, lines 1027 and 1075. Proofs of thm:V2p and prop:fg, lines 1966–1973 and 2202–2208.  
   **Claim** — Failure of L2 on the listed rows correctly excludes G from thm:V2p as stated. The updated list of positive fixed-scale results still omits an exact-order bound for G on the paper’s designs at sufficiently large fixed scale.  
   **Evidence** — Use \(h=(n/b_0)^{1/(r+1)}\), \(d=n/h\) from prop:fg. Steps (1)–(4) of its denominator proof at line 2204 use only prior mass and the truth bound. Step (5) at fixed \(\sigma_0\) uses lem:jc, valid under A/B, and gives evidence at least \(e^{-C_Ed}\) off an event of probability \(C/d\). Under (em), lines 1966–1973 work for this \(d\) without any change and give the upper bound at squared radius \(M/h\). For the lower bound the fixed-scale expected likelihood ratio at each trend is at most \(e^{-\gamma T}\le1\). Thus the expected ball numerator is **at most** the mixed prior mass, which is all line 2208 requires. The same small-ball and Gamma-tail calculation gives \(O(1/d)\) posterior mass inside \(c_0/h\). Prop:em(a) supplies (em) on the three designs at sufficiently large fixed \(\sigma_0\).  
   **Severity** — Major.  
   **Suggested fix** — Add G’s slower fixed-scale result under (em) alongside the adaptive results for Gn and B0. This conclusion concerns a prescribed sufficiently large scale.

4. **P1 has a matching spread lower bound even with sampled scale under (M).**  
   **Location** — G1/G2, tab:g1 and sec:pairing, lines 1029, 1186, 1200 and 1233. Proofs of prop:B and thm:AL, lines 1843–1855 and 2466–2489.  
   **Claim** — The revised benchmark says that no matching lower bound is available for a floored prior with sampled scale under general noise. P1 with the conditions of the supporting upper bound is an exception.  
   **Evidence** — Put \(d=n^{1/(2r)}\) and \(E=\{n\Delta_n^2\le c_0d\}\). At a floor-order window \(x\asymp d\). The ratio inequality and convexity at lines 2466–2470 apply to any event, including this inner ball. Under (M), scale mass outside the fixed interval is \(O(1/d)\) in expectation. Except on an event of probability \(O(1/d)\), the denominator on the interval is at least \(e^{-Dd}\) for a fixed \(D\) independent of \(c_0\) (line 2472). Only two endpoint numerators remain. At each endpoint \(s\), the contribution outside its rescaled localization set divided by the uniform denominator is \(O(1/d)\) as at line 2489. Inside the set, the rescaled loss is quadratic, and \(E\) implies rescaled squared Euclidean norm at most \(\max(s^{-1},s^{-2})c_0d\). Apply the **unnormalized** numerator bounds of lines 1845–1849 with floor constants \(s\kappa,s\kappa'\). They cost an exceptional probability \(O_s(1/d)\). On the window the negative exponent has coefficient proportional to \(c_0^{-1/(2r-1)}\). Choose \(c_0\) small enough to beat \(D+2\) at both fixed endpoints, including their positive shell constants. Above the window the numerator bound costs \(e^{C_sd}\) times a polynomial, absorbed by P1’s tail \(O(e^{-b_0(\kappa'-\kappa)n^{r-1/2}})\) for fixed \(\kappa'>\kappa\). The Jacobian \(s^r\) is constant. Consequently \(\mathbb E\Pi(E\mid y)=O(1/d)\). The argument requires concentration near the floor and makes no such claim for P2.  
   **Severity** — Major.  
   **Suggested fix** — Distinguish P1 from P2 in the sampled-scale benchmark and record the two-endpoint lower-bound argument. The statistic bounded below is posterior spread.

5. **The denominator onset table omits a positive term and cannot rank the actual thresholds.**  
   **Location** — G1/G2, sec:vss, par:onset, lines 1148–1155. Proof of lem:den, line 1602.  
   **Claim** — The displayed cutoff for \(K\le1\) is the crossover for just the leading term. It is insufficient for the estimate actually used, and comparing it with a lower bound on the localization onset cannot identify the binding proof step.  
   **Evidence** — Put \(\eta=\sigma_0\kappa\). The bound used in line 1602 is \(8C_{sb}/(\eta n)+8^{7/5}C_{sb}\eta^{-7/5}n^{-4/5}\). At the cutoff printed at line 1148 the second term equals one, leaving the strictly positive first term. For example a sufficient cutoff is the maximum of \(16C_{sb}/\eta\) and \(2^{5/4}8^{7/4}C_{sb}^{5/4}\eta^{-7/4}\). Moreover the \(2.5\times10^9\) localization figure is calculated by weakening the required inequality using \(C_I\ge1\) and \(s_0\le3/4\). It gives no upper bound on that step even if \(C_{sb}\) is known.  
   **Severity** — Minor.  
   **Suggested fix** — Label the leading-term calculation as a necessary scale for this sufficient estimate or include both terms. Compare the displayed estimates only and leave the binding step undetermined. The conclusion that the proof starts beyond the grid survives.

6. **The benchmark table retains a finite-sample separability verdict.**  
   **Location** — Summary and G1/G2, sec:pairing, prop:B versus cor:A2, lines 136, 1202–1203 and 1226.  
   **Claim** — Fix 2 correctly marks the slope checks pending but still says that “no feasible \(n\) separates” two exponents.  
   **Evidence** — The cited results give posterior bounds with unknown constants and onsets. They give neither a slope for the empirical statistic nor a sampling variance. Even for two exact powers, the slope difference is \(1/42\) and its detectability depends on measurement precision, the grid and replication. Line 1226 attributes other separability judgments to the plan, but the Summary and the two benchmark cells present this one without that qualification.  
   **Severity** — Minor.  
   **Suggested fix** — Record that no comparison is planned under E0. Attribute the assessment of feasibility to the plan wherever it is retained.

7. **One DET-oracle mean lies outside the quoted learned-arm range.**  
   **Location** — G1/G2, sec:pairing, V-b and the DET-oracle pilot paragraph, lines 1201 and 1217–1220.  
   **Claim** — The new status describes the oracle mean as inside the range of learned-arm means across the pilot cells.  
   **Evidence** — On VS at \(n=250\), line 1219 gives 0.0161 against 0.0137–0.0141, as does the cited plan log. The oracle mean exceeds the upper endpoint by 0.0020. The three other listed signal–sample-size combinations do place the oracle mean in range. This is a comparison of the recorded means only.  
   **Severity** — Minor.  
   **Suggested fix** — Report “in range in three of four comparisons and modestly higher on VS at \(n=250\)” in the table and prose. Preserve the directional status.

**Verdict** — The new exact-ALD lower bound in lem:grow(c) holds for both scale treatments.  
The headline theorem survives, but the candidate tables understate coverage and the onset and pilot summaries need narrower wording.  
**Filed 7 claims — 0 fatal, 4 major, 3 minor.**
