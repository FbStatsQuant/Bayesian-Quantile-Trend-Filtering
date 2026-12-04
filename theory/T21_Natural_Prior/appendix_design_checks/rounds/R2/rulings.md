# T21-APPX-1 Round 2 — judge rulings (fix round; owner rule T23)

**Judge:** independent. I wrote none of the documents or reviews below. An earlier run of this judge was cancelled before it wrote anything; this file starts fresh.
**Ruled on:** `rounds/R2/merged.tex` (558 lines, 23 pp; last changed at dd5e3a8; repo at efa339f) with `unification.md`, `MERGE_NOTES.md` and `sweep.md`, against `rounds/R1/rulings.md` (X1–X20) and the three R2 council reviews (`council_fable.md`, `council_neon.md`, `council_astra.md`).
**Checked against:** `PHASE_A_FINAL.tex` (l.160–179 `def:Lambda`, l.198–199 `def:T`, l.364, l.399).
**Scope (JUDGE_BRIEF, "Round 2 onward").** I rule only on council claims and add none. Every claim filed in R2 is labelled fix-introduced and sits on a line of unification §4, so each is ruled normally. No claim is OUT OF SCOPE.
**Method.** Every numerical claim was recomputed by hand (Hermite/Taylor expansion of Φ to nine terms; logarithms and exponentials by series). No interpreter was run. Nothing was committed. "r:N" is a line of R2 `merged.tex`.
**IDs.** The R2 claim IDs are F1, F2 (Fable), N1 (Neon) and A1–A4 (Astra). They are not the R1 claims with the same letters; where an R1 claim is meant it is written "R1 A2".

**Result in one paragraph.** X1–X20 are all resolved: each fix is in the text as ordered, and the four fix-introduced proofs and formulas (D12(a), (c), (d); D5(e) with Table 3; m̃₄; the γ₀ certificate) are correct. The council filed seven claims on five distinct points. All five hold, and all five are trivial: five sixth-decimal digits, one bound rounded inward, one over-strong word, one cutoff rounded the wrong way, and two reused symbols. Four of the five are slips in the R1 judge's own ordered values and wording, which the merge applied verbatim. No verdict, certified entry, dagger, label or proof changes. **No further round is needed.** The document is ready after one close-out pass that applies K1–K6 below verbatim.

---

## 1. Rulings on the council claims

