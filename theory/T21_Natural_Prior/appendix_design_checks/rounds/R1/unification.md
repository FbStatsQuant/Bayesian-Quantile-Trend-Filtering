# T21-APPX-1 R1: unification record (merge by the Fable proposer; T23)

**PRE-REVIEW.** Inputs: `proposal_fable.tex`, `proposal_astra.tex`, `divergence_sol.md` (COMPATIBLE: same verdict in all 66 cells), `MERGE_TASK.md` (112d111), and the head's three addenda. Output: `merged.tex` (19 pp.), `merged.pdf`. No interpreter was used. Nothing is marked as checked. Tags in the document: **[FA]** both proposals; **[F]** single-proposer (Fable); **[A]** single-proposer (Astra); **[mg]** a number first evaluated by hand in the merge.

**Addenda applied.** The document is paper-facing: it says Theorem 1 (support condition) and Theorem 2 (lower-tail condition), with one parenthetical mapping to the internal names in §1 (T27). "Hard floor" and "soft floor" do not appear. k = 2 is the default working order (O16); it is not attributed to anyone else. k = 0 is labelled "outside the theorems' scope (informational only)".

## 1. Sol's four conflicts

| # | Conflict | Resolution | Where |
|---|---|---|---|
| 1 | **σ₀.** Fable: "0.15 for the fixed-scale arms of Engineering" (DC1). Astra: 0.133030 / 0.132993 for the SF pilots, 0.15 for E-21. | Every constant is a **function of σ₀**; no table fixes a value. Table 2 lists each source: σ = 1 (`theory.tex:23`); 0.15 (T-11 `WRITEUP.tex:388, :1103, :1140`; `dc1.R:14`); σ_or(1000) = 0.133030 and σ_or(4000) = 0.132993 (`SF_SPEC.md:62–80`, one value per size); learned σ (paper fits, P2 pilots), where only (M) applies. Fable's label was too broad; Astra omitted DC1. Worked constants are given at each value for the Gaussian median cells. | §1.1, Table 2 |
| 2 | **Margin table.** Fable: exact Gaussian and Beta values, daggers, outward replacements. Astra: printed labels kept; elementary bounds. | **Analytic as printed:** the caption's four upper suprema and Beta f̲ = 0.500 at τ = .05 [FA]; Beta f̲ = 1.000 at τ = .25, .50 [F]. **Every other printed entry: numerical estimate.** Table 3 gives, per cell, Astra's elementary lower bound, Fable's outward-rounded certified entry, and the printed entry with its mark. A and B hold by Lemma D1 (Astra) alone, so the verdict has two independent proofs. | §3, Table 3, Remark D6, W2–W3 |
| 3 | **Primary constants.** | **(T), (M): the simple closed forms both proposals derived.** Normal families: m₂ envelope, H = 1 + √m₂/σ₀, t_n = 2(√m₂/σ₀)^p n^(−1/(2r)); (M) = (2 + m₂^(p/2), 2m₂^(p/2)). Beta: H = c_τ/σ₀, t_n = 0; (M) = (c_τ, 0). **Alternatives kept, because they change conclusions:** exact moments K_G, K_X [A]; sharp level, Chebyshev pair and Beta sure level [F]. **Variation: the sharp radius [F] is primary**; Astra's derivative-supremum bounds are an independent fallback (they are larger by two or more orders, and V̄ enters the constants squared). | §4, §5.1, §6 |
| 4 | **Supplemental orders.** Fable k = 1, 3; Astra k = 0, 1. | One short section and one table. k = 1 and 3: in scope. **k = 0: outside the theorems' scope (informational only).** | §7, Table 7 |

## 2. What changed against either proposal

**Against Fable's proposal**
- Specification row "fixed-scale arms of Engineering: σ₀ = 0.15" → split by source (Table 2); SF values added.
- Primary (T) for Beta: was (1 − a_τ)U_τ/σ₀ with the sure level beside it → now c_τ/σ₀ (U = 1); the sure level τ(1 − τ)^(1/11)/σ₀ is the alternative. Primary (M) for Beta: was (τ(1 − τ)^(1/11), 0) → now (c_τ, 0).
- Mixed-normal f̄ at the median: shown as 0.5642 → now 0.565, the printed entry (same supremum 1/√π, rounded up to three places).
- Table 4 of (T): the columns U_τ and (1 − a_τ)U_τ are dropped; U_τ stays in Lemma D10.
- Lemma on supports: "suprema that are not attained" → "suprema of the essential ranges" (Sol, C9).
- Moved to "Further remarks": the per-u list, C₁ = 10σ₀, the reading of CD's note, the two lower bounds on the mixed-normal addend. The summary paragraph now uses primary constants; the sharp level is an optional bracketed sentence.
- Names: Theorem I/II, Λ3S → Theorem 1/2, support and lower-tail condition.

