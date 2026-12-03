# T21 Phase A close-out record

**Output.** `theory/T21_Natural_Prior/PHASE_A_FINAL.tex` and `PHASE_A_FINAL.pdf` (32 pages; page 1 is the decision sheet). Base: `rounds/R2/merged.tex` at commit 53b8f6c (unchanged since). This is a bookkeeping pass on ruled text. It is not a review round.

**Method.** No interpreter was run. Nothing is committed. pdflatex was run in a scratch folder (three passes, no undefined reference, no overfull box); only the PDF was copied here.

**Line numbers.** The file still has 781 lines and every edit is inside an existing line, so a line number below is the same in `rounds/R2/merged.tex` and in `PHASE_A_FINAL.tex`.

**What did not change.** No statement, proof, displayed inequality or number. No label PROVED / COND / OPEN / FALSE. The X18 sketch (l.667, "unchecked, not claimed") and the Section 13 deferred list (l.768–780) are as they were.

**Sources for the check status.** R1 = `rounds/R1/rulings.md`; R2 = `rounds/R2/rulings.md`.

## 1. Every changed line, with the item it serves and the supporting ruling

| Line | Where | Item | Change | Supporting ruling |
|---|---|---|---|---|
| 55 | header line | header | "Phase A final (T21): assumption set and menu SETTLED by the R2 judge (rulings 53b8f6c); close-out pass, not a review round". Set in `\footnotesize` so that it stays on one line. | R2 §6 |
| 76 | sheet, Theorem II | close-out 1 | "PROVED, pre-review; two of its seven steps have no second derivation yet" → "PROVED, council-checked (R1): all seven steps". | R1 §3, C1–C7 checked; R1 §5 and R2 §5, Theorem II "NEW, PROVED, council-checked" |
| 78 | sheet, Necessity | close-out 1 | Prop. 11: "single-proposer (Fable)" → "council-checked (R1), Fable proposal". | R1 §3, S2 and S3; R1 §5, "Cor. 10, Prop. 11: NEW, PROVED, council-checked" |
| 83 | sheet, menu table header | close-out 1 | "Label (all pre-review) and provenance" → "Label and provenance; every NEW part is council-checked (R1)". | R1 §3, S4–S7 and S9; R1 §5, priors 3–7 and negative control (a) |
| 86, 89, 90, 91 | sheet, rows 3, 6, 7 and control (a) | close-out 1 | "single-proposer" tags retired; the proposer stays named ("Fable proposal", "Astra proposal"). | R1 §3, S5, S4, S6, S9, and its closing sentence: the single-proposer tags can be retired after round 2 |
| 101 | note before "Status and method" | header | The round-2 editorial note is replaced by a "Phase A final (T21)" note: settled by the R2 judge; what this pass changes; pointer to this record. The two sentences on the round-2 statements and on Section 13 are kept. | R2 §6 |
| 104 | Status and method | close-out 1 | "all pre-review" → "as ruled". Adds what "council-checked (R1)" and "(R2)" mean, and that every check status is taken from the rulings. Tense of the single-proposer sentence. | R1 §3, §5; R2 §3, §5 |
| 190 | Lemma 2(f) | close-out 1 | "pre-review" → "council-checked (R2)". | R2 §3, row 1; R2 §5, Λ3S row (class-free form) |
| 261 | Lemma 5, label | close-out 1 | "PROVED, pre-review" → "PROVED, council-checked (R1)". | R1 §3, C1–C3 checked; R1 §4.1 |
| 287 | Theorem II, label | close-out 1 | "PROVED, pre-review" → "PROVED, council-checked (R1)"; after "C4 and C5 were not": "The round-1 council checked all seven". | R1 §3, C1–C7; R1 §5 and R2 §5, Theorem II |
| 371 | Section 6(i), fourth bullet | close-out 1 | "(single-proposer)" → "(council-checked (R1), Fable proposal)". | R1 §3, S3 |
| 396 | Lemma R2.1, label | close-out 1 | "pre-review" → "council-checked (R2)". | R2 §3, "Lemma R2.1 and c_Γ"; R2 §5, prior 5 |
| 410 | Prop. R2.2, label | close-out 1 | "pre-review" → "council-checked (R2)". | R2 §3; R2 §5, "Λ3S at a named floor" |
| 439, 453 | Cor. 10, title and label | close-out 1 | "pre-review; single-proposer (Fable); for the council" → "council-checked (R1); from the Fable proposal; row S1". | R1 §3, S1; R1 §5 and R2 §5, Cor. 10 |
| 455, 478 | Prop. 11, title and label | close-out 1 | "pre-review; single-proposer (Fable); not checked by anyone else; for the council" → "council-checked (R1); from the Fable proposal; rows S2 and S3". | R1 §3, S2 and S3; R1 §5 |
| 482 | "Sufficient and necessary", first bullet | close-out 1 | "single-proposer (Fable)" → "council-checked (R1), Fable proposal". | R1 §3, S2 and S3 |
| 511 | Prop. R2.3, label | **R3-1** and close-out 1 | R3-1: the sentence "The necessity results at constant windows (N1 to N3, …) are not affected." is replaced by the judge's three sentences, word for word. Close-out 1: the two examples "pre-review" → "council-checked (R2)". The label's other sentences are unchanged. | R2 §4, R3-1; R2 §3, Prop. R2.3(a) and (b); R2 §5, "examples NEW, PROVED, council-checked" |
| 530 | Prop. 12, label | close-out 1 | exact P2 default mass: "is NEW" → "is NEW, council-checked (R1)". | R1 §3, E1; R2 §5, prior 1 |
| 554 | Prop. 14, label | close-out 1 | window mass "NEW" → "NEW, council-checked (R1)"; "single-proposer (Fable) and is on the list" → "from the Fable proposal, council-checked (R1), and is row S5". | R1 §3, S5; R1 §5 and R2 §5, prior 3 |
| 566 | Prop. 15, label | close-out 1 | verification "NEW" → "NEW, council-checked (R1)". | R1 §3, S7; R1 §5 and R2 §5, prior 4 |
| 575 | Prop. 16(e) | close-out 1 | "single-proposer, Fable" → "council-checked (R1), Fable proposal". | R1 §3, S8 (checked; not a round-1 claim) |
| 576 | Prop. 16(f) | close-out 1 | "pre-review" → "council-checked (R2)". | R2 §3, "Prop. 16(f) and c_1" |
| 592 | Prop. 16, label | close-out 1 | "PROVED, pre-review" → "PROVED, council-checked (R1)"; (b) and (f) "pre-review" → "council-checked (R2)"; (f) "is single-proposer (Fable)" → "is from the Fable fix only"; (e) "is single-proposer" → "is from the Fable proposal only, council-checked (R1)". | R1 §5 and R2 §5, prior 5; R2 §3; R1 §3, S8 |
| 596, 606 | Prop. 17, title and label | close-out 1 | "pre-review; single-proposer (Fable)" → "council-checked (R1); from the Fable proposal"; "until the council has checked them the item is not two-proposer" → the round-1 council checked the masses (S4), the round-2 council the draw and α = 1. | R1 §3, S4; R1 §5 and R2 §5, prior 6; R2 §3, ramp-Pareto row |
| 612, 622 | Prop. 18, title and label | close-out 1 | "pre-review; single-proposer (Astra)" → "council-checked (R1); from the Astra proposal"; "still goes to the council" → "went to the council, which checked it in round 1 (row S6)". | R1 §3, S6; R1 §5, Laplace row |
| 631 | Prop. 19, label | close-out 1 | half-Cauchy mass line: "single-proposer (Fable)" → "council-checked (R1), from the Fable proposal". | R1 §3, S9; R1 §5, negative control (a) |
| 634 | `tab:verif`, caption | close-out 1 | "All labels are pre-review. SP = single-proposer." → "Check status as ruled: council-checked (R1) is the round-1 council's check." | R1 §5 |
| 641–645 | `tab:verif`, rows 3–7 | close-out 1 | "council-checked (R1)" added to the NEW parts; "SP Fable", "SP Astra" → "council-checked (R1), Fable / Astra". | R1 §5, priors 3–7; R1 §3, S4–S7 |
| 666 | H2 Q1 | close-out 1 | general P4 bound: "single-proposer (Fable)" → "from the Fable proposal, council-checked (R1)". | R1 §3, S5; R1 §4.4 Q1 |
| 698, 699 | Section 10, items 3 and 4 | close-out 1 | "pre-review, single-proposer" → "council-checked (R1), from the Fable proposal"; "The council checks the masses" → "The round-1 council checked the masses". | R1 §3, S1–S4; R1 §5 |
| 706 | Section 11, first paragraph | close-out 1 | "The council checks every line" → the round-1 council checked every line; C1–C7 and S1–S14 are council-checked (R1), each from outside its author's family. | R1 §3 |
| 713–720 | `tab:c17` | close-out 1 | Third column header → "What the council was asked, and the status". Each of C1–C7 ends with "Council-checked (R1)". In C4 and C5, "and is unchecked" / "and unchecked" is removed. | R1 §3, C1–C7 |
| 752 | note under `tab:sp` | close-out 1 | Adds the check status of S1–S14 and E1–E5, as ruled (see Section 2 below for E3, E4, E5). | R1 §3; R2 §2 (X12, X6, X4) and §3 |
| 759 | Section 12, first bullet | close-out 1 | "The unchecked steps" → "The unchecked steps: none remain"; C4, C5 and `tab:sp` were checked by the round-1 council, the fix-introduced statements by the round-2 council. | R1 §3; R2 §3 |

