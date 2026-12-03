# T21 Phase A — close-out sweep (support; not a review round)

**Role.** A support check under OWNER_RULES P4, requested by the Theory head. It checks statements and labels only and proves nothing. It is not a T23 round, and it makes no ruling.
**Object.** `PHASE_A_FINAL.tex` at HEAD 15aa20a (the working copy is identical to HEAD), against `rounds/R2/merged.tex` (identical to 53b8f6c), with `PHASE_A_CLOSEOUT.md`.
**Sources.** R1 = `rounds/R1/rulings.md`; R2 = `rounds/R2/rulings.md`.
**Method.** I used `git diff --no-index` (line and word level), grep, cmp and md5sum on line ranges, and `pdfinfo`/`pdftotext` on the PDF. I ran no interpreter (no python or R) and committed nothing. The only file written is this one. Line numbers "l.N" are the same in both files.

## 0. Scope of the diff

- Both files have 781 lines. `git diff --no-index -U0` shows exactly 53 changed lines (53 insertions and 53 deletions, no line added or removed). The hunks are 55; 76; 78; 83; 86; 89–91; 101; 104; 190; 261; 287; 371; 396; 410; 439; 453; 455; 478; 482; 511; 530; 554; 566; 575–576; 592; 596; 606; 612; 622; 631; 634; 641–645; 666; 698–699; 706; 713–720; 752; 759.
- This list matches the range list in `PHASE_A_CLOSEOUT.md` §1 exactly. **Nothing outside the declared lines changed.**

## 1. Results by check

