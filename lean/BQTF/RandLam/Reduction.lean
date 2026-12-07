import BQTF.RandLam.Mixture
import BQTF.Scale.Data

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

/-! ## Copies of private lemmas (rule L1) -/

private theorem rl_checkLoss_mul (τ : ℝ) {a : ℝ} (ha : 0 < a) (u : ℝ) :
    checkLoss τ (a * u) = a * checkLoss τ u := by
  have hsign : a * u < 0 ↔ u < 0 := by
    simpa only [mul_zero] using (mul_lt_mul_iff_right₀ ha : a * u < a * 0 ↔ u < 0)
  simp only [checkLoss, hsign, mul_assoc]

/-- Copy of the private `postWeight_scale` of `BQTF/Scale/Posterior.lean`. -/
private theorem rl_postWeight_scale (τ lam : ℝ) {σ : ℝ} (hσ : 0 < σ)
    (k n : ℕ) (y θ : Fin n → ℝ) :
    postWeight τ σ lam k n y θ =
      postWeight τ 1 (σ * lam) k n (σ⁻¹ • y) (σ⁻¹ • θ) := by
  have scale_back (v : Fin n → ℝ) : σ • (σ⁻¹ • v) = v :=
    smul_inv_smul₀ hσ.ne' v
  have hl (i : Fin n) :
      checkLoss τ (y i - θ i) =
        σ * checkLoss τ ((σ⁻¹ • y) i - (σ⁻¹ • θ) i) := by
    rw [← rl_checkLoss_mul τ hσ]
    congr 1
    calc
      y i - θ i = (σ • (σ⁻¹ • y)) i - (σ • (σ⁻¹ • θ)) i := by
        rw [scale_back, scale_back]
      _ = _ := by simp only [Pi.smul_apply, smul_eq_mul, mul_sub]
  have hd : l1norm (diffOp (k + 1) n θ) =
      σ * l1norm (diffOp (k + 1) n (σ⁻¹ • θ)) := by
    conv_lhs => rw [← scale_back θ]
    exact l1norm_diffOp_smul hσ.le _ _ _
  unfold postWeight
  rw [hd]
  simp_rw [hl, ← Finset.mul_sum, div_one]
  congr 2
  field_simp

/-- Copy of the private `lossΔ_smul_le` of `BQTF/Reduction.lean`. -/
private theorem rl_lossΔ_smul_le {n : ℕ} {σ : ℝ} (hσ : 0 < σ) (v : Fin n → ℝ) :
    lossΔ (σ • v) ≤ max σ (σ ^ 2) * lossΔ v := by
  unfold lossΔ
  rw [← mul_div_assoc]
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg n)
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  simp only [Pi.smul_apply, smul_eq_mul, abs_mul, abs_of_pos hσ, mul_pow]
  rw [mul_min_of_nonneg _ _ (hσ.le.trans (le_max_left σ (σ ^ 2)))]
  exact min_le_min
    (mul_le_mul_of_nonneg_right (le_max_left _ _) (abs_nonneg _))
    (mul_le_mul_of_nonneg_right (le_max_right _ _) (sq_nonneg _))

/-- Copy of the private `measurableSet_farSet` of `BQTF/Reduction.lean`. -/
theorem rl_measurableSet_farSet {n : ℕ} (k : ℕ) (θs : Fin n → ℝ) (M : ℝ) :
    MeasurableSet (farSet k θs M) := by
  have hc : Continuous (fun θ : Fin n → ℝ => lossΔ (θ - θs)) := by
    unfold lossΔ
    fun_prop
  exact measurableSet_lt measurable_const hc.measurable

/-! ## Scaling of the posterior -/