**Against Astra's proposal**
- Primary (T)/(M) for the normal families: exact K_G, K_X → the m₂ envelope (Astra's own "closed upper bound"); K is Alternative 1.
- A/B: the elementary bounds are now the "el." column and Lemma D1; the certified entries are Fable's.
- Variation: (S_f,r + B_r) → fallback. Primary VS 7302.2 (Astra 7331.3; the bump term 7267.28 is identical in both), Beta addend ≤ 45.20 (Astra 7374.7 at the median), mixed addend ≤ 1.52 at the median (Astra m₃ = 230.6).
- Design interval: [0, 1] → (0, 1] with u = 0 as a limit (same constants).
- k = 0: now labelled outside the theorems' scope.

**Numbers first evaluated in the merge [mg]**
- 27 elementary lower constants (Table 3, "el."), from Astra's formulas.
- Astra's VS bounds 7331.3 (r = 3) and 166.4 (r = 2); the common bump terms 7267.28 and 150.34.
- Astra's Beta supremum 323.7, 7374.7, 2.6×10⁵ (τ = .05, .50, .99) and mixed-normal m₃ = 230.6 at the median.
- Table 2: σ_or recomputed (0.133030, 0.132993); unit margins, V̄/σ₀, H, 2J and h_τ/σ₀ at σ₀ = 1, 0.15 and the two SF values; H = 3.783 at σ₀ = 0.15 from K_G = 0.3608.

No verdict changed. No label was strengthened.

## 3. Recompute list for the council (Sol's full list, plus one row)

| # | Tag | What to recompute |
|---|---|---|
| C1 | F | Exact Gaussian chords: convexity, monotonicity in 1/s, attainment, the 18 Φ values. |
| C2 | F | Beta chords: shape, signs of χ′ and χ̃′, t* ≈ 0.870, γ ≈ 0.31347, tangent certificate γ₀ = 0.313, the three q₁₁, the five limits at τ ≥ .75; the whole exact table. |
| C3 | F | Profile comparison I·I″ = (log f)″ and the maximum principle; curvature [−2, −1.84]; the nine g₋, g₊ products; chord 0.5404 at u = ½. |
| C4 | F | Every dagger and replacement (Table 3, W3): hand precision, grid provenance, direction of rounding. |
| C5 | FA | V* ≤ ∫|Q^(r)| for every n: the Peano-kernel proof (Fable) and the iterated-integral proof (Astra). |
| C6 | F | TV(ψ′), TV(ψ″), TV(ψ‴); extrema 1.380119, 0.374897; 161.7, 7302.2, 4.18×10⁵; lower bound 7232.4. |
| C7 | F | Beta curve: turning points, 0.419936, the eleven c_B, 3.42 (k = 1), the k = 3 formula and 804.3, the limit range 9.49–45.20. |
| C8 | F | Mixed-normal ξ‴ identity, five bounds, 1.52 / 15.4 / 217 / 1075, lower bounds 0.2245 and 0.1429, 0.37 (k = 1); status of the printed 0.17–1.22. |
| C9 | F | Beta support and sure bound; both m₂; the three mean check-loss identities; Gaussian median moments 0.3445, 0.3608, 0.3696; the reworded attainment sentence. |
| C10 | F | The 18 values of √m₂ and of m₂^(7/12); the Beta columns; the factor 19 at τ = .05. |
| C11 | F | Sharp-level proposition (a)–(c); variance constants; exclusion below h_τ; the finite-exponent cutoff; the σ₀ = 0.15 example (J = 4.075, (2J)⁶ ≈ 2.9×10⁵, H = 1.997, t_n = 6.25/n, cutoff 0.887). |
| C12 | F | W1: chord bound for 0 < b < 1 bounded away from zero; b → 0; distinction from a density bound. |
| C13 | F | C₁ = 10σ₀; invariance of f̲L and f̄/f̲; the worked conversion; cutoffs u < 0.83, u < 0.44; the exact integral 0.4; the wording on s(u) (W4). |
| C14 | A | Elementary A/B package (Lemma D1), including min{1 − τ, τ/L} for Beta. |
| C15 | A | Variation package: iterated-integral proof; the k = 0 radius; the VS triple; the Beta derivative suprema; the recursion m₁, m₂, m₃ with h*, D, C, G, E. |
| C16 | A | Exact mixed-normal moment: the maximum over w with the solved weight ω(w); the bound ς^p A_p(|z| + 2η); the shifted Gaussian integral A_p. |
| C17 | A | W1, the example b = ½: the bound 1/(1 − τ). |
| C18 | A | σ_or(n) and its two values; scope of the SF comparison; unit penalty convention; the Lemma 2(f) test at H = b(κ); the prior qualifications of cor:A1L. |
| C19 | mg | All numbers listed under "first evaluated in the merge" above. |

**Blindness note (carried).** The Fable proposer saw commit subject f05f486, which named Astra's l.57 point. W1 is therefore not fully blind; the two arguments differ (a fixed counterexample; a general chord bound). All other content was blind.

**Open after the merge.** A sharp certified mixed-normal addend to V*; the admissible side of the printed mixed-normal margins; the boundary level H = h_τ/σ₀; K_G and K_X away from the Gaussian median. Each needs compute (enclosure or quadrature) and would go through Engineering.
