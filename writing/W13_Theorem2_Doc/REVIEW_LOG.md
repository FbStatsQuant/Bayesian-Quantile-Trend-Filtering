# W13 review log: `THEOREM2_DOC` (Theorem 2, lower-tail condition)

- **Document:** `writing/W13_Theorem2_Doc/THEOREM2_DOC.tex` and `THEOREM2_DOC.pdf`.
- **Reviewer:** Neon = Gemini 4 Neon on antigravity. Clarity and readability only. Review file: `review_neon.md` (18 points: 6 important, 9 useful, 3 cosmetic).
- **Date:** 2026-12-05.
- **Procedure:** one Neon pass. The writer, Fable 5.2 on Claude Third, rules each point. No council and no judge (T23a).
- **Rulings:** *necessary* = fixed. *Necessary in part* = the listed parts are fixed and the rest is ruled unnecessary, with the reason. *Unnecessary* = no change.
- **Limits kept:** no change to mathematical content, to a status or to a label. The boxed GAP and the two J1/J2 slots keep their text. No new claim.

Section numbers below are those of the revised document.

## Rulings

| ID | Point (short) | Ruling | One-line reason | Change made (location) |
|---|---|---|---|---|
| N1 | §0.2 says "all symbols are unit-scale", but §1 and §2.2 then convert their constants | **Necessary** | A real contradiction; the reader cannot tell which constants the theorems use. | §0.2: the convention now names its two exceptions. §1 and §2.2: headings tagged "(original coordinates)", and the conversion rule is worded as a conversion. §3.2 (after the constants) and §4 (before Theorem 1): $(L,\underline f,\overline f)$ and $\overline V$ stand for the unit-scale values. |
| N2 | Theorem 2 is not self-contained | **Necessary in part** | Five of six sub-points are plain clarity. Moving the $\tau=\tfrac12$ sentence out of the theorem is rejected: it is part of the statement in the brief v1.2 and in Phase A. | §4, before Theorem 1: "Symbols recalled" ($r$, $a_\tau$, $d_n$, $\ell_n$, $p_n$, $\Delta_n^2$, $Q_*$). Theorem 1: $\Lambda1$ constants written $(\kappa',B_1,n_1)$. Theorem 2: "for a constant $C_T<\infty$"; "every such sequence $t$"; $a_r$ defined inline. Table 1: $a_\tau$ and $a_r$ added. |
| N3 | Theorem 2 arrives late; move §3.4–3.5 after §4 | **Necessary in part** | The order (§3 with the "why", then §4) is fixed by the task brief, so the restructuring is rejected. The delay itself is real. | §3 opening: a reading guide (go to §4 after §3.3 and come back). §3.4 and §3.5 shortened (see N8.4, N8.5, N9.3). The mixture formula and the evidence envelope are stated once (§3.5); §5.3 only refers back. |
| N4 | Unexplained acronyms, rule IDs and workspace words | **Necessary in part** | Felipe should not have to decode project shorthand. Rule numbers and the lemma numbers of APPX-1 and Phase A are kept: they are the source pointers, and they are now explained. The header text of the pending slots is kept (WD's instruction). | Page 1: new "Project words" paragraph (T21, T-11, TD, ED, NOTS, council-checked); OWNER_RULES added to Sources. §0.3: "gap of type 1" defined at first use; P5/P6 pointed to §3.4. §1: VS and S introduced. §2.3: P5/P6 pointer. §5.3, §5.4: "frozen" replaced. Appendix: note IDs W5–W7 and "W11" dropped; "arms", "production setting", "menu", "pilots" replaced by plain words; raw line numbers replaced (see N12). Table 4 caption explains the D-numbers. |
| N5 | Raw `\label` strings used as nouns and as bold titles in Figure 1 | **Necessary** | It reads like source code; names are clearer and the labels remain as pointers. | §5.2–§5.4 and §6: "the denominator lemma", "the bias bound", "the evidence envelope", "the mixture formula", "the general bound" in prose. Figure 1: bold plain names, labels in small type. Table 3: node names match the figure. |
| N6 | Mismatches between §5 and §6 | **Necessary** | All four are genuine gaps for a reader who checks the map. | Step 3: the range of the bias bound and why $x\ge4$. Step 5: "because $x\ge4$ (Step 3)". Step 6: each term of $n_0$ explained; a "Where it is used" line added; (T) no longer listed as a use of Step 6. §5.3: (T) is used in Step 5, with a note that Phase A applies it at the end. §6, "Uses that the arrows do not show": $\Lambda1$ in Step 5 added. |
| N7 | Figure 1: upward arrow, no legend, a crossing, same fill for Theorems 1 and 2 | **Necessary in part** | Three fixes help scanning. The crossing is rejected: it is forced by the dependencies (the bias bound feeds both Theorem 1 and Step 3), which is why that line is coloured. | Figure 1: Step 5 moved one tier down, so no arrow points up; a legend row added; Theorem 1 has the grey fill of existing results and Theorem 2 a blue tint. Caption shortened. |
| N8 | Verdicts on five candidates for cutting | **Necessary in part** | Four verdicts adopted. Moving the symbol table to the end is ruled unnecessary: a lookup table serves "define every symbol" best where reading starts. | (1) Table 1 kept in §0.2 and corrected (N13). (2) §4.1 kept; the second statement of Theorem 1 in §5.3 cut to two lines. (3) §2.4: `lem:T`(b) kept and tied to Appendix A2; (d) cut. (4) §3.4: Proposition R2.2 shortened to one paragraph. (5) §3.5: Proposition 11 shortened to a three-sentence pointer to Phase A, Section 7. |
| N9 | Further cuts: §5.3, repeated scope notes, three priors in §3.4, audit notes | **Necessary in part** | The task brief asks §5 to list every result with its use, and asks for the scope notes in place and the GAP in both the scope notes and the appendix; those repeats stay. The rest is fair. | §3.4: "Three priors" cut to two short bullets that point to A3. §5.3: Theorem 1 entry cut (N8.2). Appendix: the note on DC1's plot moved to a closing block, now "Audit and provenance notes"; the note on DC1's last row and the warning on the paper's table of margins shortened and kept in place, where a reader who compares with those sources needs them. §0.3: unchanged in content. |
| N10 | Make the GAP box and the pending slots look different; tailor the slot headers | **Necessary in part** | The visual difference helps. Changing the header text of the slots is rejected: WD fixed that text. | GAP box: thick black frame and a light tint. Pending slots: grey fill and thin grey frame. Text of all three unchanged. Table 4, row S2: pointer to the box at the end of A3. |
| N11 | Orphan "Meaning." on a page end; $K_n$ read before Table 2 | **Necessary** | Both are small and real. | §1, §2.3, §3.2: no page break between "Meaning." and its list. §5.2: "In Table 2, $K_n$ is the localization set". |
| N12 | Table 4: forward terms, row count, line numbers, styling of the Pr.11 caveat | **Necessary** | All four are fair. The table prints 27 lines, not 26. | Appendix opening: "Three terms used in Table 4" (primary pair, sharper pair, $h_\tau$). Count line: "35 rows, grouped into 27 lines". Source column: lemma, proposition, section and table numbers in place of line numbers. Row Pr.11: the caveat in italics, as in the legend. No status changed. |
| N13 | Table 1 pointers and omissions; Table 3 status column | **Necessary** | The pointers were wrong, and the status column was uneven. | Table 1: $\theta^*$, $\sigma_0$, $\rho_\tau$ now point to §0.2; rows added for $a_\tau$, $D$, $\Pi$, $\Delta_n^2$, $C_D$/$C_1$/$C_1'$ and $a_r$. Table 3: second column is "Status and source"; the three existing hypotheses carry the tag; caption says where a row's status is. |
| N14 | "(M)" called a moment condition; $C_{sb}$, $C_{bv}$ unexplained; standing assumptions of the denominator lemma | **Necessary** | Each is a point where a reader stops. The wording is taken from the sources. | §2.4: (M) is a tail bound that T-11 calls the moment condition. §3.2: $C_{sb}$ is the small-ball constant of the paper's proof, $C_{bv}$ the constant of T-11's bias bound. §5.3, denominator lemma: "A and B are in force; they give the constant $C_1$." |
| N15 | Table 6 header and the two blocks of levels; Table 5 alignment | **Necessary in part** | Header and blocks fixed. The blocks are named as in APPX-1 (single-level study, joint study), not "core" and "upper-tail". Right-aligning the range columns is unnecessary. | Table 6: column groups with rules; caption names the two blocks. Appendix opening: the eleven levels named by study. Table 5: shorter header for the certified column. |
| N16 | "=" before rounded values of irrational numbers | **Necessary** | Cheap, and it is the accurate sign. | A1, A2, A3: $16\pi^2\approx157.914$, $\psi(\tfrac12)\approx0.1931$, $\psi(2)\approx0.3069$, $4\log(4e)\approx9.55$, $8\psi(\tfrac12)\approx1.545$, $\log4/\psi(\tfrac12)\approx7.18$, $h_\tau/\sigma_0\approx0.8865$. "$16\pi^2\le157.92$" is unchanged. |
| N17 | Six small typography points | **Necessary** | All six are cheap and correct. | $(\kappa')^{\cdot}$ and $(V^*)^2$ throughout. "All logarithms are natural" moved to §0.2. The remark on $C_I$ moved from §3.2 to a footnote in §4.1. $du$ added in the A1 integrals. $p=1+1/(2r)$ inline. A3, P5 table: header "Earliest possible onset of $\Lambda3\mathrm S(H)$". |
| N18 | Mixed spelling; fragments in "What is not claimed"; contents split over two pages | **Necessary** | (a) and (b) fixed. (c) needed no change of its own: page 1 is now full, so the contents start on page 2. | "realized" throughout. §3.5: "What is not claimed" is a three-item list of full sentences. |

## Parts ruled unnecessary or out of scope (no change)

- N2: moving the $\tau=\tfrac12$ sentence out of the theorem statement.
- N3: moving §3.4–3.5 after §4.
- N4: dropping the rule numbers, the D-numbers of APPX-1 and the R2-numbers of Phase A; rewording the header of the pending slots.
- N7: removing the crossing of the orange line.
- N8: moving the symbol table to the end.
- N9: reducing §5.3 to three entries; stating each scope note only once.
- N10: tailoring the header text of the pending slots.
- N15: right-aligning the range columns of Table 5.

## Tallies

| | Important | Useful | Cosmetic | Total |
|---|---|---|---|---|
| Necessary (fixed in full) | 3 (N1, N5, N6) | 4 (N11, N12, N13, N14) | 3 (N16, N17, N18) | 10 |
| Necessary in part | 3 (N2, N3, N4) | 5 (N7, N8, N9, N10, N15) | 0 | 8 |
| Unnecessary nitpicking (no change) | 0 | 0 | 0 | 0 |
| Total | 6 | 9 | 3 | 18 |

Eight parts of the "in part" points are ruled unnecessary or out of scope; they are listed above.

## Build after the fixes

`latexmk -pdf -interaction=nonstopmode THEOREM2_DOC.tex`: 33 pages (32 before). No errors, no undefined references, no overfull or underfull boxes. `latexmk -c` run.