| # | Check | Result | Evidence |
|---|---|---|---|
| 1a | R3-1 at l.511 is verbatim | **PASS** | I extracted the quoted replacement from R2 §4 ("Fixes required", R3-1), 419 characters, and found it as an exact substring of l.511. The old sentence "The necessity results at constant windows (N1 to N3, …) are not affected." appears once in R2 (as the target) and nowhere in FINAL. |
| 1b | The other sentences of the l.511 label are unchanged | **PASS** | I mapped the R3-1 sentence and the old sentence to one marker and "pre-review;" to "council-checked (R2);". After that, old and new l.511 are byte-identical. |
| 2a | Each changed status is supported by the cited ruling | **PASS** | I checked every row of CLOSEOUT §1 against R1 §3/§5 and R2 §3/§5. **R1:** C1–C7 and S1–S9 are "checked", and R1 §5 gives Theorem II, Cor. 10, Prop. 11 and priors 3–7 the label "council-checked"; these cover l.76, 78, 86–91, 261, 287, 371, 439–482, 554, 566, 575, 592 (base and (e)), 596–631, 641–645, 666, 698–699, 706, 713–720. **R2 §3:** Lemma 2(f), R2.1, R2.2, R2.3(a)(b), 16(b) second sentence, 16(f) and the ramp-Pareto draw/α are "checked"; these cover l.190, 396, 410, 511, 576, 592 ((b), (f)), 606, 752. **E1:** R1 §3 "checked"; R2 §5 prior 1 "council-checked"; this covers l.530. |
| 2b | No status upgraded beyond the rulings | **PASS** | Every new "council-checked (R1)" sits on an item that R1 §3 marks checked by at least one reviewer from outside the author's family. Every new "(R2)" sits on an R2 §3 "checked" row. Items that R2 marks "not claimed" (X18 sketch, §13) or "does not stand" (old l.511 note) received no status. Prop. 16(e) keeps "outside the round-1 target" (R1 §3 S8 "not a round-1 claim"; R1 §4.2). |
| 2c | No PROVED / COND / OPEN / FALSE label changed | **PASS** | I compared the per-line counts of `\PROVED \COND \OPEN \FALSE \EXI \NEW` on all 53 changed lines. Only two lines differ, and both are new prose, not labels. **l.83:** one `\NEW` in the column header ("every \NEW part is council-checked (R1)"). **l.101:** one each of `\PROVED \COND \OPEN \FALSE` in the sentence "No statement, proof, number or label \PROVED/\COND/\OPEN/\FALSE is changed". No label token was removed or added on any statement. |
| 2d | Proposer attributions kept | **PASS** | The rulings retire the tag (R1 §3, closing sentence: "the single-proposer tags can be retired after round 2"), and the proposer is still named at every former single-proposer place: l.78, 86, 89, 90, 91, 371, 439, 453, 455, 478, 482, 554, 575, 592 ("Fable fix only" for (f), "Fable proposal only" for (e)), 596, 606, 612, 622, 631, 641, 644, 645, 666, 698, 699. l.104 keeps the definition and adds "its proposer is still named". "single-proposer" now appears once in the file (l.104, as a definition), against 24 times in R2 merged. |
| 2e-i | Judgement call: status in the sheet's column header (l.83) | **AGREE** | All NEW parts in sheet rows 3–7 and control (a) are R1-checked: S5, S7, prior 5 (R1 §5), S4, S6, S9. Rows 1, 2 and control (b) carry no NEW part. See observation O1 on row 6's α. |
| 2e-ii | Judgement call: header font `\small` → `\footnotesize` | **AGREE** | Layout only, so no ruling bears on it. The PDF has 32 pages, and page 1 ends with the H2 paragraph ("Learned σ with a soft floor: OPEN"), so the sheet is on one page. The `%` comment at l.53 is an unchanged R2 comment. |
| 2e-iii | Judgement call: E4 not called council-checked | **AGREE** | R1 §3: "checked by the Fable reviewer only, which is the same family as one co-author", and verified by the judge. R1 §3 defines "checked" as a check by a reviewer from outside the authoring family. E4 is authored by both proposers, and Neon did not check it, so the definition is not met. l.752 restates R1 exactly. R2 does not re-check E4. |
| 2e-iv | Judgement call: E3 and the item-6 draw of E5 | **AGREE** | R1 §3: E3 "checked, and does not stand as written" (X12, X6); E5 item 6 "checked and defective" (X4). R2 §2: X4, X6 and X12 are RESOLVED. R2 §3: "Ramp-Pareto kernels, weights, α = 1: checked". So calling the item-6 draw "council-checked (R2)" is supported, and leaving E3 at "resolved" is conservative, not an upgrade (see O2). |
| 3 | Summaries agree with the body (changed lines) | **PASS** | Sheet l.76 ↔ l.287 and tab:c17 (l.713–720). Sheet l.78 ↔ l.455/478. Sheet rows 3–7 and control (a), under the l.83 header ↔ l.554, 566, 592, 606, 622, 631. tab:verif l.641–645 ↔ the same labels. §10 l.698 ↔ l.439/453/455/478. l.699 ↔ l.606. l.706 ↔ l.713–720 and l.752. l.759 ↔ l.706/752. No disagreement in check status or proposer. |
| 4 | Leftover terms (whole file) | **PASS** (none to update) | See §2 below. |
| 5 | §13 and the X18 sketch untouched | **PASS** | l.667 (X18 sketch) and l.768–781 (§13 heading and the deferred list through `\end{document}`) are byte-identical to R2 merged (md5 and cmp). The section heading still reads "unreviewed, not claimed", l.770 still reads "the council has not reviewed them", and l.667 still reads "Sketch: unchecked, not claimed". |

## 2. Leftover search (check 4)

I searched the whole of `PHASE_A_FINAL.tex`, case-insensitively, for: pre-review, single-proposer / single proposer, unchecked, no independent check, no second derivation, not checked, checked by anyone, for the council, the council checks / reviews, until the council, goes to the council, on the list, SP Fable / SP Astra. I also read every line that contains "council", "independent", "review" or "checked" and lies outside the changed set.

