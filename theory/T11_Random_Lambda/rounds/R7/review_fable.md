# T-11 round R7 · Reviewer 1 (Fable)

Reviewed: `rounds/R7/base/WRITEUP_cf5d81e.tex` (frozen copy). Line numbers refer to that file.
Read first: `R7_TASK.md`, `REVIEWER_BRIEF.md`, `rounds/R6/rulings.md`, my own R6 review. Under `rounds/` I opened nothing else.
No interpreter was run (no R, no Python). Nothing was committed or pushed.
No proof uses a lemma of Madrid Padilla and Chatterjee (2022).

**Result in one paragraph.** I file no claims. Every line changed since R6 agrees with its displayed statement in both directions: no hypothesis is missing, none is added that the statement lacks, and no necessity or exactness is overstated. The three R6 fixes resolve their points, and the sweep list (groups A and B) and the four one-clause notes are carried out at every line the ruling names. No proof and no displayed statement changed. In the whole-document pass I found no wrong step, no dishonest label and no overclaiming frame. Two sentences keep an older, shorter wording that is true in its own sentence; I record them as a note, not as a claim.

**How I found the changed text.** A line-number-only `git diff --no-index` of the R6 base against the R7 base, as the task allows: 73 hunks. I read every changed line with a word-level diff of those lines, and compared each with the statement it cites.

---

## Part 1. The lines changed since R6

"OK" means: I compared the changed sentence or cell with the displayed statement and found the hypotheses and the conclusion the same.

| Group (lines) | Statement compared | Result |
|---|---|---|
| Fix 1: the second "In one sentence" (826) | Now a pointer to the sentence that closes "Meng's story" in the Summary (132), which carries L1, L2 on every row, the floor-order window, the scale treatment, (M) and the conditions of the faster rows | OK |
| Fix 2: Q2 (1467–1470) | Second item: "for a prior with L1 and with L2 on the Sobolev row", with `thm:V1` and `thm:V2p` named for the two noise routes; polynomials "above a floor", for (log n)² ≤ x_n ≤ (2κ)^{−1/r}n^{1/(2r)}, tail C/x_n (row (c) of `cor:A2` and `cor:A2L`). Third item: BV truths of order s and fixed radius, the two noise routes of `prop:high`. Fourth item: "a prior with L1 and with L2 for the truth's row (the beta-prime prior, for instance; not the fixed Gamma prior)"; `prop:minimax` with its class and its noise law | OK |
| Fix 3: table "Floor versus no floor" (1392–1399) | Row 1, floor column: the window for the rate of Theorem 1; (L4b) for P2, P3 and (L4a) for P4 at a fixed σ, where (L4) is triggered; with σ learned, (M) for the tail Cn^{−1/(2r)}, and (L4a′) for P4 only; the (L4b) route with σ learned OPEN. This is `thm:A`, `cor:A1`, `cor:A2`, `cor:A2P4`, `cor:A1L`, `thm:AL`, `cor:A2L` and O2(i). Row 4: P1 by `prop:B`; P2, P3 and P4 with their conditions. Rows 2, 3, 5 and "User constants": the scale at which each theorem holds; "a prior with L1 and with L2 for the truth's row"; the class; "none that a theorem constrains" | OK |
| `prop:B` wording: 127, 904, 921, 1034, 1204, 1253, 1381, 1448, 1467, 2708, 2824 | "Its posterior contracts no faster at any truth of the class of Theorem 1"; a bound on the posterior spread, not on the error of an estimator (label, 534) | OK |
| `prop:L2nn` wording: 117, 277, 314, 402, 594, 935, 2713, 2731, 2853 | "Not necessary for the posterior rates", "under exact ALD" | OK |
| `thm:V1`, `thm:V2p`: 598, 617, 731, 807, 823, 1287, 1414, 1418, 1476, 2750 | "L2 on every row" where one fit adapts; "L2 for the truth's row" or "on the Sobolev row" where one rate is meant; the reading convention before `thm:V2p` (617) says what the proof gives (each row on which L2 holds) and is outside the displayed statement | OK |
| `cor:A1L`, (M): 100, 521, 744, 748, 919, 1404, 1414, 1418, 2759 | Part (c) with the floor and the floor-order window; (M) "sufficient"; the term P(n⁻¹Q_* > H); (L4a′) "when triggered" | OK |
| `prop:knot`: 807, 921, 1480, 2709 | "A class that contains the working-order knot"; "under exact ALD" | OK |
| `prop:C`, `prop:D`, `prop:B1`, `prop:em`(d): 919, 1034, 1416, 1418, 1450, 2703, 3095 | 1416: `prop:C` does not contradict `thm:A` because its priors have mass near constants (L3 fails), and does not contradict `thm:V2p` because (em) fails at σ₀ = 1; the density at the quantile is 1/(2B_U) in (a) and ¼ in (b), (c), continuous there, so `prop:em`(d) applies. 1418: `prop:D`(c) "for i.i.d. noise and a polynomial truth" | OK |
| Remaining statements-section edits: 94, 169, 318, 519, 820, 835, 886, 1081, 1100, 1208, 1492, 1520 | "Genuine faster targets" for (L4a) (label of `cor:A2`, `prop:tlg`(c)); (L4) "when it is triggered"; the class and the conditions of each result; P1's window "for a fixed κ′ > κ"; `prop:cap`: the bound holds at every n, its consequence for the growth exponent is asymptotic | OK |
| Section `sec:open` and the records: 2703–2759, 2791–2853, 2935, 3116 | The False list no longer says "it needs" (2713–2715) and states what is proved and what is OPEN (O5, O2(iii)); O2(ii) no longer asserts a growth rate that is not proved (2724); the simulation proposal marks its predictions as heuristic (2740); the R0 and R1 records mark states that later rounds superseded | OK |
| Title, Status, Appendix I (61–64, 3122–3215) | The record lists the changes I found. | OK |

