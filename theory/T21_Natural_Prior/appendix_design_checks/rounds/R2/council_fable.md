# T21-APPX-1 R2 — council review, Fable (fixes only; owner rule T23)

**Reviewed:** `rounds/R2/merged.tex` (558 lines, commit dd5e3a8) and `rounds/R2/unification.md`, against `rounds/R1/rulings.md` (X1–X20), `MERGE_NOTES.md` 1–5 and `sweep.md`.
**Method.** Every number below was recomputed by hand. No interpreter was run. Nothing was committed. I did not open `council_astra.md` or `council_neon.md` of R2. "r:N" is a line of R2 `merged.tex`.
**Scope check.** `git diff --no-index -U0 R1/merged.tex R2/merged.tex` gives 53 hunks. Each one is a row of unification §4; no line changed outside those rows.

**Result.** X1–X20 are all RESOLVED. The four fix-introduced proofs and formulas are correct. Two fix-introduced claims, both trivial (display and notation); neither changes a certified entry, a dagger, a label or a verdict.

---

## 1. Rulings on the fixes

| Fix | Ruling | Where checked (r:) and what |
|---|---|---|
| X1 | **RESOLVED** | 398, 400, 401, 408–414, 416: the three new statements and proofs are correct (Section 3.1). Label (i) reads "exactly H > h_τ/σ₀"; "boundary OPEN" is gone from 416 and 527. 115 "infimum … not attained"; 66, 495 "at or below"; 425 "if and only if b(κ) > h_τ/σ₀"; (c) says "k ≥ 1". |
| X2 | **RESOLVED** | 212–216, 222: Lemma D5(e) and its proof are correct. 233–243: all 22 mixed-normal cells and the 4 new daggers are right. 61, 224, 227, 254, 519, 527 updated as ruled. One display slip in the six-place list at 247 (claim F1). |
| X3 | **RESOLVED** | 309–313, 469, 471, 549: D̃, C̃, G̃, Ẽ defined; recursion in m̃₁, m̃₂, m̃₃. Median values recomputed: h_* = 0.480771, m̃₁ = 2.07999, m̃₂ = 13.8252, m̃₃ = 230.58 ≤ 230.6. |
| X4 | **RESOLVED** | 470, 477–488, 527: identity and bound correct (Section 3.3). "Explicit value OPEN" is gone; "sharp value OPEN" stays. |
| X5 | **RESOLVED** | 120–123: 0.1329, 0.8865, 0.9996, 0.99990 (from 0.132981, 0.886538, 0.999625, 0.999906), all rounded down. 423: 64(10/3)⁷ = 292,638 ≈ 2.93×10⁵; 0.88653…. 128 as ruled. |
| X6 | **RESOLVED** | 72, 122, 128, 553: σ_or(1000) = 0.133031, σ_or(4000) = 0.132993, ruled wording. |
| X7 | **RESOLVED** | 470, 541: 804.4. |
| X8 | **RESOLVED** | 281, 540: 7232.3. |
| X9 | **RESOLVED** | 391, 527, 543: K_G = 0.36084… ≤ 0.3609. I re-derived the series from 2φ(x)e^{−t²/2}cosh(tx) and ∫₀^∞x^sφ = 2^{s/2−1}Γ((s+1)/2)/√π; it matches. "Not tabulated" replaces "OPEN". |
| X10 | **RESOLVED** | 495: the four ruled sentences, verbatim. |
| X11 | **RESOLVED** | 252: ruled text. I recomputed the four cells: 0.078940, 0.890097, 0.710104, 0.39586. All four daggers stand. |
| X12 | **RESOLVED** | 171, 185–189, 236–241, 247, 254, 505: certificate and all eight Beta bounds correct (Section 3.4). |
| X13 | **RESOLVED** | 140, 195, 247, 535: 1.4185, 0.5659, 5.6515, Φ(1.24485) = 0.89341. I recomputed Gaussian f̄ at 0.96: 0.483980 ≤ 0.484. |
| X14 | **RESOLVED** | 74: ruled sentence, verbatim. |
| X15 | **RESOLVED** | 63, 309, 316, 403, 507, 522: "≤" and "≈" forms; "one may take v = …". I recomputed the limit range: c_B(0.05) = 9.4881, c_B(0.50) = 45.197. |
| X16 | **RESOLVED** | 425, 426: ruled sentences, verbatim. |
| X17 | **RESOLVED** | 86, 425. The citation "Definition 1, `def:Lambda`" is right: in `PHASE_A_FINAL.tex` definitions share the lemma counter, `def:Lambda` (l.162) is the first item, and D₀ = B₁ + 4C_DC₁′ is at l.173. |
| X18 | **RESOLVED** | 65, 495: H_M. 138: the notation sentence; its section references resolve to §§3, 4, 7 and §§1, 4, 5.2. |
| X19 | **RESOLVED** | 503, 508, 519, 547. Exact cutoffs {11 − κ/(−log 0.9)}/10 = 0.826955 and 0.442118; the text says "rounded" and gives the exact formula. W6: b < κ/log 10 gives u > 0.98451, 0.96021, 0.900. |
| X20 | **RESOLVED** | 124: ruled text. 203: "PROVED; [F]". |

