# T-11 R2 unification record

**PRE-REVIEW.** Written by the standing Fable adviser (Adviser 1) under `ADVISER_BRIEF.md` §9.3, after Sol's verdict COMPATIBLE (14 LOW, 6 COMPATIBLE, 0 EXTREME; `divergence_sol.md`, c64a6ac), with the Theory head's rulings on Sol's six conflicts.

- **Output:** `theory/T11_Random_Lambda/WRITEUP.tex` and `WRITEUP.pdf` (138 pp; pdflatex ×3; 0 errors, 0 LaTeX warnings, no undefined references; the file ends at `\end{document}`).
- **Inputs read:** both R2 proposals and summaries, `divergence_sol.md`, `rulings.md`, `PROPOSAL_TASK.md`, `ENG_THEORY_PLAN.md` §E through its 12-03 ~17:00Z entry.
- **Not done:** no interpreter of any kind was invoked; no commit; no edit outside `WRITEUP.tex`, its build products and this file.
- F = `proposal_fable.tex` (51f5661), A = `proposal_astra.tex` (288c86a). Sol does not rule on correctness, and neither does this record.

## 1. How the two were combined

**Base text: F.** It has the longer account and every step of the new proof written out. The two proposals make the same formal changes: the same new `lem:grow`(c) with the same hypotheses and label, the same two label qualifications (`cor:A2`, `cor:A2P4`), and no change of the kind of any label. What comes from A is added and marked in the text ("as in the Astra proposal").

**No label changes in the unification.** No new statement. The only new content is the completed DET-oracle result, quoted from the plan's log.

## 2. One row per Sol item

| Sol item | Rating | Taken from F | Taken from A | Dropped, and why |
|---|---|---|---|---|
| Fix 1 · headline onset in κ | COMPATIBLE | The paragraph in `sec:vss` with its two tables; the sentences in the Summary, the label of `prop:P12`, (D2), the P4 onset item; the oracle-c estimates | The second s₋ example for V-a (1.6×10⁻⁷) | F's unqualified "the binding step is the localization" (see conflict 2) |
| Fix 2 · benchmarks and empirical loss | COMPATIBLE | Column rename; the definition of d2; the paragraphs above and below the table | "Floored general-noise" scope for "no lower bound" | F's "for any prior with σ sampled" (conflict 3) |
| Fix 3 · VS in W^{3,2} | COMPATIBLE | −6/7 for VS and S; row (a) on VS; the hand computation of B_S(VS) | — | Nothing; A left B_S uncomputed, as permitted |
| Fix 4 · `cor:A2P4` rate coordinates | COMPATIBLE | The label with the raw threshold; the `sec:sigma` conversion; the claim-table row | **The convention of the proof:** unit coordinates throughout, one conversion at the end | F's proof sentence that named b_n in two coordinate systems, and F's mid-proof conversion (conflict 1) |
| Fix 5 · `cor:A2` row (b) cutoff | LOW | F's text | — | — |
| Fix 6 · headline priors | LOW | F's text | — | — |
| Fix 7 · (M) and tail sharpness | LOW | The three sentences in four places; the example in `sec:necessity` | The explicit exceedance probability 1 − (1 − 1/(nd))^n at H = 1 | — |
| Fix 8 · one-sided calibration | LOW | All eleven places | — | Both wordings replaced by HQ's binding wording (§5) |
| Fix 9 · unfloored candidates at fixed scale | LOW | The four-case split; the 0.31 threshold | — | — |
| Fix 10 · Gg in the candidate material | LOW | Claim table, `tab:g1`, `sec:gaps`, confirm-row 5 | The `prop:knot` comparison and "upper and lower bounds match" in confirm-row 5 | F's summaries without the expectation (conflict 3) |
| Fix 11 · saturation, polynomial truths | LOW | The unnumbered remark after `thm:V1`; Q2 wording | The case p < ½ by inclusion of tail events; "not claimed for every prior meeting only the listed L2 windows" | — |
| H2 · window endpoints | LOW | — | The three cases spelled out (interior → 1; endpoint → ½; excluded → e^{−Θ(n)}) | F's "otherwise", which could be misread as applying to an interior window |
| H3 · final suite | LOW | F's text | — | — |
| Ne3 | LOW | F's text | — | — |
| New `lem:grow`(c) | LOW | Statement and proof | — | A's shorter proof (same argument; §4) |
| Status · Gaussian pilot | LOW | F's rows and paragraph | — | — |
| Status · DET | COMPATIBLE | Design cell (c = 1 and the oracle constant) | — | A's stale design cell (c ∈ {1, 10⁻²}); both proposals' "running", replaced by the completed result (conflict 4) |
| Status · F.3 | LOW | F's rows, including the G/BP loss comparison | — | — |
| Status · V-e | COMPATIBLE | The four values per signal, ratios, the cap figures | — | Nothing; the mean-versus-summary distinction Sol asks for is now stated |
| Other record changes | LOW | Appendix D (R2 implementation record), inline markers | — | — |

## 3. Sol's six conflicts, with the head's rulings

