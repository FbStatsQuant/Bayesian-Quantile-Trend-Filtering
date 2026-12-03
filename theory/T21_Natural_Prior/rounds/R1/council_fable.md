# T21 R1 council review: Fable

**Reviewed:** `rounds/R1/merged.tex` (commit e25b86f; 25 pp) and `rounds/R1/unification.md`, against the frozen T-11 text (`git show cf5d81e:theory/T11_Random_Lambda/WRITEUP.tex`, cited below as W:line), PLAN_FINAL D1–D8, `H2_QUESTIONS.md` and `divergence_sol.md`.

**Method.** Every proof line was re-derived by hand. No interpreter was run. `merged.tex` was compiled with pdflatex into a scratch directory: 25 pages, no undefined references. I did not open the other council files. Line numbers "l.N" are lines of `merged.tex`.

**Result in one line.** I found no fatal and no major error. Theorem II and every item C1–C7 and S1–S14 check out. There are 9 minor claims; all are wording, provenance or summary-versus-statement.

---

## Claims

### F1. The decision sheet says rows 1–7 "pass the revised D4", but the body supports only the tuning-free half for rows 5–7
- **Location.** Sheet l.91 ("Rows 1–7 pass the revised D4"); `tab:verif` column "D4 (revised)", rows 5–7 (l.555–557); against the labels at l.508, l.522, l.534.
- **Claim.** D4 has two definitions, *tuning-free* and *natural* (PLAN_FINAL D4; tests (i)–(iv) and (v)–(vii) at l.448). The sheet and the table give one "yes". The body does not support "natural" for the soft-floor rows:
  - item 5: "(vi) only in a weak sense … this prior is the deterministic rule λ = 2ℓ_n with a little noise" (l.508);
  - item 6: "less standard than the others" (l.522), so test (v) is not a clear yes;
  - item 7: tests (v) and (vi) are not assessed, and the label says it is the deterministic rule "even more closely than item 5" (l.534).
- **Evidence.** Relative spread of item 5 is a_n^{-1/2} → 0; of item 7 it is 1/(2ℓ_n) → 0. Neither is "a prior on the amount of smoothing" in any working sense.
- **Severity.** Minor (the body is honest; the summary is not). It matters because the sheet is the owner's decision page and item 5 is the only menu prior for Theorem II.
- **Suggested fix.** Split the verdict on the sheet and in `tab:verif`: "tuning-free: yes for rows 1–7; natural: yes for 1–4, weak for 5, non-standard family for 6, witness only for 7".

### F2. The named condition Λ3S(H) is not a condition on the prior alone; a class-free form of nearly the same strength is available and is not stated
- **Location.** Def. `def:Lambda`, eq. (2) (l.163–171); sheet l.63; l.187; l.351.
- **Claim.** D_0 = B_1 + 4C_D C_1′ contains the unit-scale margins and radius. In original constants these are (L/σ_0, σ_0 f̄, V̄/σ_0), so D_0 also depends on σ_0. The three places that list the dependence name "(L, f̄) and V̄" only. More important for T26: the hypothesis that Theorem II names cannot be checked from the prior alone. The two class-free forms offered are (c), which is stronger, and Λ3S^∞, which is much stronger.
- **Evidence.** The form "(−log p_n − Hn)/d_n → ∞" is class-free. It implies Lemma 2(b) for every value of D_0 (then −log p_n ≥ Hn + (D_0+1)d_n eventually), so it gives Λ3S(H) with C_R = 1/e. It is implied by (c), because ηn/d_n → ∞. So (c) ⟹ this form ⟹ (b) ⟹ (2), and none of the theorem's constants change.
- **Severity.** Minor (the statement is precise and the theorem is correct as written).
- **Suggested fix.** Add this form to Lemma 2 and put it on the sheet as the fixed-level condition on the prior. Add σ_0 to the dependence list of D_0 at l.63, l.187 and l.351.

