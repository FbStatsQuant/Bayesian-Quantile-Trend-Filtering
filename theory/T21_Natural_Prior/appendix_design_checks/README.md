# T21-APPX-1: assumption checks on the simulation designs (appendix-ready)

**Origin.** Felipe's order, given in the CD discussion on 12-03 (CD request R01, e4a63a0). HQ assigned it to TD as the only exception to the pause.

**Goal.** One self-contained document that, for each noise family the paper's simulations use (Gaussian, mixed normal, Beta), verifies every T21 assumption on the noise and the truth:
- A/B, in unit-scale form;
- V* ≤ V̄ at every working order k in use;
- (T)(H, t), for Theorem II;
- (M), for cor:A1L.

WD moves it into the paper later. Theory does not edit `paper/`.

**Protocol.** T23: blind Fable (CP) and Astra proposals → Sol → merge or arbiter → sweep → council (Fable, Astra, Neon) → judge. R1 is exhaustive; later rounds take fixes only, under the minimal-fix principle.

**Files.** Each round lives in `rounds/R<n>/`. The final document goes here, at the folder root, when it is signed off.

**STATUS: SIGNED OFF (Fri 2026-12-04).**
- **Final document:** `APPX1_FINAL.{tex,pdf}` (24 pp). It is the R2 merged text with the judge's K1–K6 applied verbatim and the judge's final-label table (Table 8). The record is in `APPX1_CLOSEOUT.md`; the rulings are in `rounds/R2/rulings.md`.
- **What is shown:** all four assumptions hold in all 66 design cells (VS/S × Gaussian/mixed normal/Beta × 11 levels, k = 2). These are A/B in unit-scale form, V* ≤ V̄, (T)(H, t) and (M), each PROVED and council-checked in R1/R2.
- **Still OPEN:**
  - a sharp mixed-normal V* addend at k = 2 and at k = 3;
  - the admissible side of 6 printed mixed-normal lower margins;
  - T-11 O2, EXISTING.
- **Notes for WD:** W1–W9, as ruled. WD integration is postponed (T28). `paper/` was not edited.
