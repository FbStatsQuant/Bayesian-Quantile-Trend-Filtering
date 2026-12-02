# Round R5 Review — Standing Reviewer 2 (Neon)

- **Target:** `theory/T11_Random_Lambda/rounds/R5/base/WRITEUP_bd4ae74.tex` (frozen copy `bd4ae74`, 3,042 lines; PDF beside it)
- **Diff checked against:** `theory/T11_Random_Lambda/rounds/R4/base/WRITEUP_3a720ee.tex`
- **Claims count:** 0 fatal, 0 major, 0 minor (**No claims**)

---

## Claims

**No claims.**

---

## Verification Summary

### 1. R4 Fix 1 (`prop:scaleid`(b)) — Resolved
- **Claim table (`l. 159`) & label (`l. 519`):** Both now name all three hypotheses of Proposition~\ref{prop:scaleid}(b): a bounded mean check loss ($\sup_n s_n < \infty$), a law of large numbers for it ($n^{-1}Q_* - s_n \to 0$ in probability), and trend consistency. The label cell at `l. 159` and the label at `l. 519` accurately state that the LLN holds for i.i.d. noise with a finite mean and for independent noise with uniformly bounded variances, and does not follow from a bounded mean alone.
- **"The contrast" (`l. 521`):** Accurately updated to *"two of whose hypotheses, a bounded mean check loss and trend consistency, fail for this law."*
- **Other references to `prop:scaleid`(b) (`ll. 96, 388, 521, 1101, 1413, 2722`):** Checked all occurrences across the document. Each refers either to a single law with a finite mean or to the paper's designs (independent noise with uniformly bounded variances), where the LLN holds automatically; HQ ruling 3 is unaffected.

### 2. All Other Lines Changed Since R4 (`3a720ee` $\to$ `bd4ae74`) — Clean
- **Header & Status (`ll. 61–62, 64`):** Accurately records the R4 outcome (1 substantiated minor claim, 6 nitpicks) and the R4 unification; the historical R2 paragraph remains clearly demarcated as unchanged base status.
- **DET-oracle item & Appendix F (`ll. 1219, 3007, 3015`):** The stale closing sentence (*"The rule at $c=1$ is 30 to 130 times worse"*) is removed; the retained *"about 11 to 150 times"* figure matches the updated Appendix F record.
- **Gg sentence (`ll. 126, 1467`):** Clarified cleanly to *"every prior that meets the hypotheses of Theorem~\ref{thm:V1}, that is L1 and L2 on a row that contains the truth: Gg, which has L2 on the working-order rows only, is the example (Lemma~\ref{lem:grow}(c))."*
- **`prop:cap` Claim Table row (`l. 189`):** Now includes the threshold condition `for x = b_0 c n^{k+1/2}/A_n > 1, with A_n = a_0 + n - r`, matching displayed Proposition~\ref{prop:cap} (`l. 1318`).
- **Candidate-table framing (`l. 945`):** Scoped cleanly to *"every guarantee above a floor in these tables assumes $V^* \le \bar V$..."*.
- **`lem:grow`(c) review status (`ll. 193, 1012`):** Accurately updated to *"new after R2; reviewed in R3."*
- **Appendix G (`sec:r4`, `ll. 3021–3042`):** Every listed change and line number matches the diff from `3a720ee` to `bd4ae74` exactly.

### 3. Whole-Document Consistency Sweep — Clean
- Audited every row of the Claim Table (`ll. 146–201`) against its displayed statement and label (`thm:A` through `prop:gibbs`, `lem:grow`, and `O1`–`O7`), as well as `sec:summary`, `sec:g1g2` (`tab:g1`), `sec:sigma`, `sec:answers`, and `sec:open`. No omitted hypotheses, false-as-written claim descriptions, overclaiming summaries, or reliance on Padilla Lemmas 19 or 24 (`ll. 83, 1496` remain explicit disavowals) were found.

---

## Overall Verdict

R4 Fix 1 completely resolves the omitted LLN hypothesis of Proposition~\ref{prop:scaleid}(b) across the claim table, label, and contrast paragraph, and every advisory edit and Appendix G record since `3a720ee` is exact.
A full pass over the claim table, displayed statements, labels, summary, and open-problem sections found no remaining mathematical, scoping, or labelling defects.
The frozen write-up `WRITEUP_bd4ae74.tex` is clean (0 fatal, 0 major, 0 minor) and ready to close the review cycle.
