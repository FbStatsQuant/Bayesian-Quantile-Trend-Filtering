You are an independent, blind REVIEWER (round R5) of the BQTF task T-11 joint write-up. You are the same standing reviewer as in R1–R4. All paths are relative to the repo root (git, branch main). Folder: theory/T11_Random_Lambda/.

## Rules
- Read theory/T11_Random_Lambda/REVIEWER_BRIEF.md again and follow it. It covers the rules, what to check, and the output format.
- **No interpreters at all:** do not invoke python, python3, Rscript or R on this PC for any reason, including version checks. LaTeX only. No simulations. If a computation would settle a point, write it down as a request.
- Files: write ONLY your review file, at OUTPUT_PATH below. Edit nothing else. **Never run git push; commit nothing.**
- Blindness:
  - Under rounds/R5/, open only the frozen base and this task.
  - Under rounds/R4/, you may open only `rulings.md` and your own R4 review. Do not open the other reviewers' files, the proposals, `divergence_sol.md` or `unification.md`.
  - Appendices F and G of the document record the R3 and R4 passes, and you may read them.
  - A line-number-only `git diff` against the R4 base (`rounds/R4/base/WRITEUP_3a720ee.tex`) is allowed for locating changes.
- Usage limit: wait for the reset. Never switch provider.
- Never accept a proof step that relies on Madrid Padilla & Chatterjee (2022) Lemma 19 or Lemma 24; they fail as stated. Any such use is a defect.

## What you review
- **The document.** The frozen copy rounds/R5/base/WRITEUP_bd4ae74.tex, with its PDF beside it (141 pp). It is the text after the R4 fix pass: a surgical pass (the prop:scaleid summaries and one-clause corrections), with no new statement, remark, label or figure. Cite locations by label and section, plus a line number in the frozen copy.
- **Scope, in priority order:**
  1. **The lines changed since R4:** the claim table l.159 and the label of prop:scaleid (now with the law-of-large-numbers hypothesis), the contrast at l.521, the DET-oracle item (l.1219), the Gg sentence (l.126, l.1467), the prop:cap row (l.189), l.945, and the lem:grow(c) status marks. Line numbers are approximate; locate the changes by the diff against the R4 base.
  2. **Did the R4 fix (rounds/R4/rulings.md §2, Fix 1) resolve its point?** Report a fix only if it does not.
  3. **The whole document.** This round can close the cycle (owner rules R2 and R5), so any genuine defect anywhere is in scope: a wrong step, a dishonest label, a framing that overclaims. Do not re-report anything on a known list.
- **Already known; do NOT re-report** unless the fix as written is wrong or insufficient, and then say so explicitly:
  - the R0 issues;
  - the R1–R4 rulings (rounds/R1/ to rounds/R4/rulings.md);
  - the R3 nitpicks A2–A4, which are parked candidate results. The text's "is not proved" is correct.
- **Context, as needed:** BRIEF.md, ADVISER_CHAT_2026-12-01.md, ADVISER_BRIEF.md; paper/sections/theory.tex, appendix_theory.tex, appendix_assumptions.tex, methodology.tex; literature/Padilla_Risk Bounds for Quantile Trend Filtering.pdf.

## Priorities
1. Correctness of every PROVED/CONDITIONAL/FALSE item, line by line, where you review it.
2. Honest labels.
3. Whether "oracle-free" is really oracle-free.
4. Whether the answers to Meng's questions are correctly stated.

Output format is in REVIEWER_BRIEF.md: numbered claims, each with location / claim / evidence / severity (fatal, major, minor) / suggested fix, then a 3-line verdict. A further result the text could add is not a defect unless a sentence of the text contradicts it. Report nothing you cannot substantiate. "No claims" is a valid outcome.
