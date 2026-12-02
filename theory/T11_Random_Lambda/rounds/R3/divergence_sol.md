# T-11 R3 divergence report

**PRE-REVIEW**

F and A refer to [Fable’s proposal](proposal_fable.tex) at `7099269` and [Astra’s proposal](proposal_astra.tex) at `9a94874`. Both were compared against [the frozen base](base/WRITEUP_52474ba.tex), the [proposal task](PROPOSAL_TASK.md), the [rulings](rulings.md) and the two summaries. The body line numbers below are the same in both proposals and the base.

| Item | Fable | Astra | Rating | Reason |
|---|---|---|---|---|
| Fix 1 · Sobolev rate wording (F1) | Replaces “exactly” with “with no extra factor” and explicitly calls the result an upper bound in both locations. Marks both edits inline. | Makes the same replacements without inline audit notes. | LOW | F1394, F1494 and A1394, A1494 agree on the exact-ALD upper bound on $W^{r,2}$ and preserve its exponent and hypotheses. |
| Fix 2 · polynomial-truth scope (F2) | Names beta-prime, points to the existing unlabelled remark after `thm:V1`, and gives Gg with `lem:grow(c)` as the counterexample to the broader reading. | Makes the same restriction and explicitly says squared radius $n^{-p}$ for $0<p<1$. Names Gg’s working-order L2 window and its existing lower bound. | LOW | F126, F1467 and A126, A1467 agree on which prior and truth the proof pointer covers. Both leave the remark itself untouched. |
| Fix 3 · Gg under A/B (A1) | Confines the exact-specification requirement to the argument in `lem:grow(c)`. Adds an inline explanation of the old sentence’s overreach. | Makes the same change in one sentence. | LOW | F1236 and A1236 withdraw the categorical denial of a lower bound. Both follow the head’s decision to omit the fixed-scale result. |
| Advisory F3 · refined shift threshold | Changes the estimate to about $10^4$ at $\kappa'=\kappa$ and explains that the prior figure was for $n^{13/12}$ before taking the root. | Gives the same corrected estimate and qualification without that explanation. | LOW | F1155 and A1155 agree on the numerical correction and its scope. |
| Advisory A7 · DET-oracle comparison | In the range in three of four comparisons, somewhat higher on VS at $n=250$. Keeps “closes the gap” as the opening of the pilot item. | Same comparison in both places, with “narrows the gap” in the pilot item. | LOW | F1201, F1219 and A1201, A1219 retain the same four numerical comparisons and directional status. The opening verb differs. |
| Advisory A5 · onset comparison | Calls the denominator entry the leading-term crossover but retains $n\ge\cdots$ in the cells. Compares the three fixed-scale entries, then includes the learned-scale entry of order $10^{16}$. Leaves the binding step undetermined. | Prints the crossover with $n=\cdots$ and $n\approx\cdots$. Compares the fixed-scale entries and reports the learned-scale entry separately. Leaves the binding step undetermined. | COMPATIBLE | F1148, F1155 and A1148, A1155 agree on the calculations they share and on the limits of the table. F’s inequality notation can still read as a sufficient cutoff, whereas A’s cells describe the crossover itself. |
| Advisory A6 · slope separability | Attributes all three separability judgments to the plan and states that the write-up provides no calculation. | Same attribution in all three places. | LOW | F136, F1202–1203 and A136, A1202–1203 retain the proof-only status and all existing labels. |
| R3 record placement | Adds a separate Appendix F and the section anchor `sec:r3`, with a pointer from the R2 implementation record in Appendix D. | Adds one R3 paragraph at the end of the existing Appendix E, using the placement requested in the task. | LOW | F2933, F2993–3017 and A2993 record the same fix set. This is an editorial placement difference. The Theory head accepted Appendix F. |
| Extra numerical detail in A5 | Includes the judge’s estimate $5\times10^{-5}C_{sb}^{-1/4}$ for the omitted term’s relative size, and adds a comparison with the learned-scale row at $C_{sb}^{5/4}$ of order $10^6$. | Gives neither number. The learned-scale entry of order $10^{16}$ is already in the base. | LOW | F1155, F3015 and A1155 differ only in the amount of numerical detail. The $10^6$ comparison is Fable’s new figure. The relative-size estimate comes from the A5 ruling. There is no new graphical figure. |
| Other edits beyond the specified body sentences | Updates the title and status, adds inline audit notes, and adds the Appendix D cross-reference. The new structural anchor leaves the theorem labels intact. | Leaves the base front matter and Appendix D unchanged. Its record is the only addition outside the edited body lines. | LOW | F61–64, F2933, F2993 and A2993 explain the additional source changes. The source diffs show the same proofs, displayed mathematical statements and result labels. |

## Conflicts and qualifications

- **The onset table has one notation discrepancy.** F calls the entry the leading-term crossover while keeping the inequality formatting. A uses equality for the symbolic crossover and approximation for its numerical value. Both say the localization entry is a lower bound and the binding step is undetermined.
- **The new numerical comparison is separable from A5.** F’s $C_{sb}^{5/4}$ comparison of order $10^6$ is a comparison of printed entries. The head directed that it be dropped during unification. The omitted-term estimate is already in the ruling and can also be left out of a surgical pass. [Round log](../../ROUND_LOG.md#L319)
- **The section anchor is new.** `sec:r3` is part of F’s Appendix F and its cross-references. It leaves the mathematical labels and the PROVED, CONDITIONAL, FALSE and OPEN statuses unchanged. A uses the existing appendix with an unnumbered heading.

## Scope and HQ rulings

Both proposals keep the optional fixed-scale Gg bound and the parked A2–A4 results outside the write-up, retain the existing “is not proved” statements, and preserve PRE-REVIEW status. Single-quantile scope, “partly true” for Meng, the qualified deterministic-$\lambda$ wording, HQ ruling 3, and the stored-$\lambda$ caveat remain in force. Neither proposal changes the treatment of Padilla Lemmas 19 and 24.

## Overall verdict

**LOW.** **9 LOW, 1 COMPATIBLE, 0 EXTREME.** All three required fixes and the four adopted advisories agree in substance. The original Fable adviser can unify the proposals under `ADVISER_BRIEF.md` §9.

1. Use crossover notation in the onset table and retain the common qualification that the binding step is undetermined.
2. Omit the new $10^6$ comparison as directed by the head.
3. Keep the accepted Appendix F placement and its cross-reference if using Fable’s implementation record.
