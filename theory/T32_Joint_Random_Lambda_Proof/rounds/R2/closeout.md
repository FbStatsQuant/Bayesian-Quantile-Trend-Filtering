# T32 close-out — change log

**Author:** a fresh Fable 5.2 on Claude Personal (close-out author; wrote none of the R1 or R2 documents).
**Task:** `rounds/R2/CLOSEOUT_TASK.md`. **Input:** `rounds/R2/merged.tex` (603 lines, 17 pp). **Fixes:** `rounds/R2/rulings.md`.
**Output:** `FINAL.tex` (648 lines), `FINAL.pdf` (20 pages), with `FINAL.aux`, `FINAL.log`, `FINAL.out`.
**Rules kept:** no interpreter was run (pdflatex and read-only shell tools only); nothing was committed or pushed; the only files written in the repo are those above and this file.

"l.N" is a line of `FINAL.tex` unless it says "merged".

## 1. Result of the checks

| Check | Result |
|---|---|
| Diff of `FINAL.tex` against `merged.tex` | 20 lines changed in place, and one block of 45 lines inserted after merged l.511 (l.512–556). Nothing else differs. |
| Line alignment | l.1–511 of `FINAL.tex` are at the same line numbers as in `merged.tex`. From merged l.512 on, `FINAL.tex` line = merged line + 45. |
| pdflatex | Compiles with no error. The final log has no LaTeX warning and no undefined or multiply defined reference. It has 6 underfull-hbox messages (l.84, l.99–100, and four in the constants table); `merged.tex` gives the same ones, plus one at its l.212. |
| Passes | On the first build the `.aux` file was stable only after the **third** pass (the second pass still reported "Label(s) may have changed"). After the last edit it was run three more times, and the `.aux` file was identical every time. |
| Label numbers | I compiled `merged.tex` in a scratch folder outside the repo and compared the two `.aux` files. All 50 labels of `merged.tex` have the same number in `FINAL.tex` (equations (1)–(20), Lemmas 1–11 with Proposition 3 and Remarks 4, 12, 13, Sections 1–8, check-list items 1–9). The only difference is the new label `cor:raw`, whose number is "R". |
| Pages | 20 (the judge's 18 was for Y1–Y4 and H1 alone; H2, H3 and H4 add the rest). |
| "PRE" | The string `PRE` no longer occurs in `FINAL.tex`. |

## 2. Items and line ranges

### J — the judge's fixes (rulings.md §3), replacement text verbatim

| Fix | `FINAL.tex` | merged | What |
|---|---|---|---|
| Y1 | l.389 | l.389 | The "enters only through" sentence is replaced by the four-ways sentence. The sentences before and after it stay (but see H4 for one word pair in the last sentence of this line). |
| Y2(a) | l.403 | l.403 | "a threshold or a constant" → "a threshold or a constant that depends on $\tau$". |
| Y2(b) | l.403 | l.403 | Item (ii) replaced. Items (i), (iii), (iv) and the text-search sentence are unchanged. |
| Y3(a) | l.467 | l.467 | "It was confirmed by … the R1 judge." → the "Record of Round 1" sentences. |
| Y3(b) | l.643 | l.598 | Check-list item 7: everything after "The source statement does not say." replaced. |
| Y4 | l.617 | l.572 | "then depends on $\Lambda$" → "can then depend on $\Lambda$". |

### H1 — provenance note

- l.416 (status line of Lemma 10, `lem:cond`) and l.428 (status line of Lemma 11, `lem:gap`): appended, before the closing brace, "The source proof was removed from the paper in W17 (commit `1fef7e3`); the statement and proof here are complete as written."
- No mathematics changed.
- This is the wording of `CLOSEOUT_TASK.md`. It differs from the judge's wording (rulings.md §4, "Text") only by the parenthesis "(commit `1fef7e3`)".

### H2 — Corollary R (`cor:raw`), Theorem J in raw coordinates

| Part | `FINAL.tex` |
|---|---|
| Environment definition (own counter, printed "R") | l.19, appended to the line that defines `thmJ` |
| Comment line | l.512 |
| **Statement of `cor:raw`** | **l.513–539** |
| Status line (tag from H4) | l.540 |
| Proof | l.541–553 |
| Remark on equal scales (an unnumbered paragraph) | l.555 |
| Summary pointer to `cor:raw` as the paper-facing statement | l.92, appended at the end of the "Result" paragraph |
| Title "T32: final (close-out of Round 2)" | l.66 |

Content, as ordered:
- **Setting.** One law $G_n$ for the raw penalty of every level, independent across levels, satisfying the paper's ($\Lambda0$), ($\Lambda1$) and support condition with the paper's $(\kappa,\kappa',B_1,n_1)$ on the raw scale; scales $\sigma_{0j}$ that may differ; A and B at every level and $V^*_j\le\bar V$.
- **Conclusion.** The bound of Theorem J, at the unit-scale constants $\kappa_T=\kappa\min_j\sigma_{0j}$, $\kappa_j'=\sigma_{0j}\kappa'$, $B_{1j}=B_1$, $n_{1j}=n_1$.
- **Constants.** $M=\max_j\max\{\sigma_{0j},\sigma_{0j}^2\}M_{I,j}$; $C=\sum_j\{2C_{I,j}+c_{S,j}\}$, free of the $\tau_j$ and depending on $J$; $n_0$ by (16) with item (iv), depending on the levels only through their smallest spacing.
- **Proof.** The change of variables $\lambda_j=\sigma_{0j}\lambda_{{\rm raw},j}$, then four checks: $\Lambda0$; the support condition at $\kappa_T$; $\Lambda1$ with $(\kappa_j',B_1,n_1)$, including $\kappa_j'\ge\kappa_T$; independence.
- **Remark.** With equal scales $\sigma_0$: $\kappa_T=\sigma_0\kappa$ and $\kappa_j'=\sigma_0\kappa'$, the unit-scale form of the paper's prior.

How it was fitted in without moving any number:
- The corollary has its own counter and is printed "Corollary R", so it does not take a number from the lemma counter (Remarks 12 and 13 keep their numbers).
- All its displays are unnumbered, so equations (18)–(20) and the references to them are unchanged.
- The remark is a `\paragraph`, not a numbered remark, for the same reason.
- It is placed after the proof of Theorem J (merged l.510), not between the statement and the proof.

### H3 — source note

- l.79: after "`appendix_theory.tex` was unchanged." the two ordered sentences are added ("W17 was later committed (`1fef7e3`); … Lemmas cond and gap are complete here (H1).").

### H4 — sign-off status labels

Review statement (verbatim, held in the macro `\REVD`):

| Place | `FINAL.tex` | merged | Edit |
|---|---|---|---|
| Macro | l.54 | l.54 | The definition of `\PRE` is replaced by the definition of `\REVD`. |
| Header | l.68 | l.68 | "· all labels PRE-REVIEW" removed; the review statement is a new line of the title block. |
| "Labels and tags" | l.75 | l.75 | "; all are PRE-REVIEW" → the review statement. ": nothing here has been reviewed" removed. One sentence added: Corollary R carries neither proposal tag. |
| Check-list intro | l.634 | l.589 | "Nothing in this note has been checked." → the review statement. |

Status tags (PRE-REVIEW removed) and labels (set to rulings.md §6):

| Result | `FINAL.tex` | Edit |
|---|---|---|
| Lemma 2 | l.212 | "NEW, PROVED, PRE-REVIEW" → "NEW, PROVED". |
| Proposition 3 | l.237 | The same. |
| Lemma 6 | l.316 | "this solved form is single-proposer (Fable)" → "this solved form is NEW arithmetic, checked in R1, and single-proposer (Fable)" (§6 row for Lemma 6). |
| Lemma 9 | l.355 | "both PROVED and PRE-REVIEW" → "both PROVED". |
| Theorem 1, remark on $\tau$ | l.389 | "a NEW remark" → "a NEW, PROVED remark" (§6 row for Theorem 1). |
| Onset clause, justification paragraph | l.391 | "(NEW, PRE-REVIEW; fix-introduced, X1)" → "(NEW, PROVED; fix-introduced, X1; checked in R2 by three reviewers and the judge)" (§6 row 2). |
| Theorem J | l.467 | "NEW, PROVED, PRE-REVIEW" → "NEW, PROVED"; added "Reviewed in R1 and R2: the bound, $M$, $C$ and $n_0$ by (16) stand as stated."; in the item (iv) sentence "is NEW" → "is NEW, PROVED" (§6 rows 1 and 2). |
| Corollary R | l.540 | New tag: "NEW, PROVED; added at close-out (HQ order); checked by the close-out checker only". |

Labels that already agreed with §6 and were not touched: Lemmas 1, 5, 7, 8, 10, 11 (apart from the H1 sentence), Remarks 4, 12 and 13. No label was set above the table.

## 3. Points for the checker

These are the places where I had to choose, because the task did not fix the wording.

1. **Name of the corollary.** The task gives the label `cor:raw` and no printed name. I chose "Corollary R" with its own counter, so that no existing number moves.
2. **H4 edits that are more than a deletion.** l.316, l.389, l.391 and l.467 each gain a few words so that the label matches rulings.md §6. They are listed above. If the head wants only deletions, these four are the lines to revert.
3. **The sentence added at l.75.** "A NEW claim carries one of two tags" would be false for Corollary R without it.
4. **The review statement and the tag of Corollary R name the close-out checker.** That check comes after this pass. The wording is the ordered wording; it becomes true when the checker has finished.
5. **Paper citations in Corollary R.** The note's "Paper" source is commit `4257cdc`, which predates `thm:contraction`. The status line of Corollary R and the remark therefore cite the paper at the current HEAD, `6430833`: `theory.tex` l.52–78 (conditions l.54–62, `eq:post-random` l.24–27) and `appendix_theory.tex` l.57–59 (`pf:sec:reduction`). The working copy of `paper/` is identical to that commit.
6. **Length of the proof.** The task says "about two lines". The proof is one paragraph and four short items (l.541–553), because it also states the change of variables that identifies the raw-coordinate posterior with (4).
7. **Unit-scale form (the remark).** The paper's own reduction (`appendix_theory.tex` l.59) states that the law of $\sigma_0\lambda$ satisfies the three conditions with $(\sigma_0\kappa,\sigma_0\kappa',B_1,n_1)$; the remark cites it.
8. **Left as they are**, because the task orders no change: the "What this note is" box (l.73), which still describes the R1 merge; the wording of the check-list items other than item 7; "lower end of the support" at l.300 and l.613.

## 4. What the mathematics of Corollary R rests on

Hand check, no computation:
- **Same posterior.** By (3), $w_j(\theta,\sigma_{0j}\lambda_{\rm raw};y)=\exp\{-\sigma_{0j}^{-1}\sum_i\rho_{\tau_j}(y_i-\theta_i)\}(\lambda_{\rm raw}/2)^m\exp\{-\lambda_{\rm raw}\|D\theta\|_1\}$. So the measure in the statement is (4) with $G_{n,j}$ the law of $\sigma_{0j}\lambda_{{\rm raw},j}$.
- **Support.** $\lambda_j\ge\sigma_{0j}\kappa n^{r-1/2}\ge\kappa_Tn^{r-1/2}$ almost surely.
- **Window.** $\kappa_T\le\sigma_{0j}\kappa$, so $[\kappa_T,\sigma_{0j}\kappa']n^{r-1/2}\supset\sigma_{0j}[\kappa,\kappa']n^{r-1/2}$, and its $G_{n,j}$-mass is at least $G_n([\kappa,\kappa']n^{r-1/2})\ge\exp(-B_1d_n)$ for $n\ge n_1$, with $d_n=n^{1/(2r)}=n^{1/(2k+2)}$. Also $\kappa_j'=\sigma_{0j}\kappa'\ge\sigma_{0j}\kappa\ge\kappa_T$.
- **Independence.** Each $\lambda_j$ is a function of $\lambda_{{\rm raw},j}$ alone.
- **Constants.** $c_{S,j}$ of (15) at $\kappa_j'=\sigma_{0j}\kappa'$ is $\frac5{16}(\sigma_{0j}\kappa')^{1/r}+64/(\sigma_{0j}\underline f)^2$.

No citation of Padilla Lemma 19 or Lemma 24 was added.