### F3. "T-11 has no displayed statement for P4 at the floor order" is not exact
- **Location.** Label of Prop. `prop:v3`, l.481; repeated in substance at l.578 (Q1).
- **Claim.** T-11 Remark `rem:kappaV` (W:393–400, PROVED; proof W:2688–2696) is a floor-order statement that names P4. Its target is λ* = 4ℓ_n with window [2ℓ_n, 4ℓ_n] and tail C n^{-1/(2r)}. It holds "under the other hypotheses of … Corollary A2L (prior P4, with the factor F_n)". Its proof asserts the P4 mass of that window ("at least e^{−C_{v,r}β_n n e_o²} under P4, as in the proof of Corollary A2L", W:2694).
- **Evidence.** W:394, W:2690, W:2694. The remark is restricted: κV* > ¼, a learned scale under (M), and the rate conditions of `cor:A2L`. Its window is [2ℓ_n, 4ℓ_n], not [ℓ_n, κ′n^{r−1/2}].
- **Severity.** Minor (provenance sentence only). The label "conclusion EXISTING, window NEW" is still right, for both `cor:A1(a)` and `cor:A1L`.
- **Suggested fix.** Replace the sentence with: "T-11 displays no mass bound for P4 on the window [ℓ_n, κ′n^{r−1/2}]. `cor:A2P4` treats the faster rows. `rem:kappaV` treats P4 at the floor-order target 4ℓ_n only for κV* > ¼, with a learned scale and under the rate conditions of `cor:A2L`."

### F4. The onset statement "n_S(H) grows at least like exp(H/0.193)" is not supported by what is proved
- **Location.** l.374; also l.353 ("b = liminf … < ∞, for instance a Gamma prior with shape c_a n") and `tab:verif` row 8.
- **Claim.** The document proves only the upper bound p_n ≤ exp{−ψ(½)a_n}, that is b_n ≥ 0.193 log(en). A lower bound on the onset needs the reverse inequality, b_n ≤ (ψ(½)+o(1)) log(en), which is nowhere shown. The same one-sided bound cannot show that b is finite for the shape-c_a n Gamma.
- **Evidence.** The reverse bound is true and takes one line: for Y ~ Gamma(a,1), P(Y ≤ a/2) ≥ (a/2−1)^{a−1}e^{−a/2}/Γ(a) = exp{−ψ(½)a − O(log a)} by Stirling. With Lemma 2(d) this gives the claim.
- **Severity.** Minor (the claim is true; its support is missing).
- **Suggested fix.** Add the line above, or reword to "the bound proved here certifies only the levels H < 0.193 log(en)".

### F5. Sequences t_n that leave [0,1]
- **Location.** Def. `def:T` (l.190) against Lemma `lem:T`(a), (b) (l.200, l.202) and Prop. `prop:N`(b) (l.411).
- **Claim.** (T)(H,t) requires t_n ∈ [0,1]. The stated values t_n = C_H/d_n, 2J/d_n and 4H̄²/(ε²n) can exceed 1 at small n.
- **Evidence.** For example 2J/d_n > 1 whenever n < (2J)^{2r}. The paragraph at l.197 already writes the Astra class correctly as min{1, C_T/d_n}.
- **Severity.** Minor (nit; nothing downstream changes).
- **Suggested fix.** Write min{1, ·} in the three places.

### F6. Q3: "still far above e^{−B_1 d_n}" is false at B_1 = 1 for the recommended β = 1000
- **Location.** §9, Q3, second bullet, l.593; unification §2, Q3.
- **Claim.** Before the threshold ℓ_n ≥ β, the exact mass (q−1)ℓ_n/(β+qℓ_n) is said to be "still far above e^{−B_1 d_n} for large n". "Before the threshold" and "for large n" contradict each other, and at B_1 = 1 the inequality of Λ1 fails in part of that range.
- **Evidence (hand arithmetic; k = 2, κ = 10⁻⁴, q = 4, β = 1000).**
  - n = 100: ℓ_n = 10, mass = 30/1040 ≈ 0.029; d_n = 100^{1/6} ≈ 2.15, e^{−d_n} ≈ 0.116. The mass is below e^{−d_n}.
  - n = 150: mass ≈ 0.075 against e^{−d_n} ≈ 0.100. Still below.
  - n = 200: mass ≈ 0.139 against 0.089. Above.
  - At β = 1 and n = 100 the mass is 30/41 ≈ 0.73.