---

## 2. Fix-introduced claims

**F1 — fix-introduced, r:247 (the nine mixed-normal lower bounds). Severity: trivial (display).**
- **Claim.** Four of the nine six-place values are off in the last digit. The median value is wrong by 2 units; three others are rounded up although they are lower bounds.
- **Evidence** (Section 3.2 gives the method):

| a_τ | printed | my value |
|---|---|---|
| 0.50 | 0.539499 | 0.5394967 |
| 0.05 | 0.125030 | 0.1250293 |
| 0.04 | 0.103750 | 0.1037493 |
| 0.02 | 0.057160 | 0.0571595 |

  The median value has an independent check: Φ(x) − ½ = φ(0)(x − x³/6 + x⁵/40 − x⁷/336) at x = 0.1356466 gives 0.05394967.
- **Effect.** None on any cell. The certified entries (.539, .125, .103, .057), the three "admissible" verdicts (0.125, 0.081, 0.057) and the six OPEN cells are unchanged; the smallest margin is 2.9×10⁻⁵, at τ = 0.05/0.95. The five-place "0.12503 ≥ 0.125" at r:140 is right.
- **Suggested fix.** Print 0.539497, 0.125029, 0.103749, 0.057159 (rounded down), or print five places.

**F2 — fix-introduced, r:410, r:398–408, r:222 (notation). Severity: trivial.**
- **Claim.** The new text reuses three symbols that the same statement or proof already uses for something else.
  - r:410 defines s²(u) as the variance of the check loss and, in the next sentence, writes the Gaussian mean as s(u)φ(z_τ), where s(u) = (1 + u²)/4 is the noise scale (r:98).
  - r:398, 400, 408 use δ for the half-gap (Hσ₀ − limsup μ_n)/2. The same proposition uses δ = 0.2, the mixture half-separation, at r:403 and r:410 ("2δu(1 − u)D").
  - r:222 lets c be √1.84 or √2; r:220, in the same proof, has c = δ/ς² = 0.4.
- **Effect.** None on correctness; each meaning is clear from context.
- **Suggested fix.** Rename the variance (for example w(u)), the half-gap (for example d) and the comparison slope (for example c′).

No other fix-introduced claim.

---

## 3. Recompute verdicts

### 3.1 X1 — Prop. D12(a), (c), (d): **correct**

