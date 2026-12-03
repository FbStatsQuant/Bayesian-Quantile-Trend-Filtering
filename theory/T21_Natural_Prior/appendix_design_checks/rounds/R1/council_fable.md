# T21-APPX-1 R1: council review (Fable)

**Scope.** Exhaustive round-1 review of `merged.tex` (519 lines, at 3686195) and `unification.md`. Every number below was recomputed by hand; no interpreter was used. I did not open `council_astra.md` or `council_neon.md`. Line numbers `m:N` are `merged.tex`; `u:N` are `unification.md`.

**Result in one line.** No fatal or major finding. All 66-cell verdicts (A/B, V* ≤ V̄, (T), (M)) stand, and every certified table entry is on the admissible side. Twelve minor claims follow: wording, rounding direction, three hand-value slips, one short proof gap, and one logical slip in the summary paragraph.

---

## 1. Claims

### F1. The four "gap 0.0001" daggers are real; the text should stop calling them undecided
- **Location:** Remark D6 (m:240); W3 (m:467); u:91.
- **Claim:** The text says these four daggers "depend on the recomputation" and that the change "may be dropped after recomputation". Recomputed to seven digits, all four printed entries are on the non-admissible side. The replacements must be kept.
- **Evidence:** Hermite expansion of Φ about z_τ (where Φ(z_τ) = τ exactly), cross-checked against a second expansion about a tabulated point.

| Cell | Exact extremum | Printed | Gap |
|---|---|---|---|
| Gaussian f̲, τ = 0.98 | 10{Φ(2.2537489) − 0.98} = 0.078940 | 0.079 | 0.00006 |
| Gaussian f̄, τ = 0.90 | 10{0.90 − Φ(0.8815516)} = 0.890097 | 0.890 | 0.00010 |
| Gaussian f̄, τ = 0.93 | 10{0.93 − Φ(1.0757910)} = 0.710104 | 0.710 | 0.00010 |
| Beta f̲, τ = 0.93 | ≤ 0.7{1 − exp(−2.65926·k(0.87)/0.87)} = 0.395859 | 0.396 | 0.00014 |

  The Beta bound is rigorous without knowing t*: the value shown is the chord c_b(L) at b = κ/0.87, and k(0.87)/0.87 = 0.2727162/0.87 = 0.3134669 ≥ γ.
- **Severity:** minor.
- **Fix:** In Remark D6 and W3 replace "those four daggers depend on the recomputation" / "may be dropped after recomputation" with "confirmed by the council recomputation".

### F2. The four "conservative" Beta f̲ cells can keep the printed values
- **Location:** Lemma D3(b) (m:177, m:185); Table 3 (m:224, m:226, m:228, m:229); W3 (m:467).
- **Claim:** The certified entries 0.880, 0.513, 0.253, 0.199 are one unit below the printed 0.881, 0.514, 0.254, 0.200 only because γ₀ = 0.313 is loose. The printed values are admissible and can be certified by hand.
- **Evidence:** Exact values with γ = 0.313467: 0.881122, 0.514115, 0.254168, 0.200058 (τ = 0.75, 0.90, 0.96, 0.97). A certified γ₀ = 0.31342 follows from two tangents of the convex k:
  - the tangent at 0.87 (already in the proof) gives k(t)/t ≥ 0.313527 − 0.000053/t ≥ 0.31342 for t ≥ 0.5;
  - the tangent at 0, k(t) ≥ 0.10536 + t/9, gives k(t)/t ≥ 0.3218 for t ≤ 0.5.

  With γ₀ = 0.31342 the four bounds are 0.881017, 0.514063, 0.254146, 0.200041, each at or above the printed entry.
- **Severity:** minor (the current entries are valid, only needlessly conservative; the τ = 0.97 cell has margin 6×10⁻⁵, so it needs γ₀ ≥ 0.31331).
- **Fix:** Optional. Either adopt γ₀ = 0.31342 with the second tangent and drop W3's second list, or keep the text and say "admissible on recomputation; not certified with γ₀ = 0.313".

