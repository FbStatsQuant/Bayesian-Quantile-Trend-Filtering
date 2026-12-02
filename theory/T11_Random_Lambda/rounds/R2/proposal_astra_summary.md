# Astra R2 proposal · PRE-REVIEW

Full revision of the frozen 671e0c6 text. The headline remains an asymptotic upper bound. The sole new numbered result is part (c) of the existing growing-shape lemma.

| Fix | Location | Change and reason |
|---|---|---|
| 1 | Summary, headline, D2, P4 onset, VS/S, pairing 1–3 | Traced the denominator and localization thresholds through the scale change. At κ = 10⁻⁴ the sufficient localization onset is about 2.5×10⁹ for V-a′ and of order 10¹⁶ or higher for V-a. The same step gives about 2.4×10⁴ for DET at c = 1. These proof constants are unoptimised. |
| 2–3 | Pairing, sequencing, VS/S, Summary | Distinguished posterior-radius bounds, posterior spread and observed loss of the posterior mean. BP has the Sobolev benchmark −6/7 on both signals under exact ALD. P4 row (a) remains available on VS after onset. VS’s Sobolev radius is uncomputed. G’s −1/4 benchmark is asymptotic under exact ALD. |
| 4–5 | `cor:A2P4`, scale reduction and proof, `cor:A2` label | Raw P4 rate requires the factor σ₀^(−1/r). Row (b) has distinct sufficient and necessary cutoffs because the oracle radius contains bias. Row (c) retains its exact cutoff. |
| 6–8 | Order and emphasis, Summary, learned-scale contrast and necessity, HQ ruling 3 throughout | Restored P1/P2 as headline priors. Lower moment orders fail uniformly for the floor-order tail. Above floor order the target-specific remainder can suffice when (M) fails. Calibration requires exceeding the design-specific indicative threshold, 0.32 or 0.46 at the median. |
| 9–10 | G1/G2, gaps, candidate confirmations, `lem:grow(c)` | Large fixed scales satisfying (EM) cover Gn/B0 and the working rows of Gg. G fails L2. For exact ALD at known or IG scale, Gg with shape growing faster than n^(1/(2r)) has matching floor-order spread even at polynomials. The proof uses the evidence bound, a Gamma tail above twice the mean and disjoint contrasts below. Former (c,d) become (d,e). |
| 11 | Meng, Q2 and smoother truths | Removed the saturation inference from a Sobolev upper bound. An unnumbered polynomial-truth remark traces n^(−p), 0 < p < 1, to the approximation, small-ball and window steps. |
| H2, H3, Ne3 | Prior table row 5, Qb, pairing, Appendix C, numerator size restriction | Included either air-window endpoint (limiting mass ½). Recorded final suite 3038003 passing and final kernel sign-offs. P4 stays gated. Restored the margin factor in the bound derived from m₀x. |

**Labels.** New `lem:grow(c)` is PROVED, pre-review. The `cor:A2` and `cor:A2P4` label qualifications changed. The `prop:P12` and `cor:A1L` label prose clarifies onset and sufficiency. Existing verdicts stand.

**Engineering evidence.** Pairing and the stored-penalty section quote directional Gaussian, F.3 and V-e results. DET at c = 1 over-smooths on the grid. F.3 recovers the scale to reporting precision. Two sample sizes give no slope verdict, and the Gamma cap supplies no finite-sample slope.
