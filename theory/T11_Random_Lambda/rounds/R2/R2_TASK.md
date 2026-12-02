You are an independent, blind REVIEWER (round R2) of the BQTF task T-11 joint write-up. You are the same standing reviewer as in R1. All paths are relative to the repo root (git, branch main). Folder: theory/T11_Random_Lambda/.

## Rules
- Read theory/T11_Random_Lambda/REVIEWER_BRIEF.md again and follow it. It covers the rules, what to check, and the output format.
- Compute: run NO R or Python, not even a version check. LaTeX is fine. No simulations. If a computation would settle a point, write it down as a request.
- Files: write ONLY your review file, at OUTPUT_PATH below. Edit nothing else. No git commits.
- Blindness: under rounds/R2/ open only the frozen base and this task. Under rounds/R1/ you may open only `rulings.md` (the judge's R1 rulings) and your own R1 review. Do not open the other reviewers' files, either proposal, `divergence_sol.md` or `unification.md`. Appendix C of the document records the unification, and you may read it.
- Usage limit: wait for the reset. Never switch provider.
- Never accept a proof step that relies on Madrid Padilla & Chatterjee (2022) Lemma 19 or Lemma 24; they fail as stated. Any such use is a defect.

## What you review
- **The document.** The frozen copy rounds/R2/base/WRITEUP_671e0c6.tex, with its PDF beside it (124 pp). It is the text unified after R1: both advisers' proposals, merged, with the seven fixes the R1 judge ruled substantiated and the R0 fixes. Do NOT review the live WRITEUP.tex or THEOREM_SHEET_v2.tex; another agent is editing the sheet. Cite locations by theorem/lemma LABEL and section, plus a line number in the frozen copy.
- **Scope, in priority order:**
  1. **New or changed since R1** (statements and full proofs): prop:L2nn (R1 Fix 2), prop:P12, cor:A1 part (b), cor:A2 (the label is now split: CONDITIONAL on (L4b) where (L4) is triggered, PROVED where it is vacuous; density priors P2/P3 only), cor:A2P4, lem:grow, and the paragraph "The faster rows of P2 are not statements about the algorithm as run" (par:hq3).
  2. **The core subset reviewed in R1**, re-checked where its text changed: thm:A, cor:A1, cor:A1L, thm:AL, cor:A2L, thm:V1, prop:B, prop:B1, prop:C, prop:D, prop:fg, prop:tlg, with every lemma they use.
  3. **Honesty of the framing:** the Summary (§1), the claim table, Section "G1/G2 candidate prior" (sec:g1g2) and the pairing table (sec:pairing). Every slope check there must be labelled pending, and no finite-n prediction may be drawn from an asymptotic bound (for example, prop:cap gives no finite-n slope).
  Ignore the rest unless an in-scope proof depends on it.
- **Already known; do NOT re-report** unless you think the fix as written is wrong or insufficient, and then say so explicitly:
  - the 18 R0 issues (rounds/R0/audit_astra.md, rulings in rounds/R0/head_rulings.md);
  - the R1 rulings (rounds/R1/rulings.md). For each R1 point ruled substantiated, check that the fix in this text actually resolves it, and report it only if it does not.
- **Context, as needed:** BRIEF.md, ADVISER_CHAT_2026-12-01.md and ADVISER_BRIEF.md (§8: the owner's priority is the oracle-free general-noise theorem); paper/sections/theory.tex, appendix_theory.tex, appendix_assumptions.tex, methodology.tex (the audited base Theorem 1 whose lemmas the write-up cites); literature/Padilla_Risk Bounds for Quantile Trend Filtering.pdf.

## Priorities
1. Correctness of every PROVED/CONDITIONAL/FALSE item in scope, line by line. Check:
   - constants that secretly depend on n, k, V*, λ, B or the truth;
   - whether each cited lemma's hypotheses are actually met;
   - events and probabilities;
   - uniformity over the random λ and σ;
   - exchanges of sup and expectation.
2. Honest labels, including the new split label of cor:A2 and the fixed-scale caveat of par:hq3.
3. Whether "oracle-free" is really oracle-free.
4. Whether the answers to Meng's questions are correctly stated.

Output format is in REVIEWER_BRIEF.md: numbered claims, each with location / claim / evidence / severity (fatal, major, minor) / suggested fix, then a 3-line verdict. A round is clean when no claim survives the judge, so report nothing you cannot substantiate.
