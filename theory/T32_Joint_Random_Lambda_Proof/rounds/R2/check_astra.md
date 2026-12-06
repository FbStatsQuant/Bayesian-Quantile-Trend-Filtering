# T32 independent close-out check

## Findings

Line numbers refer to FINAL.tex. The paper comparison uses HEAD at cffe127. Its theorem and unit-scale reduction agree with the versions cited at 6430833.

| Item | Result | Evidence |
|---|---|---|
| Diff scope | PASS | The zero-context diff has 20 single-line replacements and one 45-line insertion at 512–556. The rows below account for every hunk. Outside the corollary the only changes to mathematical wording are the judge’s Y1–Y4. Theorem J’s statement, constants and proof are unchanged. |
| J / Y1 | PASS | Line 389 contains the judge’s exact four-ways sentence once. The separate status change on that line is H4. |
| J / Y2 | PASS | Both replacement strings at 403 match verbatim, including the interval for either sign of \(t\) and the Lipschitz justification for contraction. The rest of the paragraph is unchanged apart from the H4 heading at 391. |
| J / Y3 | PASS | Both Round 1 records match verbatim at 467 and 643 (merged lines 467 and 598). |
| J / Y4 | PASS | Line 617 (merged line 572) has the exact replacement “can then depend on” in Remark 13(iv). |
| H1, provenance of Lemmas 10 and 11 | PASS | Lines 416 and 428 append the ordered sentence. W17 commit 1fef7e3 removed both source lemmas. The unchanged conditioning proof uses the local truncated-product lemma, and the gap proof uses Assumption B and CDF monotonicity. |
| H3, source note | PASS | Line 79 appends the ordered account of W17 and distinguishes the merge-time working tree from the later commit. |
| H4, result labels | PASS | All result statuses match rulings §6, including the split status of Lemma 9, the existing Theorem 1 and its new onset remark, and Remarks 4, 12 and 13. The new corollary carries the separately ordered checker-only tag at 540. |
| H4, review record | PASS | The macro at 54 gives the ordered review statement at 68, 75 and 634. The obsolete wording is gone, including at 212, 237 and 355. The corollary’s status identifies its narrower review history. |
| H4, five discretionary additions | PASS | Line 75 correctly exempts Corollary R from the proposal tags. Line 316 records R1’s check of the solved onset. Line 389 labels only the onset remark NEW, PROVED. Line 391 credits the three R2 reviewers and judge for its justification. Line 467 records Theorem J’s review and the approved item (iv) label. All five concern status or provenance. |
| H2, placement and presentation | PASS | The corollary follows Theorem J’s proof. Line 19 gives it a separate counter, 66 supplies the ordered title and 92 directs the reader to the paper-facing statement. |
| H2, raw hypotheses | PASS | Lines 514–520 and 528 impose the paper’s three prior conditions with the same quantifiers, raw cutoff and window exponent, independent draws from one \(G_n\), a fixed positive scale per level, independent observations, A and B at each level, and the uniform variation bound of (1). |
| H2, posterior under the change of variables | PASS | Substituting \(\lambda_j=\sigma_{0j}\lambda_{{\rm raw},j}\) into (3) gives exactly the likelihood and penalty factor at 522, including \((\lambda_{{\rm raw},j}/2)^m\). The per-level \(2^{-m}\) cancels on normalization. Pushing forward \(G_n\) preserves the ordered \(\Theta\)-marginal, including for atomic laws. |
| H2, \(\Lambda0\) and independence | PASS | Each fixed positive scaling preserves positivity and data independence. Applying the scalings coordinatewise sends the raw product law to the product of the image laws at 544 and 550. |
| H2, common support | PASS | At 545 each image penalty is at least \(\sigma_{0j}\kappa n^{r-1/2}\) almost surely, hence at least \(\kappa_T n^{r-1/2}\) for \(\kappa_T=\kappa\min_l\sigma_{0l}\). |
| H2, window mass | PASS | At 546–548 the image of the closed raw window lies inside the required window, since \(\kappa_T\le\sigma_{0j}\kappa\le\kappa'_j=\sigma_{0j}\kappa'\). Its mass is at least \(\exp(-B_1d_n)\) from \(n_1\), with \(d_n=n^{1/(2k+2)}\). This also covers \(\kappa'=\kappa\). |
| H2, \(M\), \(C\) and their dependencies | PASS | Substitution into (15) gives \(M=\max_j[\max\{\sigma_{0j},\sigma_{0j}^2\}M_{I,j}]\) and \(C=\sum_j(2C_{I,j}+c_{S,j})\), with \(c_{S,j}=\tfrac5{16}(\sigma_{0j}\kappa')^{1/r}+64/(\sigma_{0j}\underline f)^2\). Lines 536–538 use the correct rescaled margins and variation bound. Both constants are free of the levels and of \(n_1\). |
| H2, onset | PASS | With item (iv)’s level-free single-level onsets, the only level dependence in (16) is through \(g_0=\min\{L,\min_{j<J}(\tau_{j+1}-\tau_j)/\bar f\}\). The common window onset \(n_1\) may enter \(n_0\). |
| H2, equal scales | PASS | With common \(\sigma_0\), every image law is the law of \(\sigma_0\lambda_{\rm raw}\) and the four constants are \((\sigma_0\kappa,\sigma_0\kappa',B_1,n_1)\), exactly as in the paper’s appendix, line 59. |
| H2, agreement with the paper | PASS | The loss in original coordinates, exponents \(-(2k+1)/(2k+2)\) and \(-1/(2k+2)\), uniformity over the data class and single-level parameter dependencies agree with thm:contraction. The ordered joint posterior introduces the maximum over levels, the dependence on \(J\) and the minimum spacing in the onset. |
| Label numbers | PASS | I captured the live LaTeX label names and numbers while compiling both sources. All 50 original pairs agree. The sole addition is cor:raw with number R. All 51 agree with FINAL.aux. |
| Compilation and references | PASS | An independent pdfLaTeX pass read the existing references and sent its output to the Windows null device. It produced 20 pages and 618362 bytes, matching the delivered PDF. The pass and build log have no undefined references, and the delivered PDF text has no unresolved reference markers. |

## Corrections

None.

## Verdict

22 PASS, 0 FAIL.  
T32 FINAL, including Corollary R, is ready for sign-off.