- **(a), second sentence (r:398, r:408).** For n ≥ N₀, ε_n = Hσ₀ − μ_n ≥ 2δ − δ = δ. Chebyshev: P(ΣX_i > Hσ₀n) ≤ nv/(ε_n n)² ≤ v/(δ²n). For n < N₀, t_n = 1 is trivial. Phase A Definition 3 (`def:T`, l.199) takes t in [0, ∞) with t_n → 0, so the sequence is admissible.
- **(c), last sentence (r:400, r:408).** At σ₀ = 1 and n ≥ N₀: v/(δ²n) ≤ (v/δ²)n^{−1/(2r)}, since n⁻¹ ≤ n^{−1/(2r)}. For n < N₀: C_H n^{−1/(2r)} ≥ (N₀/n)^{1/(2r)} > 1.
- **(d), the boundary (r:401, r:410–414).**
  - Riemann error: |n⁻¹Σm(i/n) − ∫₀¹m| ≤ Σ_i sup|m′| ∫(i/n − x)dx = sup|m′|/(2n). Correct.
  - m is C¹ on [0, 1] in all three families. I re-derived the Beta formula (1 − τ)q_b b/(b + 1) and the mixture formula 2δu(1 − u)D + ς²f_u(q) from Eρ_τ(X − q) = τEX − E[X1{X ≤ q}].
  - s² is continuous and positive on the compact interval, so B_n² ≥ cn.
  - Third moments: E|X − EX|³ ≤ 4(E|X|³ + (E|X|)³) ≤ 8E|X|³ ≤ 8E|Z|³. Correct.
  - Lyapunov ratio ≤ nc₃/B_n³ = O(n^{−1/2}). The threshold shift n(h_τ − μ_n)/B_n is at most sup|m′|/(2B_n) → 0, and the limit law is continuous, so the probability tends to ½.
  - Hence (T)(h_τ/σ₀, t) fails for every null t, and (M) fails at H = h_τ.
- **Example (r:416).** n⁻¹Σ(1 + i²/n²)/4 = ⅓ + 1/(8n) + 1/(24n²). At n = 4: 0.367188. At the median: 0.146487 against 0.132981. Printed 0.3672, 0.14649, 0.13298: correct. "h_τ ≈ 0.1330 (rounded up)": correct.
- **Level set.** With (b) and (d), the levels that admit a null sequence are exactly H > h_τ/σ₀. The "if and only if" at r:425 follows.

### 3.2 X2 (C20) — Lemma D5(e) and Table 3: **correct** (display slip F1)

- **Comparison.** T_u = Φ⁻¹∘F_u has T_u(q) = z_τ and T_u′ = f_u/h(F_u) ∈ [√1.84, √2] by Lemma D4 with (log f_u)″ = −2 + 0.16(1 − w²). So T_u(q + z) lies between z_τ + √1.84 z and z_τ + √2 z for either sign of z. At u = 1, T₁(x) = √2(x + δ): equality on the right.
- **Extremal chords.** With z_τ = −a: Φ is convex on (−∞, 0], so its slope from −a is nondecreasing in the other point there.
  - Lower: the chord away from the mode is the smaller one at equal |z| and decreases as |z| grows; minimum {Φ(a + √1.84 L) − Φ(a)}/L. This covers a = 0.
  - Upper, a ≥ √2 L: the chord toward the mode increases to z = L and is a chord of F₁. Every non-median level has a ≥ 0.674 > 0.1414.
  - Upper, a = 0: {Φ(√2|z|) − ½}/|z| decreases, with limit 1/√π.
- **Method for the decimals.** Φ(a) − Φ(a − d) = dφ(a)Σ_{j≥1}d^{j−1}He_{j−1}(a)/j! and Φ(a + e) − Φ(a) = eφ(a)Σ_{j≥1}(−e)^{j−1}He_{j−1}(a)/j!, with d = √2/10, e = √1.84/10 = 0.1356466, to j = 8. φ(a) from exp, at a = |z_τ| to seven places: 0.3989423, 0.3177766, 0.1754983, 0.1342679, 0.1031356, 0.0861738, 0.0680420, 0.0484181, 0.0266521.

