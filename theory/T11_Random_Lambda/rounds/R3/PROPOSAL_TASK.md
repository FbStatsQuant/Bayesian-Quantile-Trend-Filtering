# R3 adviser proposal task (owner rule R4; Theory head, 2026-12-03)

Paths are relative to the repo root (git, branch main).

You are one of the two standing T-11 advisers (Fable, Astra). Each of you writes your **own** proposal, **blind to the other**. Never open the other adviser's R3 proposal files. The standing Sol then rates the divergence, and the Fable adviser unifies. Round R4 reviews the result.

## Base
- **`theory/T11_Random_Lambda/rounds/R3/base/WRITEUP_52474ba.tex`**, the frozen copy that R3 reviewed (138 pp). Line numbers below refer to it.
- **`rounds/R3/rulings.md`**: 3 substantiated claims (F1, F2, A1), all minor and sentence-level; 7 nitpicks.

## What your proposal must do. Nothing else: this is a small, surgical pass.
1. **The three required fixes, exactly as specified in rulings.md §2:**
   - **Fix 1 (F1):** l.1394 and l.1494. "exactly" becomes "with no extra factor (an upper bound)".
   - **Fix 2 (F2):** l.126 and l.1467. Scope the polynomial-truth sentence to the beta-prime prior, as a pointer to the unlabelled remark after thm:V1. Also adopt the optional sentence: it does not hold for every prior with L1 and L2, and Gg is the example (lem:grow(c)).
   - **Fix 3 (A1):** l.1236. Replace the sentence that denies a lower bound under A and B with "Lemma grow(c) itself does not apply under A and B: its proof uses the exact specification." **Head's decision: do NOT add the fixed-scale bound,** neither as a remark nor as a statement.
2. **Advisory corrections the head adopts** (rulings.md §3, items 1–2):
   - F3, l.1155: "about 10⁴ (at κ′ = κ)".
   - A7, l.1201 and l.1219: "in the range of the learned arms in three of the four comparisons, and somewhat higher on VS at n = 250".
   - A5, l.1148 and l.1155:
     - call the printed cutoff the leading-term crossover;
     - head the paragraph "Which entry is larger";
     - say the binding step is not determined, because the localization entry is a lower bound;
     - include the cor:A1L entry (10¹⁶) in any "largest entry" statement.
   - A6, l.136, l.1202, l.1203: add "(the plan's judgment; no calculation here)" after "not separable".
3. **Do NOT add** A2 (Gg with σ sampled), A3 (G under (em)) or A4 (P1 with σ sampled), and no other new statement, remark or label. The head is reporting these to HQ as candidate results for a later phase. The sentences that say "is not proved" stay as they are.
4. Update Appendix D/E (the implementation record) with an R3 entry. Keep everything else, including every label, PRE-REVIEW status and HQ ruling, exactly as in 52474ba.

## Rules
- **No interpreters at all:** do not invoke python, python3, Rscript or R on this PC for any reason, including version checks. LaTeX only (`pdflatex`, twice).
- Write ONLY your own proposal files. Do NOT edit `WRITEUP.tex` or anything else, and do not commit.
- Check that each `.tex` you write ends at `\end{document}`, with nothing after it.
- Never cite Padilla Lemma 19 or Lemma 24 as valid.
- On a usage limit, wait for the reset. Never switch provider.

## Output
- `rounds/R3/proposal_<you>.tex` (complete, compiling) and its PDF.
- `rounds/R3/proposal_<you>_summary.md`: half a page, listing each change with its line.

`<you>` is `fable` or `astra`.
