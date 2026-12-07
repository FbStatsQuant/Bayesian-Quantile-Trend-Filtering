import BQTF.RandLamJoint.Interfaces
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

Target: `sup_norm_of_unit : SupNormUnitInterface → SupNormInterface`.
-/

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal

noncomputable section

namespace BQTF.RandLamJoint

open BQTF BQTF.RandLam

/-- **Supremum-norm concentration at a general scale `σ > 0`**, reduced to the unit-scale bound
(`SupNormUnitInterface → SupNormInterface`). -/
theorem sup_norm_of_unit : SupNormUnitInterface → SupNormInterface := by
  intro hunit k hk σ κ κ' B₁ L fl fu Vb hσ hκ hκκ' hB₁ hL hfl
  obtain ⟨c, hc, hrest⟩ :=
    hunit k hk (σ * κ) (σ * κ') B₁ (L / σ) (σ * fl) (σ * fu) (Vb / σ)
      (mul_pos hσ hκ) (mul_le_mul_of_nonneg_left hκκ' hσ.le) hB₁
      (div_pos hL hσ) (mul_pos hσ hfl)
  refine ⟨c, hc, fun n₁ => ?_⟩
  obtain ⟨s, η, N, hs, hη, hconc⟩ := hrest n₁
  refine ⟨fun n => σ * s n, η, N, ?_, hη, ?_⟩
  · simpa only [mul_zero] using hs.const_mul σ
  · intro G hG n hn τ hτ₀ hτ₁ μ θs hdata
    let e : (Fin n → ℝ) ≃ᵐ (Fin n → ℝ) :=
      (Homeomorph.smul (isUnit_iff_ne_zero.mpr (inv_ne_zero hσ.ne')).unit).toMeasurableEquiv
    obtain ⟨Ω', hΩ'm, hprob, hpost⟩ :=
      hconc (fun m => (G m).map (σ * ·)) (hG.scale hσ) n hn τ hτ₀ hτ₁
        (scaleData σ μ) (σ⁻¹ • θs) (hdata.scale hσ)
    have htail : e ⁻¹' supFarSet (σ⁻¹ • θs) (s n) = supFarSet θs (σ * s n) := by
      ext θ
      simp only [Set.mem_preimage, supFarSet, Set.mem_ofPred_eq]
      apply exists_congr
      intro i
      change s n < |σ⁻¹ * θ i - σ⁻¹ * θs i| ↔ σ * s n < |θ i - θs i|
      rw [← mul_sub, abs_mul, abs_of_pos (inv_pos.mpr hσ), ← div_eq_inv_mul,
        lt_div_iff₀ hσ, mul_comm (s n) σ]
    refine ⟨e ⁻¹' Ω', e.measurable hΩ'm, ?_, ?_⟩
    · have hmap : (Measure.pi μ).map e = Measure.pi (scaleData σ μ) :=
        pi_scaleData σ hdata.prob
      change Measure.pi μ (e ⁻¹' Ω'ᶜ) ≤ _
      rw [← e.map_apply, hmap]
      exact hprob
    · intro y hy
      have hmap : (randPosterior τ σ (G n) k n y).map e =
          randPosterior τ 1 ((G n).map (σ * ·)) k n (σ⁻¹ • y) :=
        randPosterior_map_inv_smul τ hσ (G n) k n y
      rw [← htail, ← e.map_apply, hmap]
      exact hpost (e y) hy

end BQTF.RandLamJoint