### F3. Three hand-value slips, and two certified cells with a margin below the stated hand precision
- **Location:** "exact values" paragraph (m:235); C1 example (m:497).
- **Claim:**
  - Φ(1.24485) is 0.89341 (0.8934072), not 0.89340. Hence Gaussian f̄* at a_τ = 0.05 is 0.5659, not 0.5660.
  - Gaussian f̄* at a_τ = 0.25 is 1.4185 (1.418541), not 1.4186. The document's own Φ(0.27449) = 0.60815 gives 1.4185.
  - Beta f̄* at τ = 0.75 is 5.6515 (5.651499), not 5.6516.
  - Two certified entries sit closer to the extremum than a five-place Φ table can resolve (±5×10⁻⁵ after the factor 10): Gaussian f̄ = 0.484 at τ = 0.96 (exact 0.483980, margin 2×10⁻⁵) and mixed-normal f̲ = 0.119 at τ = 0.05/0.95 (bound 0.119012, margin 1.2×10⁻⁵).
- **Evidence:** Seven-digit recomputation; see the C1 and C3 rows. Both tight cells are on the admissible side.
- **Severity:** minor. No dagger, certified entry or verdict changes.
- **Fix:** Correct the three values. Add one sentence that the cells 0.484 and 0.119 were confirmed to seven digits (values above), or loosen them to 0.485 and 0.118.

### F4. Four numbers are not rounded in the stated direction
- **Location:** m:269; Table 7 (m:445); Table 2 (m:122) and m:72, m:128; m:140 ("Certified constants are rounded outward").
- **Claim and evidence:**
  - Lower bound "7232.4": the derivation gives 7267.2793 − 34.9025 = 7232.3768. As a lower bound it should read 7232.3.
  - "804.3 at the median" (k = 3 Beta addend): the formula gives 1000κ⁻³{B(κ) − B(κ/11)} = 804.345. As a bound it should read 804.4.
  - Table 2, SF n = 1000: h_τ/σ₀ = 0.1329808/0.1330306 = 0.99963, printed 0.9997. It is an exclusion cutoff, so it should be rounded down (0.9996); to nearest it is also 0.9996.
  - σ_or(1000) = 0.3989423 × 0.333458375 = 0.1330306, which is 0.133031 to six places. The printed 0.133030 is SF_SPEC's truncated figure, yet m:128 says it was "recomputed by hand here". σ_or(4000) = 0.1329932 is correct as printed.
- **Severity:** minor.
- **Fix:** Use 7232.3, 804.4 and 0.9996. For σ_or(1000) write "0.133030 as printed in SF_SPEC (0.1330306)". Table 2 caption: "the infimum of the possible levels" instead of "the smallest possible level", since the boundary point is OPEN (m:391).

### F5. Proposition D14: the levels between h_τ and μ̄ are not covered by the proof
- **Location:** Proposition D14 (a), (b) and label item (i) (m:382–391); used at m:400 and m:483.
- **Claim:** Part (a) gives (T) only for levels above μ̄/σ₀ with μ̄ = sup_n μ_n. Part (b) excludes levels below liminf μ_n = h_τ. The label then says the admissible set is "the half-line above h_τ/σ₀". The interval (h_τ, μ̄] is covered by neither part, and it is not empty.
- **Evidence:** Gaussian noise: μ_n = φ(z_τ){¼ + (n+1)(2n+1)/(24n²)} decreases in n, so μ̄ is the value at the smallest n. At k = 2 (n = 4) it is 0.3672 φ(z_τ) against h_τ = 0.3333 φ(z_τ).
- **Severity:** minor. The statement is true; one line is missing.
- **Fix:** Add to (a): "For any Hσ₀ > lim μ_n, put ε_n = Hσ₀ − μ_n, which is eventually at least some ε′ > 0; then t_n = min{1, v/(ε_n²n)} for those n and t_n = 1 for the finitely many others is a null sequence." The same remark covers (M) with a larger C_H.

### F6. "Mixed normal in the interior" contradicts Lemma D5(d)
- **Location:** §9 item 1 (m:481).
- **Claim:** The remark says the mixed-normal extrema sit "in the interior" of the design. At τ = ½ Lemma D5(d) puts f̄* = 1/√π at u = 1 (the pure component), an end point. For the other levels and for f̲* the location is not derived anywhere.
- **Severity:** minor.
- **Fix:** Delete the clause, or write "mixed normal: f̄* at u = 1 at the median; elsewhere not located".

