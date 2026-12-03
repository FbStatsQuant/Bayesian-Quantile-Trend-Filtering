# T21-APPX-1 R2: pre-council statement sweep (PLAN_FINAL D8)

**PRE-REVIEW.** Support role (OWNER_RULES P4): statements and citations only; nothing proved or recomputed. No interpreter run. Read-only except this file; nothing committed.
**Inputs:** `rounds/R2/merged.tex` (556 lines) against `rounds/R1/merged.tex` (518 lines), `rounds/R2/unification.md`, `rounds/R1/rulings.md` (X1–X20, §4 W-notes, §5), `rounds/R2/MERGE_NOTES.md` 1–4, `hq/T21_menu/FELIPE_IDEAS_2026-12-03.md:70–75`; `fix_fable.tex`, `fix_astra.tex`, `divergence_sol.md` for provenance only. "m:N" = R1 line, "r:N" = R2 line.

**Result:** 1 must-fix, 2 items for the head to decide, 6 advisory. Everything else checked out against the rulings, character by character where they give exact wording.

---

## 0. Scope check (diff against R1)

`git diff --no-index -U0 R1/merged.tex R2/merged.tex` gives **53 hunks**. Every one matches a row of unification §4, and no hunk falls outside those rows. m:454 (the §8 lead-in) is not in the diff; r:492 reads "…uses a single-proposer result and should wait for the council." The word-level diff of each hunk shows only the ruled or listed change. The one exception is r:140 (M1).

| Check | Result |
|---|---|
| Every changed line is listed in unification §4 | Yes (53/53) |
| No line changed outside the listed ranges | Yes |
| §8 lead-in reverted (notes 2) | Yes; r:492 is identical to m:454 |
| Header sentence r:52 (notes 2, editorial) | Present; it says the four fixes are marked "fix-introduced" and claims no checked status |

---

## 1. Summary vs statement (changed content)

