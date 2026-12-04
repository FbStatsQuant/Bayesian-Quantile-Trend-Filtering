# W11 compliance matrix: review log

**Document:** `writing/W11_Compliance_Matrix/COMPLIANCE_MATRIX.tex` (and its PDF).

**Reviewers:**
- Astra = GPT-6.2 Astra on codex, correctness. Review: `review_astra.md`, 18 points (4 error, 10 imprecise, 4 minor).
- Neon = Gemini 4 Neon on antigravity, clarity. Review: `review_neon.md`, 16 points (5 important, 9 useful, 2 cosmetic).

**Date:** 2026-12-04.

**Procedure (Felipe, OWNER_RULES W11; T23a):** one review pass each. The writer (Fable 5.2 on Claude Personal) rules each point *necessary* (fixed) or *nitpick* (no change), with a one-line reason. There is no council and no judge: this is a verification task, not a proof (T23a).

**How each point was ruled.** I checked every point against the source file it cites before ruling. "Partial" means that I adopted the point but not every suggested edit; the part left out is named. Locations are section and table numbers of the revised document.

**Result.** All 34 points are ruled necessary; four of them are adopted in part. No status in the matrix changed, and no new mathematical claim was added. The PDF has 16 pages and builds with no errors, no undefined references and no overfull boxes.

## Astra (correctness)

| ID | Point (short) | Ruling | Reason | Change made |
|---|---|---|---|---|
| A1 | The pilot's "G" (rate 1e-3 on both signals) is not the paper's prior on S (5e-4), and not the selection comparator | necessary | Confirmed: E31_A/LOG l.9–10 against SELECTION_SPEC l.31–32 | §7.2: the two uses of "G" are separated, with the G3 name. "One empirical reading" is now given by rate, with the G5 row (share 0.970, median 0.77 ℓ_n) for the paper's rate on S |
| A2 | Log-uniform law undefined at the early indices r < n ≤ κ² | necessary | Confirmed: PHASE_A_FINAL l.557 and l.666 define G_n = δ at ℓ_n there | §4.2, note 1 of Table 8: both cases restored. Table 9, P4 row: pointer to the convention |
| A3 | Table 3 made (T) unconditional for Theorem 2 | necessary | Confirmed: thm:II (l.269–281) holds on every A/B law with the exceedance term; (T) at the same H gives the uniform bound | §2.3: Theorem 2 now states conclusions (a) and (b), the role of (T), and the rate-calibrated case. Table 3: (T) cell reworded. Table 8 (result column) and its note 5 reworded |
| A4 | B-4 is about the smoke sizes; "test sizes" reversed the meaning for the exactness tests | necessary | Confirmed: MERGE_CHECK l.83 says "at the smoke n (500, 2000)" | Table 11, row B-4: names n = 500 and 2000, and says the exactness tests do exercise the knee |
| A5 | Defaults mixed raw and unit-scale parameters; P1 missing from the rate conversion; P4 mapping needs its source | necessary | Confirmed: T-11 l.1795 converts b₀ for P1 and P2; MERGE_CHECK l.55–56 gives K ~ Gamma(v, β) and the values passed | §4.2 lead-in: formulas are unit-scale, harness settings are on λ_raw. Table 8, column 1: each setting labelled "harness setting on λ_raw"; the exact P2 and P4 formulas are marked "in the proposition's coordinates". Notes 3 and 4 of Table 8 updated |
| A6 | Corollary part (c) dropped the averaged hypothesis, the mean bound and the cutoff H = H₀ + 1 | necessary | Confirmed: T-11 l.464 and l.478 | §5.2, conclusion (c) restored in full; one sentence on (b) against (c) |
| A7 | Flat measure on the polynomial part missing from the model | necessary (partial) | Confirmed: PHASE_A_FINAL l.114. Not adopted: the radius conversion factor max(σ₀, σ₀²), because the matrix gives no raw-unit radius | §2.1, working model: flat measure added. §5.2: one hypothesis line added |
| A8 | "Empirically verified" sat next to a pair (H, t_n) that DC1 never tested; "(M): no numerical run" was too broad | necessary | Confirmed: merged.tex l.423 (primary t_n is above 1 for n < 2.93e5); DC1 l.63–79 tests levels 0.900, 0.933, 1.000 | Table 4: (T) status cell scoped to DC1's levels; (M) cell says "DC1 did not test the (M) bound". Notes 3 and 4 rewritten; new note 9 on the paper's grid estimates. §3.1 and §8 item 2 reworded |
| A9 | E32's "matched fixed-σ arms" differs from the selection design | necessary | Confirmed: SELECTION_SPEC l.27, l.40 (no matched fixed-σ arms; fallback only) | §5.3: quotation kept verbatim; a new bullet names the difference and what both sources agree on |
| A10 | The oracle σ changes with n; W1 covers three steps and E32 only one | necessary | Confirmed: SF register l.36, l.125 | Table 11, rows A-2 and B-2: σ_or(n, τ), fixed within a run. §6, last list: W1 supersession restricted to learned σ |
| A11 | Finite MCMC missing from the list of gaps | necessary | Confirmed: FELIPE_IDEAS l.96; ALIGNMENT_REGISTER row R3 (l.63); T-11 l.432 | §6: new paragraph on the finite chain. §8: new item 6. Table 1: source AR added |
| A12 | Λ0 and Λ1 verdicts missing for the paper's prior; κ is only a comparison level for G | necessary (partial) | Confirmed: T-11 l.119 ("fails L3, and fails L2 at every row"); E31_A/LOG l.15, l.50. Not adopted: the reviewer's bound by an exponential survival probability, which would be a new computation | §7.2: new paragraph with Λ0 (holds) and Λ1 (fails, quoted from T-11). Table 11, row A-1: note on G |
| A13 | 15C's exit code filed as "open" without Engineering's disposition | necessary | Confirmed: harness_run.R l.36–38 at 8b17e64 records the acceptance and lets P6 learn σ | §5.3: Engineering's action added, "operational acceptance; no rerun recorded". §6: FG-6 is the one open item; 15C is a caveat. Table 1: source HR added. "No second opinion" sentence removed |
| A14 | "Gap" used in two senses | necessary | Confirmed: A-1 and B-1 are "gaps" that the corollary covers (T25(2); MERGE_CHECK l.80) | Legend: the two meanings are separated. §5.2 second remark, §6 intro and §8 item 4 use the distinction |
| A15 | The note on DC1's S entry at n = 256,000 attributed a diagnosis DC1 does not give | necessary | Confirmed: DC1 l.41–42 diagnoses k = 3, and VS at k = 2, not S at k = 2 | §3.1, note 5: says so; cancellation is "a plausible cause, not a stated one" |
| A16 | "Six entries" is six distinct values at seven levels; 0.960206 is not exact | necessary | Confirmed: merged.tex l.527; council_astra l.52–56 | §3.1, note 7; Table 6, X19 row ("about 0.960206") |
| A17 | Data rows lost the source's provenance (existing against new; one or two proposers) | necessary | Confirmed: merged.tex l.61, l.88, l.144. The prior side quotes such labels, so the data side should too | §3.1, new note 8 |
| A18 | "γ ≥ 0.31342" does not say which exponent to use | necessary | Confirmed: merged.tex l.171, l.177–179: γ₀ = 0.31342 gives the certified lower bound; the exact constant has γ ≈ 0.31347 | Table 4, Beta cell |