### F7. Summary paragraph: failing the support condition does not exclude Theorem 2
- **Location:** §8 summary paragraph (m:457), the sentence added by sweep fix M2.
- **Claim:** "…does not meet the support condition, so the paper's own configuration is covered by neither theorem." Theorem 2 does not assume the support condition, so the "so" does not follow for it. The conclusion is right, for two other reasons.
- **Evidence:** For λ_raw ~ Gamma(1, β) with β fixed, p_n = 1 − exp(−βκn^{r−1/2}/σ₀) → 1, so the lower-tail condition fails at every level H. Also σ is learned, and Theorem 2 is a fixed-scale result.
- **Severity:** minor (scope rule is met in substance; the stated reason is wrong for one of the two theorems).
- **Fix:** "…puts mass below the rate-level penalty that tends to one, so it meets neither the support condition nor the lower-tail condition, and σ is learned; the paper's own configuration is covered by neither theorem…".

### F8. "Larger by two or more orders" is false at the low levels
- **Location:** m:74; u:13.
- **Claim:** Astra's Beta addends exceed the primary ones by a factor 34 at τ = 0.05 (323.7 / 9.49) and 61 at τ = 0.25 (2246.5 / 36.91). The VS signal bounds differ by 0.4% (7331.3 / 7302.2).
- **Severity:** minor.
- **Fix:** "larger by a factor of 34 to 1.6×10⁴ for the quantile-curve addends".

### F9. b(κ) moves with σ₀ when the prior is specified on the raw penalty
- **Location:** §5.2 item 3 (m:400): "coverage is a condition on the scale, σ₀ > h_τ/b(κ)".
- **Claim:** b(κ) is defined from p_n = G_n((0, κn^{r−1/2})) with G_n the law of σ₀λ_raw. For a prior fixed in raw units, b(κ) is a function of σ₀ (it is the raw exponent at κ/σ₀). The displayed inequality treats b(κ) as free of σ₀. Item 2 flags this for the strong form; item 3 does not.
- **Severity:** minor.
- **Fix:** Add "with b(κ) computed for the law of σ₀λ_raw, so for a prior stated in raw units both sides depend on σ₀".

### F10. Symbols with two meanings in an appendix-ready text
- **Location and evidence:**
  - κ: the floor constant (m:86, m:314, m:400) and −log(1−τ) (m:171 onward, §4).
  - k: the working order, and the function k(t) = −log(1−Le^t) (m:171).
  - m₂: the second-moment envelope (Lemma D10) and Astra's second-derivative bound (m:297; Table 7, "Astra: m₂").
  - η: the standardized half-separation 0.282843 (m:138) and a generic margin in e^{−(H+η)n} (m:86).
  - H: the unit-free level of (T) and the original-units level of (M), in one sentence of the summary paragraph (m:457).
- **Severity:** minor.
- **Fix:** Rename the Beta quantities (for example ϰ_τ and ℓ(t)), write Astra's recursion as m′₁, m′₂, m′₃, and write H_M for (M) as Phase A does.

### F11. k = 0 scope wording, and one stale page count
- **Location:** Proposition D14(c) "for every k" (m:384); Lemma D8 "r = k+1 ≥ 1" (m:258); u:3 "(19 pp.)" against u:113 "20 pages".
- **Claim:** Corollaries D11 and D12 say "every k ≥ 1"; D14(c) does not. Lemma D8 admits r = 1 without the informational label (acknowledged at u:113).
- **Severity:** minor.
- **Fix:** D14(c): "for every k ≥ 1". Lemma D8: add "(r = 1, that is k = 0, is outside the theorems' scope; informational only)". Correct u:3.

### F12. W6 holds only near u = 1
- **Location:** W6 (m:470).
- **Claim:** "At τ > 0.9 that distance is below L." The distance is (1−τ)^{1/b}, which is below L only for b < κ/log 10: u > 0.985 at τ = 0.93, u > 0.960 at τ = 0.96, u > 0.900 at τ = 0.99. At u = 1 the statement is exact.
- **Severity:** minor.
- **Fix:** "At τ > 0.9 that distance is below L for the design points nearest u = 1".

---

## 2. Recompute table, C1–C19

