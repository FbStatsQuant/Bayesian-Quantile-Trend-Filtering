# T-11 R5 unification record

**PRE-REVIEW.** Written by the standing Fable adviser under `ADVISER_BRIEF.md` §9.3, after Sol's verdict COMPATIBLE (9 LOW, 4 COMPATIBLE, 0 EXTREME; `divergence_sol.md`, b90ed3c), with the Theory head's five rulings.

- **Output:** `theory/T11_Random_Lambda/WRITEUP.tex` and `WRITEUP.pdf` (147 pp; pdflatex ×3; 0 errors, 0 LaTeX warnings, no undefined references; ends at `\end{document}`).
- **Not done:** no interpreter of any kind; nothing committed or pushed; no edit outside `WRITEUP.tex`, its build products and this file.
- F = `proposal_fable.tex`, A = `proposal_astra.tex` (both at 91bc0f0). Line numbers are those of the frozen base `bd4ae74`.
- No proof changes. No label changes kind. No statement, remark, label or figure is added.

## 1. The head's rulings, as carried out

1. **`prop:P12`(d), l.358.** Now reads "at any truth with V* ≤ V̄ (the class of Theorem 1)". The only displayed statement touched.
2. **Union of the own sweeps.** Each one-sided edit was checked against the displayed statement it summarises (§2).
3. **Shared lines.** The wording closer to the displayed statement is used; the shorter where both are exact (§3). Three wordings are now uniform (§4).
4. **§4 notes at 521, 694, 1460.** Kept, with Ω_S at 694 as the good event.
5. **Appendix H** is the R5 record, extended with the Astra-sourced lines and a paragraph on the unification.

## 2. Own-sweep edits: kept and dropped

**Fable-only: 11 lines, 11 kept, 0 dropped.** 200, 388, 521, 575, 694, 901, 933, 1446, 1460, 1474, 1477.