- **Severity.** Minor. The conclusion "Λ1 holds either way with the same B_1; only the onset n_1 moves" is correct, and the labels do not change. The judge fixes the default from this bullet, so the size of the move should be stated: at B_1 = 1, n_1 is below 40 for β = 1 and between 150 and 200 for β = 1000.
- **Suggested fix.** Replace "still far above … for large n" with the two onsets, or say "Λ1 then holds from a later n_1, or with a larger B_1".

### F7. Sheet: `prop:B` sits inside the paragraph headed "Necessity (median only)"
- **Location.** Sheet l.73, last sentence ("Upper tail: EXISTING `prop:B`").
- **Claim.** `prop:B` holds at every τ and is not a necessity statement. The body says so (N4 label, l.442: "not restricted to the median", "not a necessity statement for the headline rate"). The sheet's heading puts it under both.
- **Severity.** Minor (summary versus statement; D3 asks for the τ scope of each item).
- **Suggested fix.** "Upper tail (every τ; a lower bound on posterior spread, not a necessity statement): EXISTING `prop:B`."

### F8. The check list of §11 omits five new statements
- **Location.** Table `tab:sp` (l.636–657); unification §4.
- **Claim.** The list is described as every NEW claim without two blind derivations. These are not on it:
  1. the exact P2 default mass 1 − exp(−3κn^{−1/2}) (l.455; Astra only);
  2. "The analysis level is free", with exponent ψ(x) log(en) and ψ(0.1) ≈ 1.40 (l.510; Fable only);
  3. `tab:verif` row 8 and the note that row 9 fails Λ3S(H) at every H > 0 (l.558, l.564);
  4. the argument that the laws of `prop:C`(c) leave every class (T)(H,t) under Λ3S^∞ (l.363);
  5. the sampler draws stated in the labels of items 4 and 6 (l.493, l.522).
- **Evidence.** I checked all five; each is correct (see the table, "Extra").
- **Severity.** Minor (process: D7 list completeness). No content change is needed.
- **Suggested fix.** Add them to `tab:sp`, or say that the list covers displayed propositions only.

### F9. Small wording points (one batch)
- **l.148, template sentence.** "the excess complexity that of WG3" does not say which object of this document plays WG3. In Large Prior, (WG4)–(WG5) drive the prior-mass lower bound and (WG3) says that the prior puts exponentially little mass outside the sieve. The analogue here is the floor condition: Λ3H, and Λ3S directly ("exponentially little mass below ℓ_n"). The window ↔ WG4–WG5 half of the sentence is right.
- **l.580, equivariance.** Under y ↦ cy the constants that change are (κ, b_0, β) and also the IG rate b_σ (σ′ ~ IG(a_σ, c·b_σ)) and P4's rate (b_K ↦ c^{−1/r}b_K). `cor:A1L` holds for every fixed value of each, so the conclusion stands; the list is incomplete.
- **l.484, Prop. `prop:v4`.** The law is defined only for n > κ², while Λ0 asks for a law at every n > r. This is harmless at κ = 10⁻⁴. Say "for n > max(r, κ²)" or define G_n arbitrarily before.
- **l.276.** "The onset n_0 depends on the prior through (n_1, n_S)": it also depends on (κ, κ′, B_1), through n_I, n_D, κ′² and n_b. The next sentence lists them; join the two.
- **Severity.** Nit.

---

## Independent-check table

"Correct" means I re-derived the step and it holds as stated in `merged.tex`.

