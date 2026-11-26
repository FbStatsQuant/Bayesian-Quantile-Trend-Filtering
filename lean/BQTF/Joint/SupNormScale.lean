import BQTF.Joint.SupNorm
import BQTF.Scale.Data

/-!
# Supremum-norm concentration at a general scale (proof of `thm:joint`, "General scales")

Owner: TBD (assigned at the Theorem 2 trigger).

Lemma `pf:lem:sup` at scale `σ₀ > 0`, via the reduction of Appendix `pf:sec:reduction`
(`posterior_map_inv_smul`, `DataHyp.scale`): the law of `θ/σ₀` under `Π(· ∣ y)` is the `σ = 1`
posterior based on `y/σ₀` with `c` replaced by `σ₀c`, and the rescaled data satisfy `DataHyp`
with `(L/σ₀, σ₀f̲, σ₀f̄, V̄/σ₀)`. Theory's answers (PLAN §5.5 item 2):
* `s′_n = supRad C_I k (σ₀c) n` depends on `(σ₀c, r)`; in original units the radius is `σ₀ s′_n`;
* `η′_n = etaSeq k (σ₀f̲) n` depends on `(σ₀f̲, r)`;
* `n₂′` depends on `(σ₀c, r, L/σ₀, σ₀f̲, σ₀f̄, V̄/σ₀)`;
* `P(Ωᶜ) ≤ {5/4 + 64/(σ₀f̲)²} n^{−1/(2r)}`.

`C_I` is the same constant as in `supNorm_concentration` (it comes from `interp` and depends on
`k` only); it is quantified before `σ₀` here.

Nonvacuity: as in `Joint/SupNorm`, with any `σ₀ > 0` (the hypotheses on the data do not involve
`σ₀`).
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

noncomputable section

namespace BQTF

/-- Lemma `pf:lem:sup` at scale `σ₀` ("General scales" paragraph of the proof of `thm:joint`).
There is `C_I > 0` depending only on `k` such that for all `σ₀, c, L, f̲ > 0`, `f̄`, `V̄` there is
`n₂ > k + 1` with: for every `n ≥ n₂`, `τ ∈ (0,1)` and law/target with `DataHyp` (original
units), some event `Ω` satisfies
* `Π_{σ₀,λ}(θ : ‖θ − θ*‖_∞ > σ₀ s′_n ∣ y) ≤ η′_n` on `Ω`, with `s′_n = supRad C_I k (σ₀c) n`,
  `η′_n = etaSeq k (σ₀f̲) n`, and
* `P(Ωᶜ) ≤ {5/4 + 64/(σ₀f̲)²} n^{−1/(2r)}`. -/
theorem supNorm_concentration_scale (k : ℕ) (hk : 1 ≤ k) :
    ∃ CI : ℝ, 0 < CI ∧ ∀ (σ₀ c L fl fu Vb : ℝ), 0 < σ₀ → 0 < c → 0 < L → 0 < fl →
      ∃ n₂ : ℕ, k + 1 < n₂ ∧ ∀ n, n₂ ≤ n → ∀ τ : ℝ, 0 < τ → τ < 1 →
        ∀ (μ : Fin n → Measure ℝ) (θs : Fin n → ℝ), DataHyp k n τ μ θs L fl fu Vb →
          ∃ Ω : Set (Fin n → ℝ),
            (∀ y ∈ Ω, posterior τ σ₀ (lamSeq c k n) k n y
                {θ | ∃ i, σ₀ * supRad CI k (σ₀ * c) n < |θ i - θs i|}
                  ≤ ENNReal.ofReal (etaSeq k (σ₀ * fl) n)) ∧
            Measure.pi μ Ωᶜ
              ≤ ENNReal.ofReal ((5 / 4 + 64 / (σ₀ * fl) ^ 2) * massRate k n) := by
  sorry

end BQTF
