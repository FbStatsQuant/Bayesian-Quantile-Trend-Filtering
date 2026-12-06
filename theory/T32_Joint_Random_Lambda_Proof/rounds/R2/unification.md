# T32 R2 unification record (merge by the CT Fable proposer)

PRE-REVIEW. Nothing in this merge has been reviewed, and nothing here is marked as checked.

- **Inputs:** `rounds/R2/fix_fable.{tex,md}`, `rounds/R2/fix_astra.{tex,md}`, `rounds/R2/divergence_sol.md` (Sol: COMPATIBLE; X1 COMPATIBLE, X2–X11 LOW), `rounds/R2/MERGE_TASK.md`, `rounds/R1/rulings.md` (X1–X11).
- **Output:** `rounds/R2/merged.tex` (603 lines) and `merged.pdf` (17 pp; pdflatex, no warnings).
- **Base:** `fix_fable.tex`. Against it the merge changes two places only: the title (l.66) and the X1 justification paragraph (l.391–404, replacing Fable's l.391–422). Against `fix_astra.tex` it changes the same two places (Astra's justification is its l.391–395).
- **R1 record:** `rounds/R1/unification.md` is not edited.

## 1. Source of each X-item

The ruled wording is the judge's (`rulings.md` §2) and is byte-identical in the two fixes: `diff fix_fable.tex fix_astra.tex` gives one hunk, the X1 justification. The merge takes the ruled wording from `fix_fable.tex`.

| X | Source of the text in `merged.tex` | Sol |
|---|---|---|
| X1(a)–(f), the six ruled places | judge's text; identical in both fixes | COMPATIBLE (the ruled edits match verbatim) |
| X1 justification paragraph | combined from both fixes by this merge (§2) | COMPATIBLE |
| X2 | judge's text; identical in both fixes | LOW |
| X3 | judge's text; identical in both fixes | LOW |
| X4 | judge's text; identical in both fixes | LOW |
| X5 | judge's text; identical in both fixes | LOW |
| X6 | judge's text; identical in both fixes | LOW |
| X7 | judge's text; identical in both fixes | LOW |
| X8 | judge's text; identical in both fixes | LOW |
| X9 | judge's text; identical in both fixes | LOW |
| X10 | judge's text; identical in both fixes | LOW |
| X11 | judge's text; identical in both fixes | LOW |

## 2. How the X1 justification was combined

One paragraph, `merged.tex` l.391–404, headed "Justification of the choice of $n_I$ free of $\tau$ (NEW, PRE-REVIEW; fix-introduced, X1)". It is an unnumbered `\paragraph`, so no counter moves. It has five parts: the thresholds, why they hold for all large $n$, the constants, where $\tau$ enters, the conclusion.

| Part | From Fable's fix | From Astra's fix |
|---|---|---|
| Thresholds | the numbering T1–T11; the inputs of each threshold in brackets; the citations for $n_D$ (W16 l.1347) and for "only" in the localization lemma (W16 l.506) | the notation $X_n=4C_1'd_n$ with $4\le x\le X_n$ under (12); the sufficient conditions written in $X_n$: $X_n\eta_n\le1$, $(\underline f^\circ)^2M_1X_n/128\le n-r$, $X_n\log(2n)/n\le\frac12$, $64X_n\le(\underline f^\circ)^2n\rho_n^2$, $X_n\le n$; the remark that T11 gives $x\le n$ |
| Eventuality | — (Fable only said "least integer from which they hold") | the explicit rates: $n^p\eta_n\to0$ for every $p$, $d_n\log(2n)=o(n)$, $d_n=o(n\rho_n^2)$ |
| Constants | the list with W16 Table l.619–629 | the same table reference |
| Where $\tau$ enters | the four items: variance; interval lengths with the endpoints and the Lipschitz constant; the mean increment through $F_{Z_i}(s)-F_{Z_i}(0)$ and the remainder; the two normalizer factors; the text-search sentence | variance $\le\frac14$, range lengths $1$ and $|t|$, properness factor "for each $n>r$" |
| Conclusion | "the least integer from which T1–T11 hold"; $s_n$, $\eta_{n,j}$, $n_{S,j}$ free of the levels | "uniformly in $\tau$ and in the truth at these inputs"; "the minimum adjacent spacing in $g_0$" |

The two sets of sufficient conditions are the same inequalities: Fable's $\eta_n\le1/(4C_1'd_n)$, $(\underline f^\circ)^2M_1C_1'd_n/32\le n-r$ and $256C_1'd_n\le(\underline f^\circ)^2n\rho_n^2$ are Astra's conditions with $X_n$ written out (Sol, "Size of $x$").

