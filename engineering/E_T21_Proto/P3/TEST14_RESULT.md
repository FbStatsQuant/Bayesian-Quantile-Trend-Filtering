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

## H02 rerun (accept–reject reference): PASS

- **What changed:** test 14(b, c) now uses Astra-H's exact accept–reject reference instead of IS (H02; register §7, 8255184). It was implemented in commit 1faca4d; the sampler code is still b1dc6ea's.
  - The new sampler file has sha256 `209e012a6182794d3b92f3557b0db77ca0731482640dbf37d85c90720d661535`.
  - The kernel `prox_admm_metric.cpp` carries the H01 fix (73256b9, sha256 `ce4cf22c…`).
  - The run used a fresh snapshot, `code_h01/`.
- **Job:** NOTS 3051907, node bb2u14c1. Exit 0. TotalCPU 297 s = 0.083 core-h, under the 0.1 core-h budget.
- **Reference:**
  - (λ, b) come from the jointly floored prior, and the k = 0 differences are iid Laplace(λ).
  - In (b), θ₁ comes from its Gaussian factor; in (c), σ ~ IG(a_σ + n − 1, b_σ) and θ₁ = y₁ − ALD(σ, τ). Acceptance uses the remaining kernels, each bounded by 1.
  - Each reference has 2.1e5–2.4e5 iid draws, with acceptance 0.03–0.06. The reference standard errors are therefore sd/√N.
  - The chains, the chain seeds, part (a) and the WRONG controls are unchanged.
- **Verdict: PASS.**
  - **Correct variants:**
    - (a) KS p ≥ 0.32;
    - (b) max |z| ≤ 2.43, at E λ, free regime, block + ASIS;
    - (c) max |z| ≤ 2.14.
  - **Binding regime, every WRONG control fails:**
    - (b) untruncated: z 93, min λ/ℓ 0.05;
    - (b) ASIS unfloored: z 56, min λ/ℓ 0.07;
    - (b) truncate λ | b: E λ z 39.8, E b z 37.4;
    - (c) ASIS unfloored: z 90, min λ/ℓ 0.05.
  - **Free regime:** every variant passes, as it should.
  - The (b) "WRONG ASIS unfloored" line in the free regime equals the "block + ASIS" line exactly, as expected: the slice step never reached the floor.

### Log (verbatim)

