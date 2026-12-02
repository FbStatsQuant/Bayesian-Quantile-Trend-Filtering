# T-11 round R1 · Reviewer 1 (Fable)

Reviewed: `rounds/R1/base/WRITEUP_82b7bb0.tex` (frozen copy), core subset only. Line numbers refer to that file.
Read first: `REVIEWER_BRIEF.md`, `rounds/R0/audit_astra.md`, `rounds/R0/head_rulings.md`. The 18 R0 findings are not re-reported. No R0 fix, as described, looks wrong or insufficient to me; where a claim below touches an R0 item I say so.
No R or Python was run. All numbers below are hand arithmetic.
No proof in scope uses a lemma of Madrid Padilla and Chatterjee (2022); in particular their Lemmas 19 and 24 are not used, directly or through the paper's appendix lemmas that I re-read.

**Result in one paragraph.** I found no mathematical error in any PROVED or FALSE item of the core subset. Theorem `thm:AL` and Corollary `cor:A2L` hold as displayed. I file 5 new claims: 0 fatal, 2 major, 3 minor. Both major claims are about what the statements and labels say, not about a failing proof step. The first is that the oracle-free reading of `cor:A2L`(ii) hides an onset `n_0` that depends on the unknown noise constants. The second is that `cor:A2` is labelled PROVED under (L4a) for a set of hypotheses that cannot hold together.

---

## Part 1. The headline, step by step (`thm:AL`, `cor:A2L`)

I rebuilt the argument from the statements and checked every inequality. The table records each step, what I checked, and the result. "OK" means I re-derived the displayed bound with the displayed constants.

### 1.1 Supporting lemmas

