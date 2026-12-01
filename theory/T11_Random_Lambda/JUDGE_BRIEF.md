# T-11 judge brief (Theory head)

You are the **judge** for one review round of the T-11 joint write-up `theory/T11_Random_Lambda/WRITEUP.tex`. Three independent reviewers (Fable, Neon, Astra) have each filed numbered claims. Rule on **every** claim.

## Rules
- **Compute.** Read `~/.config/bvs-hq/owls/POLICY.md`. Compute only via `~/.config/bvs-hq/owls/owls_run -j 1 -- <cmd>`, never bare python or R. No simulations. LaTeX compile is fine.
- **Files.** Write only your rulings file (path in your task). Edit nothing else. No commits.
- **Usage limits.** If you hit one, wait for the reset. Never switch provider.

## How to rule
For each claim, check it yourself against WRITEUP.tex and the sources it cites: the paper's `paper/sections/*.tex`, Padilla's paper in `literature/`, and the context files in `theory/T11_Random_Lambda/`. Do not take a reviewer's word, and do not take the write-up's word.

- **SUBSTANTIATED**: the claim holds, and it affects a statement, a proof step, a label, the answer to Q1–Q3, or naturality. It must be fixed.
- **NITPICK**: the claim is wrong, or it holds but changes nothing material (wording, typos, presentation). It is logged and needs no action.

Give a one-line reason per ruling. If two reviewers raise the same point, rule once and list both IDs.

## Output format
A table with columns: ID (for example F3, N2, A5) | ruling | one-line reason.

Then a list of the **fixes required**, deduplicated, with a precise description of each. End with the tally: substantiated / nitpick.
