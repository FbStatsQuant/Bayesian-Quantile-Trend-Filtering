# T-11 · Round R4 · Independent Review (Neon)

**Document reviewed:** `theory/T11_Random_Lambda/rounds/R4/base/WRITEUP_3a720ee.tex` (frozen copy).  
**Scope:** Priority 1 (all lines changed since R3: "exactly" corrections, polynomial-truth sentences, `lem:grow`(c) scope sentence, `sec:vss` onset table and "Which entry is larger" paragraph, DET-oracle wording, and separability parentheticals), Priority 2 (verification of R3 Fixes 1–3 and advisories F3, A5, A6, A7), and Priority 3 (whole-document check of proofs, labels, "oracle-free" discipline, Meng's Q1–Q3 answers, and framing honesty). No R or Python was run; all checks are by hand.

---

## Numbered Claims

**No claims.** Zero substantiated defects were found anywhere in the document.

---

## Verification Summary

- **R3 Fix 1 ("exactly" corrections, §8.1 line 1394 and §9.2 line 1494):** Both residual occurrences of *"exactly"* on the Sobolev upper bound of Theorem~\ref{thm:V1} have been replaced with *"with no extra factor (an upper bound; under ALD)"* (line 1394) and *"with no extra factor, as an upper bound, under exact ALD without a floor"* (line 1494), finishing R2 Fix 11 cleanly with no remaining contradictions.
- **R3 Fix 2 (polynomial-truth sentence, §1 line 126 and §9.1 line 1467):** Both occurrences are now explicitly scoped to the beta-prime prior, described as a pointer to the unlabelled remark after Theorem~\ref{thm:V1}, and paired with the counter-example Gg via Lemma~\ref{lem:grow}(c).
- **R3 Fix 3 (`lem:grow`(c) scope sentence, §5.7 line 1236):** Replaced with *"Lemma~\ref{lem:grow}(c) itself does not apply under A and B: its proof uses the exact specification"*, removing the unfounded denial that any lower bound exists under A and B while keeping the document's scope record accurate.
- **Adopted advisories F3, A5, A6, A7:**
  - F3 (§5.5 line 1155, Appendix D line 2933): refined first threshold of `lem:den` corrected to *"about $10^4$ (at $\kappa'=\kappa$)"* (matches $2^{12/13}(1.5\times 10^{-5})^{-10/13}\approx 9.7\times 10^3$).
  - A5 (§5.5 lines 1148, 1155): second `lem:den` entry properly labelled the leading-term crossover with equality/approximation notation (`n =` / `n \approx`); the omitted term's relative size $8^{-3/4}C_{sb}^{-1/4}(\sigma_0\kappa)^{3/4}\approx 5\times 10^{-5}C_{sb}^{-1/4}$ checks out; the paragraph *"Which entry is larger"* includes the `cor:A1L` ($10^{16}$) row and states accurately that which step binds is not determined by the table.
  - A7 (§5.6 lines 1201, 1219): DET-oracle summary corrected to *"in the range of the learned arms in three of the four comparisons, and somewhat higher on VS at $n=250$"*, matching the printed figures beside it.
  - A6 (§1 line 136, §5.6 lines 1202, 1203): *"not separable"* statements are attributed as *"(the plan's judgment; no calculation here)"*.
- **Whole-document verification (Priority 3):** Re-checked the remaining proofs across §§10.2–10.8 (`prop:B`, `prop:C`, `lem:crit` / `prop:D`, `prop:minimax`, `prop:knot`, `prop:cap`, `prop:bv`, `prop:q1`, `prop:gibbs`, `prop:B1`, `prop:sharp`, `prop:scaleid`, `prop:centre`, `prop:map`, `prop:station`, `rem:kappaV`), together with all labels, HQ rulings, "oracle-free" avoidance, Meng's Q1–Q3 answers, and §5 framing/benchmark tables. Every proof step, constant dependence, label, and framing caveat is consistent and sound, and no proof relies on Madrid Padilla & Chatterjee (2022) Lemma 19 or Lemma 24.

---

## Verdict

Round R4 is clean: zero fatal, zero major, and zero minor claims were found.  
All three R3 fixes and all four adopted advisories (F3, A5, A6, A7) resolve their points cleanly without introducing any new inconsistency.  
Across the full document, every proved/conditional/false statement, proof, label, and framing caveat is mathematically sound and honest, and the review cycle can close.
