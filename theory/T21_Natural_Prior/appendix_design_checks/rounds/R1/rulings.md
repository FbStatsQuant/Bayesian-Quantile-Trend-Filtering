# T21-APPX-1 Round 1 — judge rulings

**Judge:** independent (OWNER_RULES T23). I wrote none of the documents or reviews below.
**Ruled on:** `rounds/R1/merged.tex` (last changed at 3686195; repo at edb577e) with `unification.md`, against `council_fable.md` (F1–F12), `council_astra.md` (A1–A12) and `council_neon.md` (N1–N7).
**Checked against:** `paper/sections/{simulations,appendix_assumptions,theory}.tex`; the generator `method/individual/Individual_Sampler_PMALA_Augmented.R:150–171`; `PHASE_A_FINAL.tex` (Def. 2, Lemma 2, Def. 3, Lemma 4, Prop. R2.2, the verification table); the frozen T-11 text (`git show cf5d81e:…/WRITEUP.tex`, :446–479, :1096–1107); `proposal_astra.tex:249–266`; `SF_SPEC.md:68–72`; `hq/T21_menu/FELIPE_IDEAS_2026-12-03.md:70–75`; `hq/OWNER_RULES.md` O16, T27.
**Method.** Every numerical claim was recomputed by hand (Taylor expansion of Φ about a tabulated point, to six or seven digits). No interpreter was run. Nothing was committed. "m:N" is a line of `merged.tex`, "u:N" a line of `unification.md`.
**Numbering.** `prop:sharp` is Proposition **D12** in the source. Fable's review calls it D14; it is the same proposition.

**Result in one paragraph.** All 66-cell verdicts stand: A/B, V* ≤ V̄, (T)(H, t) and (M) hold on every design, and every certified entry of Tables 3–6 is on the admissible side. No claim is fatal. Two claims change labels and paper-facing numbers and are upheld as major: **A1** (the mixed-normal upper margin is known exactly at every level, and four printed entries are too small) and **N2 · F5 · A2** (Prop. D12 does not prove the level set it announces; the boundary level is then decided, not OPEN). The other substantiated claims are local: rounding direction, three hand-value slips, undefined symbols, and wording that goes to WD. Round 2 has 20 fixes, all local.

Claims that bundle separate points are split with letters (for example A5a–A5d).

---

## 1. Rulings

Overlapping claims are ruled once, with all IDs listed. "→ Xn" names the fix in Section 2.

