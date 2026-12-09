import BQTF.RandLamJoint.Constraint
import BQTF.RandLamJoint.Posterior
import BQTF.RandLamJoint.Product
import BQTF.RandLamJoint.SupNorm
import BQTF.RandLam.Final

/-!
# Theorem 2 (joint levels, random penalties)

`rand_joint_theorem : RandJointStatement`, from `Product`, `SupNorm`, `Constraint`,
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

Transfer: on `Ω_sup = ⋂_j Ω_j`, `Π^⊗(𝒞ᶜ ∣ y) ≤ 1/2` (`mem_orderSet_of_near` and
`prodPosterior_eval_le`), so `Π_𝒞(U ∣ y) ≤ 2 ∑_j Π_j(A_j ∣ y)` (`randJointPosterior_eq_cond` and
`prodPosterior_eval_le`); outside, `Π_𝒞(U ∣ y) ≤ 1` (`joint_posterior_proper`).
-/

namespace BQTF.RandLamJoint

open MeasureTheory Filter Topology RandLam
open scoped ENNReal

/-- **Theorem 2** (`thm:joint`), joint posterior contraction with independent random penalties. -/
theorem rand_joint_theorem : RandJointStatement := by
  intro k hk J hJ σ₀ hσ₀ κ κ' B₁ L fl fu Vb hκ hκκ' hB₁ hL hfl
  have : NeZero J := ⟨by omega⟩
  -- Theorem 1 and sup-norm concentration at each level, at `σ₀ = σ_{0j}`: constants before `n₁`.
  choose Ml Cl hMl hCl hMain using
    fun j => rand_main_theorem k hk (σ₀ j) κ κ' B₁ L fl fu Vb (hσ₀ j) hκ hκκ' hB₁ hL hfl
  choose c hc hSupL using
    fun j => sup_norm (hσ₀ j) k hk κ κ' B₁ L fl fu Vb hκ hκκ' hB₁ hL hfl
  let M := Finset.univ.sup' Finset.univ_nonempty Ml
  have hMle j : Ml j ≤ M := Finset.le_sup' Ml (Finset.mem_univ j)
  refine ⟨M, ∑ j, (2 * Cl j + c j), (hMl 0).trans_le (hMle 0),
    Finset.sum_pos (fun j _ => by linarith [hCl j, hc j]) Finset.univ_nonempty, ?_⟩
  intro gmin hgmin n₁
  by_cases hfu : fu ≤ 0
  · exact ⟨1, fun G _ n hn τ _ μ θs hdata =>
      ((hfl.trans_le (fl_le_fu_of_dataHyp hn hL (hdata 0))).not_ge hfu).elim⟩
  choose nMain hMainN using fun j => hMain j n₁
  choose s η NSup hs hη hSupN using fun j => hSupL j n₁
  -- The eventual conditions on `n₀`.
  obtain ⟨n₀, hn₀⟩ := eventually_atTop.mp <| (eventually_gt_atTop (k + 1)).and <|
    ((tendsto_finsetSum Finset.univ fun l _ => ENNReal.tendsto_ofReal (hη l)).eventually
      (eventually_le_nhds (by simp : _ < (2⁻¹ : ℝ≥0∞)))).and <|
    eventually_all.mpr fun l => (eventually_ge_atTop (nMain l)).and <|
      (eventually_ge_atTop (NSup l)).and <| (hs l).eventually <|
        eventually_le_nhds (half_pos (gapConst_pos hL hgmin (not_le.mp hfu)))
  refine ⟨n₀, fun G hG n hn τ hτ μ θs hdata => ?_⟩
  obtain ⟨hnk, hη_n, hlev⟩ := hn₀ n hn
  have := hG.prob n hnk
  have hG0 := hG.pos n hnk
  -- Theorem 1 and the sup-norm events at each level.
  have hRC j := hMainN j _ hG n (hlev j).1 _ (hτ.1 j).1 (hτ.1 j).2 _ _ (hdata j)
  choose Ω hΩm hΩP hΩpost using fun j =>
    hSupN j _ hG n (hlev j).2.1 _ (hτ.1 j).1 (hτ.1 j).2 _ _ (hdata j)
  refine ⟨measurable_randJointPosterior _ _ _ _ _ _, ?_⟩
  let bad := ⋃ l, (Ω l)ᶜ
  have hbad := MeasurableSet.iUnion fun l => (hΩm l).compl
  -- At each `y`: `Π_𝒞(U ∣ y) ≤ 2 ∑_j Π_j(A_j ∣ y) + 1_{Ω_supᶜ}(y)`.
  refine (lintegral_mono (g := fun y =>
    2 * ∑ j, randPosterior (τ j) (σ₀ j) (G n) k n y (farSet k (θs j) (Ml j)) +
      bad.indicator 1 y) fun y => ?_).trans ?_
  · by_cases hy : y ∈ bad
    · -- Outside `Ω_sup`: `Π_𝒞 ≤ 1`.
      have := (joint_posterior_proper _ _ _ hnk _ _ hτ.1 hσ₀ _ ‹_› hG0 y).2.2
      exact prob_le_one.trans (by simp [hy])
    -- On `Ω_sup`: the constraint, `Π^⊗(𝒞ᶜ ∣ y) ≤ 1/2`, so `Π^⊗(𝒞 ∣ y)⁻¹ ≤ 2`.
    have := fun l => (posterior_proper k n hnk _ _ (hτ.1 l).1 (hτ.1 l).2 (hσ₀ l) _ ‹_› hG0 y).2.2
    have hinv : (prodPosterior τ σ₀ (G n) k n y (orderSet J n))⁻¹ ≤ 2 := by
      rw [ENNReal.inv_le_iff_inv_le, prodPosterior, ← compl_compl (orderSet J n),
        prob_compl_eq_one_sub (measurableSet_orderSet J n).compl, ← ENNReal.one_sub_inv_two]
      refine tsub_le_tsub_left (((Finset.sum_le_sum fun l _ => (prodPosterior_eval_le l _).trans <|
        hΩpost l y (not_not.mp fun h => hy (Set.mem_iUnion.mpr ⟨l, h⟩))).trans hη_n).trans' <|
        (measure_iUnion_fintype_le _ _).trans' <| measure_mono <|
        Set.compl_subset_comm.mp fun Θ hΘ => mem_orderSet_of_near hτ hL hfl hdata Θ fun l i =>
          (not_lt.mp fun h => hΘ (Set.mem_iUnion.mpr ⟨l, i, h⟩)).trans (hlev l).2.2) 1
    -- The transfer: union bound under `Π_𝒞`, Lemma `pf:lem:tp`(c) at each level, the factor 2.
    simp only [jointFarSet_eq_iUnion, Set.indicator_of_notMem hy, add_zero, Finset.mul_sum]
    refine (measure_iUnion_fintype_le _ _).trans (Finset.sum_le_sum fun j _ => ?_)
    rw [randJointPosterior_eq_cond _ _ hnk _ _ hτ.1 hσ₀ _ hG0 y, div_eq_mul_inv, mul_comm]
    exact mul_le_mul' hinv ((prodPosterior_eval_le j _).trans' (measure_mono fun Θ hΘ =>
      (mul_le_mul_of_nonneg_right (hMle j) (Real.rpow_nonneg n.cast_nonneg _)).trans_lt hΘ.1))
  -- The expectation: `E Π_𝒞(U) ≤ 2 ∑_j E Π_j(A_j) + P(Ω_supᶜ)`, then Theorem 1 at each level and
  -- the union bound `P(Ω_supᶜ) ≤ ∑_l P(Ω_lᶜ)`.
  rw [lintegral_add_right _ (measurable_one.indicator hbad), lintegral_indicator_one hbad,
    lintegral_const_mul' 2 _ (by simp), lintegral_finsetSum _ fun j _ => (hRC j).1]
  refine (add_le_add (mul_le_mul' le_rfl (Finset.sum_le_sum fun j _ => (hRC j).2))
    ((measure_iUnion_fintype_le _ _).trans (Finset.sum_le_sum fun l _ => hΩP l))).trans_eq ?_
  simp_rw [ENNReal.ofReal_mul' (q := massRate k n) (Real.rpow_nonneg n.cast_nonneg _)]
  rw [ENNReal.ofReal_sum_of_nonneg fun j _ => by linarith [hCl j, hc j]]
  simp [fun j => ENNReal.ofReal_add (mul_nonneg zero_le_two (hCl j).le) (hc j).le,
    Finset.sum_mul, Finset.mul_sum, Finset.sum_add_distrib, add_mul, mul_assoc]

end BQTF.RandLamJoint
