# T-11 · Round R4 · Judge's rulings (Fable, standing judge)

- **Text ruled on:** the frozen copy `rounds/R4/base/WRITEUP_3a720ee.tex`. All line numbers refer to it.
- **Reviews:** `review_fable.md` (F1), `review_neon.md` (no claims), `review_astra.md` (A1–A6). 7 claims.
- **Known lists:** R0 F1–F18; my R1, R2 and R3 rulings; HQ N1–N9 and S1–S5. The R3 nitpicks A2–A4 are parked candidate results.
- **How I checked:** each claim against the base text, the proofs it touches and the plan's log, by hand. No interpreter was run. Nothing was committed or pushed.

**The line I applied, the same as in R1 to R3.**
- A sentence in a statement, a label or the claim table that describes what is proved, and that is false as written in the setting of the item it describes, is substantiated, even when nothing else depends on it (R1 A6, R2 A4, R3 F2).
- A wrong figure or an inexact paraphrase in a quoted, directional empirical item, or in an arithmetic aside, is a nitpick when no statement, label or conclusion uses it (R3 F3, R3 A7).
- A sentence that is true under the document's own definitions and can be misread is a nitpick.

**R4 is NOT clean: one claim is substantiated (A3, minor).**

---

## 1. Rulings

| ID | Ruling | One-line reason |
|---|---|---|
| F1, A2 | NITPICK | Holds: l.1219 ends "The rule at c = 1 is 30 to 130 times worse", while its first sentence and the plan's log (l.441: "about 11–150×", corrected; the earlier figure omitted VS at n = 250) say 11 to 150. The item is quoted and directional, the note takes "nothing beyond the record" from it (1223), and no statement, label or conclusion uses the figure. This is the kind of R3 F3 and A7. The second part also holds: Appendix F (3007, 3015) and the Status (64) do not record the edit to the first sentence. Record-keeping only. |
| A1 | NITPICK | Under the document's definition of L2 ("for the selected rows"; "for a single class only its window is required", 271–275) and the hypothesis of thm:V1 ("L1–L2 for the truth's row"), the sentence at l.126 and l.1467 is true: Gg has L2 on a row that contains a polynomial truth, and lem:grow(c) gives it nothing faster. Read as "L2 on all the rows" it would misplace Gg, which lem:grow(d) excludes. The positive result is correctly scoped. The wording is the optional sentence of my R3 Fix 2; one clause removes the second reading (§3, note 2). |
| A3 | **SUBSTANTIATED** (minor) | prop:scaleid(b) has three hypotheses (514): sup s_n < ∞, n⁻¹Q_* − s_n → 0 in probability, and trend consistency. The claim table (159) says "given a finite mean and trend consistency", and the label (519) says "(b) assumes a finite mean check loss and trend consistency". The dropped hypothesis does not follow from the other two; Astra's example is correct (checked in §2). The displayed proposition and its proof are right. No use of the result in the note is affected. |
| A4 | NITPICK | The row for prop:cap (189) prints the bound with x and A_n undefined, so it is an abbreviation on its face; the proposition (1318) defines x and requires x > 1. A reader cannot take a false statement from the row alone. Optional: add "for x = b₀cn^{k+1/2}/A_n > 1". |
| A5 | NITPICK | The sentence at l.945 is scoped: "Three things hold for every row" of the tables of sec:g1g2. No row of those tables uses prop:high (it is cited at 126, 185, 906, 1281, 1393, 1468 only). Within its scope the sentence is true. prop:high states its own class. |
| A6 | NITPICK | Holds: "not yet through a blind round" (193) and "has not been through a blind round" (1012) are out of date, since R3 reviewed lem:grow(c) blind and all three reviewers verified it. It is a status note, it errs on the cautious side, and the label PROVED is right. It belongs to the status update at closure (§3, note 4). |