As ranges: 55; 76; 78; 83; 86; 89–91; 101; 104; 190; 261; 287; 371; 396; 410; 439; 453; 455; 478; 482; 511; 530; 554; 566; 575–576; 592; 596; 606; 612; 622; 631; 634; 641–645; 666; 698–699; 706; 713–720; 752; 759. Every other line is identical to `rounds/R2/merged.tex`.

## 2. Points where I did not write "council-checked", or wrote it with care

- **E4** (the `prop:C`(c) laws leave every (T)(H, t)). R1 §3 says it was checked "by the Fable reviewer only, which is the same family as one co-author", and that the judge verified it. The note at l.752 says exactly that and does not call it council-checked.
- **E3 and the item-6 draw of E5.** R1 §3 says both were checked and did not stand as written. The note at l.752 says so, and that their round-2 restatements (X12, X6, X4) are resolved; only the item-6 draw is called council-checked (R2), since R2 §3 lists it.
- **Prop. 16(e)** is outside the round-1 target. R1 §3 lists it as S8, checked by three reviewers, "not a round-1 claim". It carries "council-checked (R1)" and keeps "outside the round-1 target".
- **Rows that carry no status and got none:** sheet and `tab:verif` rows 1, 2, 8, 9, 10 (EXISTING, COND or FALSE as ruled); the P3 label (Prop. 13), which had no status tag; Lemma 4, likewise.
- **No "pre-review" remains.** Every place that carried it sits on a statement with a council-checked status in the rulings, or was a blanket phrase ("all pre-review") that is now "as ruled".
- **Left as it was:** l.656, "the council reviews them", which is process text and not a label; the section title of Section 9.

## 3. Layout (so that the decision sheet stays on page 1)

- The header line is in `\footnotesize` (was `\small`). In `\small` the new header took two lines.
- On the sheet's menu table the check status is stated once, in the column header (l.83), and not per row. With "council-checked (R1)" on each of rows 3–7 the sheet ran two lines onto page 2. In the body, in `tab:verif` and in every label the status is per statement.
