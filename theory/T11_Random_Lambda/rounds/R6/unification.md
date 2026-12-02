# T-11 R6 unification record

**PRE-REVIEW.** Written by the standing Fable adviser under `ADVISER_BRIEF.md` §9.3, after Sol's verdict COMPATIBLE (27 LOW, 6 COMPATIBLE, 0 EXTREME; `divergence_sol.md`), with the Theory head's four rulings.

- **Output:** `theory/T11_Random_Lambda/WRITEUP.tex` and `WRITEUP.pdf` (154 pp; pdflatex ×3; 0 errors, 0 LaTeX warnings, no undefined references; ends at `\end{document}`).
- **Not done:** no interpreter of any kind; nothing committed or pushed; no edit outside `WRITEUP.tex`, its build products and this file.
- F = `proposal_fable.tex`, A = `proposal_astra.tex`. Line numbers are those of the frozen base `6cbcd46`.
- No proof changes. **No displayed statement changes.** No label changes kind. No statement, remark, label or figure is added.
- Checked mechanically: no changed line of the base lies inside a theorem, proposition, corollary, lemma, remark or proof environment.

## 1. The head's rulings, as carried out

1. **l.622 (`thm:V2p`).** F's edit inside the statement is reversed; lines 617–626 are identical to the base. A's sentence stands just before the theorem (after l.616), marked as a reading convention added after R6.
2. **Label texts.** 519 and 1285 kept. 729 keeps F's clause on the prior for the exact-ALD rate and now also gives the upper polynomial cutoff, `(log n)² ≤ z_n ≤ (2κ)^{-1/r} n^{1/(2r)}`, as in the displayed row at 723.
3. **Union of the own sweeps.** Each one-sided edit was checked against the displayed statement it summarises (§2). Sol's two flags on the shared lines are applied (§3).
4. **Layout and record.** The `longtable` stays. Appendix I is the R6 record, extended with the Astra-sourced lines and a paragraph on the unification. Title date 2026-12-04.

## 2. Own-sweep edits: kept and dropped

**Fable-only: 28 lines, 27 kept, 1 dropped.**
Kept: 117, 127, 314, 318, 402, 519, 594, 598, 729, 742, 746, 805, 806, 833, 919, 920, 1033, 1202, 1251, 1252, 1285, 1379, 1449, 1479, 2712, 2758, 2795.

| Dropped | What F changed | Why it restores or corrects nothing a statement says |
|---|---|---|
| 444 (`sec:price` intro) | "its use beyond the floor order needs a prior that is not implemented" → "is applied in this note only to…" | The sentence explains where `thm:AL` is placed. It summarises no displayed statement, and the base wording is true of the candidates. Base wording restored. |

**Astra-only: 21 lines, 21 kept, 0 dropped.**
100, 128, 884, 917, 933, 1079, 1098, 1395, 1447, 1468, 2713, 2723, 2728, 2730, 2790, 2792, 2813, 2852, 2934, 3094, 3115.

Kept in substance but reworded (6 of the 21):
- 128, 1079: A's "with the constants in the worked example" → "with the constants of the proof in the worked example of Section `sec:notimpl`". The constants are the proof's; the figure is the example's.
- 1098: A's "working-class contraction results above a floor" → "the contraction results above a floor on the class of Theorem 1".
- 2723 (O2(ii)): A's second clause said `thm:AL` "alone gives no vanishing scale-tail bound in this setting". Now "is not shown to give a vanishing bound there", which asserts less. The first clause is A's: the base asserted that the scale "diverges more slowly than n", which is not proved here.
- 2934: "the learned-scale general-noise benchmark" → "a floored prior under general noise with σ sampled", the wording of Table `tab:pairing`.
- 3094: zero truth added for `prop:D`, as its statement has it.

## 3. Shared lines

**Sol's flag 1, moment sufficiency.** (M) is called sufficient and never necessary: 742 ("proved under (M), which is sufficient"), 1391 ("(M), which is sufficient for the tail"), 1403 ("(M) suffices for the floor-order tail"), 1413 (A's "suffices to make", replacing F's "is what makes"), 917 and 1417 (`thm:AL` "uses" (L4a′) "when triggered", replacing "needs"), 2714.

