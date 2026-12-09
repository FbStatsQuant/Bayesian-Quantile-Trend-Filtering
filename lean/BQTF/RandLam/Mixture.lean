import BQTF.RandLam.Basic
import BQTF.RandLam.Interfaces

/-!
# Random penalty: the posterior as a mixture (Appendix A.5, `pf:sec:mix`)

Owner: Opus CW.

* `lintegral_randWeight_le`: for fixed `y` and `σ > 0`, `∫ λ^m e^{−σ⁻¹∑ρ_τ(y_i−θ_i) − λ‖Dθ‖₁} dθ`
  is bounded uniformly in `λ > 0` (eq. `pf:eq:uniform-proper`, with the `ℓ₁` bound
  `∑_p |(Nᵀv)_p| ≤ r ‖v‖₁` in place of the paper's Euclidean one);
* `setLIntegral_mixWeight`: Tonelli, `∫_B ∫ ⋯ G(dλ) dθ = ∫ ∫_B ⋯ dθ G(dλ)`;
* `posterior_form : PosteriorFormStatement`, `posterior_proper : PosteriorProperStatement`,
  `mixture_interface : MixtureInterface`.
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
      ∫⁻ lam, (∫⁻ θ in B, randWeight τ σ k n y θ lam) ∂G := by
  exact (lintegral_lintegral_swap (by fun_prop)).symm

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
    setLIntegral_mixWeight, div_eq_mul_inv, mul_comm]
  simp only [Measure.restrict_univ]

/-! ## The uniform bound (eq. `pf:eq:uniform-proper`) -/

/-- `|(Nᵀv)_p| ≤ ‖v‖₁`, since the columns of `N` are unit vectors. -/
lemma abs_NT_le (r n : ℕ) (hn : r ≤ n) (v : Fin n → ℝ) (p : Fin r) :
    |NT r n v p| ≤ ∑ i, |v i| := by
  have h1 := (Ncol_orthonormal r n hn).1 p p
  simp only [ite_true, dot] at h1
  unfold NT dot
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  rw [abs_mul]
  refine mul_le_of_le_one_left (abs_nonneg _) (abs_le_one_iff_mul_self_le_one.mpr ?_)
  exact h1 ▸ Finset.single_le_sum (fun j _ => mul_self_nonneg (Ncol r n p j)) (mem_univ i)

lemma NT_sub (r n : ℕ) (v w : Fin n → ℝ) : NT r n (v - w) = NT r n v - NT r n w :=
  map_sub (NTLinear r n) v w

/-- For `θ = N c + S u`: `∑_p |(Nᵀ(y − S u))_p − c_p| ≤ r ∑_i |y_i − θ_i|`. -/
lemma sum_abs_coord_le (r n : ℕ) (hn : r ≤ n) (y : Fin n → ℝ)
    (cu : (Fin r → ℝ) × (Fin (n - r) → ℝ)) :
    ∑ p, |NT r n (y - Smul r n cu.2) p - cu.1 p| ≤ r * ∑ i, |y i - coordMap r n cu i| := by
  have hkey : ∀ p, NT r n (y - Smul r n cu.2) p - cu.1 p = NT r n (y - coordMap r n cu) p := by
    intro p
    have h : y - coordMap r n cu = (y - Smul r n cu.2) - Nmul r n cu.1 := by
      unfold coordMap; abel
    rw [h, NT_sub r n (y - Smul r n cu.2) (Nmul r n cu.1), NT_Nmul r n hn]
    rfl
  simpa [hkey] using
    Finset.sum_le_sum (s := univ) fun p _ => abs_NT_le r n hn (y - coordMap r n cu) p

