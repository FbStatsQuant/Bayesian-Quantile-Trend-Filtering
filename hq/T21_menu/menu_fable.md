# T21 initial menu: Fable adviser memo (2026-12-02)

**Read.** Large Prior (main text and the first pages of its appendix); Wei–Ghosal §1–3; `HEADLINE_STATEMENT_TENTATIVE.md`; `SUMMARY_FOR_FELIPE.md`; `THEOREM_SHEET_v2.tex`; in `WRITEUP.tex` the statements of prop:C and prop:D, sec:constfloor, and the floor proofs (lem:den, lem:local, lem:shell, lem:lr, lem:under, proof of thm:A); `G1G2_CANDIDATES.md`.
**Not read.** Any other memo in `hq/T21_menu/`; the rest of the WRITEUP.
**Labels.** PROVED (with its T-11 label) · *sketch* (mine, unreviewed) · conjecture · OPEN. Nothing here was computed.
**Noise scope (Felipe, 12-02).** The data are never assumed to be ALD; the ALD is the working likelihood only. Every argument below is under A/B. The two soft-floor priors add one explicit tail condition, (T) in §2.2. No exact-ALD result of T-11 is used.

Notation: r = k+1; K(λ) = nλ^{−1/r} is the effective dimension; h = 1/K is the bandwidth as a fraction of the domain, so λ = (nh)^r; ℓ_n = κn^{r−1/2}; K(ℓ_n) = κ^{−1/r}n^{1/(2r)}; K(n^r) = 1; Q* = Σ_i ρ_τ(y_i − θ*_i).

## 0. Bottom line

- **Key property.** The prior must price effective dimension exponentially: mass at dimensions above the target must decay like e^{−bK}, with b above a noise threshold. The reason is that the working likelihood is not the law of the data. Under A/B a model with K effective parameters can have its evidence inflated by e^{cK} (lem:under), and by e^{Q*/σ₀} ≈ e^{Hn} below the floor. The prior has to pay for that inflation.
- **Hard versus soft floor.** A hard floor is the price of assuming A/B alone: prop:C(c) forces zero mass below a_r log n for consistency uniform over the A/B class. A soft floor is possible under one explicit tail condition, (T): the check loss at the truth is bounded on average, which every bounded error law satisfies. The learned-σ theorem needs a condition of this kind anyway (cor:A1L). I give a short lemma for this (*sketch*).
- **Menu.** P4, floored scale-invariant (log-uniform, Pareto, P3), P2, a ramp-Pareto soft floor, and the unfloored growing-shape Gamma.

## 1. The parallel

Both papers run the Ghosal scheme with three prior conditions. Large Prior's Assumption 3 is (WG3)–(WG5), which are Wei–Ghosal's (3)–(5); it drops their (6).

| Ghosal ingredient | Wei–Ghosal / Large Prior | λ problem (T-11) |
|---|---|---|
| Prior mass near the truth | (4)+(5): the inactive coordinates are jointly small, and the density is bounded below on [−E, E], so a ball around the sparse truth has mass ≥ e^{−cnε̄²} | **Window** L2: G_n([λ*/q, λ*]) ≥ e^{−Bne_o²}, times the Laplace small ball at each λ in the window (lem:den). The oracle penalty λ* plays the role of the sparse truth |
| Sieve, remaining mass | (3): each coordinate exceeds a_n with probability ≤ p^{−(1+μ)}, so vectors with more than s̄ active coordinates have prior mass ≤ e^{−cnε²} | **Dimension tail** L4a: G_n(K(λ) > t) ≤ C_G e^{−bt} for t ≥ A·4ne_o². K(λ) replaces the number of active coordinates; ne_o² ≥ K(λ*) replaces s log p |
| Entropy truncation | (6): mass outside [−L_n, L_n]. Large Prior does not need it | **Floor** L3. Here it cannot be dropped (prop:C, prop:D) |
| Tests | Tests on low-dimensional subspaces | Shell bound on a spline projection of dimension J ≈ K(λ) (lem:shell) |
| Tuning that depends only on the design | Horseshoe global scale τ_n from (n, J_n) | Floor and prior scale from (n, k) |