| Line | Text | Should the rulings update it? |
|---|---|---|
| 104 | "*Single-proposer* means that only one proposer proved the claim; such claims kept their proposer's label and went to the council…"; "where a statement was single-proposer, its proposer is still named" | No. It is a definition, already in the past tense, and is consistent with R1 §3. |
| 654 | Section title "H2 questions (for the council and the judge)" | No. It is a process heading (CLOSEOUT §2 leaves it on purpose). |
| 656 | "Each answer has a label; the council reviews them and the judge's ruling fixes the product's default." | No. **I agree it is process text.** It describes how H2 was routed, not the status of any statement. The next sentence ("(Round 2.) The round-1 judge has ruled on Q1, Q5 and Q3…") already records the outcome. R2 §3 includes l.656 in the row "H2 rulings and the D4 quotation", which three reviewers checked without objection. Changing it to the past tense would be cosmetic and is not required. |
| 667 | "Sketch: unchecked, not claimed; the option stays OPEN" | No. It must stay (R2 §3: "not claimed"; check 5). |
| 725 | tab:sp caption: "Other NEW claims that have not had two independent derivations in the blind proposals" | No. It is a historical fact about the blind proposals, not a check status. l.752 gives the status. |
| 759 | "The unchecked steps: none remain." | Changed by the pass. Supported for C4, C5 and the tab:sp lines, but see N2. |
| 768, 770 | §13: "unreviewed, not claimed"; "the council has not reviewed them" | No. It must stay (R2 §3; check 5). |

"pre-review" and "SP" no longer occur in the .tex, and `pdftotext` finds no "pre-review" in the PDF.

## 3. Findings

| ID | Kind | Line | Finding | Suggested action |
|---|---|---|---|---|
| N1 | nit (optional) | 55, 101 | The header and the note say the set was "SETTLED by the R2 judge" / "declared SETTLED by the round-2 judge". R2 §6 is titled "for HQ's T26 report" and says the set and the menu "can be declared settled". `ROUND_LOG.md` l.184 and the 53b8f6c commit message read this as the judge's declaration, so the wording follows the track's own record. | Optional: "SETTLED on the R2 judge's ruling (rulings 53b8f6c, §6)". No change is needed if the Theory head and HQ accept the log's reading. |
| N2 | nit (optional) | 759 | "The unchecked steps: none remain" is right for what the item used to list (C4, C5, tab:sp; R1 §3). The next clause, "the round-2 council checked the statements that the fixes introduced", reads wider than R2 §3. The X18 sketch (fix-introduced) is "not claimed", and only its label was checked. The R3-1 sentence at l.511 is the judge's wording and has had no council check (R2 §4: only a round 3 would check it). Neither is a claimed result, so no status is upgraded. | Optional: "none remain among the claimed statements; the X18 sketch (Section 9) and Section 13 stay unchecked and not claimed". |
| N3 | nit (optional) | 101 | "The pass makes two changes" (R3-1 and the check-status labels) leaves out the third change, the new header and this note itself. This is self-description only. | Optional: "two changes besides this header and note". |
| O1 | observation, no action | 83, 89 | The column header says every NEW part is "council-checked (R1)". Row 6 also shows "default α = 1", which comes from fix X4 and was checked in R2 (R2 §3). α = 1 is a default, not a NEW claim, and the row's NEW content (the masses, S4, and the p_n bound, which holds for every α > 0) is R1-checked. The body (l.606) gives the R2 check. | None. |
| O2 | observation, no action | 752 | E3's round-2 restatement could also be called "council-checked (R2)": R2 §3 row "b(κ) = c_aψ(½) for shape c_an" is checked ×3, and X6 and X12 are R/R/R. The pass says only "resolved". This under-claims and does not over-claim. | None, unless the Theory head wants E3 to match the item-6 draw. |
| O3 | observation, outside this sweep | 414 (unchanged) | R2 §7 (judge's own, "noted and not ruled"): l.414 calls p_n′ of `prop:C`(c) "the mass of the constant window", the same looseness that R3-1 fixed at l.511. The pass correctly left it, because it is not covered by R3-1 or close-out item 1. | None in Phase A. Record it for whoever next edits that line. |

**Count:** 6 findings. 3 are optional nits (N1–N3) and 3 are observations needing no action (O1–O3). None is a status upgrade, a label change or a departure from the rulings.

## 4. Must-fix

**None.**

## 5. Not done

- I re-derived no mathematics and reviewed no statement. That is outside a support sweep.
- I did not rebuild the PDF. I read the committed PDF only: 32 pages, page 1 = decision sheet, PDF CreationDate 2026-12-03 09:29:25 CT; the .tex was last written at 09:29:16.
