# T33 verify task (one separate verifier)

You are the T33 verifier: a fresh Fable 5.2 on Claude Personal, at effort high. You did not write the fixes, and you have not seen any earlier review except the files named below.

## What to verify
The uncommitted working-tree edits to `paper/sections/theory.tex` and `paper/sections/appendix_theory.tex`, made against W20 commit `3938db3`. See them with `git diff 3938db3 -- paper/sections/theory.tex paper/sections/appendix_theory.tex`.

## The order
- `theory/T33_Paper_Proof_Review/FIX_TASK.md`, including its **AMENDMENT** section, which overrides the rest:
  - FIX-3 is dropped.
  - FIX-2 is amended: the asymptotic and "$n_0$ very large" sentences of the Scope remark are removed.
- The fixer's record: `fix.md`.
- The findings the fixes address: `review_T1.md` and `review_T2.md`.

## Checks
1. **Every hunk maps to an ordered item.** Allowed items: FIX-1, FIX-2 (amended), FIX-4, FIX-5, FIX-6 and T2-06. Flag any hunk that maps to none of them. The fixer reports three such edits; rule on each (is it accurate and within the order's intent?):
   - `appendix_theory.tex` l.101, the notation list: "$g_0$, a lower bound on the separation";
   - the source comment at about l.805;
   - removal of the A.12 clause "with $n_0^{(l)}$ chosen as at the end of Appendix A.11".
2. **FIX-1, the one change to a theorem statement.** Is "$n_0$ depends only on these constants and on $n_1$. None of $M$, $C$ and $n_0$ depends on $\tau$" supported by A.11 as written? Check the threshold list at the end of the A.11 proof, every place $\tau$ enters A.2–A.11, and the reduction to $\sigma_0=1$. After A.12 is shortened to cite the statement, is its argument still complete?
3. **FIX-2 (amended).** Two checks:
   - The Scope remark keeps the shared-penalty limitation and the fixed-levels sentence. Removing the whole $g_0$ sentence is acceptable under the amendment (the $g_0$ mention lost its purpose).
   - Everywhere $g_0$ is still named, it is described as a lower bound on the separation. A.12's definition must match `pf:lem:gap`.
   - Also rule on the phrase "half the separation of the true curves" at `theory.tex` l.139 and l.142, which the fixer left unchanged. It names the separation rather than $g_0$. Is it accurate, or does it need the same fix? If it does, give the exact minimal text.
4. **FIX-4, FIX-5, FIX-6 and T2-06.** For each one:
   - Is it accurate against the proofs (FIX-4 against the three conditions; FIX-5 against the evidence lemma's proof; T2-06 against A.12's use of the lemma)?
   - FIX-6 is the qualifier "in Gaussian mean regression" for the linear lower bound. Is it worded so it doesn't misstate the cited sources?
5. **No other statement changes.** Confirm that no other theorem, proposition or lemma statement changed, and that no constant changed (in particular, $A_0$ is unchanged).
6. **Build.** Run `paper/compile.bat`, or the same passes. The build must have no undefined references or citations and no new warnings. Report the page count.

## Output
Write `theory/T33_Paper_Proof_Review/verify.md` with:
- a table: item | PASS/FAIL | one-line reason;
- the rulings on the three edits beyond the order and on l.139/142;
- any FAIL, with its exact correction;
- a verdict of 2 lines: are the fixes correct, and is the paper ready to commit?

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R. LaTeX only.
- **Files.** Write only `verify.md`. Do not edit `paper/`.
- **Git.** Do not commit. Never run git push.
- **Effort and limits.** Effort high. On a usage limit, wait for the reset; never switch provider.
