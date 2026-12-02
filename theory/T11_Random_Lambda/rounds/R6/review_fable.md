# T-11 round R6 · Reviewer 1 (Fable)

Reviewed: `rounds/R6/base/WRITEUP_6cbcd46.tex` (frozen copy). Line numbers refer to that file.
Read first: `R6_TASK.md`, `REVIEWER_BRIEF.md`, `rounds/R5/rulings.md`, my own R5 review. Under `rounds/` I opened nothing else.
No interpreter was run (no R, no Python). Nothing was committed or pushed.
No proof uses a lemma of Madrid Padilla and Chatterjee (2022).

**Result in one paragraph.** Every line the sweep changed is correct against its displayed statement, in both directions: I found no hypothesis still missing in a changed line and none added that the statement lacks. The two R5 fixes and the sweep list are carried out. The narrowed clause of `prop:P12`(d) matches `prop:B`. In the parts that Appendix H says the sweep did not re-read (the statements section's "Meng's question" paragraph and the answers section) I found two places that still have the uncorrected form of sentences the sweep corrected elsewhere. I file 2 claims: 0 fatal, 0 major, 2 minor. Neither touches a proof, a displayed statement or a label.

**How I found the changed text.** A line-number-only `git diff --no-index` of the R5 base against the R6 base, as the task allows: 59 hunks. I read every changed line with a word-level diff of those lines, and compared each with the statement it cites.

---

## Part 1. The lines changed since R5

"OK" means: I compared the changed summary with the displayed statement and found the hypotheses and the conclusion the same.

| Group (lines) | Statement compared | Result |
|---|---|---|
| `prop:B`: 83, 89, 152, 358, 365, 821, 918, 1029, 1459 | "every θ* with V* ≤ V̄", under the assumptions of Theorem 1, prior on [κn^{r−1/2}, ∞) with the upper-tail bound (528) | OK |
| `prop:P12`(d), the narrowed clause (358) | "at any truth with V* ≤ V̄ (the class of Theorem 1)". This is what `prop:B` gives; part (c) of the same proposition has the same class. The proof (1796) needs no change. | OK |
| `prop:fg`: 104, 119, 121, 186, 575, 901, 918, 933, 1027, 1299, 1477, 2730 | Upper bound for V* ≤ V̄; lower bound whenever ‖Dθ*‖₁ ≤ C₀; exact ALD, scale known or IG; a₀, b₀ fixed (1287–1297) | OK |
| `thm:V1`, `thm:V2p`: 113, 117, 121, 125, 132, 167, 168, 841, 1446, 1474 | "L1–L2 for the truth's row" gives the rate of that row; one fit adapts when L2 holds on every row; Version 2′ at a σ₀ for which (em) holds | OK |
| `cor:A1`, `cor:A1L`, `prop:P12`: 87, 100, 117, 132, 148, 149, 155, 581, 590 | L1, L3, the floor-order window with fixed κ′ ≥ κ and B₁ ≥ 0; the class V* ≤ V̄; n ≥ n₀; with the IG scale the tail Cn^{−1/(2r)} under (M); part (b) at polynomial truths | OK |
| `thm:A`, `thm:AL`, `rem:relaxed`: 147, 173, 174, 1413 | The size conditions as displayed (321; 676); (L4) and (L4a′) when triggered; n ≥ n₀; the term P(n⁻¹Q_* > H) | OK |
| `cor:A2`, `rem:kappaV`, `cor:A2P4`, `cor:A2L`: 94, 150, 151, 175, 176 | The ranges of rows (b) and (c); L1, L3 and the density; κV* > ¼, V* ≤ V̄ and A ≥ 1 in the remark; the growing rate with 1 ≤ b_n ≤ log n; the onset of row (a) | OK |
| `prop:moment`, `prop:B1`, `prop:sharp`, `prop:scaleid`: 96, 156–159, 388, 521, 1413, 2722, 2724 | Parts (c), (d) as bounds on P(n⁻¹Q_* > H); "for each τ", zero truth, data-free priors; the setting of `prop:sharp` (496); part (c) of `prop:scaleid` for i.i.d. noise, Gaussian and uniform at the median, the mixture iff T > 7/2 | OK |
| `prop:C`, `prop:D`, `prop:L2nn`: 104, 134, 162–164, 199, 2729 | σ = 1, median, θ* = 0; 0 < τ ≤ 2^{−(r+4)}; the mass condition of (b) on every compact interval; (c) for i.i.d. noise and a polynomial truth; G⁰ fixed | OK |
| `prop:tlg`, `cor:rates`: 169, 170 | Part (b): L1, L3, the floor-order window, the oracle window at λ* ∈ [2ℓ_n, n^r] with ne_o² ≥ (log n)²; part (c) | OK |
| `prop:centre`, `prop:map`(c), `prop:station`, `prop:em`: 115, 179–181, 184 | The implication with 12R_n and 2δ_n; m ≥ α; the unfloored Gamma prior; "under A/B" | OK |
| `prop:high`, `prop:minimax`, `prop:knot`, `prop:cap`, `prop:bv`, `prop:q1`: 185, 187–191 | The window of `prop:high` and its two noise routes; N(0,1) errors at the median; the knot's window G_n([h^r, 2h^r]) ≥ e^{−C_w n/h} and the bound Ch/n; the regime of the cap | OK |
| O1 to O7: 195, 196, 199, 200, 590, 592, 2719–2731 | Each against the statements it cites; O4 now has the window and "L1 and L2 for the truth's row", with the two noise routes and their theorems | OK |
| Fix 2 (1396, 1398) and line 739, 1413 | Against Table `tab:sampler` (1367–1372) and Table `tab:g2`: B1 and P2 have the rate n^{−(k+1)}; B1 has no extra block; P3 has the block for b; P4 is not conjugate | OK |
| Row (M) of Table `tab:status` (937); skeleton of `thm:AL` (694); Q1 (1460) | "For the floor-order tail"; the event {Q_* ≤ Hn} ∩ Ω_S as in `lem:scaleloc` (2426); "for V* > 0", "of order 1 + V*²" | OK |
| Other Summary edits: 109, 125, 136 | The example of the P4 onset; "A, B and V* ≤ V̄" for Theorem 1; the proof-only contrast as a comparison of a spread with upper bounds | OK |
| Title, Status, Appendix H (61–64, 3042–3120) | The record lists the changes I found. | OK |

**Hypotheses added that the statement lacks.** None found.

## Part 2. The R5 fixes

| Fix | Resolved? |
|---|---|
| 1 (F1: the window of `prop:high` at 185 and in O4) | Yes |
| 2 (A3, A4: two rows of the table "Floor versus no floor") | Yes |
| Sweep list, groups A and B, and the three one-clause notes | Carried out at every line the ruling lists. Two further places of the same kind remain (claims 1 and 2). |

## Part 3. The whole document

Over R1 to R5 I checked every labelled statement and its proof line by line. No proof and no displayed statement changed in this pass, except the narrowed clause of `prop:P12`(d).

Appendix H (3117) says what the sweep did not cover: "I did not re-read every sentence of the trade-off, answers and record sections against every statement". I read those parts for this round: the trade-off table and the four paragraphs of Section `sec:sigma` (1385–1417), Section `sec:constfloor`, the table and Q1 to Q3 of Section `sec:answers` (1444–1480), and the paragraphs "Scope" and "Meng's question" of Section `sec:changes` (815–824). I also searched the whole text for generic statements of the forms "a prior on λ adapts", "random λ … without a floor" and "a lower bound on λ". The two claims below are what I found. Everything else in those parts carries its hypotheses.

---

## Part 4. Claims

### Claim 1. The second copy of the "In one sentence" summary (line 824) was not swept

- **Location.** Section `sec:changes`, paragraph "Meng's question", added paragraph (line 824): "In one sentence: under a correctly specified likelihood a prior on λ adapts to a working order chosen too large; under general noise, with a lower bound on λ of the Theorem 1 order, it keeps the Theorem 1 rate and improves it on smoother truths, but still assumes bounded variation at the working order".
- **Claim.** This is the same sentence as the one that closes "Meng's story" in the Summary (line 132). The sweep corrected line 132 in three places and left line 824 as it was. Each of its three clauses drops a hypothesis and is false as written.
- **Evidence.** Line 132 now reads: "a prior on λ *with L1 and with L2 on every row of Table rates* adapts …; under A and B, a prior above the floor of the Theorem 1 order *with the floor-order window* keeps the Theorem 1 rate *at a fixed scale (and with the IG scale, with the tail Cn^{−1/(2r)} under (M))*, and the faster upper bounds hold *only under the further conditions of their rows*". Against line 824:
  1. *"A prior on λ adapts".* The fixed Gamma prior is a prior on λ, and under exact ALD it does not adapt (`prop:fg`; the same paragraph says so two sentences later).
  2. *"With a lower bound on λ of the Theorem 1 order, it keeps the Theorem 1 rate".* A floor alone supplies no window mass (line 302; Table `tab:check1`, row 4: "all mass at n^{2r} meets no window"). Example: the point mass at λ = n^{3r}, truth f_i = (i/n)^r (so V* ≤ r!), errors uniform on [−τ, 1−τ], fixed scale. As in the example the R5 judge checked, the posterior sits on {‖Dθ‖₁ ≤ n^{−2r}} up to mass e^{−cn^r} (here Q_* ≤ n surely), and by the separation fact (sep) of the proof of `prop:map` that set is outside {Δ_n²(θ − f) ≤ η}. So the posterior is inconsistent.
  3. *"And improves it on smoother truths".* P1 has such a lower bound, and at a fixed scale it has no rate faster than n^{−1+1/(2r)} at any truth of the class (`prop:P12`(d), `prop:B`). With σ sampled the faster rows of P2 and P3 are OPEN (O2(i)).
- **Severity.** Minor. The paragraph is in the statements section, which the text says is the source for the next theorem sheet (262). It is the kind of R3 F1 and R5 F1: a correction not carried to a duplicate.
- **Suggested fix.** Replace the sentence at line 824 by the sentence of line 132, or by a pointer to it.

### Claim 2. Q2: "random λ without a floor" has no L1 and L2

- **Location.** Section `sec:answers`, Q2, fourth item (line 1469): "Truth rougher, random λ without a floor. n^{−(2s−1)/(2s)}, the rate of Theorem 1 at the true order, under exact ALD (PROVED) or (em) (COND)." The first form of the second item (line 1467) has the same shape: "Truth smoother, random λ. … Without a floor: n^{−2r/(2r+1)} with no extra factor under exact ALD (Theorem V1, PROVED) or (em) (COND)".
- **Claim.** The item title is the hypothesis, as in the third item, which names "a floor prior with the floor-order window". For the fourth item it should name L1 and L2 for the truth's row. As written it covers the method's current prior, for which it is false.
- **Evidence.**
  1. The fixed Gamma prior Γ(a₀, b₀) is a random λ without a floor. The lower bound of `prop:fg` holds whenever ‖Dθ*‖₁ ≤ C₀ (1297). A BV truth of order s < r and radius V has ‖Dθ*‖₁ ≤ 2^{r−s}C_sV (proof of `thm:V1`, the BV row of (approx)), and a Sobolev truth has ‖Dθ*‖₁ ≤ Vn^{1−r}. So under exact ALD the posterior mass of {Δ_n² ≤ c₀(b₀/n)^{1/(r+1)}} tends to zero at these truths, and (b₀/n)^{1/(r+1)} is much larger than n^{−(2s−1)/(2s)} and than n^{−2r/(2r+1)}, because 1/(r+1) < ½ for r ≥ 2.
  2. The R5 ruling (F1) substantiated the same omission in O4 ("'a no-floor prior adapts' there also drops L2"). The sweep added the hypothesis in O4 (2728), in the table above Q1 (1446) and in the first item of Q3 (1474). Q2 lies between those two and was not changed.
- **Severity.** Minor. It is in the answer to Meng's second question. Item 1469 is the clear case; in 1467 the words "in three forms" can be read as "there are priors for which", so I list it as the place where the same clause would make the first form exact.
- **Suggested fix.** Line 1469: "Truth rougher, random λ without a floor, for a prior with L1 and L2 for the truth's row (the beta-prime prior, for instance; not the fixed Gamma prior)." Line 1467: "Without a floor, for a prior with L1 and L2 on the Sobolev row: …".

---

## Part 5. Notes that are not claims

1. Trade-off table, row "User constants" (1397): "none" for B0 and B1, against "κ …; for P4 also v and the rate". B0 has (a, α, β) and B1 has (a, b), which the user sets (line 739 counts "the shape constants of the prior" among what the user supplies). The cell is true if "user constants" means constants on which a condition of a theorem depends, and it can be misread. "None beyond the prior's fixed shape constants" would remove the other reading. Optional.
2. Line 1415: "Proposition C is … with noise that violates (L4b) …, so it contradicts neither Theorem A nor Theorem V2p". The conclusion is right. For Theorem V2p the reason is that (em) fails at σ₀ = 1, which follows from `prop:em`(d) because the density at the quantile is at most τ(1−τ); a failure of (L4b) alone would not give it (second counterexample after `prop:em`). One clause would make the reason exact. Optional.

No computation is requested.

## Verdict

1. Every line changed by the sweep agrees with its displayed statement in both directions; the R5 fixes resolve their points; no wrong step and no dishonest label found.
2. Two minor points remain, both sentences of the kind the sweep corrected elsewhere: the second copy of "In one sentence" at line 824, and the item "random λ without a floor" in Q2 (line 1469, with 1467).
3. Recommendation: accept the document; correct these two places.

**Claims filed: 2 — fatal 0, major 0, minor 2.**
