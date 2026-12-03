# T21-APPX-1 R1: unification record (merge by the Fable proposer; T23)

**PRE-REVIEW.** Inputs: `proposal_fable.tex`, `proposal_astra.tex`, `divergence_sol.md` (COMPATIBLE: same verdict in all 66 cells), `MERGE_TASK.md` (112d111), and the head's three addenda. Output: `merged.tex` (19 pp.), `merged.pdf`. No interpreter was used. Nothing is marked as checked. Tags in the document: **[FA]** both proposals; **[F]** single-proposer (Fable); **[A]** single-proposer (Astra); **[mg]** a number first evaluated by hand in the merge.

**Addenda applied.** The document is paper-facing: it says Theorem 1 (support condition) and Theorem 2 (lower-tail condition), with one parenthetical mapping to the internal names in §1 (naming decision: `hq/T21_menu/FELIPE_IDEAS_2026-12-03.md:70–75`). The two retired internal names do not appear in `merged.tex`. k = 2 is the default working order (O16); it is not attributed to anyone else. k = 0 is labelled "outside the theorems' scope (informational only)".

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
- Names: Theorem I/II, Λ3S → Theorem 1/2, support and lower-tail condition (Λ3S(H): the lower-tail condition at level H; Λ3S^∞: the lower-tail condition in its strong form).

