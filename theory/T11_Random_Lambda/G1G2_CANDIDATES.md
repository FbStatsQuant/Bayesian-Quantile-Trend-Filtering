# T-11: candidate priors for the project goal G1/G2 (Theory head's reading)

**Status:** PRE-REVIEW. Written 2026-12-02 ~22:15Z by the Theory head for HQ's λ-prior recommendation. The goal is in `hq/OWNER_RULES.md` §0:
- **G1:** a contraction theorem under conditions on the λ prior, plus a specific prior, close to the current Gamma structure, proved to meet those conditions.
- **G2:** a computationally useful sampler, with σ learned.

**What this file is.** A reading of results already in `WRITEUP.tex` (82b7bb0, with the R0 and HQ-audit corrections). Its claim table and sampler table (`tab:sampler`, lines 860–876) give the prior names P1–P4 and B0–B1. Rows marked *head's reading* apply a proved proposition to a new prior. They are not in the WRITEUP. The advisers confirm or correct them in the required "G1/G2 candidate prior" section of their R1 proposals (ADVISER_BRIEF §9).

**What is under review.** Every cited result is pre-review. cor:A1L, thm:V1, prop:C, prop:D, prop:fg and prop:tlg are in the R1 core subset now under blind review. The κ calibration is provisional, because the stored λ values may be a mixing artefact (ROUND_LOG, HQ correction).

**Notation.** r = k + 1; the floor is ℓ_n = κ·n^{r−1/2}; λ is the raw penalty. "(M)" is the moment condition sup E|y − θ*|^{1+1/(2r)} < ∞, which holds for all of the paper's noise designs. "A/B" is the paper's noise assumption. Every row is for **one quantile level**. Every guarantee assumes **V\* ≤ V̄ at the working k**, exactly as Theorem 1 does (HQ audit N1).

## The table