**Sol's flag 2, window exceptions.** The floor-order window is not extended to results with an explicit exception: 742 and 1391 now say that at a fixed scale no window is needed at polynomial truths (`cor:A1`(b)); 2714 uses A's "the positive adaptive bounds" in place of F's "every positive result", which would have covered `prop:L2nn` and `cor:A1`(b).

| Lines | Taken |
|---|---|
| 94, 169, 277, 521, 824, 1392, 1393, 1397, 1411, 1415, 1466, 1475, 1491, 2707, 2708, 2749, 2756 | F (same content, or F more explicit) |
| 818 | F, plus A's "and on the target" |
| 821 | F, plus A's "Under exact ALD" |
| 902, 1032, 1394 (P1) | A's wording, which names the posterior: "contracts no faster at any truth of the class of Theorem 1" |
| 1206 | F's "(M)", plus A's "under A/B" and "at the fixed or growing prior rates" |
| 1391 | F (the judge's wording), with A's "when triggered", "admissible targets" and the same window at the IG scale; flags 1 and 2 applied |
| 1394 | F's no-floor cell; A's "in the worked example" for the late onset |
| 1403 | F, plus the tail for which (M) suffices (A) |
| 1413 | F's window clause; A's "suffices" |
| 1417 | F's class; A's "for i.i.d. noise and a polynomial truth" for `prop:D`(c); A's removal of "the fitted scale follows the noise" |
| 1467, 1469 | F; A's explicit A/B + (em) route at a fixed scale with its theorem; A's class for the minimax bound |
| 1476 | F, plus A's range `1 ≤ β_n ≤ log n` and P2's rate `b₀n^{-(k+1)}` |
| 1519, 2709 | A's regime (fixed b₀, a₀ = O(n)); at 2709 also A's k ≥ 1 |
| 2702 | F |
| 2714 | F's first half with A's "mass e^{-o(n)} on the specified windows" and "under A and B alone"; A's second half |
| 2739 | Combined: heuristic predictions for the posterior of λ, unproved even if O1 held |
| 2823 | F's spread sentence; A's noise routes for `prop:high` and "need not hold" |

## 4. Edits of my own made in the unification

Two, both on shared lines and both removing an overstatement:
- **1417:** "the failure of `prop:D` needs a clustered law and an extreme τ" → "is proved for". The proposition shows failures; it does not show that none exists elsewhere.
- **917:** "So learning the ALD scale adds…" → "So in the results proved here learning the ALD scale…, and uses a moment condition on the noise, which is sufficient and is not shown to be necessary law by law."

## 5. Kept in force

Every label kind; PRE-REVIEW; one quantile level; "partly true"; "a deterministic λ is not proved to …"; HQ ruling 3 with its binding wording; no n^{2.5} correction; stored λ under re-examination; `prop:B`'s contrast as proof only. Padilla Lemmas 19 and 24 appear only as lemmas that fail as stated.

## 6. Points for the head

1. **`THEOREM_SHEET_v2`:** nothing to carry over; no statement changed.
2. **Two wordings of mine in §4** go beyond both proposals. Each weakens a claim. Reverse them if the unification should hold only what one proposal had.
3. **Row heading "Noise assumption needed" (l.1391)** is the base's. The cell now says "suffice"; the heading still says "needed". I left it, since neither proposal touched it.
4. **Coverage.** Between the two sweeps every non-proof section has now been read against its statements: A reports the Summary, claim table, prior tables and captions, which my pass covered only by search.

## Head's edit after unification (2026-12-04)
- l.1393, the row heading of "Floor versus no floor": "Noise assumption needed" becomes "Noise assumptions under which the results are proved". The cells now say "suffice", and "needed" asserted a necessity that is not proved. Recompiled clean, 154 pp.
- The adviser's two weakening wordings (l.917, l.1417) are accepted.
