# R2 proposal, Adviser 1 (Fable): change summary

**PRE-REVIEW.** Base: `rounds/R2/base/WRITEUP_671e0c6.tex`. Proposal: `rounds/R2/proposal_fable.tex` (135 pp; pdflatex ×3; 0 errors, 0 warnings; ends at `\end{document}`). Written blind: no Astra R2 file opened. No interpreter was invoked. Full record: Appendix D of the proposal.

## Fixes 1–11, Ne3, H2, H3

| Fix | Where | How |
|---|---|---|
| 1 | new paragraph "The onset of the headline at the plan's κ" in `sec:vss`; Summary (2 places); label of `prop:P12`; (D2); P4 onset item; `tab:pairing` rows 1–3 | n₀ grows as κ falls. At κ = 1e-4, σ₀ = 0.15 the localization step needs n ≳ 2.5×10⁹ (10¹⁶ for `cor:A1L`). The constants are proof artefacts, sufficient, not optimised. The paper's Theorem 1 has the same step: n ≳ 2.4×10⁴ at c = 1. "Nothing is relaxed" removed. Trade-off in κ stated. |
| 2 | `tab:pairing`, the paragraphs above and below it, Summary | Column is now "Asymptotic benchmark (slope of the proved bound)". No lower bound for P2 or with σ sampled; "no steeper" dropped; −1/4 and "S is informative" PROVISIONAL; Gaussian pilot kept apart from F.3; separability sentences attributed to the plan. |
| 3 | `tab:pairing` rows 6, 8; Summary; paragraph after `cor:A2`; `tab:vss`; new item "Row (a) for VS" | VS is in W^{3,2}: −6/7 for VS and S. "Only the floor-order fallback" restricted to row (b). **B_S(VS) ≈ 1.95×10⁴ confirmed by hand, arithmetic shown** (Hermite integral; cross-check ‖f‴‖₁ ≈ 7.3×10³). |
| 4 | label of `cor:A2P4`; P4 onset item; its proof; `sec:sigma`; claim table | Raw-rate threshold is 2σ₀^{−1/r}·b_*(k, σ₀f̲); conversion stated once. |
| 5 | label of `cor:A2` | "Always when V* ≥ (4A)^{−r}/κ, only when V* ≥ {4A(1+C_bv)}^{−r}/κ". |
| 6 | `sec:changes` | Headline priors are P1 and P2; P4 is not implemented. |
| 7 | Summary; "The contrast"; `sec:sigma`; `sec:necessity` (with the judge's example); label of `cor:A1L` | Tail C/(ne_o²) "is proved under (M)"; sharpness is for the floor-order tail only. |
| 8 | 11 places (the judge's 7 and 4 more) | "At a fixed σ₀ above an indicative threshold: about 0.32 (Gaussian) and 0.46 (mixed normal) at the median". HQ ruling 3's conclusion unchanged. |
| 9 | `sec:gaps`; `tab:g1` rows Gn, Gg | Four cases: σ sampled (nothing proved); σ fixed large ((em) holds, `thm:V2p` covers Gn, B0, and Gg on working-order rows; not at 0.15); A/B alone; exact ALD (G via `prop:fg` only). |
| 10 | **new `lem:grow`(c)** with full proof; `tab:g1` row Gg; confirm-row 5; claim table | See below. |
| 11 | Summary; Q2 table and text; unnumbered remark after `thm:V1` | "The proved rate does not improve…; saturation is not established". Remark: n^{−p} for every p < 1 at polynomial truths, as a pointer to the judge's steps. |
| Ne3 | proof of `thm:AL`, size restriction | Corrected clause. |
| H2 | prior-check table, row 5 | Head's wording. |
| H3 | (Qb), Summary, `tab:g2`, `tab:pairing`, App. C | "Conditional on 3038003" removed; sign-offs final; P4 gated. |
| Status | `tab:pairing` and the paragraph below; `sec:stored` | Pilot, DET (c = 1 over-smooths; oracle arm running), F.3 (σ̃ = σ*), λ-vs-n: quoted from §E, each directional. `prop:cap` scope note. No n^{2.5} correction. |

## The new statement: `lem:grow`(c), PROVED (pre-review), new after R2

Under exact ALD (scale known or IG), unfloored Gamma(a_n, b_n) with mean c·n^{r−1/2} and a_n/n^{1/(2r)} → ∞: at every truth with V* ≤ V̄, polynomials included, E Π(Δ² ≤ c₀n^{−1+1/(2r)} | y) ≤ C·n^{−1/(2r)}. Proof: denominator by (a) and `lem:evid`; expected numerator = ∫G(dλ)ν_λ(ball); λ > 2ρ_n by the tail (b); λ ≤ 2ρ_n by `lem:contrast` at the truth; c₀ chosen after C_E. Under A and B nothing changes.

## Labels and statements changed

- **Labels (wording, not kind):** `cor:A2P4` (Fix 4), `cor:A2` (Fix 5), `lem:grow` (covers part (c)). No PROVED/CONDITIONAL/FALSE/OPEN label changes kind.
- **Statements:** only `lem:grow` (part (c) added). No displayed theorem, proposition or corollary changes. Theorem numbers are unchanged.

## Points for the head

1. **Part letters.** The task says "new part (c)", but `lem:grow` already had (a)–(d). I put the new part at (c) as asked and moved the old (c), (d) to (d), (e), with every in-text reference updated. External files citing old (c)/(d) (e.g. `rounds/R1/unification.md`) now point one letter early. Say if you prefer it as (e).
2. **Numbers that are mine alone:** the onset for the oracle-c arm (≈ 2×10⁹ VS, 2×10⁷ S) and 2×10⁴ for `lem:den`'s first threshold at the floor-order ε. I did not redo the judge's second refined `lem:den` threshold.
3. **Fix 7's example** is included in `sec:necessity`; I rechecked the probabilities and ne_o², not the application of `thm:AL` beyond the judge's statement.
4. `THEOREM_SHEET_v2` is untouched.
