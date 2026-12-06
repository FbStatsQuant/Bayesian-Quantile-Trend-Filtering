# T33 fix task: one pass over the triaged R-T1 and R-T2 lists (HQ triage; Felipe order 12-06)

This task supersedes `FIX_TASK_T2.md`.

You are the T33 fixer: a fresh Fable 5.2 on Claude Personal, at effort high. You edit the paper, and you make **only** the edits listed below. Felipe's order, passed on by HQ, covers these edits to the paper.

## Base
- Writing has frozen `paper/sections/theory.tex` and `paper/sections/appendix_theory.tex` for you at the W20 commit **`3938db3`**; the Theory head fills it in when it spawns you. Work on that version in the working tree.
- Every line number below is at `cd4a9e9`. W20 moves `theory.tex` l.150 and later down by one line, and renames $M_j$, $C_j$, $c_j$ to $M_{(j)}$, $C_{(j)}$, $c_{(j)}$. Its other renames are listed in `writing/W20_Polish/POLISH_LOG.md` §3.
- **Find each edit by its text, not by its line number.** Use the W20 notation.
- If the text a fix targets is not in W20 as quoted, apply the fix's intent with the least change. Record that in `fix.md`.

## Edits (apply ONLY these)

### FIX-1 (T2-01): the onset of Theorem 1 is free of τ
- **Theorem 1 statement** (`thm:contraction`, `theory.tex` l.77):
  - **Replace:** "…, and not on $\tau$; $n_0$ may also depend on $n_1$."
  - **With:** "…; $n_0$ depends only on these constants and on $n_1$. None of $M$, $C$ and $n_0$ depends on $\tau$."
  - Keep the list of constants exactly as it is.
- **A.12**, the paragraph "Theorem … at each level" (about l.826):
  - **Replace** everything from "For $n_0^{(l)}$ this is read from the proof of Theorem…" through "…which concern properness only."
  - **With** a citation of the statement: "…; by Theorem~\ref{thm:contraction}, none of the three depends on $\tau_l$."
  - Keep the clauses before it, which say what $M^{(l)}$, $C^{(l)}$ and $n_0^{(l)}$ depend on.
  - Keep "with $n_0^{(l)}$ chosen as at the end of Appendix~\ref{pf:sec:main}" only if it is still needed.

### FIX-2 (T2-03, merged with the R-T1 asymptotics wording): the Scope remark of Theorem 2 (`theory.tex` l.145)
- "The theorem is asymptotic." becomes "Like Theorem~\ref{thm:contraction}, the theorem is asymptotic."
- "The sample size $n_0$ can therefore be very large, the more so for…" becomes "The sample size $n_0$, which is at least that of Theorem~\ref{thm:contraction}, is larger still for…". Keep the rest of the sentence.
- Where the remark calls $g_0=\min\{L,\min_j(\tau_{j+1}-\tau_j)/\bar f\}$ "the separation of the true curves", it becomes "a lower bound on the separation of the true curves".
- **A.12** (l.828): "Let $g_0$ be the separation of Lemma…" becomes "Let $g_0$ be the lower bound on the separation given by Lemma…". Keep the label reference.

### FIX-3 (T1-01): Theorem 1 is asymptotic
Insert a new paragraph directly after the sentence at `theory.tex` l.80 ("Posterior draws lie within … the penalty is integrated against its own posterior and is not selected."). Use this text verbatim:

> Theorem~\ref{thm:contraction} is asymptotic: it describes the posterior as $n$ grows and gives no guarantee at a given sample size. The $n_0$ that the proof provides is far larger than any sample size met in practice, because the constants of the proof are not optimized; we do not know the smallest sample size from which the bound holds.

Do not add any figure, and do not attribute $n_0$'s size to $\kappa$.

### FIX-4 (T1-02): what the prior conditions involve (`theory.tex` l.64)
Replace the sentence "The conditions involve $n$ and $k$ only; they do not involve $\Vb$ or the constants of Assumptions~\ref{ass:A} and~\ref{ass:B}." with:

> The conditions involve $n$, $k$, and the constants $\kappa$, $\kappa'$, $B_1$, and $n_1$; they do not involve $\Vb$ or the constants of Assumptions~\ref{ass:A} and~\ref{ass:B}.

### FIX-5 (T1-05): quantify $C_2$
In the statement of the evidence lemma (`appendix_theory.tex` l.319), add "$C_2>0$" right after "$x>0$", in the same list.

### FIX-6: the linear lower bound
In the comparison remark (`theory.tex` l.89, "…the exponent of the lower bound for linear estimators over this class…"), qualify the lower bound as holding "in Gaussian mean regression". For example: "…the exponent of the lower bound for linear estimators over this class in Gaussian mean regression…". Keep the citations.

### OPTIONAL (T2-06): one line only
In A.1's convention paragraph (about l.60), add one sentence saying that in A.12 the lemma is applied at level $j$ with $(\underline\kappa,\sigma_{0j}\kappa')$. If that needs more than one line, skip it and say so.

### SKIP
- From R-T2: T2-02, 04, 05, 07, 08, 09 and 10.
- From R-T1: T1-03, 04, 06, 07 and 08.
- **Do NOT change $A_0$.** Changing it would change $M$.

## Build and record
- **Build:** compile `paper/main.tex` the way `paper/compile.bat` does. Undefined references are not allowed, and the build must add no new warnings.
- **Record:** write `theory/T33_Paper_Proof_Review/fix.md`, with:
  - each FIX: its old text, its new text, and its line at `3938db3`;
  - the page count before and after;
  - the build result.

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason. LaTeX only.
- **Files.**
  - Edit only `paper/sections/theory.tex` and `paper/sections/appendix_theory.tex`.
  - Write only `fix.md`.
  - The rebuilt `paper/main.pdf` may be left in place.
- **Git.** Do not commit. The Theory head commits after verification. Never run git push.
- **Effort and limits.** Effort high. On a usage limit, wait for the reset; never switch provider.

## AMENDMENT (Felipe via HQ, 12-06): overrides the items above
- **FIX-3 is DROPPED.** No asymptotics paragraph goes after Theorem 1.
- **FIX-2 is changed.** No asymptotic wording is added, and the existing sentences in the Theorem 2 Scope remark that say the result is asymptotic and that $n_0$ can be very large are REMOVED. Wherever $g_0$ is still mentioned, it is described as a lower bound on the separation. If the $g_0$ mention no longer serves a purpose, drop it. The shared-penalty limitation stays. The A.12 $g_0$ wording fix stays.
- **Kept:** FIX-1, FIX-4, FIX-5, FIX-6, and T2-06 (only if it fits in one line).
