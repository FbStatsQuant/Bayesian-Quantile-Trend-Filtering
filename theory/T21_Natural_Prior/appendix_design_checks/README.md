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
