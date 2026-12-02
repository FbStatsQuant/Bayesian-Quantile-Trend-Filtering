# T-11 judge brief (Theory head)

You are the **judge** for one review round of the T-11 joint write-up `theory/T11_Random_Lambda/WRITEUP.tex`. Three independent reviewers (Fable, Neon, Astra) have each filed numbered claims. Rule on **every** claim.


**Fixed rule (Felipe, restated by HQ 2026-12-02): the judge is ALWAYS Fable**: the **same standing Fable judge every round** (owner rule R0, `hq/OWNER_RULES.md`), on `claudeAgent` (CW) / `claude-fable-5-2` at effort high. No other model judges. If Fable hits a usage limit, the round waits for the reset.
## Rules
- **Compute (PC rule, 2026-12-02).** The project now runs on Felipe's PC; the old Owls compute policy no longer applies. Run **no** R or Python (no `python`, `python3`, `R`, `Rscript`) without Felipe's OK through HQ. LaTeX (MiKTeX: `latexmk -pdf`, or `pdflatex` twice) is fine. No simulations. If a computation would settle a question, write it down as a request in your output.
- **No interpreters at all (HQ, 2026-12-03, after two python3 slips).** Do not invoke python, python3, Rscript or R on this PC for any reason, including version checks. LaTeX only.
- **Git (HQ, 2026-12-03).** Never run git push; commit nothing to origin; send changes to the Theory head. HQ is the only pusher (OWNER_RULES §1).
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