| # | Item | Body | Summaries / restatements checked | Verdict |
|---|---|---|---|---|
| S1 | D12(a), second sentence | r:398: if Hσ₀ > limsup μₙ, δ = (Hσ₀ − limsup μₙ)/2, N₀ …, tₙ = 1 (n < N₀), v/(δ²n) (n ≥ N₀) | r:416 label (i) "exactly H > h_τ/σ₀"; r:408 proof | Match. Ruled text verbatim. |
| S2 | D12(c), last sentence | r:400: (M) for every H > limsup μₙ, C_H = max{v/δ², N₀^{1/(2r)}}; "for every k ≥ 1"; δ, N₀ of (a) at σ₀ = 1 | r:436 (Cor. D13 label), r:545 (C11) | Match. "at σ₀ = 1" is a clarification and agrees with the proof at r:408. |
| S3 | D12(d) | r:401: P(ΣXᵢ > h_τ n) → ½; (T)(h_τ/σ₀, t) fails for every null t; (M) fails at H = h_τ | r:66 "no level at or below h_τ/σ₀"; r:115 "infimum … (not attained)"; r:425 "if and only if b(κ) > h_τ/σ₀"; r:436 "no pair at or below h_τ"; r:495 optional sentence "at or below"; r:510 (W8); r:545 (C11) | Match on content. Provenance tags differ (A1). |
| S4 | D12 label / example | r:416: μₙ = φ(z_τ){1/3 + 1/(8n) + 1/(24n²)}, μ̄ = μ₄ = 0.3672 φ, h_τ = 0.3333 φ (0.14649 vs 0.13298) | rulings N2 row | Match. "(the boundary point is OPEN)" is removed here and from the OPEN list r:527. |
| S5 | D5(e) | r:212–216: the two-sided Φ comparison; f̄* = {Φ(a) − Φ(a − √2L)}/L for a ≥ √2L, at u = 1, \|z\| = L; 1/√π at the median; f̲* ≥ {Φ(a + √1.84 L) − Φ(a)}/L | r:61 summary sheet; r:224 label; r:227 caption; r:254 Remark D6; r:504 W2; r:505 W3; r:519; r:527 | Match. r:61 omits "a ≥ √2L" but gives the median value separately, and every non-median level satisfies it. No hypothesis is lost. See A2 and A4. |
| S6 | Table 3, mixed-normal columns | r:233–243 | X2 lists (f̄ and f̲, in row order) | All 22 cells match X2 exactly. Exact f̄* and f̲ bounds at r:247 match X2's nine values each, and each certified cell is that value rounded outward. |
| S7 | Daggers | Caption r:227: "23 daggers in all" | Remark D6 r:252; W3 r:505 | Count: Gaussian 13 (f̲ 9, f̄ 4), Beta 6 (f̲ 2, f̄ 4), mixed f̄ 4, total **23**. W3 lists exactly the 19 Gaussian/Beta cells plus the 4 mixed-normal f̄ cells, at the same τ. Match. |
| S8 | Admissibility of mixed f̲ | Remark D6 r:254 | OPEN list r:527; W3 r:505 | The same split everywhere: admissible at 0.05/0.95, 0.97, 0.98 (0.125, 0.081, 0.057); OPEN at 0.25/0.75, 0.50, 0.90, 0.93, 0.96, 0.99. Each printed entry falls on the side the bounds at r:247 imply (read off, not recomputed). Match. |
| S9 | X4 bound at k = 3 | r:477–488: the four-line identity; \|F_uxxx\| ≤ 2Ẽ, \|F_xxxx\| ≤ (T³+3T)P/ς⁴; m̃₄ formula; no value; sharp value OPEN | r:470 Table 7; r:527 OPEN list | Formula and identity match X4 term by term. r:470 and r:527 say "sharp value OPEN"; "explicit … OPEN" is gone. Match. |
| S10 | X12 γ₀ certificate | r:185–189: convex minimum at Le^t = γ₀/(1+γ₀); log(1+γ₀) − γ₀ log{γ₀/(L(1+γ₀))} ≈ 0.272634 − 0.272594 ≈ 4.1×10⁻⁵ > 0 | r:171; r:536 (C2) | Match with X12; "≈" in place of "=" is recorded in unification §1. See A6. |
| S11 | Four Beta cells | Table r:236, 238, 240, 241: .881, .514, .254, .200 (printed equal) | r:247 bounds; r:140; r:254 "certified entry is the printed one"; r:505 "admissible and stay" | Match: 0.881017, 0.514063, 0.254146, 0.200041; the other four bounds (0.395821, 0.304475, 0.141313, 0.076387) also match X12. |
| S12 | Summary paragraph (X10, X18, X1) | r:495 | Ruled X10 text | The four ruled sentences are verbatim. H_M appears at both places (X18). The optional sentence reads "at or below" (X1). Nothing else changed (word diff). |
| S13 | W-notes | r:503–510 | Rulings §4 | W1 adds "bounded and" (ruled). W2: both ruled changes. W3: all five ruled changes, and both deleted passages are gone. W5: 9.488 / 45.197 (ruled). W6: ruled sentence, and "as it does at the lower end" is dropped to match the ruled text. W8: neutral sentence; the ruling's "no longer needs to wait" is not applied, as MERGE_NOTES 2 orders. |
| S14 | C-list restatements | r:535 (C1) 0.89341; r:536 (C2) 0.31342; r:540 (C6) 7232.3; r:541 (C7) 804.4, 9.488–45.197; r:543 (C9) 0.34452/0.36084/0.36964 ≤ 0.3446/0.3609/0.3697; r:545 (C11) (a)–(d), at or below, 2.93×10⁵, 0.8865; r:547 (C13) 0.827/0.442; r:549 (C15) m̃, D̃…Ẽ; r:553 (C19) 0.133031, m̃₃ ≤ 230.6, K_G ≈ 0.36084 | Body values | All match the body and the rulings. See A1 (C11 tag) and A3 (no rows for D5(e) and m̃₄). |
| S15 | OPEN list | r:527 | Rulings §5 "Stays OPEN" 1–4, "No longer OPEN" | Match: sharp k = 2 addend; sharp k = 3 value; mixed f̲ at the six levels; EXISTING T-11 O2. The boundary level, the mixed f̄, "quadrature" and "explicit k = 3" are all removed. |

---

## 2. Ruling compliance

