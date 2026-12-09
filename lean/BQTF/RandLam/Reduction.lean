import BQTF.RandLam.Mixture
import BQTF.Reduction

/-!
# Random penalty: reduction to `σ₀ = 1` (Appendix A.3)

Owner: Opus CW.

Substitute `θ = σ₀ θ'` and `λ' = σ₀ λ`. The law of `θ/σ₀` under the `σ₀`-posterior with penalty
prior `G` is the unit-scale posterior at data `y/σ₀` with penalty prior `G' = law of σ₀λ`
(`randPosterior_map_inv_smul`). `G'` satisfies the prior conditions with `(σ₀κ, σ₀κ', B₁, n₁)`
(`PriorConditions.scale`). The data `y/σ₀` satisfy `DataHyp` with `(L/σ₀, σ₀f̲, σ₀f̄, V̄/σ₀)`
(`DataHyp.scale`). Since `Δ²(σ₀v) ≤ max{σ₀, σ₀²} Δ²(v)`, `M_final = max{σ₀, σ₀²} · M_unit`
(`rand_main_of_unit`).
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

noncomputable section

namespace BQTF.RandLam

open BQTF
open private postWeight_scale from BQTF.Scale.Posterior
open private lossΔ_smul_le from BQTF.Reduction

/-! ## Scaling of the posterior -/

