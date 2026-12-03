# T21-APPX-1 Round 2: fix record (Fable; blind)

**PRE-REVIEW.** Input: `rounds/R1/merged.tex` (518 lines, 20 pp) and `rounds/R1/rulings.md` (X1–X20; a55e537). Output: `fix_fable.tex` (556 lines), `fix_fable.pdf` (23 pp), this file. I did not open `fix_astra.*`. No interpreter was used; pdflatex only. Nothing is committed.

**Convention.** "m:N" is a line of R1 `merged.tex`; "f:N" is a line of `fix_fable.tex`. Every fix uses the ruled values and wording. The four fixes that add a proof or formula (X1, X2, X4, X12) are written in full and marked "fix-introduced" in the text. Values marked ‡ in the rulings are the judge's hand values; I copied them and did not replace them with my own.

No verdict changed in any of the 66 cells. No label was upgraded except where a fix rules it (X1, X2, X4, X9).

## 1. One row per fix

| Fix | Lines changed | What changed | New statements |
|---|---|---|---|
| **X1** level set of Prop. D12 | m:382→f:398; m:384→f:400–401; new f:407–414; m:391→f:416; m:66→f:66; m:115→f:115; m:400→f:425; m:457→f:495; m:489→f:527 | (a) gains the ruled sentence for Hσ₀ > limsup μ_n (δ, N₀, t_n = 1 before N₀ and v/(δ²n) after). (c) reads "for every k ≥ 1" and gains "(M) holds for every H > limsup μ_n, with C_H = max{v/δ², N₀^(1/(2r))}". (d) is new. The label gives the Gaussian example (μ_n = φ(z_τ){1/3 + 1/(8n) + 1/(24n²)}; μ̄ = μ₄ = 0.3672φ(z_τ) against h_τ = 0.3333φ(z_τ)) and item (i) reads "exactly H > h_τ/σ₀". "(the boundary point is OPEN)" is deleted there and in the OPEN list. Table 2 caption: "the infimum of the possible levels (not attained)". Sheet and optional sentence: "no level at or below". §5.2 item 3: "if and only if b(κ) > h_τ/σ₀"; coverage stated as b(κ) > h_τ/σ₀. | **Fix-introduced:** D12(a) second sentence; D12(c) last sentence; D12(d) [A, council claim A2]: on the designs P(Σ X_i > h_τ n) → 1/2, so (T)(h_τ/σ₀, t) fails for every null sequence and (M) fails at H = h_τ. Proofs in full at f:407–414 (Chebyshev with ε_n ≥ δ; m ∈ C¹ so \|μ_n − h_τ\| ≤ sup\|m′\|/(2n); continuous positive variances; bounded third moments; Lyapunov's CLT). |
| **X2** mixed-normal margins | new f:212–216 (statement), f:221–222 (proof); m:212→f:224; m:215→f:227; m:221–231→f:233–243; m:235→f:247; m:242→f:254; m:61→f:61; m:481→f:519; m:489→f:527; W2 f:504; W3 f:505 | Lemma D5(e) added. Table 3 mixed-normal columns replaced by the ruled entries: f̄ .164, .470, .565, .470, .164, .272†, .211†, .138, .110, .080†, .045† and f̲ .125, .410, .539, .410, .125, .217, .164, .103, .081, .057, .030 (printed entries unchanged in parentheses). Caption: exact f̄\* available, exact f̲\* not; dagger rule covers the mixed-normal f̄ column; 23 daggers. Exact f̄\* values and the lower bounds listed (ruled ‡ values). Remark D6, third paragraph, and the OPEN list rewritten as ruled. Remark 1 of §10: "mixed normal: f̄\* at u = 1; f̲\* not located". Sheet and D5 label carry the exact f̄\*. | **Fix-introduced:** Lemma D5(e) [A, council claim A1]: \|Φ(z_τ + √1.84 z) − Φ(z_τ)\| ≤ \|F_u(q + z) − τ\| ≤ \|Φ(z_τ + √2 z) − Φ(z_τ)\|, equality on the right at u = 1; f̄\* = {Φ(a) − Φ(a − √2L)}/L for a ≥ √2L, attained at u = 1, \|z\| = L; f̄\* = 1/√π at the median; f̲\* ≥ {Φ(a + √1.84L) − Φ(a)}/L. Proof in full (T_u = Φ⁻¹∘F_u with √1.84 ≤ T_u′ ≤ √2 by Lemma D4; symmetry of φ; convexity of Φ on (−∞, 0]). |
| **X3** fallback recursion | m:297→f:309–313; m:444→f:469; m:446→f:471; m:511→f:549 | P, T, h\*, D̃, C̃, G̃, Ẽ defined, with what each bounds; \|∂_uF\| ≤ 1, F_uu = 0; recursion written with m̃₁, m̃₂, m̃₃; median values h\* = 0.480771, m̃₁ = 2.07999, m̃₂ = 13.8252, m̃₃ = 230.58 ≤ 230.6. Same symbols in Table 7 and C15. | None (definitions of existing symbols). |
| **X4** mixed normal at k = 3 | m:445→f:470; new f:477–489; m:489→f:527 | Table 7, k = 3: "explicit value OPEN" → "the crude bound m̃₄ given below the table [A] (council claim A7; fix-introduced), no value tabulated; sharp value OPEN". "and an explicit one at k = 3" deleted from the OPEN list. | **Fix-introduced:** the fourth-derivative identity F_x q⁗ = −4(F_ux + F_xx q′)q‴ − 3F_xx q″² − 12F_uxx q′q″ − 6F_xxx q′²q″ − 4F_uxxx q′³ − F_xxxx q′⁴, derived term by term, with \|F_uxxx\| ≤ 2Ẽ and \|F_xxxx\| ≤ (T³ + 3T)P/ς⁴, and the bound m̃₄ as ruled. |
| **X5** exclusion cutoffs | m:120–123→f:120–123; m:128→f:128; m:398→f:423; m:507→f:545 | Table 2 last column 0.1329; 0.8865; 0.9996; 0.99990. §5.2 item 1: "above 1 for n < (2J)⁶ = 64(10/3)⁷ ≈ 2.93×10⁵" and "no level at or below φ(0)/0.45 = 0.88653… is possible". C11: 2.93×10⁵ and 0.8865. The sentence on "concentrates at 1" replaced by the ruled sentence (0.999625, 0.999906). | None. |
| **X6** σ_or(1000) | m:72→f:72; m:122→f:122; m:128→f:128; m:515→f:553 | σ_or(n) = φ(0){1/3 + 1/(8n) + 1/(24n²)}; σ_or(1000) = 0.133031 (0.1330306; `SF_SPEC.md:68` prints 0.133030, and the runner computes the formula); σ_or(4000) = 0.132993. "recomputed by hand here" removed. No other entry of that row changed. | None. |
| **X7** 804.3 → 804.4 | m:445→f:470; m:503→f:541 | As ruled. | None. |
| **X8** 7232.4 → 7232.3 | m:269→f:281; m:502→f:540 | As ruled. | None. |
| **X9** exact moments | m:375→f:391; m:505→f:543; m:489→f:527 | "K_G = … = 0.36084… ≤ 0.3609 at k = 2". "needs quadrature" and the OPEN item replaced by "decimal values away from the Gaussian median are not tabulated". C9: 0.34452, 0.36084, 0.36964, at most 0.3446, 0.3609, 0.3697. | The series A_p(t) = 2^(p/2) e^(−t²/2) π^(−1/2) Σ_j Γ(j + (p+1)/2)(2t²)^j/(2j)! [A, council claim A8], stated as ruled; K_X is a one-dimensional maximum. |
| **X10** non-coverage sentence | m:457→f:495 | The sentence replaced by the ruled text (fixed untruncated Gamma; mass below the rate-level penalty tends to one; meets neither condition at any level; Theorems 1 and 2 are fixed-scale; covered by none of Theorem 1, Theorem 2 and the learned-scale corollary). | None. |
| **X11** four close daggers | m:240→f:252; W3 f:505 | Remark D6: the ruled sentence with the six-digit values (0.078940, 0.890097, 0.710104, 0.39586). W3: "may be dropped" deleted. | None. |
| **X12** γ₀ = 0.31342 | m:171→f:171; m:185→f:185–189; rows f:236, f:238, f:240, f:241; m:235→f:247; m:242→f:254; W3 f:505 | γ₀ := 0.31342. The tangent certificate is replaced by the ruled one. Table 3, Beta f̲ at τ = 0.75, 0.90, 0.96, 0.97: 0.881, 0.514, 0.254, 0.200. Bounds 0.881017, 0.514063, 0.395821, 0.304475, 0.254146, 0.200041, 0.141313, 0.076387 listed. Remark D6: "for a Gaussian or Beta cell without a dagger the certified entry is the printed one". | **Fix-introduced:** the certificate. k(t) − γ₀t is convex; its derivative vanishes at Le^t = γ₀/(1 + γ₀) (t = 0.86974); the minimum is log(1 + γ₀) − γ₀ log{γ₀/(L(1 + γ₀))} = 0.272634 − 0.272594 = 4.1×10⁻⁵ > 0. |
| **X13** hand values | m:235→f:247; m:497→f:535; m:140→f:140; m:191→f:195 | (0.5907, 1.4185); (0.1747, 0.5659); Beta f̄\* at 0.75 = 5.6515; Φ(1.24485) = 0.89341. "Hand values" gains the sentence on entries within 10⁻⁴ of an extremum, with the list. D3 label: "(nearest rounding for the grid entries; the three analytic suprema are rounded up)". | None. |
| **X14** "two or more orders" | m:74→f:74 | Replaced by the ruled sentence (factor 34 to 1.6×10⁴ for the Beta addend; about 150 for the mixed-normal addend at the median; signal bounds differ by at most 3%). | None. |
| **X15** bounds against identities | m:300→f:316; m:63→f:63; m:297→f:309; m:484→f:522; m:386→f:403; W5 f:507 | c_B(τ) ≤ … (rounded up) in the Table 4 caption and on the sheet; c_M ≤ 1.52, 15.4, 217, 1075; "≈ 0.2245 and ≈ 0.1429"; "one may take v = …". W5 with 9.488 and 45.197. | None. |
| **X16** what suffices | m:400→f:425; m:401→f:426 | Both sentences as ruled. | None. |
| **X17** D₀ and b(κ) | m:86→f:86; m:400→f:425 | D₀ = B₁ + 4C_D C₁′ described as ruled; e^(−(H+η)n) → "e^(−(H+c)n) for some c > 0". The sentence on b(κ) and σ₀ added. | None. |
| **X18** notation | m:65→f:65; m:457→f:495; m:138→f:138 | H_M for the level of (M) on the sheet and in the summary paragraph. Notation sentence on κ, κ′ and k(t) added to §2. | None. |
| **X19** W1, W6, cutoffs | m:481→f:519; m:509→f:547; W1 f:503; W6 f:508 | "u < 0.827 and u < 0.442 (u < {11 − κ/(−log 0.9)}/10)". W1: "bounded and away from zero". W6 as ruled. | None. |
| **X20** two labels | m:124→f:124; new f:203 | Table 2 last row as ruled. Lemma D4: "PROVED; [F]". | None. |

## 2. Notes for WD after the fixes (rulings §4)

- **W1** (f:503): suggested wording ends "as long as b stays bounded and away from zero".
- **W2** (f:504): "confirmed by the council's recomputation"; the mixed-normal f̄ column is also a closed form (Lemma D5(e)); the mixed-normal f̲ column stays numerical.
- **W3** (f:505): all 19 Gaussian and Beta replacements are needed; the second list is deleted; the printed Beta f̲ at τ = 0.75, 0.90, 0.96, 0.97 stay; four mixed-normal f̄ replacements added (0.271 → 0.272, 0.210 → 0.211, 0.079 → 0.080, 0.044 → 0.045); "Mixed-normal f̲ entries stay as numerical estimates; three are certified admissible (0.125, 0.081, 0.057)".
- **W5** (f:507): 9.488 (τ = 0.05) to 45.197 (τ = 0.50).
- **W6** (f:508): the ruled sentence with u > 0.985, 0.960, 0.900.
- **W8** (f:510, f:492): one sentence added, "The optional sentence of that paragraph no longer needs to wait"; the introduction of §8 says the same instead of "should wait for the council". The paragraph itself takes X1, X10 and X18.
- **W4, W7, W9:** unchanged.

## 3. Two edits that are not a numbered line of a fix

1. **f:52, one identification sentence in the header:** "Round 2 fix copy (Fable): …". It says what the file is. The title is unchanged.
2. **f:492, the introduction of §8:** "should wait for the council" → "no longer needs to wait (W8)". This is the W8 ruling; the rulings give no line for it.

If either counts as out of scope, both can be reverted without touching anything else.

## 4. Left unchanged on purpose, and flagged

The rulings list the lines each fix may touch. These lines now disagree with a fixed line, but no fix names them, so I left them.

| Line | Stale content | Fix it disagrees with |
|---|---|---|
| f:536 (C2) | "the tangent certificate γ₀ = 0.313 (e^0.87 = 2.386911)" | X12: the certificate is now the minimum at Le^t = γ₀/(1 + γ₀) with γ₀ = 0.31342. |
| f:553 (C19) | "mixed-normal m₃ = 230.6" and "from K_G = 0.3608" | X3 (m̃₃) and X9 (0.36084… ≤ 0.3609). |
| f:541 (C7) | "the limit range 9.49 to 45.20" | X15 and W5 (9.488 to 45.197). |
| f:537 (C3) | "the nine products with g₋, g₊" as the mixed-normal check | X2: the table now uses D5(e). |
| f:252 (Remark D6, second paragraph) | "those columns can be stated as analytic once the council has recomputed them"; "mark every Gaussian or Beta cell" | W2 ("confirmed by the council's recomputation"); X2 (the dagger rule also covers the mixed-normal f̄ column). |
| f:73 (sheet, conflict 2) and f:144 (§3 opening) | "every other printed entry is a numerical estimate"; "tight bounds for the mixture" | X2: the mixed-normal f̄ column is exact. |
| f:436 (label of Corollary D13) | "with no pair below h_τ" | X1: no pair at or below h_τ. Still true as written. |
| Table 6 (f:438–452) | column header H for the level of (M) | X18 names only the sheet and the summary paragraph. |
| f:63 (sheet) | "every n" | Rulings §6: not ruled (Lemma D8 says n > 3). |

## 5. Edits owed to `rounds/R1/unification.md`

I may write only my own files, so the ruled u: edits are recorded here for the merge.

- **u:3:** the page count is stale (rulings, F11). R1 `merged.pdf` has 20 pp; this fix copy has 23 pp.
- **u:11, u:38 (X6):** σ_or(1000) = 0.133031.
- **u:13 (X14):** replace "larger by two or more orders" by the ruled sentence.
- **u:51 (X8):** 7232.3. **u:52 (X7):** 804.4. **u:54 (X9):** 0.34452, 0.36084, 0.36964, at most 0.3446, 0.3609, 0.3697.
- **u:56 (X5):** 2.93×10⁵ and 0.8865. **u:58 (X19):** u < 0.827 and u < 0.442. **u:60 (X3):** m̃₁, m̃₂, m̃₃ with D̃, C̃, G̃, Ẽ.
- **u:68 (X1, X2, X4, X9), "Open after the merge":** a sharp certified mixed-normal addend to V\* at k = 2; the admissible side of the printed mixed-normal f̲ at τ = 0.25/0.75, 0.50, 0.90, 0.93, 0.96, 0.99; a sharp mixed-normal addend at k = 3. No longer open: the boundary level (it fails), the printed mixed-normal f̄ (decided), the exact moments (defined, not tabulated), an explicit k = 3 bound.

## 6. For the round-2 council: the fix-introduced items

1. **X1, D12(a) second sentence and (c) last sentence** (f:398, f:400, proof f:408): the Chebyshev step with ε_n ≥ δ; t_n = 1 before N₀; C_H = max{v/δ², N₀^(1/(2r))}.
2. **X1, D12(d)** (f:401, proof f:410–414): m ∈ C¹[0,1] in the three families; the Riemann-sum error sup\|m′\|/(2n); continuity and positivity of the variance; the third-moment bound 8E\|Z_i\|³; the Lyapunov ratio; the limit 1/2. The example values 0.3672 and 0.14649.
3. **X2, Lemma D5(e)** (f:212–216, proof f:222): the comparison through T_u; equality at u = 1; the two extremal chords; the nine exact f̄\* values and the nine lower bounds (the judge's ‡ values, copied); the eleven Table 3 rows; 23 daggers.
4. **X4, the bound m̃₄** (f:477–489): the four differentiations; the bounds on F_uxxx and F_xxxx.
5. **X12, the certificate for γ₀ = 0.31342** (f:185–189): the stationary point, 0.272634, 0.272594, the margin 4.1×10⁻⁵; the four Beta cells 0.881, 0.514, 0.254, 0.200 and the eight bounds.

My own hand checks of the ruled ‡ values were spot checks only (f̄\* at a_τ = 0.25 and 0.01; the lower bound at the median and at 0.01; 0.272634 and 0.272594; 0.886538; 0.999625 and 0.999906; μ₄). They agree with the rulings to the digits a five-place table gives. They are not a recomputation.
