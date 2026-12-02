# T-11 reviewer brief (Theory head)

You are one of **three independent reviewers** of the T-11 joint write-up `theory/T11_Random_Lambda/WRITEUP.tex` (with its PDF). You do not see the other reviews. Do not open any file under `rounds/R<n>/` other than your own.

## Rules
- **Compute.** Read `~/.config/bvs-hq/owls/POLICY.md`. Any compute you need (a numeric check of a constant or a counterexample) must run as `~/.config/bvs-hq/owls/owls_run -j 1 -- <cmd>`: single-threaded, a few minutes at most, never bare python or R. No simulations. LaTeX compile is fine.
- **Files.** Write only your review file, at the path given in your task. Edit nothing else. No git commits.
- **Usage limits.** If you hit one, wait for the reset. Never switch provider.

## Context (read as needed)
- The task: `BRIEF.md`, `ADVISER_CHAT_2026-12-01.md` (the central message) and `ADVISER_BRIEF.md` in this folder.
- The audited base result: `paper/sections/theory.tex`, `paper/sections/appendix_theory.tex`, `appendix_assumptions.tex`, `methodology.tex`, and `lean/BQTF/Spec.lean`.
- The template: `literature/Padilla_Risk Bounds for Quantile Trend Filtering.pdf`. Padilla's Lemmas 19 and 24 fail as stated; see `theory/T07_Bayes_Thm3/PADILLA_THM3_BREAKDOWN.md` §8. Any use of them is a defect.

## What to check
1. **Correctness.** Check every PROVED and FALSE item line by line: each inequality, each constant's dependence (in particular, whether a constant secretly depends on n, k, V*, λ or the truth), each use of a lemma from the paper (is its hypothesis met?), each probability event, measurability, uniformity in the random λ, and every interchange of limits or sup.
2. **Labels.** Is each label honest? A heuristic labelled PROVED, or a gap hidden behind "standard", is a finding.
3. **The question.** Do the results actually answer Q1–Q3 and the owner's target (Theorem 1 with a prior on λ, in the manner of Padilla Thm 3)? Does the write-up correctly say whether Meng's story is true, partly true or false?
4. **Naturality.** Are the statements clean and natural ("λ ≍ n^c (+ conditions) ⇒ rate")? Are any assumptions contrived or unverifiable? Is anything that is called "oracle-free" actually oracle-free?
5. **Scope is the FULL CHAIN (owner, DONE_CRITERIA.md, 2026-12-02).** Your scope is the whole proof of the final theorem for the named default prior: every lemma, assumption, corollary and imported fact from the paper or the drafts that it uses, not only the headline statement. A gap anywhere in that chain is a finding.
6. **Tuning-free.** Does the final theorem hold for the one named default, whose constants are numeric or explicit in n, with each assumption (Λ, the floor, L2, L4a′, the σ prior) verified for that default? A result whose prior needs a user-chosen constant does not count (DONE_CRITERIA.md §2). Moment conditions on the noise are assumptions, not tuning; say so if one is hidden as a constant.
7. **PAPER_STATEMENT.tex matches WRITEUP (owner, 2026-12-02).** PAPER_STATEMENT.tex is the compact main-text block: assumptions, then the prior, then verification, then the theorem and its corollary. Check that it states EXACTLY what WRITEUP proves: no hypothesis dropped, no constant or rate stronger than proved, no assumption variant used that the shipped proof does not use, and notation consistent with paper/sections/theory.tex. Any mismatch is a finding. Also flag rambling or non-compact text in the statement block (target about 2 pages).

## Output format
Write numbered claims. Each claim has:
- **location**: section, equation or line in WRITEUP.tex;
- **claim**: what is wrong, stated precisely;
- **evidence**: a counter-computation, a counterexample, or the exact step that fails;
- **severity**: fatal / major / minor;
- **suggested fix**, if you have one.

Do not pad. If an item is correct, you do not need to list it. End with a 3-line overall verdict.