| # | Result | What was recomputed (hand values) |
|---|---|---|
| C1 | recomputed-correct; **F1, F3** | Convexity, monotonicity in 1/s and attainment hold. Nine pairs (f̲*, f̄*) at a_τ = 0.5 … 0.01: (0.79260, 1.59577), (0.59074, 1.41854), (0.30770, 0.89010), (0.23110, 0.71010), (0.17471, 0.56593), (0.14453, 0.48398), (0.11274, 0.39331), (0.07894, 0.29089), (0.04237, 0.17030). Φ(1.84485) = 0.96747, Φ(0.87449) = 0.80907, Φ(0.27449) = 0.60815 confirmed; Φ(1.24485) = 0.89341. |
| C2 | recomputed-correct; **F2, F3** | Shape (a); χ′ = tk″ > 0; χ̃′ < 0, ψ convex. e^{0.87} = 2.386911; k(0.87) = 0.272716; k′(0.87) = 0.313527; tangent intercept −0.000052; t* = 0.86985; γ = 0.313467. q₁₁ = 0.004652, 0.025814, 0.061069; τ/q₁₁ = 10.7477, 9.6847, 8.1875. Limits at τ ≥ 0.75: 5.6515, 2.5924, 1.9166, 1.4424, 1.1951; 0.938 < 1 at 0.97. f̲*: 0.8811, 0.5141, 0.3959, 0.3045, 0.2542, 0.2001, 0.1413, 0.0764. With γ₀ = 0.313: 0.8801, 0.5136, 0.3955, 0.3042, 0.2539, 0.1999, 0.1412, 0.0763. "21 of 22" confirmed. |
| C3 | recomputed-correct; **F3** | I·I″ = (log f)″ and both maximum-principle steps hold. Curvature −2 + 0.16(1−w²). m_τL as printed. Nine products (f̲, f̄): (0.51497, 0.56419), (0.39156, 0.49631), (0.20751, 0.28661), (0.15670, 0.22246), (0.11901, 0.17304), (0.09874, 0.14573), (0.07729, 0.11620), (0.05437, 0.08377), (0.02940, 0.04707). Largest ratio to a printed entry 1.0697. Chord at u = ½: 0.54041. |
| C4 | recomputed-correct; **F1, F2** | All 19 daggers confirmed against the values in C1 and C2; no unmarked Gaussian or Beta cell is on the non-admissible side. Every certified entry is rounded outward and is admissible. W3's lists match Table 3. |
| C5 | recomputed-correct | Peano form with the B-spline M_r, partition of unity, range [1/n, 1]; the iterated-integral proof (intervals [ih+s, ih+s+h] ⊂ [1/n, 1], disjoint interiors); the limit as a Riemann sum. |
| C6 | recomputed-correct; **F4** | TV(ψ′) = 18.7927; TV(ψ″) = 227.1025; extrema 1.380119 and 0.374897; TV(ψ‴) = 3262.63. Bounds 161.671, 7302.182, 4.178×10⁵. Lower bound 7232.377. |
| C7 | recomputed-correct; **F4** | q″ and q‴ as stated; turning points 3 ∓ √3; 0.419936. c_B at τ = 0.05, 0.25, 0.50, 0.75, 0.95: 9.488, 36.904, 45.197, 22.261, 23.977; at 0.90 … 0.99: 22.557, 23.873, 23.491, 22.357, 20.109, 15.598. k = 1: 3.412 at the median is the largest. k = 3: B′ = s³(−s³+12s²−36s+24)e^{−s} > 0 on [κ/11, κ]; value 804.345. |
| C8 | recomputed-correct | ξ‴ identity re-derived from the general implicit formula; five bounds hold. c_M = 1.516, 15.303, 216.97, 1074.47. Lower bounds 0.22454 and 0.14293. k = 1: 0.3605. The summary labels 0.17–1.22 a numerical estimate. |
| C9 | recomputed-correct | Support, sure bound τ(1−τ)^{1/b}, both m₂; the three mean check-loss identities re-derived; D ≤ 0.22270. Γ(9/8) = 0.94174, Γ(13/12) = 0.95829, Γ(17/16) = 0.96758; K_G = 0.34452, 0.36085, 0.36964. |
| C10 | recomputed-correct | All 18 values of √m₂ and of m₂^{7/12}, the Table 6 sums, both Beta columns; 0.95/0.0498 = 19.1. |
| C11 | recomputed-correct; **F5** | (a)–(c), variance constants, exclusion below h_τ. σ₀ = 0.15: J = 4.0740, 2J = 8.148, (2J)⁶ = 2.93×10⁵, t₅₀₀ = 2.892, H = 1.9965, t_n = 6.25/n, cutoff 0.88654. |
| C12 | recomputed-correct | F_b convex for b < 1; the largest chord is (1−τ)^{1−1/b}, and τ/q_b never exceeds it, so the max is redundant but valid. It diverges as b → 0 over a chord of length (1−τ)^{1/b} < L. |
| C13 | recomputed-correct; **F6** | C₁ = 10σ₀ (f̄ ≤ 11 < 20); invariances; cutoffs u < 0.8270 and u < 0.4421; ∫\|q′\| = 2δ = 0.4 (k = 0, informational); W4. |
| C14 | recomputed-correct | All three lower-slope proofs, including the four Beta cases (inside left, crossing the lower end, inside right, crossing the upper end) and the upper constant 11. |
| C15 | recomputed-correct | Iterated-integral proof. VS triple (8, 166.341, 7331.279); bump terms 150.341 and 7267.279. Beta suprema 10v, 200v + 100v², 6000v + 6000v² + 1000v³: 323.68, 7374.63, 2.525×10⁵. Third-derivative identity re-derived. Median: h* = 0.480771, m₁ = 2.07999, D = 1.128379, C = 0.451352, G = 0.902703, E = 1.489464, m₂ = 13.8252, m₃ = 230.58. The k = 0 pieces are correct and informational only. |
| C16 | recomputed-correct | Conditioning on the component gives ς^p{uA_p(w+η) + (1−u)A_p(w−η)}; ω(w) solves the quantile equation; w runs monotonically over [z−η, z+η]; density of the design points gives the supremum. A_p is even and convex, so ς^pA_p(\|z\|+2η) and then m₂^{p/2} follow. H = 3.7827 at σ₀ = 0.15. |
| C17 | recomputed-correct | b = ½: √(1−q) = 1−τ, so the inside chord is 1/(√(1−q) + √(1−q−z)) ≤ 1/(1−τ); both crossings are below the chord to the support end. |
| C18 | recomputed-correct; **F4** | σ_or formula re-derived; values 0.1330306 and 0.1329932. Scope of the SF comparison, the unit penalty convention, Lemma 2(f) and the cor:A1L qualifications match SF_SPEC:64–71, PHASE_A_FINAL lem:forms(f) and prop:three, and T-11 at cf5d81e (:446–476). |
| C19 | recomputed-correct; **F4** | All 27 elementary constants (for example 0.73654, 0.43939, 0.03550, 0.00567). Astra's 7331.3, 166.4, 323.7, 7374.7, 2.6×10⁵, 230.6. Table 2: unit margins, V̄/σ₀ (48,681.3; 54,891.4; 54,906.7; 1052.8; 1187.10; 1187.43), H (4.3333, 4.7586, 4.7596), J (4.0740, 4.6866, 4.6881), H = 3.783. |

