# opusP2 — W21 / T1 paper round two, first half (lines 1–242: Outline to the end of Denominator)

Copy: `T1/paper_r2/opusP2.tex`. Only the text before `\subsection{Localization}` is changed; the rest is byte-identical to `T1/paper_proof.tex` (checked with `diff`). Every `\label` of the file is still there (checked).

## 1. Numbers

| | before (round one) | after |
|---|---|---|
| words (`wc -w`, my half) | 3126 | 2938 (−6.0 %) |
| source lines (my half) | 242 | 217 |
| PDF text lines, A.2 heading to A.9 heading (`pdftotext -layout`, non-blank) | 369 | 348 (−5.7 %) |
| pages, A.2 to A.9 (`pagefrac.sh`) | 8.2 | 7.7 |
| pages, whole proof of Theorem 1, A.2 to A.12 (`pagefrac.sh`) | 14.7 | 14.2 |
| PDF text lines, whole proof | 648 | 627 |

Build: `$HOME/lean-build/w21/T1/paper/opusP2`, `latexmk`, 76 pages, 0 errors, 0 undefined references or citations, 0 overfull boxes. Theorem 2 still starts on page 49 (50 in the round-one build). The page fraction is noisy: an earlier build of mine with fewer cuts measured 7.5 pages for my half, because the heading of A.9 moved on page 43. The text-line count is steadier.

## 2. Changes, with how each matches the old step

**E1. Reduction (`pf:sec:reduction`).** (i) "the posterior at the scale 1 based on the data y/σ₀, with the prior G_n' for the penalty, where G_n' is the law of σ₀λ under G_n" became "the posterior at the scale 1 for the data y/σ₀, with the law G_n' of σ₀λ under G_n as the prior of the penalty". (ii) The last sentence ("we drop the prime and write G_n for the prior … and L, f̲, f̄, V̄, κ, κ' are its constants") became "From now on σ₀ = 1, and the prime is dropped (Appendix A.1)". *Match:* the same statements. The notation paragraph "Posteriors" (kept by N2) already says that from the end of A.3 on, G_n, L, f̲, f̄, V̄, κ, κ' are the prior and constants of the rescaled problem. Everything T2 cites (C3: the law of θ/σ₀, the constants (σ₀κ, σ₀κ', B₁, n₁) and (L/σ₀, σ₀f̲, σ₀f̄, V̄/σ₀)) is unchanged.

**E2. Lemma `pf:lem:coord`(b), proof of `pf:eq:uniform-proper`.** The display `‖y−Nc−Su‖₁ ≥ ‖·‖₂ ≥ ‖P(·)‖₂ = ‖c−Nᵀ(y−Su)‖₂` is now inline, as `‖y−Nc−Su‖₁ ≥ ‖P(y−Nc−Su)‖₂ = …`, "as P = NNᵀ". The two closing sentences ("So for each u the integral … at most ∫exp{−a‖c−Nᵀ(y−Su)‖₂}dc = ∫exp{−a‖c‖₂}dc < ∞, a bound that depends neither on u nor on λ. Integrating it against the probability measure Q_λ and multiplying by …") became "So the inner integral over c is at most ∫e^{−a‖c‖₂}dc < ∞ for every u and λ; as Q_λ is a probability measure, this gives the upper bound". *Match:* the same steps: ρ_τ ≥ a|·|, the ℓ₁ norm dominates the norm of the projection, translation invariance in c, uniformity in (u, λ), and integration against the probability Q_λ. The middle step ‖·‖₁ ≥ ‖·‖₂ is no longer written out.

**E3. Lemma `pf:lem:check`(e), the case t < 0.** Old: "for t < 0, R_i(t)² = ∫_t^0 2(s−t)1(s<Z_i<0)ds and τ − F_i(s) ≤ f̄|s| give the same bound f̄|t|³/3". New: "and similarly E R_i² ≤ f̄|t|³/3 for t < 0". *Match:* the same computation as for t > 0, with the representation R_i(t) = ∫_t^0 1(s<Z_i<0)ds that part (d) of the same proof already writes out for t < 0. (See item 4.)

**E4. `pf:sec:mix`.** (i) "the map (c,u) ↦ Nc+Su has a constant Jacobian, whose determinant has the absolute value j_n > 0 for every λ; so ν_λ has the Lebesgue density …" became "By Lemma coord(b), ν_λ has the Lebesgue density …". The notation section defines j_n as that absolute value and says it does not depend on λ. (ii) The display `0 < ∫G_n N_λ(ℝⁿ) < ∞ for every y` is now inline, and "The factor (λ/2)^m is part of ν_λ, and this is what makes the bound uniform in λ: for every y, λ ↦ N_λ(ℝⁿ) is positive and bounded by a finite quantity that does not depend on λ" became "Since ν_λ carries the factor (λ/2)^m, the bound (uniform-proper) does not depend on λ". (iii) The σ₀ sentence and the measurability sentence are reworded more briefly. *Match:* every claim T2 cites (C3, C4) is still stated: 0 < ∫G_n N_λ(ℝⁿ) < ∞ for every n > r, every y and every probability distribution G_n on (0, ∞) that does not depend on the data; the same at every σ₀ > 0; Π(·∣y) is proper; y ↦ Π(B∣y) is Borel, by Tonelli applied to a nonnegative, jointly measurable integrand.

