# T21: Theory sign-offs on Engineering prototypes (statement level)

This file records Theory's statement-level sign-offs on Engineering prototype code. Each one checks that the code's target law is the law the theorem covers. Theory runs no R; all checks are by reading.

## G2: P3 prototype, `hyper = "p3"` (ED request, Thu 2026-12-03). SIGNED OFF.

**Code.** `engineering/E_T21_Proto/P3/sampler/Individual_Sampler_PMALA_Augmented_p3.R` at b1dc6ea (sha256 6c588d59…). Test record: `engineering/E_T21_Proto/P3/TEST14_RESULT.md` (8611c25). Runner: `proto_p3_run.R`.

**The target, at frozen T-11 cf5d81e.** prop:tlg(b) defines it: λ | b ~ Gamma(a, b), b ~ Gamma(α, β), with the **joint** law conditioned on λ ≥ ℓ_n. The joint density is ∝ b^{a+α−1} e^{−b(β+λ)} λ^{a−1} 1{λ ≥ ℓ_n}.

**Head's check.**
1. **b | λ.** Under the joint floor, b | λ ∝ b^{a+α−1} e^{−b(β+λ)}, so b | λ ~ Gamma(a+α, β+λ). The floor indicator depends on λ only, so this conditional is unaffected by the floor. Code: `draw_b_hyper` (l.462) gives Gamma(h_alpha + a0, h_beta + λ), the unchanged Block 3c (l.696). ✓
2. **λ | b, θ.** It is ∝ λ^{a−1}e^{−bλ} · λ^{m}e^{−λ‖Dθ‖₁} · 1{λ ≥ ℓ_n}, which is Gamma(a+m, b + ‖Dθ‖₁) on [ℓ_n, ∞) at the current b. Code: l.686 `rtgamma_lower(a0 + m, b + SD, p4ell)`, with prior_scale "none" (raw λ). ✓
3. **ASIS.** Given b, the λ prior is Gamma(a, b) restricted to [ℓ_n, ∞), the same form as the signed-off floored Gamma (P1/P2) with rate b. So the conditional-form ASIS on η ≥ log ℓ_n with b held targets the right conditional. ✓
4. **Joint vs conditional floor.** This is the joint-floor law, not "truncate λ | b". Test 14's WRONG control (3) separates the two where the floor binds. ✓
5. **Defaults and coordinates.**
   - Runner: (a, α, β) = (1, 1, 1000) and κ = 10⁻⁴ on raw λ, independent of σ. This matches the R1 rulings: Q3 for the defaults, Q1 and Q5 for raw λ and κ. Learned σ is the D4 type-1 gap.
   - The starting value b = 10⁻³ = E b and the start clamp at 1.01ℓ_n only affect initialisation.
   - M2 is refused under p3. That is correct: M2 is not signed off for p3.

**Notes, not gaps.**
- The window bound of prop:tlg(b) needs ℓ_n ≥ β. At κ = 10⁻⁴, k = 2 this holds from about n ≈ 631 (ℓ_n = 10⁻⁴ n^{2.5}; n = 1000 gives ℓ_n ≈ 3162 ≥ 1000). At n = 250 or n = 500 it does not hold (ℓ_n ≈ 99 or 559). The exact mass formula, with onsets, is in R2 merged H2 Q3. In every case the theorem is asymptotic, and pilot accuracy is a separate empirical question.
- Test 14 used (a, α, β) = (2, 3, 5). The law and the code paths are generic in (a, α, β), so the defaults exercise the same paths.
