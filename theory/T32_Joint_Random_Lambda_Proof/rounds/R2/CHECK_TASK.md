# T32 close-out check (one independent checker; there is no round 3)

You are the independent checker for the T32 close-out: Astra on Codex, at reasoning effort high. You did not write the close-out. Your job is to check that `theory/T32_Joint_Random_Lambda_Proof/FINAL.tex` is exactly `rounds/R2/merged.tex` with the ordered items applied, and that the new corollary is correct.

## What to read
- The order: `rounds/R2/CLOSEOUT_TASK.md`, items J (Y1–Y4), H1, H2, H3 and H4.
- The judge's exact text and final labels: `rounds/R2/rulings.md`, §5 and §6.
- The close-out author's change log: `rounds/R2/closeout.md`, which records the choices the author made in §3.
- The paper's Theorem 1: `paper/sections/theory.tex`, l.14–78 at HEAD. This covers `eq:post-random`, ($\Lambda0$), ($\Lambda1$), the support condition and `thm:contraction`.

## What to check
1. **The diff.** Diff FINAL.tex against merged.tex.
   - Every hunk must map to J, H1, H2, H3 or H4.
   - Y1–Y4 must match the judge's text verbatim.
   - No mathematics may change outside `cor:raw`.
   - Every label number must be unchanged.
2. **H4 labels.**
   - Each status label must equal the label for that result in rulings §6. Nothing may be upgraded beyond that table.
   - The PRE-REVIEW wording must be gone, and the review statement must be accurate.
   - Rule on the extra words the author added at l.75, 316, 389, 391 and 467: is each one accurate and confined to H4?
3. **The corollary `cor:raw`** (l.512–555). Check it in full.
   - **Hypotheses:** they must be exactly the paper's Theorem 1 conditions on the raw penalty, at every level. The raw penalties are independent and share one law $G_n$. Each level has a fixed $\sigma_{0j}$.
   - **Change of variables:** check the change of variables to the unit-scale penalties, including the factor $(\lambda_{\rm raw}/2)^m$ against `eq:w`.
   - **Mapping:** $\kappa_T=\kappa\min_j\sigma_{0j}$ and $\kappa'_j=\sigma_{0j}\kappa'$. Check that each of Theorem J's hypotheses holds: $\Lambda0$, the support condition at $\kappa_T$, $\Lambda1$ with $\kappa'_j\ge\kappa_T$, and independence.
   - **Constants:** check the formulas for $M$ and $C$, including $c_{S,j}$, against Theorem J's `eq:MC`. Check the dependence clauses, and the onset's dependence on the smallest spacing of the levels.
   - **The equal-scales remark:** check that it gives the exact match.
   - **Agreement with the paper:** does the corollary's statement agree with the paper's `thm:contraction` in everything except the joint extras (the maximum over levels, the dependence on $J$, and the spacing)?
4. **Compilation.** FINAL.pdf must compile with no undefined references.

## Output
Write `rounds/R2/check_astra.md` with three parts:
- A table mapping each item to PASS or FAIL, with a one-line reason.
- Any FAIL, with the exact correction.
- A 2-line verdict: is T32 FINAL ready to sign off?

Report only issues within this scope. Do not reopen material that R1 or R2 has already reviewed.

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. LaTeX only.
- **Files.** Write only `check_astra.md`.
- **Git.** Do not commit. Never run git push.
- **Padilla.** Never cite Padilla Lemma 19 or Lemma 24 as valid.
- **Effort and limits.** Effort high. On a usage limit, wait for the reset; never switch provider.
