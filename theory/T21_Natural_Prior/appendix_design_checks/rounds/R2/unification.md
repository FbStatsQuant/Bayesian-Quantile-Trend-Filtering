# T21-APPX-1 R2: unification record (merge by the Fable proposer; T23)

**PRE-REVIEW.** Inputs: R1 `merged.tex` (518 lines, 20 pp), `rounds/R1/rulings.md` (X1–X20), both fix copies and ledgers, `divergence_sol.md` (COMPATIBLE: 13 LOW, 7 COMPATIBLE), `MERGE_TASK.md`, `MERGE_NOTES.md` 1–4. Output: R2 `merged.tex` (558 lines after the pre-council pass of §7), `merged.pdf` (23 pp). No interpreter. Nothing is marked as checked. No verdict changed; no label upgraded beyond what a fix rules. "m:N" = R1 `merged.tex`; "r:N" = R2 `merged.tex`; "u:N" = R1 `unification.md`.

## 1. Source chosen for each fix

Base: the Fable fix, which writes the four new proofs in full. **Identical in both:** X5, X7, X8, X10, X11, X20. **Fable's text kept:** X6 (the ruled wording), X13, X14 (inherited "sharp radius"; only the ruled sentence changes), X16, X18. **Combined:**

| Fix | From Fable | From Astra |
|---|---|---|
| X1 | proofs of (a), (c), (d); example in the label | W8 sentence; C11 scope |
| X2 | proof and labels of D5(e) | caption attribution; "approximately" on the decimal lists |
| X3 | inline definitions | "≈" on the median values |
| X4 | the four differentiations written out | OPEN list names k = 2 and k = 3 |
| X9 | inline series | the one-clause cosh derivation |
| X12 | proof text | "≈" signs; symbolic stationary point; attribution to F2 and A5 |
| X15 | the "≤" forms | sheet phrase "c_B(τ) ≤ 9.49 at τ = 0.05 and ≤ 45.20" |
| X17 | both | citation corrected to Definition 1 (`def:Lambda`), notes item 1 |
| X19 | W1, W6, cutoffs | "rounded; exactly u < {11 − κ/(−log 0.9)}/10" |

## 2. Sol's conflicts

1. **X1 and W8.** D12(c)'s new sentence keeps its fix-introduced tag; the Gaussian example keeps the ruling's decimals. C11 says "(a) to (d)" and "at or below". **§8's lead-in is reverted to the R1 text** (notes item 2). W8 takes Astra's neutral sentence; "no longer needs to wait" is removed. §5.2 reads "coverage is the condition b(κ) > h_τ/σ₀".
2. **X2.** D5(e) and its decimals stay marked fix-introduced, with the judge named as their source; the lists say "approximately". D6's timing and dagger-scope sentences are updated (§3).
3. **X3, X9, X12, X15.** Rounded decimals carry "≈". The decimal stationary point t = 0.86974 (Fable only) is dropped; the point is located by L < γ₀/(1 + γ₀) < 1. C2, C7, C19 are updated (§3).
4. **X4.** The OPEN list names both orders (Astra).
5. **Display.** SF values: ruled wording. "Sharp radius" kept. Sheet Beta phrase: Astra. Cutoffs marked "rounded".
6. **X17.** `PHASE_A_FINAL`, Definition 1 (`def:Lambda`), at r:86.

## 3. Stale restatements updated (consistency only; notes item 3)

| Line | Was | Now | Fix |
|---|---|---|---|
| m:498 → r:536 (C2) | tangent certificate γ₀ = 0.313 | convex-minimum certificate γ₀ = 0.31342 | X12 |
| m:503 → r:541 (C7) | limit range 9.49 to 45.20 | 9.488 to 45.197 | X15 |
| m:507 → r:545 (C11) | (a) to (c); exclusion below h_τ | (a) to (d); exclusion at or below h_τ | X1 |
| m:515 → r:553 (C19) | m₃ = 230.6; K_G = 0.3608 | m̃₃ ≤ 230.6; K_G ≈ 0.36084 | X3, X9 |
| m:240 → r:252 (Remark D6) | "once the council has recomputed them"; daggers "mark every Gaussian or Beta cell" | "as confirmed by the council's recomputation"; "…and every mixed-normal f̄ cell" | W2, X2 |
| m:144 → r:144 (§3 opening) | Lemmas D2–D5 (Fable): "tight bounds for the mixture" | "(Fable; part (e) of Lemma D5 is Astra's) … tight bounds and the exact upper constant" | X2 |
| m:411 → r:436 (label, Cor. D13) | "no pair below h_τ (D12(c))" | "no pair at or below h_τ (D12(c), (d))" | X1 |

