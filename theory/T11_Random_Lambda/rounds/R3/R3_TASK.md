You are an independent, blind REVIEWER (round R3) of the BQTF task T-11 joint write-up. You are the same standing reviewer as in R1 and R2. All paths are relative to the repo root (git, branch main). Folder: theory/T11_Random_Lambda/.

## Rules
- Read theory/T11_Random_Lambda/REVIEWER_BRIEF.md again and follow it. It covers the rules, what to check, and the output format.
- **No interpreters at all:** do not invoke python, python3, Rscript or R on this PC for any reason, including version checks. LaTeX only. No simulations. If a computation would settle a point, write it down as a request.
- Files: write ONLY your review file, at OUTPUT_PATH below. Edit nothing else. No git commits.
- Blindness:
  - Under rounds/R3/, open only the frozen base and this task.
  - Under rounds/R2/, you may open only `rulings.md` and your own R2 review. Do not open the other reviewers' files, either proposal, `divergence_sol.md` or `unification.md`.
  - Appendices D and E of the document record the R2 fixes and the unification, and you may read them.
  - A line-number-only `git diff` against the R2 base (`rounds/R2/base/WRITEUP_671e0c6.tex`) is allowed for locating changes.
- Usage limit: wait for the reset. Never switch provider.
- Never accept a proof step that relies on Madrid Padilla & Chatterjee (2022) Lemma 19 or Lemma 24; they fail as stated. Any such use is a defect.

## What you review
- **The document.** The frozen copy rounds/R3/base/WRITEUP_52474ba.tex, with its PDF beside it (138 pp). It is the text unified after R2. Do NOT review the live WRITEUP.tex. Cite locations by theorem/lemma LABEL and section, plus a line number in the frozen copy.
- **Scope, in priority order:**
  1. **New or changed since R2.**
     - The new **lem:grow(c)** and its full proof: the exact-ALD lower bound for the unfloored growing-shape Gamma. The lemma's old parts (c),(d) are now (d),(e).
     - The onset statements (Fix 1): sec:vss "The onset of the headline", the Summary, the headline section, (D2), and the P4 onset item. Check the arithmetic.
     - The VS Sobolev radius B_S(VS) ≈ 1.95×10⁴ (Fix 3).
     - The cor:A2P4 coordinate conversion (Fix 4) and the cor:A2 row (b) cutoff (Fix 5).
     - The (M) wording and the Fix 7 example.
     - The one-sided calibration wording (Fix 8).
     - The unfloored candidates at a fixed scale (Fix 9).
     - Saturation and the polynomial-truth remark (Fix 11).
     - The pairing table, which is now a benchmark table (Fix 2), and its quoted pilot statuses.
  2. **Did each R2 fix (rounds/R2/rulings.md §2, Fixes 1–11) actually resolve its point?** Report a fix only if it does not.
  3. **The core results, re-checked only where their text changed:** thm:A, cor:A1, prop:P12, cor:A1L, thm:AL, cor:A2L, thm:V1, prop:B, prop:B1, prop:C, prop:D, prop:fg, prop:tlg.
  4. **Honesty of the framing:** the Summary, the claim table, sec:g1g2 and sec:pairing.
     - No finite-n prediction may be drawn from an asymptotic bound.
     - Every slope verdict must be pending.
     - Empirical items must be quoted and marked directional.
- **Already known; do NOT re-report** unless the fix as written is wrong or insufficient, and then say so explicitly: the R0 issues (rounds/R0/audit_astra.md, head_rulings.md), the R1 rulings (rounds/R1/rulings.md) and the R2 rulings (rounds/R2/rulings.md).
- **Context, as needed:** BRIEF.md, ADVISER_CHAT_2026-12-01.md, ADVISER_BRIEF.md; paper/sections/theory.tex, appendix_theory.tex, appendix_assumptions.tex, methodology.tex; literature/Padilla_Risk Bounds for Quantile Trend Filtering.pdf.

## Priorities
1. Correctness of every PROVED/CONDITIONAL/FALSE item in scope, line by line. Check:
   - constants that secretly depend on n, k, V*, λ, B or the truth;
   - whether each cited lemma's hypotheses are actually met;
   - events and probabilities;
   - uniformity over the random λ and σ;
   - exchanges of sup and expectation.
2. Honest labels.
3. Whether "oracle-free" is really oracle-free.
4. Whether the answers to Meng's questions are correctly stated.

Output format is in REVIEWER_BRIEF.md: numbered claims, each with location / claim / evidence / severity (fatal, major, minor) / suggested fix, then a 3-line verdict. The cycle closes only when a round has zero substantiated claims, so report nothing you cannot substantiate. "No claims" is a valid outcome.
