# T-11 · Round R5 · Judge's rulings (Fable, standing judge)

- **Text ruled on:** the frozen copy `rounds/R5/base/WRITEUP_bd4ae74.tex`. All line numbers refer to it.
- **Reviews:** `review_fable.md` (F1), `review_neon.md` (no claims), `review_astra.md` (A1–A5). 6 claims.
- **Known lists:** R0 F1–F18; my R1–R4 rulings; HQ N1–N9 and S1–S5; the parked R3 A2–A4.
- **How I checked:** each claim against the base text and the displayed statements it summarises, by hand. No interpreter was run. Nothing was committed or pushed.

**The line I applied, the same as in R1 to R4.**
- A claim-table row, a label or a summary sentence that says what is proved, or what a prior is, and that is false as written in its own setting, is substantiated, even when nothing else depends on it.
- A sentence that is true in its own setting and can be misread is a nitpick. So is an inexact clause in a proof outline when the proof itself is right (R2 Ne3).
- A further result the text could add is not a defect.

**R5 is NOT clean: three claims are substantiated (F1, A3, A4), all minor. They make two fixes.**

---

## 1. Rulings

| ID | Ruling | One-line reason |
|---|---|---|
| F1 | **SUBSTANTIATED** (minor) | The claim-table row for prop:high (185) says "Fixed λ = cn^{r−1/2} (or a floor prior)". The proposition (1282) needs the floor-order window as well, and the document defines a floor prior as "any law on [ℓ_n, ∞)" and says "a floor alone supplies none" (302). The row is false as written: Fable's example (point mass at n^{3r}, a step truth, exact ALD) is correct. O4 (2728) has the same omission, and "a no-floor prior adapts" there also drops L2. The R0 F7 fix restored the window at 906, 1393 and 1468 and was not carried to these two places. |
| A1 | NITPICK | The sentence at l.521 is about "laws with a finite mean" in a paragraph about one fixed law. For a fixed i.i.d. law with a finite mean the weak law holds, and for a prior above the floor with the floor-order window cor:A1L(c) gives trend consistency, so the proposition applies. Astra's example is an array that changes with n, which the document keeps apart from a law. The sentence is hedged ("describes the same tendency") and points to the proposition. I read it this way in R4. One clause removes the other reading (§4, note 1). |
| A2 | NITPICK | Holds: step (i) of the proof skeleton of thm:AL (694) states the scale bound on {Q_* ≤ Hn} and leaves out the stencil event Ω_S, whose complement has probability e^{−cn}. The skeleton is an outline and cites the two lemmas that carry the event; the lemma (2426) and the proof (2474–2476) use the right intersection. The statement of the theorem is not affected. |
| A3 | **SUBSTANTIATED** (minor) | The trade-off table (1396) answers "Does the prior encode k?" with "no (k enters only through D)" for the column "No floor (B0, B1)". B1 is λ/n^r ~ Gam(a, b) (1368), so its rate is b·n^{−(k+1)} and the prior changes with k. The cell is false for B1. It is the one place that answers Meng's question about k for the priors themselves. |
| A4 | **SUBSTANTIATED** (minor) | The row "Sampler" (1398) gives "one extra Gamma draw" for B0 and B1 and "truncated Gamma draw" for P1 to P4. B1 has no extra block. P4 is not conjugate (tab:sampler 1372; Remark (i) at 1377; HQ N6), so "truncated Gamma draw" is false for it, and P3 also has the block for b. The cell overstates how close P4 is to the present Gibbs sampler, which is the naturality criterion. The N6 fix is everywhere else and was not carried here. |
| A5 | NITPICK | Holds only at small V*. "At c = 1 it is of order V*²" and "minimised at c ≍ 1/V*" (1460) are statements of order for a large radius, and the next sentence is the VS example (V* ≈ 7283). At V* = 0 the formula degenerates, as Astra says. Nothing depends on it. |

Neon filed no claims. Apart from the three substantiated points, the reviewers found no wrong step and no dishonest label, and the R4 fix resolves its point at 159, 519 and 521.

---

## 2. Fixes required (deduplicated)

Two fixes. Both change table cells or single sentences. Neither touches a proof, a displayed statement or a label of kind.

**Fix 1 (F1). Restore the window hypothesis of prop:high. Statement change.**
- l.185: "Fixed λ = cn^{r−1/2}, or a prior above the floor with the floor-order window (mass at least e^{−Bn^{1/(2r)}} on [c₋n^{r−1/2}, c₊n^{r−1/2}]), on a truth of order s < r: rate n^{−(2s−1)/(2r)}."
- l.2728 (O4): "a floor prior with the floor-order window is consistent at n^{−(2s−1)/(2r)} (Proposition high) and a no-floor prior with L1 and L2 adapts (Theorem V1)."
- The example, as I checked it. Exact ALD, σ = σ_*, r ≥ 2, truth the unit step at ½, prior the point mass at λ = n^{3r}. Under Q_λ, λ‖u‖₁ is Gamma(m, 1), so the numerator on {‖Dθ‖₁ > n^{−2r}} is at most C·2^m·e^{−n^r/2}, while the denominator is at least e^{−Cn} off an event of probability e^{−cn}. So the posterior sits within n^{−r−1} in sup norm of the polynomials of degree at most k, and a step is at a fixed Δ_n²-distance from all of them.

