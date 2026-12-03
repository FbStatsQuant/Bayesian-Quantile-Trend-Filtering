# T21 Round 2 — council review (Fable)

**Reviewed:** `rounds/R2/merged.tex` (781 lines; PDF 31 pp, sheet on page 1) at 436d109, with `rounds/R2/unification.md`, against `rounds/R1/rulings.md` §2 (X1–X18) and §4.4, `MERGE_NOTES.md`, `hq/T21_menu/PLAN_FINAL.md` D4, and the frozen T-11 text (the working copy of `WRITEUP.tex` has an empty `git diff` against cf5d81e; cited as W:line).
**Scope:** fixes only (T23). Line numbers are lines of `rounds/R2/merged.tex`.
**Method:** every new statement re-derived by hand. No interpreter was run. Nothing was committed. I did not open `council_astra.md` or `council_neon.md`.
**Changed-line table:** `git diff --no-index -U0` of R1 against R2 `merged.tex` gives exactly the ranges of unification §4, no more and no fewer.

**Result:** all 18 fixes RESOLVED. No fix-introduced claim is filed.

---

## 1. Fixes X1–X18

| Fix | Ruling | Lines | Basis |
|---|---|---|---|
| X1 | **RESOLVED** | 199 | Def. 3 takes t_n in [0, ∞) with t_n → 0. One convention; C_H/d_n, 2J/d_n, 2H_0/d_n, 4H̄²/(ε²n) are admissible unclipped. The unchanged l.206 (min{1, C_T/d_n}) stays true, since a clipped sequence is also admissible. |
| X2 | **RESOLVED** | 557, 564, 566, 666 | G_n = δ_{ℓ_n} for r < n ≤ κ², the density for n > max{r, κ²}. Λ0 and Λ3H now hold at every n > r. The draw and the `cor:A1L` use carry the same branch. |
| X3 | **RESOLVED** | 285 | The judge's sentence, verbatim. It agrees with n_0 of Step 6 (l.340). |
| X4 | **RESOLVED** | 89, 597, 606–610, 644 | Default α = 1; both kernels with prefactors and weights; Gamma and scalar cases; U > 0 a.s.; asymmetric-Laplace wording. Checked in §2. |
| X5 | **RESOLVED** | 88, 366, 374–396, 425, 572, 576–580, 584–592, 594, 689 | Option (a). The two-sided bound and the onset bound are correct (§2). l.425 uses ψ(½), not 0.193, and says what the bound does not show. l.594 is one-sided at x ≠ ½. l.689 now rests on two-sided exponents for items 5 and 6. |
| X6 | **RESOLVED** | 647, 652 | "FALSE under A/B at τ = ½"; "2c < ℓ_n". |
| X7 | **RESOLVED** | 78, 763 | Both sentences as ruled. |
| X8 | **RESOLVED** | 448 | The judge's sentence, verbatim. |
| X9 | **RESOLVED** | 96, 622, 637–648 | D4 split into tuning-free and natural on the sheet and in `tab:verif`; rows 5–7 as ruled. |
| X10 | **RESOLVED** | 68, 104, 190, 193, 196, 360, 696 | (a) Lemma 2(f), on the sheet as the prior-only form. (b) "need" and "names exactly that" are gone; the slack d_n^{−r/2} is stated and correct: x ≥ 4κ′^{−1/r}d_n gives (2/√x)^r ≤ κ′^{1/2}d_n^{−r/2}. (c) D_0 depends on σ_0 through the unit-scale constants. |
| X11 | **RESOLVED** | 78, 104, 264, 488, 490–511, 698, 762 | Relabelled FALSE at a prescribed floor in all five ruled places, with both examples (§2). OPEN is kept only for the two items the ruling names. |
| X12 | **RESOLVED** | 96, 362–371, 398–410, 646, 652, 697 | b(κ) at a named floor; three cases with witnesses (§2); "covered only for H < b" and "no universal H" are gone; row 8 gives both thresholds. The every-H coverage is not claimed (Section 13, item 2), which the ruling allows. |
| X13 | **RESOLVED** | 96, 203, 360, 425, 761 | H is an exceedance level of the realised average; (T) does not bound the mean; mean comparison only under concentration; direction of the σ_0 effect as ruled. |
| X14 | **RESOLVED** | 264 | `lem:under`(ii) is quoted as its proof has it (W:1712–1714): a bound on E[1_{Ω_u}N_λ(K_n)] for λ ≥ ℓ_n with K(λ) > Ax, empty at the headline target. Sharpness below the floor is an open question. The constant-window bound cites the denominator step of `eq:evcomp` (W:2223–2228); I re-derived it (§2). |
| X15 | **RESOLVED** | 554, 666 | The judge's sentence in both places. It agrees with `rem:kappaV` (W:393–400): P4 under the hypotheses of `cor:A2L`, κV* > ¼, target 4ℓ_n. |
| X16 | **RESOLVED** | 681 | Exact mass and onsets as ruled. Arithmetic recomputed (§2). |
| X17 | **RESOLVED** | 530, 743–748, 752 | Rows E1–E5 with proposers; P2 default mass tagged NEW in the label of Prop. 12. |
| X18 | **RESOLVED** | 662, 667 | Hypotheses of `cor:A1L` complete (A/B, V* ≤ V̄, fixed a_σ, b_σ > 0; W:454). "That device is lost" is gone. The replacement is marked "Sketch: unchecked, not claimed; the option stays OPEN". |

