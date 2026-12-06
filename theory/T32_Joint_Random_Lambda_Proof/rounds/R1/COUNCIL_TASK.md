# T32 R1 council task: EXHAUSTIVE (owner rule T23; `theory/T21_Natural_Prior/COUNCIL_BRIEF.md`)

You are one of three independent council reviewers: Fable (CW), Astra and Neon. You are blind to the others; never open another reviewer's `council_*.md`. Follow `theory/T21_Natural_Prior/COUNCIL_BRIEF.md` for the rules and the output format. **Round 1 is EXHAUSTIVE. It is the only round in which new issues on this material can be raised.** Later rounds (at most 3 in total) rule only on fixes.

## What you review
- `theory/T32_Joint_Random_Lambda_Proof/rounds/R1/merged.tex` (16 pp) and its PDF.
  - It contains Theorem J, the joint-quantile contraction for random λ under Theorem 1 (support condition), with common κ and fixed σ₀ⱼ.
  - It includes the truncated-product lemma, properness and measurability (with the factor (λ/2)^m), the random-λ sup-norm lemma, Lemma cond and Lemma gap, the transfer and union-bound step, and the constants and onset.
- `rounds/R1/unification.md`, which has the check list (§4) and the pre-council corrections (§6).
- **Context:**
  - both proposals;
  - `divergence_sol.md` and `sweep.md`;
  - `theory/T31_Joint_Random_Lambda/FEASIBILITY.md`;
  - T-11 at cf5d81e (`git show cf5d81e:theory/T11_Random_Lambda/WRITEUP.tex`);
  - W16 `writing/W16_Theorem1_Proof/THEOREM1_PROOF.tex`;
  - **the paper at commit 4257cdc** (`git show 4257cdc:paper/sections/...`). The working tree of paper/ has uncommitted edits from another task, so do not use it.

## Your job
1. **Review the whole document.** Check every statement, proof step, constant, quantifier, event and citation, and every label. In particular:
   - Is the truncated-product identity correct? The indicator sits on Θ only, and independence is used in the factorisation.
   - Is the properness bound correct, including the factor (λ/2)^m?
   - Is the mixture sup-norm bound uniform over λ ≥ ℓ_n? Does it follow from T-11 lem:local and lem:den as stated at cf5d81e?
   - Does the transfer and union-bound step give the max_j bound with the stated M, C and n₀?
   - Is the dependence list of n₀ correct? This includes check-list item 7: is Theorem 1's onset τ-free?
   - Is the scope respected? That means fixed σ₀ only, no Theorem 2, no condition-then-mix route, no "hard/soft floor" wording, and no assumption of ALD-generated data.
2. **The check list** (merged.tex §8 / unification.md §4). Give one row per item: checked-correct, or a claim ID.

## Output
Write `theory/T32_Joint_Random_Lambda_Proof/rounds/R1/council_<you>.md`. Prefix your claim IDs with F, A or N. Include:
- the claims, in the brief's format;
- the check-list table;
- a 3-line verdict.

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. LaTeX only.
- Write only your review file.
- **Never run git push; commit nothing to origin; send changes to the Theory head.** Do not commit at all.
- Effort high. On a usage limit, wait for the reset; never switch provider.
- Never cite Padilla Lemma 19 or Lemma 24 as valid.