| Item | Verdict | What I checked |
|---|---|---|
| **C1** | checked-correct | Z_i − δ_i = y_i − θ_i, so L̂(θ−θ*) = Q_y(θ) − Q_*. Hence N_λ(ℝⁿ) = e^{Q_*}∫e^{−Q_y}dν_λ for every y and every λ > 0. |
| **C2** | checked-correct | ρ_τ(z) ≥ a_τ\|z\|; ‖·‖₁ ≥ ‖·‖₂; ‖N^⊤w‖₂ ≤ ‖w‖₂ and N^⊤N = I_r. So Q_y(Nc+Su) ≥ a_τ‖N^⊤(y−Su) − c‖₂. |
| **C3** | checked-correct | ∫_{ℝ^r} e^{−a‖c‖₂}dc = rV_r∫₀^∞ s^{r−1}e^{−as}ds = r!V_r a^{−r}. With Q_λ a probability law: C_ev = r!V_r a_τ^{−r}. |
| **C4** | checked-correct | See "C4 trace" below. |
| **C5** | checked-correct | See "C5 written out" below. |
| **C6** | checked-correct | `thm:A` (W:325): M_0, C_0 depend only on (k, L, f̲, f̄, q, A); n_0 also on κ, V̄, Υ and the onset of the hypotheses. Proof of `cor:A1` (W:1773): q = κ′/κ, B = B_1κ′^{1/r}, A = max{r, 2, c_op^{1/r}, q}, κ′^{−1/r}d_n ≤ ne_o² ≤ C_1′d_n. So M = M_0(1+B_1κ′^{1/r})C_1′ and C_I = C_0κ′^{1/r}: functions of (k, L, f̲, f̄, V̄, κ, κ′, B_1) only. In the proof of `thm:A`, Case 2, the prior enters only through L1, L3 and the window mass. G_n⁺ is data-free, has no mass below ℓ_n, and G_n⁺(W) = G_n(W)/(1−p_n) ≥ e^{−B_1d_n} for n ≥ n_1. So Theorem I applies to it with constants free of p_n. |
| **C7** | checked-correct | See "C7 arithmetic" below. Lemma 2(b): p_n e^{Hn+D_0d_n} ≤ e^{−d_n} ≤ 1/(e·d_n), from ve^{−v} ≤ 1/e. |
| **S1** | checked-correct | T_n = 8·4^{ℓ_c}{C+1+\|log g_n\|/n} ≤ 8·4^{ℓ_c}{C+1+b(H,c)} = 2H−1. Errors lie in [−T_n−1, T_n+1] ⊂ [−2H, 2H]; ρ_{1/2} = \|·\|/2 gives Q_* ≤ Hn surely. N3 applies for each large n separately (W:2248: Chebyshev bound 32 log₄n/√n, then V_rn^re^{−3n}p_n² ≤ e^{−n/2}). The label's arithmetic (mean check loss (T_n+1)/4 ≤ H/2; factor 2·4^{ℓ_c}) is right. |
| **S2** | checked-correct | In `eq:evcomp` (W:2220) with θ̃ = y, λ_a = c, λ_b = 2c: the bracket is ½ + log(1+2^{r+2}c) − log 2 + \|log min(1,c)\| = C_N(c). By (E2), 2c‖Dy‖₁ ≤ 2^{r+1}c‖y‖₁, so −½‖y‖₁ + 2c‖Dy‖₁ ≤ −(1−γ_c)Q_*. {Δ_n² ≤ ¼} ⊂ U by (E1). |
| **S3** | checked-correct | T = 4H̄−1 ≥ 1; margins (1, ¼, ¼) hold for T ≥ 1 (W:2238). E\|y_i\| = ¼ + ½(T+½) = (T+1)/2, so Eρ_{1/2} = H̄. ρ ≤ 2H̄ gives Var ≤ 4H̄² and the Chebyshev bound. On {Q_* ≥ (H̄−ε)n}: Π ≤ V_rn^r exp{−n[(1−γ_c)(H̄−ε) − C_N − b]} → 0. The display "sufficient / necessary" (l.433) and C_N(2^{−(r+5)}) ≈ 5.47 at r = 3 are right. t_n needs min{1,·}: F5. |
| **S4** | checked-correct | ∫₀^ϱ λ^{−1}(λ/ϱ)^a dλ = 1/a; ∫_ϱ^∞ λ^{−1}(λ/ϱ)^{−α}dλ = 1/α; constant aα/(a+α). G((0,xϱ]) = αx^a/(a+α); at x = ½: p_n = α2^{−a_n}/(a_n+α) ≤ 2^{−a_n}. G([ϱ,2ϱ]) = a(1−2^{−α})/(a+α) ≥ ½(1−2^{−α}) for a ≥ α, and [2ℓ_n, 4ℓ_n] ⊂ W. Natural verdict: F1. |
| **S5** | checked-correct | Window = {K_1 ≤ K ≤ K_0}, K_1 = (κ/κ′)^{1/r}K_0. Mass ≥ e^{−b_KK_0}b_K^{s}(K_0^{s} − K_1^{s})/Γ(s+1) = display × (b_KK_0)^{s} ≥ display when b_KK_0 ≥ 1. Default: (e^{−K_1} − e^{−K_0})/(1 − e^{−K_0}) with K_1 = 4^{−1/r}K_0, which is at least the bound. Provenance sentence: F3. |
| **S6** | checked-correct | Unconditioned Laplace: mass of (−∞,0] is ½e^{−2ℓ}; of (0,ℓ) is ½e^{−ℓ} − ½e^{−2ℓ}; of (4ℓ,∞) is ½e^{−2ℓ}. Divide by J_n ≥ ½: p_n ≤ e^{−ℓ_n}; window mass → 1. ℓ_n/n = κn^{r−3/2} → ∞ for r ≥ 2. Natural verdict: F1. |
| **S7** | checked-correct | ∫_{ℓ_n}^{n^r}dλ/λ = log(√n/κ); window integral = log(κ′/κ), valid for κ′ ≤ √n. K(n^r) = 1. Domain nit: F9. |
| **S8** | checked-correct | `lem:grow`(e) (W:974) with c = 2κ > κ and κ′ > 2κ: G_n⁺((κ′n^{r−1/2},∞)) ≤ 2e^{−χa_n} ≤ min{½, e^{−C_Bd_n}} for large n, since a_n/d_n → ∞. `prop:B` (W:528) then bounds EΠ⁺(B\|y) ≤ C/d_n with c_0, C free of H. The split (C5) holds for any Borel B. Theorem II(a) bounds Eπ_n⁻. |
| **S9** | checked-correct | Half-Cauchy density on [c,2c] is at least 2/{πs_n(1+4c²/s_n²)}; times the length c. This is a negative power of n for s_n = n^{±a}. The rescaled-Gamma line is also right. |
| **S10** | checked-correct | (a) p_n = 0. (b) as in C7. (c) −log p_n ≥ (H+η)n and ηn ≥ (D_0+1)d_n eventually. (d) if p_n > 0 then C_R > 0 and −log p_n ≥ Hn − log C_R, using D_0 ≥ 0, d_n ≥ 1. (e) both directions. Suggested extra form: F2. |
| **S11** | checked-correct | X_i ≤ \|Z_i\|, EX_i^p ≤ J. P(max X_i > n) ≤ Jn^{1−p}. EX_i′ ≤ J^{1/p}. X_i′² ≤ n^{2−p}X_i^p, so Var ≤ Jn^{2−p}; Chebyshev gives Jn^{1−p}. Total 2J/d_n. The alternative pair ((2+H_0)/σ_0, 2H_0/d_n) follows from `prop:moment`(a) (W:476). Range of t_n: F5. |
| **S12** | checked-correct | Integrating b out gives the beta-prime marginal on [ℓ_n,∞). At a = α = 1 the unfloored survival function is β/(β+u), so the floored mass of [ℓ_n, qℓ_n] is 1 − (β+ℓ_n)/(β+qℓ_n) = (q−1)ℓ_n/(β+qℓ_n). The general bound matches `prop:tlg`(b) (W:648). |
| **S13** | checked-correct, with F3, F6, F9 | **Q1.** `cor:A1L`(a) is quoted faithfully (W:454–463), including "M, C and n_0 all depending on H" and T-11's unnormalised check loss. The ψ = σλ option is OPEN and is not a reduction: given σ, θ/σ has the unit-scale posterior with the same G_n (ν_{ψ/σ}(dθ) = σ^rν_ψ(dθ′)), but the convexity step of `thm:AL` (W:2471) needs a fixed ν_λ. **Q5.** κ is on σ_0λ in `thm:A`/`cor:A1` (W:293, W:1408) and on raw λ in `cor:A1L` (W:454); κ_u = σ_0κ; 10⁻⁴ × 0.15 = 1.5 × 10⁻⁵. **Q3.** Thresholds (β/κ)^{2/5}: 39.8 and 631. Conversions b_{0,u} = b_0/σ_0, β_u = σ_0β, b_{K,u} = σ_0^{1/r}b_K are right. **G-L.** OPEN; `lem:scaleloc` uses λ ≥ ℓ_n in its small-scale step (W:2441). **The A-5 split:** see "Known item" below. |
| **S14** | checked-correct, with F4 | 0.193·log(en): 1.08, 1.53, 1.97. 0.693·log(en): 3.9, 5.5, 7.1. κn^{r−3/2} at r = 3, κ = 10⁻⁴: 0.1, 3.2, 100. |
| **Extra** (F8) | checked-correct | P2 default 1 − exp(−3κn^{−1/2}) (memoryless). ψ(0.1) = 1.4026. Row 9: p_n ≥ G_n([c,2c]) ≥ e^{−o(n)} and Lemma 2(d). The `prop:C`(c) laws have Q_* ≥ (T_n/2)·Bin(n,½) and T_n → ∞ under Λ3S^∞, so they leave every (T)(H,t). Draws: Gamma(m, U) on [ℓ_n, n^r]; the two-piece Gamma mixture for item 6. |