**Where the parallel breaks.** Large Prior's proof uses E₀D_n = 1 (appendix, preliminaries): the model is well specified, so the expected evidence of any set is its prior mass, and a remaining mass of e^{−cnε²} with any c above the evidence constant is enough. Here the working likelihood is ALD and the noise is only A/B, so the expected evidence of a set can exceed its prior mass by an exponential factor. That single fact produces both T-11 features with no Large Prior counterpart: the threshold b ≥ b_* in L4a, and the floor.

**A note on the brief.** In the copy in `literature/`, Large Prior verifies its conditions for the horseshoe only (§2.3, eq. (11), by pointing to WG Theorem 3.3). The four priors, each under its own hyperparameter restriction, are WG §3: spike-and-slab (Thm 3.1), Dirichlet–Laplace (3.2), horseshoe (3.3), normal-gamma (3.4). I use WG §3 as the template for "one proposition per prior".

## 2. Key property and assumption set

### 2.1 The property

Write the inflation envelope I_n(λ) for the largest factor by which the evidence at penalty λ can exceed its benchmark:

- λ ≥ ℓ_n: I_n(λ) = c_*K(λ), with c_* = C_3 + 1 depending on (k, f̲). PROVED: lem:under(ii) gives E[N_λ(K_n)1_Ω] ≤ Ce^{(C_3+1)K(λ)}; it needs the localization of lem:local, hence λ ≥ ℓ_n.
- λ < ℓ_n: I_n(λ) = Q*/σ₀, about Hn when the mean check loss is at most Hσ₀. *Sketch* (§2.3). This is the same envelope with K replaced by its largest possible value, n.
- If the likelihood is calibrated, σ₀f̲ > τ(1−τ), there is no inflation on the localization set (lem:lr, PROVED). This is the L4b branch.

**Key property (KP).** *Beyond the target dimension, the prior makes the inflation integrable:*
∫_{K(λ) > Ax} e^{I_n(λ)} G_n(dλ) ≤ e^{−(C_D+B+1)x}, x = 4ne_o².

L4a is exactly the sufficient condition for the above-floor part, and a hard floor makes the sub-floor part empty. HQ's A2 is (KP) under the conjecture that I_n(λ) ≤ cK(λ) all the way down.

### 2.2 The assumption set (template theorem)

Fixed σ₀, unit-scale coordinates, A/B, V* ≤ V̄, comparison penalty λ*, x = 4ne_o².

- **(Λ0)** G_n is a data-free probability on (0, ∞). [L1]
- **(Λ1) Window.** G_n([λ*/q, λ*] ∩ [ℓ_n, ∞)) ≥ e^{−Bne_o²}. [L2]
- **(Λ2) Dimension pricing above the floor.** G_n(λ ≥ ℓ_n, K(λ) > t) ≤ C_G e^{−bt} for all t ≥ Ax, with b ≥ b_*(k, f̲). Vacuous when K(ℓ_n) ≤ Ax, which is the floor-order headline. Alternative: L4b. [L4]
- **(Λ3) Sub-floor mass.** G_n((0, ℓ_n)) ≤ ι_n, in one of two forms:
  - **(H)** ι_n = 0;
  - **(S)** ι_n ≤ e^{−(H+η)n} for some η > 0, with H from the tail condition (T).
- **(T) Tail condition on the noise, used only with (S).** There is H < ∞ with P(Q* > Hσ₀n) → 0. It is a condition beyond A/B, stated as such. Sufficient: bounded errors, |y_i − θ*_i| ≤ U, which give Q* ≤ Un surely, so H = U/σ₀ and the probability is zero; or uniformly integrable check losses (prop:moment(c)).

**Conclusion.** E Π(Δ_n² > M(1+B)e_o² | y) ≤ C/(ne_o²), plus P(Q* > Hσ₀n) + Ce^{−ηn/2} under (S).

**Status.** With (H) this is thm:A, PROVED. With (S) it is a *sketch*. HQ's four items map as follows.