**Astra-only: 29 lines by the source diff (Sol's report says 28), 27 kept, 2 dropped.**

Kept (27): 104, 106, 109, 125, 132, 134, 136, 157, 164, 170, 174, 179, 181, 184, 188, 189, 190, 191, 195, 199, 590, 592, 2719, 2722, 2727, 2729, 2731.

| Dropped | What A changed | Why it restores no hypothesis or setting of a statement |
|---|---|---|
| 197 (claim table, O3) | "on a full class containing the working-order knot" added to the **open** item | The knot is a condition of the settled part (`prop:knot`), which 592 and 2727 now carry. Put on the open item it would exclude classes of small radius from the open list, though nothing is settled for them. |
| 2725 (O2(iv)) | "the only tool that works without a floor here is…" → "the general no-floor upper bounds here use…" | A remark about this note's toolbox, not a summary of a displayed statement. Both versions say the same thing. |

**Kept in substance but reworded (7 of the 27).**
- 132: A's "L2 on each claimed row" → "L2 on every row" (the uniform wording, §4).
- 134: kept the answer "No with σ fixed" in front; added A's unit scale, median, zero truth and "for each c > 0 one fixed bounded law".
- 157: A's "defeats" → "the posterior is inconsistent", the conclusion of `prop:B1`; A's settings (each τ, zero truth, data-free priors, IG) kept.
- 195: kept "threshold for (L4b)"; added A's "for the floored priors P2 and P3 at a fixed scale".
- 199, 2729: A restricted the open question to "a uniform fixed-scale guarantee at the median". That setting belongs to the lower level a_r·log n (from `prop:C`(c)), not to the question. The text now attributes the setting to that level and leaves the open item general.
- 2731: A's "possible behaviours suggested by" → "suggests two possible behaviours, neither of which is proved here". `prop:station` gives the fixed-point equation and does not show that both solutions exist. Sol flagged this as a recasting; it removes an assertion the statement does not make.

Sol also flagged **136** as a recasting. Kept: it states the proof-only contrast as what the two results are (a posterior-spread lower bound at a fixed scale under A/B on the class of Theorem 1, against upper bounds under their row hypotheses).

## 3. Shared lines with different detail

| Lines | Taken |
|---|---|
| 83, 100, 127, 147, 168, 173, 365, 919, 1459 | F (same content, or F more explicit) |
| 87 | F, plus A's "and B₁ ≥ 0" |
| 90 | F, plus A's "conditional on (L4b) wherever (L4) is triggered" |
| 94, 150 | F, plus A's "under A/B, L1 and L3", the density bound, and the full range of x_n |
| 96 | A (both exact; A shorter). F's longer form stays at 388 |
| 105, 918, 2730, 575 | Combined: A's explicit rate (b₀/n)^{1/(r+1)} with F's class; "1/h at the last scale h at which L2 holds" |
| 113, 121, 126, 167 | F's L2 wording (§4); A's "fixed at its true value" (167), "for λ = cn^{r−1/2}" (126), and the learned-scale conditions in 121(c) |
| 115, 180 | F (both restore m ≥ α) |
| 117 | A's three clauses (every fixed κ′ > κ; the polynomial exception is at a fixed scale; "when triggered"), with (M) worded as in §4 |
| 148, 155 | Combined: L1, L3 and the floor-order window written out; IG independent of λ; "the rate of Theorem 1" kept |
| 149 | F, plus A's "for every fixed κ′ > κ" |
| 151 | A (names both corollaries, F_n and A ≥ 1, as the remark does) |
| 152 | Combined: A's "under A/B", "above the floor"; F's "polynomials included" |
| 156 | F's explicit cutoff probabilities, plus A's "sufficiently large H, with ne_o² → ∞" |
| 158, 159 | Combined: A's zero truth and T > 7/2; F's "i.i.d." |
| 162, 163 | A (σ = 1, θ* = 0; the exact τ range; the mass condition of (b); the i.i.d./polynomial setting of (c)) |
| 169 | F, plus A's q = 2 and "where (L4) is triggered" |
| 175, 176 | A's prior description ("at least", fixed shape, truncation, unit-coordinate rate), plus F's row (a) onset |
| 185 | A (support above c₋n^{r−1/2}; BV truths of fixed radius; both noise routes in the label cell) |
| 186, 187 | Combined (fixed a₀, b₀ and the scale treatments from A; which bound needs which condition from F) / A |
| 196 | A |
| 358 | The head's wording |
| 581 | A's structure, with (M) as in §4 |
| 821 | F, plus A's class on the fixed-Gamma sentence, which F had missed |
| 1413 | F's B0/B1 clause; A's learned-scale sentence and "at the median" |
| 2724 | A (shorter, exact) |
| 2728 | A's two routes with their own theorems |

## 4. Wordings made uniform (Sol's three flags)

- **L2.** "L2 for the truth's row" where one rate is meant (the words of `thm:V1`); "L2 on every row of Table tab:rates" where one fit is said to adapt to every order. A's "each claimed row" is not used. F's "only has the rate" at 113 is gone (it could read as an impossibility result).
- **(M).** (M) is the condition for the tail C/(ne_o²), at the floor order Cn^{−1/(2r)}; the general bound of `thm:AL` carries P(n⁻¹Q_* > H). No sentence now says the theorem "needs" (M) (117, 132, 581, 590, 1413).
- **O4.** Two routes, each with its theorem: exact ALD with the scale known or IG (`thm:V1`); A/B and (em) at a fixed scale (`thm:V2p`). Same in the claim-table label cell of `prop:high`.

## 5. Kept in force

Every label; PRE-REVIEW; one quantile level; "partly true"; "a deterministic λ is not proved to …"; HQ ruling 3 with its binding wording; no n^{2.5} correction. Padilla Lemmas 19 and 24 appear only as lemmas that fail as stated.

## 6. Points for the head

1. **Count.** The source diff gives 29 Astra-only body lines, not 28: 104, 106, 109, 125, 132, 134, 136, 157, 164, 170, 174, 179, 181, 184, 188–191, 195, 197, 199, 590, 592, 2719, 2722, 2725, 2727, 2729, 2731.
2. **One line outside both sweeps:** l.841 ("Version 1 holds for every prior satisfying L1 and L2") now ends "for the truth's row", under ruling 3's consolidation. The same phrase in the proof paragraph at l.2135 is left alone, because no proof may change.
3. **Coverage.** As in my proposal: the claim table, the Summary and the open list were read row by row; the trade-off, answers and record sections were searched for the recurring summaries but not re-read sentence by sentence.
4. **`THEOREM_SHEET_v2`:** `prop:P12`(d) changes by one clause; the sheet needs it if it carries part (d).
