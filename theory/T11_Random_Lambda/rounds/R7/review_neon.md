# Round R7 Review — Standing Reviewer 2 (Neon)

- **Target:** `theory/T11_Random_Lambda/rounds/R7/base/WRITEUP_cf5d81e.tex` (frozen copy `cf5d81e`, 3,216 lines; PDF beside it)
- **Diff checked against:** `theory/T11_Random_Lambda/rounds/R6/base/WRITEUP_6cbcd46.tex`
- **Claims count:** 0 fatal, 0 major, 0 minor (**No claims**)

---

## Claims

**No claims.**

---

## Verification Summary

### 1. R6 Fixes 1–3 (`rounds/R6/rulings.md` §2) — Resolved
- **Fix 1 (`l. 826`):** The unswept second "In one sentence" in Section~\ref{sec:changes} is cleanly replaced by an explicit pointer to the qualified sentence at the end of "Meng's story" in the Summary (`l. 132`).
- **Fix 2 (`ll. 1468, 1470`):** Q2 now names the prior conditions in both no-floor items (`L1` and `L2` on the Sobolev row at `l. 1468`; `L1` and `L2` for the truth's row at `l. 1470`), distinguishes exact ALD (Theorem~\ref{thm:V1}, \PROVED) from A, B and `\eqref{eq:em}` at a fixed scale (Theorem~\ref{thm:V2p}, \COND), and restores *"Above a floor"* and the full range $(\log n)^2 \le x_n \le (2\kappa)^{-1/r}n^{1/(2r)}$ for the polynomial row (`l. 1468`).
- **Fix 3 (`ll. 1393, 1396`):** The table "Floor versus no floor" (`longtable`, `ll. 1388–1402`) now cleanly separates fixed-scale `(L4b)` (P2, P3) and `(L4a)` (P4) from learned-scale `(L4a')` (P4 only), marks the `(L4b)` route with $\sigma$ learned as \OPEN\ (`O2(i)`), notes the polynomial-truth exception of Corollary~\ref{cor:A1}(b), and explicitly states that P1 gets no faster posterior contraction at a fixed scale on the class of Theorem~1 (Proposition~\ref{prop:B}).

### 2. R6 §3 Sweep List, §4 Notes A1–A4, and All Other Changed Lines (`App. I`) — Verified
- **§3 Group A (`ll. 823, 1404, 1414, 1416, 1418, 1467, 1476, 2708, 2715`):** All eight sentences are resolved cleanly; in particular, `l. 1416` now gives the exact reasons why Proposition~\ref{prop:C} contradicts neither Theorem~\ref{thm:A} (L3 fails) nor Theorem~\ref{thm:V2p} (`\eqref{eq:em}` fails at $\sigma_0=1$ by Proposition~\ref{prop:em}(d)), and `l. 2715` no longer asserts necessity.
- **§3 Group B and §4 Notes A1–A4 (`ll. 94, 169, 277, 617, 1412`, etc.):** Verified against the displayed statements in both directions (no dropped hypothesis, no added hypothesis, no overstated necessity or exactness). No displayed statement was altered; note A2 stands cleanly as a reading convention at `l. 617` before Theorem~\ref{thm:V2p}.
- **All further sweep edits recorded in Appendix I (`ll. 3158–3203`):** Checked every changed line in the body and appendices (`ll. 61–62, 64, 100, 117, 127–128, 314, 318, 402, 519, 521, 594, 598, 731, 744, 748, 807–808, 820, 835, 886, 904, 919, 921–922, 935, 1034–1035, 1081, 1100, 1204, 1208, 1253–1254, 1287, 1381, 1394–1395, 1397, 1399, 1448, 1450, 1469, 1477, 1480, 1492, 1520, 2703, 2709–2710, 2713–2714, 2724, 2729, 2731, 2740, 2750, 2757, 2759, 2791, 2793, 2796, 2814, 2824, 2853, 2935, 3095, 3116`). Every edit agrees with its displayed statement.
- *(Non-claim editorial note on Appendix I only: in the changelog table at `l. 3156`, row `A4` describes the `l. 1411` edit as "The judge's two sentences on what `\eqref{eq:em}` asks of the noise", whereas the actual edit at `l. 1412` is on what the floor localization step `Lemma~\ref{lem:local}` uses. The body text at `l. 1412` is exact, so this is only a changelog-label typo and not a claim.)*

### 3. Whole-Document Check — Clean
- Verified all table captions (`ll. 281–1362`), all `\lab{...}` labels, and all occurrences of Madrid Padilla & Chatterjee Lemmas 19 and 24 (`ll. 83, 1497`, both explicit disavowals). No wrong step, dishonest label, overclaiming framing, or omitted hypothesis remains.

---

## Overall Verdict

R6 Fixes 1–3, the entire §3 Group A/B sweep, notes A1–A4, and all further sweep edits recorded in Appendix I are accurate and match their displayed statements in both directions, with no proof, displayed statement, or label kind altered.
A whole-document check of the summaries, tables, captions, labels, answers to Meng's questions, and open items found no remaining mathematical, scoping, or labelling defects.
The frozen write-up `WRITEUP_cf5d81e.tex` is clean (0 fatal, 0 major, 0 minor) and ready to close the review cycle.