| # | Prior | Hyperparameter constraint | L-conditions met | σ learned: what is proved | Sampler structure |
|---|---|---|---|---|---|
| 1 | **Gamma(a0, b0), current** | none (fixed a0, b0) | L1. L2 fails at every scale. L3 fails. | **Exact ALD:** contraction at the slow rate (b0/n)^{1/(r+1)} = n^{−1/4} at k = 2, PROVED and exact (prop:fg). **A/B:** nothing positive. Inconsistent on some A/B law at fixed σ, because it has mass near constants (prop:C(b)). | current: conjugate Gamma |
| 2 | **P1 = Gamma(a0, b0) truncated to λ ≥ κn^{r−1/2}** (the current prior plus a floor) | any fixed a0, b0, κ > 0 | L1, L3, and the floor-order window (the mass above κ′n^{r−1/2} is ≤ e^{−b0(κ′−κ)n^{r−1/2}}) | **A/B + (M): the Theorem 1 rate n^{−(2k+1)/(2k+2)}, PROVED (cor:A1L).** No adaptation, because the prior concentrates at the floor order (prop:B). | **truncated Gamma, an exact draw**: λ \| θ ~ Gamma(a0+m, b0+‖Dθ‖₁) on [ℓ_n, ∞). One line of code differs from the current sampler. |
| 3 | **P2 = Gamma(a0, b0·n^{−r}) truncated to λ ≥ κn^{r−1/2}** (Large-Prior-style n-scaled rate, plus a floor) | rate b_n = b0·n^{−r}; any fixed a0, b0, κ | L1, L3, the floor-order window, and the upper adaptive windows (polynomial log cost) | **A/B + (M): the Theorem 1 rate, PROVED (cor:A1L).** Adaptive rows with σ learned: **OPEN** (L4a′ fails for a polynomial tail). At fixed σ: adaptive rows CONDITIONAL on (L4b). **Exact ALD:** the rows above the floor (the Theorem 1 row and the Sobolev row) via thm:V1, per R0 F16. | **truncated Gamma, an exact draw** with b_n = b0·n^{−r} |
| 4 | Gamma(a0, b0·n^{−r}), **no floor** | rate b_n = b0·n^{−r} | L1, L2 at every row (sheet v2, table). L3 fails. | **Exact ALD: adaptive rates on every row, PROVED (thm:V1).** **A/B:** inconsistent on some law at fixed σ. Its mass on [c, 2c] is ≍ n^{−ra} = e^{−o(n)}, so prop:C(b) applies (*head's reading*). | conjugate Gamma (current code with b0 → b0·n^{−r}) |
| 5 | **Gamma(a_n, b_n), growing shape, no floor** (Large-Prior style, e.g. a_n ≍ n, mean ≍ cn^{r−1/2}) | a_n → ∞, a_n/b_n ≍ n^{r−1/2} | L1. L2 at the Theorem 1 row only, since the prior is near a point mass. L3 fails. | **Exact ALD:** the Theorem 1 rate via thm:V1 on that row (*head's reading*). No adaptation. **A/B:** uniform consistency fails. prop:C(c) shows that any prior with positive mass on (0, a_r·log n] is not uniformly consistent on the median class with n-dependent laws, and this prior has such mass. Single-law consistency is not excluded by C(b), because its mass near constants is e^{−ω(n)} (*head's reading*). | conjugate Gamma |
| 6 | Gamma(a_n, b_n) truncated at the floor | as row 5, plus the floor | L1, L3, the floor-order window | **A/B + (M): the Theorem 1 rate, PROVED (cor:A1L)**, as P1 (*head's reading*: cor:A1L's proof uses only L1, L3 and the floor-order window). | truncated Gamma, an exact draw |
| 7 | **B0 = beta-prime** (two-level Gamma), no floor | any fixed (a, α, β) | L1, L2 at every row (prop:tlg). L3 fails. | **Exact ALD: adaptive on every row, PROVED (thm:V1).** **A/B:** inconsistent on some law (prop:C, prop:D). | conjugate, plus one conjugate block b \| λ |
| 8 | **P3 = beta-prime truncated at the floor** (on the joint density) | any fixed (a, α, β), κ | L1, L3, windows (prop:tlg) | **A/B + (M): the Theorem 1 rate, PROVED (cor:A1L).** Adaptive rows with σ learned: OPEN (O2). | truncated Gamma, an exact draw, plus the b block |
| 9 | **P4 = Gamma on K(λ) = nλ^{−1/r}**, truncated at the floor | v fixed. Rate fixed, above a noise-dependent threshold; or growing β_n ≤ log n | L1–L4a′ | **A/B + (M): adaptive rows, PROVED (thm:AL, cor:A2L)**, with the HQ-audit caveats. The fixed rate needs a noise-dependent threshold. The growing-rate onset is vacuous at practical n (N4). | not conjugate: an exact ARS draw (HQ: meets samplability). Never run. |

## Reading against G1/G2

- **G1 is met at the Theorem 1 rate by the current prior plus a floor.** Take row 2 (P1) or row 3 (P2). Each is a specific prior that is one truncation away from the sampler as it runs today. By cor:A1L it meets the conditions of a σ-learned contraction theorem under A/B + (M). All of this is pre-review; cor:A1L is in R1.
  - The hyperparameter constraint is the floor λ ≥ κn^{r−1/2}. Here κ is any fixed constant, but it plays the role of Theorem 1's c (N2). P2 adds the Large-Prior-style rate b0·n^{−r}.
  - The floor is not optional under A/B. prop:C(c) shows that uniform consistency at fixed σ forces zero mass on (0, a_r·log n], and prop:C(b)/prop:D give laws on which unfloored priors fail.
- **Adaptivity, as a bonus.**
  - **With σ learned under A/B:** only P4 has it, and it is ARS-based and never run. For P2 and P3 it is OPEN.
  - **Under exact ALD:** every unfloored prior meeting L2 adapts (rows 4 and 7). This includes the n-scaled Gamma (row 4), which is conjugate and the closest to the current code.
- **G2.** P1, P2 and P3 change the λ draw only to a truncated Gamma, which is an exact inverse-CDF draw with no tuning. σ stays learned with its IG conditional, and θ stays on P-MALA.
  - The open practical question is mixing at large λ, and whether a floor binds at the paper's n: see the E-21 plan (`ENG_THEORY_PLAN.md`) and the cap diagnostic.

## Theory's recommendation to HQ (pending the R1 rulings)

**For G1 now, P2: Gamma(a0, b0·n^{−r}) truncated at κn^{r−1/2}.**
- It is the closest to the current sampler that carries a proved σ-learned A/B theorem (the Theorem 1 rate). It is n-scaled in the Large-Prior style.
- Unfloored, it adapts under exact ALD.
- Its σ-learned A/B adaptive rows are the natural next theorem (O2).

**P1 (the current prior plus a floor) is the minimal-change fallback.** It has the same rate guarantee but no adaptation.

**P4 stays the only proved route to A/B adaptation with σ learned.** It stays gated.

Rows 4–6 and the P2 choice are the head's reading, and the advisers confirm them in the R1 proposals.

## Update 2026-12-03 (Felipe, OWNER_RULES §0, c9c43d5): the headline is the implemented prior

The headline is now the theorem for a prior that is implemented and runs: **cor:A1L for P2/P1**, σ learned. P4 (AL/A2L) moves to a secondary section, "for priors not implemented". Each claim is paired with its empirical check from `ENG_THEORY_PLAN.md` §F. Every status is **pending** until Engineering reports.

| Claim (label, status) | Prior / arm | Empirical check (ENG_THEORY_PLAN) | Predicted slope | Status |
|---|---|---|---|---|
| cor:A1L, PROVED (pre-review): the Theorem 1 rate with σ learned, under A/B + (M) | P2, P1 (and P3) | V-a: VS and S, paper noise (Gaussian, mixed-normal, Beta) | ≈ −5/6 | pending (P1 and P2 being implemented; first pilot to be costed) |
| Paper Theorem 1, AUDITED and Lean-verified: fixed λ = c·n^{2.5} and fixed σ | DET | V-b: VS and S | ≈ −5/6, no steeper | pending |
| thm:V1, PROVED (exact ALD): beta-prime adapts, σ contracts | BP | F.3: VS and S, exact ALD noise | VS ≈ −5/6; S ≈ −6/7 | pending (24-fit pilot) |
| prop:fg, PROVED (exact ALD): the current Gamma is slow | G | F.3: S is informative; VS is not | flattens toward −1/4 | pending |
| cor:A2L, PROVED (pre-review; not implemented) | P4 | V-c | S ≈ −6/7 × β_n | gated: not implemented, not run |
| prop:B, PROVED: a deterministic λ cannot exploit smoothness | DET against adaptive priors | none | −0.833 against −0.857 on VS/S is not separable | **proof only** (owner rule E0) |
| prop:C, prop:D, prop:B1: FALSE claims, with proved counterexamples | — | none | — | **theory only** (owner rule E0) |
| O2, OPEN: the paper's configuration (no floor, σ learned, paper noise) | G, BP | V-d | none proved | evidence only, pending |

## CORRECTION 2026-12-03 (Felipe, OWNER_RULES §0, a2ea5b1): the Large Prior template. This supersedes the σ-learned headline above.

The headline theorem may and should hold **σ FIXED**, as the Large Prior paper does with σ known and a deterministic τ_n. A learned-σ theorem is not required for the headline.

**Headline (pre-review).** thm:A and cor:A1 at fixed σ₀, under **A/B alone, with no moment condition**, for the specific priors **P1** (Gamma(a0, b0) floored at κn^{r−1/2}) and **P2** (Gamma(a0, b0·n^{−r}) floored). Both get the Theorem 1 rate.
- Adaptive rows at fixed σ, as labelled by R1: CONDITIONAL on (L4b), σ₀f̲ > τ(1−τ), for P2 and P3; PROVED via (L4a) for P4, which is not implemented.
- P1 adds nothing beyond the Theorem 1 rate (prop:B).
- With a conservative (large) fixed σ₀, (L4b) is a checkable inequality given f̲ (HQ audit, Adviser F §2.3). For the paper's designs, f̲ comes from Table 7 as corrected; those values are estimates, see `theory/T07_Bayes_Thm3/TABLE7_MARGINS_FIX.md`.

**The algorithm.** The Gibbs sampler with σ sampled (IG), θ on P-MALA with the cap fix, and λ by the truncated-Gamma draw plus the floored ASIS move, all from the same prior family. The deviations, stated as in Large Prior §3:
- σ is sampled, while the theorem fixes it. cor:A1L covers learned σ under (M) at the Theorem 1 rate, as a supporting result.
- κ is chosen in practice.
- Diminishing step-size adaptation applies, unless frozen (C1′).
- MCMC approximation.

**Secondary.** thm:AL, cor:A2L, P4, (M) and the "oracle-free" corollary.

**Pairing with checks (ENG_THEORY_PLAN §F).**
- **V-a** (P1/P2 with σ sampled, on VS/S, slope ≈ −5/6) is the practical-implementation check of the headline. Its theorem link at learned σ is cor:A1L.
- **V-b** (DET at fixed σ) checks Theorem 1.
- A fixed-σ P2 arm on VS/S would check thm:A/cor:A1 directly. Proposed to Engineering as optional (V-a′).

Every status is pending until Engineering reports.