**E5. Spline approximation, opening sentence.** "let h, J', V_J and P_J be as in Appendix A.1. Then h ≤ 2n/J and dim V_J ≤ J+r" became "the h and V_J of Appendix A.1 satisfy h ≤ 2n/J and dim V_J ≤ J+r". *Match:* the same two facts.

**E6. Lemma `pf:lem:sb`, proof.** (i) "Here the γ_q, q ≥ 1, are i.i.d. N(0,1), and μ₁ ≥ μ₂ ≥ … are the squared singular values of G_V …, padded with μ_q = 0 for q > min{n,m}" became one clause: "with γ_q i.i.d. N(0,1) and μ₁ ≥ μ₂ ≥ … the squared singular values of G_V …, padded with zeros". (ii) "For q > m, μ_q = 0. Hence μ_q ≤ b_ev q^{−2r} for every q ≥ 1" became "As μ_q = 0 for q > m, μ_q ≤ b_ev q^{−2r} for every q ≥ 1". *Match:* the same content; the constants b̃, b_ev, K_ϱ, ϑ_r, β_r and C_sb are unchanged.

**E7. Lemma `pf:lem:qshift`, proof.** (i) "where e_{j'} is the coordinate unit vector of the neighbor j' among the remaining coordinates" became "the unit vector of the coordinate j'". (ii) The sentence after the concavity display, "so Λ(ϱ) − Λ(ϱ−a) ≤ 4φ(ϱ/4)a/ϱ for 0 ≤ a ≤ ϱ/2", which restated the display, is removed. The display now ends with a full stop, and the next sentence reads "For |t| ≤ 1/λ, this display with a = |t|δ_A ≤ ϱ/2 (trivial if a = 0) gives g(t) ≥ g(0)e^{−λ|t|(1+K)}". *Match:* the same inequality applied at the same a; the case a = 0, which the old text covered with "0 ≤ a", is now named.

**E8. Paragraph on g_r.** "lies in (0,1]. Indeed, g_r ≤ (G_w)₁₁ = 1. For v ≠ 0, …" became "lies in (0,1]: g_r ≤ (G_w)₁₁ = 1, and for v ≠ 0, …". *Match:* the same words, joined.

**E9. Lemma `pf:lem:bias`, proof.** (a) The four sentences became three: write g = Nc+Su with u = Dg (Lemma coord(b)); since θ* − Su* ∈ 𝒫 (Lemma coord(a)), the minimum over c is ‖P^⊥(θ*−Su)‖² = ‖P^⊥S(u*−u)‖²; the resulting function of u is a strictly convex quadratic (λ > 0), so its minimum is attained. "Projects onto 𝒫^⊥" and "coercive" are no longer written out, since a strictly convex quadratic is coercive. (b) The three-line `align` became a two-line `gather`, and the sentence "Since (2r−1)/r = 2−1/r, the sum of the two bounds is the first claim" moved into the lead-in. *Match:* the same w = ⌈λ^{1/r}⌉, the same checks r ≤ w < λ^{1/r}+1 ≤ 2λ^{1/r} and w ≤ n/2+1 ≤ m, and the same two bounds at u_w, with the same constants: 2^{2r−1}C_s²(V*)²λ^{2−1/r}n^{−(2r−1)} and C_s²(V*)²λ^{2−1/r}n^{−(2r−1)}. Their sum gives C_bv = C_s²(2^{2r−1}+1). The step from n ≥ 2r+2 to n/2+1 ≤ m is no longer spelled out as "≤ n − r = m".

**E10. Lemma `pf:lem:jc`, proof.** (i) The display `0 < G_n(W')v₀ ≤ Z₀ ≤ V_r(C₂x)^{r/2} < ∞` is now inline; the bound on Z₀ comes from the sentence before it. (ii) The Jensen display is now inline. (iii) "Write L̄ = Σℓ̄_i … Since ν̄ does not depend on the data and the Z_i are independent, ℓ̄_i depends on the data only through Z_i, and the ℓ̄_i are independent" became "Since ν̄ does not depend on the data, L̄ = Σ_i ℓ̄_i, where ℓ̄_i = ∫ℓ_i(δ_i)dν̄ is a function of Z_i alone, so the ℓ̄_i are independent". (iv) "Var(ℓ_i(z)) ≤ z²/4 ≤ z²" became "Var(ℓ_i(z)) ≤ z²". The reason is still given: the values lie in an interval of length |z|. *Match:* the same steps (GGV Lemma 8.1, Jensen, Fubini, the Cauchy–Schwarz variance bound, Chebyshev) and the same event probability C₂/x. Independence of the Z_i is still used: the y_i are independent by the hypothesis of the lemma.