| HQ | Verdict |
|---|---|
| A1 | Keep (Λ0). |
| A2, G_n((0,t]) ≤ e^{−CK(t)} for all t | Right shape, but not provable now and not true as a uniform A/B statement. (i) Any law with full support has positive mass below a_r log n, so prop:C(c) rules out uniform consistency over the A/B class. (ii) Between log n and n^{r−1/2} it needs localization below the floor, which is O5. Replace it by (Λ2)+(Λ3). |
| A3 | Keep, but as L2 at a general target λ*, not only the floor-order window. |
| A4, log-flat upper tail | Not the condition for adaptivity. Faster rows need the upper windows (polynomial mass is enough) **and** (Λ2). A log-flat law has the windows and fails (Λ2), so its faster rows are CONDITIONAL on L4b (cor:A2). What is PROVED necessary is only this: if G_n((κ′n^{r−1/2}, ∞)) ≤ e^{−C_B n^{1/(2r)}}, nothing beats the floor rate, even at polynomials (prop:B). |

### 2.3 The soft-floor lemma (*sketch*, elementary, unreviewed)

*Claim.* For every λ > 0 and every data vector, N_λ(ℝⁿ) ≤ r!V_r(2/a)^r e^{Q*}, with a = min(τ, 1−τ), in unit coordinates.

*Steps.* (1) N_λ(ℝⁿ) = e^{Q*}∫e^{−Q_y(θ)}dν_λ, and ν_λ is the image of Leb_r ⊗ Q_λ with Q_λ a probability (F:coord). (2) Q_y(θ) ≥ a‖y − θ‖₁. (3) For w = y − Su and ĉ an ℓ₁ projection, 2‖w − Nc‖₁ ≥ ‖N(c − ĉ)‖₁ ≥ ‖c − ĉ‖₂, because N has orthonormal columns. (4) ∫e^{−(a/2)‖c‖₂}dc = r!V_r(2/a)^r.

*Use.* Split the numerator of thm:A at ℓ_n. Above the floor, the proof of thm:A applies to G_n restricted to [ℓ_n, ∞): every bound there is per λ, and lem:den is already stated with W′ = W ∩ [ℓ_n, ∞) and no L3. Below the floor, the contribution divided by the denominator is at most Cι_n e^{Q* + (C_D+B)x}, with x ≲ n^{1/(2r)}.

*Consequences.*
- A prior with ι_n ≤ e^{−b_n n}, b_n → ∞, uses no noise constant.
- **Every soft-floor prior carries the flag (T).** It costs nothing in the final theorem, because learned σ needs (M) in any case (prop:B1, cor:A1L).
- With σ learned I expect the requirement ι_n ≤ e^{−(1+η)n log n}: the IG-marginal ratio is at most (1 + Q*/b_σ)^{n+a_σ}. Not sketched further.

### 2.4 Which assumption is close to necessary

**(Λ3), PROVED necessary in order at constant penalties.**
- prop:C(b): for each constant c there is a bounded A/B law on which every prior with G_n([c, 2c]) ≥ e^{−o(n)} is inconsistent. prop:D gives the learned-σ counterpart at extreme τ.
- prop:C(c): uniformly over A/B, any positive mass below a_r log n is fatal.
- My reading of the construction in prop:C(c), not a T-11 statement: its law has mean check loss about 2·4^{ℓ_c}(C + 1 + b) when the window mass is e^{−bn}. So over laws with mean check loss ≤ H, a mass above e^{−bn} on [c, 2c] with b ≲ H/(2·4^{ℓ_c}) fails, and the lemma says b > H suffices. For small c (ℓ_c = 1) the exponent is pinned within a factor of about 8.
- OPEN: everything between a_r log n and n^{r−1/2} (O5).

**(Λ1)**: I know no necessity result under A/B; OPEN. **(Λ2)** is not necessary when the likelihood is calibrated (L4b); its sharp form is O1.

### 2.5 What "invisible, tuning-free" can mean

- Put the prior on σ₀λ, so that κ has no units. This is a suggestion, not in T-11.
- Any fixed κ is valid asymptotically. No prior on this menu removes the constant: κ, or the location c of a soft-floor prior, is Theorem 1's c, and the bound is best at κ′ ≍ 1/V*.
- The constant becomes harmless only if the prior can be given a deliberately small κ and adapt upward. That is row (b) of cor:A2, and it needs (Λ2) or L4b. So a floor that is invisible in performance, not only in code, again requires (KP).

