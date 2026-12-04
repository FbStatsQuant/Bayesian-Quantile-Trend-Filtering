# T21-APPX-1 close-out record

**What this is.** A close-out pass, not a review round. `APPX1_FINAL.tex` is `rounds/R2/merged.tex` (558 lines, 23 pp; last changed at dd5e3a8) with the six close-out items K1–K6 of `rounds/R2/rulings.md` (commit 89b840e, the rulings commit after 4082e33) applied verbatim, the header the Theory head ordered, and the judge's final-label table inserted as Table 8 (head's instruction of 12-04, for HQ). `APPX1_FINAL.tex` has 587 lines and `APPX1_FINAL.pdf` has 24 pages. No interpreter was used; pdflatex only. Nothing is committed.

**What did not change.** No number other than the six ordered by K1, K2 and K4. No proof step, verdict, certified entry or dagger. The Notes for WD keep their ruled text (W6 takes K4). The OPEN list is as ruled.

**Line numbers.** Lines 1–527 have the same number in the two files. The table occupies lines 529–556 of `APPX1_FINAL.tex` (28 lines, plus one blank line), so every later line moves by 29: R2 line 528–558 is final line 557–587. Tables 1–7 and all lemma numbers are unchanged; the new table is Table 8, on page 22.

## 1. Changed lines, relative to `rounds/R2/merged.tex`

Twenty-three lines changed and one table was inserted. "r:N" is the line number in `rounds/R2/merged.tex`; it is also the line in `APPX1_FINAL.tex` up to r:527, and r:533 is final line 562.

