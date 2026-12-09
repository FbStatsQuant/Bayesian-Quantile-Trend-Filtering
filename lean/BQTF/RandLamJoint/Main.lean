import BQTF.RandLamJoint.Constraint
import BQTF.RandLamJoint.Posterior
import BQTF.RandLamJoint.Product
import BQTF.RandLamJoint.SupNormScale
import BQTF.RandLam.Final

/-!
# Theorem 2 (joint levels, random penalties)

`rand_joint_theorem : RandJointStatement`, from `Product`, `SupNormScale`, `Constraint`,
`Posterior` and `BQTF.RandLam.rand_main_theorem` (proof of Theorem 2,
`paper/sections/appendix_theory.tex`, A.12).

Constants, with `M_j, C_j` the constants of `rand_main_theorem` at `σ₀ = σ_{0j}` and `c_j` that of
`sup_norm` at `σ = σ_{0j}`:
* `M = max_j M_j` (the far set is antitone in `M`, so each level's bound at `M_j` covers `M`);
* `C = ∑_j (2 C_j + c_j)`;
* `n₀` past which `k + 1 < n`, `n_0^{(j)} ≤ n`, `N_{sup,j} ≤ n`, `s_{j,n} ≤ g₀/2` for every `j`,
  and `∑_j ofReal η_{j,n} ≤ 1/2`, with `g₀ = gapConst L gmin f̄`.

`M` and `C` are chosen before `gmin` and `n₁`, and `n₀` after them. If `f̄ ≤ 0` the hypotheses are
contradictory (`fl_le_fu_of_dataHyp`), and `n₀ = 1` serves.

Transfer: on `Ω_sup = ⋂_j Ω_j`, `Π^⊗(𝒞ᶜ ∣ y) ≤ 1/2` (`prodPosterior_compl_orderSet_le`), so
`Π_𝒞(U ∣ y) ≤ 2 ∑_j Π_j(A_j ∣ y)` (`randJointPosterior_eq_cond` and `prodPosterior_eval_le`);
outside, `Π_𝒞(U ∣ y) ≤ 1` (`joint_posterior_proper`).
-/

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal

noncomputable section

namespace BQTF.RandLamJoint

open BQTF BQTF.RandLam

/-- **Theorem 2** (`thm:joint`), joint posterior contraction with independent random penalties. -/
theorem rand_joint_theorem : RandJointStatement := by
  intro k hk J hJ σ₀ hσ₀ κ κ' B₁ L fl fu Vb hκ hκκ' hB₁ hL hfl
  let first : Fin J := ⟨0, by omega⟩
  -- Theorem 1 and sup-norm concentration at each level, at `σ₀ = σ_{0j}`: constants before `n₁`.
  choose Ml Cl hMl hCl hMain using
    fun j => rand_main_theorem k hk (σ₀ j) κ κ' B₁ L fl fu Vb (hσ₀ j) hκ hκκ' hB₁ hL hfl
  choose c hc hSupL using
    fun j => sup_norm (hσ₀ j) k hk κ κ' B₁ L fl fu Vb hκ hκκ' hB₁ hL hfl
  have hlevels : (Finset.univ : Finset (Fin J)).Nonempty := ⟨first, Finset.mem_univ _⟩
  let M := Finset.univ.sup' hlevels Ml
  have hMle (j : Fin J) : Ml j ≤ M := Finset.le_sup' Ml (Finset.mem_univ j)
  refine ⟨M, ∑ j, (2 * Cl j + c j), (hMl first).trans_le (hMle first),
    Finset.sum_pos (fun j _ => by linarith [hCl j, hc j]) hlevels, ?_⟩
  intro gmin hgmin n₁
  by_cases hfu : fu ≤ 0
  · exact ⟨1, fun G _ n hn τ _ μ θs hdata =>
      ((hfl.trans_le (fl_le_fu_of_dataHyp hn hL (hdata first))).not_ge hfu).elim⟩
  have hg : 0 < gapConst L gmin fu := gapConst_pos hL hgmin (lt_of_not_ge hfu)
  choose nMain hMainN using fun j => hMain j n₁
  choose s η NSup hs hη hSupN using fun j => hSupL j n₁
  -- The eventual conditions on `n₀`.
  obtain ⟨n₀, hn₀⟩ : ∃ n₀, ∀ n ≥ n₀,
      k + 1 < n ∧ (∀ l, nMain l ≤ n ∧ NSup l ≤ n ∧ s l n ≤ gapConst L gmin fu / 2) ∧
        ∑ l, ENNReal.ofReal (η l n) ≤ 1 / 2 := by
    refine eventually_atTop.mp <|
      (eventually_gt_atTop (k + 1)).and ((eventually_all.mpr fun l => ?_).and ?_)
    · exact (eventually_ge_atTop (nMain l)).and ((eventually_ge_atTop (NSup l)).and
        ((hs l).eventually (eventually_le_nhds (half_pos hg))))
    · have ht : Tendsto (fun n => ∑ l, ENNReal.ofReal (η l n)) atTop (𝓝 0) := by
        simpa using tendsto_finsetSum Finset.univ fun l _ => ENNReal.tendsto_ofReal (hη l)
      exact ht.eventually (eventually_le_nhds (ENNReal.half_pos one_ne_zero))
  refine ⟨n₀, fun G hG n hn τ hτ μ θs hdata => ?_⟩
  obtain ⟨hnk, hlev, hη_n⟩ := hn₀ n hn
  have hGp : IsProbabilityMeasure (G n) := hG.prob n hnk
  have hGpos : G n (Set.Iic 0) = 0 := hG.pos n hnk
  -- Theorem 1 and the sup-norm events at each level.
  have hRC (j : Fin J) :=
    hMainN j G hG n (hlev j).1 (τ j) (hτ.mem j).1 (hτ.mem j).2 μ (θs j) (hdata j)
  choose Ω hΩm hΩP hΩpost using fun j =>
    hSupN j G hG n (hlev j).2.1 (τ j) (hτ.mem j).1 (hτ.mem j).2 μ (θs j) (hdata j)
  refine ⟨measurable_randJointPosterior τ σ₀ (G n) k n _, ?_⟩
  let P := Measure.pi μ
  let bad := ⋃ l, (Ω l)ᶜ
  have hbad : MeasurableSet bad := MeasurableSet.iUnion fun l => (hΩm l).compl
  have hmr : 0 ≤ massRate k n := Real.rpow_nonneg (Nat.cast_nonneg n) _
  let F y := randJointPosterior τ σ₀ (G n) k n y (jointFarSet k θs M)
  let g j y := randPosterior (τ j) (σ₀ j) (G n) k n y (farSet k (θs j) (Ml j))
  -- At each `y`: `Π_𝒞(U ∣ y) ≤ 2 ∑_j Π_j(A_j ∣ y) + 1_{Ω_supᶜ}(y)`.
  have hpt (y : Fin n → ℝ) : F y ≤ 2 * ∑ j, g j y + bad.indicator 1 y := by
    by_cases hy : y ∈ bad
    · -- Outside `Ω_sup`: `Π_𝒞 ≤ 1`.
      have := (joint_posterior_proper k n J hnk τ σ₀ hτ.mem hσ₀ (G n) hGp hGpos y).2.2
      exact prob_le_one.trans (by simp [hy])
    -- On `Ω_sup`: the constraint, `Π^⊗(𝒞ᶜ ∣ y) ≤ 1/2`, so `Π^⊗(𝒞 ∣ y)⁻¹ ≤ 2`.
    have hyΩ : ∀ l, y ∈ Ω l := by simpa [bad] using hy
    have : ∀ l, IsProbabilityMeasure (randPosterior (τ l) (σ₀ l) (G n) k n y) := fun l =>
      (posterior_proper k n hnk (τ l) (σ₀ l) (hτ.mem l).1 (hτ.mem l).2 (hσ₀ l)
        (G n) hGp hGpos y).2.2
    set Pc := prodPosterior τ σ₀ (G n) k n y
    have : IsProbabilityMeasure Pc := Measure.pi.instIsProbabilityMeasure _
    have hinv : (Pc (orderSet J n))⁻¹ ≤ 2 := by
      have hCc := (prodPosterior_compl_orderSet_le hτ hL hfl hdata y (fun l => s l n)
        fun l => (hlev l).2.2).trans ((Finset.sum_le_sum fun l _ => hΩpost l y (hyΩ l)).trans hη_n)
      rw [ENNReal.inv_le_iff_inv_le, ← compl_compl (orderSet J n),
        prob_compl_eq_one_sub (measurableSet_orderSet J n).compl]
      simpa [one_div] using tsub_le_tsub_left hCc 1
    -- The transfer: union bound under `Π_𝒞`, Lemma `pf:lem:cond` at each level, the factor 2.
    rw [Set.indicator_of_notMem hy, add_zero, Finset.mul_sum]
    refine (measure_mono (jointFarSet_eq_iUnion k θs M).le).trans
      ((measure_iUnion_fintype_le _ _).trans (Finset.sum_le_sum fun j _ => ?_))
    rw [randJointPosterior_eq_cond k n hnk τ σ₀ hτ.mem hσ₀ (G n) hGpos y, div_eq_mul_inv,
      mul_comm]
    exact mul_le_mul' hinv ((prodPosterior_eval_le j _).trans' (measure_mono fun Θ hΘ =>
      (mul_le_mul_of_nonneg_right (hMle j) (Real.rpow_nonneg (Nat.cast_nonneg n) _)).trans_lt
        hΘ.1))
  -- The expectation: `E Π_𝒞(U) ≤ 2 ∑_j E Π_j(A_j) + P(Ω_supᶜ)`, then Theorem 1 at each level and
  -- the union bound `P(Ω_supᶜ) ≤ ∑_l P(Ω_lᶜ)`.
  refine (lintegral_mono hpt).trans ?_
  rw [lintegral_add_right _ (measurable_one.indicator hbad), lintegral_indicator_one hbad,
    lintegral_const_mul' 2 _ (by simp), lintegral_finsetSum _ fun j _ => (hRC j).1]
  refine (add_le_add (mul_le_mul' le_rfl (Finset.sum_le_sum fun j _ => (hRC j).2))
    ((measure_iUnion_fintype_le _ _).trans (Finset.sum_le_sum fun l _ => hΩP l))).trans_eq ?_
  rw [Finset.sum_mul, ENNReal.ofReal_sum_of_nonneg fun j _ => by nlinarith [hCl j, hc j],
    Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [add_mul, ENNReal.ofReal_add (by nlinarith [hCl j]) (by nlinarith [hc j]), mul_assoc,
    ENNReal.ofReal_mul zero_le_two, ENNReal.ofReal_ofNat]

end BQTF.RandLamJoint