### C4 trace (T-11 `lem:den` and `lem:jc` at cf5d81e, with prior mass below ℓ_n)
1. **Hypotheses.** `lem:den` (W:1589–1595) assumes (L1) only. (L3) appears once, in "Under (L3), G_n(W′) = G_n(W)". Here λ*/q = ℓ_n, so W′ = W without (L3).
2. **Small ball (W:1603–1607).** This step fixes one λ ∈ W′ and is a statement about ν_λ. The law G_n does not appear in it.
   - It uses λ ≥ ℓ_n and ε ≥ n^{−1/2} to get n^{r−2} ≤ λε/4 for n ≥ 4/κ. That is the condition of (F5) at radius ε/2.
   - With (F4) it gets K ≤ 1, hence c_K ≤ 2, for n ≥ n_D(κ, r).
   - It uses λ ≥ λ*/q ≥ (2/ε)^{2r}/q to get n(2/(λε))^{2/(2r−1)} = q^{2/(2r−1)}nε²/4 ≤ qx, and λ ≤ λ* to get 2λ²‖u°‖² ≤ x/2.
   - Result: ν_λ(𝒢) ≥ v_0 = V_r(√x/2)^r e^{−C_{pr}x} for every λ ∈ W′.
3. **Evidence (`lem:jc`, W:1550–1562).** The lemma has no floor hypothesis. Its proof restricts the nonnegative integrand to W′ × 𝒢:
   ∫G_n(dλ)∫e^{−L̂}dν_λ ≥ ∫_{W′}G_n(dλ)∫_𝒢 e^{−L̂}dν_λ = Z_0∫e^{−L̂}dν̄, with Z_0 ≥ G_n(W′)v_0.
   The mass of G_n outside W′, below the floor included, adds a nonnegative term that is dropped. ν̄ ∝ 1_{W′}1_𝒢 G_n(dλ)ν_λ(dθ) is a probability measure that does not depend on the data (Λ0; 𝒢 is deterministic; Z_0 ≤ V_r(√x/2)^r < ∞). Jensen and then Chebyshev (EL̄ ≤ (5/4)C_1x, Var L̄ ≤ (5/4)x) give the event of probability at least 1 − 5/(4x).
