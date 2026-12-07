import BQTF.RandLam.Spec
import BQTF.Coord

/-!
# Random penalty: shared foundations

Owner: Opus CW (drafted by LD). Shared by every `BQTF/RandLam/` module.

* `nu_eq_smul_withDensity`: the prior `ν_λ` of `θ` given `λ` has the Lebesgue density
  `J (λ/2)^m e^{−λ‖Dθ‖₁}`, with `J ∈ (0, ∞)` the Jacobian factor of `(c, u) ↦ Nc + Su`, which
  does not depend on `λ` (Appendix A.5 (`pf:sec:mix`), first sentences).
* `Nmass_eq_randWeight`: `N_λ(B) = J e^{∑ρ_τ(Z_i)} 2^{−m} ∫_B λ^m e^{⋯} dθ` for `λ > 0`, the
  bridge between `Nmass` (fixed-penalty proofs) and `randWeight` (the random-penalty Spec).
* measurability of `randWeight` and of `(y, λ) ↦ N_λ(B)`.
-/

open MeasureTheory ProbabilityTheory Finset
open scoped ENNReal

noncomputable section

namespace BQTF.RandLam

open BQTF

/-- The density of `ν_λ` with respect to Lebesgue measure, without the factor `J`:
`(λ/2)^m e^{−λ‖D^{(r)}θ‖₁}`, `m = n − r`. -/
def priorDens (r n : ℕ) (lam : ℝ) (θ : Fin n → ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal ((lam / 2) ^ (n - r) * Real.exp (-(lam * l1norm (diffOp r n θ))))

lemma measurable_priorDens_pair (r n : ℕ) :
    Measurable (fun p : ℝ × (Fin n → ℝ) => priorDens r n p.1 p.2) := by
  unfold priorDens l1norm diffOp
  fun_prop

lemma measurable_priorDens (r n : ℕ) (lam : ℝ) : Measurable (priorDens r n lam) :=
  (measurable_priorDens_pair r n).comp (measurable_const.prodMk measurable_id)

/-- `ν_λ = J • Leb.withDensity (priorDens λ)` with one `J ∈ (0, ∞)` for every `λ > 0`. -/
theorem nu_eq_smul_withDensity (r n : ℕ) (hr : 1 ≤ r) (hn : r < n) :
    ∃ J : ℝ≥0∞, J ≠ 0 ∧ J ≠ ∞ ∧ ∀ lam : ℝ, 0 < lam →
      nu r n lam = J • (volume : Measure (Fin n → ℝ)).withDensity (priorDens r n lam) := by
  obtain ⟨J, hJ0, hJtop, hJmap⟩ := map_coordMap_volume_prod r n hr hn
  refine ⟨J, hJ0, hJtop, fun lam hlam => ?_⟩
  let m := n - r
  have hcoord_meas : Measurable (coordMap r n) :=
    (coordLinear r n).continuous_of_finiteDimensional.measurable
  have hprod_wd : (volume : Measure (Fin r → ℝ)).prod (Qlam m lam) =
      ((volume : Measure (Fin r → ℝ)).prod (volume : Measure (Fin m → ℝ))).withDensity
        (fun cu => priorDens r n lam (coordMap r n cu)) := by
    rw [Qlam_eq_withDensity m lam hlam, prod_withDensity_right (by unfold l1norm; fun_prop)]
    congr 1; ext cu
    simp only [priorDens, (coordMap_bijective r n hr hn).2 cu, m]
  unfold nu
  rw [hprod_wd]
  ext B hB
  rw [Measure.map_apply hcoord_meas hB, withDensity_apply _ (hcoord_meas hB),
    ← setLIntegral_map hB (measurable_priorDens r n lam) hcoord_meas, hJmap, Measure.smul_apply,
    withDensity_apply _ hB, setLIntegral_smul_measure]

/-- For `λ ≤ 0` the Laplace "law" is the zero measure (its density is `≤ 0`). -/
lemma laplace_of_nonpos {lam : ℝ} (hlam : lam ≤ 0) : laplace lam = 0 := by
  unfold laplace
  have h : (fun x => ENNReal.ofReal (laplacePDF lam x)) = 0 := by
    funext x
    apply ENNReal.ofReal_eq_zero.mpr
    unfold laplacePDF
    exact mul_nonpos_of_nonpos_of_nonneg (by linarith) (Real.exp_pos _).le
  rw [h, withDensity_zero]

/-- For `λ ≤ 0` and `n > r`, `ν_λ = 0`, so `N_λ = 0`. -/
lemma nu_of_nonpos (r n : ℕ) (hn : r < n) {lam : ℝ} (hlam : lam ≤ 0) : nu r n lam = 0 := by
  have hm : 0 < n - r := Nat.sub_pos_of_lt hn
  have hQ : Qlam (n - r) lam = 0 := by
    unfold Qlam
    rw [laplace_of_nonpos hlam]
    apply Measure.measure_univ_eq_zero.mp
    rw [Measure.pi_univ]
    exact Finset.prod_eq_zero (Finset.mem_univ ⟨0, hm⟩) (by simp)
  unfold nu
  rw [hQ, Measure.prod_zero, Measure.map_zero]

lemma measurable_randWeight (τ σ : ℝ) (k n : ℕ) :
    Measurable (fun p : (Fin n → ℝ) × (Fin n → ℝ) × ℝ => randWeight τ σ k n p.1 p.2.1 p.2.2) := by
  unfold randWeight postWeight checkLoss l1norm diffOp
  refine Measurable.mul (by fun_prop) (ENNReal.measurable_ofReal.comp (Real.measurable_exp.comp ?_))
  refine Measurable.sub (Measurable.div_const (Measurable.neg ?_) σ) ?_
  · refine Finset.measurable_sum _ fun i _ => ?_
    have hsub : Measurable (fun p : (Fin n → ℝ) × (Fin n → ℝ) × ℝ => p.1 i - p.2.1 i) := by
      fun_prop
    refine hsub.mul (measurable_const.sub ?_)
    exact Measurable.ite (measurableSet_lt hsub measurable_const) measurable_const measurable_const
  · exact Measurable.mul (by fun_prop)
      (Finset.measurable_sum _ fun i _ => Measurable.abs (Finset.measurable_sum _ fun l _ =>
        measurable_const.mul (by fun_prop)))

/-- The data factor `e^{∑ ρ_τ(y_i − θ*_i)} 2^{−m}` that links `N_λ` and `randWeight`. -/
def dataFactor (τ : ℝ) (k n : ℕ) (y θs : Fin n → ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal (Real.exp (∑ i, checkLoss τ (y i - θs i))) *
    ENNReal.ofReal ((1 / 2 : ℝ) ^ (n - (k + 1)))

lemma dataFactor_ne_zero (τ : ℝ) (k n : ℕ) (y θs : Fin n → ℝ) : dataFactor τ k n y θs ≠ 0 :=
  mul_ne_zero (ENNReal.ofReal_pos.mpr (Real.exp_pos _)).ne'
    (ENNReal.ofReal_pos.mpr (by positivity)).ne'

lemma dataFactor_ne_top (τ : ℝ) (k n : ℕ) (y θs : Fin n → ℝ) : dataFactor τ k n y θs ≠ ∞ :=
  ENNReal.mul_ne_top ENNReal.ofReal_ne_top ENNReal.ofReal_ne_top

lemma measurable_dataFactor (τ : ℝ) (k n : ℕ) (θs : Fin n → ℝ) :
    Measurable (fun y => dataFactor τ k n y θs) := by
  unfold dataFactor checkLoss
  refine Measurable.mul (ENNReal.measurable_ofReal.comp (Real.measurable_exp.comp ?_))
    measurable_const
  refine Finset.measurable_sum _ fun i _ => ?_
  have hsub : Measurable (fun y : Fin n → ℝ => y i - θs i) :=
    (measurable_pi_apply i).sub measurable_const
  exact hsub.mul (measurable_const.sub
    (Measurable.ite (measurableSet_lt hsub measurable_const) measurable_const measurable_const))

/-- **Bridge.** For `n > k+1` there is `J ∈ (0, ∞)` (not depending on `τ, y, θ*, λ, B`) with
`N_λ(B) = J · e^{∑ρ_τ(y_i − θ*_i)} 2^{−m} · ∫_B λ^m e^{−∑ρ_τ(y_i − θ_i) − λ‖Dθ‖₁} dθ`
for every `λ > 0` and measurable `B`. -/
theorem Nmass_eq_randWeight (k n : ℕ) (hn : k + 1 < n) :
    ∃ J : ℝ≥0∞, J ≠ 0 ∧ J ≠ ∞ ∧ ∀ (τ : ℝ) (y θs : Fin n → ℝ) (lam : ℝ), 0 < lam →
      ∀ B, MeasurableSet B →
        Nmass (k + 1) τ lam y θs B =
          J * dataFactor τ k n y θs * ∫⁻ θ in B, randWeight τ 1 k n y θ lam := by
  obtain ⟨J, hJ0, hJtop, hnu⟩ := nu_eq_smul_withDensity (k + 1) n (Nat.succ_pos k) hn
  refine ⟨J, hJ0, hJtop, fun τ y θs lam hlam B hB => ?_⟩
  let r := k + 1
  let m := n - r
  have hmeasL : Measurable (fun θ : Fin n → ℝ =>
      ENNReal.ofReal (Real.exp (-lossHat τ (y - θs) (θ - θs)))) := by
    unfold lossHat checkLoss
    refine ENNReal.measurable_ofReal.comp (Real.measurable_exp.comp (Measurable.neg ?_))
    refine Finset.measurable_sum _ fun i _ => Measurable.sub ?_ measurable_const
    have hsub : Measurable (fun θ : Fin n → ℝ => (y - θs) i - (θ - θs) i) :=
      measurable_const.sub ((measurable_pi_apply i).sub measurable_const)
    exact hsub.mul (measurable_const.sub
      (Measurable.ite (measurableSet_lt hsub measurable_const) measurable_const measurable_const))
  have hpt : ∀ θ : Fin n → ℝ,
      priorDens r n lam θ * ENNReal.ofReal (Real.exp (-lossHat τ (y - θs) (θ - θs))) =
        dataFactor τ k n y θs * randWeight τ 1 k n y θ lam := by
    intro θ
    unfold priorDens dataFactor randWeight postWeight lossHat
    rw [← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity),
      ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity)]
    congr 1
    have hsub : ∀ i : Fin n, (y - θs) i - (θ - θs) i = y i - θ i := fun i => by
      change y i - θs i - (θ i - θs i) = y i - θ i; ring
    simp_rw [hsub, Pi.sub_apply]
    rw [Finset.sum_sub_distrib, div_one, div_pow, one_div_pow]
    generalize ∑ i : Fin n, checkLoss τ (y i - θ i) = S1
    generalize ∑ i : Fin n, checkLoss τ (y i - θs i) = S0
    generalize l1norm (diffOp (k + 1) n θ) = A
    have hexp : Real.exp (-(lam * A)) * Real.exp (-(S1 - S0)) =
        Real.exp S0 * Real.exp (-S1 - lam * A) := by
      rw [← Real.exp_add, ← Real.exp_add]; congr 1; ring
    have h2 : (2 : ℝ) ^ (n - (k + 1)) ≠ 0 := pow_ne_zero _ two_ne_zero
    calc lam ^ (n - (k + 1)) / 2 ^ (n - (k + 1)) * Real.exp (-(lam * A)) * Real.exp (-(S1 - S0))
        = lam ^ (n - (k + 1)) / 2 ^ (n - (k + 1)) *
            (Real.exp (-(lam * A)) * Real.exp (-(S1 - S0))) := by ring
      _ = _ := by rw [hexp]; field_simp
  unfold Nmass
  rw [hnu lam hlam, setLIntegral_smul_measure,
    setLIntegral_withDensity_eq_setLIntegral_mul _ (measurable_priorDens r n lam) hmeasL hB]
  simp_rw [Pi.mul_apply, hpt]
  have hmw : Measurable (fun θ => randWeight τ 1 k n y θ lam) :=
    (measurable_randWeight τ 1 k n).comp
      (measurable_const.prodMk (measurable_id.prodMk measurable_const))
  rw [lintegral_const_mul _ hmw, smul_eq_mul, mul_assoc]