| ID | Ruling | One-line reason |
|---|---|---|
| F1 · N1 · A1 (r:247; Astra files it under X2) | **SUBSTANTIATED** (trivial; display) | Five of the nine six-place mixed-normal lower bounds are off in the last digit. My values (Section 4.1): 0.5394967, 0.1250293, 0.1037493, 0.0571595, 0.0309166 against the printed 0.539499, 0.125030, 0.103750, 0.057160, 0.030916. The other four are right. Fable lists four slips, Neon and Astra five; the fifth (a_τ = .01) is a truncation where the list says "approximately". Same kind as R1 F3 · A5b. No certified entry moves; the smallest admissibility margin is 2.9×10⁻⁵ (τ = 0.05/0.95). → K1 |
| A2 (r:252; under X11) | **SUBSTANTIATED** (trivial; rounding direction) | "In four daggered cells the gap is at most 0.00014" is false for Beta f̲ at τ = 0.93. I get f̲* = 0.3958592 and a gap of 0.0001408; certified by hand, the gap lies in (0.0001407, 0.0001463). The R1 ruling took 0.396 − 0.39586 with the rounded value. An inward-rounded bound, as in R1 X5, X7, X8. All four daggers stand. → K2 |
| A3 (r:425; under X17) | **SUBSTANTIATED** (trivial; one word) | "For a prior stated in raw units b(κ) itself changes with σ₀" is too strong. Astra's example checks against Phase A l.160, l.364: a raw prior with mass e^{−cn} at 1 and the rest at 2ℓ_n has p_n = e^{−cn} for every fixed σ₀ in [1, 2] and large n, so b(κ) = c on that whole interval, with the window Λ1 at κ′ = 4κ. The sentence concerns the lower-tail condition, the critical item. The strict coverage criterion is unaffected. → K3 |
| A4 (r:508, W6; under X19) | **SUBSTANTIATED** (trivial; rounding direction) | The upper-end distance (1 − τ)^{1/b} is below L exactly for u > {11 + log₁₀(1 − τ)}/10 = 0.984510, 0.960206, 0.9 at τ = 0.93, 0.96, 0.99. "u > 0.960" includes design points that do not cross (for example u = 15361/16000 = 0.9600625). Same kind as R1 A9b. W6 goes to WD. → K4 |
| F2a (r:410: s²(u)) | **SUBSTANTIATED** (trivial; notation) | The new proof of D12(d) defines s²(u) as the variance of the check loss and, in the next sentence, writes the Gaussian mean as s(u)φ(z_τ) with s(u) = (1 + u²)/4 (r:98). s² then reads as the square of the noise scale, which is a different function. Same kind as R1 N1 · A7a. → K5 |
| F2b (r:398, 400, 408: δ) | **SUBSTANTIATED** (trivial; notation) | D12(a) and (c) introduce δ as the half-gap; five lines later the same proposition (r:403, and r:410 in the proof) uses δ = 0.2, the mixture half-separation, in a formula that is evaluated to numbers. → K5 |
| F2c (r:222: c) | **NITPICK** | In the proof of Lemma D5, c = δ/ς² = 0.4 is bound inside part (a) and "let c be √1.84 or √2" inside part (e). Each use is declared where it is used and no formula mixes them. A rename is optional. |

Astra marks X2, X11, X17 and X19 "NOT RESOLVED" on the strength of A1–A4. The claims are upheld; the status of those four fixes is ruled in Section 2.

---

## 2. Status of X1–X20

"Resolved" means the fix is in R2 `merged.tex` as R1 ordered it and I checked it there. Four fixes carry a slip that R1's own ordered text introduced; they are resolved as ordered and corrected at close-out.

| Fix | Status | Checked (r:) |
|---|---|---|
| X1 | **Resolved** | 66, 115, 398–401, 408–414, 416, 425, 436, 495, 527, 545. Proofs of (a), (c), (d) re-derived (Section 4.4). Notation: K5. |
| X2 | **Resolved**; close-out K1 | 61, 212–216, 222, 224, 227, 233–243, 247, 252, 254, 519, 527. D5(e) re-derived; 22 cells and 23 daggers checked. |
| X3 | **Resolved** | 309–313, 469, 471, 549. h_* = 0.480771, m̃₁ = 2.07999, m̃₂ = 13.8252, m̃₃ = 230.58 recomputed. |
| X4 | **Resolved** | 470, 477–488, 527, 555. Identity and coefficients re-derived (Section 4.5). |
| X5 | **Resolved** | 120–123, 128, 423, 545. |
| X6 | **Resolved** | 72, 122, 128, 553. |
| X7 | **Resolved** | 470, 541. |
| X8 | **Resolved** | 281, 540. |
| X9 | **Resolved** | 391, 527, 543. |
| X10 | **Resolved** | 495, verbatim. |
| X11 | **Resolved**; close-out K2 | 252, 505. The four daggers stand. |
| X12 | **Resolved** | 140, 171, 185–189, 236–241, 247, 254, 505, 536. Certificate and the four cells recomputed (Section 4.3). |
| X13 | **Resolved** | 140, 195, 247, 535. |
| X14 | **Resolved** | 74, verbatim. |
| X15 | **Resolved** | 63, 309, 316, 403, 507, 522. |
| X16 | **Resolved** | 425, 426, verbatim. |
| X17 | **Resolved**; close-out K3 | 86, 425. "Definition 1 (`def:Lambda`)" is right: it is the first item on Phase A's shared counter (l.162), and D₀ is at l.173. The R1 ruling's "Definition 2" was a slip; MERGE_NOTES item 1 corrected it. |
| X18 | **Resolved** | 65, 138, 495. |
| X19 | **Resolved**; close-out K4 | 503, 508, 519, 547. |
| X20 | **Resolved** | 124, 203. |