---

## 2. Fix-introduced statements: checked in full

No numbered claim. Each row is **checked-correct**; the key step is given so the judge can repeat it.

| Statement | Lines | Check |
|---|---|---|
| Lemma 2(f) | 190, 193 | D_0 is finite, so the quotient eventually exceeds D_0 + 1, which is the hypothesis of (b); C_R = 1/e. p_n = 0 is covered by −log 0 = ∞. Under (c), −log p_n − Hn ≥ ηn and ηn/d_n = ηn^{1−1/(2r)} → ∞. |
| Lemma R2.1 and c_Γ | 374–396 | y^{a−1}e^{−y} increases on (0, a−1], and [a/2−1, a/2] ⊂ (0, a−1] for a ≥ 4 (it needs only a > 2). Density at the left end, times length one. Binet: Γ(a) ≤ √(2π)a^{a−1/2}e^{−a+1/(12a)}. The quotient is (2π)^{−1/2}e^{1−1/(12a)}·a^{−1/2}·2e^{−aψ(½)}·(1−2/a)^{a−1}. With log(1−u) ≥ −u/(1−u): (a−1)log(1−2/a) ≥ −2(a−1)/(a−2) ≥ −3 for a ≥ 4. So c_Γ = (2/√(2π))e^{1−1/48−3} = √(2/π)e^{−2−1/48} ≈ 0.106. Upper bound: Chernoff at t = 1. The consequence for p_n uses continuity of the law. |
| b(κ) = c_aψ(½) for shape c_an | 366 | From R2.1: −log p_n/n lies in [c_aψ(½), c_aψ(½) + O(log n/n)] once c_an ≥ 4. |
| Prop. 16(b), second sentence | 572, 584 | a_n ≥ 4 at every n > r: r ≥ 2, n ≥ 3, a_3 = 3 log(3e) ≈ 6.3, and a_n increases. log a_n = O(log n). |
| Prop. 16(f) and c_1 | 576–580, 586–590 | Finite by (b). At n = n_S^min, (L3S) holds, so −log p_n ≥ Hn − log C_R (D_0 ≥ 0, d_n ≥ 1). With R2.1: Hn ≤ ψ(½)n log(en) + ½log a_n + log(C_R/c_Γ). For n ≥ 3: a_n ≤ n², log n ≤ n/e, and log v ≤ (n/3)log⁺v. Divide by n. The bound does not depend on D_0, so it holds for every (κ′, B_1). |
| Prop. R2.2(a) | 401, 406 | Lemma 2(c) and the contrapositive of 2(d); both hold for every finite D_0 ≥ 0. |
| Prop. R2.2(b) | 402, 408 | Window {ℓ_n} has mass 1 − p_n ≥ ½ ≥ e^{−d_n}. Both sequences give b(κ) = b. Case 1: (log 2 + √n)/d_n ≥ n^{1/2−1/(2r)} → ∞ for r ≥ 2; apply 2(f). Case 2: the residual is ½e^{D_0d_n} ≥ ½ while C_R/d_n → 0. The factor ½ keeps Λ1 at b = 0. |
| Prop. R2.3(a) | 494, 507 | Theorem I at floor constant κ/2 with κ′ = κ, B_1 = 0. Both are allowed by `cor:A1`(a) (W:335: κ′ ≥ κ, B_1 ≥ 0). The atom at ℓ_n/2 is not below the floor (κ/2)n^{r−1/2}; the window has mass 1. p_n = ½ at the prescribed floor. |
| Prop. R2.3(b) | 498, 509 | Mass below ℓ_n/2 is at most e^{−n²}: Λ3S^∞ at floor κ/2. Window [ℓ_n/2, ℓ_n] has mass ≥ 1 − e^{−n²} ≥ ½ = e^{−log 2} ≥ e^{−(log 2)d_n}. Theorem II(ii) gives C = C_I + C_− free of H and onset n_0(H) free of t. p_n → ½ and G_n((0, c)) > 0. |
| Early log-uniform branch and draw | 557, 564, 566, 666 | n > κ² gives ℓ_n < n^r and a positive normaliser. δ_{ℓ_n} is a data-free law with no mass below ℓ_n. An index r < n ≤ κ² exists only if κ² ≥ r + 1. Conditional ∝ λ^{m−1}e^{−Uλ} on [ℓ_n, n^r]; under a point-mass prior the draw is the point. |
| Ramp-Pareto kernels and weights, α = 1 | 597, 606–610 | g_nλ^me^{−Uλ} is ϱ^{−a_n}λ^{m+a_n−1}e^{−Uλ} below the knee and ϱ^{α}λ^{m−α−1}e^{−Uλ} above, with the common factor a_nα/(a_n+α) dropped. Branch weights I_±/(I_−+I_+). Upper kernel is a Gamma kernel iff m > α; at α = 1 that is n ≥ r + 2, and at n = r + 1 the scalar draw applies. At U = 0, ∫_ϱ^∞λ^{m−α−1}dλ < ∞ iff m < α. log(λ/ϱ_n) has density ∝ min{e^{a_nw}, e^{−αw}}. |
| Remark 6, constant-window bound | 264 | W:2223–2228 at λ_a = c, λ_b = 2c, θ̃ = y, with ‖Dy‖_1 ≤ 2^r‖y‖_1 and Q_* = ‖y‖_1/2: window evidence ≥ g·exp{(1 − 2^{r+2}c)Q_* − [C(c,r) − log 2]n}. The constant depends only on (c, r). |
| X16 arithmetic | 681, 683 | k = 2, κ = 10⁻⁴, q = 4. n = 30: ℓ = 0.493, mass 0.498, e^{−d} = 0.172. n = 150: ℓ = 27.56, mass 82.67/1110.2 = 0.0745, e^{−d} = 0.0998. n = 200: ℓ = 56.57, mass 169.7/1226.3 = 0.138, e^{−d} = 0.089. Mass increases and e^{−d_n} decreases, so the crossing is unique. n = 100: 30/1040 = 2.9%. |
| G-L comparison | 689 | Item 6: −log p_n = a_n log 2 + log((a_n+α)/α). Both leading constants (0.193, 0.693) are below 1. |
| H2 rulings as stated | 98, 656, 668, 674–675, 683, 760 | Q1, Q5, Q3 agree with rulings §4.4, including both conditions of Q5 in full. The unit statement holds: on data cy the floor κ on raw λ acts as cκ on y. |
| D4 quotation | 358, 521, 674 | Compared word for word with PLAN_FINAL l.33–35. The learned-σ clause and the κ clause are verbatim; the one omitted parenthesis is declared. W:226 does say "a user constant". |

