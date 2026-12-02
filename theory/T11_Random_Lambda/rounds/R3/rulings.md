# T-11 · Round R3 · Judge's rulings (Fable, standing judge)

- **Text ruled on:** the frozen copy `rounds/R3/base/WRITEUP_52474ba.tex`. All line numbers refer to it. The live `WRITEUP.tex` was not used.
- **Reviews:** `review_fable.md` (F1–F3), `review_neon.md` (no claims), `review_astra.md` (A1–A7). 10 claims.
- **Known lists:** R0 F1–F18; my R1 and R2 rulings; HQ N1–N9 and S1–S5.
- **How I checked:** each claim against the base text and the proofs it touches, by hand. No interpreter was run (no R, no Python). LaTeX was not needed.

**The test I applied to Astra's A1–A4** (the head's note). A further result that the text could add is not a defect. It is substantiated only where a sentence of the text says something that the result contradicts. A sentence of the form "X is not proved here" is a record of the note and is not contradicted by a new proof. A sentence of the form "there is no X" is.

**What I did not check.**
- A4's argument: I read it against the proof of prop:B (1843–1855) and the proof of thm:AL and found it plausible, but I did not verify it line by line. A2 and A3 I checked at the level of each step. None of the three is needed for a ruling.
- The new proof of lem:grow(c) (980–1006) I read in full. It is the argument I checked in R2, written out, and I found nothing wrong. All three reviewers verified it independently.

---

## 1. Rulings