**20 of 20 resolved.** K1–K4 correct slips of the R1 ordered text; K5 is notation in the new proofs.

---

## 3. Fixes required (exact; apply verbatim at close-out)

**Every fix below is TRIVIAL.** None changes a verdict, a certified entry, a dagger, a label or a proof step. No fix is non-trivial, so no further round is required.

**K1 (F1 · N1 · A1). r:247, the mixed-normal lower-bound list.** Replace
`$0.539499$, $0.410691$, $0.217875$, $0.164578$, $0.125030$, $0.103750$, $0.081230$, $0.057160$, $0.030916$`
by
`$0.539497$, $0.410691$, $0.217875$, $0.164578$, $0.125029$, $0.103749$, $0.081230$, $0.057159$, $0.030917$`.
Five values change (a_τ = .50, .05, .04, .02, .01). They are nearest six-place values, in keeping with "approximately". Nothing else on the line changes. Table 3, r:140 (0.12503 ≥ 0.125) and every verdict stay.

**K2 (A2). r:252.** Replace `the gap is at most $0.00014$` by `the gap is at most $0.00015$`. The rest of the sentence stays, including "(0.39586 < 0.396)".

**K3 (A3). r:425.** Replace `$b(\kappa)$ itself changes with $\sigma_0$` by `$b(\kappa)$ itself can depend on $\sigma_0$`.

**K4 (A4). r:508, W6.** Replace
`($u>0.985$, $0.960$, $0.900$ at $\tau=0.93$, $0.96$, $0.99$)`
by
`($u>0.985$, $0.961$, $0.900$ at $\tau=0.93$, $0.96$, $0.99$; cutoffs rounded up, exactly $u>\{11+\log_{10}(1-\tau)\}/10$)`.

**K5 (F2a, F2b). Notation in Proposition D12.** Neither ν nor ε₀ occurs elsewhere in the file.
- **r:410:** replace the four occurrences of `s^2` by `\nu`: `$s^2(u)=\mathrm{Var}…` → `$\nu(u)=\mathrm{Var}…`; `so $s^2$ is continuous` → `so $\nu$ is continuous`; `\sum_{i\le n}s^2(u_i)` → `\sum_{i\le n}\nu(u_i)`; `\int_0^1s^2>0` → `\int_0^1\nu>0`. Keep `$s(u)\varphi(\zt)$`.
- **r:398, r:400, r:408:** replace every `\delta` by `\epsilon_0` (3, 2 and 4 occurrences; 9 in all). Do not touch `\delta` at r:403 or r:410, where it is the mixture half-separation.

**K6. Status pass (sign-off; MERGE_NOTES item 5).** Replace the pre-review wording with the final labels of Section 5:

| Line | Was | Now |
|---|---|---|
| r:49 | "Round 2, merged" | head's choice (editorial), for example "final, after Round 2" |
| r:52 | `\textbf{PRE-REVIEW} for round~2: the items C1 to C19 … await the round-2 council.` | `\textbf{COUNCIL-CHECKED} (rounds 1 and 2; judge sign-off in \tl{rounds/R2/rulings.md}): the items C1 to C19 of Section~\ref{sec:check} were recomputed in round~1 (\tl{rounds/R1/rulings.md}, Section~3), and the fix-introduced items (X1, X2, X4, X12, C20, C21 and the stale-restatement updates listed in \tl{rounds/R2/unification.md}) in round~2.` |
| r:52 | `Labels \PROVED\ / \COND\ / \OPEN\ / \FALSE\ are pre-review.` | `Labels \PROVED\ / \COND\ / \OPEN\ / \FALSE\ are final for this note; \PROVED\ means proved and council-checked.` |
| r:55 | `(\PROVED, pre-review)` | `(\PROVED; council-checked R1/R2)` |
| r:224 | `Part (e): \PROVED, pre-review;` | `Part (e): \PROVED\ (council-checked R2);` |
| r:227 | `Label of every certified entry: \PROVED, pre-review.` | `Label of every certified entry: \PROVED\ (council-checked R1; the mixed-normal columns and the four Beta $\fl$ cells of X12, R2). The printed entries in parentheses are numerical estimates, except those marked $^a$.` |
| r:347, r:504, r:509 | `(pre-review)` | `(council-checked R1)` |
| r:362, r:439 | `Every entry \PROVED, pre-review.` | `Every entry \PROVED\ (council-checked R1).` |
| r:469 | `\PROVED, pre-review.` | `\PROVED\ (council-checked R1).` |
| r:470 | `\PROVED, pre-review.` | `\PROVED\ (council-checked R1; the bound $\tilde m_4$, R2).` |
| r:492 | `uses a single-proposer result and should wait for the council.` | `uses a single-proposer result (Proposition~\ref{prop:sharp}); the council checked it in rounds 1 and 2, and it may be used.` |
| r:527 | `\PROVED\ (pre-review):` | `\PROVED\ (council-checked R1/R2):` |
| r:533 | `The fix-introduced items (X1, X2, X4, X12, and the stale-restatement updates) await the round-2 council.` | `The fix-introduced items (X1, X2, X4, X12, C20, C21 and the stale-restatement updates) were recomputed in round~2 by all three reviewers (\tl{rounds/R2/rulings.md}, Section~4).` |

The "fix-introduced" tags may stay as provenance. If the r:52 change moves the summary sheet off one page, shorten the editorial sentence that follows it; no content depends on it.

**Record.** K1, K2 and K4 supersede the corresponding values and wording in `rounds/R1/rulings.md` (X2 ‡ list, X11, Section 4 W6), and K3 supersedes the X17 sentence. The R1 file is a record and is not edited.

---

## 4. Recomputation (by hand)

### 4.1 The nine mixed-normal lower bounds, 10{Φ(a + e) − Φ(a)}, e = √1.84/10 = 0.13564660

Expansion in Hermite polynomials about a = \|z_τ\|, to nine terms; φ(a) from the exponential series.

| a_τ | φ(a) | Mine | Printed r:247 | After K1 | Certified f̲ (printed) |
|---|---|---|---|---|---|
| .50 | 0.39894228 | 0.5394967 | 0.539499 | **0.539497** | .539 (.540) |
| .25 | 0.31777657 | 0.4106909 | 0.410691 | 0.410691 | .410 (.411) |
| .10 | 0.17549833 | 0.2178750 | 0.217875 | 0.217875 | .217 (.218) |
| .07 | 0.13426791 | 0.1645781 | 0.164578 | 0.164578 | .164 (.165) |
| .05 | 0.10313564 | 0.1250293 | 0.125030 | **0.125029** | .125 (.125) |
| .04 | 0.08617377 | 0.1037493 | 0.103750 | **0.103749** | .103 (.104) |
| .03 | 0.06804195 | 0.0812302 | 0.081230 | 0.081230 | .081 (.081) |
| .02 | 0.04841814 | 0.0571595 | 0.057160 | **0.057159** | .057 (.057) |
| .01 | 0.02665214 | 0.0309166 | 0.030916 | **0.030917** | .030 (.031) |

- The median has a second check: 10φ(0)(e − e³/6 + e⁵/40 − e⁷/336) = 3.9894228 × 0.13523176 = 0.5394967.
- Printed f̲ admissible at τ = 0.05/0.95, 0.97, 0.98 (bound at or above the printed entry). At the other six levels the bound is below the printed entry, so that side stays OPEN. Unchanged from the text.
- Upper column, one spot check: f̄* at a_τ = .25 is 0.469931 ≤ 0.470.