**Left unchanged, with the reason:** m:73 (describes the table "as printed", still true); C3 at m:499 (the D5(d) products remain a valid item); Table 6's header H (X18 names two places only); "every n" at m:63 (rulings §6: not ruled); the PRE-REVIEW header and "no row has been checked" (the merge upgrades no status); the title line (the sentence at r:52 identifies the round; editorial, notes item 2).

## 4. Changed-line ranges relative to R1 `merged.tex` (scope of the fixes-only council)

| m: → r: | Fix | m: → r: | Fix |
|---|---|---|---|
| 49 → 49; 52 → 52 | title (H2); status and header sentence (H1, editorial) | 382 → 398; 384 → 400–401 | X1 |
| 61 → 61; 63 → 63 | X2; X15 | 386 → 403 | X15 |
| 65–66 → 65–66 | X18; X1 | new 407–414; 391 → 416 | X1 |
| 72 → 72; 73 → 73; 74 → 74 | X6; tag (A2); X14 | 398 → 423 | X5 |
| 86 → 86 | X17 | 400–401 → 425–426 | X1, X16, X17 |
| 115 → 115 | X1 | 411 → 436 | stale |
| 120–124 → 120–124 | X5, X6, X20 | 444–446 → 469–471 | X3, X4, X7 |
| 128 → 128 | X5, X6 | new 477–489 | X4 |
| 138 → 138; 140 → 140 | X18; X13 | 457 → 495 | X1, X10, X18 |
| 144 → 144 | stale | 465–467 → 503–505 | W1 (X19), W2 (X2), W3 (X2, X11, X12) |
| 171 → 171; 185 → 185–189 | X12 | 469–470 → 507–508 | W5 (X15), W6 (X19) |
| 191 → 195; new 203 | X13; X20 | 472 → 510 | W8 (X1) |
| new 212–216, 221–222 | X2 | 481 → 519; 484 → 522 | X2, X19; X15 |
| 212 → 224; 215 → 227 | X2 | 489 → 527; 495 → 533 | X1, X2, X4, X9; status (H1, A3) |
| 221–231 → 233–243 | X2, X12 | 497–498 → 535–536 | X13; stale C2 |
| 235 → 247 | X2, X12, X13 | 502–503 → 540–541 | X8; X7, stale C7 |
| 240 → 252; 242 → 254 | X11, stale; X2, X12 | 505 → 543; 507 → 545 | X9; X5, stale C11 |
| 269 → 281 | X8 | 509 → 547; 511 → 549 | X19; X3 |
| 297 → 309–313; 300 → 316 | X3, X15; X15 | 515 → 553; new 554–555 | X6, stale C19; rows C20, C21 (A3) |
| 375 → 391 | X9 | | |

Every other line is identical to R1; m:454 (§8 lead-in) is unchanged. The table includes the pre-council pass of §7; that pass moved no range (it added r:554–555, and the file now has 558 lines).

## 5. Fix-introduced items (for the R2 council)