| ID | Ruling | One-line reason |
|---|---|---|
| F1 | **SUBSTANTIATED** (minor) | R2 Fix 11 is not carried to two places. l.1394 keeps "n^{−2r/(2r+1)} on W^{r,2}, exactly (under ALD)" and l.1494 keeps "the latter exactly under exact ALD without a floor". thm:V1 gives an upper bound only, and l.1492, two lines above, says "this is not a statement that the rate is exact". The known item's fix fails at these two places. |
| F2 | **SUBSTANTIATED** (minor) | l.126 sits under the heading "any prior with L1 and L2" and says a polynomial truth gets n^{−p} for every p < 1; l.1467 says it with no prior named. The remark they cite (615) is for the beta-prime prior only, is not written out and has no label. The broader reading is false inside this document: Gg has L1 and L2 on the working row, and lem:grow(c) gives it no rate faster than n^{−1+1/(2r)} at polynomial truths. It is in the answer to Q2. |
| F3 | NITPICK | Holds: the refined first threshold of lem:den is (2.09×10⁴)^{12/13} ≈ 9.7×10³, not "about 2×10⁴" (1155); 2.09×10⁴ is the bound on n^{13/12} before the root is taken. My R2 ruling had "n ≳ 10⁴", and the head's check agrees. Nothing depends on it: "Both stay above the plan's grid" stays true, and the localization rows carry the conclusion. Correct the figure (§3, note 1). |
| A1 | **SUBSTANTIATED** (minor) | l.1236 says "Under A and B alone there is still no lower bound for it". The note's own results give one at every fixed scale for a linear shape (checked in §2, Fix 3): prop:B applies to the part of the prior above ρ_n/2, and the part below has posterior mass e^{−cn}. The sentence asserts that no bound exists, and that is contradicted. Only the sentence must change; adding the corollary is optional. |
| A2 | NITPICK (advisory extension) | A further result, not a defect. "Nothing is proved for any of the four" (1074) and "Nothing proved" (1031) are records of the note and stay true. The argument checks step by step (§3, note 3), and it may matter for G1/G2. |
| A3 | NITPICK (advisory extension) | A further result, not a defect. Astra agrees that thm:V2p "correctly excludes G"; l.1075 says exactly that. The argument checks step by step (§3, note 4). |
| A4 | NITPICK (advisory extension) | A further result, not a defect. Lines 1029, 1186, 1200 and 1233 all say "is not proved", which stays true of the note. Plausible; not verified line by line (§3, note 5). |
| A5 | NITPICK | Both halves hold and neither is material. At the printed cutoff the omitted term 8C_sb/(σ₀κn) equals 8^{−3/4}·C_sb^{−1/4}·(σ₀κ)^{3/4}, about 5×10⁻⁵·C_sb^{−1/4}, so the exact threshold differs from the printed one by that relative amount. The ranking paragraph compares table entries, says that C_sb is not evaluated and that the localization entry is a lower bound, and concludes "either way". Astra agrees the conclusion survives. |
| A6 | NITPICK | Holds as a point of attribution. "No feasible n separates" (136, 1202, 1203) is a planning judgment with no calculation behind it here. It gives the reason why no check is planned; it predicts no slope, and the status "proof only" and every label stand. One clause of attribution is enough (§3, note 2). |
| A7 | NITPICK | Holds: on VS at n = 250 the oracle mean 0.0161 is above the learned range 0.0137–0.0141 (1219; the same figures are in the plan's log, l.437). "Lies in the range" is the note's paraphrase; the log says "closes the DET gap". The four pairs of figures are printed beside it, the item is marked directional, and no conclusion uses it. Correct the wording (§3, note 1). |

Neon filed no claims.

---

## 2. Fixes required (deduplicated)

Three fixes. Each is a wording or scope change of one or two sentences. None touches a proof, a displayed statement or a label.

**Fix 1 (F1). Finish R2 Fix 11. Statement change.**
- l.1394 (table "Floor versus no floor", row "Smoother truths"): replace "exactly (under ALD)" by "with no extra factor (an upper bound; under ALD)".
- l.1494: replace "the latter exactly under exact ALD without a floor" by "the latter with no extra factor, as an upper bound, under exact ALD without a floor".

**Fix 2 (F2). Scope of the polynomial-truth sentence. Statement change.**
- l.126 and l.1467: write "For the beta-prime prior, at a polynomial truth, the same proof gives n^{−p} for every p < 1 (the remark after Theorem V1: a pointer to the proof, not written out, without a label)".
- The remark itself (615) is correctly scoped and stays.
- Optional: the same holds for any prior whose window at every scale h = n^p costs o(n/h). It does not hold for every prior with L1 and L2 on the rows of the table; Gg is the example (lem:grow(c)).

**Fix 3 (A1). Do not deny a lower bound for Gg under A and B. Statement change.**
- Required: at l.1236 replace "Under A and B alone there is still no lower bound for it, because the argument uses the exact specification" by a sentence that does not assert non-existence. For example: "Lemma grow(c) itself does not apply under A and B: its proof uses the exact specification."
- Optional, the head's call: add the fixed-scale bound as a remark or as a further part of lem:grow, with its proof. A new labelled statement would be reviewed in the next round. A pointer without a label, as for the polynomial remark, would not add a claim.
- The argument, as I checked it. Unit scale; Gg with a_n ≥ c_a·n; d = n^{1/(2r)}; E = {Δ² ≤ c₀d/n}.
  - Write the posterior as a mixture over {λ ≥ ρ_n/2} and {λ < ρ_n/2}. Then Π(E | y) ≤ Π₊(E | y) + Π(E, λ < ρ_n/2 | y), where Π₊ is the posterior under G restricted to [ρ_n/2, ∞).
  - Π₊ is a floored prior with κ = c/2. By lem:grow(e) its mass above κ′n^{r−1/2}, κ′ > c, is at most 2e^{−χa_n}, which meets the upper-tail hypothesis of prop:B. So E Π₊(E | y) ≤ C/d under A and B.
  - On E, ‖θ − θ*‖₁ ≤ √(n·c₀d) + c₀d = o(n). The check loss is 1-Lipschitz, so the likelihood ratio is at most e^{o(n)} for every data vector.
  - ν_λ(E) ≤ V_r(2n)^r for every λ (last claim of lem:contrast), and G(λ < ρ_n/2) ≤ e^{−c_a·n·ψ(1/2)} (lem:grow(b)).
  - The full denominator is at least e^{−C_E·d} off an event of probability C/d (lem:evid(a) on the working-order window).
  - Result: E Π(E | y) ≤ C/d at every fixed scale. With σ sampled nothing follows from this.

---

## 3. Verified, no action required (advisory)

1. **Two corrections that cost one clause each.**
   - F3, l.1155: "the first becomes about 10⁴ (at κ′ = κ)".
   - A7, l.1201 and l.1219: "in the range of the learned arms in three of the four comparisons, and somewhat higher on VS at n = 250".
2. **Wording, optional.**
   - A5, l.1148 and l.1155: call the printed cutoff the leading-term crossover; head the paragraph "Which entry is larger"; say that the binding step is not determined, because the localization entry is a lower bound. Fable's note 1 belongs here too: "the largest entry of the table" overlooks the cor:A1L entry (10¹⁶).
   - A6, l.136, 1202, 1203: add "(the plan's judgment; no calculation here)" after "not separable", as l.1226 already does for the other separability judgments.
   - Fable's notes 2 and 3 (l.1519, l.1216) are sound and optional.
3. **A2, Gg with σ sampled on the paper's designs.** I checked each step and found no gap.
   - On S = {Q_* ≤ Hn} the normalised evidence is at least e^{−C_H·n}: window [ρ_n/2, 2ρ_n], the set 𝒢 of lem:den with ‖θ − θ*‖₁ ≤ n, and σ ∈ [1, 2].
   - With true densities bounded by F, E[1_S·m_λ(Y)] ≤ F^n·V_r(Hn/a_τ)^r for every λ: on S the flat coordinate lies in a ball of radius Hn/a_τ, and the other model measures are probability laws.
   - So E Π(λ < tρ_n | y) ≤ P(S^c) + e^{−n} once c_a·ψ(t) > C_H + log max(F, 1) + 2. Given λ ≥ tρ_n the posterior is that of Ggf with floor constant tc, and cor:A1L applies.
   - It would give the rate of Theorem 1 for a conjugate prior without a floor, with σ sampled, under (M) and a global density bound, which the paper's three designs have. That bears on G1/G2. It is a new result: it needs a full proof and a blind round before any sentence of the note relies on it. Until then l.1074 and O2(iv) are correct as records.
4. **A3, G under (em).** Steps (1)–(5) of the denominator of prop:fg hold at a fixed σ₀ under A and B; the numerator of thm:V2p works at any d with an evidence bound; and E e^{−L/σ₀} ≤ 1 gives the lower bound as at l.2208. So under (em) the fixed Gamma has squared rate of exact order (b₀/n)^{1/(r+1)}. Optional addition to row G of tab:g1 and to l.1075.
5. **A4, P1 with σ sampled.** The convexity step and the uniform denominator apply to any event, so a two-endpoint version of prop:B is plausible. It is the most delicate of the three, and I did not verify it.

No computation is requested.

---

## 4. Tally

| | Claims | IDs |
|---|---|---|
| **Substantiated** | **3** (3 fixes, all minor) | F1, F2, A1 |
| **Nitpick** | **7** | F3, A2, A3, A4, A5, A6, A7 |
| **Already known** | **0** | — |

10 claims. None is fatal or major. No ruling touches a proof, a displayed statement or a label. The new lem:grow(c) stands, the onset arithmetic and B_S(VS) stand, and ten of the eleven R2 fixes resolve their points; Fix 11 is incomplete in two places (F1).

## 5. Status of this round

R3 is not clean: three claims survive. All three are sentence-level corrections (five sentences in all). The cycle closes only on a round with zero substantiated claims, so one further round on the corrected text is needed.
