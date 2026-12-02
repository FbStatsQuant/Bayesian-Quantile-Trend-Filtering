# R5 proposal, Adviser 1 (Fable): change summary

**PRE-REVIEW.** Base: `rounds/R5/base/WRITEUP_bd4ae74.tex`. Proposal: `rounds/R5/proposal_fable.tex` (145 pp; pdflatex ×3; 0 errors, 0 warnings; ends at `\end{document}`). Written blind: no Astra R5 file opened. No interpreter invoked. Nothing committed or pushed. Line numbers are those of the frozen copy. No proof changes; no label changes kind; nothing new is added. Full record: Appendix H (`sec:r5`).

## 1. The fixes
| | Lines | Change |
|---|---|---|
| Fix 1 (F1) | 185, 2728 | `prop:high`: floor-order window restored (claim table, O4); in O4 the no-floor prior is "with L1 and L2". |
| Fix 2 (A3, A4) | 1396, 1398 | "Floor versus no floor" table: B0/B1 told apart; P2's rate and P4's K(λ) named; P3 and P4 get their own sampler entries. |

## 2. The sweep list
| | Lines | Change |
|---|---|---|
| A1 `prop:B` | 83, 90, 152, 358, 365, 821, 919, 1029, 1459 | "any/every/no truth" → "of the class of Theorem 1" (or "with V* ≤ V̄"). |
| A2 `prop:fg` | 119, 121, 186, 1027, 1299 | "on the class of Theorem 1". |
| A3 how k enters | 89, 127, 739, 1413 | P2's rate b₀n^{−(k+1)} added; 1413 names B0. |
| A4 row (M) | 937 | "for the floor-order tail". |
| B5 `thm:A`, `thm:AL` | 147, 173 | "at one admissible target" with the size conditions; "for n ≥ n₀". |
| B6 `cor:A2` | 150 | Range of row (b); range of x_n. |
| B7 "rate of Theorem 1" | 148, 149, 155, 87, 100 | "on the class V* ≤ V̄". |

## 3. Own sweep
**Claim table:** 151 `rem:kappaV` (V* ≤ V̄; other hypotheses of the row) · 156 `prop:moment` ((c), (d) as bounds on P(n⁻¹Q_* > H); posterior consequences need `cor:A1L`) · 158 `prop:sharp` (its setting; "a bounded mean alone") · 159 `prop:scaleid`(c) (i.i.d.; "at the median") · 162, 163 `prop:C`, `prop:D` (zero truth) · 167, 168 `thm:V1`, `thm:V2p` (L2 for the truth's row gives that row's rate; adaptive rates need L2 on every row; V2′ at a σ₀ where (em) holds) · 169 `prop:tlg` ("L1 to L3" replaced by what part (b) gives) · 175, 176 `cor:A2P4`, `cor:A2L` (1 ≤ b_n ≤ log n; row (a) onset) · 180 `prop:map`(c) (m ≥ α) · 187 `prop:minimax` (N(0,1) noise, median) · 196, 200 O2, O6 (window mass at the target; under exact ALD).

**Summary and open list:** 94 (`cor:A2` ranges) · 96, 388 (`prop:scaleid`(b): its other two hypotheses named, and said to hold for the paper's designs) · 105, 575, 901, 918, 933, 1477, 2730 (`prop:fg` class, further places) · 113, 117, 121, 126, 1446, 1474 (`thm:V1`: "L2 on every row" for adaptation, "for the truth's row" for one rate) · 115 (`prop:map`(c): m ≥ α) · 581 (open list (1): `cor:A1L` also needs a moment condition) · 2724 (O2(iii): i.i.d.; the prior and corollary relied on) · 1413 (i.i.d. law).

**Judge's §4 one-clause notes, adopted under the own sweep:** 521 (A1) · 694 (A2: stencil event Ω_S in the proof skeleton of `thm:AL`) · 1460 (A5: "for V* > 0"; "of order 1 + V*²").

## Points for the head
1. **One displayed statement is touched, and it is on the judge's list:** l.358 is the last clause of `prop:P12`(d). "At any truth" → "at any truth with V* ≤ V̄". The task says both "fix all of Group A" and "change no displayed statement"; I followed the list, since the clause rests on `prop:B`, which is for that class. No proof changes.
2. **No displayed statement looked wrong** in the sweep. Every change is to a summary.
3. **The §4 notes (521, 694, 1460) are not in your task list.** I included them because each is a summary missing a condition and the judge gave the wording. Drop them if you want the task's list only. At 694 I wrote the event as {Q_* ≤ Hn} ∩ Ω_S, since Ω_S is the good event in `lem:stencil` (the judge's note calls Ω_S the event to avoid).
4. **Coverage limit.** I read every claim-table row, every Summary paragraph and every open-list item against its statement, and searched the whole text for the recurring summaries (`prop:B`, `prop:fg`, `prop:scaleid`(b), `thm:V1`). I did not re-read every sentence of the trade-off, answers and record sections; a stray summary there could remain.
5. **R5 record:** a new Appendix H, following the one-appendix-per-round pattern.
