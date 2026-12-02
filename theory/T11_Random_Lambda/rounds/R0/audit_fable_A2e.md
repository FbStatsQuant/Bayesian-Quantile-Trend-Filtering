# Cross-audit of A2e (E1–E8) and A2f (F1–F4)

Auditor: Adviser 1 (Fable). Sources: `drafts/A2e_astra.tex` (fbdd26f) and `drafts/A2f_astra.tex` (925d538). I re-derived every statement by hand while folding both drafts into `WRITEUP.tex`. No compute was run. Section and lemma names below are those of `WRITEUP.tex`.

**Result.** No ERROR. One GAP, in A2e's proof of E2; A2f repairs it. I disagree with Astra on no claim, so the divergence rule is not triggered.

| Item | Verdict | Location |
|---|---|---|
| E1 | CONFIRMED | A2e, E1 |
| E2 | GAP in A2e, repaired by A2f Part I; CONFIRMED after the repair | A2e, proof of E2, second paragraph: "use the denominator witness at proxy max(x′,4)" |
| E3 | CONFIRMED | A2e, E3 |
| E4 | CONFIRMED (with the proof of A2f Part II) | A2e, E4 |
| E5 | CONFIRMED for the proved parts; the label "OPEN" for the rougher truth under A/B is superseded by A2f F3, F4 | A2e, E5 |
| E6 | CONFIRMED | A2e, E6 |
| E7 | CONFIRMED as an accurate OPEN statement | A2e, E7 |
| E8 | CONFIRMED | A2e, E8 |
| A2f F1 | CONFIRMED | A2f Part I, Steps 1–4 |
| A2f F2 | CONFIRMED | A2f Part II, Steps 1–3 |
| A2f F3 | CONFIRMED (the claim is FALSE, as stated) | A2f Part III |
| A2f F4 | CONFIRMED (the claim is FALSE, as stated) | A2f Part III |

## E1. Verification of Effective P4: CONFIRMED

Write β = β_n, K(z) = n z^{-1/r}, Z = 1 − exp(−βK(ℓ_n)).

- **Density.** For z ≥ tℓ_n, {tψ ≤ z} = {K(ψ) ≥ t^{1/r}K(z)}, so G_t((0,z]) = {exp(−βt^{1/r}K(z)) − exp(−βK(ℓ_n))}/Z. Differentiating with K′(z) = −K(z)/(rz) gives g_t(z) = βt^{1/r}K(z)/(rzZ) · exp(−βt^{1/r}K(z)) on z ≥ tℓ_n.
- **(DC).** For t′ ≤ t the support of g_t is inside that of g_{t′}, and there g_t/g_{t′} = (t/t′)^{1/r} exp{−β(t^{1/r} − t′^{1/r})K(z)} ≤ (t/t′)^{1/r}. So G_t ≤ (t/t′)^{1/r} G_{t′}. The three comparisons follow with J = (u/l)^{1/r} (and 2^{1/r} on [1/2, 1]); u/l = s_+/s_- > 2.
- **Window.** G([p/2,p]) = Z^{-1}e^{−βw}(1 − e^{−(2^{1/r}−1)βw}) with w = K(p), valid because p/2 ≥ ℓ_n. With βw ≥ max{1, log 2/(2^{1/r}−1)} this is at least e^{−2βw}, and w ≤ ne²(p) = x/4. So q = 2, B = 2β.
- **Tail constants (the item I was asked to check).** K(lψ) = l^{-1/r}K(ψ), so G_l{K > z} = G{K(ψ) > l^{1/r}z} ≤ e^{−βl^{1/r}z}/Z ≤ 2e^{−βl^{1/r}z}. Z ≥ 1/2 holds for every n at the shipped constants: βK(ℓ_n) ≥ 10^{6/r} ≥ log 2. Hence C_G = 2, b = βl^{1/r}. With A = l^{-1/r}(2D_1 + 5): bA/2 = β(D_1 + 5/2) ≥ D_1 + β/2 + 2 = D_1 + B/4 + 2, for every n, because β ≥ 1. The remaining inequality b ≥ s_-^{-1/r} b_*(k, s_- f̲) is β ≥ β_0 = l^{-1/r} s_-^{-1/r} b_*(k, s_- f̲); it holds from n_{E1} = ⌈exp exp(max{1, β_0})⌉.
- **Scale prior and size.** IG moments E σ^{-j} = b_σ^{-j} Γ(a_σ + j)/Γ(a_σ); β_n ≤ log n for n ≥ 3.

*Remark, not an objection.* The onset n_{E1} depends on the margins, τ and H. It is asymptotic only; A2e says so and WRITEUP repeats it.

## E2. Oracle inequality for a prior on ψ: GAP in A2e, repaired; CONFIRMED

**The gap.** A2e's proof needs a lower bound on the evidence for the comparison law G_u, whose target is the dilated penalty up. The oracle size 4ne²(up) can be below 4, and A2e writes "use the denominator witness at proxy max(x′,4)". Lemma `lem:den` and Lemma `lem:cden` are stated at the oracle size x = 4ne_o² exactly (with x ≥ 4), so they cannot be cited at a proxy size. This is a gap in the citation, not a false step.

