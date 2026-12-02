# T-11 round R5 · Reviewer 1 (Fable)

Reviewed: `rounds/R5/base/WRITEUP_bd4ae74.tex` (frozen copy). Line numbers refer to that file.
Read first: `R5_TASK.md`, `REVIEWER_BRIEF.md`, `rounds/R4/rulings.md`, my own R4 review. Under `rounds/` I opened nothing else.
No interpreter was run (no R, no Python). Nothing was committed or pushed.
No proof uses a lemma of Madrid Padilla and Chatterjee (2022).

**Result in one paragraph.** The R4 fix resolves its point, and every line changed in this pass is correct. I found no wrong step and no dishonest label. In the whole-document pass I found one sentence of the kind the R4 judge ruled substantiated (a summary in the claim table that drops a hypothesis and is false as written): the row for `prop:high` says "or a floor prior", and the proposition needs the floor-order window. The same omission is in open item O4. The R0 audit (F7) restored this hypothesis in Table `tab:check2` and the fix was not carried to these two places. I file 1 claim: 0 fatal, 0 major, 1 minor. The displayed proposition and its proof are right, and no other result uses the row.

**How I found the changed text.** A line-number-only `git diff --no-index` of the R4 base against the R5 base, as the task allows: 15 hunks (lines 61–62, 64, 126, 159, 189, 193, 519, 521, 945, 1012, 1219, 1467, 3007, 3015, and the new Appendix G, 3021–3041). I read every changed line, with a word-level diff of those lines only.

---

## Part 1. The lines changed since R4

| Change (lines) | What I checked | Result |
|---|---|---|
| `prop:scaleid`: claim table (159) and label (519) | Both now name the three hypotheses of part (b): sup s_n < ∞, n⁻¹Q_* − s_n → 0 in probability, trend consistency. They match the displayed statement (514). The added sentence is true: the weak law holds for i.i.d. noise with a finite mean, and for independent noise with uniformly bounded variances (ρ_τ is 1-Lipschitz, so Var ρ_τ(Z_i) ≤ Var Z_i, and Chebyshev applies); it does not follow from a bounded mean alone (the example of ruling A3). | OK |
| The contrast (521) | "Two of whose hypotheses, a bounded mean check loss and trend consistency, fail for this law": the law of `prop:B1` has infinite mean, and its learned-scale posterior is inconsistent. | OK |
| Other uses of `prop:scaleid`(b) (96, 388, 391, 1413, 2722) | Each is for the paper's designs (independent noise with bounded variances) or for an i.i.d. law with a finite mean, where the weak law holds; "given trend consistency" names the one hypothesis that is not verified there. | OK |
| DET-oracle item (1219); Appendix F (3007, 3015) | The stale sentence is gone. The remaining figure, "about 11 to 150 times", is the one in the plan's log (`ENG_THEORY_PLAN.md`, line 441). The record now lists the head's edit and the added figure. | OK |
| Gg sentence (126, 1467) | "Every prior that meets the hypotheses of Theorem V1, that is L1 and L2 on a row that contains the truth: Gg, which has L2 on the working-order rows only, is the example". Consistent with `thm:V1` ("L1–L2 for the truth's row"), `lem:grow`(a), (c), (d), and with the convention that the rows for Gg are stated for a linear shape (952). | OK |
| `prop:cap` row (189) | x = b₀cn^{k+1/2}/A_n > 1 and A_n = a₀ + n − r, as in the proposition (1318). | OK |
| Line 945 | "Every guarantee above a floor in these tables". | OK |
| `lem:grow`(c) status marks (193, 1012) | "New after R2; reviewed in R3". | OK |
| Title, Status, Appendix G (61–64, 3021–3041) | The record matches the changes. No statement, remark, label or figure is added. | OK |

## Part 2. The R4 fix

| Fix | Resolved? |
|---|---|
| 1 (A3: name the third hypothesis of `prop:scaleid`(b)) | Yes, at 159, 519 and 521 |

The one-clause corrections for F1/A2, A1, A4, A5 and A6 are applied as the ruling describes.

## Part 3. The whole document

Over R1 to R4 I checked every labelled statement and its proof line by line (the lists are in my R3 and R4 reviews). None of that text changed in this pass.

In this round I re-read the claim table (146–201) row by row against the displayed statements, with the test of ruling A3: does a row that describes what is proved drop a hypothesis without which the description is false? I also searched the text for generic statements about "a prior above the floor" and "a floor prior" and checked that each carries its window hypothesis or the polynomial-truth qualifier. Every row and every such sentence passes, except the two places of claim 1.

Rows that abbreviate without being false (not filed): the rows for `thm:A` and `thm:AL` omit the size conditions, but for ne_o² < 1 the stated tail C/(ne_o²) is vacuous, and the upper size condition limits what is proved, not what is true; the rows for `cor:A1` and `prop:B` leave the class V* ≤ V̄ to the phrase "the rate of Theorem 1" and to the heading of the block.

---

## Part 4. Claims

### Claim 1. The claim-table row for `prop:high`, and open item O4, drop the window hypothesis: "a floor prior" is not enough

