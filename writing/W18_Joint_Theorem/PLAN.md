# W18: Theorem 2 (joint theorem, T32) into the paper — plan

**Naming (Felipe via HQ):** in notes and source comments, the T32 result is "Theorem J (paper Theorem 2)". The T21 "Theorem 2" (lower-tail condition) stays out of the paper.

**Status:** gated. No paper/ edits until HQ forwards "T32 signed off" with the final file path, its commit, and the exact statement.

## Source map (from T32 R2 merged.tex; recheck it against the signed-off file)
- **Already in the paper's appendix (W17), so reuse rather than duplicate:**
  - reduction to unit scale (`pf:sec:reduction`, `pf:eq:mix`);
  - `pf:lem:bias`, `pf:lem:jc`, `pf:lem:den`, `pf:lem:local`;
  - Theorem 1 itself.

  T32 cites these as EXISTING from T-11/W16. The lead must map each one onto the paper's label.
- **New to the paper:**
  - T32 `lem:ev` (evidence uniform in λ), `lem:tp` (truncated product), `prop:proper` (properness and measurability of the joint posterior);
  - `lem:eo` (oracle radius at the comparison penalty);
  - `lem:sup` (random-penalty supremum-norm concentration);
  - `lem:gap` (separation);
  - Theorem J with its constants and onset section.
- **Removed by W17 and needed again:** `pf:lem:cond` (conditioning). T32 labels it "EXISTING, adapted" from paper 4257cdc. Restore it in the adapted form. The old `pf:lem:gap`/`pf:lem:sup` at 4257cdc are fixed-λ versions; use T32's versions, not the old ones.
- **Not claimed, and not to go into the paper:** level-specific κ_j (rem:kappaj), cor:tv(b), and the other remarks (rem:other). Do not put the council checklist or the remark on the paper's bound (rem:proper) into the paper either.

## Paper edits (lead)
- `theory.tex`:
  - add Theorem 2 after Theorem 1, in the paper's coordinates, with a common κ;
  - update the section roadmap;
  - check the σ note in `sec:theory-remarks` and extend it to Theorem 2;
  - Theorem 2's properness is the joint properness, not the per-level bound.
- `appendix_theory.tex`: a new subsection, "Proof of Theorem 2", after the proof of Theorem 1 and before `pf:sec:prior`. Reuse the existing lemmas by reference.
- Cross-references:
  - **abstract:** currently single-level only;
  - **introduction l.23:** "Third, … single quantile level";
  - **discussion l.6 and l.8:** l.8 ends "A natural next step is a contraction result for the joint posterior…", which must be removed or rewritten;
  - **methodology:** `subsec:joint` should point to Theorem 2;
  - **appendix_assumptions.**
- Do not touch the numerical sections. New mismatches go to `writing/W17_Paper_Update/MISMATCH_LIST.md` (or W18's own list).

## Felipe's framing (via HQ): binding on the lead and the consistency pass
Theorem 2 is the joint-quantile version of Theorem 1 as the paper now states it.
1. It has the same prior/hyperprior, (Λ0)/(Λ1), support condition, coordinates, σ₀ handling and truncated-Gamma example. Extra joint assumptions are stated as additions.
2. Where the two theorems overlap, the notation and constant names are the same.
3. The paper has one sentence saying that at a single level (J=1) Theorem 2 reduces to Theorem 1. Check that this is true first.
4. The text compares Theorem 2's rate and tail with Theorem 1's and explains any difference.
5. Every difference between T32's setup and Theorem 1's is reported, not smoothed over. The lead logs them in "T32 vs Theorem 1 setup differences", and I pass them on to HQ.

## Scope (Felipe via HQ): "just the joint non-crossing version", "same prior"
- Theorem 2 = Π_C (the non-crossing posterior) only. No unconstrained product statement, and none of T32's remarks or extras.
- Prior: Theorem 1's prior at every level, independent across levels, with a common κ and the same window constants. This is a special case of T32.
- ~~σ₀ⱼ only if per-level~~ SUPERSEDED (HQ): per-level fixed σ₀ⱼ, matching the joint sampler's σⱼ. One sentence says that equal σ₀ⱼ give Theorem 1's setup exactly.
- The statement is the raw-coordinates corollary of Theorem J (T32 close-out). Each raw λ_j gets thm:contraction's prior conditions (κ, κ′, B₁, n₁), independent across levels, and the paper says the λ_j are independent. The exact corollary text arrives at sign-off, and I diff the draft against it.
- Joint-specific constants, stated next to Theorem 1's: the loss is the max over levels; M and C sum or maximize over levels and depend on J; n₀ also depends on the minimum level spacing.
- One sentence states that a single penalty shared across levels is not covered (T32 rem (iv)).

## Passes
1. Lead: fresh Fable 5.2 on CP, high. It may use Opus helpers on CP and must read all of their output in full.
2. Correctness pass: a fresh Fable CP that drafted nothing, comparing against the signed-off T32, proof by proof. GAP → HQ.
3. Whole-paper consistency pass: another fresh Fable CP covering notation, constants, numbering, cross-refs, the claims of Theorems 1 and 2, and any duplicated or conflicting appendix lemmas.
4. Build cleanly, commit locally, and send HQ the hashes.

## Questions to put to TD via HQ at sign-off, if the final file doesn't settle them
- Which paper label each EXISTING input maps to, now that the W17 numbering applies (T32 cites paper at 4257cdc).
- Whether the restored conditioning lemma's adaptation is fully written out in T32 or relies on the 4257cdc text.