1. **X1, D12(a) second sentence and (c) last sentence** (r:398, r:400; proof r:408).
2. **X1, D12(d)** [A, claim A2] (r:401; proof r:410–414); example values 0.3672, 0.14649 (r:416).
3. **X2, Lemma D5(e)** [A, claim A1] (r:212–216; proof r:222); Table 3 rows r:233–243, 23 daggers; the nine exact f̄\* and nine lower bounds at r:247 (the judge's hand values).
4. **X4, the bound m̃₄** [A, claim A7] (r:477–489).
5. **X12, the γ₀ = 0.31342 certificate** (r:185–189; operands 0.2726344 and 0.2725938, margin 4.1×10⁻⁵); the four Beta cells and eight bounds (r:247, r:140).
6. **The seven stale restatements of §3.**

## 6. R1 unification record: lines superseded (notes item 4)

I may write only the R2 files, so the ruled edits to the R1 record are applied here.

- **u:3:** R1 PDF has 20 pp; R2 PDF has 23 pp. **u:11, u:38:** σ_or(1000) = 0.133031; K_G ≈ 0.36084 ≤ 0.3609.
- **u:13:** factor 34 to 1.6×10⁴ (Beta addend), about 150 (mixed normal, median); signal bounds within 3%.
- **u:51:** 7232.3. **u:52:** 804.4; limit range 9.488 to 45.197. **u:54:** 0.34452, 0.36084, 0.36964 (at most 0.3446, 0.3609, 0.3697).
- **u:56:** (a) to (d); 2.93×10⁵; 0.8865; at or below h_τ. **u:58:** u < 0.827, u < 0.442 (rounded). **u:60:** m̃₁, m̃₂, m̃₃; D̃, C̃, G̃, Ẽ.
- **u:68, open after R2:** a sharp certified mixed-normal addend to V\* at k = 2; a sharp one at k = 3; the admissible side of the printed mixed-normal f̲ at τ = 0.25/0.75, 0.50, 0.90, 0.93, 0.96, 0.99. EXISTING: T-11 O2. **No longer open:** the boundary level (fails; X1); the printed mixed-normal f̄ (X2); the exact moments (defined, not tabulated; X9); an explicit k = 3 bound (X4).

## 7. Pre-council corrections (sweep.md at 999d448; MERGE_NOTES item 5)

Only the sweep's findings were applied, as the head decided them. No claim was added and no verdict changed. The only status wording changed is the one H1 orders. Line numbers are those of R2 `merged.tex` after the pass (558 lines; 23 pp).

| ID | Line | Fix |
|---|---|---|
| **M1** | r:140 | "by the round-1 council and judge" deleted; the sentence is the ruled X13 wording again. The four Beta bounds carry "(fix-introduced, X12)". |
| **H1** | r:52, r:533 | r:52: "PRE-REVIEW: nothing here is council-checked, and no step is marked as checked" → "PRE-REVIEW for round 2: the items C1 to C19 of Section 11 were recomputed in round 1 (`rounds/R1/rulings.md`, Section 3); the fix-introduced items (X1, X2, X4, X12, and the stale-restatement updates listed in `rounds/R2/unification.md`) await the round-2 council." r:533: "No row has been checked by anyone but its author" → "C1 to C19 were recomputed in round 1, each by at least two reviewers other than its author (R1 rulings, Section 3). The fix-introduced items … await the round-2 council." No other status label changed. |
| **H2** | r:49 | Title: "Round 1, merged" → "Round 2, merged". |
| **A1** | r:66, r:115, r:436, r:545 | Each restatement of D12(d) (boundary excluded, "at or below", "not attained") now names part (d) with "[A], fix-introduced, X1". |
| **A2** | r:61, r:73, r:254, r:504, r:505, r:519, r:527 | Each restatement of D5(e) carries "[A], fix-introduced, X2"; r:73 now credits the mixed-normal replacements of Table 3 to Lemma D5(e) [A]. |
| **A3** | r:533, r:554–555 | Two recompute rows added: C20 (Lemma D5(e): the comparison, the extremal chords, the nine f̄\* and nine lower bounds, the Table 3 columns, 23 daggers) and C21 (the bound m̃₄). r:533 mentions them. |
| **A4** | r:61 | The sheet's mixed-normal lower constant is now the D5(e) bound, f̲ = 10{Φ(\|z_τ\| + √1.84/10) − Φ(\|z_τ\|)}, as in Table 3; the D5(d) upper bound stays as "looser bound [F]". |
| **A5** | r:416 | "h_τ = 0.1330" → "h_τ ≈ 0.1330 (rounded up)". |
| **A6** | r:187 | The certificate operands are printed to seven places, 0.2726344 − 0.2725938 ≈ 4.1×10⁻⁵, so the display is consistent with the ruled margin. The two seven-place operands are hand values of this pass (single derivation); they round to the ruled 0.272634 and 0.272594. The R2 council recomputes them with X12. |

**One layout consequence, flagged.** The longer status sentence at r:52 pushed the summary sheet onto a second page. To restore one page, the editorial header sentence in the same line was shortened: "Round 2, merged: … (Fable, Astra); the four fixes that add a proof or formula (X1, X2, X4, X12) are marked 'fix-introduced'; `rounds/R2/unification.md` lists every changed line" → "This is the round-1 text with the judge's fixes X1 to X20 applied (`rounds/R1/rulings.md`), merged from the two blind fix copies; the four fixes that add a proof or formula are marked 'fix-introduced'; the unification record lists every changed line." Nothing it said is lost: the title now carries the round (H2), and the status sentence before it names X1, X2, X4, X12 and this file.

**Changed-range table (§4).** Updated in place: m:49 → r:49 (title), m:73 → r:73 (A2), m:495 → r:533 (H1, A3), and new r:554–555 (A3). No existing range moved. Lines changed in this pass against the committed R2 merge (7a6388c): r:49, 52, 61, 66, 73, 115, 140, 187, 254, 416, 436, 504, 505, 519, 527, 533, 545, and new 554–555.

**Fix-introduced list (§5).** Item 5 now gives the seven-place operands. Items 2, 3 and 4 have in-document recompute rows C11, C20 and C21.