1. **P4 rate coordinates.** One convention. The statement of `cor:A2P4`, the restriction 1 ≤ b_n ≤ log n of case (ii), and the whole proof are in unit coordinates (A's convention). The proof converts once, at its end: b_raw ≥ 2σ₀^{−1/r}·b_*(k, σ₀f̲_raw), and the restriction reads 1 ≤ σ₀^{1/r}·b_raw ≤ log n. The P4 onset item of `sec:notimpl` follows the same convention: onset n₀ ≳ exp{180/(σ₀f̲)} for the unit-coordinate rate, then the raw requirement 180·σ₀^{−1/r}/(σ₀f̲). The label keeps the raw threshold (Fix 4) and says where the conversion is made.
2. **Two onsets.** The proof onset n₀(κ) and row (a)'s window onset are stated as two different conditions, in separate sentences, in both row (a) items of `sec:vss`.
   - B_S(VS) ≈ 1.95×10⁴ is kept, labelled hand arithmetic done independently by the judge and the adviser.
   - The oracle-c onset estimates (≈ 2×10⁹ VS, 2×10⁷ S) are kept, labelled the adviser's own unreviewed hand estimates.
   - The ranking is stated with C_sb visible: as written, `lem:den`'s second threshold 1.05×10¹⁰·C_sb^{5/4} is the largest whenever C_sb^{5/4} ≥ 0.24; with the refined estimate 10⁷·C_sb^{1.1}, localization (2.5×10⁹) is larger if C_sb ≲ 150. Either way the onset is far above the grid.
3. **Scope of the lower bound.** "No (matching) lower bound" in `tab:pairing` is limited to the floored general-noise rows (1, 2, 5), and the paragraph above the table lists where lower bounds are proved (`prop:B`, `prop:fg`, `prop:knot`, `lem:grow`(c)). Every summary of `lem:grow`(c) now carries the expectation: E Π(Δ² ≤ c₀n^{−1+1/(2r)} | y) = O(n^{−1/(2r)}) (claim table, `tab:g1` row Gg, confirm-row 5, Appendix D).
4. **DET cell.** Updated to the completed result, quoted from §E (12-03 ~17:00Z, job 3039457), directional: c = 1 over-smooths; the oracle arm's loss lies in the learned arms' range; P2 ties it on VS and is better on S at n = 1000 in all three paired reps; G is worse on S; coverage figures quoted. The slope status stays pending. `tab:pairing` row 3 and a new item below the table.
5. **Letters.** New (c); old (c), (d) are now (d), (e), as both proposals have it. **R1-era references use the old letters:** in `rounds/R1/unification.md` (lines 35, 43, 82) "`lem:grow`(c)" is the present (d) and "`lem:grow`(d)" is the present (e). Appendix D of the WRITEUP says the same.
6. **"Exactly, with no logarithm".** Replaced in `sec:padilla` and in `sec:freq`(c) by "with no logarithmic factor, as an upper bound", with the note that no lower bound is proved; consistent with the revised Q2.

## 4. New statements and their fate

| Statement | Origin | Fate |
|---|---|---|
| `lem:grow`(c): lower bound for Gg under exact ALD | F and A (the judge's sketch, Fix 10) | **Kept, PROVED (pre-review), new after R2.** F's proof kept |
| Unnumbered remark on polynomial truths after `thm:V1` | F (A has it inside Q2) | Kept as a remark, no label; A's p < ½ step added |
| DET-oracle result | plan §E, 17:00Z | Quoted, directional; no claim |

**Which proof of `lem:grow`(c), and why.** The two are the same argument: L2 on the working row by (a), then `lem:evid` for the denominator off an event of probability O(1/d); E R_y = 1 so the expected numerator is ∫G(dλ)ν_λ(ball); split at 2ρ_n; Chernoff tail (b) above; `lem:contrast` at the truth below; total C/d + O(n^r·e^{−3d}). F's is kept because it gives the block length of `lem:contrast` and an explicit sufficient c₀. A's takes a strict exponential margin and then large n, which is equivalent.

## 5. Kept in force, checked

- Every R2 fix (Appendix D lists each with its location).
- **HQ ruling 3 with HQ's binding wording** in all eleven places: "a fixed σ₀ above about 0.32 (Gaussian) or 0.46 (mixed-normal) at the median". Conclusion unchanged: only the −5/6 headline, with `cor:A1L`, describes the algorithm as run.
- No n^{2.5} correction; stored values under re-examination; `prop:cap` scope note.
- One quantile level. "Partly true" for Meng. "A deterministic λ is not proved to …". `prop:B`'s contrast is proof only.
- Padilla Lemmas 19 and 24 appear only as lemmas that fail as stated.
- Everything PRE-REVIEW. No label changes kind.

## 6. Points for the head

1. **Coverage figure.** Your message gives the learned arms' VS coverage as 0.87–0.92. The plan's 17:00Z entry reads "0.87–0.91". You asked me to quote §E, so the WRITEUP says 0.87 to 0.91. If 0.92 is right, the plan entry and one sentence below `tab:pairing` both need it.
2. **Rule (ii) restriction in raw terms.** Converting 1 ≤ b_n ≤ log n gives 1 ≤ σ₀^{1/r}·b_raw ≤ log n. Engineering's recovered `p4` arm sets the raw rate to log n; at σ₀ < 1 that is inside the unit-coordinate range, so nothing breaks, but the plan's "P4-log: β_K = log n" should say which coordinate it means if P4 is ever ungated at a fixed scale. (With σ learned, `cor:A2L` is in original coordinates and is unaffected.)
3. **The C_sb ranking** cannot be settled without the paper's value of C_sb. It does not affect any conclusion.
4. **Theorem numbers** are unchanged from 671e0c6 (`thm:A` = M1, `cor:A2` = M4, `prop:L2nn` = M13, `thm:AL` = M18, `cor:A2P4` = M19). Appendices: D = R2 implementation record, E = R2 unification record.
5. **`THEOREM_SHEET_v2`** needs `lem:grow`(c) and the two label qualifications. Not edited here.
6. **Not read line by line:** A's text outside the lines Sol cites (its `cor:A2P4` proof and label, onset paragraph, H2 row, polynomial remark, Fix 7 example).
