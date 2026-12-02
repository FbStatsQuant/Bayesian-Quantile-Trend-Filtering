# T-11 reviewer brief (Theory head)

You are one of **three independent reviewers** of the T-11 joint write-up `theory/T11_Random_Lambda/WRITEUP.tex` (with its PDF). You do not see the other reviews. Do not open any file under `rounds/R<n>/` other than your own.

## Rules
- **Standing reviewer (owner rule R0, 2026-12-02).** You are the standing reviewer for your role. Every later round (R2, R3, …) comes to your own thread as a new message. Review the text named in that message afresh, and stay blind to the other reviewers: never open their files. `hq/OWNER_RULES.md` wins over this brief.
- **Compute (PC rule, 2026-12-02).** The project now runs on Felipe's PC; the old Owls compute policy no longer applies. Run **no** R or Python (no `python`, `python3`, `R`, `Rscript`) without Felipe's OK through HQ. LaTeX (MiKTeX: `latexmk -pdf`, or `pdflatex` twice) is fine. No simulations. If a computation would settle a question, write it down as a request in your output.
- **No interpreters at all (HQ, 2026-12-03, after two python3 slips).** Do not invoke python, python3, Rscript or R on this PC for any reason, including version checks. LaTeX only.
- **Git (HQ, 2026-12-03).** Never run git push; commit nothing to origin; send changes to the Theory head. HQ is the only pusher (OWNER_RULES §1).
- **Files.** Write only your review file, at the path given in your task. Edit nothing else. No git commits.
- **Usage limits.** If you hit one, wait for the reset. Never switch provider.
- **Providers (head's note, OWNER_RULES P1, 9843bc9).** Claude reviewers run on Claude Work, `claudeAgent` (CW), at high. Codex and Antigravity reviewers run at high. `claude-personal` is banned.

## Context (read as needed)
- The task: `BRIEF.md`, `ADVISER_CHAT_2026-12-01.md` (the central message) and `ADVISER_BRIEF.md` in this folder.
- The audited base result: `paper/sections/theory.tex`, `paper/sections/appendix_theory.tex`, `appendix_assumptions.tex`, `methodology.tex`, and `lean/BQTF/Spec.lean`.
- The template: `literature/Padilla_Risk Bounds for Quantile Trend Filtering.pdf`. Padilla's Lemmas 19 and 24 fail as stated; see `theory/T07_Bayes_Thm3/PADILLA_THM3_BREAKDOWN.md` §8. Any use of them is a defect.

## What to check
1. **Correctness.** Check every PROVED and FALSE item line by line: each inequality, each constant's dependence (in particular, whether a constant secretly depends on n, k, V*, λ or the truth), each use of a lemma from the paper (is its hypothesis met?), each probability event, measurability, uniformity in the random λ, and every interchange of limits or sup.
2. **Labels.** Is each label honest? A heuristic labelled PROVED, or a gap hidden behind "standard", is a finding.
3. **The question.** Do the results actually answer Q1–Q3 and the owner's target (Theorem 1 with a prior on λ, in the manner of Padilla Thm 3)? Does the write-up correctly say whether Meng's story is true, partly true or false?
4. **Naturality.** Are the statements clean and natural ("λ ≍ n^c (+ conditions) ⇒ rate")? Are any assumptions contrived or unverifiable? Is anything that is called "oracle-free" actually oracle-free?

## Output format
Write numbered claims. Each claim has:
- **location**: section, equation or line in WRITEUP.tex;
- **claim**: what is wrong, stated precisely;
- **evidence**: a counter-computation, a counterexample, or the exact step that fails;
- **severity**: fatal / major / minor;
- **suggested fix**, if you have one.

Do not pad. If an item is correct, you do not need to list it. End with a 3-line overall verdict.