Every hunk maps to an X-item, a notes item, or the editorial header (unification §4 verified). Exact wording and values were checked against the rulings.

| Fix | Locations (r:) | Result |
|---|---|---|
| X1 | 66, 115, 398, 400, 401, 408–414, 416, 425, 436, 495, 510, 527, 545 | Compliant. The W8 clause is superseded by notes 2. |
| X2 | 61, 144, 212–216, 222, 224, 227, 233–243, 247, 252, 254, 504, 505, 519, 527 | Compliant; all values match. |
| X3 | 309–313, 469, 471, 549 | Compliant; the median values carry "≈" (recorded). |
| X4 | 470, 477–488, 527 | Compliant. |
| X5 | 120–123, 128, 423, 545 | Compliant (0.1329; 0.8865; 0.9996; 0.99990; ruled sentences verbatim). |
| X6 | 72, 122, 128, 553 | Compliant, verbatim. |
| X7, X8 | 470, 541; 281, 540 | Compliant. |
| X9 | 391, 527, 543 | Compliant, verbatim. |
| X10 | 495 | Verbatim. |
| X11 | 252, 505 | Verbatim. See H1. |
| X12 | 171, 185–189, 236–241, 247, 254, 536 | Compliant ("≈" recorded). |
| X13 | 140, 195, 247, 535 | 195, 247, 535 compliant. **r:140 adds "by the round-1 council and judge"** → M1. |
| X14 | 74 | Verbatim. |
| X15 | 63, 309, 316, 403, 522 | Compliant. |
| X16 | 425, 426 | Verbatim. |
| X17 | 86, 425 | Compliant. The citation is "PHASE_A_FINAL, Definition 1, def:Lambda", as notes 1 corrects (the ruling has "Definition 2"). |
| X18 | 65, 138, 495 | Compliant. The section references resolve to §§3, 4, 7 and §§1, 4, 5.2, as ruled. |
| X19 | 503, 508, 519, 547 | Compliant. "rounded; exactly …" is recorded. |
| X20 | 124, 203 | Verbatim. |
| Notes 3 (stale) | 144, 252, 436, 536, 541, 545, 553 | Value updates are consistent. r:252's change is a status wording, not a value; see H1. |
| Editorial | 52 | Allowed (notes 2). |

**Unlisted changes:** none found outside the ranges. Inside a range, the only text beyond its ruling is the phrase at r:140 (M1).

---

## 3. Rules

| Rule | Result |
|---|---|
| k = 0 informational only | Yes: r:75, 103, 461, 471, 475, 529, 547, 549. The changed r:471 keeps the label; D12(c) now says k ≥ 1. |
| Names (FELIPE_IDEAS:70–75) | Yes: Theorem 1 / support condition, Theorem 2 / lower-tail condition, "at level H" and "strong form". No "hard floor" or "soft floor". At r:86, e^{−(H+c)n} replaces the IDEAS example's e^{−(H+η)n}, as X17 rules; this is not a naming change. |
| No suggestion of ALD-generated data | Yes: r:84 and r:495 say the ALD is the working likelihood only. No changed line says otherwise. |
| §8 lead-in reverted | Yes (r:492 = m:454). |
| X1, X2, X4, X12 labelled fix-introduced | Yes at every home location: r:185, 212, 222, 224, 227, 247, 398, 400, 401, 408, 416, 470, 477. Restatements are untagged (A1, A2). r:140 is untagged (M1). |
| Nothing marked council-checked | **Not clean.** r:140 (M1, unruled) and r:252 / r:504 (ruled X11 and W2 wording) state council recomputation, while r:52 and r:533 say nothing is council-checked → H1. |

---

## 4. Findings

### Must-fix

| ID | Line | Finding | Fix |
|---|---|---|---|
| **M1** | r:140 | X13 orders the sentence "Entries within 10⁻⁴ of an extremum were recomputed to six or seven digits". The merged text adds "**by the round-1 council and judge**". This is Fable's wording only: Astra's a:142 lacks it, and Sol rated it LOW (divergence row X13), but unification §2 does not resolve it. The phrase is not ruled. It also attributes the four Beta bounds listed there (0.881017, 0.514063, 0.254146, 0.200041) to a round-1 council recomputation. These are the judge's ‡ hand values for the fix-introduced γ₀ (X12), which the rulings (§2 preamble, §3 last line) give to the R2 council to recompute. The line also carries no fix-introduced tag. | Delete "by the round-1 council and judge" to restore the ruled wording. After the four Beta bounds, add "(fix-introduced, X12)", or point to Lemma D3(b) as Astra's copy does. |