/-- `randWeight` at scale `σ` is `σ^{−m}` times `randWeight` at scale `1`, data `y/σ`, trend `θ/σ`,
penalty `σλ`. -/
lemma randWeight_scale (τ : ℝ) {σ : ℝ} (hσ : 0 < σ) (k n : ℕ) (y θ : Fin n → ℝ) (lam : ℝ) :
    randWeight τ σ k n y θ lam =
      ENNReal.ofReal (σ⁻¹ ^ (n - (k + 1))) *
        randWeight τ 1 k n (σ⁻¹ • y) (σ⁻¹ • θ) (σ * lam) := by
  unfold randWeight
  rw [rl_postWeight_scale τ lam hσ k n y θ, ← mul_assoc,
    ← ENNReal.ofReal_mul (pow_nonneg (inv_nonneg.mpr hσ.le) _)]
  congr 2
  rw [mul_pow, ← mul_assoc, ← mul_pow, inv_mul_cancel₀ hσ.ne', one_pow, one_mul]

lemma mixWeight_scale (τ : ℝ) {σ : ℝ} (hσ : 0 < σ) (G : Measure ℝ) (k n : ℕ)
    (y θ : Fin n → ℝ) :
    mixWeight τ σ G k n y θ =
      ENNReal.ofReal (σ⁻¹ ^ (n - (k + 1))) *
        mixWeight τ 1 (G.map (σ * ·)) k n (σ⁻¹ • y) (σ⁻¹ • θ) := by
  unfold mixWeight
  have hf : Measurable (fun lam => randWeight τ 1 k n (σ⁻¹ • y) (σ⁻¹ • θ) lam) :=
    (measurable_randWeight τ 1 k n).comp
      (measurable_const.prodMk (measurable_const.prodMk measurable_id))
  rw [lintegral_map hf (measurable_const_mul σ), ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  exact lintegral_congr fun lam => randWeight_scale τ hσ k n y θ lam

/-- **Scaling of the posterior** (Appendix A.3): the law of `θ/σ` under the `σ`-posterior with
penalty prior `G` is the unit-scale posterior at data `y/σ` with penalty prior `law(σλ)`. -/
theorem randPosterior_map_inv_smul (τ : ℝ) {σ : ℝ} (hσ : 0 < σ) (G : Measure ℝ) (k n : ℕ)
    (y : Fin n → ℝ) :
    (randPosterior τ σ G k n y).map (σ⁻¹ • ·) =
      randPosterior τ 1 (G.map (σ * ·)) k n (σ⁻¹ • y) := by
  let e : (Fin n → ℝ) ≃ᵐ (Fin n → ℝ) :=
    (Homeomorph.smul (isUnit_iff_ne_zero.mpr (inv_ne_zero hσ.ne')).unit).toMeasurableEquiv
  let v : Measure (Fin n → ℝ) := volume
  let J : ℝ≥0∞ := ENNReal.ofReal |((σ⁻¹) ^ Module.finrank ℝ (Fin n → ℝ))⁻¹|
  let c : ℝ≥0∞ := ENNReal.ofReal (σ⁻¹ ^ (n - (k + 1)))
  let w := mixWeight τ 1 (G.map (σ * ·)) k n (σ⁻¹ • y)
  have hv : v.map e = J • v := Measure.map_addHaar_smul v (inv_ne_zero hσ.ne')
  have hJ₀ : J ≠ 0 := by
    apply (ENNReal.ofReal_pos.mpr _).ne'
    exact abs_pos.mpr (inv_ne_zero (pow_ne_zero _ (inv_ne_zero hσ.ne')))
  have hJtop : J ≠ ∞ := ENNReal.ofReal_ne_top
  have hc₀ : c ≠ 0 := (ENNReal.ofReal_pos.mpr (pow_pos (inv_pos.mpr hσ) _)).ne'
  have hctop : c ≠ ∞ := ENNReal.ofReal_ne_top
  have hcJ₀ : c * J ≠ 0 := mul_ne_zero hc₀ hJ₀
  have hcJtop : c * J ≠ ∞ := ENNReal.mul_ne_top hctop hJtop
  have hw : mixWeight τ σ G k n y = fun x => c * w (e x) :=
    funext (mixWeight_scale τ hσ G k n y)
  have hmap : (v.withDensity (fun x => c * w (e x))).map e = (c * J) • v.withDensity w := by
    ext s hs
    rw [Measure.map_apply e.measurable hs, withDensity_apply _ (e.measurable hs),
      lintegral_const_mul' _ _ hctop, ← lintegral_map_equiv w e, ← e.restrict_map, hv,
      setLIntegral_smul_measure, Measure.smul_apply, withDensity_apply _ hs, smul_eq_mul,
      smul_eq_mul, mul_assoc]
  change (randPosterior τ σ G k n y).map e = _
  unfold randPosterior
  rw [hw, Measure.map_smul _ e.measurable.aemeasurable, hmap, lintegral_const_mul' _ _ hctop,
    ← lintegral_map_equiv w e, hv, lintegral_smul_measure, smul_smul, smul_eq_mul]
  have hs : ∀ X : ℝ≥0∞, (c * (J * X))⁻¹ * (c * J) = X⁻¹ := by
    intro X
    rw [← mul_assoc c J X, ENNReal.mul_inv (Or.inl hcJ₀) (Or.inl hcJtop), mul_comm _ (c * J),
      ← mul_assoc, ENNReal.mul_inv_cancel hcJ₀ hcJtop, one_mul]
  rw [hs]

/-! ## Transfer of the prior conditions -/

lemma preimage_mul_Icc {σ : ℝ} (hσ : 0 < σ) (a b : ℝ) :
    (σ * ·) ⁻¹' Set.Icc (σ * a) (σ * b) = Set.Icc a b := by
  ext x
  simp only [Set.mem_preimage, Set.mem_Icc]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨le_of_mul_le_mul_left h1 hσ, le_of_mul_le_mul_left h2 hσ⟩
  · rintro ⟨h1, h2⟩
    exact ⟨mul_le_mul_of_nonneg_left h1 hσ.le, mul_le_mul_of_nonneg_left h2 hσ.le⟩

lemma preimage_mul_Ioo {σ : ℝ} (hσ : 0 < σ) (b : ℝ) :
    (σ * ·) ⁻¹' Set.Ioo 0 (σ * b) = Set.Ioo 0 b := by
  ext x
  simp only [Set.mem_preimage, Set.mem_Ioo]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨pos_of_mul_pos_right h1 hσ.le, lt_of_mul_lt_mul_left h2 hσ.le⟩
  · rintro ⟨h1, h2⟩
    exact ⟨mul_pos hσ h1, mul_lt_mul_of_pos_left h2 hσ⟩

lemma preimage_mul_Iic {σ : ℝ} (hσ : 0 < σ) :
    (σ * ·) ⁻¹' Set.Iic (0 : ℝ) = Set.Iic 0 := by
  ext x
  simp only [Set.mem_preimage, Set.mem_Iic]
  constructor
  · intro h
    by_contra hx
    exact absurd h (not_le.mpr (mul_pos hσ (lt_of_not_ge hx)))
  · intro h
    exact mul_nonpos_of_nonneg_of_nonpos hσ.le h

lemma lamSeq_mul (σ c : ℝ) (k n : ℕ) : lamSeq (σ * c) k n = σ * lamSeq c k n := by
  simp only [lamSeq, mul_assoc]

/-- (Λ0), (Λ1) and the support condition transfer to `law(σλ)` with `(σκ, σκ', B₁, n₁)`. -/
theorem PriorConditions.scale {k : ℕ} {G : ℕ → Measure ℝ} {κ κ' B₁ : ℝ} {n₁ : ℕ}
    (h : PriorConditions k G κ κ' B₁ n₁) {σ : ℝ} (hσ : 0 < σ) :
    PriorConditions k (fun n => (G n).map (σ * ·)) (σ * κ) (σ * κ') B₁ n₁ := by
  have hm : Measurable (σ * · : ℝ → ℝ) := measurable_const_mul σ
  refine ⟨fun n hn => ?_, fun n hn => ?_, fun n hn₁ hn => ?_, fun n hn => ?_⟩
  · have := h.prob n hn
    exact (Measure.isProbabilityMeasure_map_iff hm.aemeasurable).mpr inferInstance
  · rw [Measure.map_apply hm measurableSet_Iic, preimage_mul_Iic hσ]
    exact h.pos n hn
  · rw [Measure.map_apply hm measurableSet_Icc]
    simp only [ell] at *
    rw [lamSeq_mul, lamSeq_mul, preimage_mul_Icc hσ]
    exact h.window n hn₁ hn
  · rw [Measure.map_apply hm measurableSet_Ioo]
    simp only [ell] at *
    rw [lamSeq_mul, preimage_mul_Ioo hσ]
    exact h.support n hn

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
  have hn₀n : n₀ ≤ n := (le_max_left _ _).trans hn
  have hkn : k + 1 < n := Nat.lt_of_lt_of_le (Nat.lt_succ_self _) ((le_max_right _ _).trans hn)
  have hGp : IsProbabilityMeasure (G n) := hG.prob n hkn
  let θs' := σ⁻¹ • θs
  let μ' := scaleData σ μ
  have hscaled := hn₀ (fun n => (G n).map (σ * ·)) (hG.scale hσ) n hn₀n τ hτ₀ hτ₁ μ' θs'
    (hdata.scale hσ)
  have hsub : farSet k θs (a * M) ⊆ (σ⁻¹ • ·) ⁻¹' farSet k θs' M := by
    intro θ hθ
    change (a * M) * rate k n < lossΔ (θ - θs) at hθ
    change M * rate k n < lossΔ (σ⁻¹ • θ - θs')
    apply (mul_lt_mul_iff_right₀ ha).mp
    rw [← mul_assoc]
    refine hθ.trans_le ?_
    have hback : σ • (σ⁻¹ • θ - θs') = θ - θs := by
      dsimp [θs']
      rw [← smul_sub, smul_inv_smul₀ hσ.ne']
    simpa only [hback] using rl_lossΔ_smul_le hσ (σ⁻¹ • θ - θs')
  have hf : Measurable (σ⁻¹ • · : (Fin n → ℝ) → (Fin n → ℝ)) :=
    measurable_const_smul _
  refine ⟨measurable_randPosterior τ σ (G n) k n (rl_measurableSet_farSet _ _ _), ?_⟩
  calc
    (∫⁻ y, randPosterior τ σ (G n) k n y (farSet k θs (a * M)) ∂(Measure.pi μ))
        ≤ ∫⁻ y, randPosterior τ 1 ((G n).map (σ * ·)) k n (σ⁻¹ • y) (farSet k θs' M)
            ∂(Measure.pi μ) := by
          apply lintegral_mono
          intro y
          change randPosterior τ σ (G n) k n y (farSet k θs (a * M)) ≤
            randPosterior τ 1 ((G n).map (σ * ·)) k n (σ⁻¹ • y) (farSet k θs' M)
          rw [← randPosterior_map_inv_smul τ hσ (G n) k n y,
            Measure.map_apply hf (rl_measurableSet_farSet _ _ _)]
          exact measure_mono hsub
    _ = ∫⁻ y, randPosterior τ 1 ((G n).map (σ * ·)) k n y (farSet k θs' M)
          ∂(Measure.pi μ') := by
        rw [← pi_scaleData σ hdata.prob, lintegral_map hscaled.1 hf]
    _ ≤ ENNReal.ofReal (C * massRate k n) := hscaled.2

end BQTF.RandLam
