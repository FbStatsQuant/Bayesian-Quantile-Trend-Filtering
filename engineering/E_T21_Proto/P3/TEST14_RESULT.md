# E-T21 P3: test 14 result (gate G2, for Theory sign-off)

- **Code under test:** `hyper = "p3"` in `P3/sampler/Individual_Sampler_PMALA_Augmented_p3.R`, commit **b1dc6ea**, sha256 `6c588d59b8c8f3722eafc19570659d42a4e1eb14b2a13ff1dc3344bc529b97cb`.
  - The diff against the shared sampler at 9f2476f (sha256 `2d179ae9…fa63`) has three code lines: `hier <- hyper %in% c("gamma_rate", "p3")`, `flr <- hyper %in% c("p1", "p2", "p3")`, and `stopifnot(!identical(hyper, "p3") || rough != "m2")`. The rest is comments, `test_p3()`, and its call in `run_tests()`.
  - The Engineering head approved the diff.
- **Job:** NOTS 3051497 (`p3_check.slurm tests`, run by `p3_tests.R`), node bb2u16c1, 2026-12-03. Exit 0. Test 11 (`test_floor`) also passed in the same job, 136 s.
- **Law tested** (WRITEUP tab:sampler row P3, remark (ii)): p(b, λ) ∝ b^{a+α−1} e^{−b(β+λ)} λ^{a−1} 1{λ ≥ ℓ}.
  - b | λ ~ Gamma(a + α, β + λ).
  - λ | b, θ ~ Gamma(a + m, b + U), truncated to [ℓ, ∞).
  - ASIS holds b, on η ≥ log ℓ.
- **Three parts:**
  - **(a) prior only.** λ/(β + λ) against Beta(a, α) truncated to [ℓ/(β + ℓ), 1], by KS. (a, α, β) = (2, 3, 5).
  - **(b) (θ, λ, b) Gibbs + ASIS.** n = 4, k = 0, fixed (z, σ). The reference is importance sampling: θ ~ N(r, 1/a), b ~ Gamma(a + α, β), weight (b + U)^{−(a+m)} Q(a + m, (b + U)ℓ). (a, α, β) = (2, 5, 5).
  - **(c) the sampler itself.** `gibbs_pmala_aug(hyper = "p3")`, σ learned under IG(5, 2), against an IS reference.
- **Two regimes:**
  - **binding:** ℓ = the median of λ under the unfloored law, so P(λ < ℓ) = 0.5;
  - **free:** ℓ at 1e-3 of that, so P(λ < ℓ) ≈ 2e-13.
- **WRONG controls:**
  1. λ drawn untruncated;
  2. ASIS ignoring the floor;
  3. the "truncate λ | b" law. It is drawn exactly, by independence MH from Gamma(a + α, β + λ) with acceptance Q(a, bℓ)/Q(a, b′ℓ).
- **Pass criteria:**
  - Correct variants: max |z| < 4 and no draw below ℓ; in (a), KS p > 1e-3.
  - WRONG variants in the binding regime: max |z| > 8, or a draw below ℓ; in (a), KS p < 1e-6.
  - In the free regime the three laws coincide, so the WRONG variants must also pass there. That shows their failure in the binding regime is the floor's doing.
- **Verdict: PASS.**
  - Correct variants: (a) KS p ≥ 0.32; (b) max |z| ≤ 2.12; (c) max |z| ≤ 0.94.
  - Binding regime, every WRONG control fails:
    - (a) untruncated: KS p = 0; truncate λ | b: KS p = 1e-277.
    - (b) untruncated: z 36, min λ/ℓ 0.07; ASIS unfloored: z 38; truncate λ | b: E b z 26.3.
    - (c) ASIS unfloored: z 33, min λ/ℓ 0.04.
  - Free regime: every variant passes.
  - Note: in (b), the WRONG untruncated chain's E λ ≈ 3e9. Once λ leaves the support the chain wanders; it is a control and fails as intended.

## Log (verbatim)