Astra also gave verdicts on my six judgement calls (DC1 and (M); DC1 at n = 256,000; the paper's configuration; independence by construction; P4's parameters; the P1–P6 mapping). It accepted all six, with the qualifications of A1, A5, A8, A12 and A15, which are applied above.

## Neon (clarity)

| ID | Point (short) | Ruling | Reason | Change made |
|---|---|---|---|---|
| N1 | λ against λ_raw used inconsistently | necessary | Real ambiguity: "raw λ" next to λ = σ₀λ_raw read as σ₀²λ_raw in one row | §2.1 fixes the convention; λ_raw is used for the raw penalty everywhere (Table 3, Table 8 column 1 and notes, §5.2, Table 11 row A-1, §7.2) |
| N2 | Comparator G used before it is defined | necessary | G appeared on page 2 and was defined on page 14 | Table 1 (LA row) and §4.1 gloss G and point to §7.2 |
| N3 | IG, "part (b)", the Beta γ and the gap between τ = 1/2 and 3/4 not explained | necessary | All four were undefined at first use | §2.3 introduces IG(a_σ, b_σ); Table 3 points to §5; Table 4 Beta cell defines γ₀ and says no level of the paper lies in between |
| N4 | Internal shorthand without a gloss | necessary (partial) | Felipe should not have to decode task names. Not adopted: dropping the job numbers, because they are the handle for finding a result in the logs; §6 now says so | §1 "Project words" (T21, HQ, TD/ED/WD, E31); footnote 1 (thm:joint); §3.1 (VS and S; how the review rounds work); §3.2 (reviewers, claim labels, fix numbers, margin table, WD); §4.1 (`hyper`); "Sources" (Q1, Q3); §5.3 (what an exactness test is; gated against reported); §6 intro (reproduction checks; test names); Table 10 (open gates); Table 11 (ASIS, line draws, smoke run, B-5 spelled out) |
| N5 | Type-2 approval wording ambiguous | necessary | T25 names four parties | Legend, "gap" |
| N6 | Table 8 spilled one row onto a second landscape page | necessary (partial) | Confirmed in the PDF. Not adopted: deleting Λ0 from the table. The brief asks for Λ0 for each prior, so each cell still says "Λ0 holds"; the column was merged with Λ1 | Table 8: six columns, P4's fraction inline, status wording shortened; all six priors on one page. §4.2 lead-in states Λ0 once as well |
| N7 | Table 5 wasted a landscape page | necessary | It has four short columns | Table 5 is now portrait, above the notes; header shortened |
| N8 | Narrow captions on landscape pages; f lines touching; header wraps | necessary | Confirmed in the PDF | Caption width set for landscape tables; Table 4 column 1 widened; "Lower:" and "Upper:" labels with extra space between them |
| N9 | Put the five-line result before the source table; add table pointers | necessary | The takeaway should be on page 1 | §1 reordered; each line points to its tables; one roadmap sentence added |
| N10 | Table 9 lists a data condition under "Prior" | necessary | The header was wrong for the last row | Table 9: header "Prior, or data condition"; rule above the last row |
| N11 | Table 6 listed one issue three times | necessary | F1, N1 and Astra X2 concern the same list; all three stay named, with their own counts | Table 6: one merged row; intro and §1 say "seven claims on five distinct issues" |
| N12 | §6 does not use the status words of the Legend | necessary | The reader was told every cell has a status | §6 intro explains what its cells report |
| N13 | Mapping audit trail in the main text; footnote behind a one-line note | necessary | The two warnings were buried; the wrapper note was clumsy | §4.1: the checks moved to a footnote. Table 8, note 1 now holds the log-uniform content. It says that HQ lists this prior only as a footnote, which is why it is a note and not a row |
| N14 | Unused a_τ; Gamma parameterisation implicit; "M and C"; unexplained 0.8865 | necessary | Each is a small real obstacle | a_τ removed (§3.1); shape and rate stated once (§4.2); "M, C_I and C_−" (Table 8, note 5); the bridge to h_τ/σ₀ is quoted from DC1 l.57 (§3.1, note 3) |
| N15 | "Theorem II" outside a quotation; OPEN and FALSE unquoted; COND unused | necessary | The Legend made a promise the text did not keep | §5.3: "Theorem 2 (its Theorem II)"; Legend sentence rewritten; COND removed |
| N16 | Hyphenated "(log-uniform)"; date format; merged last item; "it follows"; e^{…} against exp(…) | necessary | Cheap and correct | Table 7 column 1 widened; "2026-12-03" in Table 10; §8 items split; "this document follows"; exp(−B₁d_n) in §5.2 |