### 4.2 The gap at Beta f̲, τ = 0.93 (A2)

- 0.07^{γ₀} = exp(−0.8334653) = 0.4345409, so the γ₀ bound is 0.7 × 0.5654591 = 0.3958214.
- From the certificate, γ ≤ k(t₀)/t₀ = γ₀ + 0.00004066/0.8697395 = 0.3134667. The slope of 0.7(1 − 0.07^g) is 0.80889 there. So f̲* ≤ 0.3958214 + 0.80889 × 0.0000467 = 0.3958592, and the gap is at least 0.0001407.
- The same certificate at γ₁ = 0.31346 has minimum 0.2726649 − 0.2726590 = 5.9×10⁻⁶ > 0, so γ ≥ 0.31346 and f̲* ≥ 0.3958214 + 0.00004 × 0.8088 = 0.3958537. The gap is at most 0.0001463 < 0.00015.
- The other three gaps are 0.000060, 0.000097, 0.000104. K2's "at most 0.00015" holds for all four.

### 4.3 The γ₀ certificate and the four Beta cells (X12)

- log(1.31342) = 0.2623643 + 0.0102702 = 0.2726344. t₀ = log 3.1342 − log 1.31342 = 1.1423740 − 0.2726344 = 0.8697395. γ₀t₀ = 0.2725938. Minimum 4.07×10⁻⁵ > 0. The printed operands and "≈ 4.1×10⁻⁵" are right.
- 10(1 − τ){1 − (1 − τ)^{γ₀}} at τ = 0.75, 0.90, 0.96, 0.97: 0.8810167, 0.5140630, 0.2541462, 0.2000413. Each is at or above the certified and printed entry (.881, .514, .254, .200); margins 1.7×10⁻⁵, 6.3×10⁻⁵, 1.5×10⁻⁴, 4.1×10⁻⁵.

### 4.4 Proposition D12(a), (c), (d) and Lemma D5(e) (X1, X2)

- **(a), second sentence.** For n ≥ N₀, Hσ₀ − μ_n ≥ 2δ − δ = δ; Chebyshev gives v/(δ²n). Phase A Definition 3 (`def:T`, l.199) takes t_n in [0, ∞) with t_n → 0, so t_n = 1 on the initial segment is admitted.
- **(c), last sentence.** n⁻¹ ≤ n^{−1/(2r)} for n ≥ N₀; C_H n^{−1/(2r)} ≥ (N₀/n)^{1/(2r)} > 1 for n < N₀.
- **(d).** Right-endpoint Riemann error sup\|m′\|/(2n); s² continuous and positive on [0, 1], so B_n² ~ n v_*; E\|X − EX\|³ ≤ 8E\|Z\|³; Lyapunov ratio O(n^{−1/2}); threshold shift → 0; limit ½. Each step checks. So the levels are exactly H > h_τ/σ₀.
- **Example.** μ₄/φ(z_τ) = 1/3 + 1/32 + 1/384 = 47/128 = 0.3671875; at the median 0.146487 against 0.132981.
- **D5(e).** T_u = Φ⁻¹∘F_u has T_u′ = f_u/h(F_u) in [√1.84, √2] by Lemma D4, with T₁′ ≡ √2. The comparison holds for either sign of z. Convexity of Φ on (−∞, 0] gives the lower chord at z = −L and, for a ≥ √2L, the upper chord at z = L, which is a chord of F₁. At a = 0 the upper constant is the limit 1/√π.
- **Table 3.** The 22 mixed-normal cells are the values of Section 4.1 (and the f̄* list) rounded outward. Daggers: Gaussian 9 + 4, Beta 2 + 4, mixed-normal f̄ 4, in all 23.

### 4.5 The bound m̃₄ (X4)