Neon filed no claims. Apart from A3, the three reviewers found no wrong step, no dishonest label and no overclaiming frame, and all three R3 fixes resolve their points.

---

## 2. Fixes required (deduplicated)

One fix. It changes two sentences. It touches no proof, no displayed statement and no label of kind.

**Fix 1 (A3). Name the third hypothesis of prop:scaleid(b). Statement and label wording.**

The example, as I checked it. τ = ½, truth zero. Independently for each i, y_i is uniform on [−1, 1], except with probability (i+1)⁻², when it is ±(i+1)² with equal chances.
- A and B hold with common constants: the density on [−1, 1] is (1 − (i+1)⁻²)/2, between ⅜ and ½.
- The mean check loss of y_i is (1 − (i+1)⁻²)/4 + ½, so s_n → ¾ and sup s_n < ∞.
- Σ(i+1)⁻² < ∞, so almost surely only finitely many outliers occur, and n⁻¹Q_* → ¼ almost surely. The second hypothesis fails.
- With λ = n^{r−1/2} and an IG scale, cor:A1L(a) at H = 1 gives trend consistency, because P(n⁻¹Q_* > 1) → 0.
- By the proof at l.2641, σ = (b_σ + Q_y(θ))/X with Q_y(θ)/n close to Q_*/n, so the posterior of σ concentrates at ¼, not at s_n → ¾.

So "a finite mean and trend consistency" are not enough. They are enough for i.i.d. noise with a finite mean, where the weak law holds, and for independent noise with bounded variances, which covers the paper's designs. HQ ruling 3 and lines 96, 388 and 1413 are therefore unaffected.

What to change.
- **l.159 (claim table).** Claim: "The learned scale tracks the mean check loss, given a bounded mean check loss, a law of large numbers for it (n⁻¹Q_* − s_n → 0 in probability) and trend consistency; …". Label: "(b) is conditional on the law of large numbers and on trend consistency, as stated".
- **l.519 (label).** "(b) assumes a bounded mean check loss, n⁻¹Q_* − s_n → 0 in probability, and trend consistency, and does not supply them. The second holds for i.i.d. noise with a finite mean and for independent noise with bounded variances; it does not follow from a bounded mean alone."
- **l.521, same pass.** "whose hypotheses, a finite mean check loss and trend consistency, both fail" reads as a full list. Write "two of whose hypotheses, …, fail".

---

## 3. Verified, no action required (advisory)

Since a pass is needed for Fix 1, these one-clause corrections can go in with it.

1. **F1, A2.** Delete the last sentence of the first sub-item at l.1219; the first sentence carries the corrected figure. In Appendix F add the edit of that first sentence ("largely", and "about 11 to 150 times" from the log) to the entry for l.1219, and amend "No other figure is added" (3015).
2. **A1.** At l.126 and l.1467 write "for every prior that meets the hypotheses of Theorem V1, that is L1 and L2 on a row that contains the truth: Gg, which has L2 on the working-order rows only, is the example". Fable's note 1 is the same point.
3. **A4, A5.** l.189: add the condition x > 1 with the definition of x. l.945: "every guarantee above a floor in these tables".
4. **A6.** l.193 and l.1012: "new after R2; reviewed in R3". This fits the status update when the cycle closes, with the "pre-review" marks.

No computation is requested.

---

## 4. Tally

| | Claims | IDs |
|---|---|---|
| **Substantiated** | **1** (minor) | A3 |
| **Nitpick** | **6** | F1, A1, A2, A4, A5, A6 |
| **Already known** | **0** | — |

7 claims. None is fatal or major; I rate A3 minor, where the reviewer rated it major, because the displayed proposition and its proof are correct and no use of the result is affected.

## 5. Status of this round

**R4 is not clean.** One claim survives (A3), so the cycle does not close on this text. The defect is in text that predates R1 and that no fix pass introduced. The fix is two sentences, plus one clause at l.521. One further round on the corrected text is needed.