```
== test 14 (E-T21 P3): two-level Gamma, floor on the JOINT law -- prior-only Gibbs vs truncated Beta; (theta, lambda, b) Gibbs + ASIS vs an exact accept-reject reference; sampler (p3) vs accept-reject ==
   (a) prior only, binding ell = 3.14: correct                    | min lambda / ell 1.0000 | KS p = 0.973 (n = 19800 thinned)
   (a) prior only, binding ell = 3.14: WRONG untruncated lambda   | min lambda / ell 0.0090 | KS p = 0 (n = 19800 thinned)
   (a) prior only, binding ell = 3.14: WRONG truncate lambda | b  | min lambda / ell 1.0000 | KS p = 1.17e-277 (n = 19800 thinned)
   (a) prior only, free    ell = 0.00314: correct                    | min lambda / ell 1.7094 | KS p = 0.321 (n = 19800 thinned)
   (a) prior only, free    ell = 0.00314: WRONG untruncated lambda   | min lambda / ell 8.9576 | KS p = 0.497 (n = 19800 thinned)
   (a) prior only, free    ell = 0.00314: WRONG truncate lambda | b  | min lambda / ell 2.8679 | KS p = 0.555 (n = 19800 thinned)
   (b) binding ell = 2.661 | unfloored P(lambda < ell) = 0.5 | accept-reject: 240015 iid draws, acceptance 0.060 | reference E lambda 5.2084 (se 0.0064), E b 0.7263 (se 0.0006)
   (b) binding block only                 | min lambda / ell 1.0000 | at-floor share 0.011 | max |mean z| 0.64 | max |sd z| 1.12 | E lambda 5.2446 vs 5.2084 (z 1.17) | E b 0.7232 vs 0.7263 (z 1.54)
   (b) binding ASIS only                  | min lambda / ell 1.0000 | at-floor share 0.012 | max |mean z| 1.29 | max |sd z| 1.15 | E lambda 5.2389 vs 5.2084 (z 1.28) | E b 0.7227 vs 0.7263 (z 1.86)
   (b) binding block + ASIS               | min lambda / ell 1.0000 | at-floor share 0.011 | max |mean z| 1.74 | max |sd z| 0.72 | E lambda 5.1929 vs 5.2084 (z 0.83) | E b 0.7252 vs 0.7263 (z 0.60)
   (b) binding WRONG untruncated lambda   | min lambda / ell 0.0536 | at-floor share 0.071 | max |mean z| 24.50 | max |sd z| 32.23 | E lambda 3298216597.1006 vs 5.2084 (z 5.86) | E b 0.4538 vs 0.7263 (z 93.24)
   (b) binding WRONG ASIS unfloored       | min lambda / ell 0.0660 | at-floor share 0.279 | max |mean z| 33.38 | max |sd z| 54.42 | E lambda 4.2120 vs 5.2084 (z 55.99) | E b 0.8088 vs 0.7263 (z 44.64)
   (b) binding WRONG truncate lambda | b  | min lambda / ell 1.0000 | at-floor share 0.016 | max |mean z| 4.71 | max |sd z| 6.31 | E lambda 4.4641 vs 5.2084 (z 39.77) | E b 0.9837 vs 0.7263 (z 37.43)
   (b) free    ell = 0.002661 | unfloored P(lambda < ell) = 0 | accept-reject: 233987 iid draws, acceptance 0.039 | reference E lambda 3.4262 (se 0.0059), E b 0.8942 (se 0.0008)
   (b) free    block only                 | min lambda / ell 49.4188 | at-floor share 0.000 | max |mean z| 1.33 | max |sd z| 1.61 | E lambda 3.4496 vs 3.4262 (z 0.81) | E b 0.8922 vs 0.8942 (z 0.66)
   (b) free    ASIS only                  | min lambda / ell 27.5710 | at-floor share 0.000 | max |mean z| 1.52 | max |sd z| 1.40 | E lambda 3.4364 vs 3.4262 (z 0.48) | E b 0.8933 vs 0.8942 (z 0.34)
   (b) free    block + ASIS               | min lambda / ell 42.2292 | at-floor share 0.000 | max |mean z| 0.21 | max |sd z| 0.71 | E lambda 3.3840 vs 3.4262 (z 2.43) | E b 0.8982 vs 0.8942 (z 1.74)
   (b) free    WRONG untruncated lambda   | min lambda / ell 28.0598 | at-floor share 0.000 | max |mean z| 1.18 | max |sd z| 1.64 | E lambda 3.4548 vs 3.4262 (z 1.60) | E b 0.8902 vs 0.8942 (z 1.74)
   (b) free    WRONG ASIS unfloored       | min lambda / ell 42.2292 | at-floor share 0.000 | max |mean z| 0.21 | max |sd z| 0.71 | E lambda 3.3840 vs 3.4262 (z 2.43) | E b 0.8982 vs 0.8942 (z 1.74)
   (b) free    WRONG truncate lambda | b  | min lambda / ell 16.0960 | at-floor share 0.000 | max |mean z| 1.14 | max |sd z| 1.12 | E lambda 3.4147 vs 3.4262 (z 0.64) | E b 0.8945 vs 0.8942 (z 0.16)
   (c) gibbs_pmala_aug(hyper = "p3"), n = 4, binding ell = 2.319 (unfloored P(lambda < ell) 0.5): correct              | accept-reject 208884 iid, acceptance 0.042 | acc 0.95 | min lambda / ell 1.0000 | at-floor 0.012 | max |mean z| 2.14 | max |sd z| 0.38 | E lambda 4.5543 vs 4.5547 (z 0.04) | E b 0.7703 vs 0.7713 (z 0.75) | E sigma 0.3650 vs 0.3650 (z 0.06)
   (c) gibbs_pmala_aug(hyper = "p3"), n = 4, binding ell = 2.319 (unfloored P(lambda < ell) 0.5): WRONG ASIS unfloored | accept-reject 208884 iid, acceptance 0.042 | acc 0.96 | min lambda / ell 0.0478 | at-floor 0.271 | max |mean z| 63.62 | max |sd z| 62.45 | E lambda 3.6948 vs 4.5547 (z 90.25) | E b 0.8484 vs 0.7713 (z 63.03) | E sigma 0.3758 vs 0.3650 (z 15.10)
   (c) gibbs_pmala_aug(hyper = "p3"), n = 4, free    ell = 0.002319 (unfloored P(lambda < ell) 0): correct              | accept-reject 224021 iid, acceptance 0.032 | acc 0.95 | min lambda / ell 27.5247 | at-floor 0.000 | max |mean z| 1.41 | max |sd z| 0.72 | E lambda 3.0083 vs 3.0063 (z 0.20) | E b 0.9303 vs 0.9297 (z 0.37) | E sigma 0.3652 vs 0.3653 (z 0.28)
test 14 passed
```
