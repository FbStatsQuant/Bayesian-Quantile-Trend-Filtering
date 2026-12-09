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

lemma measurable_randWeight_theta_lam (τ σ : ℝ) (k n : ℕ) (y : Fin n → ℝ) :
    Measurable (fun p : ℝ × (Fin n → ℝ) => randWeight τ σ k n y p.2 p.1) :=
  (measurable_randWeight τ σ k n).comp (measurable_const.prodMk (measurable_snd.prodMk measurable_fst))

lemma measurable_mixWeight_pair (τ σ : ℝ) (G : Measure ℝ) [SFinite G] (k n : ℕ) :
    Measurable (fun p : (Fin n → ℝ) × (Fin n → ℝ) => mixWeight τ σ G k n p.1 p.2) := by
  unfold mixWeight
  have hf : Measurable (fun q : ((Fin n → ℝ) × (Fin n → ℝ)) × ℝ =>
      randWeight τ σ k n q.1.1 q.1.2 q.2) :=
    (measurable_randWeight τ σ k n).comp
      (measurable_fst.fst.prodMk (measurable_fst.snd.prodMk measurable_snd))
  exact hf.lintegral_prod_right'

lemma measurable_mixWeight (τ σ : ℝ) (G : Measure ℝ) [SFinite G] (k n : ℕ) (y : Fin n → ℝ) :
    Measurable (mixWeight τ σ G k n y) :=
  Measurable.of_uncurry_left (f := mixWeight τ σ G k n) (measurable_mixWeight_pair τ σ G k n)

/-- Tonelli for the mixture: `∫_B mixWeight dθ = ∫ (∫_B randWeight dθ) G(dλ)`. -/
lemma setLIntegral_mixWeight (τ σ : ℝ) (G : Measure ℝ) [SFinite G] (k n : ℕ) (y : Fin n → ℝ)
    (B : Set (Fin n → ℝ)) :
    ∫⁻ θ in B, mixWeight τ σ G k n y θ =
      ∫⁻ lam, (∫⁻ θ in B, randWeight τ σ k n y θ lam) ∂G := by
  unfold mixWeight
  exact (lintegral_lintegral_swap
    (measurable_randWeight_theta_lam τ σ k n y).aemeasurable).symm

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

lemma abs_Ncol_le_one (r n : ℕ) (hn : r ≤ n) (p : Fin r) (i : Fin n) : |Ncol r n p i| ≤ 1 := by
  have h1 := (Ncol_orthonormal r n hn).1 p p
  simp only [ite_true, dot] at h1
  apply abs_le_one_iff_mul_self_le_one.mpr
  rw [← h1]
  exact Finset.single_le_sum (fun j _ => mul_self_nonneg (Ncol r n p j)) (mem_univ i)

lemma abs_NT_le (r n : ℕ) (hn : r ≤ n) (v : Fin n → ℝ) (p : Fin r) :
    |NT r n v p| ≤ ∑ i, |v i| := by
  unfold NT dot
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  rw [abs_mul]
  exact mul_le_of_le_one_left (abs_nonneg _) (abs_Ncol_le_one r n hn p i)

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
  simp_rw [hkey]
  calc ∑ p, |NT r n (y - coordMap r n cu) p| ≤ ∑ _p : Fin r, ∑ i, |(y - coordMap r n cu) i| :=
        Finset.sum_le_sum fun p _ => abs_NT_le r n hn _ p
    _ = r * ∑ i, |y i - coordMap r n cu i| := by
        simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, Pi.sub_apply]