| ID | Ruling | One-line reason |
|---|---|---|
| N2 · F5 · A2a | **SUBSTANTIATED** ("major" upheld: the critical item (T)) | D12(a) (m:382) proves (T) only above μ̄ = sup_n μ_n; D12(b) excludes only below liminf μ_n = h_τ. The label (m:391) and m:400 claim the whole half-line above h_τ/σ₀. The gap is not empty: for Gaussian noise μ_n = φ(z_τ){1/3 + 1/(8n) + 1/(24n²)} decreases, so at k = 2 μ̄ = μ₄ = 0.3672 φ(z_τ) against h_τ = 0.3333 φ(z_τ) (0.14649 against 0.13298 at the median). The statement is true; Def. 3 of Phase A allows t_n ≥ 1 at finitely many n, so two lines close it. The same gap is in D12(c) for (M). → X1 |
| A2b · F4e | **SUBSTANTIATED** (label change) | The boundary H = h_τ/σ₀ is labelled OPEN (m:391, m:489, u:68). It fails on these designs. I checked the argument: the mean check loss m(u) is C¹ on [0,1] in all three families, so \|μ_n − h_τ\| ≤ sup\|m′\|/(2n); the variances are continuous and positive; third moments are bounded; Lyapunov's CLT gives P(Q_*/n > h_τ) → 1/2. So (T) and (M) fail at equality, the level set is the **open** half-line, and h_τ/σ₀ is an infimum, not "the smallest possible level" (Table 2 caption). → X1 |
| A2c | **SUBSTANTIATED** (minor) | With the boundary excluded, no common level exists at b(κ) = h_τ/σ₀. "σ₀ > h_τ/b(κ)" (m:400) divides by b(κ), which may be 0; "b(κ) > h_τ/σ₀" is the same condition without the division. → X1 |
| A1a | **SUBSTANTIATED** ("major" upheld) | The caption of Table 3 says no exact mixed-normal value is available, Remark D6 says the printed entries "are not contradicted", and their admissible side is OPEN (m:215, m:242, m:489). All three are wrong for f̄. By Lemma D4, T_u = Φ⁻¹∘F_u has √1.84 ≤ T_u′ ≤ √2 and T_u(q) = z_τ, with T_u′ ≡ √2 at u = 1, which is a design point for every n. Hence f̄* = 10{Φ(a) − Φ(a − √2/10)}, a = \|z_τ\|, attained at u = 1, \|z\| = L. My values: 0.46993, 0.27116, 0.21041, 0.16364, 0.13779, 0.10985, 0.07917, 0.04447 at a_τ = .25, .10, .07, .05, .04, .03, .02, .01. The printed 0.271, 0.210, 0.079, 0.044 (τ = 0.90, 0.93, 0.98, 0.99) are below the supremum. All eight printed entries equal these values rounded to nearest, which confirms the formula. (Astra's ".1099" at a_τ = .03 is 0.10985; the verdict is the same.) → X2 |
| A1b | **SUBSTANTIATED** | The same comparison gives f̲* ≥ 10{Φ(a + √1.84/10) − Φ(a)}. I get 0.12503, 0.08123, 0.05716 at τ = 0.05/0.95, 0.97, 0.98, so the printed 0.125, 0.081, 0.057 are admissible. The blanket OPEN is too wide. → X2 |
| F6 · A1c | **SUBSTANTIATED** (minor) | m:481 says the mixed-normal extrema sit "in the interior". Lemma D5(d) itself puts f̄* = 1/√π at u = 1, and by A1a the upper extremum is at u = 1 at every level. → X2 |
| N1 · A7a · F10 (m₂) | **SUBSTANTIATED** (minor; "major" not upheld) | The fallback recursion (m:297) uses D, C, G, E without defining them; D and E already mean other things in the same lemma (m:283, m:290), and m₂ is the second-moment envelope everywhere else. The definitions are in `proposal_astra.tex:250–256`. With them I get h_* = 0.480771, m₁ = 2.07999, m₂ = 13.8252, m₃ = 230.58 at the median, so the printed 230.6 is right. A fallback only; no verdict moves. → X3 |
| A7b | **SUBSTANTIATED** (label) | "Explicit value OPEN" for the mixed-normal addend at k = 3 (m:445, m:489, u:68) is unnecessary. I re-derived the fourth-derivative identity from F(u, q(u)) = τ with F_uu = 0 and it matches Astra's bound term by term. A sharp value stays OPEN. → X4 |
| N3 · A4a · F4c | **SUBSTANTIATED** | h_τ/σ₀ is an exclusion cutoff and is rounded up in Table 2 and at m:398. φ(0)/0.45 = 0.886538, so "no level below 0.887 is possible" is false. At the SF scale n = 1000 the ratio is 0.99963 (0.999625 at the exact scale), printed 0.9997. (2J)⁶ = 64(10/3)⁷ = 292,638, printed 2.9×10⁵. → X5 |
| A4b | **SUBSTANTIATED** (minor) | m:128 says the last column of Table 2 is where the average check loss "concentrates at 1". At the pilot's own n the mean ratio is exactly 1; the column is the limit h_τ over the row's fixed scale, 1/{1 + 3/(8n) + 1/(8n²)}. → X5 |
| N4 · F4d · A4c | **SUBSTANTIATED** (minor) | σ_or(1000) = 0.3989423 × 0.333458375 = 0.1330306, which is 0.133031 at six places. The printed 0.133030 is SF_SPEC's figure (`SF_SPEC.md:68`), yet m:128 says it was recomputed here. σ_or(4000) = 0.1329932 is right. I rechecked the rest of row 3 at 0.13303064: nothing else moves. → X6 |
| N5 · F4b (Astra, C7 text) | **SUBSTANTIATED** | The k = 3 Beta addend at the median is q‴(1) − q‴(1/11) = 804.595 − 0.250 = 804.345. A certified bound printed as 804.3 is rounded inward. → X7 |
| N6a · F4a · A6a | **SUBSTANTIATED** | 3840 + 15360e^{−3/2} − 32(2 − sin 2) = 7267.2793 − 34.9025 = 7232.3768. "Lower bound 7232.4" is not a lower bound. The tails outside [−2, 2] cost 64·14340·e^{−120}, which is negligible. → X8 |
| N6b · A8b | **SUBSTANTIATED** (minor) | K_G = 2^{−7/12}Γ(13/12)/√π = 0.360843 at k = 2. "= 0.3608" is rounded down for a quantity used as an upper moment bound. H = 3.783 at σ₀ = 0.15 survives (3.78271). → X9 |
| A8a | **SUBSTANTIATED** (label) | "Exact moments … OPEN (quadrature)" (m:375, m:489) mislabels a defined quantity. I checked the series A_p(t) = 2^{p/2}e^{−t²/2}π^{−1/2} Σ_j Γ(j + (p+1)/2)(2t²)^j/(2j)! by expanding cosh. What is missing is a decimal table, not mathematics. → X9 |
| N7 · F7 | **SUBSTANTIATED** | m:457: "does not meet the support condition, so … covered by neither theorem". Theorem 2 does not assume the support condition. The conclusion is right for other reasons: a fixed Gamma law has p_n → 1, so the lower-tail condition fails at every level (Phase A, verification table, row 9), and both theorems are fixed-scale. The paragraph goes to WD. → X10 |
| F1 · A5a (Neon, C4 and W3) | **SUBSTANTIATED** | Remark D6 and W3 say four daggers "depend on the recomputation" and "may be dropped". My values: Gaussian f̲ at 0.98 is 0.078940 < 0.079; Gaussian f̄ at 0.90 is 0.890097 > 0.890 and at 0.93 is 0.710104 > 0.710; Beta f̲ at 0.93 is 0.39586 < 0.396. All four daggers are real. W3 goes to WD. → X11 |
| F2 | **SUBSTANTIATED** (minor) | The printed Beta f̲ at τ = 0.75, 0.90, 0.96, 0.97 are admissible: the exact values are 0.881122, 0.514115, 0.254168, 0.200058. W3 leaves these four cells undecided, so the note must be settled. γ₀ = 0.31342 can be certified with margin 4×10⁻⁵ (see X12). → X12 |
| A5d | **NITPICK** | The tangent certificate for γ₀ = 0.313 is valid as printed: slope and intercept are both rounded to the safe side, and the slack at the split t = 0.11 is 5×10⁻⁶ against rounding of 3×10⁻⁷. Astra's closed-form minimum is cleaner, and X12 adopts it for the new γ₀. |
| F3 · A5b | **SUBSTANTIATED** (minor) | Three displayed hand values are off in the last digit: Φ(1.24485) = 0.8934072 (m:497 has 0.89340), so f̄* at a_τ = .05 is 0.5659; f̄* at a_τ = .25 is 1.41854 (m:235 has 1.4186, against the document's own Φ(0.27449)); Beta f̄* at 0.75 is 5.651497 (m:235 has 5.6516). No certified entry or dagger changes. Two certified cells sit closer to the extremum than a five-place table resolves; both are on the safe side (Gaussian f̄ 0.483980 ≤ 0.484; mixed f̲ 0.119013 ≥ 0.119). → X13 |
| A5c | **SUBSTANTIATED** (minor) | "21 of the 22 printed Beta entries to the printed precision" (m:191) holds only under the caption's two rounding rules: 9.6847 is printed 9.69 because analytic suprema are rounded up. → X13 |
| F8 · A6b | **SUBSTANTIATED** (minor) | "Larger by two or more orders" (m:74, u:13) is false at the low levels: the Beta ratio is 34 at τ = 0.05 and 61 at 0.25, and the signal bounds differ by 0.4% (7331.3 / 7302.2) and 3% (166.4 / 161.7). It is the stated reason for the choice of primary radius. → X14 |
| A6d | **NITPICK** | "Sharp radius" is loose: a sum of two integrals is an upper bound, and m:314 says so itself. Nothing rests on the word. X14 rewrites the sentence anyway. |
| A6c · A10c | **SUBSTANTIATED** (minor) | Rounded-up evaluations are printed with "=": c_B = 9.49 is 9.488, c_M = 1.52 is 1.516. W5 gives the limit range as "9.49 to 45.20"; it is 9.488 to 45.197. W5 goes to WD. → X15 |
| A10b | **SUBSTANTIATED** (minor) | D12 takes "Var(X_i) ≤ v" as its hypothesis and then says "v ≤ (1 − a_τ)²m₂" for the designs (m:386). The inequality points the wrong way; "one may take v = …" is meant, as m:66, m:346 and m:411 already say. → X15 |
| A10a | **NITPICK** | The summary sheet already says "4φ(0) at the median" beside the non-median formula (m:61). |
| A10d | **NITPICK** | In Table 7 the k = 0 Gaussian entry \|z_τ\|/2 is a supremum bound (the integral is \|z_τ\|/4). It is valid, tagged [A], and in the informational row. |
| A3a | **SUBSTANTIATED** (minor; "major" not upheld) | m:401: for a prior with the support condition, "A, B and V* ≤ V̄ suffice". Theorem 1 also needs a data-free prior with the window mass (Phase A, Thm. I: Λ0, Λ1). Item 3 carries that qualifier; item 4 does not. → X16 |
| A3b | **SUBSTANTIATED** (minor) | "b(κ) > 1 + √m₂/σ₀, which no prior with b(κ) ≤ 1 can meet" (m:400) is the normal-family pair. For Beta the primary level is c_τ/σ₀, which is 1/2 at the median with σ₀ = 1. → X16 |
| F9 · A12b | **SUBSTANTIATED** (minor) | b(κ) is defined for the law of σ₀λ_raw (Phase A, l.160, Prop. R2.2). For a prior stated in raw units it changes with σ₀, so "coverage is a condition on the scale" (m:400) treats a moving quantity as fixed. Item 2 flags this; item 3 does not. → X17 |
| A12a | **SUBSTANTIATED** (minor) | D₀ appears once (m:86) and is never defined. In Phase A it is B₁ + 4C_DC₁′ and depends on the margins, the radius and σ₀. The line states the critical condition. → X17 |
| F10 (κ, k, η, H) | **SUBSTANTIATED in part** (minor) | H is used for the (T) level and the (M) level in one sentence of the paragraph that goes to WD (m:457); that must change. η is the mixture constant 0.282843 (m:138) and a generic margin (m:86). κ and k(t) each have two meanings; one notation sentence is enough, and a global rename is not required. → X18 |
| F12 · A9c | **SUBSTANTIATED** (minor) | W6: "at τ > 0.9 that distance is below L". The distance is (1 − τ)^{1/b}, below L only for b < κ/log 10: u > 0.985, 0.960, 0.900 at τ = 0.93, 0.96, 0.99. W6 goes to WD. → X19 |
| A9a | **SUBSTANTIATED** (minor) | W1's suggested sentence needs b bounded above as well: the density at the quantile, b(1 − τ)^{1−1/b}, grows without bound as b → ∞. The FALSE verdict on l.57 is unaffected. → X19 |
| A9b | **SUBSTANTIATED** (minor) | The crossing cutoffs are u < 0.82695 and u < 0.44212. "u < 0.83" (m:481) includes points that do not cross. → X19 |
| A11c | **SUBSTANTIATED** (minor) | Table 2, last row: "no σ₀: only (M) applies". A, B and V̄ in the original units are also hypotheses of `cor:A1L` (T-11 :454). "Only (M)" is meant among the two tail conditions. → X20 |
| A11d | **SUBSTANTIATED** (trivial) | Lemma D4 is the only lemma without a label and provenance tag. → X20 |
| A11a | **NITPICK** | True that an interior extremum is only approached by the union of grids. Section 2 already defines the constants as extrema over u ∈ (0, 1], and no value changes. |
| A11b | **NITPICK** | True that the generator finds the mixed-normal quantile by `uniroot` (:161–162). The document proves its statements for the population quantile and labels every printed value a numerical estimate. No statement changes. |
| F11 | **NITPICK** | Lemma D8 for r ≥ 1 and "(M) for every k" are true as mathematics, and every k = 0 use carries the informational label (u:113 records the choice). The page count at u:3 is stale. X1 rewrites D12(c); write "k ≥ 1" there, and correct u:3 with the round-2 record. |

---

## 2. Fixes required (deduplicated)

Round 2 may change only what is listed here. Values marked ‡ are my hand values; the round-2 council should recompute them as fix-introduced.

**X1. Prop. D12: the level set (N2, F5, A2, F4e).**
- (a) Add: "If Hσ₀ > limsup_n μ_n, put δ = (Hσ₀ − limsup_n μ_n)/2 and take N₀ with μ_n ≤ limsup μ_n + δ for n ≥ N₀. Then (T)(H, t) holds with t_n = 1 for n < N₀ and t_n = v/(δ²n) for n ≥ N₀." Proof: Chebyshev with ε_n = Hσ₀ − μ_n ≥ δ; Definition 3 admits t_n ≥ 1.
- (c) Add: "(M) holds for every H > limsup_n μ_n, with C_H = max{v/δ², N₀^{1/(2r)}}". Write "for every k ≥ 1".
- (d) New, tagged [A], council claim A2: "On the designs, P(Σ_i X_i > h_τ n) → 1/2. So (T)(h_τ/σ₀, t) fails for every null sequence, and (M) fails at H = h_τ." Proof as in the ruling on A2b.
- Give the example: Gaussian μ_n = φ(z_τ){1/3 + 1/(8n) + 1/(24n²)}, so μ̄ = μ₄ at k = 2.
- Label item (i), m:391: "the levels for which (T) holds with some null sequence are exactly H > h_τ/σ₀". Delete "(the boundary point is OPEN)" there and in the OPEN lists (m:489, u:68).
- Table 2 caption: "the infimum of the possible levels (not attained)". m:66 and the optional sentence of m:457: "no level at or below".
- m:400: "some admissible H exists below b(κ) if and only if b(κ) > h_τ/σ₀"; state coverage as "b(κ) > h_τ/σ₀".

**X2. Mixed-normal margins (A1, F6).**
- Add Lemma D5(e), tagged [A], council claim A1: for 0 < \|z\| ≤ L, \|Φ(z_τ + √1.84 z) − Φ(z_τ)\| ≤ \|F_u(q + z) − τ\| ≤ \|Φ(z_τ + √2 z) − Φ(z_τ)\|, with equality on the right at u = 1. Hence, with a = \|z_τ\|: f̄* = {Φ(a) − Φ(a − √2L)}/L for a ≥ √2L (every non-median level), attained at u = 1, \|z\| = L; f̄* = 1/√π at the median; and f̲* ≥ {Φ(a + √1.84L) − Φ(a)}/L. Proof: Lemma D4 at every p gives √1.84 ≤ T_u′ ≤ √2 for T_u = Φ⁻¹∘F_u; Φ is concave on [0, ∞).
- Table 3, mixed-normal f̄, certified (printed), in the table's row order: .164 (.164), .470 (.470), .565 (.565ᵃ), .470 (.470), .164 (.164), .272 (.271†), .211 (.210†), .138 (.138), .110 (.110), .080 (.079†), .045 (.044†). Exact values‡: 0.56419, 0.46993, 0.27116, 0.21041, 0.16364, 0.13779, 0.10985, 0.07917, 0.04447 at a_τ = .50, .25, .10, .07, .05, .04, .03, .02, .01.
- Table 3, mixed-normal f̲, certified (printed): .125 (.125), .410 (.411), .539 (.540), .410 (.411), .125 (.125), .217 (.218), .164 (.165), .103 (.104), .081 (.081), .057 (.057), .030 (.031). Bounds‡: 0.539499, 0.410691, 0.217875, 0.164578, 0.125030, 0.103750, 0.081230, 0.057160, 0.030916 in the same a_τ order. Astra claimed the three cells .125, .081, .057; the other six are my evaluations of the same formula. Lemma D5(d) stays as a proved, looser bound.
- Caption of Table 3: the exact f̄* is available for mixed normal and the exact f̲* is not; the dagger rule covers the mixed-normal f̄ column (23 daggers in all).
- Remark D6, third paragraph, and the OPEN list (m:489, u:68): four printed f̄ entries are on the non-admissible side and are replaced; the printed f̲ at τ = 0.05/0.95, 0.97, 0.98 are admissible; the admissible side of the printed f̲ at τ = 0.25/0.75, 0.50, 0.90, 0.93, 0.96, 0.99 stays OPEN.
- m:481: "mixed normal: f̄* at u = 1; f̲* not located". Summary sheet (m:61) and the label of D5 (m:212): add the exact f̄*.
- W2 and W3: see Section 4.

**X3. The fallback recursion (N1, A7a, F10).** At m:297 define, with P = φ(0), T = \|z_τ\| + 2η, h_* = φ(T)/ς: D̃ = 2P/ς, C̃ = TP/ς², G̃ = 2TP/ς², Ẽ = (1 + T²)P/ς³, which bound \|F_ux\|, \|F_xx\|, \|F_uxx\|, \|F_xxx\| at x = q_τ(u); also \|∂_uF\| ≤ 1 and F_uu = 0. Write the recursion with m̃₁, m̃₂, m̃₃. Use the same symbols in Table 7 (m:444, m:446) and in C15 (m:511, u:60). Median values: h_* = 0.480771, m̃₁ = 2.07999, m̃₂ = 13.8252, m̃₃ = 230.58 ≤ 230.6.

**X4. Mixed normal at k = 3 (A7b).** Table 7, k = 3: replace "explicit value OPEN" by the crude bound, tagged [A], council claim A7:
m̃₄ = {4(D̃ + C̃m̃₁)m̃₃ + 3C̃m̃₂² + 6(Ẽm̃₁² + 2G̃m̃₁)m̃₂ + 8Ẽm̃₁³ + (T³ + 3T)P m̃₁⁴/ς⁴}/h_*,
from F_x q⁗ = −4(F_ux + F_xx q′)q‴ − 3F_xx q″² − 12F_uxx q′q″ − 6F_xxx q′²q″ − 4F_uxxx q′³ − F_xxxx q′⁴, with \|F_uxxx\| ≤ 2Ẽ and \|F_xxxx\| ≤ (T³ + 3T)P/ς⁴. No value is tabulated; "sharp value OPEN". Delete "and an explicit one at k = 3" from m:489 and u:68.

**X5. Exclusion cutoffs (N3, A4, F4c).**
- Table 2, last column, rounded down: 0.1329; 0.8865; 0.9996; 0.99990.
- m:398: "no level at or below φ(0)/0.45 = 0.88653… is possible"; "above 1 for n < (2J)⁶ = 64(10/3)⁷ ≈ 2.93×10⁵".
- C11 (m:507) and u:56: 2.93×10⁵ and 0.8865.
- m:128: "At the pilot's own n the mean of the average check loss in units of σ_or(n) is exactly 1. The last column is the limit h_τ over that fixed scale, 1/{1 + 3/(8n) + 1/(8n²)}: 0.999625 and 0.999906."

**X6. σ_or(1000) (N4, F4d, A4).** Write σ_or(n) = φ(0){1/3 + 1/(8n) + 1/(24n²)}, σ_or(1000) = 0.133031 (0.1330306; `SF_SPEC.md:68` prints 0.133030, and the runner computes the formula), σ_or(4000) = 0.132993. Lines m:72, m:122, m:128, m:515; u:11, u:38. No other entry of that row changes.

**X7. 804.3 → 804.4** (804.345) at m:445, m:503, u:52 (N5, F4b).

**X8. 7232.4 → 7232.3** (7232.3768) at m:269, m:502, u:51 (N6a, F4a, A6a).

**X9. The exact moments (N6b, A8).**
- m:375: "K_G = 2^{−p/2}Γ((p+1)/2)/√π = 0.36084… ≤ 0.3609 at k = 2". C9 (m:505, u:54): 0.34452, 0.36084, 0.36964, that is at most 0.3446, 0.3609, 0.3697.
- m:375 and the OPEN lists (m:489, u:68): replace "needs quadrature" and "OPEN" by "decimal values away from the Gaussian median are not tabulated". K_G has the series A_p(t) = 2^{p/2}e^{−t²/2}π^{−1/2} Σ_{j≥0} Γ(j + (p+1)/2)(2t²)^j/(2j)! (tagged [A], council claim A8); K_X is a one-dimensional maximum.

**X10. Summary paragraph, the non-coverage sentence (N7, F7).** Replace the sentence at m:457 by: "The prior fitted in the simulations is a fixed, untruncated Gamma law for λ, with σ learned. Its mass below the rate-level penalty tends to one, so it meets neither the support condition nor the lower-tail condition at any level, and Theorems 1 and 2 are stated for a fixed scale. The paper's own configuration is therefore covered by none of Theorem 1, Theorem 2 and the learned-scale corollary, which needs the support condition, and no conclusion follows for the paper's fits."

**X11. The four close daggers (F1, A5a).** Remark D6 (m:240): replace "In four daggered cells the gap is 0.0001 … depend on the recomputation" by "In four daggered cells the gap is at most 0.00014; the council recomputed them to six digits and all four stand: Gaussian f̲ at τ = 0.98 (0.078940 < 0.079), Gaussian f̄ at 0.90 (0.890097 > 0.890) and at 0.93 (0.710104 > 0.710), Beta f̲ at 0.93 (0.39586 < 0.396)." W3: see Section 4.

**X12. γ₀ = 0.31342 (F2; certificate form from A5).**
- Lemma D3(b), its proof and m:171: γ₀ = 0.31342. Certificate: k(t) − γ₀t is convex, and its minimum, at Le^t = γ₀/(1 + γ₀), is log(1 + γ₀) − γ₀ log{γ₀/(L(1 + γ₀))} = 0.272634 − 0.272594 = 4.1×10⁻⁵ > 0‡.
- Table 3, Beta f̲ at τ = 0.75, 0.90, 0.96, 0.97: certified 0.881, 0.514, 0.254, 0.200, equal to the printed entries. Bounds‡: 0.881017, 0.514063, 0.254146, 0.200041. The other certified Beta f̲ entries do not change (0.395821, 0.304475, 0.141313, 0.076387‡).
- m:235: "the table uses γ₀ = 0.31342". Remark D6: for a Gaussian or Beta cell without a dagger the certified entry is the printed one. W3: see Section 4.

**X13. Hand values (F3, A5b, A5c).**
- m:235: (0.5907, 1.4186) → (0.5907, 1.4185); (0.1747, 0.5660) → (0.1747, 0.5659); Beta f̄* at τ = 0.75, 5.6516 → 5.6515. m:497: Φ(1.24485) = 0.89341.
- m:140: add "Entries within 10⁻⁴ of an extremum were recomputed to six or seven digits", and list them: Gaussian f̄ at τ = 0.96 (0.483980 ≤ 0.484); the cells of X11 and X12; mixed-normal f̄ at 0.25/0.75 (0.46993 ≤ 0.470) and f̲ at 0.05/0.95 (0.12503 ≥ 0.125).
- m:191: after "to the printed precision" add "(nearest rounding for the grid entries; the three analytic suprema are rounded up)".

**X14. "Two or more orders" (F8, A6b).** m:74 and u:13: "Astra's derivative-supremum bounds are larger by a factor of 34 (τ = 0.05) to 1.6×10⁴ (τ = 0.99) for the Beta addend and of about 150 for the mixed-normal addend at the median; the signal bounds differ by at most 3%."

**X15. Bounds against identities (A6c, A10b, A10c).**
- Caption of Table 4 (m:300) and m:63: c_B(τ) ≤ 9.49, … (rounded up); m:297: c_M ≤ 1.52, 15.4, 217, 1075; m:484: "≈ 0.2245 and 0.1429".
- m:386: "one may take v = (1 − a_τ)²m₂ (Gaussian, mixed normal) or v = ¼τ²(1 − τ)^{2/11} (Beta)".
- W5: see Section 4.

**X16. What suffices for which theorem (A3).**
- m:400: "The primary pairs alone give the sufficient condition b(κ) > 1 + √m₂/σ₀ for the two normal families, which no prior with b(κ) ≤ 1 can meet, and b(κ) > c_τ/σ₀ for Beta noise."
- m:401: "No tail condition is used: on the data side A, B and V* ≤ V̄ suffice at every σ₀. The prior must also be data-free and have the window mass of Phase A (Λ0, Λ1); those conditions are not verified here."

**X17. D₀ and b(κ) (A12, F9).**
- m:86: after the level-H form add "with D₀ = B₁ + 4C_DC₁′ the explicit constant of Phase A (Definition 2), which depends on the window constants and on the unit-scale margins and radius, hence on σ₀". Replace e^{−(H+η)n} by "e^{−(H+c)n} for some c > 0".
- m:400: add "b(κ) is computed for the law of σ₀λ_raw at the unit-scale floor; for a prior stated in raw units b(κ) itself changes with σ₀".

**X18. Notation (F10).**
- Summary sheet (m:65) and summary paragraph (m:457): write H_M for the level of (M), as Phase A Lemma 4(a) does.
- Section 2: add "κ = −log(1 − τ) in the Beta formulas of Sections 3, 4 and 7; κ and κ′ in Sections 1, 4 (C₁′) and 5.2, and in b(κ), are the floor and window constants of Phase A. k(t) in Lemma D3 is a function, not the order k."

**X19. W1, W6 and the crossing cutoffs (F12, A9).** m:481 and C13 (m:509, u:58): "u < 0.827 and u < 0.442 (u < {11 − κ/(−log 0.9)}/10)". W1 and W6: see Section 4.

**X20. Two labels (A11c, A11d).** Table 2, last row (m:124): "no σ₀: A, B and V̄ apply in the original units (Tables 3, 4); of the two tail conditions only (M) applies (Table 6)". Lemma D4: add the label "PROVED; [F]".

---

## 3. Recompute status, C1–C19

All three reviewers filed a row for every item, so each item was recomputed by at least two reviewers other than its author (Astra and Neon for the Fable items; Fable and Neon for the Astra items; all three for C19). "Stands" means the mathematics and the verdicts stand. The corrections are display-level unless noted.

| # | Author | Recomputed by | Status |
|---|---|---|---|
| C1 | F | Astra, Neon (and Fable) | **Stands**, after X13 (Φ(1.24485); 1.4185; 0.5659). All nine pairs otherwise confirmed. |
| C2 | F | Astra, Neon (and Fable) | **Stands**, after X12 (γ₀) and X13 (5.6515). t* = 0.86985, γ = 0.313467 confirmed. |
| C3 | F | Astra, Neon (and Fable) | **Stands.** Lemma D4, the curvature interval, the nine products and the chord 0.5404 are confirmed. X2 adds the exact upper constant. |
| C4 | F | Astra, Neon (and Fable) | **Stands** for all 19 Gaussian and Beta daggers (X11). The four conservative Beta cells are settled by X12. X2 adds four mixed-normal daggers. |
| C5 | FA | all three | **Stands.** Both proofs confirmed. |
| C6 | F | Astra, Neon (and Fable) | **Stands**, after X8 (7232.3). 161.7, 7302.2, 4.18×10⁵ confirmed. |
| C7 | F | Astra, Neon (and Fable) | **Stands**, after X7 (804.4) and X15 (≤ signs). Limit range 9.488 to 45.197. |
| C8 | F | Astra, Neon (and Fable) | **Stands.** The ξ‴ identity was re-derived by all three and by me. c_M ≤ 1.52, 15.4, 217, 1075 confirmed. |
| C9 | F | Astra, Neon (and Fable) | **Stands**, after X9 (0.3609). |
| C10 | F | Astra (all 36 values), Neon (spot), Fable | **Stands.** |
| C11 | F | Astra, Neon (and Fable) | **Stands**, after X1 (the gap and the boundary) and X5 (0.8865; 2.93×10⁵). |
| C12 | F | Astra, Neon (and Fable) | **Stands.** X19 adds the upper bound on b to the WD wording. |
| C13 | F | Astra, Neon (and Fable) | **Stands**, after X19 (cutoffs) and X2 ("interior"). |
| C14 | A | Fable, Neon | **Stands.** |
| C15 | A | Fable, Neon | **Stands**, after X3. Both reviewers needed the definitions from Astra's proposal. |
| C16 | A | Fable, Neon | **Stands.** X9 relabels the missing decimals. |
| C17 | A | Fable, Neon | **Stands.** |
| C18 | A | Fable, Neon | **Stands**, after X6 (0.133031) and X17. |
| C19 | mg | all three | **Stands**, after X5 and X6. The 27 elementary constants, the fallback values and the rest of Table 2 are confirmed. |

New in round 2 and checked so far only by the claiming reviewer and by me: D12(d) (X1), D5(e) (X2), the k = 3 bound (X4), the γ₀ certificate (X12). The round-2 council should recompute them as fix-introduced.

---

## 4. Notes for WD, W1–W9

- **W1: stands, with one change.** The sentence at l.57 is FALSE as stated. Both arguments check. Suggested wording becomes: "… Assumption B would still hold as long as b stays bounded and away from zero" (X19).
- **W2: stands, with two changes.** Replace "can say so after the council's recomputation" by "confirmed by the council's recomputation". Add that the mixed-normal f̄ column is also a closed form (Lemma D5(e), X2); the mixed-normal f̲ column stays numerical.
- **W3: must change** (X11, X12, X2).
  - All 19 Gaussian and Beta replacements are needed. Delete "In four of these … may be dropped after recomputation".
  - Delete the second list. The printed Beta f̲ at τ = 0.75, 0.90, 0.96, 0.97 are admissible and stay.
  - Add four mixed-normal f̄ replacements: 0.271 → 0.272 (τ = 0.90), 0.210 → 0.211 (0.93), 0.079 → 0.080 (0.98), 0.044 → 0.045 (0.99).
  - Replace "Mixed-normal entries stay as numerical estimates" by "Mixed-normal f̲ entries stay as numerical estimates; three are certified admissible (0.125, 0.081, 0.057)".
  - The closing alternative (keep the printed table as estimates and cite the elementary constants) stands.
- **W4: stands.**
- **W5: stands, with exact figures.** "The limit of the Beta contribution ranges from 9.488 (τ = 0.05) to 45.197 (τ = 0.50)"; the suggested paper wording "between 9.5 and 45.2 in the limit" is right (X15).
- **W6: must change.** "At τ > 0.9 that distance is below L for the design points nearest u = 1 (u > 0.985, 0.960, 0.900 at τ = 0.93, 0.96, 0.99), and there the increment form of A applies at the upper end" (X19).
- **W7: stands.** Lemma D1 alone proves all 33 pairs.
- **W8: stands.** The collision with `thm:joint` (`theory.tex:96`) is real. The paragraph it points to takes X10 and X18; its optional sentence takes "at or below" (X1) and no longer needs to wait.
- **W9: stands.** The names match `FELIPE_IDEAS_2026-12-03.md:70–75`, and k = 2 is O16. `merged.tex` does not cite T27 for the names, which is correct.

---

## 5. Readiness

**Is the document ready for WD after a fixes-only Round 2? Yes.** No verdict changes in any of the 66 cells. Every fix is local. Four fixes add a short proof or formula (X1, X2, X4, X12); each comes from a council claim and I re-derived each one.

**Carry forward:** the primary constants of Tables 3–6; Lemma D1 as the stand-alone proof of A and B; the exact Gaussian and Beta margins; the exact mixed-normal upper margin (new); V* ≤ V̄ for every n; the open half-line of levels above h_τ/σ₀.

**Stays OPEN after Round 2:**
1. A sharp certified mixed-normal addend to V* at k = 2. Certified: at most 1.52 at the median and 1075 over the levels; numerical estimate 0.17 to 1.22. It needs an enclosure, which is compute.
2. The admissible side of the printed mixed-normal lower margins at τ = 0.25/0.75, 0.50, 0.90, 0.93, 0.96, 0.99. The certified bound is one printed unit below each.
3. A sharp mixed-normal addend at k = 3 (supplemental; a crude explicit bound exists after X4).
4. EXISTING and unchanged: contraction with σ learned and a prior without the support condition (T-11, O2), which is the paper's own configuration.

**No longer OPEN:** the boundary level H = h_τ/σ₀ (it fails; X1); the printed mixed-normal upper margins (decided; X2); the exact moments (defined, not tabulated; X9); an explicit mixed-normal bound at k = 3 (X4).

---

## 6. Not ruled (outside scope)

- Neon's unnumbered editorial note: the summary sheet (m:63) says "every n" where Lemma D8 and Table 4 say "every n > 3".
- The generator's `uniroot` call uses the default tolerance, so its saved mixed-normal truth is a numerical quantile (raised inside A11b; a matter for Engineering, not for this document).

---

## 7. Tally

- **By claim ID (31):** 30 SUBSTANTIATED, 1 NITPICK (F11), 0 OUT OF SCOPE. Five of the 30 are substantiated in part: F10, A5, A6, A10, A11.
- **By ruling row (40):** 33 SUBSTANTIATED, 7 NITPICK (A5d, A6d, A10a, A10d, A11a, A11b, F11).
- **Severity:** of the six claims filed as major, three are upheld on two issues (A1; N2 and A2). N1, A3 and A7 are substantiated at minor severity.
- **Fixes:** 20 (X1–X20).