| a_τ | f̄* printed | f̄* mine | bound printed | bound mine | certified f̲; f̄ | printed table f̲; f̄ |
|---|---|---|---|---|---|---|
| 0.50 | 0.56419 | 0.564190 | 0.539499 | 0.539497 | .539; .565 | .540; .565ᵃ |
| 0.25 | 0.46993 | 0.469931 | 0.410691 | 0.410691 | .410; .470 | .411; .470 |
| 0.10 | 0.27116 | 0.271160 | 0.217875 | 0.217875 | .217; .272 | .218; .271† |
| 0.07 | 0.21041 | 0.210414 | 0.164578 | 0.164578 | .164; .211 | .165; .210† |
| 0.05 | 0.16364 | 0.163638 | 0.125030 | 0.125029 | .125; .164 | .125; .164 |
| 0.04 | 0.13779 | 0.137792 | 0.103750 | 0.103749 | .103; .138 | .104; .138 |
| 0.03 | 0.10985 | 0.109846 | 0.081230 | 0.081230 | .081; .110 | .081; .110 |
| 0.02 | 0.07917 | 0.079171 | 0.057160 | 0.057159 | .057; .080 | .057; .079† |
| 0.01 | 0.04447 | 0.044471 | 0.030916 | 0.030917 | .030; .045 | .031; .044† |

- **Table 3.** All 22 mixed-normal cells equal the certified column above (f̲ rounded down, f̄ rounded up). The four daggers are right: 0.271 < 0.27116, 0.210 < 0.21041, 0.079 < 0.07917, 0.044 < 0.04447. The seven undaggered f̄ cells are at or above f̄*.
- **Dagger count.** Gaussian f̲ 9, Gaussian f̄ 4, Beta f̲ 2, Beta f̄ 4, mixed f̄ 4: 23. W3 lists the same 19 + 4 cells.
- **Admissibility of the printed f̲.** Admissible at 0.05/0.95, 0.97, 0.98 (bound ≥ printed). OPEN at the other six levels (bound below printed). Matches r:254, r:505, r:527.
- **Label (r:224).** "(e) is sharper than (d)": at the median 0.5395 against 0.5150. Correct.

### 3.3 X4 (C21) — the bound m̃₄: **correct**

- **Identity.** I differentiated the third line term by term with F_uu = 0. The q‴ terms collect to 4(F_ux + F_xx q′); F_uxx q′q″ has 3 + 3 + 6 = 12; F_xxx q′²q″ has 3 + 3 = 6; F_xx q″² has 3; F_uxxx q′³ has 3 + 1 = 4; F_xxxx q′⁴ has 1. This is the fourth line of r:482. The five displayed derivatives at r:484 are each correct.
- **Bounds.** At x = q_τ(u), (x + δ)/ς ∈ [z_τ, z_τ + 2η] and (x − δ)/ς ∈ [z_τ − 2η, z_τ], so both are at most T in absolute value. F_uxxx = {φ″(a₁) − φ″(a₂)}/ς³, so |F_uxxx| ≤ 2(1 + T²)P/ς³ = 2Ẽ. F_xxxx is a convex combination of φ‴(a_j)/ς⁴, so |F_xxxx| ≤ (T³ + 3T)P/ς⁴.
- **Formula.** 4(D̃ + C̃m̃₁)m̃₃ + 3C̃m̃₂² + 12G̃m̃₁m̃₂ + 6Ẽm̃₁²m̃₂ + 4·2Ẽm̃₁³ + (T³ + 3T)Pm̃₁⁴/ς⁴, over h_*. This equals the display at r:486.

### 3.4 X12 — the γ₀ certificate and the Beta cells: **correct**

- **Certificate.** k′(t) = Le^t/(1 − Le^t) and k″ > 0. The stationary point has Le^t = γ₀/(1 + γ₀) = 0.23863, inside (L, 1). There k = log(1 + γ₀) and t = log{γ₀/(L(1 + γ₀))}.
  - log 1.31342 = log 1.3 + log 1.0103231 = 0.2623643 + 0.0102702 = **0.2726344**.
  - t = log 0.31342 − log 1.31342 + log 10 = −1.1602111 − 0.2726344 + 2.3025851 = 0.8697395.
  - γ₀t = 0.31342 × 0.8697395 = **0.2725938**.
  - Minimum: 4.07×10⁻⁵ > 0. The printed "≈ 4.1×10⁻⁵" agrees with the two operands.
