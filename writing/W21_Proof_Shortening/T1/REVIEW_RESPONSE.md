# W21 / T1: Response to Astra review

Independent review by Astra (`codex`, `gpt-6.2-astra`, `reasoningEffort: high`) in `workers/astra_review.md`.

**Astra verdict:** **Approve with minor findings** (Lean, Paper, and Overall). Zero Critical or Major findings; four Minor findings and one Suggestion.

| Finding | Target | Severity | Decision | Action & reason |
|---|---|---|---|---|
| **F1** | `paper_proof.tex:188` (`pf:lem:den` window hypothesis $\lambda^*/q \ge \ell_n$) | Minor | **Rejected** | Specialization D6 was agreed with T2 in `COORDINATION.md` C4 (item 2), already spliced into `paper/` and passed HQ's independent Opus CT check. Theorem 1 and Theorem 2 only apply Lemma `pf:lem:den` with $\lambda^*/q = \ell_n$; as Astra confirms, the general-$W$ bound is immediately recoverable from this statement by taking $q' = \lambda^*/\ell_n \le q$ when $\lambda^* \ge \ell_n$ (and trivial if $\lambda^* < \ell_n$). Keeping D6 avoids dead notation (`W'`) with no change to any theorem assumption or proof step. |
| **F2** | `PAPER_DIFF.md:37,82` (D2 "radius" vs "squared radius"; "all lemma statements" phrasing) | Minor | **Adopted** | Updated `PAPER_DIFF.md` line 37 to say "squared radius `2ay₀`" and qualified line 82 to "all lemma statements apart from the three round-one simplifications D2, D4 and D6" (no lemma statements changed in round two). |
| **F3** | `lean/BQTF/RandLam/Denominator.lean:125,195` (two semicolon-joined tactic lines) | Minor | **Adopted** | Split the two consecutive-tactic lines in `Denominator.lean` onto separate lines to strictly follow `WORKER_BRIEF.md` formatting rules (+4 code lines, −1 code char). |
| **F4** | `lean/BQTF/RandLam/Basic.lean:13` (docstring symbol $J$ vs $2^{-m}$) | Minor | **Adopted** | Clarified the module docstring of `Basic.lean` so it states explicitly that the existential constant `J` in `Nmass_eq_randWeight` combines the Jacobian factor of `nu_eq_smul_withDensity` with `2^{-m}` (0 code lines). |
| **F5** | `lean/BQTF/RandLam/Interfaces.lean:129,137,141` (reuse `BQTF.Shells` private measurability lemmas) | Suggestion | **Adopted** | Kept the exact C6 frozen public signatures of `measurableSet_Eshell`, `measurable_score_sub`, and `measurableSet_OmegaZeta`, and replaced their bodies with `open private measurableSet_shell measurable_score_vector measurableSet_shell_score from BQTF.Shells` (−11 code lines, −773 code chars; net Lean total 1,341 → 1,334 code lines). |
