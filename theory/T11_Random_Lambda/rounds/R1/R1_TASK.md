You are an independent, blind REVIEWER (round R1) of the BQTF task T-11 joint write-up. Repo root: C:\Users\felip\Bayesian-Quantile-Trend-Filtering (git, branch main). Folder: theory/T11_Random_Lambda/.

## Rules
- Read theory/T11_Random_Lambda/REVIEWER_BRIEF.md first and follow it. It covers the rules, what to check, and the output format.
- Compute: run NO R or Python. LaTeX is fine. No simulations. If a computation would settle a point, write it down as a request.
- Files: write ONLY your review file, at OUTPUT_PATH below. Edit nothing else. No git commits.
- Blindness: do not open any other file under rounds/R1/ except the frozen base described next.
- Usage limit: wait for the reset. Never switch provider.
- Never accept a proof step that relies on Madrid Padilla & Chatterjee (2022) Lemma 19 or Lemma 24; they fail as stated. Any such use is a defect.

## What you review
- **The document.** The frozen copy rounds/R1/base/WRITEUP_82b7bb0.tex, with its PDF beside it. Another agent is editing theory/T11_Random_Lambda/WRITEUP.tex in parallel, so do NOT review that live file. Cite locations by theorem/lemma LABEL and section, plus a line number in the frozen copy.
- **Scope: the core subset only.** Review these results, their statements and their full proofs, including every lemma they use (in §9 Proofs):
  - thm:AL (headline: A/B, σ learned, floor, (M))
  - cor:A2L (prior P4, the adaptive rows with learned σ)
  - thm:A (fixed σ, floor), plus cor:A1 and cor:A1L
  - thm:V1 (exact ALD, σ learned, no floor, L1–L2)
  - prop:B (no adaptation at the floor order)
  - prop:B1 (learned σ under A/B alone: inconsistency)
  - prop:C and prop:D (necessity of a floor)
  - prop:fg (the fixed Gamma prior's exact rate)
  - prop:tlg (the two-level Gamma / beta-prime meets L1–L2)
  - also the Summary (§1) and the claim-table rows for these items: are the labels and conclusions honest?
  Ignore the rest unless a core proof depends on it.
- **Already known; do NOT re-report.** An internal audit (R0) already found 18 issues, and all are being fixed. They are listed in rounds/R0/audit_astra.md, with rulings in rounds/R0/head_rulings.md. Read both first. Report a point only if it is NEW, or if you think an R0 fix as described is itself wrong or insufficient; in that case say so explicitly.
- **Context, as needed:**
  - BRIEF.md, ADVISER_CHAT_2026-12-01.md and ADVISER_BRIEF.md (§8: the owner's priority is the oracle-free general-noise theorem);
  - THEOREM_SHEET_v2.tex (statements with the R0 fixes applied);
  - paper/sections/theory.tex, appendix_theory.tex, appendix_assumptions.tex, methodology.tex (the audited base Theorem 1 whose lemmas the write-up cites);
  - literature/Padilla_Risk Bounds for Quantile Trend Filtering.pdf.

## Priorities
1. Correctness of every PROVED/FALSE item in scope, line by line. Check:
   - constants that secretly depend on n, k, V*, λ, B or the truth;
   - whether each cited lemma's hypotheses are actually met;
   - events and probabilities;
   - uniformity over the random λ and σ;
   - exchanges of sup and expectation.
2. Honest labels.
3. Whether "oracle-free" is really oracle-free.
4. Whether the answers to Meng's questions are correctly stated.

Output format is in REVIEWER_BRIEF.md: numbered claims, each with location / claim / evidence / severity (fatal, major, minor) / suggested fix, then a 3-line verdict.