4. **Conclusion.** Eq. (6) of `merged.tex` holds for G_n with p_n > 0, with the same C_D and n_D. The trace at l.311 is accurate.

### C5 written out
For n ≥ n_1 and every data vector: 0 < D⁺ < ∞ and 0 ≤ A⁻ ≤ D⁻ < ∞ (Lemma `lem:ev`, G_n([ℓ_n,∞)) > 0, N_λ(B) ≤ N_λ(ℝⁿ)). Then

Π(B|y) = (A⁺ + A⁻)/(D⁺ + D⁻) = [D⁺/(D⁺+D⁻)]·(A⁺/D⁺) + A⁻/(D⁺+D⁻) ≤ A⁺/D⁺ + D⁻/(D⁺+D⁻) = Π⁺(B|y) + π_n⁻(y).

The first factor is at most 1 and A⁻ ≤ D⁻. A⁺/D⁺ = Π⁺(B|y) because the factor 1 − p_n cancels.

### C7 arithmetic
On Ω_E ∩ {Q_* ≤ Hn}, by eqs. (6) and (7) and Λ1 (V_r cancels):

π_n⁻ ≤ p_n·r!a_τ^{−r}e^{Hn} / [e^{−B_1d_n}(√x/2)^r e^{−C_Dx}] = (r!/a_τ^r)(2/√x)^r p_n exp{Hn + B_1d_n + C_Dx}.