/-- `(y, λ) ↦ N_λ(B)` is measurable, for `n > k+1` and measurable `B` (it is `0` for `λ ≤ 0`). -/
theorem measurable_Nmass_pair (k n : ℕ) (hn : k + 1 < n) (τ : ℝ) (θs : Fin n → ℝ)
    {B : Set (Fin n → ℝ)} (hB : MeasurableSet B) :
    Measurable (fun p : (Fin n → ℝ) × ℝ => Nmass (k + 1) τ p.2 p.1 θs B) := by
  obtain ⟨J, -, -, hJ⟩ := Nmass_eq_randWeight k n hn
  have heq : (fun p : (Fin n → ℝ) × ℝ => Nmass (k + 1) τ p.2 p.1 θs B) =
      Set.indicator {p : (Fin n → ℝ) × ℝ | 0 < p.2}
        (fun p => J * dataFactor τ k n p.1 θs * ∫⁻ θ in B, randWeight τ 1 k n p.1 θ p.2) := by
    funext p
    by_cases hp : 0 < p.2
    · rw [Set.indicator_of_mem (show p ∈ {p : (Fin n → ℝ) × ℝ | 0 < p.2} from hp),
        hJ τ p.1 θs p.2 hp B hB]
    · rw [Set.indicator_of_notMem (show p ∉ {p : (Fin n → ℝ) × ℝ | 0 < p.2} from hp)]
      unfold Nmass
      rw [nu_of_nonpos (k + 1) n hn (not_lt.mp hp)]
      simp
  rw [heq]
  have hint : Measurable (fun p : (Fin n → ℝ) × ℝ =>
      ∫⁻ θ in B, randWeight τ 1 k n p.1 θ p.2) := by
    have hf : Measurable (fun q : ((Fin n → ℝ) × ℝ) × (Fin n → ℝ) =>
        randWeight τ 1 k n q.1.1 q.2 q.1.2) :=
      (measurable_randWeight τ 1 k n).comp
        (measurable_fst.fst.prodMk (measurable_snd.prodMk measurable_fst.snd))
    exact hf.lintegral_prod_right'
  have hfull : Measurable (fun p : (Fin n → ℝ) × ℝ =>
      J * dataFactor τ k n p.1 θs * ∫⁻ θ in B, randWeight τ 1 k n p.1 θ p.2) :=
    (measurable_const.mul ((measurable_dataFactor τ k n θs).comp measurable_fst)).mul hint
  exact hfull.indicator (measurableSet_lt measurable_const measurable_snd)

end BQTF.RandLam
