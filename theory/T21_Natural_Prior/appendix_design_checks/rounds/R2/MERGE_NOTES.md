# APPX-1 R2: notes for the merge step (Theory head)

1. **The X17 citation.** The judge's X17 says D₀ is defined in "Definition 2" of Phase A. In `PHASE_A_FINAL.tex`, D₀ is defined in `def:Lambda` (l.162–173). Definitions share the lemma counter, so def:Lambda compiles as **Definition 1**, followed by Lemma 2. The judge's number is a slip, and the head has verified this.
   - **Instruction:** cite it as `PHASE_A_FINAL, Definition 1 (def:Lambda)`.
   - **Status:** this corrects the citation the ruling intended. It is not a change outside X1–X20.
2. **Edits without a ruled line (from proposer F's ledger).**
   - **Header sentence:** allowed as editorial, or drop it.
   - **§8: "should wait for the council" → "no longer needs to wait":** **revert it.** The R2 council has not ruled yet, so the claim is premature and no fix orders it.
3. **Stale restatements.** Some lines restate a value that a fix changed but are named by no fix (proposer F's ledger §4, for example C2, C7 and C19). The merge **updates each of these to match the fixed value**, for consistency only, and lists every one in `unification.md`. The R2 council checks them as fix-introduced. No other change is allowed.
4. **unification.md.** The merge applies the ruled edits to the unification record (proposer F's ledger §5).
5. **Head's decisions on the R2 sweep** (`rounds/R2/sweep.md`).
   - **M1:** delete the unruled phrase at r:140, and tag the four Beta bounds "(fix-introduced, X12)".
   - **H1: council status.** The ruled text (r:252, r:504) correctly says that R1 recomputed the C-list. R1 rulings record every C1–C19 item as recomputed by at least two non-authors.
     - Make r:52 and r:533 consistent with this: C1–C19 were recomputed in R1 (R1 rulings, C-status). The fix-introduced items (X1, X2, X4, X12, and the stale-restatement updates) await the R2 council.
     - The r:252 status edit is accepted on the same basis.
     - No other status label changes. The full status pass is a close-out item at sign-off.
   - **H2:** change the title to "Round 2, merged" (editorial).
   - **Advisory A1–A6:** apply all six. They are consistency only and add no claims:
     - A1: D12(d) restatements get the [A] tag;
     - A2: D5(e) restatements get the fix-introduced tag;
     - A3: add recompute rows for D5(e) and m̃₄;
     - A4: the sheet's mixed-normal lower bound becomes D5(e), matching Table 3;
     - A5: "≈ 0.1330 (rounded up)", or round down;
     - A6: make the 4.0 vs 4.1 ×10⁻⁵ consistent.