**The repair (A2f Part I, Steps 1 and 3).** Step 1 re-proves the witness for every X ≥ max{4, 4ne²(p_0)}: the set 𝒢 has ‖θ − θ*‖² ≤ (5/4)X and ν_λ(𝒢) ≥ V_r(√X/2)^r exp(−C_pr X), C_pr = C_sb(1+q) + 1/2, for λ ∈ [p_0/q, p_0] ∩ [a_0 L_n, ∞). I checked: each of the three terms of e²(p_0) is at most X/(4n); `F:sb` at radius ε/2; `F:qs` needs m ≥ 2 and n^{r−2} ≤ λε/4, both true for large n at fixed r; its constant K is O(n^{−1+1/(2r−1)}) = o(1), so c_K ≤ 2. Step 3 uses it at (p_0, X, a_0) = (up, x_D, uκ), x_D = max{4, 4ne²(up)}, with u^{-1/r}x ≤ x_D ≤ u²x, and one Jensen/Chebyshev event of probability at most 5/(4x_D) for all precisions t ∈ [l, u] at once. The exponent is D_0 x_D ≤ D_1 x.

**The transfer through the dilation comparisons (the item I was asked to check).**

1. *Scale localisation.* `lem:scaleloc` is stated for a fixed raw law. A2f redoes its four terms for the moving law G_{1/s}: the lower bound uses G_{1/s} ≥ J^{-1}G_1 on s ∈ [1,2]; the three upper bounds use only that each G_{1/s} is a probability law and, for small s, that λ = ψ/s ≥ ℓ_n. No independence of λ and s is used. Exponents rechecked: s > s_+ gives e^{−3n}; s < s_- with large loss gives exponent log(4w_0) − w_0 − 5 ≤ −5 with w_0 = H + 8 + |log c_S|; s < s_- with large variation gives −κc_S n^{r+1/2}/2 + O(n log n).
2. *Denominator.* The lower comparison G_t ≥ J^{-1}G_u is applied to the evidence, then one fixed law and one event serve all t. No union bound.
3. *Numerator.* The upper comparison G_t ≤ J G_l is applied first; convexity of t ↦ e^{−tL̂} is then used for the fixed law G_l only. A2f does not claim convexity for the moving laws, and it would be wrong to.
4. *Endpoint problems.* At s ∈ {s_-, s_+} the substitution θ′ = θ/s, λ′ = sλ gives a unit-scale problem with margins (L/s, s f̲, s f̄), floor constant slκ and size x_s = max(1, s^{-2})x. I checked every hypothesis of `lem:num`: (L1), (L3), x_s ≥ 4, condition `eq:Hx` with the original minimiser divided by s, A_s ≥ max{r, 2, c_op^{1/r}}, the three lower bounds on m_0, and m_0 x_s = O(d_r log n). The trigger: if K(slℓ_n) > A_s x_s then K(lℓ_n) > Ax, so (L4a′) is in force, and b s^{1/r} ≥ b s_-^{1/r} ≥ b_*(k, s_- f̲) ≥ b_*(k, s f̲).
5. *Set inclusion.* Δ_n²(θ′ − θ*/s) ≥ Δ_n²(θ − θ*)/max(s, s²), and max(s, s²)·x_s = max(s², s^{-1})·x, which gives M = 4 max_s max(s², s^{-1}) M_s.

## E3. Rows: CONFIRMED

Each row checked with `lem:bias`: e²(p) ≤ 2R_n, (1 + C_bv)R_n, R_n, R_n, [(2κ)^{-1/r} + C_bv V̄²(2κ)^{2−1/r}]R_n in rows 1–5; K(p) ≍ nR_n → ∞; p/2 ≥ ℓ_n. The general floor-window assertion: p = κ′n^{r−1/2}, q = κ′/κ, B = B_1 κ′^{1/r}, and A ≥ (κ′/(κl))^{1/r} makes the trigger vacuous.

## E4. No pure base rate: CONFIRMED

**The contrast argument (the item I was asked to check).** With L_b = ⌊P_b h⌋, the generating-polynomial identity (z^{L_b} − 1)^r (1 + … + z^{L_b−1}) = (z − 1)^r (1 + … + z^{L_b−1})^{r+1} gives g = D^⊤a_b with a_b ≥ 0, ‖a_b‖_1 = L_b^{r+1}, ‖a_b‖_∞ ≤ L_b^r. ⟨g, θ*⟩ ≥ c_r P_b^r √n with c_r = 2^{-r}/r!. On E_M, |⟨g, θ − θ*⟩| ≤ 2^r[√((r+1)P_b M) + M]√n. The stated P_b makes this at most half. The Chernoff bound for the Laplace sum is exp[−min{z_0²λ²/(8‖a_b‖_2²), z_0λ/(4‖a_b‖_∞)}], which for λ > D_n L_n is exp[−c min(D_n² d, D_n√n)].

