# T21 R2 unification record (standing Fable proposer; merge under T23; PRE-REVIEW)

**Output.** `rounds/R2/merged.tex` and `merged.pdf` (31 pages; page 1 is the decision sheet). Base: `rounds/R1/merged.tex`. Sol's rating: COMPATIBLE (9 LOW, 9 COMPATIBLE). No interpreter was run. Nothing is committed. As the merger I marked none of my own steps as checked, and no label is upgraded. Line numbers are lines of `rounds/R2/merged.tex` unless marked "R1".

## 1. Source and line range for each fix

| Fix | Source | Lines | What the merged text says |
|---|---|---|---|
| X1 | Astra | 199 | Def. 3 takes `t_n` in [0, ∞). One sentence says the four displayed sequences are admissible as they stand, and so is any of them cut at 1. |
| X2 | combined | 557, 564, 566, 666 | `G_n = δ_{ℓ_n}` for r < n ≤ κ² in Prop. 15, its proof, its draw (Astra) and H2 Q1. |
| X3 | both | 285 | Onset depends on the prior only through (κ, κ′, B_1, n_1, n_S). |
| X4 | combined | 89, 597, 606–610, 644 | Default α = 1 (Astra; HQ). Two kernels with weights, Gamma and scalar cases, U > 0 a.s., asymmetric-Laplace log ratio (both). |
| X5 | combined | 88, 374–396, 425, 572, 576–580, 584–590, 592, 594, 689 | Option (a). Lemma R2.1 at half the mean with the explicit constant (Fable). Prop. 16(b) two-sided, 16(f) one onset bound (Fable). "EXISTING" limited to the Chernoff bounds (Astra). G-L comparison at the floor ℓ_n (both). |
| X6 | both | 647, 652 | Row 9 "at τ = ½"; "2c < ℓ_n". |
| X7 | both | 78, 763 | `prop:B` scoped on the sheet; N4 holds at every τ. |
| X8 | both | 448 | Cor. 10 names τ = ½, σ_0 = 1, zero truth, margins (1, ¼, ¼). |
| X9 | combined | 96, 622, 637–648 | D4 split on the sheet and in two table columns. Item 7's body says "not assessed as natural" (Astra). |
| X10 | combined | 68, 104, 190, 193, 196, 360, 696 | Lemma 2(f); slack sentence in the judge's wording; D_0 uses unit-scale constants, hence σ_0. |
| X11 | Fable, with one clause from Astra | 78, 104, 264, 488, 490–511, 698, 762 | Prop. R2.3; FALSE at a prescribed floor; OPEN only at intermediate orders or for a floor-quantified converse. Astra's clause: the window at the prescribed floor also holds. |
| X12 | combined | 96, 362–371, 398–410, 646, 652, 697 | `b(κ)`; three cases at a named floor; Prop. R2.2 with the factor ½ (Astra), which covers b = 0. Row 8 gives the two sufficient thresholds. |
| X13 | Astra's scope, Fable's placement | 96, 203, 360, 425, 761 | H is an exceedance level; (T) does not bound the mean; mean comparison only under concentration; direction of the σ_0 effect. |
| X14 | Astra | 264 | Denominator step of `eq:evcomp` cited; `lem:under`(ii) quoted as a restricted expectation on a set that is empty at the headline target. |
| X15 | both | 554, 666 | The judge's provenance sentence, in both places. |
| X16 | combined | 681 | Exact mass; check at n = 30 for β = 1 (Astra); 0.074 and 0.138 for β = 1000 (Fable's digit). |
| X17 | both | 530, 743–748, 752 | Rows E1–E5 (Astra's IDs, those of rulings §3); P2 default mass tagged NEW. |
| X18 | combined | 662, 667 | Hypotheses of `cor:A1L` in full. Convexity sketch, labelled "unchecked, not claimed"; ψ = σλ stays OPEN. |
| H2 rulings | combined | 98, 656, 668, 674, 675, 683, 760 | Q1, Q5, Q3 rulings stated in place, marked "Ruling". |
| HQ notes 1–2 | merge | 358, 521, 674, 675 | D4's learned-σ clause and "κ is not a user setting" quoted verbatim; κ is a fixed default the user never sets. |

## 2. Sol's conflicts

| Conflict | Resolution |
|---|---|
| X1, envelope convention | One convention: `t_n ∈ [0, ∞)`. No displayed bound is clipped. The sentence at R1 l.197 with `min{1, C_T/d_n}` stays true, since a clipped sequence is admissible. |
| X2, early conditional draw | Both the prior and the draw have the early branch (557, 566). The sheet row keeps the family name only: with the qualifier it took a second line, and the branch is empty at the default κ. |
| X4/X9, ramp-Pareto default | α = 1 (HQ). D4 test (iv) is "yes" for row 6. Item 7 says "not assessed as natural" in the body, the sheet and the table. |
| X5/X12, order and exactness | Two-sided bound at x = ½ only. At other fractions the text gives the Chernoff lower bound on the exponent. "At the rate" is removed. The equality witnesses cover b ∈ [0, ∞). |
| X12, D4 wording | The heading of Section 6(i) has no D4 verdict. The D4 bullet is limited to the clauses about the exponent. |
| X13, scale and onset | Section 12 gives the direction of H only. The onset is mentioned once, in Section 6, through Prop. 16(f). |
| X14, object and constants | The text quotes the pointwise step in the proof of `lem:under`(ii). The evidence bound has "a constant C that depends only on c and r", so N2's symbol C(c, r) is not reused. |
| X16, digit and tail wording | 0.074 at n = 150 (exact value 82.67/1110.23 = 0.0745). The R1 phrase "a Pareto tail" stays: A14 was ruled NITPICK and no fix orders the change. |
| X18 and H2 | The sketch carries the label "unchecked, not claimed". In Q5 the ruling replaces the R1 sentence that deferred to the judge; the unit condition is in the ruling's words, followed by HQ's clause. |

## 3. NEW statements: kept or deferred

| Statement | Decision |
|---|---|
| Lemma 2(f) (190, 193) | **Kept**, X10(a). |
| Lemma R2.1, half-mean Gamma bound (374–396) | **Kept**, X5(a). Also gives b(κ) = c_aψ(½) for the Gamma with shape c_a n (366). |
| Prop. 16(b) second sentence; Prop. 16(f), one onset bound (572, 576–580, 584–590) | **Kept**, X5(a). |
| Prop. R2.2, three cases with equality witnesses (398–410) | **Kept**, X12. |
| Prop. R2.3, both counterexamples (490–511) | **Kept**, X11. |
| Early point mass and draw (557, 566); α = 1 (597) | **Kept**, X2 and X4 (HQ note 3). |
| Convexity sketch (667) | **Kept as a labelled sketch**, X18; not claimed. |
| Gamma bound at an arbitrary fraction x; exact exponent ψ(x) log(en) | **Deferred**, item 1. |
| Every-H coverage of the Gamma with shape c_a n | **Deferred**, item 2. |
| Asymptotic onset form exp{H/ψ(½) − 1 − o(1)} | **Deferred**, item 3. |
| A5 rare-outlier array | **Deferred**, item 4. |
| Converse under concentration; the 10^19 illustration | **Deferred**, item 5. |
| Evidence inequality with explicit constant | **Deferred**, item 6. |
| Monotonicity of b(κ) | **Deferred**, item 7. |

The deferred list is Section 13 of `merged.tex` (768–780): one line each, unreviewed and not claimed.

**Editorial only:** the R2.n theorem counter (12–15); layout comment, side margins 0.6in → 0.5in, header line, sheet body `\small` → `\footnotesize` (53–55, 60); the "Round 2 (editorial note)" paragraph (101–103). The layout change is what keeps the sheet on page 1. No sheet content was cut.

## 4. Every changed line range, relative to `rounds/R1/merged.tex`

| Lines in R2 `merged.tex` | R1 lines | Content |
|---|---|---|
| 12–15 | inserted after 11 | editorial: R2.n counter |
| 53–55, 60 | 49–50, 55 | editorial: layout, header |
| 68 | 63 | sheet, Λ3S(H) row (X10) |
| 78 | 73 | sheet, Necessity (X11, X7) |
| 88–89 | 83–84 | sheet rows 5, 6 (X5, X4) |
| 96, 98 | 91, 93 | sheet, flag and H2 paragraphs (X9, X12, X13; rulings) |
| 101–104 | 96 | editorial note; Status paragraph (X10, X11) |
| 190 | inserted after 181 | Lemma 2(f) (X10) |
| 193, 196 | 184, 187 | proof of Lemma 2; "Which draft form" (X10) |
| 199, 203 | 190, 194 | Def. 3 (X1, X13) |
| 264 | 255 | Remark 6 (X14, X11) |
| 285 | 276 | Theorem II, onset sentence (X3) |
| 358 | 349 | D4 quotation (HQ notes 1–2) |
| 360 | 351 | level H; D_0 (X13, X10) |
| 362–371 | 353–358 | Section 6(i) (X12) |
| 374–396 | inserted | Lemma R2.1 with proof and label (X5) |
| 398–411 | inserted | Prop. R2.2 with proof and label (X12) |
| 425 | 374 | onset paragraph (X5, X13) |
| 448 | 397 | Cor. 10 (X8) |
| 488 | 437 | total-mass bullet (X11) |
| 490–511 | inserted | Prop. R2.3 with proof and label (X11) |
| 521 | 448 | D4 tests: pointer to the learned-σ clause (HQ note 1) |
| 530 | 457 | Prop. 12 label (X17) |
| 554 | 481 | Prop. 14 label (X15) |
| 557, 564, 566 | 484, 491, 493 | Prop. 15, proof, label (X2) |
| 572, 576–580, 584–590, 592 | 499, 506, 508 | Prop. 16(b), (f), proof, label (X5) |
| 594 | 510 | "The analysis level is free" (X5) |
| 597, 606–610 | 513, 522 | Prop. 17 and its label (X4) |
| 622 | 534 | Prop. 18 label (X9) |
| 637–648, 652 | 549–560, 564 | `tab:verif` and its note (X9, X4, X12, X6) |
| 656 | 568 | H2 intro (rulings) |
| 662, 666–668 | 574, 578–580 | H2 Q1 (X18, X2, X15; ruling) |
| 674–675 | 586–587 | H2 Q5 (ruling; HQ notes 1–2) |
| 681, 683 | 593, 595 | H2 Q3 (X16; ruling) |
| 689 | 601 | G-L comparison (X5) |
| 696–698 | 608–610 | Section 10, items 1–3 (X10, X12, X11) |
| 743–748, 752–753 | 655; inserted | `tab:sp` rows E1–E5 and note (X17) |
| 760–763 | 665–668 | Section 12 (rulings; X13, X11, X7) |
| 768–780 | inserted after 672 | Section 13, Deferred results |

Every other line is identical to `rounds/R1/merged.tex`.

## 5. Pre-council corrections (`sweep.md`, PLAN_FINAL D8)

Wording, quotation and record-keeping only. No new claim, no label upgrade, no change to a displayed inequality or a proof. Every edit is inside a line that §4 already lists, so **no changed range moves** and the file still has 781 lines. The decision sheet still fits on page 1 (31 pages). The sweep's observation O1 (C4/C5 still labelled unchecked) is not acted on: no X-item covers it.

**Must-fix**

| ID | Line | Fix |
|---|---|---|
| A1 | 368 | Section 6(i), first bullet: "…holds at the floor κ and, if Λ1 holds at that floor, Theorem II covers A/B ∩ (T)(H, t)", as in Prop. R2.2(a). |
| B1 | 358 | D4 quotation: the clause "κ is not a user setting" is now quoted in full, with its last two sentences (T-11's wording "a user constant"; the v1.1 errata). The lead-in now names what is omitted: only the parenthesis "(HQ, 12-03, after the R1 judge's flag)" after the first heading. |
| B2 | 674 | H2 Q5, ruling, condition 2: appended "and that κ changes M, C and the onset but not the validity of either theorem", as in rulings §4.4. |

**Should-fix**

| ID | Line | Fix |
|---|---|---|
| A5 | 592 | Label of Prop. 16: "Part (f) in this form, with the explicit constant c_1, is single-proposer (Fable); the Astra fix has only the asymptotic form, which is deferred (Section 13, item 3)." |

**Nits**

| ID | Line | Fix |
|---|---|---|
| A2 | 425 | "the onset of the hypothesis is also bounded from below", followed by Prop. 16(f)'s caveat: it bounds what the proof certifies and does not say that the posterior fails to contract at a smaller n. |
| A3 | 78 | Sheet: "Necessary decay of the total mass p_n below a prescribed floor (every τ): FALSE". |
| A4 | 78, 264 | The second OPEN item is restored on the sheet and in Remark 6: "a converse quantified over the analysis floor". |
| A6 | 747 | `tab:sp` row E4, "Proved by": "both; listed by fix X17". |
| C-nit1 | this file, §3 and §4 | Lemma 2(f) is recorded as line 190, inserted after R1 l.181; lines 193 and 196 map to R1 l.184 and l.187. Section 13 is recorded as 768–780, inserted after R1 l.672. |

Not applied: nothing; every sweep finding has a fix above.