/-- `∫ e^{−b ∑_i |w_i − θ_i|} dν_λ(θ) ≤ (2r/b)^r` for `λ > 0`, `b > 0`, uniformly in `λ, w`. -/
lemma lintegral_nu_exp_le (r n : ℕ) (hr : 1 ≤ r) (hn : r < n) (lam : ℝ) (hlam : 0 < lam)
    (b : ℝ) (hb : 0 < b) (w : Fin n → ℝ) :
    ∫⁻ θ, ENNReal.ofReal (Real.exp (-(b * ∑ i, |w i - θ i|))) ∂(nu r n lam) ≤
      ENNReal.ofReal (2 / (b / r)) ^ r := by
  have hQ : IsProbabilityMeasure (Qlam (n - r) lam) := Qlam_isProbabilityMeasure _ lam hlam
  have hrpos : (0 : ℝ) < r := by exact_mod_cast hr
  have hcoord : Measurable (coordMap r n) :=
    (coordLinear r n).continuous_of_finiteDimensional.measurable
  let h : (Fin (n - r) → ℝ) → (Fin r → ℝ) := fun u => NT r n (w - Smul r n u)
  let F : (Fin r → ℝ) × (Fin (n - r) → ℝ) → ℝ≥0∞ := fun cu =>
    ∏ p, ENNReal.ofReal (Real.exp (-(b / r * |h cu.2 p - cu.1 p|)))
  have hhm : Measurable h := by
    change Measurable (fun u => NTLinear r n (w - SmulLinear r n u))
    exact (NTLinear r n).continuous_of_finiteDimensional.measurable.comp
      (measurable_const.sub (SmulLinear r n).continuous_of_finiteDimensional.measurable)
  have hFm : Measurable F := by
    refine Finset.measurable_prod _ fun p _ => ?_
    have hp : Measurable (fun cu : (Fin r → ℝ) × (Fin (n - r) → ℝ) => h cu.2 p) :=
      (measurable_pi_apply p).comp (hhm.comp measurable_snd)
    fun_prop
  have hpt : ∀ cu, ENNReal.ofReal (Real.exp (-(b * ∑ i, |w i - coordMap r n cu i|))) ≤ F cu := by
    intro cu
    simp only [F]
    rw [← ENNReal.ofReal_prod_of_nonneg fun p _ => (Real.exp_pos _).le, ← Real.exp_sum,
      Finset.sum_neg_distrib, ← Finset.mul_sum]
    gcongr ENNReal.ofReal (Real.exp (-?_))
    calc b / r * ∑ p, |h cu.2 p - cu.1 p| ≤ b / r * (r * ∑ i, |w i - coordMap r n cu i|) := by
          gcongr
          exact sum_abs_coord_le r n hn.le w cu
      _ = b * ∑ i, |w i - coordMap r n cu i| := by field_simp
  have hinner : ∀ u, ∫⁻ c, F (c, u) = ENNReal.ofReal (2 / (b / r)) ^ r := by
    intro u
    simp only [F]
    rw [lintegral_fin_prod r (fun p t => ENNReal.ofReal (Real.exp (-(b / r * |h u p - t|))))
      (fun p => by fun_prop)]
    refine (Finset.prod_eq_pow_card (b := ENNReal.ofReal (2 / (b / r))) fun p _ => ?_).trans
      (by simp)
    rw [lintegral_sub_left_eq_self (fun t => ENNReal.ofReal (Real.exp (-(b / r * |t|)))) (h u p),
      lintegral_exp_neg_mul_abs (div_pos hb hrpos)]
  rw [nu, lintegral_map (by fun_prop) hcoord]
  refine (lintegral_mono hpt).trans_eq ?_
  rw [lintegral_prod_symm _ hFm.aemeasurable]
  simp_rw [hinner]
  rw [lintegral_const, measure_univ, mul_one]

/-- **Uniform bound** (eq. `pf:eq:uniform-proper`): for `n > k+1`, `τ ∈ (0,1)`, `σ > 0` and every
`y`, `∫ randWeight(y, θ, λ) dθ ≤ C < ∞` for every `λ > 0`. -/
theorem lintegral_randWeight_le (k n : ℕ) (hn : k + 1 < n) (τ σ : ℝ) (hτ0 : 0 < τ) (hτ1 : τ < 1)
    (hσ : 0 < σ) (y : Fin n → ℝ) :
    ∃ C : ℝ≥0∞, C ≠ ∞ ∧ ∀ lam : ℝ, 0 < lam → ∫⁻ θ, randWeight τ σ k n y θ lam ≤ C := by
  obtain ⟨J, hJ0, hJtop, hnu⟩ := nu_eq_smul_withDensity (k + 1) n (Nat.succ_pos k) hn
  set b : ℝ := min τ (1 - τ) / σ with hb
  have hbpos : 0 < b := div_pos (lt_min hτ0 (sub_pos.mpr hτ1)) hσ
  refine ⟨ENNReal.ofReal (2 ^ (n - (k + 1))) * J⁻¹ *
    ENNReal.ofReal (2 / (b / (k + 1 : ℕ))) ^ (k + 1), by finiteness, fun lam hlam => ?_⟩
  set g : (Fin n → ℝ) → ℝ≥0∞ := fun θ => ENNReal.ofReal (Real.exp (-(b * ∑ i, |y i - θ i|)))
  -- pointwise: randWeight ≤ 2^m · priorDens · g
  have hpt : ∀ θ, randWeight τ σ k n y θ lam ≤
      ENNReal.ofReal (2 ^ (n - (k + 1))) * (priorDens (k + 1) n lam θ * g θ) := by
    intro θ
    simp only [randWeight, postWeight, priorDens, g]
    rw [← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity),
      ← ENNReal.ofReal_mul (by positivity)]
    have hS : b * ∑ i, |y i - θ i| ≤ (∑ i, checkLoss τ (y i - θ i)) / σ := by
      rw [hb, div_mul_eq_mul_div, Finset.mul_sum]
      gcongr with i
      exact min_mul_abs_le_checkLoss τ _
    simp only [mul_assoc, ← Real.exp_add]
    rw [← mul_assoc, ← mul_pow, mul_div_cancel₀ _ two_ne_zero]
    gcongr
    rw [neg_div]
    linarith
  -- `∫ g dν = J ∫ priorDens · g`
  have hbound := lintegral_nu_exp_le (k + 1) n (Nat.succ_pos k) hn lam hlam b hbpos y
  rw [hnu lam hlam, lintegral_smul_measure, smul_eq_mul,
    lintegral_withDensity_eq_lintegral_mul _ (by fun_prop) (by fun_prop)] at hbound
  calc ∫⁻ θ, randWeight τ σ k n y θ lam
      ≤ ∫⁻ θ, ENNReal.ofReal (2 ^ (n - (k + 1))) * (priorDens (k + 1) n lam * g) θ :=
        lintegral_mono hpt
    _ = ENNReal.ofReal (2 ^ (n - (k + 1))) * J⁻¹ *
          (J * ∫⁻ θ, (priorDens (k + 1) n lam * g) θ) := by
        rw [lintegral_const_mul _ (by fun_prop), mul_assoc, ← mul_assoc J⁻¹,
          ENNReal.inv_mul_cancel hJ0 hJtop, one_mul]
    _ ≤ _ := by gcongr

