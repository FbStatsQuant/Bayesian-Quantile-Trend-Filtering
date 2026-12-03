# P4 test 9, floor-binding row: code reading (AUDIT.md §3.3)

Engineering, 2026-12-03. This note comes from reading the code only. Nothing was rerun.

**Code read:**
- `test_p4()` (b), `p4_lambda_step` and `rtgamma_lower` in `engineering/E21_Hier_Lambda/sampler/Individual_Sampler_PMALA_Augmented.R`;
- final suite log, job 3038003, test 9.

**The row in question.** `kernel floor binds correct | ell 3.16e+05 | acc 0.99 | KS p = 0.0082`. The WRONG control in the same regime gets KS p = 0.87.

## Is the kernel correct? Yes.

- **`p4_lambda_step`.** It is an independence MH step:
  - the proposal is Gamma(m − v/r, S) truncated to [ℓ, ∞);
  - the target is that density times w(λ) = exp(−β n λ^{−1/r}) on the same support.
  
  The MH log-ratio is therefore log w(λ′) − log w(λ), and the code computes exactly that. It is exact and needs no tuning.
- **`rtgamma_lower` in this regime.** The shape is 996.67 and the mode is (sh − 1)/S ≈ 1.0e5, which lies below ℓ = 3.16e5. That sends the code to the tangent-envelope branch:
  - envelope: an exponential with rate s = S − (sh − 1)/ℓ;
  - acceptance: exp((sh − 1) log(x/ℓ) − (sh − 1)(x − ℓ)/ℓ), which is ≤ 1 because log is concave.
  
  This is the exact log-tangent envelope of x^{sh−1} e^{−Sx} at ℓ, so the sampler is exact.

## Why the row is weak

- **The test has no power here.** At S = m/1e5 = 0.00997 the target lies within about 1/(ℓ s) ≈ 4.6e-4 of log ℓ. Over that range log w changes by only (β n / r) λ^{−1/r} × 4.6e-4 ≈ 33.8 × 4.6e-4 ≈ 0.016. The test's own comment says so ("w varies ~1.6%"). The correct kernel and the WRONG kernel (unweighted proposal) are therefore almost the same law, so KS on 2,900 thinned draws cannot separate them. That is why the code asserts the WRONG failure only for the floor-free case.
- **p = 0.0082 is most likely chance.**
  - The draws are close to i.i.d. (acceptance 0.99, thinned by 20).
  - The reference CDF is a 200,001-point trapezoid on a window 0.01 wide in η, which is about 21 target scales.
  - The same reference gives the WRONG chain p = 0.87, and that chain's law differs from the target by more than the correct chain's could if the kernel were right.
  - Under the null, p ≤ 0.0082 happens about once in 120 runs.
  
  The row passes the suite's threshold (p > 1e-3). It is not evidence of a defect, but it does not validate the floor-binding regime either.

## Recommendation

**Not blocking.** The P2 prototype does not use P4, and with the headline-only ruling the P4 campaign stays gated.

Before any P4 run where the floor can bind, replace this row with one that has power. Suggested design:
- Set S = (m − v/r − 1)/ℓ. The truncated proposal then has its mode exactly at the floor, with a relative width of about m^{−1/2} ≈ 3%.
- log w then varies by about 1 nat across the target, so the WRONG control must fail.
- Assert that the correct kernel passes and the WRONG kernel fails, over 3 seeds and with M = 2×10⁵.

Cost: test 9 alone runs in minutes on one core, under 0.05 core-h. Per E2 it would come to HQ as a quote with the P4 prototype; it is not requested now.
