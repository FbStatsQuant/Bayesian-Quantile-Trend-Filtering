# T-11 v1: cover note

**Version:** T-11 v1 = `theory/T11_Random_Lambda/WRITEUP.tex` (and `.pdf`) at commit **cf5d81e**, 154 pages. It was frozen on 2026-12-02 under OWNER_RULES T22.

**Status: reviewed clean (R7).** The blind review cycle (owner rules R1–R5) closed with round R7, after the judge's rulings: 0 substantiated, 6 nitpicks, 0 already known.
- **Panel:** three standing blind reviewers (Fable, Neon, Astra) and the standing Fable judge.
- **Fix passes:** two blind adviser proposals per pass (Fable, Astra), a divergence rating by Sol, and unification by the Fable adviser.
- **Substantiated issues by round:** R1 8, R2 17, R3 3, R4 1, R5 3, R6 5, R7 0. All of them were fixed.
- **Record:** `ROUND_LOG.md` and `rounds/R1`–`rounds/R7` (reviews, rulings, proposals, divergence reports, unifications).

**Coverage (the judge's statement; always quote it with "reviewed clean"):**
- Every claim filed in R1–R7 was ruled on and checked against the text.
- The reviewers re-derived the proofs across the rounds.
- **Not re-derived by anyone in this cycle:**
  - the constants of (F3), (F4) and (F6) quoted from the paper's appendix;
  - the Lean files;
  - the mixed-normal and Beta columns of the calibration table (Table l4b).

**About the "pre-review" marks inside v1.** The labels and status lines in the frozen text still say "pre-review", because they were written before R7 closed. This note supersedes them. The text itself is not edited after the clean round (T22).

**Errata:** `ERRATA_v1.1.md` lists the six optional one-clause edits from R7 (including the A2 κ wording at l.744). They are not applied. A v1.1 would get a short confirmation round, only when HQ says so.

**Companion files:**
- `SUMMARY_FOR_FELIPE.md`: plain language, two pages.
- `HEADLINE_STATEMENT_TENTATIVE.md`: the headline theorem and its assumptions, aligned with cf5d81e.
- `THEOREM_SHEET_v2.tex`: statements only, aligned with cf5d81e.
- `STATUS_NOTE_2026-12-03.md`: the status note, with updates.

**Scope reminders:**
- A single quantile level only.
- The headline rate is asymptotic: with the proof's constants, its onset at κ = 10⁻⁴ is far above the paper's n.
- Only the n^{−5/6} result describes the algorithm as run.
- P2's faster rows are conditional on σ₀ above about 0.32 (Gaussian) or 0.46 (mixed-normal).
