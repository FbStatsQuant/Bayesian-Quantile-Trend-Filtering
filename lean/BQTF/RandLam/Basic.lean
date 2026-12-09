import BQTF.RandLam.Spec
import BQTF.Coord
import BQTF.CheckLoss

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

@[fun_prop]
lemma measurable_priorDens (r n : ℕ) (lam : ℝ) : Measurable (priorDens r n lam) :=
  (measurable_priorDens_pair r n).comp (measurable_const.prodMk measurable_id)

/-- `ν_λ = J • Leb.withDensity (priorDens λ)` with one `J ∈ (0, ∞)` for every `λ > 0`. -/
theorem nu_eq_smul_withDensity (r n : ℕ) (hr : 1 ≤ r) (hn : r < n) :
    ∃ J : ℝ≥0∞, J ≠ 0 ∧ J ≠ ∞ ∧ ∀ lam : ℝ, 0 < lam →
      nu r n lam = J • (volume : Measure (Fin n → ℝ)).withDensity (priorDens r n lam) := by
  obtain ⟨J, hJ0, hJtop, hJmap⟩ := map_coordMap_volume_prod r n hr hn
  refine ⟨J, hJ0, hJtop, fun lam hlam => ?_⟩
  have hcoord_meas : Measurable (coordMap r n) :=
    (coordLinear r n).continuous_of_finiteDimensional.measurable
  have hprod_wd : (volume : Measure (Fin r → ℝ)).prod (Qlam (n - r) lam) =
      ((volume : Measure (Fin r → ℝ)).prod (volume : Measure (Fin (n - r) → ℝ))).withDensity
        (fun cu => priorDens r n lam (coordMap r n cu)) := by
    rw [Qlam_eq_withDensity _ lam hlam, prod_withDensity_right (by unfold l1norm; fun_prop)]
    congr 1; ext cu
    simp only [priorDens, (coordMap_bijective r n hr hn).2 cu]
  rw [nu, hprod_wd]
  ext B hB
  rw [Measure.map_apply hcoord_meas hB, withDensity_apply _ (hcoord_meas hB),
    ← setLIntegral_map hB (measurable_priorDens r n lam) hcoord_meas, hJmap, Measure.smul_apply,
    withDensity_apply _ hB, setLIntegral_smul_measure]

/-- For `λ ≤ 0` and `n > r`, `ν_λ = 0`, so `N_λ = 0`: the Laplace "law" is the zero measure (its
density is `≤ 0`). -/
lemma nu_of_nonpos (r n : ℕ) (hn : r < n) {lam : ℝ} (hlam : lam ≤ 0) : nu r n lam = 0 := by
  have hL : laplace lam = 0 := by
    rw [laplace, ← withDensity_zero]
    congr with x
    exact ENNReal.ofReal_eq_zero.mpr (mul_nonpos_of_nonpos_of_nonneg (by linarith) (by positivity))
  have hQ : Qlam (n - r) lam = 0 := by
    rw [Qlam, hL, ← Measure.measure_univ_eq_zero, Measure.pi_univ]
    exact Finset.prod_eq_zero (Finset.mem_univ ⟨0, Nat.sub_pos_of_lt hn⟩) (by simp)
  rw [nu, hQ, Measure.prod_zero, Measure.map_zero]

lemma measurable_randWeight (τ σ : ℝ) (k n : ℕ) :
    Measurable (fun p : (Fin n → ℝ) × (Fin n → ℝ) × ℝ => randWeight τ σ k n p.1 p.2.1 p.2.2) := by
  simp_rw [randWeight, postWeight, checkLoss_eq_max]
  unfold l1norm diffOp
  fun_prop

@[fun_prop]
lemma measurable_randWeight_comp {α : Type*} [MeasurableSpace α] (τ σ : ℝ) (k n : ℕ)
    {f g : α → Fin n → ℝ} {h : α → ℝ} (hf : Measurable f) (hg : Measurable g)
    (hh : Measurable h) : Measurable fun a => randWeight τ σ k n (f a) (g a) (h a) :=
  (measurable_randWeight τ σ k n).comp (hf.prodMk (hg.prodMk hh))

/-- The data factor `e^{∑ ρ_τ(y_i − θ*_i)} 2^{−m}` that links `N_λ` and `randWeight`. -/
def dataFactor (τ : ℝ) (k n : ℕ) (y θs : Fin n → ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal (Real.exp (∑ i, checkLoss τ (y i - θs i))) *
    ENNReal.ofReal ((1 / 2 : ℝ) ^ (n - (k + 1)))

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
  have hmeasL : Measurable (fun θ : Fin n → ℝ =>
      ENNReal.ofReal (Real.exp (-lossHat τ (y - θs) (θ - θs)))) := by
    simp_rw [lossHat, checkLoss_eq_max]
    fun_prop
  have hpt : ∀ θ : Fin n → ℝ,
      priorDens (k + 1) n lam θ * ENNReal.ofReal (Real.exp (-lossHat τ (y - θs) (θ - θs))) =
        dataFactor τ k n y θs * randWeight τ 1 k n y θ lam := by
    intro θ
    unfold priorDens dataFactor randWeight postWeight lossHat
    rw [← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity),
      ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity)]
    congr 1
    simp only [Pi.sub_apply, sub_sub_sub_cancel_right, Finset.sum_sub_distrib, div_one]
    simp only [div_pow, sub_eq_add_neg, neg_add_rev, neg_neg, Real.exp_add, Real.exp_neg]
    ring
  unfold Nmass
  rw [hnu lam hlam, setLIntegral_smul_measure,
    setLIntegral_withDensity_eq_setLIntegral_mul _ (measurable_priorDens _ n lam) hmeasL hB]
  simp_rw [Pi.mul_apply, hpt]
  rw [lintegral_const_mul _ (by fun_prop), smul_eq_mul, mul_assoc]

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
    · simp [hp, hJ τ p.1 θs p.2 hp B hB]
    · simp [hp, Nmass, nu_of_nonpos (k + 1) n hn (not_lt.mp hp)]
  rw [heq]
  refine (Measurable.mul ?_ (Measurable.lintegral_prod_right (by fun_prop))).indicator
    (measurableSet_lt measurable_const measurable_snd)
  simp_rw [dataFactor, checkLoss_eq_max]
  fun_prop

end BQTF.RandLam