---

## 3. Notes for WD

- **W1: correct.** The sentence at l.57 is false as stated. Both arguments check (C12, C17), and the suggested wording is right.
- **W2: correct.** The four caption entries and the Beta lower entries 0.500, 1.000, 1.000 are exact. The Gaussian and Beta columns are closed forms, confirmed by this recomputation.
- **W3: correct, with two changes.** All 19 daggered replacements are needed, including the four the note calls undecided (F1). The four non-daggered Beta cells may keep the printed values (F2).
- **W4: correct.** A nit, as labelled.
- **W5: correct.** The limit range is 9.488 to 45.197, so "9.5 to 45.2 in the limit" is right.
- **W6: correct, with a qualifier.** The distance is below L only near u = 1 (F12).
- **W7: correct.** Lemma D1 alone proves all 33 pairs (C14).
- **W8: correct.** The naming collision with `thm:joint` is real. The paragraph it points to needs the fix in F7.
- **W9: correct.** The names match `FELIPE_IDEAS_2026-12-03.md:70–75`; neither retired name appears in `merged.tex`.

---

## 4. Scope rules

- **ALD data:** never assumed (m:84, m:457). Pass.
- **k = 0:** labelled at every table and list occurrence; two unlabelled general statements (F11).
- **Summary paragraph and the paper's configuration:** the paragraph says the configuration is not covered; its stated reason is wrong for Theorem 2 (F7).
- **Names:** support condition, and lower-tail condition at level H or in its strong form, used as decided. Pass.
- **Padilla Lemmas 19 and 24:** not used. Pass.
- **Labels:** no item is marked as checked; no EXISTING item is strengthened.

---

## 5. Verdict

1. No fatal or major issue: every certified constant, every table verdict and every proof step I recomputed holds, and C14–C18 are correct in full.
2. Twelve minor claims (F1–F12); the ones that change text WD will copy are F1 and F2 (W3), F7 (summary paragraph) and F4 (four rounded numbers).
3. Ready for the fix round; nothing here needs new mathematics beyond the one-line addition in F5 and the optional second tangent in F2.