**Against Astra's proposal**
- Primary (T)/(M) for the normal families: exact K_G, K_X → the m₂ envelope (Astra's own "closed upper bound"); K is Alternative 1.
- A/B: the elementary bounds are now the "el." column and Lemma D1; the certified entries are Fable's.
- Variation: (S_f,r + B_r) → fallback. Primary VS 7302.2 (Astra 7331.3; the bump term 7267.28 is identical in both), Beta addend ≤ 45.20 (Astra 7374.7 at the median), mixed addend ≤ 1.52 at the median (Astra m₃ = 230.6).
- Design interval: [0, 1] → (0, 1] with u = 0 as a limit (same constants).
- k = 0: now labelled outside the theorems' scope (informational only).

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
| C15 | A | Variation package: iterated-integral proof; the k = 0 radius, which is outside the theorems' scope (informational only); the VS triple; the Beta derivative suprema; the recursion m₁, m₂, m₃ with h*, D, C, G, E. |
| C16 | A | Exact mixed-normal moment: the maximum over w with the solved weight ω(w); the bound ς^p A_p(|z| + 2η); the shifted Gaussian integral A_p. |
| C17 | A | W1, the example b = ½: the bound 1/(1 − τ). |
| C18 | A | σ_or(n) and its two values; scope of the SF comparison; unit penalty convention; the Lemma 2(f) test at H = b(κ); the prior qualifications of cor:A1L. |
| C19 | mg | All numbers listed under "first evaluated in the merge" above. |

**Blindness note (carried).** The Fable proposer saw commit subject f05f486, which named Astra's l.57 point. W1 is therefore not fully blind; the two arguments differ (a fixed counterexample; a general chord bound). All other content was blind.

**Open after the merge.** A sharp certified mixed-normal addend to V*, and an explicit mixed-normal addend at k = 3; the admissible side of the printed mixed-normal margins; the boundary level H = h_τ/σ₀; K_G and K_X away from the Gaussian median. Each needs compute (enclosure or quadrature) and would go through Engineering.

## 4. Pre-council corrections (sweep.md at 5c2000a; PLAN_FINAL D8)

Only the sweep's findings were fixed, with HQ's two rulings on names (lower-tail condition = the whole Λ3S family; Theorem 1 / Theorem 2 kept). No claim was added, no label upgraded, no verdict changed. No certified number changed. Line numbers are those of `merged.tex` (m:) and of this file (u:) after the pass; every edit was made in place, so they are the sweep's line numbers.

**Must fix**

| ID | Fix | Lines |
|---|---|---|
| M1 | Each k = 0 occurrence now carries "outside the theorems' scope (informational only)": the design table, the opening of §7, C13 (the integral at r = 1) and C15 (the k = 0 radius and its r = 1 pieces); and here the Astra change list and row C15. | m:103, m:436, m:509, m:511; u:32, u:60 |
| M2 | The summary paragraph now ends with: the checks verify data conditions only; prior conditions are not verified; the fitted prior (untruncated Gamma, σ learned) does not meet the support condition, so the paper's configuration is covered by neither theorem; and the hypotheses say nothing about the onset. | m:457 |
| M3 | The names are cited to `FELIPE_IDEAS_2026-12-03.md:70–75` (the lower-tail line is :74). "OWNER_RULES T27" is removed from the naming citations. | m:86, m:473; u:5 |
| M4 | Lemma D3's label: "21 of the 22 printed Beta entries"; the exception is f̄ at τ = 0.96 (exact 1.1951, printed 1.19, daggered). Remark D6 refers to that exception. | m:191, m:240 |
| M5 | Summary paragraph: "numerically at most 1.22" → "a numerical estimate of it is 0.17 to 1.22 and the certified bound is cruder (1.52 at the median, 1075 over the eleven levels)". | m:457 |

**Should fix**

| ID | Fix | Lines |
|---|---|---|
| 1.1 | Summary paragraph: "a radius V̄ for the truth becomes V̄/σ₀". | m:457 |
| 1.2 | Summary paragraph: the V* bound is stated "for every order k ≥ 1 and every n > k + 1"; the tail and moment formulas "with k ≥ 1". | m:457 |
| 1.3 | Summary paragraph: the onset clause (with M2). | m:457 |
| 1.4 | One dagger rule in the Table 3 caption and in Remark D6: the printed entry is on the non-admissible side of the hand value of the exact extremum. Applied uniformly: three Gaussian cells are now daggered (f̲ 0.079 at τ = .98; f̄ 0.890 at .90; f̄ 0.710 at .93), on the same rule as Beta f̲ 0.396. Remark D6 and W3 say that in these four cells the gap is 0.0001, within the hand precision. W3's lists are regrouped to match (19 daggered cells, 16 before the pass; 4 conservative Beta cells). The certified entries are unchanged. | m:215, m:226, m:227, m:230, m:240, m:467 |
| 1.5 | The Chebyshev pair is t_n = v/(ε²n) (and C_H = v/ε²), with v = (1 − a_τ)²m₂ for the two normal families and v = ¼τ²(1 − τ)^(2/11) for Beta. The optional sentence of the summary is restricted to Gaussian and mixed-normal noise. | m:66, m:346, m:411, m:457 |
| 1.6 | HQ ruling: Λ3S(H) is "the lower-tail condition at level H", Λ3S^∞ is "the lower-tail condition in its strong form". The Names paragraph defines both forms; "default form" is replaced by "strong form" everywhere. | m:86, m:399, m:400, m:483; u:25 |
| 1.7 | W8 now names the collision: in the paper as it stands Theorem 2 is `thm:joint` (`theory.tex:96`); the numbering is decided when WD integrates. "Theorem 1 / Theorem 2" are kept (HQ ruling). | m:472 |
| 1.8 | "Open after the merge" now lists the explicit mixed-normal addend at k = 3. | u:68 |
| 2.2 | The limit of V* is cited to `appendix_assumptions.tex:59`; `theory.tex:21` is cited for boundedness. | m:267 |
| 2.3 | Table 2, last row: the paper's priors and the pilots' priors are separated. Pilots: arm G, Gamma(1, 10⁻³) on both signals; arm P2, Gamma(1, n⁻³) truncated to λ ≥ ℓ_n (`PILOT_V2_SPEC.md:49–54`, `PROTOTYPE1_SPEC.md:22`). | m:124 |

**Nits (wording or citation only)**

| ID | Fix | Lines |
|---|---|---|
| 1.9 | Optional sentence: "no level below the average mean check loss in units of σ₀". | m:457 |
| 1.10 | Summary sheet: g₋(m_τ L), g₊(m_τ L), with m_τ = √2\|z_τ\| + 1. | m:61 |
| 2.4 | n = 4 for the k = 0 kernel test is cited to `P3/TEST14_RESULT.md:13`. | m:103 |
| 2.5, 2.6 | Generator copies: E-21 lines 161–181; joint `:156–181`. | m:108 |
| 2.7 | `PROTOTYPE1_SPEC.md:25,34,35` (n at :35). | m:103 |
| 2.8 | The shared response is cited to `Extreme_Individual/common_extreme.R:22`. | m:102 |
| wording | "verified" / "confirmed" → "derived in both proposals (pre-review)" or "derived by two independent arguments (pre-review)". | m:331, m:466, m:471 |
| wording | "the printed 7282.8" and "the printed minimum 0.17" are labelled numerical estimates. | m:269, m:484 |
| wording | This file no longer quotes the two retired names. | u:5 |

**Not changed.** Lemma D8 is still stated for r ≥ 1 (the sweep did not flag it; the k = 0 uses of it carry the label). The PDF has 20 pages after the pass (19 before).