### For the head to decide (outside the merge's remit)

| ID | Line | Finding |
|---|---|---|
| **H1** | r:52, r:252, r:504, r:533 | The status statements are inconsistent. The ruled X11 text (r:252: "the council recomputed them to six digits and all four stand") and the ruled W2 text (r:504: "confirmed by the council's recomputation") state that the round-1 council recomputed these values. The merge also put W2's phrase into Remark D6 (r:252: "as confirmed by the council's recomputation") and filed it as a stale restatement. That is a status change, not a value, so notes 3 does not clearly cover it. Meanwhile r:52 ("nothing here is council-checked") and r:533 ("No row has been checked by anyone but its author") are deliberately unchanged, and rulings §3 records that every C-row was recomputed in R1. Suggestion: one qualifying clause, e.g. at r:533, "round-1 recomputation is recorded in rulings §3; nothing is checked by the round-2 council". Also confirm whether r:252's wording is acceptable as a stale update. |
| **H2** | r:49 | The title still reads "T21-APPX-1, Round 1, merged". Unification §3 leaves it on purpose because r:52 names the round, but the R2 PDF's title page says Round 1. Editorial; head's call under notes 2. |

### Advisory (no change required by the rulings)

| ID | Line | Note |
|---|---|---|
| A1 | r:66, 115, 436, 545 | These restate D12(d) (the boundary fails, "at or below", "not attained") under a **[F]** tag only, while D12(d) is [A], council claim A2, fix-introduced (r:401, r:416). The ruled wording carries no tag, so this is provenance, not content. |
| A2 | r:61, 254, 504, 505, 519, 527 | These restate D5(e) results under [A] without "fix-introduced". r:73 (unchanged) still credits Table 3's replacements to [F], though the mixed-normal column now comes from (e), which is [A]. |
| A3 | r:533–553 | The in-document recompute list has no row for D5(e) (X2) or m̃₄ (X4). C11 covers D12(d) and C2 covers the γ₀ certificate. Adding rows would be an unruled change. The R2 council brief should take the fix-introduced items from unification §5 and rulings §3. |
| A4 | r:61 | The summary sheet's mixed-normal f̲ is still the D5(d) bound (1.356 φ g₋), but Table 3 now uses the sharper (e) bound. Both are proved, and X2 asked only for the exact f̄* to be added. |
| A5 | r:416 | "Gaussian, median: h_τ = 0.1330" is printed with "=" and rounded up, inside a changed line. After D12(d) this is the exact excluded boundary, which Table 2 prints rounded down as 0.1329 (X5) and r:115 prints as 0.13298. No ruling covers it; "≈" would align it with X5. |
| A6 | r:187 | The printed operands 0.272634 − 0.272594 differ by 4.0×10⁻⁵ at six places, while the text prints "≈ 4.1×10⁻⁵". This is the ruled X12 value verbatim, presumably carried to more digits. The council's γ₀ recompute should confirm the margin. |

---

## 5. Counts and must-fix list

- **Scope:** 53/53 hunks are listed; 0 changes outside the listed ranges.
- **Summary-vs-statement (§1):** 15 items checked; 0 content mismatches (no dropped hypothesis, strengthened conclusion, changed label or differing number); provenance notes A1, A2, A4.
- **Ruling compliance (§2):** 20/20 fixes applied. 1 unruled insertion (M1). The X17 citation follows notes 1, and the W8 clause follows notes 2.
- **Rules (§3):** 5 of 6 clean; "nothing council-checked" is not clean (M1, H1).
- **Findings:** must-fix 1 (M1); head decisions 2 (H1, H2); advisory 6 (A1–A6).

**Must-fix list:**
1. **M1**, r:140: delete "by the round-1 council and judge", and tag the four Beta bounds "(fix-introduced, X12)" or point them to Lemma D3(b).
