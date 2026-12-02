You are an independent, blind REVIEWER (round R7) of the BQTF task T-11 joint write-up. You are the same standing reviewer as in R1–R6. All paths are relative to the repo root (git, branch main). Folder: theory/T11_Random_Lambda/.

## Rules
- Read theory/T11_Random_Lambda/REVIEWER_BRIEF.md again and follow it. It covers the rules, what to check, and the output format.
- **No interpreters at all:** do not invoke python, python3, Rscript or R on this PC for any reason, including version checks. LaTeX only. No simulations. If a computation would settle a point, write it down as a request.
- Files: write ONLY your review file, at OUTPUT_PATH below. Edit nothing else. **Never run git push; commit nothing.**
- Blindness:
  - Under rounds/R7/, open only the frozen base and this task.
  - Under rounds/R6/, you may open only `rulings.md` and your own R6 review. Do not open the other reviewers' files, the proposals, `divergence_sol.md` or `unification.md`.
  - Appendices F to I of the document record the R3 to R6 passes, and you may read them.
  - A line-number-only `git diff` against the R6 base (`rounds/R6/base/WRITEUP_6cbcd46.tex`) is allowed for locating changes.
- Usage limit: wait for the reset. Never switch provider.
- Never accept a proof step that relies on Madrid Padilla & Chatterjee (2022) Lemma 19 or Lemma 24; they fail as stated. Any such use is a defect.

## What you review
- **The document.** The frozen copy rounds/R7/base/WRITEUP_cf5d81e.tex, with its PDF beside it (154 pp). It is the text after the R6 pass, which finished the sweep: every remaining summary sentence outside proofs and displayed statements (the trade-off section, Scope, Meng's question, the answers, O1–O7, the appendices and the captions) was checked against its displayed statement. No displayed statement and no proof changed. Cite locations by label and section, plus a line number in the frozen copy.
- **Scope, in priority order:**
  1. **The lines changed since R6:** App. I lists every changed line. Check each against its displayed statement in both directions: no hypothesis missing, none added that the statement lacks, no necessity or exactness overstated.
  2. **Did the R6 fixes (rounds/R6/rulings.md §2, Fixes 1–3, and the §3 sweep list) resolve their points?** Report a fix only if it does not.
  3. **The whole document.** This round can close the cycle (owner rules R2 and R5), so any genuine defect anywhere is in scope: a wrong step, a dishonest label, a framing that overclaims. Do not re-report anything on a known list.
- **Already known; do NOT re-report** unless the fix as written is wrong or insufficient, and then say so explicitly:
  - the R0 issues;
  - the R1–R6 rulings (rounds/R1/ to rounds/R6/rulings.md);
  - the R3 nitpicks A2–A4, which are parked candidate results. The text's "is not proved" is correct.
- **Context, as needed:** BRIEF.md, ADVISER_CHAT_2026-12-01.md, ADVISER_BRIEF.md; paper/sections/theory.tex, appendix_theory.tex, appendix_assumptions.tex, methodology.tex; literature/Padilla_Risk Bounds for Quantile Trend Filtering.pdf.

## Priorities
1. Correctness of every PROVED/CONDITIONAL/FALSE item, line by line, where you review it.
2. Honest labels.
3. Whether "oracle-free" is really oracle-free.
4. Whether the answers to Meng's questions are correctly stated.

Output format is in REVIEWER_BRIEF.md: numbered claims, each with location / claim / evidence / severity (fatal, major, minor) / suggested fix, then a 3-line verdict. A further result the text could add is not a defect unless a sentence of the text contradicts it. Report nothing you cannot substantiate. "No claims" is a valid outcome.
