import BQTF.NonVacuity
import BQTF.RandLam.GammaPrior

/-! Examples satisfying the data and prior hypotheses of the random-penalty theorem. -/

open MeasureTheory Set

noncomputable section

namespace BQTF.RandLam

open BQTF.NonVacuity (unif01 dataHyp_unif)

/-- The point mass at the lower window endpoint satisfies the prior conditions for every
threshold `n₁` and every nonnegative `B₁`. -/
theorem priorConditions_dirac (k n₁ : ℕ) {κ κ' B₁ : ℝ}
    (hκ : 0 < κ) (hκ' : κ ≤ κ') (hB₁ : 0 ≤ B₁) :
    PriorConditions k (fun n => Measure.dirac (ell κ k n)) κ κ' B₁ n₁ := by
  have hell n (hn : k + 1 < n) : 0 < ell κ k n := by
    have hn₀ : 0 < (n : ℝ) := Nat.cast_pos.mpr (by omega)
    unfold ell lamSeq
    positivity
  refine ⟨fun _ _ => inferInstance, ?_, ?_, ?_⟩
  · intro n hn
    simp [Measure.dirac_apply' _ measurableSet_Iic, (hell n hn).not_ge]
  · intro n _ _
    have hmem : ell κ k n ∈ Icc (ell κ k n) (lamSeq κ' k n) := by
      refine ⟨le_rfl, ?_⟩
      unfold ell lamSeq
      exact mul_le_mul_of_nonneg_right hκ' (by positivity)
    rw [Measure.dirac_apply_of_mem hmem, ← ENNReal.ofReal_one]
    exact ENNReal.ofReal_le_ofReal
      (Real.exp_le_one_iff.mpr (neg_nonpos.mpr (by positivity)))
  · intro n _
    simp [Measure.dirac_apply' _ measurableSet_Ioo]

/-- The point-mass prior and uniform data at the median satisfy the hypotheses jointly. -/
theorem dirac_uniform_hyps (k n₁ : ℕ) {κ κ' B₁ : ℝ}
    (hκ : 0 < κ) (hκ' : κ ≤ κ') (hB₁ : 0 ≤ B₁) :
    PriorConditions k (fun n => Measure.dirac (ell κ k n)) κ κ' B₁ n₁ ∧
      ∀ n : ℕ, DataHyp k n (1 / 2) (fun _ => unif01) (fun _ => 1 / 2) (1 / 4) 1 1 0 :=
  ⟨priorConditions_dirac k n₁ hκ hκ' hB₁,
    fun n => dataHyp_unif k n (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

/-- The truncated Gamma prior and uniform data at the median also satisfy the hypotheses
jointly, with `B₁ = 1`. -/
theorem gamma_uniform_hyps (k : ℕ) (hk : 1 ≤ k) {a b κ κ' : ℝ}
    (ha : 0 < a) (hb : 0 < b) (hκ : 0 < κ) (hκ' : κ < κ') :
    ∃ n₁ : ℕ, PriorConditions k (truncGamma a b κ k) κ κ' 1 n₁ ∧
      ∀ n : ℕ, DataHyp k n (1 / 2) (fun _ => unif01) (fun _ => 1 / 2) (1 / 4) 1 1 0 := by
  obtain ⟨n₁, hprior⟩ := (trunc_gamma k hk a b κ κ' ha hb hκ hκ').2.2
  exact ⟨n₁, hprior,
    fun n => dataHyp_unif k n (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

/-- The random-penalty conclusion for uniform data and a point-mass prior at order one. -/
example (hmain : RandMainStatement) :
    ∃ (M C : ℝ) (n₀ : ℕ), 0 < M ∧ 0 < C ∧ ∀ n, n₀ ≤ n →
      RandConclusion 1 n (1 / 2) 1 (Measure.dirac (ell 1 1 n))
        (fun _ => unif01) (fun _ => 1 / 2) M C := by
  have ⟨hprior, hdata⟩ := dirac_uniform_hyps 1 0 one_pos (le_rfl : (1 : ℝ) ≤ 1)
    (le_rfl : (0 : ℝ) ≤ 0)
  obtain ⟨M, C, hM, hC, hthreshold⟩ :=
    hmain 1 le_rfl 1 1 1 0 (1 / 4) 1 1 0 one_pos one_pos le_rfl le_rfl (by norm_num) one_pos
  obtain ⟨n₀, h⟩ := hthreshold 0
  exact ⟨M, C, n₀, hM, hC, fun n hn =>
    h _ hprior n hn (1 / 2) (by norm_num) (by norm_num) _ _ (hdata n)⟩

/-- The random-penalty conclusion for uniform data and the truncated Gamma prior at order one.
The constants `M` and `C` work for all positive shape and rate parameters. -/
example (hmain : RandMainStatement) :
    ∃ (M C : ℝ), 0 < M ∧ 0 < C ∧ ∀ (a b : ℝ), 0 < a → 0 < b → ∃ n₀ : ℕ,
      ∀ n, n₀ ≤ n → RandConclusion 1 n (1 / 2) 1 (truncGamma a b 1 1 n)
        (fun _ => unif01) (fun _ => 1 / 2) M C := by
  obtain ⟨M, C, hM, hC, hthreshold⟩ :=
    rand_main_gamma_of hmain trunc_gamma 1 le_rfl 1 1 2 (1 / 4) 1 1 0
      one_pos one_pos (by norm_num) (by norm_num) one_pos
  refine ⟨M, C, hM, hC, fun a b ha hb => ?_⟩
  obtain ⟨n₀, h⟩ := hthreshold a b ha hb
  exact ⟨n₀, fun n hn => h n hn (1 / 2) (by norm_num) (by norm_num) _ _
    (dataHyp_unif 1 n (by norm_num) (by norm_num) (by norm_num) (by norm_num))⟩

end BQTF.RandLam