- **Location.** Claim table, row `prop:high` (line 185): "Fixed λ = cn^{r−1/2} (or a floor prior) on a truth of order s < r: rate n^{−(2s−1)/(2r)}." Section `sec:open`, item O4 (line 2728): "Under exact ALD or (em) a floor prior is consistent at n^{−(2s−1)/(2r)} (Proposition high) and a no-floor prior adapts (Theorem V1)."
- **Claim.** `prop:high` (1282) is for the deterministic rule, or for a prior with G_n([c₋n^{r−1/2}, ∞)) = 1 **and** G_n([c₋n^{r−1/2}, c₊n^{r−1/2}]) ≥ e^{−Bn^{1/(2r)}}. The two sentences keep the first condition and drop the second. The document defines a floor prior as "any law on [ℓ_n, ∞)" (Table `tab:check1`, row 4, line 883) and says "Window mass is a separate hypothesis: a floor alone supplies none" (302). With that definition the row is false as written. In O4 the second half has the same fault: Theorem V1 needs L2, and the unfloored fixed Gamma prior does not adapt (`prop:fg`).
- **Evidence.**
  1. *The fix of R0 F7 was not carried here.* Appendix A (2795) records: "Window restored in Table check2, row 4, with the hypotheses of Proposition high." The corrected wording is at 906 ("for a prior on [c₋n^{r−1/2}, ∞) with G_n([c₋n^{r−1/2}, c₊n^{r−1/2}]) ≥ e^{−Bn^{1/(2r)}}"), at 1393 ("with a floor-order window") and at 1468 ("a floor prior with the floor-order window"). Lines 185 and 2728 still have the uncorrected form.
  2. *A counterexample, so the row is false and not only unproved.* Exact ALD with σ = σ_* known; r ≥ 2; truth the unit step at ½ (order s = 1); prior the point mass at λ = n^{3r}, which is a law on [ℓ_n, ∞).
     - By (E3) the flat integral of the likelihood is bounded for every u, and under Q_λ, λ‖u‖₁ is Gamma(m, 1). So the part of the numerator with ‖Dθ‖₁ > n^{−2r} is at most C·2^m·e^{−n^r/2}.
     - On the set {‖c − N^⊤θ*‖₂ ≤ 1, ‖u‖₁ ≤ n^{−2r}}, of ν_λ-measure at least V_r/2, one has ‖θ − θ*‖₁ ≤ 3n, so the denominator is at least (V_r/2)·e^{−(Q_* + 3n)/σ_*}, and Q_*/σ_* ≤ 2n off an event of probability e^{−cn} (it is Gamma(n, 1)).
     - The ratio is at most exp{−n^r/2 + Cn} → 0. So the posterior sits on {‖Dθ‖₁ ≤ n^{−2r}}, where θ is within n^{r−1}·n^{−2r} of a polynomial of degree at most k in sup norm. A step is at Δ_n²-distance bounded below from every such polynomial.
     - Hence Π(Δ_n² ≤ c ∣ y) → 0 in expectation for a fixed c > 0, and the rate n^{−1/(2r)} of the row fails.
  3. *The hypothesis is not automatic for the document's own candidates.* P4 with a growing rate β_n → ∞ puts mass at most 2^{v+1}·exp{−c′β_n·n^{1/(2r)}} on a floor-order window [κn^{r−1/2}, c₊n^{r−1/2}], with c′ = ½c₊^{−1/r}: the window is {K(λ) ≥ c₊^{−1/r}n^{1/(2r)}}, and the bound is the Gamma moment generating function at β_n/2, as in the proof of `cor:A2L`. So it does not meet the condition with a fixed B.
- **Severity.** Minor. The displayed proposition and its proof (2190–2198) are right, and no result uses the row. It is the kind of ruling A3 in R4 (a claim-table summary that drops a hypothesis) and of ruling F1 in R3 (a known fix not carried to two places).
- **Suggested fix.** Line 185: "Fixed λ = cn^{r−1/2}, or a prior above the floor with the floor-order window (mass at least e^{−Bn^{1/(2r)}} on [c₋n^{r−1/2}, c₊n^{r−1/2}]), on a truth of order s < r: rate n^{−(2s−1)/(2r)}." Line 2728: "a floor prior with the floor-order window is consistent at n^{−(2s−1)/(2r)} (Proposition high) and a no-floor prior with L1 and L2 adapts (Theorem V1)."

---

## Part 5. Notes that are not claims

1. Table `tab:status`, row (M) (line 937): "its order is sharp over arrays (Prop. sharp)". After R2 Fix 7 the other four places say "for the floor-order tail" (521, 590, 917, 1417). The row is true as a statement about the moment order of `prop:sharp`; the same three words would align it. Optional.

No computation is requested.

## Verdict

1. The R4 fix resolves its point and every changed line is correct; no wrong step and no dishonest label found.
2. One minor point remains: the claim-table row for `prop:high` and open item O4 say "a floor prior" where the proposition needs the floor-order window; the R0 F7 fix was not carried to these two places.
3. Recommendation: accept the document; correct the two sentences.

**Claims filed: 1 — fatal 0, major 0, minor 1.**