Differentiating the third identity with F_uu = 0: the q‴ terms collect to 4(F_ux + F_xx q′); F_uxx q′q″ has 3 + 3 + 6 = 12; F_xxx q′²q″ has 3 + 3 = 6; F_xx q″² has 3; F_uxxx q′³ has 3 + 1 = 4; F_xxxx q′⁴ has 1. With \|F_uxxx\| ≤ 2Ẽ and \|F_xxxx\| ≤ (T³ + 3T)P/ς⁴ this is the display at r:486.

### 4.6 The W6 cutoffs (A4)

(1 − τ)^{1/b} < 0.1 ⇔ b < −log₁₀(1 − τ) ⇔ u > {11 + log₁₀(1 − τ)}/10. log₁₀ 0.07 = −1.154902, log₁₀ 0.04 = −1.397940, log₁₀ 0.01 = −2: cutoffs 0.984510, 0.960206, 0.9.

### 4.7 Recompute status, C1–C21

| Item | Author | Recomputed by | Status |
|---|---|---|---|
| C1–C19 | F, A, FA, mg | R1: at least two reviewers other than the author on every row (R1 rulings, Section 3) | **Stand**, with X1–X20 applied. R2 changed no R1 verdict. |
| C2, addition: the convex-minimum certificate for γ₀ and the eight Beta bounds (X12) | Fable claim R1 F2; certificate form R1 A5; values by the R1 judge | Fable, Neon, Astra; this judge | **Stands.** |
| C11, addition: D12(a) second sentence, (c) last sentence, (d) (X1) | (a), (c): R1 judge's wording; (d): Astra, R1 A2 | Fable, Neon, Astra; this judge | **Stands.** Notation: K5. |
| C20: Lemma D5(e), the nine f̄*, the nine lower bounds, the mixed-normal columns, 23 daggers (X2) | Astra, R1 A1; decimals by the R1 judge | Fable, Neon, Astra; this judge | **Stands**, after K1. |
| C21: the bound m̃₄ (X4) | Astra, R1 A7 | Fable, Neon, Astra; this judge | **Stands.** |
| The seven stale restatements (unification §3) and the H1 status lines | merge | Fable, Neon, Astra | **Consistent.** r:252 takes K2. |

**The C1–C21 recompute status is complete.** Every row has been recomputed by at least two reviewers other than its author.

---

## 5. Final status labels

These replace "PROVED, pre-review" (K6).