**Wording in the paragraph that is in neither fix (introduced by this merge):**
1. the reason T2 holds eventually: $\kappa'n^{r-1/2}\to\infty$ and $(n/2)^r/(\kappa'n^{r-1/2})=\sqrt n/(2^r\kappa')\to\infty$;
2. "$X_n\le4C_1'n$" in the reason for T7, to pass from $n^p\eta_n\to0$ to $X_n\eta_n\to0$;
3. the sentence "T1 and T3–T6 are lower bounds on $n$";
4. T8 is written "$J_o\le(\underline f^\circ)^2M_1x/128-r\le m$", without the integer-part symbols that both fixes used. The inequality is the same.
5. *(F1, added after the sweep; see §7.)* the constants sentence at l.402: its citations. As first merged it gave one citation, "W16 Table, l.619–629", for all the constants, which was wrong for the $r$-only constants and for $C_1$. It now cites W16 l.323, 336, 356, 397, 477 for $C_{\rm sb}$, $C_{bv}$, $C_{\rm int}$, $c_F$, $c_{\rm op}$; W16 l.498 for $C_1$; and the table for $C_D$, $B$, $C_1'$, $A$, $M_1$. The split into three citations is the merge's wording (Fable's fix had the first and the third; neither fix cited l.498).
6. *(F2, added after the sweep; see §7.)* the text-search sentence at l.403. As first merged it read "finds no other occurrence of $\tau$", which was false. It now lists where else $\tau$ occurs (model, assumptions and statement; definitions; reduction and mixture; properness proof; proof of the check-loss lemma) and says none gives a threshold. The grouping and the line ranges are the merge's wording; Fable's fix (l.418) had a similar list with different ranges.

**Dropped from Fable's version, to keep the paragraph tight** *(the entry on the text search is superseded by item 6 above)*: the descriptions of how the proofs of the denominator and localization lemmas fix $n_D$ and $n_L$ (the citations stay); $C_s$ and $C_f$ in the list of constants (they enter only through $C_{bv}$ and $M_1$, which are listed); the line list of the text search; the part "the sources agree" (T-11 `thm:A`, the paper's `thm:main` and `thm:joint`), which the status line of Theorem 1 just above already states. **Dropped from Astra's version:** nothing of substance; its grouping by W16 step is replaced by the T-numbering with the step named in each bracket.

## 3. Changed-line ranges against R1 `merged.tex`

This is the scope of the fixes-only council. `diff rounds/R1/merged.tex rounds/R2/merged.tex` gives 23 hunks. "R1" is the line in `rounds/R1/merged.tex`; "R2" is the line in `rounds/R2/merged.tex`. Every equation, lemma, remark and check-list number is the same in the two builds (42 labels compared from the `.aux` files).

| R1 line | R2 line(s) | Item | Kind |
|---|---|---|---|
| 66 | 66 | title: "Round 1: merged proof" → "Round 2: merged proof" | editorial (merge task) |
| 92 | 92 | X1(e), summary | non-trivial |
| 143 | 143 | X9, raw-penalty sentence | trivial |
| 363 | 363 | X2, $W'=W$ as sets | trivial |
| 389 | 389 | X1(d), status line of Theorem 1, last sentence | non-trivial |
| — (after 389) | 390–404 | X1 justification paragraph (l.390 is a blank line; the paragraph is l.391–404) | **fix-introduced** |
| 407 | 422 | X3, Lemma 11 statement | trivial |
| 413 | 428 | X3, Lemma 11 status | trivial |
| 443 | 458 | X1(a), lead-in of the onset list | non-trivial |
| 448 | 463 | X1(b), item (iv) | non-trivial |
| — (after 449) | 465 | X1(b), the sentence "Hence the levels enter $n_0$ only through their smallest spacing…" | non-trivial |
| 451 | 467 | X1(c), status line of Theorem J, last sentence | non-trivial |
| 508 | 524 | X5, table row $\rho_n^2$, $T_n$ | trivial |
| 510 | 526 | X4, table row "$q$ at level $j$" | trivial |
| 512 | 528 | X4, table row $C_{D,j}$ | trivial |
| 515 | 531 | X5, table row $\alpha_{n,j}$ | trivial |
| 520 | 536 | X1(f), table row $n_{I,j}$ | non-trivial |
| 531 | 547 | X6 (description of $C_0$) and X1(f) ("none of them depends on $\tau$") | trivial + non-trivial |
| 537 | 553 | X7, illustration | trivial |
| 539 | 555 | X8, heading | trivial |
| 543 | 559 | X8, first sentence replaced | trivial |
| 552 | 568 | X4, Remark 12 | trivial |
| 556 | 572 | X10 (Remark 13(iii)–(iv)) and X11 (Remark 13(i)) | trivial |
| 582 | 598 | X1(f), check-list item 7 | non-trivial |

Nothing outside these lines differs from R1. In particular the statement of Theorem 1 (support condition) (R1 l.383–387, R2 l.383–387), the display of Theorem J with $M$, $C$ and (16), and every proof step are unchanged.

## 4. Fix-introduced items

These are the items whose text was not given word for word by the judge, so they are new in R2.

1. **The X1 justification paragraph**, `merged.tex` l.391–404. Label: NEW, PRE-REVIEW; fix-introduced, X1. Ordered by `FIX_TASK.md` item 1 and kept by `MERGE_TASK.md`. Its claims: (a) the eleven thresholds of W16 l.704 are implied by T1–T11; (b) T1–T11 hold for all large $n$; (c) their constants involve neither $\tau$ nor the truth beyond $\overline V^\circ$; (d) the four ways $\tau$ enters the single-level proof give no threshold or constant, and there is no fifth; (e) hence $n_I$ can be taken as the least integer from which T1–T11 hold, free of $\tau$.
2. **Inside it, the six pieces of wording that are in neither fix** (§2, list of six; items 5 and 6 were added after the sweep). They are the merge's own and have been derived once.
3. **The title line** (l.66). Editorial.

Not fix-introduced: the NEW sentence on $n_{I,j}$ in Theorem J item (iv) and the NEW remark in the status line of Theorem 1 are the judge's ruled text (X1(b)–(d)).

## 5. Left as it was

- The header box still describes the note as the merge of the two R1 proposals and points to "`unification.md`" for the R1 conflicts; no ruling or task orders a change. With the new title this reads slightly out of date. The R2 record is this file.
- The phrase "lower end of the support" at R1 l.300 and l.552 (R2 l.300 and l.568), which the judge listed as not ruled.
- The four NITPICK rulings (F3 on $B$, A5, A9, N6): no action.
- No label was upgraded. The check list of `merged.tex` §8 is unchanged except item 7 (X1(f)).

## 6. What was and was not verified by the merger

- Verified by reading: W16 l.571–705 in full and the lemma proofs at the lines the paragraph cites; the paper at `4257cdc` through `git show`. A text search of the W16 source for $\tau$ was run.
- Not re-derived: the proofs of T-11 `lem:den`, `lem:local` and of Theorem 1 (support condition). They stay EXISTING, used as proved.
- No interpreter was run. `paper/` was not edited. Nothing was committed or pushed. Only `rounds/R2/merged.tex`, `merged.pdf` and this file were written.

## 7. Pre-council corrections (after the statement sweep, `sweep.md`)

Scope: the three must-fix items of `sweep.md` §7, and nothing else. Both corrections are inside the fix-introduced X1 paragraph. No ruled text, no statement and no proof step is touched. `merged.tex` still has 603 lines and `merged.pdf` 17 pages; the 23 hunks against R1 and the line ranges of §3 are unchanged (the two edits are inside R2 l.390–404).

| Finding | `merged.tex` line | Before | After |
|---|---|---|---|
| **F2** | 403, last sentence(s) of "Where $\tau$ enters the proof" | "A text search of the W16 source finds no other occurrence of $\tau$." This was false: $\tau$ also occurs at W16 l.84–201, 238, 261–262, 302, 576, 581, 728–741 and 761–792. I introduced the error when I shortened the sentence in the merge. | "A text search of the W16 source returns $\tau$ at the lines cited in (i)–(iv) and, besides those, only in the model, the assumptions and the statement (l.84–201), in definitions (l.238, l.261–262, l.302), in the reduction and the mixture (l.576, l.581), in the properness proof (l.728–741) and in the proof of the check-loss lemma (l.761–792). These are definitions or the derivations behind (i)–(iv), and none of them gives a threshold." |
| **F1** | 402, "The constants" | one citation, "(W16 Table, l.619–629)", for all eleven constants | W16 l.323, 336, 356, 397, 477 for $C_{\rm sb}$, $C_{bv}$, $C_{\rm int}$, $c_F$, $c_{\rm op}$; "$C_1=\max\{\overline f^\circ/2,1/L^\circ\}$ (W16 l.498)"; the table for $C_D$, $B$, $C_1'$, $A$, $M_1$. The dependence claims are the same as before. |
| **Record** | this file, §2 and §4 | four merge-own wording items | six: F1 and F2 added as items 5 and 6; §4 item 2 now says six |

**The line list in the new F2 sentence**, against a text search of W16 at `f2be79b` (37 lines contain $\tau$): l.84, 90, 92, 94, 131, 141, 201 (model, assumptions, statement); l.238, 261, 262, 302 (definitions); l.287, 309, 311, 721, 777, 790, 792, 1175, 1190, 1306 (cited in (i)–(iv)); l.576, 581 (reduction, mixture); l.728, 731, 737, 741 (properness proof); l.761, 766–768, 772–774, 779, 784, 786 (proof of the check-loss lemma, besides the cited l.777, 790, 792).

**Not touched, by instruction.** F3 (the judge's "only through" list at l.389 names three ways, the paragraph four) and F4 (l.467 and l.598 say "confirmed by the three R1 council reviews and by the R1 judge", while the header says nothing has been reviewed) are the judge's exact wording and go to the council. The sweep's nit (the Chebyshev step named in item (ii) is at W16 l.663, which is cited under item (i)) is also left as it is.

Nothing was committed or pushed. No interpreter was run.