**Orders.** v_n = d β^{1−1/(2r)}. Evidence ≥ e^{−C_E v_n} at p = √β L_n. Small penalties: exponent β(s_+D_n)^{-1/r} d, ratio to v_n is s_+^{-1/r} β^{1/(8r²)} → ∞. Large penalties: D_n² d/v_n = β^{1/(4r)} → ∞ and D_n√n/v_n = n^{1/2−1/(2r)} β^{−1/2+3/(8r)} → ∞ for r ≥ 2. The section volume is polynomial in n.

**Two points I checked with care.** (i) The Tonelli identity E_* 𝒩 = ∫π(ds)∫G_{1/s}(dλ) ν_λ(E_M) needs only a data-free joint law of (s, λ); it does not need independence. (ii) The oracle inequality E2 is not used at p = √β L_n (whose size may exceed its range); only `lem:den` at unit scale, which has no upper size bound, and the scale-localisation step with a different witness at 2ℓ_n.

## E5. Misspecified k: CONFIRMED (proved parts)

(a) is row 1 with B_S = V, by the last assertion of `lem:mass`. (b) I checked three things that A2e leaves short: `prop:high` is used through its proof, with a window cost O(β_n d_r) that grows but is o(x_h), x_h = d_r n^{(r−s)/r}; for the IG scale under exact ALD, G_{1/s} ≥ 2^{-1/r} G_{1/σ*} on s ∈ [σ*, σ*(1 + 1/n)] by the density comparison of E1; and the small-penalty step (Step 5) of the proof of `thm:V1` is needed, because λ = ψ/s is not bounded below uniformly in s. The bounds of Steps 5 and 6 are for each fixed (λ, σ), so they integrate against the joint law π(dσ)G_{1/σ}(dλ).

A2e labels the rougher truth under A/B "OPEN". A2f replaces this by three cases; see F3 and F4.

## E6. Sampler blocks and units: CONFIRMED

Checked against `prop:gibbs`. The difference prior contributes σ^{-m}e^{−ψU/σ}: collapsed σ | − ∼ IG(n + m + a_σ, b_σ + Q_y + ψU); augmented shape 3n/2 + m + a_σ. The η = log ψ conditional is (m − 1/r)η − (U/σ)e^η − β_n n e^{−η/r} on η ≥ log ℓ_n, which is strictly concave and integrable when U > 0. The ASIS term is −η/r − β_n n e^{−η/r}. ψ is invariant under y ↦ cy.

## E7: CONFIRMED as an OPEN statement

An atom at ψ = p gives mutually singular G_t, so (DC) fails. The statement names the missing step and does not claim inconsistency.

## E8. Certificate tradeoff: CONFIRMED

b_eff ≤ 2c^{1/r}(C_0 + d_r^{-1} log C_G), from z = c^{-1/r}d_r/2. The required exponent l^{-1/r}s_-^{-1/r}b_*(k, s_- f̲) ≥ const/f̲ is unbounded as f̲ ↓ 0. It is a statement about these two sufficient conditions.

## A2f F1 and F2: CONFIRMED

F1 is the proof of E2 (above). F2 is the proof of E4 (above).

## A2f F3. Rougher truth under A/B alone, FALSE: CONFIRMED

Success probability of a stencil 2^{-(r+1)}n^{-1/2}; about n/(r+1) disjoint stencils; so ‖Dy‖_1 ≥ n⁴ with probability → 1. Then Q_y(θ) + ψ‖Dθ‖_1 ≥ 2^{-(r+1)}n⁴ for all θ and ψ ≥ ℓ_n, the collapsed scale exceeds n² up to posterior mass O(1/n), and the free intercept spreads the posterior: Π(Δ² ≤ 1 | y) ≤ 2/n + O(1/n). The proof never uses j < r. It is the mechanism of `prop:B1`.

## A2f F4. Rougher truth under A/B + (M), full tail, FALSE: CONFIRMED

P(Q_* > n) ≤ n p_n = 1/d_r, so (M) holds with H = 1, C_H = 1. Exactly one outlier has probability ≥ 1/(2d_r); on that event the F3 bounds apply. So the expected posterior mass outside the ball is at least (1 − O(1/n))/(2d_r), and nR_n/d_r = n^{1−j/r} → ∞.

**The OPEN case** (radius MR_n with a vanishing tail under A/B + (M)) is stated accurately: `lem:local` needs V* bounded at the working order. Closed at the 2-try cap; I did not attempt it.

## Points for the Theory head (not objections to Astra)

1. In rows 4 and 5 of E3, enlarging A to (4/l)^{1/r} makes the trigger of (L4a′) vacuous, so the margin-dependent onset β_n ≥ β_0 is not needed for those two rows. A2e's proof mentions the enlargement; neither draft states this consequence, and I did not write it into WRITEUP.
2. The label of `prop:high` and item O4 say that the rougher-truth case under A/B alone is OPEN. For a fixed scale that is still right. For the shipped default (learned scale) it is now FALSE by F3. WRITEUP carries a cross-reference at O4.