/-- **Scaling of the posterior** (Appendix A.3): the law of `θ/σ` under the `σ`-posterior with
penalty prior `G` is the unit-scale posterior at data `y/σ` with penalty prior `law(σλ)`. -/
theorem randPosterior_map_inv_smul (τ : ℝ) {σ : ℝ} (hσ : 0 < σ) (G : Measure ℝ) (k n : ℕ)
    (y : Fin n → ℝ) :
    (randPosterior τ σ G k n y).map (σ⁻¹ • ·) =
      randPosterior τ 1 (G.map (σ * ·)) k n (σ⁻¹ • y) := by
  let e := MeasurableEquiv.smul₀ (G₀ := ℝ) (α := Fin n → ℝ) σ⁻¹ (inv_ne_zero hσ.ne')
  let v : Measure (Fin n → ℝ) := volume
  let J : ℝ≥0∞ := ENNReal.ofReal |((σ⁻¹) ^ Module.finrank ℝ (Fin n → ℝ))⁻¹|
  let c : ℝ≥0∞ := ENNReal.ofReal (σ⁻¹ ^ (n - (k + 1)))
  let w := mixWeight τ 1 (G.map (σ * ·)) k n (σ⁻¹ • y)
  have hv : v.map e = J • v := Measure.map_addHaar_smul v (inv_ne_zero hσ.ne')
  have hctop : c ≠ ∞ := ENNReal.ofReal_ne_top
  have hcJ₀ : c * J ≠ 0 := mul_ne_zero
    (ENNReal.ofReal_pos.mpr (by positivity)).ne' (ENNReal.ofReal_pos.mpr (by positivity)).ne'
  have hcJtop : c * J ≠ ∞ := ENNReal.mul_ne_top hctop ENNReal.ofReal_ne_top
  have hw : mixWeight τ σ G k n y = fun x => c * w (e x) := by
    funext θ
    simp only [show e θ = σ⁻¹ • θ from rfl, mixWeight, w, c]
    rw [lintegral_map (by fun_prop) (measurable_const_mul σ),
      ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    refine lintegral_congr fun lam => ?_
    rw [randWeight, randWeight, postWeight_scale τ lam hσ, ← mul_assoc,
      ← ENNReal.ofReal_mul (by positivity)]
    congr 2
    rw [← mul_pow, inv_mul_cancel_left₀ hσ.ne']
  have hmap : (v.withDensity (fun x => c * w (e x))).map e = (c * J) • v.withDensity w := by
    ext s hs
    rw [Measure.map_apply e.measurable hs, withDensity_apply _ (e.measurable hs),
      lintegral_const_mul' _ _ hctop, ← lintegral_map_equiv w e, ← e.restrict_map, hv,
      setLIntegral_smul_measure, Measure.smul_apply, withDensity_apply _ hs, smul_eq_mul,
      smul_eq_mul, mul_assoc]
  change (randPosterior τ σ G k n y).map e = _
  rw [randPosterior, randPosterior, hw, Measure.map_smul _ e.measurable.aemeasurable, hmap,
    lintegral_const_mul' _ _ hctop, ← lintegral_map_equiv w e, hv, lintegral_smul_measure,
    smul_smul, smul_eq_mul, ← mul_assoc c J, ENNReal.mul_inv (Or.inl hcJ₀) (Or.inl hcJtop),
    mul_comm _ (c * J), ← mul_assoc, ENNReal.mul_inv_cancel hcJ₀ hcJtop, one_mul]

/-! ## Transfer of the prior conditions -/

/-- (Λ0), (Λ1) and the support condition transfer to `law(σλ)` with `(σκ, σκ', B₁, n₁)`. -/
theorem PriorConditions.scale {k : ℕ} {G : ℕ → Measure ℝ} {κ κ' B₁ : ℝ} {n₁ : ℕ}
    (h : PriorConditions k G κ κ' B₁ n₁) {σ : ℝ} (hσ : 0 < σ) :
    PriorConditions k (fun n => (G n).map (σ * ·)) (σ * κ) (σ * κ') B₁ n₁ := by
  have hm : Measurable (σ * · : ℝ → ℝ) := measurable_const_mul σ
  refine ⟨fun n hn => ?_, fun n hn => ?_, fun n hn₁ hn => ?_, fun n hn => ?_⟩
  · have := h.prob n hn
    exact (Measure.isProbabilityMeasure_map_iff hm.aemeasurable).mpr inferInstance
  · simpa [Measure.map_apply hm measurableSet_Iic, Set.preimage_const_mul_Iic₀ _ hσ]
      using h.pos n hn
  · simpa [Measure.map_apply hm measurableSet_Icc, ell, lamSeq, mul_assoc,
      Set.preimage_const_mul_Icc₀ _ _ hσ, mul_div_cancel_left₀ _ hσ.ne'] using h.window n hn₁ hn
  · simpa [Measure.map_apply hm measurableSet_Ioo, ell, lamSeq, mul_assoc,
      Set.preimage_const_mul_Ioo₀ _ _ hσ, mul_div_cancel_left₀ _ hσ.ne'] using h.support n hn

/-! ## Reduction -/

/-- **Reduction to `σ₀ = 1`** (Appendix A.3): Theorem 1 at unit scale implies Theorem 1 at every
scale `σ₀ > 0`, with `M = max{σ₀, σ₀²} M_unit` and the same `C`. -/
theorem rand_main_of_unit : RandMainUnitStatement → RandMainStatement := by
  intro hunit k hk σ κ κ' B₁ L fl fu Vb hσ hκ hκκ' hB₁ hL hfl
  obtain ⟨M, C, hM, hC, hrest⟩ :=
    hunit k hk (σ * κ) (σ * κ') B₁ (L / σ) (σ * fl) (σ * fu) (Vb / σ)
      (mul_pos hσ hκ) (mul_le_mul_of_nonneg_left hκκ' hσ.le) hB₁ (div_pos hL hσ) (mul_pos hσ hfl)
  let a := max σ (σ ^ 2)
  have ha : 0 < a := hσ.trans_le (le_max_left _ _)
  refine ⟨a * M, C, mul_pos ha hM, hC, fun n₁ => ?_⟩
  obtain ⟨n₀, hn₀⟩ := hrest n₁
  refine ⟨max n₀ (k + 2), fun G hG n hn τ hτ₀ hτ₁ μ θs hdata => ?_⟩
  have hGp : IsProbabilityMeasure (G n) := hG.prob n (by omega)
  have hscaled := hn₀ (fun n => (G n).map (σ * ·)) (hG.scale hσ) n (by omega) τ hτ₀ hτ₁
    (scaleData σ μ) (σ⁻¹ • θs) (hdata.scale hσ)
  have hsub : farSet k θs (a * M) ⊆ (σ⁻¹ • ·) ⁻¹' farSet k (σ⁻¹ • θs) M :=
    fun θ (hθ : a * M * rate k n < lossΔ (θ - θs)) =>
      lt_of_mul_lt_mul_left ((mul_assoc a M _ ▸ hθ).trans_le <| by
        simpa only [← smul_sub, smul_inv_smul₀ hσ.ne'] using
          lossΔ_smul_le hσ (σ⁻¹ • θ - σ⁻¹ • θs)) ha.le
  refine ⟨measurable_randPosterior τ σ (G n) k n (measurableSet_farSet _ _ _),
    le_trans ?_ hscaled.2⟩
  rw [← pi_scaleData σ hdata.prob, lintegral_map hscaled.1 (measurable_const_smul _)]
  refine lintegral_mono fun y => ?_
  simpa only [← randPosterior_map_inv_smul τ hσ (G n) k n y,
    Measure.map_apply (measurable_const_smul _) (measurableSet_farSet _ _ _)] using
    measure_mono hsub

end BQTF.RandLam
