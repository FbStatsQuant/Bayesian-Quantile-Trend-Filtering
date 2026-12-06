# T33: full review of the paper's proofs (Felipe's order, 12-06, via HQ; finish today)

There are two reviewers, both fresh Fable 5.2 instances on Claude Personal at effort high. Each is blind to the other and to every earlier review. **Do not open** any council, judge, sweep, check or review file under `theory/` or `writing/`. You may use only the sources named for your task below, and only as references. Felipe wants the proofs correct and true today.

## The version of the paper you review
The pinned commit is **`cd4a9e9`** (HEAD at launch). The last commit that touched the paper is `2161856` (W19b).

Read every paper file with `git show cd4a9e9:paper/sections/<file>`. Do NOT read the working-tree `paper/`: it holds uncommitted W20 polish edits. Every line number you cite is a line number at `cd4a9e9`. Write the commit at the top of your review.

`appendix_theory.tex` at `cd4a9e9` is laid out as follows:

| Section | Content | Line |
|---|---|---|
| A.1 | Notation | l.27 |
| A.2 | Outline | l.106 |
| A.3 | Reduction | l.129 |
| A.4 | Coordinates | l.134 |
| A.5 | Mixture | l.200 |
| A.6 | Spline | l.213 |
| A.7 | Prior mass | l.236 |
| A.8 | Denominator | l.316 |
| A.9 | Localization | l.383 |
| A.10 | Shells | l.482 |
| A.11 | Proof of Theorem 1 | l.543 |
| A.12 | Proof of Theorem 2 | l.643 |
| A.13 | Truncated Gamma | l.869 |

## R-T1: Theorem 1 (`thm:contraction`, a single quantile level)
**Review the whole proof as it stands in the paper:**
- `theory.tex` §3.1–3.3: the setting, Assumptions A and B, the conditions ($\Lambda0$), ($\Lambda1$) and the support condition, the truncated-Gamma example and the properness claim, and the statement of Theorem 1;
- `appendix_theory.tex` A.1 (notation) and A.2–A.11: every lemma, the proposition and the main proof;
- A.13: the proposition that the truncated Gamma prior satisfies the conditions.

**References only:** `writing/W16_Theorem1_Proof/THEOREM1_PROOF.tex` and `theory/T21_Natural_Prior/PHASE_A_FINAL.tex`.

**Output:** `theory/T33_Paper_Proof_Review/review_T1.md`.

## R-T2: Theorem 2 (`thm:joint`, joint quantile levels without crossing)
**Review the whole proof as it stands in the paper:**
- `theory.tex` §3.4 (`sec:joint-result`, l.103 ff.): the statement, the constants paragraph, the J = 1 sentence and the Scope remark;
- `appendix_theory.tex` A.12.

**Theorem 1 ingredients:** check every ingredient of Theorem 1 that A.12 invokes, at the point where it is invoked. Its hypotheses must hold there, and it must be used in a form the paper actually states. You need not re-review all of Theorem 1's proof.

**Reference only:** `theory/T32_Joint_Random_Lambda_Proof/FINAL.tex`. Its Corollary R (`cor:raw`, l.512–555) is the signed-off source of Theorem 2.

**Output:** `theory/T33_Paper_Proof_Review/review_T2.md`.

## What to do (both reviewers)
- **Re-derive every step yourself.** Do not take the paper's word.
- **Check:**
  - that each statement matches its proof: the hypotheses used are the hypotheses stated, and the conclusion proved is the conclusion stated;
  - that every constant and threshold is valid, and is free of the truth (and of τ) wherever the paper claims so;
  - that the hypotheses of every cited lemma hold where it is used;
  - measurability, and the properness and normalisation of every posterior and mixture;
  - that every symbol is defined before it is used, and used consistently.
- **Classify each finding:**
  - **ERROR**: a statement that is wrong or false;
  - **GAP**: a missing step that is not obvious;
  - **PRECISION**: true, but imprecise in a way a referee would flag;
  - **NIT**: style.
- **Give, for each finding:** an ID (T1-01… or T2-01…), its location (file and line at `cd4a9e9`), the class, why it matters, and a proposed fix (exact replacement text where possible).
- **End with a summary:** counts by class, and a verdict. Is the theorem correct as stated and proved? If not, what is the smallest change that makes it so?

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. LaTeX (MiKTeX) only, and only if you need it.
- **No paper edits.** Do NOT edit anything under `paper/`.
- **Files.** Write only your review file.
- **Commit.** Commit only your review file, with an explicit path: `git commit -m "T33: review_T<k>" -- theory/T33_Paper_Proof_Review/review_T<k>.md`. Commit nothing else. Never run git push.
- **Padilla.** Never cite Padilla Lemma 19 or Lemma 24 as valid.
- **Effort and limits.** Effort high. On a usage limit, wait for the reset; never switch provider.
- **When done:** reply with the path, the commit hash, the counts by class and the verdict.