**Necessity or exactness overstated in a changed line.** None found. Where the old text said "needs", "must satisfy" or "adds", the new text says "uses", "is proved under" or "suffices".

## Part 2. The R6 fixes

| Fix | Resolved? |
|---|---|
| 1 (F1, Ne3: line 824) | Yes |
| 2 (F2, Ne2: Q2) | Yes |
| 3 (Ne1: two cells of the trade-off table) | Yes |
| Sweep list, group A (eight sentences) and group B | Carried out at every line the ruling names |
| Notes A1 to A4 | Applied: 94 and 169; the reading convention at 617; 277; 1412 |

## Part 3. The whole document

Over R1 to R6 I checked every labelled statement and its proof line by line. No proof and no displayed statement changed in this pass.

For this round I searched the text outside the proofs for the kinds of sentence that the last four rounds found: statements of necessity ("needs", "must", "requires", "is necessary"), of adaptation or of no gain ("adapts", "gains nothing", "nothing faster", "cannot", "is safe", "is immune"), and generic statements about "a prior above the floor", "a floor prior", "random λ" and "a prior on λ". I read each hit in its sentence. Each one now carries its hypotheses, or is a question, a heading, a quoted claim that the text refutes, or an explanation of a proof step.

Not re-derived in any round: the constants of (F3), (F4), (F6) quoted from the paper's appendix; the Lean files; the mixed-normal and Beta columns of Table `tab:l4b`.

**Labels, framing, the questions.** Every label of kind is as in the R6 base. No finite-n prediction is drawn from an asymptotic bound; every slope status is pending; "oracle-free" is not used as a description of a result. "Partly true" is correctly argued for Meng's three questions, and the answers to Q1, Q2 and Q3 now name the prior, the scale treatment and the noise route of each rate.

---

## Part 4. Claims

None.

---

## Part 5. Notes that are not claims

1. Two sentences keep "gains nothing" or "gets nothing faster" where the sweep elsewhere writes "its posterior contracts no faster at any truth of the class of Theorem 1":
   - line 125: "at a fixed scale its posterior keeps spread n^{−1+1/(2r)} even on polynomials (Proposition B): it gains nothing on smoother truths";
   - line 1477: "the rate of Theorem 1 is PROVED at a fixed scale under A and B alone …, and P1 gets nothing faster at a fixed scale (Proposition B)".

   Each is true in its own sentence: line 125 states the spread bound and the class before the colon, and line 1477 speaks of the posterior rate that the same sentence names. The uniform wording could be used in both. Optional.

No computation is requested.

## Verdict

1. No claims: every line changed since R6 agrees with its displayed statement, and the three R6 fixes and the sweep list resolve their points.
2. No wrong step, no dishonest label and no overclaiming frame found anywhere in the document; one optional wording note.
3. Recommendation: accept the document as it stands.

**Claims filed: 0 — fatal 0, major 0, minor 0.**
