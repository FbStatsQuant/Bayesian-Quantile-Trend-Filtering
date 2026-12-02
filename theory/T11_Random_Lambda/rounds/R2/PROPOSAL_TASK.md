# R2 adviser proposal task (owner rule R4; Theory head, 2026-12-03)

Paths are relative to the repo root (git, branch main).

You are one of the two standing T-11 advisers (Fable, Astra). Each of you writes your **own** full proposal, **blind to the other**. Never open the other adviser's R2 proposal files under `rounds/R2/`. The standing Sol 6.2 then rates how far the two proposals diverge, and one proposal is unified from both. Round R3 reviews the unified text.

## Base
- **`theory/T11_Random_Lambda/rounds/R2/base/WRITEUP_671e0c6.tex`**, the frozen copy that R2 reviewed (124 pp). Work from this file. The live `WRITEUP.tex` is the same text plus the head's three-place test-12 fix, which is already in 671e0c6.
- **`rounds/R2/rulings.md`**: the standing judge's R2 rulings. 17 substantiated claims make **11 distinct fixes**; there is 1 nitpick and none already known. Line numbers refer to the frozen copy.
- **The three R2 reviews** (`rounds/R2/review_{fable,neon,astra}.md`), for detail.

## What your proposal must do

1. **Make every fix in rulings.md §2 (Fixes 1–11)**, as specified there. The head's decisions on the points the judge left open:
   - **Fix 1 (headline onset in κ):** write it in all the places the judge lists: sec:vss "Summary for the headline" with the arithmetic; one sentence each in the Summary ("What the user supplies", "Empirical checks"); one sentence in the headline section; (D2) with "nothing is relaxed" removed; l.742; tab:pairing rows 1–3. Say plainly that the constants are proof artefacts, sufficient and not optimised. Say that the same localization step gives the paper's own Theorem 1 an onset of n ≳ 2.4×10⁴ at c = 1, σ₀ = 0.15, so this is not a defect peculiar to a prior on λ. The head has checked the localization arithmetic (2.5×10⁹ for V-a′; 2.4×10⁴ for DET at c = 1).
   - **Fix 3 (VS in the Sobolev class):** the judge's estimate ‖f‴‖₂ ≈ 1.95×10⁴ for VS is unreviewed. Use it only if you confirm it by hand, and show the arithmetic. Otherwise write "B_S for VS is not computed here".
   - **Fix 8 (calibration is a lower threshold):** apply it everywhere it occurs. This rewords HQ ruling 3, and the head will tell HQ. The ruling's conclusion stands: only the −5/6 headline (with cor:A1L) describes the algorithm as run.
   - **Fix 10 (Gg lower bound under exact ALD): ADD IT as a new part (c) of lem:grow, with its full proof.** Build it on the judge's verified sketch in rulings.md (denominator by lem:grow(a) + lem:evid; numerator split at 2ρ_n using lem:grow(b) and lem:contrast). Label it PROVED (pre-review), new after R2. Then restate the G1/G2 table rows and l.996 and l.1136 accordingly: under exact ALD, Gg with a_n/n^{1/(2r)} → ∞ does not adapt below the floor-order rate, polynomials included. Under A and B nothing changes.
   - **Fix 11 (saturation not proved):** also adopt the optional note (n^{−p} for every p < 1 at polynomial truths), but only as a remark that points to the proof steps the judge cites. It is not a new numbered statement.
   - **Advisory Ne3 (§3, note 1):** adopt the corrected clause at l.2296.
2. **The head's own fixes:**
   - **H2:** prior-check table, row 5 (Gamma(n, 0.01), l.883). Replace "a window that contains 100n in its interior" by "a window [c₋n, c₊n] with c₋ ≤ 100 ≤ c₊ (endpoints included: at an endpoint the mass tends to ½; otherwise it is e^{−Θ(n)}, which is below e^{−B√n})".
   - **H3:** the final suite (job 3038003) PASSED. In (Qb), tab:pairing and App. C, drop every "conditional on job 3038003". The kernel sign-offs for P1/P2, the BP b-block and the σ/λ-fixed switches are now final. P4 stays gated.
3. **Status updates, empirical, quoted only.** Quote from `ENG_THEORY_PLAN.md` §E, label each item as directional, and add no new claim.
   - **The first pilot has run:** the Gaussian cells and F.3. In tab:pairing, the slope statuses stay "pending (no slope verdict from two n)".
   - **DET at c = 1 over-smooths at these n:** d2 is flat, about 0.15. A DET-oracle arm (c = 1/V per signal) has been added. Row 3 status: "c = 1 run (over-smooths; no rate information at these n); oracle-c arm running".
   - **F.3:** σ̃ = σ* in every cell (consistent with thm:V1; 3 reps).
   - **λ-vs-n (V-e, one seed per cell, n = 250–2000):** VS's λ̃ tracks n^{5/2}/V, about 2.3–2.9×, up to n = 1000 and bends at n = 2000. S's λ̃ tracks (n/b₀)^{3/4}, about 0.74–0.93×. Put this in sec:stored as a factual quote. Keep "the stored values are under re-examination" and the prop:cap scope note: asymptotic, no finite-n slope. **No n^{2.5} correction** (the HQ ruling stands).
4. **Keep in force:**
   - every HQ ruling (one quantile level; "partly true" for Meng; "a deterministic λ is not proved to …");
   - HQ ruling 3's conclusion;
   - every label not touched by a fix;
   - the structure of 671e0c6.

**Scope.** No new positive claims beyond Fix 10's lem:grow(c) and what the fixes require. Labels must be honest. Everything stays PRE-REVIEW.

## Rules
- **No interpreters at all:** do not invoke python, python3, Rscript or R on this PC for any reason, including version checks. LaTeX only (`pdflatex`, twice).
- Write ONLY your own proposal files, listed below. Do NOT edit `WRITEUP.tex`, `THEOREM_SHEET_v2.tex` or anything else, and do not commit.
- Before you finish, check that each `.tex` you wrote ends at `\end{document}`, with nothing after it.
- Never cite Padilla Lemma 19 or Lemma 24 as valid.
- On a usage limit, wait for the reset. Never switch provider.

## Output
- `rounds/R2/proposal_<you>.tex`: your full proposed WRITEUP, a complete document that compiles. Also its PDF.
- `rounds/R2/proposal_<you>_summary.md`: a change summary of at most one page. It covers Fixes 1–11 and H2/H3 (each with its location and how it was done), the new lem:grow(c), every label you changed, and every statement you changed together with the reason.

`<you>` is `fable` or `astra`.

Finish your final message with the summary's headline points.