## 3. The menu, ranked

Ranked by how natively the prior satisfies (KP) and how much is already proved. #1–#3 are under A/B alone; #4 and #5 add (T).

| # | Prior | Floor | Headline rate | Faster rows |
|---|---|---|---|---|
| 1 | P4: Gamma on K(λ), capped | hard | PROVED | PROVED (via L4a) |
| 2 | LU / Pareto / P3: λ^{−1−α} above the floor | hard | PROVED (P3); immediate (LU) | CONDITIONAL on L4b |
| 3 | P2: floored Gamma(a₀, b₀n^{−r}) | hard | PROVED | CONDITIONAL on L4b |
| 4 | RP: ramp-Pareto | soft | *sketch* | *sketch*, conditional on L4b |
| 5 | Gg: Gamma(a_n, b_n), a_n ≳ n | soft | *sketch* from PROVED pieces | none (floored version PROVED non-adaptive) |

### 1. P4: exponential prior on the effective dimension

- **Law.** K(λ) ~ Gamma(v, β) conditioned on K ≤ K(ℓ_n); v fixed (v = 1 is exponential). Either β fixed above a threshold, or β_n → ∞ with β_n ≤ log n. In bandwidth units the law is free of n; n enters only through the cap.
- **Floor.** Hard, as a cap on K. Uncapped with v = 1, P(λ ≤ t) = e^{−βK(t)}: a Fréchet law with shape 1/r, which is HQ's A2 with equality. The uncapped law is OPEN (O5).
- **Assumptions.** (Λ1) with B = 3β; (Λ2) with b = β/2, C_G = 2^{v+1}; (Λ3)(H).
- **Label.** PROVED: cor:A2P4 (fixed σ), cor:A2L (learned σ, under (M)). The floor-order row follows from cor:A1(a) for fixed β; that is my reading of the sheet's table ("L2 yes, B = O(β_n)").
- **Natural.** A prior on the number of effective parameters with an exponential tail: the classical complexity prior on the number of terms (the sieve priors in Large Prior's introduction).
- **Analogue.** WG Thm 3.1, spike-and-slab with b = p^{−(1+μ′)}: the model size has an exponential tail. In Large Prior, (WG3).
- **Risk.** Fixed β needs β ≥ 2b_*(k, f̲), a noise-dependent threshold that is astronomically large with the proof's constants. Growing β_n costs a factor β_n in every rate and has an onset beyond any practical n (cor:A2L). Never run.
- **Draw.** The conditional of log λ is strictly log-concave (prop:gibbs): slice or ARS in one dimension.

### 2. LU / Pareto / P3: scale-invariant above the floor

- **Law.** Density ∝ λ^{−1−α} on [ℓ_n, U_n]. α = 0 with U_n = n^r is log-uniform (LU), which is log-uniform in K on [1, K(ℓ_n)]. α > 0 with U_n = ∞ is Pareto. P3 (floored beta-prime) and a floored half-Cauchy (α = 1) have the same tail.
- **Floor.** Hard.
- **Assumptions.** (Λ1): the floor-order window has mass ≍ 1/log n (LU) or 1 − (κ/κ′)^α; the density is ≥ cn^{−γ}/λ on [ℓ_n, n^r] with any γ > 0 (LU) or γ = α/2. (Λ2) fails, since the tail of K is polynomial; use L4b.
- **Label.** P3: PROVED (prop:tlg; headline by cor:A1; faster rows CONDITIONAL, cor:A2). LU and Pareto: the same corollaries after a one-line mass computation, a *sketch* only because T-11 does not write it.
- **Natural.** 1/λ is the standard scale-invariant prior for a rate parameter; the endpoints say "between 1 and about n^{1/(2r)} effective parameters". LU has no shape hyperparameter.
- **Analogue.** The horseshoe (WG Thm 3.3; Large Prior eq. (11)): a polynomial tail gives the density condition (5) at no cost, and all n-dependence sits in deterministic constants.
- **Risk.** The faster rows depend on σ₀f̲ > τ(1−τ) (O1). With a small κ much of the log-mass sits at under-smoothing penalties.
- **Draw.** Gamma(m − α, ‖Dθ‖₁) truncated to [ℓ_n, U_n], by inverse CDF.

### 3. P2: floored rescaled Gamma

- **Law.** λ ~ Gamma(a₀, b₀n^{−r}) given λ ≥ ℓ_n. Equivalently h^r ~ Gamma(a₀, b₀) given h ≥ κ^{1/r}n^{−1/(2r)}: a prior on the bandwidth that is free of n.
- **Floor.** Hard.
- **Assumptions.** Window mass ≥ c₁n^{−a₀/2}; density ≥ cn^{−a₀/2}/λ on [ℓ_n, n^r]; (Λ2) fails.
- **Label.** PROVED (prop:P12); faster rows CONDITIONAL on L4b (cor:A2).
- **Natural.** The current conjugate Gamma, with the rate on the scale where λ lives.
- **Analogue.** Normal-gamma and Dirichlet–Laplace (WG Thms 3.4, 3.2): a Gamma mixing law whose hyperparameter is scaled with (n, p).
- **Risk.** As for #2, plus two hyperparameters (a₀, b₀).
- **Draw.** Truncated Gamma(a₀ + m, b₀n^{−r} + ‖Dθ‖₁); implemented.

### 4. RP: ramp-Pareto (the soft-floor version of #2)

- **Law.** g(λ) ∝ λ^{−1}·min{(λ/ρ_n)^{a_n}, (λ/ρ_n)^{−α}}, with ρ_n = cn^{r−1/2}, a_n = n log n, α > 0. So log λ is asymmetric Laplace about log ρ_n. As a_n → ∞ it becomes the floored Pareto.
- **Floor.** Soft: G(λ ≤ xρ_n) = α x^{a_n}/(a_n + α). No truncation in the model.
- **Assumptions.** (Λ3)(S) with any analysis level κ = xc, x < 1: ι_n ≤ e^{−n log n·log(1/x)}. (Λ1): constant mass near ρ_n and a Pareto tail above it. (Λ2) fails; use L4b.
- **Label.** Plausible with *sketch*. It rests on §2.3 and on cor:A2 restated with ρ_n in place of ℓ_n. Flag: needs (T).
- **Natural.** One continuous density, scale-invariant above ρ_n, with a power ramp below. Less canonical than #2.
- **Analogue.** WG's continuous spike-and-slab (Thm 3.1), which approximates the point-mass prior as σ₀ → 0; RP approximates the hard floor as a_n → ∞.
- **Risk.** The lemma is unreviewed. For learned σ it needs log(1/x) > 1 + η, hence a κ smaller by a constant factor.
- **Draw.** A two-component mixture of truncated Gammas: Gamma(m + a_n, U) on (0, ρ_n) and Gamma(m − α, U) on [ρ_n, ∞), U = ‖Dθ‖₁; weights from incomplete gamma functions.

### 5. Gg: unfloored growing-shape Gamma (the parked R3/A2 candidate)

- **Law.** λ ~ Gamma(a_n, b_n) with a_n/b_n = cn^{r−1/2}; a_n = c_a n at fixed σ, a_n ≍ n log n if σ is learned.
- **Floor.** Soft: G((0, xρ_n]) ≤ e^{−a_nψ(x)}, ψ(x) = x − 1 − log x (lem:grow(b), PROVED).
- **Assumptions.** (Λ3)(S) at the analysis level κ = xc, with x so small that c_aψ(x) > H; given λ ≥ ℓ_n, the floor-order window has mass ≥ 1/2 (lem:grow(e), PROVED); (Λ2) is vacuous at the floor order.
- **Label.** Headline rate at fixed σ: *sketch*, being PROVED pieces plus §2.3. Flag: needs (T); with a_n = c_a n the constants depend on H. Non-adaptive: PROVED under A/B for the floored version (prop:B with lem:grow(e), when a_n/n^{1/(2r)} → ∞); for the unfloored law the same split at ℓ_n should give it, *sketch*. The R3/A2 claim for sampled σ is a separate, parked candidate that I have not read.
- **Natural.** The conjugate Gamma with a_n pseudo-observations. No truncation and no change to the code.
- **Analogue.** The deterministic rule itself (Theorem 1), as Large Prior's deterministic τ_n: the relative spread is a_n^{−1/2}.
- **Risk.** It is the deterministic λ in disguise. Its value is the cheapest proof that no hard floor is needed.
- **Draw.** Gamma(a_n + m, b_n + ‖Dθ‖₁), exact.

## 4. Negative examples

1. **Unfloored half-Cauchy or beta-prime on λ (the horseshoe reflex).** For any scale polynomial in n, G_n([c, 2c]) is polynomial in n, hence ≥ e^{−o(n)}, and prop:C(b) gives a bounded A/B law on which the posterior is inconsistent at fixed σ. PROVED for the beta-prime, the fixed Gamma and the rescaled Gamma (label of prop:C); the half-Cauchy is my reading of the same mass bound. (KP) is the missing property: a heavy tail toward small λ is a heavy tail in dimension, and the likelihood does not police it when it is not the law of the data.
2. **P1, or any prior that is thin above the floor.** If G_n((κ′n^{r−1/2}, ∞)) ≤ e^{−C_B n^{1/(2r)}}, the posterior does not contract faster than the floor rate at any truth of the class, polynomials included (prop:B, PROVED under A/B with a floor). The same holds for the floored Gg, and for a floored Gamma on λ² (Park–Casella) with an n-free rate.
3. **Every full-support prior, as a statement uniform over A/B.** This includes my own #4 and #5 and the uncapped P4. prop:C(c) (PROVED) builds, for any prior with positive mass on some [c_n, 2c_n] below a_r log n, laws in the A/B class on which the posterior is inconsistent. Those laws have outliers whose height grows as the window mass shrinks, so they leave any class with (T) at a fixed H. This is why a soft floor must come with (T), and a hard floor need not.

## 5. Recommendation

**Prove first**, as one template theorem with one proposition per prior, in the manner of WG §3:

1. **The template with (Λ3) in both forms.** The only new mathematics is §2.3, which is short. It needs a full write-up and a blind round. The soft-floor form states (T) as an explicit hypothesis; the hard-floor form stays under A/B alone.
2. **P2.** Already PROVED. It is the reference verification.
3. **LU** (with P3 and Pareto as remarks). One line beyond cor:A1 and cor:A2. The cleanest "natural" prior with a hard floor.
4. **Gg at fixed σ.** PROVED pieces plus the lemma. It answers "is a hard floor needed?" and settles the parked candidate at fixed σ.
5. **P4, capped.** Already PROVED. It is the only prior with (KP) built in and the only one whose faster rows are unconditional. State it with its onset caveat.

**Second wave.** RP, if a soft-floor prior with a heavy upper tail is wanted. Then the uncapped P4 (Fréchet) under an explicit tail condition such as bounded errors, which is the true "optimal and natural" target: a single n-free prior on the bandwidth with no floor. It is O5, a research problem, not a verification.

**Drop.**
- P1: non-adaptive (prop:B) and dominated by P2. Keep one remark, as "current code plus a floor".
- Gamma on λ²: it is P2 with a lighter tail, and its conjugacy motive is absent, because given θ the Laplace likelihood in λ is conjugate to a Gamma on λ.
- Unfloored half-Cauchy, beta-prime and fixed or rescaled Gamma: inconsistent on an A/B law (prop:C(b)). Keep them only as the negative example.

## 6. Caveats

- §2.3 is my own sketch. Every step is elementary, but nobody has reviewed it, and its consistency with prop:C(c) rests on my reading of that construction (§2.4).
- The learned-σ exponent n log n is an expectation, not a sketch.
- "Immediate" for LU and Pareto means the hypotheses of cor:A1(a) and cor:A2 hold by a direct mass computation that I did not write out with constants.
- All onsets are those of T-11: asymptotic, with n₀(κ) far above the paper's sample sizes.