One wording note, not a claim: l.386 cites `lem:grow`(b) for a single Gamma(a, 1) with a ≥ 4, while that lemma is stated for a sequence a_n → ∞. The Chernoff step in its proof (W:980) holds for every a > 0, and both uses here have a_n → ∞. "The Chernoff computation in the proof of `lem:grow`(b)" would be exact.

**Not-claimed material.** Section 13 (768–780) is headed "unreviewed, not claimed" and says so in its first paragraph. The X18 sketch (667) carries "unchecked, not claimed; the option stays OPEN". No claimed statement rests on either; the pointer at l.368 to Section 13, item 2 supports nothing. I did not review their mathematics.

---

## 3. Outside scope (not a claim)

- l.76, l.287, l.717–718, l.759 still say C4 and C5 are unchecked and call every label "pre-review", against rulings §3 (sweep O1; no X-item covers it).
- l.681, "which is smaller" (R1 wording, kept): at β = 1, n = 30 the exact mass 0.50 exceeds the β-free bound 0.1875, so the phrase can only mean "smaller than its limit".

---

## 4. Verdict

1. X1–X18: 18 of 18 RESOLVED; the changed ranges match unification §4 exactly.
2. Fix-introduced statements (Lemma 2(f), Lemma R2.1 with c_Γ, Prop. 16(b),(f), Prop. R2.2, Prop. R2.3, the early log-uniform branch, the ramp-Pareto kernels, the H2 rulings, the D4 quotation): all checked-correct by hand; no claim filed.
3. Nothing blocks sign-off of round 2 from this review; the deferred list and the X18 sketch are correctly labelled as not claimed.