/-! ## Propriety -/

lemma ae_pos_of_Iic (G : Measure ℝ) (hG : G (Set.Iic 0) = 0) : ∀ᵐ lam ∂G, 0 < lam := by
  simpa only [ae_iff, not_lt, Set.Iic] using hG

lemma mixWeight_pos (τ σ : ℝ) (G : Measure ℝ) [IsProbabilityMeasure G] (hG : G (Set.Iic 0) = 0)
    (k n : ℕ) (y θ : Fin n → ℝ) : 0 < mixWeight τ σ G k n y θ := by
  refine pos_iff_ne_zero.mpr fun h0 => ?_
  have hae := (lintegral_eq_zero_iff (by fun_prop)).mp h0
  obtain ⟨lam, hzero, hlam⟩ := (hae.and (ae_pos_of_Iic G hG)).exists
  have : 0 < randWeight τ σ k n y θ lam := by unfold randWeight postWeight; positivity
  exact this.ne' hzero

lemma lintegral_mixWeight_pos (τ σ : ℝ) (G : Measure ℝ) [IsProbabilityMeasure G]
    (hG : G (Set.Iic 0) = 0) (k n : ℕ) (y : Fin n → ℝ) : 0 < ∫⁻ θ, mixWeight τ σ G k n y θ := by
  refine pos_iff_ne_zero.mpr fun h0 => NeZero.ne (volume : Measure (Fin n → ℝ)) ?_
  rw [← Measure.measure_univ_eq_zero]
  exact measure_mono_null (fun θ _ => (mixWeight_pos τ σ G hG k n y θ).ne')
    ((lintegral_eq_zero_iff (measurable_mixWeight τ σ G k n y)).mp h0)

lemma lintegral_mixWeight_lt_top (k n : ℕ) (hn : k + 1 < n) (τ σ : ℝ) (hτ0 : 0 < τ) (hτ1 : τ < 1)
    (hσ : 0 < σ) (G : Measure ℝ) [IsProbabilityMeasure G] (hG : G (Set.Iic 0) = 0)
    (y : Fin n → ℝ) : ∫⁻ θ, mixWeight τ σ G k n y θ < ∞ := by
  obtain ⟨C, hC, hle⟩ := lintegral_randWeight_le k n hn τ σ hτ0 hτ1 hσ y
  rw [← setLIntegral_univ, setLIntegral_mixWeight, Measure.restrict_univ]
  refine (lintegral_mono_ae ((ae_pos_of_Iic G hG).mono hle)).trans_lt ?_
  rwa [lintegral_const, measure_univ, mul_one, lt_top_iff_ne_top]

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
  set K : ℝ≥0∞ := J * dataFactor τ k n y θs
  have hK0 : K ≠ 0 := by
    simp only [K, dataFactor]
    positivity
  have hKtop : K ≠ ∞ := by
    simp only [K, dataFactor]
    finiteness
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