**Fix 2 (A3, A4). Two rows of the table "Floor versus no floor". Statement change.**
- l.1396, "Does the prior encode k?":
  - No floor: "B0: no (k enters only through D). B1: yes, through the scaling n^{−(k+1)} of its rate."
  - Floor: "yes, through the exponent of the floor; for P2 also through its rate b₀n^{−(k+1)}; for P4 also through K(λ) = nλ^{−1/(k+1)}."
- l.1398, "Sampler":
  - No floor: "B0: one extra Gamma draw (the block for b). B1: none; one constant changes."
  - Floor: "P1, P2: a truncated Gamma draw. P3: the same, and the block for b. P4: not conjugate; a slice or adaptive-rejection draw."
- Both entries then agree with tab:sampler (1367–1372) and tab:g2.

---

## 3. Sweep list (advisory, as the head asked; not rulings)

Other rows and summary sentences that I noticed drop a hypothesis of the statement they summarise. I read the whole claim table (146–201) against the displayed statements, and searched the summaries of prop:B, prop:fg and the sentences about k. I did not re-read every summary sentence of the document, so this list may not be complete.

**Group A. I would expect to rule these substantiated if a reviewer raised them.**

1. **prop:B, "for any truth".** The proposition (528) is for truths with V* ≤ V̄, under A and B. These places say "any truth", "every truth" or "no truth" with no class: 83, 90, 152 (claim table), 358, 365, 821, 919, 1029 (tab:g1), 1459 (Q1). Outside the class nothing is proved, so the row states more than the proposition gives. Write "any truth of the class of Theorem 1", as lines 970, 1031, 1077 and 1236 already do for lem:grow(c).
2. **prop:fg, "squared rate exactly".** The proposition (1287–1297) assumes V* ≤ V̄, so its upper bound is for the class of Theorem 1; the lower bound needs ‖Dθ*‖₁ ≤ C₀. The class is missing at 119, 121, 186 (claim table), 1027 (tab:g1) and 1299. Add "on the class of Theorem 1".
3. **The same point as A3, in other places.** Sentences that list how k enters and leave out the rate n^{−(k+1)} of P2 or B1: l.89 ("enters through D and through the exponent of the floor"; the bullet is about P1 and P2), l.127 ("The prior uses k through the exponent k + ½ of the floor"), l.739 ("it sets the exponent of the floor and, for P4, …"), and l.1413 ("a prior free of n and k", true for B0 and not for B1). The answer "yes, the prior uses k" does not change at 89, 127 and 739; l.1413 should name B0.
4. **tab:status, row (M) (937).** "Its order is sharp over arrays" lacks "for the floor-order tail". R2 Fix 7 put those words at 521, 590, 917 and 1417 and missed this row (Fable's note 1).

**Group B. Abbreviations that I judge acceptable; tighten them only if the pass is cheap.**

5. **thm:A and thm:AL rows (147, 173).** They omit the size conditions (1 ≤ ne_o², and the upper bound on (1+B)ne_o²) and "for n ≥ n₀". "At an admissible target" would cover it.
6. **cor:A2 row (150).** Row (b) is given without its range (log n)^{2r}n^{−1/2} ≤ V* ≤ 1/(4κ); the upper end is mentioned through VS and the next row.
7. **cor:A1 and cor:A1L rows (148, 155), and lines 87 and 100.** "The rate of Theorem 1" stands for the class V* ≤ V̄. Clear from the block heading.

---

## 4. Verified, no action required (advisory)

1. **A1, l.521.** "For a fixed i.i.d. law with a finite mean, once the trend is consistent, the learned scale tracks the mean check loss (Proposition scaleid(b))."
2. **A2, l.694.** Add "and off the stencil event Ω_S, whose probability is at most e^{−cn} (Lemma stencil)".
3. **A5, l.1460.** "At c = 1 it is of order 1 + V*²", and "for V* > 0" before the minimiser.

No computation is requested.

---

## 5. Tally

| | Claims | IDs |
|---|---|---|
| **Substantiated** | **3** (2 fixes, all minor) | F1, A3, A4 |
| **Nitpick** | **3** | A1, A2, A5 |
| **Already known** | **0** | — |

6 claims. None is fatal or major. No ruling touches a proof, a displayed statement or a label of kind.

## 6. Status of this round

**R5 is not clean.** Three claims survive, so the cycle does not close on this text. All three are in text that predates R1 and that no fix pass introduced: they are summaries that drop or misstate a hypothesis of a correct statement. The sweep list of §3 is there so that the next pass can clear this kind of point in one go.