/-- `∫ e^{−b ∑_i |w_i − θ_i|} dν_λ(θ) ≤ (2r/b)^r` for `λ > 0`, `b > 0`, uniformly in `λ, w`. -/
lemma lintegral_nu_exp_le (r n : ℕ) (hr : 1 ≤ r) (hn : r < n) (lam : ℝ) (hlam : 0 < lam)
    (b : ℝ) (hb : 0 < b) (w : Fin n → ℝ) :
    ∫⁻ θ, ENNReal.ofReal (Real.exp (-(b * ∑ i, |w i - θ i|))) ∂(nu r n lam) ≤
      ENNReal.ofReal (2 / (b / r)) ^ r := by
  have hQ : IsProbabilityMeasure (Qlam (n - r) lam) := Qlam_isProbabilityMeasure _ lam hlam
  have hcoord_meas : Measurable (coordMap r n) :=
    (coordLinear r n).continuous_of_finiteDimensional.measurable
  have hrpos : (0 : ℝ) < r := by exact_mod_cast hr
  set b' : ℝ := b / r with hb'
  have hb'pos : 0 < b' := div_pos hb hrpos
  have hgm : Measurable (fun θ : Fin n → ℝ => ENNReal.ofReal (Real.exp (-(b * ∑ i, |w i - θ i|)))) := by
    fun_prop
  let h : (Fin (n - r) → ℝ) → (Fin r → ℝ) := fun u => NT r n (w - Smul r n u)
  have hhm : Measurable h := by
    change Measurable (fun u => NTLinear r n (w - SmulLinear r n u))
    exact (NTLinear r n).continuous_of_finiteDimensional.measurable.comp
      (measurable_const.sub (SmulLinear r n).continuous_of_finiteDimensional.measurable)
  let F : (Fin r → ℝ) × (Fin (n - r) → ℝ) → ℝ≥0∞ := fun cu =>
    ∏ p, ENNReal.ofReal (Real.exp (-(b' * |h cu.2 p - cu.1 p|)))
  have hFm : Measurable F := by
    refine Finset.measurable_prod _ fun p _ => ?_
    have hp : Measurable (fun cu : (Fin r → ℝ) × (Fin (n - r) → ℝ) => h cu.2 p) :=
      (measurable_pi_apply p).comp (hhm.comp measurable_snd)
    fun_prop
  have hpt : ∀ cu, ENNReal.ofReal (Real.exp (-(b * ∑ i, |w i - coordMap r n cu i|))) ≤ F cu := by
    intro cu
    simp only [F]
    rw [← ENNReal.ofReal_prod_of_nonneg fun p _ => (Real.exp_pos _).le, ← Real.exp_sum]
    apply ENNReal.ofReal_le_ofReal
    apply Real.exp_le_exp.mpr
    rw [Finset.sum_neg_distrib, ← Finset.mul_sum, neg_le_neg_iff]
    have := sum_abs_coord_le r n hn.le w cu
    calc b' * ∑ p, |h cu.2 p - cu.1 p| ≤ b' * (r * ∑ i, |w i - coordMap r n cu i|) :=
          mul_le_mul_of_nonneg_left this hb'pos.le
      _ = b * ∑ i, |w i - coordMap r n cu i| := by
          rw [hb', ← mul_assoc, div_mul_cancel₀ _ hrpos.ne']
  have hinner : ∀ u, ∫⁻ c, F (c, u) = ENNReal.ofReal (2 / b') ^ r := by
    intro u
    simp only [F]
    rw [lintegral_fin_prod r (fun p t => ENNReal.ofReal (Real.exp (-(b' * |h u p - t|))))
      (fun p => by fun_prop)]
    have hone : ∀ p ∈ (Finset.univ : Finset (Fin r)),
        ∫⁻ t, ENNReal.ofReal (Real.exp (-(b' * |h u p - t|))) = ENNReal.ofReal (2 / b') := by
      intro p _
      rw [lintegral_sub_left_eq_self (fun t : ℝ => ENNReal.ofReal (Real.exp (-(b' * |t|)))) (h u p),
        lintegral_exp_neg_mul_abs hb'pos]
    rw [Finset.prod_congr rfl hone, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  unfold nu
  rw [lintegral_map hgm hcoord_meas]
  calc ∫⁻ cu, ENNReal.ofReal (Real.exp (-(b * ∑ i, |w i - coordMap r n cu i|)))
        ∂(volume.prod (Qlam (n - r) lam))
      ≤ ∫⁻ cu, F cu ∂(volume.prod (Qlam (n - r) lam)) := lintegral_mono hpt
    _ = ∫⁻ u, ∫⁻ c, F (c, u) ∂volume ∂(Qlam (n - r) lam) :=
        lintegral_prod_symm _ hFm.aemeasurable
    _ = ENNReal.ofReal (2 / b') ^ r := by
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
  refine ⟨ENNReal.ofReal (2 ^ (n - (k + 1))) * J⁻¹ * ENNReal.ofReal (2 / (b / (k + 1 : ℕ))) ^ (k + 1),
    ENNReal.mul_ne_top (ENNReal.mul_ne_top ENNReal.ofReal_ne_top (ENNReal.inv_ne_top.mpr hJ0))
      (ENNReal.pow_ne_top ENNReal.ofReal_ne_top), fun lam hlam => ?_⟩
  set g : (Fin n → ℝ) → ℝ≥0∞ := fun θ => ENNReal.ofReal (Real.exp (-(b * ∑ i, |y i - θ i|)))
  have hgm : Measurable g := by fun_prop
  -- pointwise: randWeight ≤ 2^m · priorDens · g
  have hpt : ∀ θ, randWeight τ σ k n y θ lam ≤
      ENNReal.ofReal (2 ^ (n - (k + 1))) * (priorDens (k + 1) n lam θ * g θ) := by
    intro θ
    unfold randWeight postWeight priorDens
    simp only [g]
    rw [← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity),
      ← ENNReal.ofReal_mul (by positivity)]
    apply ENNReal.ofReal_le_ofReal
    have hS : b * ∑ i, |y i - θ i| ≤ (∑ i, checkLoss τ (y i - θ i)) / σ := by
      rw [hb, div_mul_eq_mul_div, Finset.mul_sum, Finset.sum_div, Finset.sum_div]
      exact Finset.sum_le_sum fun i _ =>
        div_le_div_of_nonneg_right (min_mul_abs_le_checkLoss τ (y i - θ i)) hσ.le
    simp only [mul_assoc, ← Real.exp_add]
    rw [← mul_assoc, ← mul_pow, mul_div_cancel₀ _ two_ne_zero]
    gcongr
    rw [neg_div]
    linarith
  -- `∫ priorDens · g = J⁻¹ ∫ g dν`
  have hnuint : ∫⁻ θ, g θ ∂(nu (k + 1) n lam) = J * ∫⁻ θ, priorDens (k + 1) n lam θ * g θ := by
    rw [hnu lam hlam, lintegral_smul_measure,
      lintegral_withDensity_eq_lintegral_mul _ (measurable_priorDens _ n lam) hgm, smul_eq_mul]
    rfl
  have hbound := lintegral_nu_exp_le (k + 1) n (Nat.succ_pos k) hn lam hlam b hbpos y
  calc ∫⁻ θ, randWeight τ σ k n y θ lam
      ≤ ∫⁻ θ, ENNReal.ofReal (2 ^ (n - (k + 1))) * (priorDens (k + 1) n lam θ * g θ) :=
        lintegral_mono hpt
    _ = ENNReal.ofReal (2 ^ (n - (k + 1))) * (J⁻¹ * ∫⁻ θ, g θ ∂(nu (k + 1) n lam)) := by
        rw [hnuint, ← mul_assoc J⁻¹, ENNReal.inv_mul_cancel hJ0 hJtop, one_mul]
        exact lintegral_const_mul _ ((measurable_priorDens _ n lam).mul hgm)
    _ ≤ _ := by rw [mul_assoc]; gcongr

/-! ## Propriety -/

lemma ae_pos_of_Iic (G : Measure ℝ) (hG : G (Set.Iic 0) = 0) : ∀ᵐ lam ∂G, 0 < lam := by
  simpa only [ae_iff, not_lt, Set.Iic] using hG

lemma randWeight_pos (τ σ : ℝ) (k n : ℕ) (y θ : Fin n → ℝ) {lam : ℝ} (hlam : 0 < lam) :
    0 < randWeight τ σ k n y θ lam := by
  unfold randWeight postWeight
  positivity

lemma mixWeight_pos (τ σ : ℝ) (G : Measure ℝ) [IsProbabilityMeasure G] (hG : G (Set.Iic 0) = 0)
    (k n : ℕ) (y θ : Fin n → ℝ) : 0 < mixWeight τ σ G k n y θ := by
  unfold mixWeight
  rw [pos_iff_ne_zero]
  intro h0
  have hae := (lintegral_eq_zero_iff ((measurable_randWeight τ σ k n).comp
    (measurable_const.prodMk (measurable_const.prodMk measurable_id)))).mp h0
  obtain ⟨lam, hzero, hlam⟩ := (hae.and (ae_pos_of_Iic G hG)).exists
  exact (randWeight_pos τ σ k n y θ hlam).ne' hzero

lemma volume_univ_ne_zero (n : ℕ) : (volume : Measure (Fin n → ℝ)) Set.univ ≠ 0 := by
  apply ne_of_gt
  calc
    0 < (volume : Measure (Fin n → ℝ)) (Set.univ.pi fun _ => Set.Icc (0 : ℝ) 1) := by
      rw [volume_pi_pi]
      simp
    _ ≤ _ := measure_mono (Set.subset_univ _)

lemma lintegral_mixWeight_pos (τ σ : ℝ) (G : Measure ℝ) [IsProbabilityMeasure G]
    (hG : G (Set.Iic 0) = 0) (k n : ℕ) (y : Fin n → ℝ) : 0 < ∫⁻ θ, mixWeight τ σ G k n y θ := by
  rw [pos_iff_ne_zero]
  intro h0
  have hae := (lintegral_eq_zero_iff (measurable_mixWeight τ σ G k n y)).mp h0
  have hnull : (volume : Measure (Fin n → ℝ)) Set.univ = 0 :=
    measure_mono_null (fun θ _ => (mixWeight_pos τ σ G hG k n y θ).ne') hae
  exact volume_univ_ne_zero n hnull

lemma lintegral_mixWeight_lt_top (k n : ℕ) (hn : k + 1 < n) (τ σ : ℝ) (hτ0 : 0 < τ) (hτ1 : τ < 1)
    (hσ : 0 < σ) (G : Measure ℝ) [IsProbabilityMeasure G] (hG : G (Set.Iic 0) = 0)
    (y : Fin n → ℝ) : ∫⁻ θ, mixWeight τ σ G k n y θ < ∞ := by
  obtain ⟨C, hC, hle⟩ := lintegral_randWeight_le k n hn τ σ hτ0 hτ1 hσ y
  rw [← setLIntegral_univ, setLIntegral_mixWeight]
  simp only [Measure.restrict_univ]
  calc ∫⁻ lam, (∫⁻ θ, randWeight τ σ k n y θ lam) ∂G ≤ ∫⁻ _lam, C ∂G :=
        lintegral_mono_ae ((ae_pos_of_Iic G hG).mono fun lam hlam => hle lam hlam)
    _ = C := by rw [lintegral_const, measure_univ, mul_one]
    _ < ∞ := hC.lt_top

/-- **Propriety** (`PosteriorProperStatement`), at every `σ > 0`. -/
theorem posterior_proper : PosteriorProperStatement := by
  intro k n hn τ σ hτ0 hτ1 hσ G hGp hG y
  have hpos := lintegral_mixWeight_pos τ σ G hG k n y
  have htop := lintegral_mixWeight_lt_top k n hn τ σ hτ0 hτ1 hσ G hG y
  refine ⟨hpos, htop, ⟨?_⟩⟩
  rw [randPosterior_apply τ σ G k n y MeasurableSet.univ, setLIntegral_univ]
  exact ENNReal.inv_mul_cancel hpos.ne' htop.ne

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
  set K : ℝ≥0∞ := J * dataFactor τ k n y θs with hK
  have hK0 : K ≠ 0 := mul_ne_zero hJ0 (dataFactor_ne_zero τ k n y θs)
  have hKtop : K ≠ ∞ := ENNReal.mul_ne_top hJtop (dataFactor_ne_top τ k n y θs)
  have hint : ∀ B', MeasurableSet B' →
      ∫⁻ lam, Nmass (k + 1) τ lam y θs B' ∂G = K * ∫⁻ θ in B', mixWeight τ 1 G k n y θ := by
    intro B' hB'
    rw [setLIntegral_mixWeight, ← lintegral_const_mul' K _ hKtop]
    apply lintegral_congr_ae
    filter_upwards [ae_pos_of_Iic G hG] with lam hlam
    exact hJ τ y θs lam hlam B' hB'
  obtain ⟨hpos, htop, _⟩ := posterior_proper k n hn τ 1 hτ0 hτ1 one_pos G hGp hG y
  have huniv := hint Set.univ MeasurableSet.univ
  rw [setLIntegral_univ] at huniv
  rw [huniv]
  refine ⟨ENNReal.mul_pos hK0 hpos.ne', ENNReal.mul_lt_top hKtop.lt_top htop, ?_⟩
  rw [hint B hB, ENNReal.mul_div_mul_left _ _ hK0 hKtop, randPosterior_apply τ 1 G k n y hB,
    div_eq_mul_inv, mul_comm]

end BQTF.RandLam