- **Bound.** (ρ_b − L)^b = (1 − τ)exp{−b k(κ/b)} ≤ (1 − τ)^{1+γ₀}. Correct.
- **Cells.** 10(1 − τ){1 − (1 − τ)^{γ₀}}:

| τ | (1 − τ)^{γ₀} (mine) | bound (mine) | printed bound | certified; printed |
|---|---|---|---|---|
| 0.75 | 0.6475933 | 0.8810167 | 0.881017 | .881; .881 |
| 0.90 | 0.4859370 | 0.5140630 | 0.514063 | .514; .514 |
| 0.96 | 0.3646344 | 0.2541462 | 0.254146 | .254; .254 |
| 0.97 | 0.3331957 | 0.2000413 | 0.200041 | .200; .200 |
| 0.93 | 0.4345409 | 0.3958214 | 0.395821 | .395; .396† |
| 0.95 | 0.3910490 | 0.3044755 | 0.304475 | .304; .305† |
| 0.98 | 0.2934329 | 0.1413134 | 0.141313 | .141; .141 |
| 0.99 | 0.2361348 | 0.0763865 | 0.076387 | .076; .076 |

  The four cells of the task are admissible, with margins 1.7×10⁻⁵, 6.3×10⁻⁵, 1.5×10⁻⁴ and 4.1×10⁻⁵.

### 3.5 Stale restatements and H1 status lines: **all consistent**

| Line | Check |
|---|---|
| r:536 (C2) | "convex-minimum certificate γ₀ = 0.31342": matches r:185–189. |
| r:541 (C7) | 804.4; range 9.488 to 45.197: matches my values 9.4881 and 45.197. |
| r:545 (C11) | (a) to (d); "at or below"; 2.93×10⁵; 0.8865: match r:398–401 and r:423. |
| r:553 (C19) | 0.133031, 0.132993; m̃₃ ≤ 230.6; K_G ≈ 0.36084; H = 3.783 (I get 3.78268): match. |
| r:252 (Remark D6) | "as confirmed by the council's recomputation" agrees with R1 rulings §3 (C1, C2 stand). The dagger scope now names the mixed-normal f̄ column. "In four daggered cells the gap is at most 0.00014" is still true with 23 daggers: the four new gaps are 0.00016 to 0.00047. |
| r:144 | "part (e) of Lemma D5 is Astra's … the exact upper constant": matches r:212. |
| r:436 | "no pair at or below h_τ (D12(c), (d))": (c) excludes below, (d) excludes the boundary. |
| r:52, r:533 (H1) | "C1 to C19 were recomputed in round 1, each by at least two reviewers other than its author": this is what R1 rulings §3 records. The fix-introduced items are named as awaiting this round. Accurate. |
| r:554–555 (C20, C21) | The rows describe D5(e) and m̃₄ as they stand in the body. |

---

## 4. Outside scope (not a claim)

- r:545 (C11), R1 text: "J = 4.075"; (10/3)^{7/6} = 4.0740. The values derived from it, 8.15 and 2.93×10⁵, are right.
- `unification.md` §3 still lists m:73 as "left unchanged"; §4 and §7 (A2) record that r:73 was changed. Record only.

---

## 5. Verdict

1. All 20 fixes are RESOLVED, and the four fix-introduced items (D12(a)(c)(d), D5(e) with Table 3, m̃₄, the γ₀ certificate with its Beta cells) are correct on hand recomputation.
2. Two fix-introduced claims, both trivial: F1 (four sixth-decimal digits at r:247) and F2 (three reused symbols). No certified entry, dagger, label or verdict changes.
3. **The document is ready for WD.** F1 and F2 can be applied as a close-out edit; neither needs another round.