| Item (lines) | What I checked | Result |
|---|---|---|
| Posterior identity `eq:ratioL` (1754–1761) | The prior of θ given λ does not involve σ (checked against `paper/sections/methodology.tex`, eq. for p(θ∣λ) and the joint posterior). With w(dσ)=π(dσ)σ^{-n}e^{-Q_*/σ}, Π(E×I∣y)=∫_I w Z_{1/σ}(E)/∫ w Z_{1/σ}(R^n). | OK |
| `lem:stencil` (1794–1804) | P(y_i<θ*_i−t_0)≥τ−2f̄t_0≥a_τ/2 and P(y_i>θ*_i+t_0)≥a_τ/2 from B with t_0≤min{L/2,a_τ/(4f̄)}. Conditional on the rest of a stencil, ∣(Dy)_j∣≤t_0/2 confines y_j to an interval of length t_0, which misses one of the two tails. Hoeffding with P≥n/(2(r+1)) disjoint stencils. Then ‖Dy‖_1≤(2^r/a_τ)Q_y(θ)+‖Dθ‖_1 gives the dichotomy with c_S=a_τc_0 2^{-(r+1)}. The c_S printed in the theorem (line 301) agrees. | OK |
| `lem:scaleloc` (1806–1828) | Evidence ≥π([1,2])e^{-(H+3)n} on {Q_*≤Hn}. Large scales: flat integral ≤r!V_r(σ/a_τ)^r by (E3), so ℰ((s_+,∞))≤Cs_+^{r−n} and s_+^{-n}e^{(H+3)n}=e^{-3n}. Small scales with Q_y≥c_Sn: σ↦σ^{-n}e^{-c_Sn/(2σ)} is increasing on (0,c_S/2); the exponent per observation is log(4v)−v−5 with v=H+8+∣log c_S∣≥8, which is ≤−5 (the text says ≤−2; harmless). Small scales with ‖Dθ‖_1≥c_Sn: Gamma(m,1) tail 2^m e^{-c_Sn ℓ_n/2} against ∫π(dσ)σ^{r−n}≤e^{Cn log n}; n ℓ_n=κn^{r+1/2} wins. | OK |
| `lem:den` (1051–1072) and `lem:cden` (1830–1838) | (F5) hypothesis n^{r−2}≤λϱ/2 at ϱ=ε/2 and λ≥ℓ_n; K≤1 and c_K≤2 for n≥n_D(κ,r); small-ball term ≤qx; shift term 2λ²‖u°‖²≤x/2 because the window lies **below** λ*. ‖δ‖²≤5x/4 on 𝒢. Jensen for every t at once, with one data variable L̄ and one Chebyshev event of probability ≤5/(4x). A negative L̄ only helps. | OK |
| `lem:local` (1078–1092), against the paper's `pf:prop:local` | The event Ω_G and both ray inequalities involve only K_n and the data. Mass of A_1 uses only that Q_λ is a probability. Mass of A_2 uses t(δ)≤Γ/(4n)·(ℓ_n/λ)+κV̄/(4√n) and the law of Γ=λ‖u‖_1, which is Gamma(m,1) for every λ. So one event serves all λ≥ℓ_n. I re-read the paper's width, interpolation, concentration (symmetrisation, contraction, Efron–Stein) and localisation proofs for this. | OK |
| `lem:shell` (1096–1110) | Score split with (I−P_J)N=0; Laplace m.g.f. needs s²t_j²/λ²≤1/2; Cauchy–Schwarz with sup_Ω I_1 deterministic and E I_2 by Tonelli and (F2). | OK |
| `lem:under` (1153–1183) | J=2^{⌊log_2 K⌋}∈𝒥; β_J≤C_tK/4; condition C_tK log(2n)/n≤1/2; ball and shells with M_2, exponent ≤−(f̲/8)aK; tail integration gives 2C_Ge^{-(b/2)Ax} when C_3+1≤b/2. Probability (i): Σ_{𝒥}1/J≤4/(Ax); Chebyshev for ⟨t^{(J)},u*⟩ with ‖(I−P_J)Su*‖≤√x from `eq:ucirc`. | OK (R0 #12 covers the onset) |
| `lem:num` (1763–1792) | The three places where the proof of `thm:A` used λ*, M and the size restriction. With (Hx) in place of `eq:ucirc`: for J∈𝒥, c_op h^r‖u°‖≤(c_op/A^r)√x/2; for J_o, ≤c_op(128/(f̲²m_0))^r√x/2≤√x/2. Shell exponent −(f̲/8)ax+2x for every a≥m_0 and every K(λ)≤Ax, before division. | OK (R0 #12 covers J_o≤m and the onset) |

### 1.2 Proof of `thm:AL` (1840–1889)

| Step | What I checked | Result |
|---|---|---|
| 1. Two scales | Π(E∣y)≤sup_I Z(E)/inf_I Z(R^n)+Π(σ∉I∣y). t↦Z_t(E) is finite (E3) and convex, so its supremum on [1/s_+,1/s_-] is at most the sum of the endpoint values. No supremum over a data-dependent scale is taken inside an expectation. | OK |
| 2. Denominator | den_0=V_r(√x/2)^r e^{-(D_0+B/4)x} from `lem:cden`, L2 and L3. | OK |
| 3. Scale | 𝒢 has ‖θ−θ*‖_1≤√(5nx/4)≤n; G_n(W')inf ν_λ(𝒢)≥V_re^{-(C_pr+B/4)x}≥e^{-n} because (1+B)x≤4C_xn^{1/(2r)}log n. | OK |
| 4a. Rescaling | θ=sθ' gives ν_λ(dθ)=s^rν_{sλ}(dθ'); rescaled margins (L/s,sf̲,sf̄), truth V̄/s, floor constant sκ, K(λ')=s^{-1/r}K(λ). (Hx) for u°/s with x_s=max(1,s^{-2})x: both inequalities hold for s<1 and s≥1. | OK |
| 4b. Event | H(sz)≤max(s,s²)H(z); max(s²,1/s)/max(s,s²)=max(1,s^{-2}). So E/s⊂{Δ_n²(δ')>m_0x_s/n}. | OK |
| 4c. Outside K_n | exp{−(sf̲/8)nρ_n²+(D_0+B/4)x}; nρ_n²=n^{2/(2r+1)}log n beats n^{1/(2r)}log n. | OK |
| 4d. Shells | (sf̲/16)m_0≥(D_0+2+r)(1+B)≥D_0+B/4+2; volume ratio (2^{j+3}m_0x_s/x)^{r/2}; the sum is ≤C/x with C free of B. | OK |
| 4e. Under-smoothing | If K(ℓ_n)≤Ax, then K(λ')≤s^{-1/r}Ax≤A_sx_s, so none. Otherwise the rescaled tail rate is bs^{1/r}; it must be ≥b_*(k,sf̲) at both endpoints, and the s_- condition implies the s_+ one because b_* is nonincreasing in the margin and s_+^{-1/r}<s_-^{-1/r}. bs^{1/r}A_sx_s≥bAx. Final exponent −(bA/2−D_0−B/4)x≤−2x. | OK |
| 5. Assembly | P(Ω_Z^c)+Σ_sP(Ω_N^{(s)c})+C/x+P(Q_*>Hn)+2e^{-cn}. M=4max_s max(s²,1/s)M_s is free of B and b. | OK |

**Dependence of the constants.** M depends on (k,τ,L,f̲,f̄,q,H,A) only; C in addition on C_G; neither on B, b, n, λ*, V* or the truth. V̄ and κ enter n_0 only. This matches the statement (line 299).

**Uniformity.** The numerator bounds are for each fixed λ, with constants free of λ, and are integrated against the data-free G_n by Tonelli. The scale is handled by the convexity step, so no bound is asked to hold uniformly over σ.

### 1.3 Proof of `cor:A2L` (1903–1913)

- Tail: G_n{K>z}≤2P(Y>z)≤2^{v+1}e^{-β_nz/2} by the Gamma m.g.f. at β_n/2. OK.
- Window: [λ*/2,λ*] is {K∈[u,2^{1/r}u]} with u=K(λ*)≤ne_o²=x/4. Its mass is ≥c_{v,r}(β_nu)^ve^{-2^{1/r}β_nu}≥e^{-C_{v,r}β_nx/4} when β_nu≥1. So B=C_{v,r}β_n. OK.
- (L4a′): with A=C_{v,r}+4(D_0+2) and b=β_n/2, bA/2≥D_0+B/4+2 for every β_n≥1. The first condition is β_n/2≥s_-^{-1/r}b_*(k,s_-f̲). OK.
- Rows: (a) e_o²≤2R_n, and λ*≥2ℓ_n once n^{1/(2(2r+1))}≥2κB_S^{2r/(2r+1)}; (b) Lemma `lem:bias`(b) applies because r^r≤λ*≤(n/2)^r, and λ*/2≥ℓ_n because V*≤1/(4κ); (c) λ*/2≥ℓ_n is exactly z_n≤(2κ)^{-1/r}n^{1/(2r)}. Size condition holds because β_n≤log n. OK.

**Plain statement.** `thm:AL` holds as displayed. `cor:A2L` holds as displayed, in both cases (i) and (ii) and in all three rows. The only bookkeeping corrections are those of R0 #12. What needs to change is how case (ii) is described (claim 1).

**What this rests on.** Facts (F1)–(F8) are quoted from the paper's appendix. I re-read the paper's proofs of (F2), (F5), (F7) and (F8) and they support the uses made here. I did not re-derive the constants of (F3), (F4) and (F6), and I did not open the Lean files.

---

## Part 2. New claims

### Claim 1. "Oracle-free" in `cor:A2L`(ii): the unknown noise constants move from the prior into the onset n_0

- **Location.** §3 "What is oracle-free, and what is not", line 403 ("So an unknown f̲ costs a factor β_n in the radius, and nothing else"); `cor:A2L` (373–391, in particular line 388); Summary headline bullet (line 86); claim table row for `cor:A2L` (line 120); §8 Q3 (line 954); sampler paragraph (line 876, "no noise constant is needed").
- **Claim.** Case (ii) is correct as a statement "for all sufficiently large n". But "sufficiently large" means n≥n_0, where n_0 is at least the first n with
  β_n ≥ 2 s_-^{-1/r} b_*(k, s_- f̲)   (proof, line 1913).
  This threshold depends on f̲, and through s_-=s_-(H) on (τ,L,f̄) and on the cutoff H of (M), which must exceed the mean check loss of the noise. So the oracle constant is not removed. It is moved from the prior into n_0. A slower β_n gives a smaller factor and a later onset; that trade-off is not stated. "And nothing else" is therefore false as written.
- **Evidence.** The magnitude is not a technicality. Take k=2 (r=3), τ=1/2, f̄=1, f̲=0.3, L=1, H=1.
  - t_0=1/8, c_S=a_τ²t_0 2^{-(r+5)}/(r+1)=1/32768≈3.1·10^{-5}, s_-=c_S/(4(H+8+∣log c_S∣))≈3.9·10^{-7}, s_-^{-1/3}≈137.
  - With the paper's spline constant, c_∞=90, c_F²=24300, T=4^6c_F²≈1.0·10^8. U≥1024/(s_-f̲)²≈7.4·10^{16}, √(2U)≈3.8·10^8. So b_*(k,s_-f̲)=2(√(2U)+T+2)≈9.7·10^8.
  - Threshold: β_n≥2·137·9.7·10^8≈2.6·10^{11}.
  - Since case (ii) also requires β_n≤log n, the corollary says nothing before n≈exp(2.6·10^{11}). With the suggested β_n=log log n the onset is a double exponential.
  - The same constants give D_0≈5.7·10^6 and a radius multiplier M=4max(s²,1/s)M_s of order at least 10^{21} (from the fourth term of M_s alone; the first and third terms are larger).
  - Whatever f̲ is, b_*≥2T≈2·10^8 at k=2, so with this s_- the threshold is at least about 5·10^{10}.
  The fixed-rate case (i) has the same threshold as a requirement on β.
- **Severity.** Major, as a matter of honest labelling of the headline (priority 3 of the task). No proof step fails.
- **Suggested fix.**
  1. In `cor:A2L`(ii) write the onset into the statement: "for every n with β_n≥2s_-^{-1/r}b_*(k,s_-f̲) and n≥n_0(κ,V̄ or B_S,…)". This is also a cleaner, non-asymptotic statement.
  2. Replace line 403's last sentence by: "An unknown f̲ costs a factor β_n in the radius and delays the onset to the first n with β_n above the threshold; the prior itself uses no noise constant."
  3. Carry the same qualifier to line 86, the claim-table row, Q3 and line 876. Say once that the constants (threshold, M) are those of the proof and are not optimised.
  4. Optional: say where the constant comes from. The threshold is driven by s_-, the lower end of the crude scale interval of `lem:scaleloc`. A sharper scale localisation would lower it. I did not attempt this.
- **Request for computation** (not run): evaluate the threshold 2s_-^{-1/r}b_*(k,s_-f̲), D_0 and M for the paper's three simulation designs at k=2, to confirm the orders of magnitude above.

### Claim 2. `cor:A2` is labelled PROVED under (L4a), but its hypotheses contradict (L4a) whenever (L4) is triggered

- **Location.** `cor:A2`, lines 342–358 (statement and label); its proof, 1237–1245; proof of `prop:tlg`(c), line 1573; Summary base-case bullet, line 87; claim-table row, line 118. `cor:A2` is outside the core list. I report it because the proof of `cor:A2L` borrows from it and the Summary cites it as PROVED.
- **Claim.** The corollary assumes, for all three rows, "(L4) when triggered" **and** a density ≥c_Gn^{-γ}/λ on [ℓ_n,n^r]. In the (L4a) branch these two cannot hold together for large n once (L4) is triggered with any room. So "PROVED under (L4a)" certifies nothing for any prior that satisfies the displayed hypotheses.
- **Evidence.** The density bound gives G_n([ℓ_n,2ℓ_n))≥c_Gn^{-γ}log 2, that is G_n{K(λ)>2^{-1/r}K(ℓ_n)}≥c_Gn^{-γ}log 2. (L4a) at t=2^{-1/r}K(ℓ_n)=(2κ)^{-1/r}n^{1/(2r)} (allowed when Ax≤t) requires this to be ≤C_Ge^{-b(2κ)^{-1/r}n^{1/(2r)}}. A polynomial cannot be below a stretched exponential for large n. This is the write-up's own argument at line 1573, used there to show that P3 fails (L4a).
  - Row (a): x≍n^{1/(2r+1)}≪K(ℓ_n), so (L4) is always triggered with room: the (L4a) branch is empty.
  - Rows (b), (c): the branch is non-empty essentially only where (L4) is not triggered, that is for V*≥(4A)^{-r}/κ or x_n≥K(ℓ_n)/(4A). There the rate is the floor-order rate up to constants, which `cor:A1` already gives.
  The one prior for which the (L4a) route does work is P4. P4 violates the density hypothesis (its density near ℓ_n is of order e^{-b_Kκ^{-1/r}n^{1/(2r)}}), and it is handled in a separate paragraph of the proof (line 1245) through its own window mass. That result is real, but it is not what the corollary states.
- **Severity.** Major for the statement and label of `cor:A2`; no effect on `thm:A`, `thm:AL` or `cor:A2L`.
- **Suggested fix.** State two cases. (i) Under (L4b): a density ≥c_Gn^{-γ}/λ on [ℓ_n,n^r] (label CONDITIONAL). (ii) Under (L4a): the prior P4 with b_K≥2b_*(k,f̲), or more generally any prior with the oracle window at the target and the tail of (L4a) (label PROVED). Then the row table. The THEOREM_SHEET_v2 wording I saw ("a density … and L4 at each triggered target. … P4 supplies the windows directly") still has the same conflict and should be changed the same way.

### Claim 3. The floor constant κ is an oracle-type constant in rows (a) and (b), and the Summary omits this

- **Location.** Summary headline bullet, line 86 ("V*^{1/r}n^{-1+1/(2r)} without knowledge of V*"; "constants (κ,v) that may be chosen freely"); `cor:A2L` rows (a), (b), lines 383–384; proof of `cor:A2` row (a), line 1237 ("For large n, 2ℓ_n≤λ*").
- **Claim.** Two side conditions on κ relative to the unknown truth are missing from the Summary, and one is missing from the corollary.
  - Row (b) needs κV*≤1/4. The body says so (line 405) and R0 #11 treats the remark that removes it. The Summary headline does not carry it. Beyond 1/(4κ) the bound is multiplied by 1+C_bv(4κV*)^{2−1/r}, so the V*² dependence of the deterministic rule returns. The floor makes adaptation to V* one-sided.
  - Row (a) hides the same kind of condition inside "for large n". λ*≥2ℓ_n holds exactly when n≥(2κ)^{2(2r+1)}B_S^{4r}. At k=2 this is n≥(2κ)^{14}B_S^{12}; with κ=1 and B_S=10 it is n≥1.6·10^{16}. So at a given n the user needs κ≲n^{1/(2(2r+1))}B_S^{-2r/(2r+1)}/2, which is of oracle type.
  - κ has the units of 1/y. "Any κ>0" is therefore a choice of scale relative to the data, and the floor is not scale-equivariant. This is why the two conditions above are the natural dimensionless ones.
- **Evidence.** The exponent identity 2r²/(2r+1)−(r−1/2)=1/(2(2r+1)) gives the row (a) onset. Row (b): proof line 1239 and `rem:kappaV`.
- **Severity.** Minor (the results are correct; the Summary overstates their reach).
- **Suggested fix.** In line 86 add "for V*≤1/(4κ); beyond that with the factor of Remark `rem:kappaV`". In row (a) of `cor:A2` and `cor:A2L` replace "for large n" by the explicit onset n≥(2κ)^{2(2r+1)}B_S^{4r}. In "What remains" (line 406) add one sentence: κ is a scale choice, and adaptation above the floor is to truths smoother than the level set by κ.

### Claim 4. "The order 1+1/(2r) is sharp" is about the tail rate, not about contraction

- **Location.** Summary, line 89; §4.3, line 750 (heading "a moment of order 1+1/(2r) is, and that order is sharp"); §7, line 914 ("a uniform moment of order 1+1/(2r) is the sharp power condition"). This partly overlaps R0 #2 (necessity for an individual law). The point here is different and concerns arrays too.
- **Claim.** These sentences read as: learning the scale requires a moment of order 1+1/(2r). What is proved is narrower. `prop:sharp`(a) shows that below that order the **expected-tail bound C/n^{1/(2r)}** fails. In the same arrays the posterior still contracts at that radius: they are uniformly integrable, so `prop:moment`(c) with `cor:A1L` gives a tail that tends to zero (and the lower bound itself, (1/4)n^{-δ}(log n)^{-2-δ}, tends to zero). In general `prop:moment`(c) gives contraction at the same radius under a uniformly integrable first moment. So for posterior contraction in the usual sense the price of learning the scale is a uniformly integrable first moment, and `prop:sharp`(b) shows a bounded mean without uniform integrability is not enough. The order 1+1/(2r) is the price of the particular polynomial tail, which comes from the Chebyshev form of the bound.
- **Evidence.** `prop:sharp` label (line 459) and O2(iii) (line 2100) already say this correctly. The three locations above do not.
- **Severity.** Minor.
- **Suggested fix.** Write, in all three places: "With σ learned, contraction at the same radius holds under a uniformly integrable first moment (tail →0, no rate), and fails without any moment condition. The tail C/(ne_o²) needs (M), and among uniform power moments the order 1+1/(2r) is sharp for that tail."

### Claim 5. `cor:A2L`, rows (b) and (c): the logarithmic lower limits are not used under P4

- **Location.** `cor:A2L`, lines 384–385; its proof, lines 1907–1911.
- **Claim.** The limits V*≥(log n)^{2r}n^{-1/2} in row (b) and z_n≥(log n)² in row (c) are inherited from `cor:A2`, where they make the polynomial density n^{-γ} at least e^{-ne_o²}. The P4 proof computes the window mass directly and uses only β_nu≥1 and x≥4. So the rows hold under weaker and more natural limits.
- **Evidence.** In row (c), u=z_n and x=4z_n, so z_n≥1 suffices: for a polynomial truth, E Π(nΔ_n²>Mβ_nz∣y)≤C/z for every 1≤z≤(2κ)^{-1/r}n^{1/(2r)}. This is the parametric rate up to β_n, in the "for every z_n→∞" sense. In row (b), u=V*^{1/r}n^{1/(2r)}≥1 and Lemma `lem:bias`(b) needs λ*≤(n/2)^r, so V*≥2^rn^{-1/2} suffices.
- **Severity.** Minor (the displayed rows are correct but weaker than what is proved).
- **Suggested fix.** State row (c) for 1≤z_n≤(2κ)^{-1/r}n^{1/(2r)} and row (b) for 2^rn^{-1/2}≤V*≤1/(4κ). "Nearly 1/n for polynomials" in the Summary then becomes "β_n/n up to any z_n→∞".

---

## Part 3. The other core items

I checked each statement against its full proof and found no new defect. Short record of what was verified:

- **`thm:A`, `cor:A1`.** Both cases of the proof. Case 1: `lem:lr`(a) holds as displayed; the inequality E e^{-ℓ}≤E e^{zζ}−E[1−e^{-R}] needs only zζ>0 on {R>0}, which is true with the paper's form of R. Case 2: the four terms of M, J_o, the three integrals. `cor:A1`: (L4) is vacuous with A≥q; the point-mass constant M_0 is free of c and V* (n_0 is not).
- **`cor:A1L`.** With A=q^{1/r}/4 the condition (L4a′) is not triggered; A_s restores the lower bound on A inside the proof. Holds at every τ.
- **`thm:V1`.** `lem:trans` (with the index fix of R0 #10), `lem:mass` for the three rows, `lem:evid`, the prior-predictive identity, the bounded flat section, Steps 5 and 6 uniformly in λ, the scale statistic. The prior enters through L1 and one window mass only.
- **`prop:B`.** `lem:rsb` (bump ratio, independence, counting, the constant θ_0) and the division by the denominator. Its scope is as R0 #7 says.
- **`prop:B1`.** Data events, evidence e^{-Cn log n} uniformly over priors on [ℓ_n,∞), small scales, the free-intercept bound 2n/σ, the truncated array. The proof does not use r≥2.
- **`prop:C`.** The evidence comparison `eq:evcomp`; the limit −1.168 at r=1 in (a); the block count and T_0 in (b); Chebyshev and the dyadic argument in (c). Interpretation as R0 #5.
- **`prop:D`.** `lem:crit` (volume of the check-loss ball, the factor ϑ); (a) ϑ<0.85 and the scaling; (b) the numbers .0481, .4238, 2tR<.0403; (c).
- **`prop:fg`.** Denominator steps (1)–(5); the upper bound through the Steps of `thm:V1` with h≤√n (the requirement `eq:approx` holds); the lower bound through `lem:contrast`. The n-exponent 1/(r+1) is exact.
- **`prop:tlg`.** Marginal, the constant c_{a,α}, the exact mass at (1,1,β), the floor variant, and (c). Table entries as R0 #13.
- **`prop:moment`, `prop:sharp`** (needed for the headline's last term): (a)–(d) and the one-outlier estimate, including `eq:unifLR` and the bound on ∫e^{t_0∣θ_j∣}dν.

**Meng's questions.** "Partly true" is the right verdict for Q1–Q3, and the three answers follow from the results once the R0 #7 scope fixes and claims 1 and 3 above are applied.

---

## Verdict

1. `thm:AL` and `cor:A2L` hold as displayed; I found no error in any PROVED or FALSE item of the core subset, and no use of Padilla's Lemma 19 or 24.
2. The oracle-free claim needs one honest qualifier: with β_n→∞ the unknown margin and scale constants set the onset n_0 (about exp(10^{11}) with the proof's constants at k=2), so "a factor β_n and nothing else" must go (claim 1); `cor:A2`'s (L4a) label covers an empty set of priors as stated and should be restated for P4 (claim 2).
3. Recommendation: accept the mathematics; revise the Summary, `cor:A2`, `cor:A2L`(ii) and the "sharp order" wording before release.

**Claims filed: 5 — fatal 0, major 2, minor 3.**
