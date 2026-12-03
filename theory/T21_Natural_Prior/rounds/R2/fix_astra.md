# T21 Round 2 · Astra fix record

Line numbers refer to `fix_astra.tex`. Shared lines carry more than one ruling. The R1 source and its unification record remain the historical baseline.

| Fix | Lines changed in `fix_astra.tex` | What changed | New statements added |
|---|---|---|---|
| X1 | 192 | Allowed any nonnegative null envelope in Definition 3. All previously displayed probability bounds now qualify at every index. | — |
| X2 | 82, 489, 498, 594 | Defined the log-uniform law and draw by a point mass at the floor for the missing early indices, including the raw-coordinate application. | — |
| X3 | 278 | Specified the prior dependence of the onset through κ, κ′, B₁, n₁ and nₛ. Its dependence on H is through nₛ. | — |
| X4 | 84, 524, 533–538, 572 | Set the ramp-Pareto default to α = 1. Gave both branch kernels, integral weights, truncated-Gamma cases, scalar fallback, and the almost-sure qualification on U. | — |
| X5 | 83, 355, 377–378, 504–508, 515–517, 519, 521, 574, 618 | Used option (a). Distinguished the frozen Chernoff bounds from the lower estimate, derived the minimal-onset lower bound at fixed positive C_R, and corrected both Gamma examples and the conditional G-L comparison. | **NEW, PROVED, PRE-REVIEW** — for fixed 0 < x < 1 the Gamma left tail lies between cₓa⁻¹ᐟ² exp(−aψ(x)) and exp(−aψ(x)). At half the mean, −log pₙ = aₙψ(½) + O(log aₙ). For item 5, the minimal onset is at least exp(H/ψ(½) − 1 − o(1)) as H grows. |
| X6 | 575, 580 | Restricted negative-control row 9 to the median and made the interval endpoint strict. | — |
| X7 | 73, 690 | Separated the all-quantile posterior spread bound from median-only sub-floor necessity on the sheet and in the closing list. | — |
| X8 | 401 | Specified the median, unit scale, zero truth and margins (1, ¼, ¼) in the uniform-consistency implication. | — |
| X9 | 91, 550, 565–576 | Separated D4 tuning-free and natural verdicts for rows 1–7 on the sheet and in the verification table. Marked naturality unassessed for the Laplace witness. | — |
| X10 | 63, 96, 182, 186, 189, 353, 625 | Added the fixed-H prior test, identified the unit-scale inputs to D₀, and recorded the polynomial factor discarded in Step 5. | **NEW, PROVED, PRE-REVIEW** — Lemma 2(f). Part (c) implies (−log pₙ − Hn)/dₙ → ∞, which implies Λ3S(H) with C_R = 1/e for each fixed D₀. |
| X11 | 73, 96, 257, 433, 441–442, 627, 689 | Applied Theorem I at half the prescribed floor, then Theorem II(ii) to the full-support variant at that lower floor. Reserved OPEN for intermediate orders or a converse quantified over analysis floors. | **FALSE, NEW, PRE-REVIEW** — total mass below a prescribed floor must decay for headline trend contraction. **NEW, PROVED, PRE-REVIEW** — the two-point counterexample works uniformly over A/B, and adding weight exp(−n²) on Exp(1) gives a floor-free counterexample on each fixed tail class. |
| X12 | 91, 96, 355, 357–360, 574, 626 | Named the analysis floor in the exponent and the row-8 verdict. Exhibited both boundary outcomes and proved the movable-floor result using the same Gamma prior. | **NEW, PROVED, PRE-REVIEW** — the fixed-floor test passes for H < b(κ), fails for H > b(κ), and can go either way at equality. A linear-shape Gamma covers every fixed finite H by II(i) with H-dependent constants. |
| X13 | 91, 196, 353, 377–378, 688 | Defined H by exceedance of realised average loss in scale units, distinguished this from a mean bound, and corrected the direction of the scale comparison. | — |
| X14 | 257 | Cited the denominator step of eq:evcomp for the constant-window evidence bound and the restricted expectation in the proof of lem:under(ii). Sharpness just below the floor remains OPEN. | — |
| X15 | 486, 594 | Distinguished the new P4 window from the target 4ℓₙ and window [2ℓₙ, 4ℓₙ] in frozen rem:kappaV, including its side condition and cor:A2L hypotheses. | — |
| X16 | 610–612 | Used the exact P3 window mass and monotonicity. At B₁ = 1 the onset is below 40 for β = 1 and between 150 and 200 for β = 1000. Recorded the judge’s raw (1, 1, 1000) default. | — |
| X17 | 462, 672–677 | Tagged the exact P2 default mass NEW and added the five omitted provenance rows E1–E5 with their proposers. | — |
| X18 | 93, 584, 590, 595–596, 603–604, 687 | Restored all cor:A1L hypotheses, recorded the Q1/Q5 rulings and the data-free unit convention, and replaced the convexity objection with the explicit calculation. | **NEW, unchecked sketch, PRE-REVIEW** — absorbing tᵐ in the scale weight gives a convex integrand and the endpoint bound. **OPEN** — learned-ψ contraction still needs scale localization and a common denominator. Learned σ with a soft floor also remains OPEN. |
