import BQTF.RandLamJoint.SupNorm
import BQTF.RandLam.Reduction
import BQTF.Scale.Data

/-!
# Joint levels, random penalties: supremum-norm concentration at a general scale

Owner: Neon.

Reduction of Appendix A.3 applied to the supremum-norm concentration bound (Appendix A.12,
"The rescaled problems" and "The supremum norm at each level", eq. `pf:eq:sup-l`):

* By `BQTF.RandLam.randPosterior_map_inv_smul`, the law of `θ/σ` under the `σ`-posterior with
  penalty prior `G` is the unit-scale posterior at data `y/σ` with penalty prior `G.map (σ * ·)`.
* By `BQTF.RandLam.PriorConditions.scale`, the rescaled priors satisfy `PriorConditions` with
  constants `(σ * κ, σ * κ', B₁, n₁)`.
* By `BQTF.DataHyp.scale` and `BQTF.pi_scaleData`, the rescaled data `y/σ` satisfy `DataHyp` with
  constants `(L / σ, σ * fl, σ * fu, Vb / σ)` at target `σ⁻¹ • θs`.
* Since `‖θ - θs‖_∞ > σ * s` iff `‖θ/σ - θs/σ‖_∞ > s`, we take `s_σ n = σ * s_unit n → 0`,
  keeping `η` and `c`.

Target: `sup_norm : 0 < σ → SupNormAt σ`.
-/

open MeasureTheory

noncomputable section

namespace BQTF.RandLamJoint

open BQTF BQTF.RandLam

/-- **Supremum-norm concentration at a general scale `σ > 0`**, reduced to `sup_norm_unit`
(`SupNormAt 1`). -/
theorem sup_norm {σ : ℝ} (hσ : 0 < σ) : SupNormAt σ := by
  intro k hk κ κ' B₁ L fl fu Vb hκ hκκ' hB₁ hL hfl
  obtain ⟨c, hc, hrest⟩ :=
    sup_norm_unit k hk (σ * κ) (σ * κ') B₁ (L / σ) (σ * fl) (σ * fu) (Vb / σ)
      (by positivity) (by gcongr) hB₁ (by positivity) (by positivity)
  refine ⟨c, hc, fun n₁ => ?_⟩
  obtain ⟨s, η, N, hs, hη, hconc⟩ := hrest n₁
  refine ⟨fun n => σ * s n, η, N, by simpa using hs.const_mul σ, hη, ?_⟩
  intro G hG n hn τ hτ₀ hτ₁ μ θs hdata
  have he := measurableEmbedding_const_smul₀ (α := Fin n → ℝ) (inv_ne_zero hσ.ne')
  obtain ⟨Ω', hΩ'm, hprob, hpost⟩ := hconc _ (hG.scale hσ) n hn τ hτ₀ hτ₁ _ _ (hdata.scale hσ)
  have htail : (σ⁻¹ • ·) ⁻¹' supFarSet (σ⁻¹ • θs) (s n) = supFarSet θs (σ * s n) := by
    ext θ
    simp [supFarSet, ← mul_sub, abs_mul, abs_of_pos hσ, lt_inv_mul_iff₀ hσ]
  refine ⟨(σ⁻¹ • ·) ⁻¹' Ω', he.measurable hΩ'm, ?_, fun y hy => ?_⟩
  · rwa [← Set.preimage_compl, ← he.map_apply, pi_scaleData σ hdata.prob]
  rw [← htail, ← he.map_apply, randPosterior_map_inv_smul τ hσ (G n) k n y]
  exact hpost _ hy

end BQTF.RandLamJoint
