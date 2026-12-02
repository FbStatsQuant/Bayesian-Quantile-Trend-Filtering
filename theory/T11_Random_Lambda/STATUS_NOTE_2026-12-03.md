# T-11 Theory · status note for HQ (Thu 2026-12-03 evening CT), for Felipe's Fri 12-04 update · PRE-REVIEW

Everything below is PRE-REVIEW. No round has been clean yet (T12): never write "reviewed clean". The quoted wordings are the ones HQ has already adopted; this note collects them in one place.

## 1. The theorem (WRITEUP 52474ba; `HEADLINE_STATEMENT_TENTATIVE.md`)

- **Headline:** thm:A / cor:A1 with prop:P12.
  - **Setting:** a fixed working scale σ₀, Assumptions A and B on the noise only, and V* ≤ V̄.
  - **Prior conditions:** L1 (proper, data-free), the floor λ ≥ κn^{r−1/2}, and mass at the floor order.
  - **Conclusion:** the posterior contracts at the rate of the paper's Theorem 1, n^{−5/6} at k = 2.
  - **Priors:** P1 (floored Gamma) and P2 (floored Gamma with rate b₀n^{−r}) meet the conditions.
  - **Learned σ:** the same rate holds under the moment condition (M) (cor:A1L).
- **Onset (adopted):** "The headline rate is asymptotic: with the constants of the proof, at the plan's κ = 10⁻⁴ it applies only from about n ≈ 2.5×10⁹ with σ fixed (n ≈ 10¹⁶ with σ learned), and the same step gives the paper's own Theorem 1 an onset of n ≈ 2.4×10⁴ at c = 1; these constants are proof artefacts, sufficient but not optimised, so the theorem says nothing quantitative at the paper's sample sizes and −5/6 is the asymptotic slope of an upper bound."
- **P2's faster rows are CONDITIONAL.** HQ ruling 3, as amended: they need "a fixed σ₀ above about 0.32 (Gaussian) or 0.46 (mixed-normal) at the median". **Only the −5/6 headline describes the algorithm as run.**
- **Meng Q2:** saturation beyond order r is **not proved**. Only the upper bound n^{−2r/(2r+1)} is proved.
- **VS under exact ALD:** VS lies in the Sobolev class, so its benchmark is −6/7, like S's.
- **New after R2 (lem:grow(c), PROVED, pre-review):** under exact ALD the unfloored growing-shape Gamma does not adapt below the floor-order rate, polynomial truths included.

## 2. Review cycle

- **R1:** 8 substantiated (7 fixes).
- **R2:** "17 substantiated (11 distinct fixes), 0 fatal; not clean".
- **R3:** "3 substantiated (minor, wording), 0 fatal; not clean; R4 pending". The three are five sentences in all, and no proof, displayed statement or label is touched.
- **R4:** the adviser pass is under way (owner rule R4: two blind proposals, Sol, unification). Then round R4. It adds no new statements, so R4 can be clean.
- **Candidate result, not yet in the text (HQ decision pending):** the unfloored growing-shape Gamma with σ **sampled** would get the Theorem 1 rate on the paper's three designs (R3 claim A2; the judge checked it step by step). It needs a full proof and a blind round, and bears on G1/G2 and T21.

## 3. Empirical (all directional, small pilots)

- **n = 4000 framing (HQ wording):** the VS n = 4000 cell is a diagnostic at the paper's settings, not a published result; the paper's simulations are n = 500. It shows the published sampler would understate uncertainty at large n. The only large-n result in the paper is SPod (n = 8640), which is held. The n = 500 interior results are close to clean (D2).
- **λ against n (V-e), body:** "In first runs (one seed per cell, n = 250–2000), the posterior λ of the very smooth signal VS grows roughly like n^{2.5}/V up to n = 1000 and bends at n = 2000, while that of S grows like about n^{0.8}. The n^{2.5} behaviour is a pre-asymptotic regime for very smooth signals; under the paper's Gamma prior the asymptotic growth is at most linear (prop:cap)."
  - Footnote: the step slopes are 2.35, 2.29, 1.29. The overall fit is 2.0 (95% CI 1.2–2.8), which mixes the two regimes. S: 95% CI 0.57–1.06. With one seed, the CIs measure curvature, not seed variation.
- **DET against learned λ (adopted):** "…the deterministic rule with the default constant (c = 1) over-smooths by about three orders of magnitude, while the learned priors choose λ within about an order of magnitude of the oracle penalty n^{2.5}/V (within about 5×, mostly 2–3× above it, for P2 and beta-prime) without being told V; with its constant tuned using the true roughness V (oracle information), the deterministic rule reaches the learned priors' error; P2 and the beta-prime prior, which do not use V, match it (P2 slightly better on S in all three paired reps), while the fixed Gamma falls short on S; on VS the learned priors' pointwise 95% bands cover a little below nominal (0.87–0.92, against 0.95 for the oracle rule) — directional evidence on T3 from a small pilot (3 reps, n = 250 and 1000), not a theorem at these n."
- **S gap (adopted):** "on S, priors with a weaker rate constraint (P2, beta-prime) reached λ near the oracle and about 3× lower error than the fixed Gamma, in a small pilot; consistent with theory's direction, not covered by a theorem at these n."
- **F.3 (adopted):** "In a small pilot (3 reps, n = 250 and 1000), under exactly specified ALD noise the learned scale recovers the true σ in every cell, as the well-specified theorem predicts."

## 4. Sampler (Engineering with Theory)

- **Kernel tests:** the final suite (tests 1–12, job 3038003) passed. Theory's sign-offs are final for the cap fix, P1/P2, beta-prime and the σ/λ-fixed switches. P4 stays gated.
- **New exact moves:** M1 (roughness amplitude at fixed λ) and M2 (amplitude with λ collapsed) are built. Test 13 passed and Theory signed off M2 for G/P1/P2 and M1 for fixed-λ runs. Nothing goes to production before E1 and HQ's ruling.
- **Large n (VS n = 4000; one chain each):**
  - The frozen step-size default is safe (D0b).
  - The larger interweaving subspace made λ/roughness mixing about 10× worse (D0), so it is dropped.
  - Learning λ costs nothing in θ mixing (D1 against D0b).
  - The binding large-n problem is per-coordinate θ mixing, about 20× slower at n = 4000 than at n = 1000.
  - D3 is running. It tests whether line draws matched to the effective dimension K(λ) = nλ^{−1/r} (line_q ≈ 120) fix it. The verdict will be given in ESS and in ESS per core-hour.
- **Possible Friday line:** "a first attempt to speed up the slow λ/roughness direction at n = 4000 made it about 10× worse and was dropped; the frozen step size is safe at n = 4000, and the remaining large-n bottleneck (per-coordinate mixing) is being tested with a zero-build change."

## 5. Next

- **R4:** the adviser pass, then Sol, unification and round R4.
- **D3:** read it, then bring the narrowed E1 to HQ: M1 on the fixed-λ arms; M2 against the current kernel with q ∈ {poly, fixed}; n_prop dropped.
- **Candidate results:** HQ to decide on A2–A4.
- **T21** (natural prior) is not started.
- **Compute:** about 20.3 of 21.5 core-h worst case, by Engineering's ledger, including D3.