## Tallies

| Reviewer | Points | Necessary | of which partial | Nitpick |
|---|---|---|---|---|
| Astra (correctness) | 18 | 18 | 2 (A7, A12) | 0 |
| Neon (clarity) | 16 | 16 | 2 (N4, N6) | 0 |
| Total | 34 | 34 | 4 | 0 |

**Parts not adopted, and why.**
- A7: the factor max(σ₀, σ₀²) for converting the radius to raw units. The matrix states no raw-unit radius, so there is nothing to convert.
- A12: the argument that, for shape one, the window mass is bounded by an exponential survival probability. It is a computation that no source displays, and this document makes no new mathematical claim. The verdict itself (Λ1 fails) is given by quoting T-11 l.119.
- N4: removing the cluster job numbers. They are kept as source pointers.
- N6: removing Λ0 from Table 8. It stays in each cell.

## Is another review round needed?

No. Every change is either a wording or layout change, or a statement copied from the source line that the reviewer named and that I re-read. No status moved. One sentence deserves a reader's eye, because it rests on reading two sources together: §7.2 says the paper's prior fails the window Λ1, from T-11 l.119 ("fails L2 at every row") and PHASE_A_FINAL l.169 (Λ1 is L2 at the rate-level target). If the WD head wants a check, that one sentence is the place.

## Housekeeping

- Line numbers in the matrix are those of commit `8b17e64`. `SELECTION_SPEC.md` changed in later commits; the lines cited from it (l.27, l.31–32, l.37–38, l.40) were read at `8b17e64`.
- No R or Python was run in this pass. All edits were made with the editor.
- Nothing was committed or pushed.