| Entry family | Final label |
|---|---|
| All four assumptions in all 66 cells (summary sheet) | **PROVED (council-checked R1/R2)** |
| Table 2: scale conventions and worked constants | **PROVED (council-checked R1)** |
| Table 3: elementary constants (Lemma D1) | **PROVED (council-checked R1)** |
| Table 3: certified Gaussian and Beta f̲, f̄ (Lemmas D2, D3) | **PROVED (council-checked R1; the γ₀ certificate and the Beta f̲ cells at τ = 0.75, 0.90, 0.96, 0.97, R2)** |
| Table 3: certified mixed-normal f̲ (a bound) and f̄ (exact, rounded up) (Lemma D5(e)) | **PROVED (council-checked R2)** |
| Table 3: printed entries in parentheses | **numerical estimate** (the paper's grid); entries marked ᵃ are analytic, **PROVED, EXISTING** |
| Table 3: the 23 daggered printed entries, read as admissible constants | **FALSE (council-checked: 19 in R1, 4 in R2)** |
| Table 3: printed mixed-normal f̲ at τ = 0.05/0.95, 0.97, 0.98 | **admissible: PROVED (council-checked R2)** |
| Table 3: printed mixed-normal f̲ at τ = 0.25/0.75, 0.50, 0.90, 0.93, 0.96, 0.99 | admissible side **OPEN** |
| Unit-scale form (Lemma D7) | **PROVED (council-checked R1); EXISTING** as a statement |
| Table 4: V* ≤ V̄ at k = 2, every n > 3, all 66 cells | **PROVED (council-checked R1)**; the mixed-normal addend is crude and its sharp value is **OPEN**; printed values are **numerical estimates** |
| Table 5: (T)(H, t), primary pairs and the two alternatives | **PROVED (council-checked R1)**; Prop. D12(a) second sentence and (d), **R2** |
| Table 6: (M), primary pairs and alternatives | **PROVED (council-checked R1)**; Prop. D12(c) last sentence and (d), **R2** |
| The level set: (T) holds with some null sequence exactly for H > h_τ/σ₀ | **PROVED (council-checked R2)** |
| Exact moments K_G, K_X | formulas **PROVED (council-checked R1)**; K_G = 0.36084… ≤ 0.3609 at the Gaussian median, k = 2, is a checked hand value; other decimals **not tabulated** |
| Table 7, k = 1 and k = 3 | **PROVED (council-checked R1; the bound m̃₄, R2)**; no m̃₄ value tabulated; sharp mixed-normal value at k = 3 **OPEN** |
| Table 7, k = 0 | **informational only** (outside the theorems' scope) |
| Coverage of a design by a prior with a finite exponent, b(κ) > h_τ/σ₀ | **COND** |
| W1: "Assumption B would fail for a design that reaches b < 1" | **FALSE (council-checked R1)** |
| Contraction with σ learned and a prior without the support condition (the paper's configuration) | **OPEN; EXISTING** (T-11, O2) |

---

## 6. Sign-off

**Is the document ready? Yes.** T21-APPX-1 is ready for WD once the close-out pass applies K1–K6 verbatim. All six are trivial and need no council check; a statement sweep of the changed lines is enough. **No Round 3.**

**What stands.** All 66-cell verdicts: A and B, V* ≤ V̄, (T)(H, t) and (M) hold on every design. Every certified entry of Tables 3–6, all 23 daggers, and the open half-line of levels above h_τ/σ₀.

**Stays OPEN:**
1. A sharp certified mixed-normal addend to V* at k = 2. Certified: at most 1.52 at the median and 1075 over the levels; numerical estimate 0.17 to 1.22. It needs an enclosure, which is compute.
2. The admissible side of the printed mixed-normal lower margins at τ = 0.25/0.75, 0.50, 0.90, 0.93, 0.96, 0.99. The certified bound is one printed unit below each.
3. A sharp mixed-normal addend at k = 3 (supplemental; the crude bound m̃₄ is proved, no value tabulated).
4. EXISTING and unchanged: contraction with σ learned and a prior without the support condition (T-11, O2).

**Not OPEN, by design:** decimals of K_G, K_X away from the Gaussian median (not tabulated); coverage by a finite-exponent prior (COND).

**Recompute status:** C1–C21 complete (Section 4.7).

---

## 7. Not ruled (outside scope)

- Fable's note 1: r:545 (C11, R1 text) prints "J = 4.075"; (10/3)^{7/6} = 4.0740. The values derived from it, 8.15 and 2.93×10⁵, are right.
- Fable's note 2: `unification.md` §3 still lists m:73 as left unchanged, while §4 and §7 record the change at r:73. Record only.

---

## 8. Tally

- **By claim ID (7: F1, F2, N1, A1, A2, A3, A4):** 7 SUBSTANTIATED (F2 in part), 0 NITPICK, 0 OUT OF SCOPE.
- **By ruling row (7):** 6 SUBSTANTIATED, 1 NITPICK (F2c), 0 OUT OF SCOPE.
- **Distinct points upheld:** 5 (r:247 digits; r:252 bound; r:425 wording; r:508 cutoff; D12 notation).
- **Severity:** all trivial. None changes a verdict, a certified entry, a dagger, a label or a proof.
- **X1–X20:** 20 of 20 resolved; four take a close-out correction to R1's own ordered text (X2, X11, X17, X19).
- **Fixes:** 6 (K1–K5 from claims; K6 the status pass). Non-trivial: 0.
