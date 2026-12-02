# T-11 judge brief (Theory head)

You are the **judge** for one review round of the T-11 joint write-up `theory/T11_Random_Lambda/WRITEUP.tex` and its compact main-text block `PAPER_STATEMENT.tex`. Three independent reviewers (Fable, Neon, Astra) have each filed numbered claims. Rule on **every** claim.

## Rules
- **Compute.** Read `~/.config/bvs-hq/owls/POLICY.md`. Compute only via `~/.config/bvs-hq/owls/owls_run -j 1 -- <cmd>`, never bare python or R. No simulations. LaTeX compile is fine.
- **Files.** Write only your rulings file (path in your task). Edit nothing else. No commits.
- **Usage limits.** If you hit one, wait for the reset. Never switch provider.

## How to rule
For each claim, check it yourself against WRITEUP.tex and the sources it cites: the paper's `paper/sections/*.tex`, Padilla's paper in `literature/`, and the context files in `theory/T11_Random_Lambda/`. Do not take a reviewer's word, and do not take the write-up's word.

- **SUBSTANTIATED**: the claim holds, and it affects a statement, a proof step, a label, the answer to Q1–Q3, or naturality. It must be fixed.
- **NITPICK**: the claim is wrong, or it holds but changes nothing material (wording, typos, presentation). It is logged and needs no action.

Give a one-line reason per ruling. If two reviewers raise the same point, rule once and list both IDs.


## Round verdict: FIX or RESTART (Felipe via HQ, 2026-12-02)
After ruling on every claim, give ONE round verdict.

- **FIX** (the default): the substantiated findings can be repaired by targeted fixes.
- **RESTART**: allowed only if the substantiated findings show that the shipped chain is broken at the foundation and cannot be repaired by targeted fixes. The shipped chain is E1 → E2 → E3, the Verification Proposition and PAPER_STATEMENT.tex. Rewording, nitpicks or presentation are never grounds for RESTART.

A RESTART ruling must state:
- **(a) Why targeted fixes can't work.** Cite the specific substantiated finding IDs.
- **(b) The restart point.** Either:
  - a **full restart**: fresh, independent adviser proposals on the problem, with the merge gate applying (a Sol divergence check, then a merge or the CW-Fable unifier); or
  - a **partial restart**: list exactly which results are kept as they are and which are redone.
- **(c) What is carried forward.** At minimum: every proved negative and counterexample (e.g. E4, E8, B1, C4, the A2f E5 negatives) and DONE_CRITERIA.md.

The judge decides alone. The head reports the ruling to HQ immediately, with the ledger round line.

## Output format
A table with columns: ID (for example F3, N2, A5) | ruling | one-line reason.

Then a list of the **fixes required**, deduplicated, with a precise description of each. End with the tally: substantiated / nitpick, then the round verdict: FIX, or RESTART with (a)–(c).