```
== test 14 (E-T21 P3): two-level Gamma, floor on the JOINT law -- prior-only Gibbs vs truncated Beta; (theta, lambda, b) Gibbs + ASIS vs IS; sampler (p3) vs IS ==
   (a) prior only, binding ell = 3.14: correct                    | min lambda / ell 1.0000 | KS p = 0.973 (n = 19800 thinned)
   (a) prior only, binding ell = 3.14: WRONG untruncated lambda   | min lambda / ell 0.0090 | KS p = 0 (n = 19800 thinned)
   (a) prior only, binding ell = 3.14: WRONG truncate lambda | b  | min lambda / ell 1.0000 | KS p = 1.17e-277 (n = 19800 thinned)
   (a) prior only, free    ell = 0.00314: correct                    | min lambda / ell 1.7094 | KS p = 0.321 (n = 19800 thinned)
   (a) prior only, free    ell = 0.00314: WRONG untruncated lambda   | min lambda / ell 8.9576 | KS p = 0.497 (n = 19800 thinned)
   (a) prior only, free    ell = 0.00314: WRONG truncate lambda | b  | min lambda / ell 2.8679 | KS p = 0.555 (n = 19800 thinned)
   (b) binding ell = 2.638 | untruncated P(lambda < ell) = 0.5 | reference E lambda 5.0273 (se 0.1042), E b 0.7349 (se 0.0075), IS ESS 3116
   (b) binding block only                 | min lambda / ell 1.0000 | at-floor share 0.011 | max |mean z| 0.93 | max |sd z| 0.94 | E lambda 5.1775 vs 5.0273 (z 1.40) | E b 0.7276 vs 0.7349 (z 0.94)
   (b) binding ASIS only                  | min lambda / ell 1.0000 | at-floor share 0.012 | max |mean z| 1.95 | max |sd z| 1.12 | E lambda 5.1964 vs 5.0273 (z 1.60) | E b 0.7248 vs 0.7349 (z 1.32)
   (b) binding block + ASIS               | min lambda / ell 1.0000 | at-floor share 0.011 | max |mean z| 1.21 | max |sd z| 1.57 | E lambda 5.1545 vs 5.0273 (z 1.20) | E b 0.7296 vs 0.7349 (z 0.68)
   (b) binding WRONG untruncated lambda   | min lambda / ell 0.0665 | at-floor share 0.070 | max |mean z| 16.81 | max |sd z| 24.78 | E lambda 3224806549.7294 vs 5.0273 (z 6.17) | E b 0.4501 vs 0.7349 (z 36.26)
   (b) binding WRONG ASIS unfloored       | min lambda / ell 0.0843 | at-floor share 0.279 | max |mean z| 24.39 | max |sd z| 38.14 | E lambda 4.1485 vs 5.0273 (z 8.33) | E b 0.8126 vs 0.7349 (z 10.18)
   (b) binding WRONG truncate lambda | b  | min lambda / ell 1.0000 | at-floor share 0.017 | max |mean z| 3.22 | max |sd z| 5.26 | E lambda 4.4733 vs 5.0273 (z 5.26) | E b 0.9820 vs 0.7349 (z 26.31)
   (b) free    ell = 0.002638 | untruncated P(lambda < ell) = 2.08e-13 | reference E lambda 3.3323 (se 0.0660), E b 0.8993 (se 0.0053), IS ESS 11670
   (b) free    block only                 | min lambda / ell 49.8439 | at-floor share 0.000 | max |mean z| 1.17 | max |sd z| 2.12 | E lambda 3.4496 vs 3.3323 (z 1.63) | E b 0.8922 vs 0.8993 (z 1.19)
   (b) free    ASIS only                  | min lambda / ell 34.6732 | at-floor share 0.000 | max |mean z| 0.97 | max |sd z| 1.10 | E lambda 3.4505 vs 3.3323 (z 1.71) | E b 0.8900 vs 0.8993 (z 1.64)
   (b) free    block + ASIS               | min lambda / ell 42.5925 | at-floor share 0.000 | max |mean z| 0.81 | max |sd z| 0.50 | E lambda 3.3840 vs 3.3323 (z 0.76) | E b 0.8982 vs 0.8993 (z 0.20)
   (b) free    WRONG untruncated lambda   | min lambda / ell 28.3012 | at-floor share 0.000 | max |mean z| 1.71 | max |sd z| 1.84 | E lambda 3.4548 vs 3.3323 (z 1.80) | E b 0.8902 vs 0.8993 (z 1.61)
   (b) free    WRONG ASIS unfloored       | min lambda / ell 42.5925 | at-floor share 0.000 | max |mean z| 0.81 | max |sd z| 0.50 | E lambda 3.3840 vs 3.3323 (z 0.76) | E b 0.8982 vs 0.8993 (z 0.20)
   (b) free    WRONG truncate lambda | b  | min lambda / ell 16.2345 | at-floor share 0.000 | max |mean z| 1.14 | max |sd z| 0.85 | E lambda 3.4147 vs 3.3323 (z 1.21) | E b 0.8945 vs 0.8993 (z 0.83)
   (c) gibbs_pmala_aug(hyper = "p3"), n = 4, binding ell = 2.336 (P untrunc < ell 0.5): correct              | IS ESS 1667 | acc 0.95 | min lambda / ell 1.0000 | at-floor 0.012 | max |mean z| 0.66 | max |sd z| 0.67 | E lambda 4.5737 vs 4.5019 (z 0.60) | E b 0.7701 vs 0.7732 (z 0.35) | E sigma 0.3658 vs 0.3650 (z 0.94)
   (c) gibbs_pmala_aug(hyper = "p3"), n = 4, binding ell = 2.336 (P untrunc < ell 0.5): WRONG ASIS unfloored | IS ESS 1667 | acc 0.96 | min lambda / ell 0.0431 | at-floor 0.273 | max |mean z| 22.12 | max |sd z| 32.87 | E lambda 3.7059 vs 4.5019 (z 6.64) | E b 0.8489 vs 0.7732 (z 8.56) | E sigma 0.3769 vs 0.3650 (z 13.53)
   (c) gibbs_pmala_aug(hyper = "p3"), n = 4, free    ell = 0.002336 (P untrunc < ell 2.62e-13): correct              | IS ESS 6198 | acc 0.95 | min lambda / ell 18.7359 | at-floor 0.000 | max |mean z| 0.83 | max |sd z| 0.85 | E lambda 3.0109 vs 2.9788 (z 0.42) | E b 0.9287 vs 0.9321 (z 0.52) | E sigma 0.3648 vs 0.3649 (z 0.17)
test 14 passed
```