**E11. Lemma `pf:lem:den`.** (i) Statement: the clause "where A = n^{−1/2}P^⊥S, B_ϱ and φ are also defined" is removed. These symbols do not appear in the statement and are defined globally in Appendix A.1 (pure rewording). (ii) "let u° attain the minimum defining 𝔟²_n(θ*;λ*) in Lemma bias(a)" became "the minimum of Lemma bias(a) at λ*". (iii) The display for ‖δ‖₂² ≤ 5x/4 is now inline, without restating (pyth). (iv) "ε = √(x/n) ≥ 2n^{−1/2} ≥ n^{−1/2}" became "≥ n^{−1/2}". (v) "≤ n^{−1/2}√n n^{r−2} = n^{r−2}" became "≤ n^{r−2}". (vi) "c_K = (1+K/2)/(1−e^{−2}) ≤ 2" became "c_K ≤ 2"; the formula is in the statement of Lemma qshift. (vii) The two-line `align` for −log Q_λ(u°+B_{ε/2}) became one display, with the reason for the equality, (n^{r−1/2})^{2/(2r−1)} = n, given in words. (viii) The display n(2/(λε))^{2/(2r−1)} ≤ q^{2/(2r−1)}nε²/4 ≤ qx is now inline, and the intermediate λε ≥ λ*ε/q is dropped; the reason "λ ≥ λ*/q" is kept. (ix) In "Evidence", "C₁ = max{f̄/2, 1/L}" is dropped; Lemma jc states that this is its C₁ under Assumptions A and B. *Match:* the same set 𝒢, the same radius, the same bounds δ_A ≤ n^{r−2} ≤ λ(ε/2)/2 and K ≤ 1, the same n_D ≥ max{r+2, 4/κ}, and the same v₀. C_D, Ω_E, 5/(4x), n_D, `pf:eq:ucirc` and `pf:eq:den` are unchanged (C3, C4).

## 3. Looked at and left as it is

- **Outline (`pf:sec:outline`), including "Where the rate comes from".** The lead ruled that the list stays for now (HQ decides O1).
- **Lemma `pf:lem:F` (statement and proof).** Each sentence carries a support claim or a constant that `c_∞`, `c_F` and `c_op` need: the Lagrange-weight bound, the three cases, and the Schur test. I found no repetition. The clause "since b_{r−1}(t) = 0 for t ≤ r−2" in the first sentence is not strictly needed for s_l(i) = p_i(l), but cutting it saves 7 words and a referee might want it, so it stays.
- **Lemma `pf:lem:sb`, the "Eigenvalues" and "Gaussian small ball" paragraphs.** Every step feeds a constant: b̃, b_ev, K_ϱ, ϑ_r, β_r. I re-derived each of them, and all are correct as written.
- **Lemma `pf:lem:qshift`, the AM–GM/Jensen/Prékopa part and the Λ-concavity part.** These are dense already.
- **Lemma `pf:lem:smooth`.** Dense already.
- **Lemmas `pf:lem:check`(a)–(d) and `pf:lem:coord`(a), (c).** Each sentence is a needed step.
- **The statements of all lemmas,** apart from the pure rewording in E11(i). The statement of `pf:lem:bias`(b) keeps "In particular … hence for all sufficiently large n", which `pf:sec:main` uses with c₀ = κ'.
- **The Denominator display `pf:eq:ucirc` and the K display.** T2 cites neither, but both are read several times in the proof.

## 4. Things for the lead to decide

- **E3.** The case t < 0 of Lemma check(e) is now "similarly". The computation is a mirror image of the case t > 0 and uses the representation of R_i(t) that part (d) writes out. A strict referee might want the one-line formula back (+20 words).
- **E9(a).** I dropped "coercive" and kept "strictly convex quadratic … so its minimum is attained". A strictly convex quadratic on ℝ^m has a positive definite Hessian, so the claim holds; the word was redundant.
- **E2.** The chain ‖·‖₁ ≥ ‖·‖₂ ≥ ‖P·‖₂ is collapsed to ‖·‖₁ ≥ ‖P·‖₂. Both steps are elementary, but if the lead prefers the explicit middle step, it costs 3 tokens.
- **Gains are small.** Round one already removed the repetition, and the lemma proofs in this half are tight. A third pass would save well under 2 % (my second pass saved 0.3 %). Larger cuts in this half would need the outline (O1) or the bias functional (O2), both out of my scope.
