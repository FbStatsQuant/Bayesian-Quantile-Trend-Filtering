import BQTF.RandLam.Basic
import BQTF.RandLam.Interfaces

/-!
# Random penalty: the posterior as a mixture (Appendix A.5, `pf:sec:mix`)

Owner: Opus CW.

* `setLIntegral_mixWeight`: Tonelli, `∫_B ∫ ⋯ G(dλ) dθ = ∫ ∫_B ⋯ dθ G(dλ)`;
* `posterior_form : PosteriorFormStatement`, `posterior_proper : PosteriorProperStatement`,
  `mixture_interface : MixtureInterface`, using the uniform bound eq. `pf:eq:uniform-proper`
  (with the `ℓ₁` bound `∑_p |(Nᵀv)_p| ≤ r ‖v‖₁` in place of the paper's Euclidean one).
-/

open MeasureTheory ProbabilityTheory Finset
open scoped ENNReal

noncomputable section

namespace BQTF.RandLam

open BQTF

/-! ## Tonelli -/

lemma measurable_mixWeight_pair (τ σ : ℝ) (G : Measure ℝ) [SFinite G] (k n : ℕ) :
    Measurable (fun p : (Fin n → ℝ) × (Fin n → ℝ) => mixWeight τ σ G k n p.1 p.2) :=
  Measurable.lintegral_prod_right (by fun_prop)

lemma measurable_mixWeight (τ σ : ℝ) (G : Measure ℝ) [SFinite G] (k n : ℕ) (y : Fin n → ℝ) :
    Measurable (mixWeight τ σ G k n y) :=
  Measurable.of_uncurry_left (f := mixWeight τ σ G k n) (measurable_mixWeight_pair τ σ G k n)

/-- Tonelli for the mixture: `∫_B mixWeight dθ = ∫ (∫_B randWeight dθ) G(dλ)`. -/
lemma setLIntegral_mixWeight (τ σ : ℝ) (G : Measure ℝ) [SFinite G] (k n : ℕ) (y : Fin n → ℝ)
    (B : Set (Fin n → ℝ)) :
    ∫⁻ θ in B, mixWeight τ σ G k n y θ =
      ∫⁻ lam, (∫⁻ θ in B, randWeight τ σ k n y θ lam) ∂G :=
  (lintegral_lintegral_swap (by fun_prop)).symm

/-- `randPosterior` applied to a measurable set. -/
lemma randPosterior_apply (τ σ : ℝ) (G : Measure ℝ) (k n : ℕ) (y : Fin n → ℝ)
    {B : Set (Fin n → ℝ)} (hB : MeasurableSet B) :
    randPosterior τ σ G k n y B =
      (∫⁻ θ, mixWeight τ σ G k n y θ)⁻¹ * ∫⁻ θ in B, mixWeight τ σ G k n y θ := by
  rw [randPosterior, Measure.smul_apply, withDensity_apply _ hB, smul_eq_mul]

/-- **Form of the posterior** (`PosteriorFormStatement`): Tonelli in the numerator and the
denominator. -/
theorem posterior_form : PosteriorFormStatement := by
  intro k n _ τ σ _ _ _ G _ _ y B hB
  rw [randPosterior_apply τ σ G k n y hB, setLIntegral_mixWeight, ← setLIntegral_univ,
    setLIntegral_mixWeight, Measure.restrict_univ, div_eq_mul_inv, mul_comm]

/-! ## Propriety and the uniform bound (eq. `pf:eq:uniform-proper`) -/

lemma ae_pos_of_Iic (G : Measure ℝ) (hG : G (Set.Iic 0) = 0) : ∀ᵐ lam ∂G, 0 < lam := by
  simpa only [ae_iff, not_lt, Set.Iic] using hG

lemma mixWeight_pos (τ σ : ℝ) (G : Measure ℝ) [IsProbabilityMeasure G] (hG : G (Set.Iic 0) = 0)
    (k n : ℕ) (y θ : Fin n → ℝ) : 0 < mixWeight τ σ G k n y θ := by
  refine pos_iff_ne_zero.mpr fun h0 => ?_
  obtain ⟨lam, hzero, hlam⟩ :=
    (((lintegral_eq_zero_iff (by fun_prop)).mp h0).and (ae_pos_of_Iic G hG)).exists
  unfold randWeight postWeight at hzero
  exact absurd hzero (by positivity)

lemma lintegral_mixWeight_lt_top (k n : ℕ) (hn : k + 1 < n) (τ σ : ℝ) (hτ0 : 0 < τ) (hτ1 : τ < 1)
    (hσ : 0 < σ) (G : Measure ℝ) [IsProbabilityMeasure G] (hG : G (Set.Iic 0) = 0)
    (y : Fin n → ℝ) : ∫⁻ θ, mixWeight τ σ G k n y θ < ∞ := by
  let r := k + 1
  have hr : 1 ≤ r := Nat.succ_pos k
  have hrpos : (0 : ℝ) < r := by positivity
  obtain ⟨J, hJ0, hJtop, hnu⟩ := nu_eq_smul_withDensity r n hr hn
  let b : ℝ := min τ (1 - τ) / σ
  have hbpos : 0 < b := div_pos (lt_min hτ0 (sub_pos.mpr hτ1)) hσ
  let g (θ : Fin n → ℝ) : ℝ≥0∞ := ENNReal.ofReal (Real.exp (-(b * ∑ i, |y i - θ i|)))
  let F (cu : (Fin r → ℝ) × (Fin (n - r) → ℝ)) : ℝ≥0∞ :=
    ∏ p, ENNReal.ofReal (Real.exp (-(b / r * |NT r n (coordMap r n cu - y) p|)))
  have hcoord : Measurable (coordMap r n) :=
    (coordLinear r n).continuous_of_finiteDimensional.measurable
  have hNT : Measurable fun cu => NT r n (coordMap r n cu - y) :=
    (continuous_NT r n).measurable.comp (hcoord.sub_const y)
  have hFm : Measurable F := Finset.measurable_prod _ fun p _ => by
    have := (measurable_pi_apply p).comp hNT
    fun_prop
  have hpt_nu (cu : (Fin r → ℝ) × (Fin (n - r) → ℝ)) : g (coordMap r n cu) ≤ F cu := by
    simp only [F, g]
    rw [← ENNReal.ofReal_prod_of_nonneg fun p _ => (Real.exp_pos _).le, ← Real.exp_sum,
      Finset.sum_neg_distrib, ← Finset.mul_sum]
    gcongr ENNReal.ofReal (Real.exp (-?_))
    have hsum : ∑ p, |NT r n (coordMap r n cu - y) p| ≤
        r * ∑ i, |y i - coordMap r n cu i| := by
      simpa [abs_sub_comm] using Finset.sum_le_sum (s := univ) fun p _ => show
          |NT r n (coordMap r n cu - y) p| ≤ ∑ i, |(coordMap r n cu - y) i| from by
        have h1 : ∑ j, Ncol r n p j * Ncol r n p j = 1 := by
          simpa [dot] using (Ncol_orthonormal r n hn.le).1 p p
        unfold NT dot
        refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
        rw [abs_mul]
        exact mul_le_of_le_one_left (abs_nonneg _) (abs_le_one_iff_mul_self_le_one.mpr <|
          h1 ▸ Finset.single_le_sum (fun j _ => mul_self_nonneg _) (mem_univ i))
    exact (mul_le_mul_of_nonneg_left hsum (by positivity)).trans_eq (by field_simp)
  have hinner (u : Fin (n - r) → ℝ) : ∫⁻ c, F (c, u) = ENNReal.ofReal (2 / (b / r)) ^ r := by
    simp_rw [F, ← sub_cbar_eq r n hr hn y, Pi.sub_apply]
    rw [lintegral_fin_prod r
      (fun p t => ENNReal.ofReal (Real.exp (-(b / r * |t - cbar r n y u p|))))
      (fun p => by fun_prop)]
    refine (Finset.prod_eq_pow_card (b := ENNReal.ofReal (2 / (b / r))) fun p _ => ?_).trans
      (by simp)
    rw [lintegral_sub_right_eq_self (fun t => ENNReal.ofReal (Real.exp (-(b / r * |t|))))
      (cbar r n y u p), lintegral_exp_neg_mul_abs (by positivity)]
  let C : ℝ≥0∞ := ENNReal.ofReal (2 ^ (n - r)) * J⁻¹ * ENNReal.ofReal (2 / (b / r)) ^ r
  rw [← setLIntegral_univ, setLIntegral_mixWeight, Measure.restrict_univ]
  refine (lintegral_mono_ae (g := fun _ => C)
    ((ae_pos_of_Iic G hG).mono fun lam hlam => ?_)).trans_lt ?_
  · have : IsProbabilityMeasure (Qlam (n - r) lam) := Qlam_isProbabilityMeasure _ lam hlam
    have hpt (θ : Fin n → ℝ) : randWeight τ σ k n y θ lam ≤
        ENNReal.ofReal (2 ^ (n - r)) * (priorDens r n lam θ * g θ) := by
      simp only [randWeight, postWeight, priorDens, g]
      repeat rw [← ENNReal.ofReal_mul (by positivity)]
      simp only [mul_assoc, ← Real.exp_add]
      rw [← mul_assoc (2 ^ (n - r)), ← mul_pow, mul_div_cancel₀ _ two_ne_zero]
      gcongr
      rw [neg_div, sub_eq_add_neg, add_comm]
      gcongr
      simp only [b, Finset.sum_div, div_mul_eq_mul_div, Finset.mul_sum]
      gcongr with i
      exact min_mul_abs_le_checkLoss τ _
    calc ∫⁻ θ, randWeight τ σ k n y θ lam
        ≤ ENNReal.ofReal (2 ^ (n - r)) * ∫⁻ θ, priorDens r n lam θ * g θ := by
          rw [← lintegral_const_mul _ (by fun_prop)]
          exact lintegral_mono hpt
      _ = ENNReal.ofReal (2 ^ (n - r)) * J⁻¹ * ∫⁻ θ, g θ ∂(nu r n lam) := by
          rw [hnu lam hlam, lintegral_smul_measure, smul_eq_mul,
            lintegral_withDensity_eq_lintegral_mul _ (by fun_prop) (by fun_prop),
            mul_assoc, ← mul_assoc J⁻¹, ENNReal.inv_mul_cancel hJ0 hJtop, one_mul]
          rfl
      _ ≤ C := by
          refine mul_le_mul_right ?_ _
          rw [nu, lintegral_map (by fun_prop) hcoord]
          refine (lintegral_mono hpt_nu).trans_eq ?_
          rw [lintegral_prod_symm _ hFm.aemeasurable]
          simp_rw [hinner]
          rw [lintegral_const, measure_univ, mul_one]
  · rw [lintegral_const, measure_univ, mul_one]
    dsimp only [C]
    finiteness

lemma lintegral_mixWeight_pos (τ σ : ℝ) (G : Measure ℝ) [IsProbabilityMeasure G]
    (hG : G (Set.Iic 0) = 0) (k n : ℕ) (y : Fin n → ℝ) : 0 < ∫⁻ θ, mixWeight τ σ G k n y θ := by
  refine pos_iff_ne_zero.mpr fun h0 => NeZero.ne (volume : Measure (Fin n → ℝ)) ?_
  rw [← Measure.measure_univ_eq_zero]
  exact measure_mono_null (fun θ _ => (mixWeight_pos τ σ G hG k n y θ).ne')
    ((lintegral_eq_zero_iff (measurable_mixWeight τ σ G k n y)).mp h0)

/-- **Propriety** (`PosteriorProperStatement`), at every `σ > 0`. -/
theorem posterior_proper : PosteriorProperStatement := by
  intro k n hn τ σ hτ0 hτ1 hσ G hGp hG y
  have hpos := lintegral_mixWeight_pos τ σ G hG k n y
  have htop := lintegral_mixWeight_lt_top k n hn τ σ hτ0 hτ1 hσ G hG y
  refine ⟨hpos, htop, ⟨by rw [randPosterior_apply τ σ G k n y MeasurableSet.univ,
    setLIntegral_univ, ENNReal.inv_mul_cancel hpos.ne' htop.ne]⟩⟩

/-! ## The mixture interface (eq. `pf:eq:mix`) -/

lemma measurable_randPosterior (τ σ : ℝ) (G : Measure ℝ) [SFinite G] (k n : ℕ)
    {B : Set (Fin n → ℝ)} (hB : MeasurableSet B) :
    Measurable (fun y => randPosterior τ σ G k n y B) := by
  simp_rw [randPosterior_apply τ σ G k n _ hB]
  have hpair := measurable_mixWeight_pair τ σ G k n
  exact hpair.lintegral_prod_right'.inv.mul hpair.lintegral_prod_right'

/-- **Mixture** (`MixtureInterface`). -/
theorem mixture_interface : MixtureInterface := by
  intro k n hn τ hτ0 hτ1 G hGp hG θs B hB
  refine ⟨measurable_Nmass_pair k n hn τ θs hB, measurable_randPosterior τ 1 G k n hB, fun y => ?_⟩
  obtain ⟨J, hJ0, hJtop, hJ⟩ := Nmass_eq_randWeight k n hn
  let K : ℝ≥0∞ := J * ENNReal.ofReal (Real.exp (∑ i, checkLoss τ (y i - θs i)))
  have hK0 : K ≠ 0 := mul_ne_zero hJ0 (by positivity)
  have hKtop : K ≠ ∞ := ENNReal.mul_ne_top hJtop ENNReal.ofReal_ne_top
  have hint : ∀ B', MeasurableSet B' →
      ∫⁻ lam, Nmass (k + 1) τ lam y θs B' ∂G = K * ∫⁻ θ in B', mixWeight τ 1 G k n y θ := by
    intro B' hB'
    rw [setLIntegral_mixWeight, ← lintegral_const_mul' K _ hKtop]
    exact lintegral_congr_ae ((ae_pos_of_Iic G hG).mono fun lam hlam => hJ τ y θs lam hlam B' hB')
  obtain ⟨hpos, htop, _⟩ := posterior_proper k n hn τ 1 hτ0 hτ1 one_pos G hGp hG y
  rw [hint _ MeasurableSet.univ, setLIntegral_univ, hint B hB,
    ENNReal.mul_div_mul_left _ _ hK0 hKtop, randPosterior_apply τ 1 G k n y hB, div_eq_mul_inv]
  exact ⟨ENNReal.mul_pos hK0 hpos.ne', ENNReal.mul_lt_top hKtop.lt_top htop, mul_comm _ _⟩

end BQTF.RandLam