- x ≥ 4 (from ne_o² ≥ 1, that is n ≥ κ′²) gives (2/√x)^r ≤ 1.
- x ≤ 4C_1′d_n gives C_Dx ≤ 4C_DC_1′d_n.
- So the exponent is Hn + D_0d_n with D_0 = B_1 + 4C_DC_1′. The residual is exactly p_n e^{Hn+D_0d_n}, and Λ3S(H) makes the bound (r!/a_τ^r)C_R/d_n.
- P(Ω_E^c) ≤ 5/(4x) ≤ (5/16)κ′^{1/r}/d_n, from x ≥ 4κ′^{−1/r}d_n.
- Hence C_− = (5/16)κ′^{1/r} + (r!/a_τ^r)C_R.

The bounds on x use `lem:bias`(b) for n ≥ 2r+2 and r^r ≤ κ′n^{r−1/2} ≤ (n/2)^r (W:1540). All the onsets are in n_0.

### Known item: the A-5 / S13 split
The document's split is by menu item number. Items 1–2 (P2, P3) are EXISTING under `cor:A1L`. Items 3–4 (P4 and the log-uniform law) are "conclusion EXISTING, window NEW". **This is right.**
- T-11's label of `cor:A1L` (W:469) names P1, P2, P3 and the point mass. P3's window bound is displayed in `prop:tlg`(b) and is free of coordinates.
- For P4 and the log-uniform law, `cor:A1L` supplies the conclusion: it is stated for every prior with L1, L3 and the floor-order window on raw λ. No T-11 display gives the mass of [ℓ_n, κ′n^{r−1/2}] for either. The computations of Props. `prop:v3` and `prop:v4` carry over with raw constants.
- If "P3 and P4" in the head's note means the priors and not the item numbers: P3 must not be labelled "window NEW", and the document does not label it so.
- One qualification, which does not change the label: F3.

### The critical item (T26)
- **Λ3S(H)** is stated precisely, with the exact residual rate p_n e^{Hn+D_0d_n} ≤ C_R/d_n. See F2 for a class-free form.
- **(T)(H,t)** is stated exactly (F5 is a range nit).
- **(M) ⟹ (T)** is proved: Lemma 4(a), the two events coincide.
- These suffice for Theorem II. They hold for items 5, 6 and 7 as claimed: each has −log p_n/n → ∞ and window mass bounded below.

### Scope rules
No breach found.
- σ is fixed throughout §1–§8.
- No ALD-generated data is assumed anywhere.
- Only the headline rate is claimed. `prop:v5`(e), `rem:tight` and `rem:oracle` are marked as outside the round.
- Necessity is at τ = ½ only, and there is no window-necessity claim.
- Learned σ with a soft floor is OPEN and outside Theorem II.
- D4 is quoted as HQ worded it, without the dated note (checked against PLAN_FINAL l.33).

### EXISTING items against cf5d81e
N1–N4, Theorem I, `prop:v1`, `prop:v2`, `lem:grow`(b),(e), `prop:moment`(a),(c), `eq:evcomp` and `cor:A1L` are faithful. None is strengthened. The additions to Theorem I (uniformity over A/B, the list of constants) are disclosed and follow from `thm:A` and the proof of `cor:A1` (C6).

---

## Verdict
1. **Theorem II is correct as stated**: C1–C7 all check, including the floor trace through `lem:den` and `lem:jc` (C4), the split (C5) and the residual exponent (C7); every S item checks.
2. **No fatal or major finding.** Nine minor claims: F1 (D4 "natural" overstated on the sheet), F2 (class-free form of Λ3S(H)), F3 (P4 provenance sentence against `rem:kappaV`), F4 (onset lower bound unproved), F5–F9 (wording and list completeness).
3. **Labels are honest and the EXISTING items are faithful to cf5d81e.** The A-5/S13 split for items 3–4 is right. I recommend accepting the round with the minor fixes.
