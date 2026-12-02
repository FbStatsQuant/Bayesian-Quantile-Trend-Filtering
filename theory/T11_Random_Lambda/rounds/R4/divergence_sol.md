# T-11 R4 divergence report

**PRE-REVIEW**

F and A refer to [Fable’s proposal](proposal_fable.tex) at `bf0d82c` and [Astra’s proposal](proposal_astra.tex) at `33b0389`. The comparison uses the [frozen base](base/WRITEUP_3a720ee.tex), the [proposal task](PROPOSAL_TASK.md), the [rulings](rulings.md), and both summaries. The numbered body lines below are the same in both proposals and the base.

| Item | Fable | Astra | Rating | Reason |
|---|---|---|---|---|
| Fix 1 (A3) · claim table, l.159 | Names bounded mean check loss, the law of large numbers $n^{-1}Q_*-s_n\to0$ in probability, and trend consistency. The label cell gives the law-of-large-numbers and trend-consistency qualifications for part (b). | Same claim and label wording, without F’s inline R4 note. | LOW | F159 and A159 restore the same hypothesis and retain PROVED and the part (c) calibration summary. |
| Fix 1 (A3) · `prop:scaleid` label, l.519 | Lists all three assumptions of part (b). Explains the sufficient i.i.d. finite-mean and independent bounded-variance cases for the law of large numbers, and that bounded mean alone is insufficient. | Same scope. Writes the mean bound explicitly as $\sup_n s_n<\infty$ and says “uniformly bounded variances.” | LOW | F519 and A519 agree on the assumptions and on what the proposition supplies. The displayed part (b) and its proof are unchanged. |
| Fix 1 (A3) · contrast with `prop:B1`, l.521 | Says “two of whose hypotheses” fail. Uses “a finite mean check loss” and trend consistency for this infinite-mean example. | Same non-exhaustive wording and same two failed conditions. Uses “a bounded mean check loss,” matching the revised label. | LOW | F521 and A521 distinguish the same mechanism. In the example the infinite mean defeats either wording. |
| Corrections F1/A2 · DET comparison and Appendix F record | Deletes the stale closing sentence at l.1219. Keeps the opening with “largely” and the existing directional estimate of about 11–150 times. Appendix F explicitly attributes the opening edit and estimate to the Theory head and the plan’s log. Quotes the deleted sentence once in Appendix G as a deletion record. | Same body deletion and retained opening. Appendix F records “largely” and the plan log’s 11–150 estimate in more compact language. Its R4 entry records the deletion without quoting the stale ratio. | LOW | F1219, F3007, F3015, F3032 and A1219, A3007, A3015, A3021 agree on the retained evidence. Both remove the stale assertion from the empirical item. |
| Correction A1 · polynomial scope and the L2 row | At both locations, ties L2 to a row containing the truth and identifies Gg as having L2 only on the working-order rows. | Same qualification and example. | LOW | F126, F1467 and A126, A1467 keep the beta-prime polynomial proof pointer and the existing exact-ALD Gg lower bound. The changes concern the reading of the L2 hypothesis. |
| Correction A4 · `prop:cap` tail argument | Adds $x=b_0cn^{k+1/2}/A_n>1$ and $A_n=a_0+n-r$ to the claim-table row. | Same definition, domain, and shape parameter. | LOW | F189 and A189 agree on the tail bound’s scope and keep the existing claim and verdict kinds. |
| Correction A5 · floors in the candidate tables | Inserts “in these tables” in the qualification for guarantees above a floor. | Identical line. | LOW | F945 and A945 agree that this sentence describes the candidate tables. |
| Correction A6 · `lem:grow(c)` review status | Updates the claim table and label to “new after R2; reviewed in R3,” with the Fix 10 parenthetical retained in the lemma’s label. | Same status update in both places, without the parenthetical in the lemma’s label. | LOW | F193, F1012 and A193, A1012 retain PROVED and PRE-REVIEW. No difference in the lemma or its scope. |
| R4 record placement | Adds Appendix G, `sec:r4`, with a standalone implementation table and a front-matter pointer. | Ends existing Appendix F with an unnumbered R4 implementation paragraph. | LOW | F3021–3040 and A3021 use the two placements expressly permitted by the task. |
| Other edits beyond the specified passages | Updates title and status lines and uses inline audit notes at several edited locations. The new Appendix G carries a structural cross-reference anchor. | Retains the base title and status block. The new R4 paragraph is its only addition outside the specified passages. | LOW | F61–64 and A3021 account for the editorial difference. The diffs show no new mathematical statement, proof, result label, or figure. |

## Conflicts and qualifications

- No substantive conflict in a hypothesis, conclusion, proof, or verdict kind. The closest difference in Fix 1 is terminology. Astra makes the uniform mean bound explicit in the label and carries “bounded” into the `prop:B1` contrast. Fable’s contrast refers to the same infinite-mean example.
- The 11–150 estimate is already in the frozen body. Both proposals complete its history in Appendix F. Fable’s remaining quotation of “30 to 130” documents the deletion in Appendix G.
- Both preserve the existing substantive labels, HQ rulings and PRE-REVIEW marks. `sec:r4` is a new structural anchor for an allowed record placement. The A3 qualification leaves HQ ruling 3 about the paper’s designs unchanged.

## Overall verdict

**LOW.** **10 LOW, 0 COMPATIBLE, 0 EXTREME.** The original Fable adviser can unify the proposals under `ADVISER_BRIEF.md` §9.

1. Use the same bounded-mean wording across all three Fix 1 locations and retain the explicit probability convergence in the claim table and label.
2. Preserve the Appendix F account of the head’s DET edit and the deletion of the stale empirical sentence.
3. Use either permitted placement for the R4 record and align its front-matter reference with that choice.
