# E-21 · Hierarchical prior on λ (pilot; branch `e21-hier-lambda`)

Requested by Felipe via HQ on 2026-12-01. Theory T-11 (`theory/T11_Random_Lambda/drafts/A2_astra.pdf`, Claims 6, 7, 7b): a fixed rate b0 caps λ near (n/b0)^{r/(r+1)}; a Gamma prior on the rate is claimed to adapt. Nothing here changes the paper's defaults or main code. The sampler change lives on this branch until Felipe decides.

## Step 1 · Sampler change (individual sampler)
`method/individual/Individual_Sampler_PMALA_Augmented.R`, new argument `hyper` (script global `hyper_lambda`):
- `"fixed"` (default): λ ~ Gamma(a0, b0), as before.
- `"gamma_rate"`: λ | b ~ Gamma(a0, b), b ~ Gamma(h_alpha, h_beta). The sweep is otherwise unchanged (θ P-MALA, z, σ, warm-up, hold). There are no new MH steps:
  - Block 3: λ | θ, b ~ Gamma(a0 + m, b + ‖Dθ‖₁), the existing draw with b0 replaced by the current b.
  - Block 3b (ASIS): the slice target is log f(η) = (a0 + q − k − 1) η − **b** e^η − ‖e^η Dp + λ Dv‖₁ − Σ a (θ(η) − r)²/2. The current b enters only through the λ-prior term −b e^η. The θ-rescaling, held subspace and Jacobian are untouched.
  - Block 3c (new conjugate draw): b | λ ~ Gamma(h_alpha + a0, h_beta + λ). It is held together with λ during the warm-start hold.
  - Trace `fit$b`; the start is `b_init` (default b0).
- Theory's arms: default (a0, α, β) = (1, 1, 1000), so E[b] = 1e-3 centred on the current Gamma(1, 1e-3); alternative (1, 1, 1). For the joint sampler later, β = 100.

Checks (Owls, R 4.6.0):
1. **Byte-identity:** with `hyper = "fixed"` the branch reproduces main's θ, λ and σ draws exactly. Setup: n = 300, VS/Normal, 1,500 sweeps, ASIS auto; [e21_identity_check.R](e21_identity_check.R). Fixed mode makes no extra RNG calls.
2. **Unit test 7** (added to `run_tests`):
   (a) Prior-only (λ, b) Gibbs: λ/(β + λ) ~ Beta(a, α), KS p = 0.48.
   (b) n = 3 (θ, λ, b) Gibbs with P-MALA + conjugate λ + ASIS at the current b + b draw, against exact grid integration (λ in closed form, b on a log grid). Every |z| < 2.4. The same chain with the ASIS prior at a fixed wrong rate fails decisively (|z| up to 1,326), so the ASIS step must use the current b.
   The full suite, 13 tests, passes.
3. Smoke test, n = 300 VS/Normal, 1,500 sweeps: the hierarchical arms run at the same cost as fixed (8.8 s against 8.7 s).