| Line | Item | Change |
|---|---|---|
| r:49 | K6 (title: head's choice) | Title → "T21-APPX-1 final: assumption checks on the simulation designs". |
| r:52 | Header (head's item 3) | New first sentence: "Signed off by the R2 judge (rulings commit after `4082e33`); close-out pass, not a review round." |
| r:52 | K6 | "PRE-REVIEW for round 2: … await the round-2 council." → "COUNCIL-CHECKED (rounds 1 and 2; judge sign-off in `rounds/R2/rulings.md`): the items C1 to C19 … were recomputed in round 1 (…), and the fix-introduced items (X1, X2, X4, X12, C20, C21 and the stale-restatement updates listed in `rounds/R2/unification.md`) in round 2." Verbatim. |
| r:52 | K6 | "Labels PROVED / COND / OPEN / FALSE are pre-review." → "… are final for this note; PROVED means proved and council-checked." Verbatim. |
| r:52 | Header (head's item 3; K6's closing note) | The round-2 editorial sentence ("This is the round-1 text with the judge's fixes X1 to X20 applied … the unification record lists every changed line.") no longer applies. It is replaced by: "This file is `rounds/R2/merged.tex` with the close-out items K1 to K6 and the final labels of the round-2 rulings applied; `APPX1_CLOSEOUT.md` lists every changed line." |
| r:55 | K6 | "(PROVED, pre-review)" → "(PROVED; council-checked R1/R2)". |
| r:224 | K6 | "Part (e): PROVED, pre-review;" → "Part (e): PROVED (council-checked R2);". |
| r:227 | K6 | "Label of every certified entry: PROVED, pre-review." → "Label of every certified entry: PROVED (council-checked R1; the mixed-normal columns and the four Beta f̲ cells of X12, R2). The printed entries in parentheses are numerical estimates, except those marked ᵃ." |
| r:247 | K1 | Mixed-normal lower-bound list: 0.539499 → 0.539497; 0.125030 → 0.125029; 0.103750 → 0.103749; 0.057160 → 0.057159; 0.030916 → 0.030917. The other four values and the rest of the line are unchanged. |
| r:252 | K2 | "the gap is at most 0.00014" → "the gap is at most 0.00015". |
| r:347 | K6 | "(pre-review)" → "(council-checked R1)". |
| r:362 | K6 | "Every entry PROVED, pre-review." → "Every entry PROVED (council-checked R1)." |
| r:398 | K5 | `\delta` → `\epsilon_0`, 3 occurrences (D12(a), second sentence). |
| r:400 | K5 | `\delta` → `\epsilon_0`, 2 occurrences (D12(c), last sentence). |
| r:408 | K5 | `\delta` → `\epsilon_0`, 4 occurrences (proof of (a) and (c)). |
| r:410 | K5 | `s^2` → `\nu`, 4 occurrences (proof of D12(d)). `s(u)φ(z_τ)` is kept. |
| r:425 | K3 | "b(κ) itself changes with σ₀" → "b(κ) itself can depend on σ₀". |
| r:439 | K6 | "Every entry PROVED, pre-review." → "Every entry PROVED (council-checked R1)." |
| r:469 | K6 | "PROVED, pre-review." → "PROVED (council-checked R1)." |
| r:470 | K6 | "PROVED, pre-review." → "PROVED (council-checked R1; the bound m̃₄, R2)." |
| r:492 | K6 | "uses a single-proposer result and should wait for the council." → "uses a single-proposer result (Proposition D12); the council checked it in rounds 1 and 2, and it may be used." |
| r:504 | K6 | "(pre-review)" → "(council-checked R1)". |
| r:508 | K4 | W6: "(u > 0.985, 0.960, 0.900 at τ = 0.93, 0.96, 0.99)" → "(u > 0.985, 0.961, 0.900 at τ = 0.93, 0.96, 0.99; cutoffs rounded up, exactly u > {11 + log₁₀(1 − τ)}/10)". |
| r:509 | K6 | "(pre-review)" → "(council-checked R1)". |
| r:527 | K6 | "PROVED (pre-review):" → "PROVED (council-checked R1/R2):". The rest of the paragraph, including the OPEN list, is unchanged. |
| new, final lines 529–556 (after r:527) | Rulings §5; head's instruction of 12-04 | **Table 8, "Final status of each entry family (R2 judge)":** the judge's final-label table, all twenty rows and every label verbatim from `rounds/R2/rulings.md` §5. Nothing else on or around these lines changes. |
| r:533 (final line 562) | K6 | "The fix-introduced items (…) await the round-2 council." → "The fix-introduced items (X1, X2, X4, X12, C20, C21 and the stale-restatement updates) were recomputed in round 2 by all three reviewers (`rounds/R2/rulings.md`, Section 4)." |

**Checks made after the edits.**
- `\delta` is untouched at r:403 (3 occurrences) and r:410 (1): the mixture half-separation, as K5 orders.
- No "pre-review" or "PRE-REVIEW" string remains in the file.
- Apart from the inserted table, the diff touches these 23 lines and no other; R2 lines 528–558 reappear as final lines 557–587, identical except r:533.
- The summary sheet still fits on page 1.
- The "fix-introduced" tags stay, as provenance (K6 allows it).

## 2. Final labels (rulings §5) and where each stands in the document

K6 is the relabelling: its line table replaces every "pre-review" label. The other label kinds keep their ruled wording.

| Entry family | Final label (rulings §5) | In `APPX1_FINAL.tex` |
|---|---|---|
| All four assumptions, 66 cells | PROVED (council-checked R1/R2) | r:55 |
| Table 3, certified entries | PROVED (council-checked R1; mixed-normal columns and the four Beta f̲ cells of X12, R2) | r:227 |
| Table 3, printed entries | numerical estimate; ᵃ entries analytic | r:227 |
| Lemma D5(e) | PROVED (council-checked R2) | r:224 |
| Tables 5 and 6 | PROVED (council-checked R1) | r:362, r:439 |
| Table 7, k = 1 and k = 3 | PROVED (council-checked R1; m̃₄, R2); sharp k = 3 value OPEN | r:469, r:470 |
| Table 7, k = 0 | informational only | r:471, unchanged |
| Coverage by a finite-exponent prior | COND | r:425, r:527, unchanged |
| The 23 daggered entries; the W1 sentence | FALSE | r:252, r:503, r:527, unchanged |
| Printed mixed-normal f̲ at six levels; sharp mixed-normal addends | OPEN | r:254, r:527, unchanged |
| σ learned, prior without the support condition | OPEN; EXISTING (T-11, O2) | r:527, unchanged |

**The judge's table is now in the document (Table 8, final lines 529–556).** Rulings §5 attaches a check status to some rows that K6's line table does not reach, for example "FALSE (council-checked: 19 in R1, 4 in R2)" for the daggers, "PROVED (council-checked R1)" for Table 2 and "PROVED (council-checked R2)" for the level set. The head ordered the full table inserted after r:527, so that every entry family carries its final status. It is copied verbatim: twenty rows, the same row order, the same labels and the same bold. The in-place labels of the table above are unchanged by the insertion.

## 3. Not applied, on purpose

- Rulings §7 (not ruled): "J = 4.075" at r:545 (C11), where (10/3)^(7/6) = 4.0740; and the stale note on m:73 in `rounds/R2/unification.md` §3. Neither is a K item.
- F2c (the two uses of c in the proof of Lemma D5) is ruled a nitpick; no rename.
- `rounds/R1/rulings.md` and `rounds/R2/unification.md` are records and are not edited. K1, K2 and K4 supersede the X2 ‡ list, X11 and the W6 text of the R1 rulings; K3 supersedes the X17 sentence.

## 4. What stays OPEN (rulings §6, unchanged in the document)

1. A sharp certified mixed-normal addend to V* at k = 2 (certified: at most 1.52 at the median and 1075 over the levels; numerical estimate 0.17 to 1.22).
2. The admissible side of the printed mixed-normal lower margins at τ = 0.25/0.75, 0.50, 0.90, 0.93, 0.96, 0.99.
3. A sharp mixed-normal addend at k = 3 (the crude bound m̃₄ is proved; no value tabulated).
4. EXISTING: contraction with σ learned and a prior without the support condition (T-11, O2).
