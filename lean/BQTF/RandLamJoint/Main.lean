import BQTF.RandLamJoint.Interfaces
import BQTF.RandLam.Final

/-!
# Theorem 2 (joint levels, random penalties) from the interfaces

Owner: Opus CP-3.

`rand_joint_of_interfaces : ProductInterface → SupNormInterface → ConstraintInterface →
RandJointStatement`, with `BQTF.RandLam.rand_main_theorem` at each level (proof of Theorem 2,
`paper/sections/appendix_theory.tex`, A.12). Template: `BQTF/Joint/Transfer.lean`
(`joint_assembly`, `eventually_levels`) and `BQTF/Joint/Main.lean`.

Constants, with `M_j, C_j` the constants of `rand_main_theorem` at `σ₀ = σ_{0j}` and `c_j` that of
`SupNormInterface` at `σ = σ_{0j}`:
* `M = max_j M_j` (the far set is antitone in `M`, so each level's bound at `M_j` covers `M`);
* `C = ∑_j (2 C_j + c_j)`;
* `n₀ = max(k + 2, N, max_j max(n_0^{(j)}, N_{sup,j}))`, where `N` is a threshold past which
  `s_{j,n} ≤ g₀/2` for every `j` and `∑_j ofReal η_{j,n} ≤ 1/2`, with `g₀ = gapConst L gmin f̄`.

`M` and `C` are chosen before `gmin` and `n₁` (the constants of Theorem 1 and of
`SupNormInterface` are), and `n₀` after them. If `f̄ ≤ 0` the hypotheses are contradictory
(`fl_le_fu_of_dataHyp`), and `n₀ = 1` serves.

Transfer: on `Ω_sup = ⋂_j Ω_j`, `Π^⊗(𝒞ᶜ ∣ y) ≤ 1/2` (`ConstraintInterface`), so
`Π_𝒞(U ∣ y) ≤ 2 ∑_j Π_j(A_j ∣ y)` (`ProductInterface`); outside, `Π_𝒞(U ∣ y) ≤ 1`
(`ProductInterface` at `B = U`: a ratio `Π^⊗(U ∩ 𝒞)/Π^⊗(𝒞) ≤ 1`).
-/

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal

noncomputable section

namespace BQTF.RandLamJoint

open BQTF BQTF.RandLam

/-- The far set is Borel (copied from `BQTF/Joint/Transfer.lean`, private there). -/
private lemma rj_measurableSet_farSet {n : ℕ} (k : ℕ) (θs : Fin n → ℝ) (M : ℝ) :
    MeasurableSet (farSet k θs M) := by
  unfold farSet lossΔ
  have hcont : Continuous (fun θ : Fin n → ℝ =>
      (∑ i : Fin n, min |(θ - θs) i| ((θ - θs) i ^ 2)) / (n : ℝ)) := by
    refine (continuous_finsetSum _ fun i _ => ?_).div_const _
    have hcoord : Continuous (fun θ : Fin n → ℝ => θ i - θs i) :=
      (continuous_apply i).sub continuous_const
    exact hcoord.abs.min (hcoord.pow 2)
  exact measurableSet_lt measurable_const hcont.measurable

/-- `U_M = ⋃_j {Θ : θ_j ∈ A_j}` (as `BQTF.jointFarSet_eq_iUnion`). -/
private lemma rj_jointFarSet_eq_iUnion {J n : ℕ} (k : ℕ) (θs : Fin J → Fin n → ℝ) (M : ℝ) :
    jointFarSet k θs M = ⋃ j, {Θ | Θ j ∈ farSet k (θs j) M} := by
  ext Θ
  simp [jointFarSet, farSet]

/-- `U_M` is Borel (as `BQTF.measurableSet_jointFarSet`). -/
private lemma rj_measurableSet_jointFarSet {J n : ℕ} (k : ℕ) (θs : Fin J → Fin n → ℝ) (M : ℝ) :
    MeasurableSet (jointFarSet k θs M) := by
  rw [rj_jointFarSet_eq_iUnion]
  exact MeasurableSet.iUnion fun j => measurable_pi_apply j (rj_measurableSet_farSet k (θs j) M)

/-- The far set is antitone in `M`. -/
private lemma rj_farSet_anti {n : ℕ} (k : ℕ) (θs : Fin n → ℝ) {M M' : ℝ} (hM : M ≤ M') :
    farSet k θs M' ⊆ farSet k θs M := by
  have hrate : 0 ≤ rate k n := by
    unfold rate
    positivity
  intro θ hθ
  exact (mul_le_mul_of_nonneg_right hM hrate).trans_lt hθ

/-- "Transfer" at one `y`, from the conclusions of `ProductInterface` at `y`: if
`Π^⊗(𝒞ᶜ ∣ y) ≤ 1/2` then `Π_𝒞(U_M ∣ y) ≤ 2 ∑_j Π_j(A_j ∣ y)`. -/
private lemma rj_transfer {k n J : ℕ} (τ σ : Fin J → ℝ) (G : Measure ℝ) (y : Fin n → ℝ)
    (θs : Fin J → Fin n → ℝ) (M : ℝ)
    (hprob : IsProbabilityMeasure (prodPosterior τ σ G k n y))
    (hlevel : ∀ (j : Fin J) (A : Set (Fin n → ℝ)), MeasurableSet A →
      randJointPosterior τ σ G k n y {Θ | Θ j ∈ A} ≤
        randPosterior (τ j) (σ j) G k n y A / prodPosterior τ σ G k n y (orderSet J n))
    (hC : prodPosterior τ σ G k n y (orderSet J n)ᶜ ≤ 1 / 2) :
    randJointPosterior τ σ G k n y (jointFarSet k θs M)
      ≤ 2 * ∑ j, randPosterior (τ j) (σ j) G k n y (farSet k (θs j) M) := by
  set P := prodPosterior τ σ G k n y with hP
  have hC_ge : (1 / 2 : ℝ≥0∞) ≤ P (orderSet J n) := by
    have h1 : (1 : ℝ≥0∞) ≤ P (orderSet J n) + P (orderSet J n)ᶜ := by
      calc (1 : ℝ≥0∞) = P Set.univ := measure_univ.symm
        _ = P (orderSet J n ∪ (orderSet J n)ᶜ) := by rw [Set.union_compl_self]
        _ ≤ P (orderSet J n) + P (orderSet J n)ᶜ := measure_union_le _ _
    have h2 : (1 / 2 : ℝ≥0∞) + 1 / 2 ≤ P (orderSet J n) + 1 / 2 :=
      calc (1 / 2 : ℝ≥0∞) + 1 / 2 = 1 := ENNReal.add_halves 1
        _ ≤ P (orderSet J n) + P (orderSet J n)ᶜ := h1
        _ ≤ P (orderSet J n) + 1 / 2 := add_le_add le_rfl hC
    exact ENNReal.le_of_add_le_add_right (by simp) h2
  have hinv : (P (orderSet J n))⁻¹ ≤ 2 := by
    calc (P (orderSet J n))⁻¹ ≤ (1 / 2 : ℝ≥0∞)⁻¹ := ENNReal.inv_le_inv.mpr hC_ge
      _ = 2 := by rw [one_div, inv_inv]
  calc randJointPosterior τ σ G k n y (jointFarSet k θs M)
      = randJointPosterior τ σ G k n y (⋃ j, {Θ | Θ j ∈ farSet k (θs j) M}) := by
        rw [rj_jointFarSet_eq_iUnion]
    _ ≤ ∑ j, randJointPosterior τ σ G k n y {Θ | Θ j ∈ farSet k (θs j) M} :=
        measure_iUnion_fintype_le _ _
    _ ≤ ∑ j, randPosterior (τ j) (σ j) G k n y (farSet k (θs j) M) / P (orderSet J n) :=
        Finset.sum_le_sum fun j _ => hlevel j _ (rj_measurableSet_farSet k (θs j) M)
    _ ≤ ∑ j, 2 * randPosterior (τ j) (σ j) G k n y (farSet k (θs j) M) := by
        refine Finset.sum_le_sum fun j _ => ?_
        rw [div_eq_mul_inv, mul_comm (2 : ℝ≥0∞)]
        gcongr
    _ = 2 * ∑ j, randPosterior (τ j) (σ j) G k n y (farSet k (θs j) M) :=
        (Finset.mul_sum _ _ _).symm

/-- **Theorem 2** (`thm:joint`) from the three interfaces and Theorem 1 (`rand_main_theorem`). -/
theorem rand_joint_of_interfaces (hProd : ProductInterface) (hSup : SupNormInterface)
    (hCons : ConstraintInterface) : RandJointStatement := by
  classical
  intro k hk J hJ σ₀ hσ₀ κ κ' B₁ L fl fu Vb hκ hκκ' hB₁ hL hfl
  have hJpos : 0 < J := by omega
  let first : Fin J := ⟨0, hJpos⟩
  -- Theorem 1 at each level, at `σ₀ = σ_{0j}`: `M_j, C_j` before `n₁`.
  choose Ml Cl hMl hCl hMain using
    (fun j => rand_main_theorem k hk (σ₀ j) κ κ' B₁ L fl fu Vb (hσ₀ j) hκ hκκ' hB₁ hL hfl)
  -- Sup-norm concentration at each level, at `σ = σ_{0j}`: `c_j` before `n₁`.
  choose c hc hSupL using
    (fun j => hSup k hk (σ₀ j) κ κ' B₁ L fl fu Vb (hσ₀ j) hκ hκκ' hB₁ hL hfl)
  have hlevels : (Finset.univ : Finset (Fin J)).Nonempty := ⟨first, Finset.mem_univ _⟩
  let M := Finset.univ.sup' hlevels Ml
  let C := ∑ j, (2 * Cl j + c j)
  have hMle (j : Fin J) : Ml j ≤ M := Finset.le_sup' Ml (Finset.mem_univ j)
  have hC : 0 < C := Finset.sum_pos (fun j _ => by linarith [hCl j, hc j]) hlevels
  refine ⟨M, C, (hMl first).trans_le (hMle first), hC, ?_⟩
  intro gmin hgmin n₁
  by_cases hfu : fu ≤ 0
  · refine ⟨1, ?_⟩
    intro G _ n hn τ _ μ θs hdata
    exact ((hfl.trans_le (fl_le_fu_of_dataHyp hn hL (hdata first))).not_ge hfu).elim
  have hg : 0 < gapConst L gmin fu := gapConst_pos hL hgmin (lt_of_not_ge hfu)
  choose nMain hMainN using fun j => hMain j n₁
  choose s η NSup hs hη hSupN using fun j => hSupL j n₁
  -- The eventual conditions on `n₀`.
  have hev1 : ∀ᶠ n in atTop, ∀ l, s l n ≤ gapConst L gmin fu / 2 := by
    rw [eventually_all]
    intro l
    exact (hs l).eventually (eventually_le_nhds (half_pos hg))
  have hev2 : ∀ᶠ n in atTop, ∑ l, ENNReal.ofReal (η l n) ≤ 1 / 2 := by
    have ht : Tendsto (fun n => ∑ l, ENNReal.ofReal (η l n)) atTop (𝓝 0) := by
      have := tendsto_finsetSum (Finset.univ : Finset (Fin J))
        fun l _ => ENNReal.tendsto_ofReal (hη l)
      simpa using this
    exact ht.eventually (eventually_le_nhds (ENNReal.half_pos one_ne_zero))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hev1.and hev2)
  let nLevels := Finset.univ.sup fun j => max (nMain j) (NSup j)
  refine ⟨max (k + 2) (max N nLevels), ?_⟩
  intro G hG n hn τ hτ μ θs hdata
  have hnk : k + 1 < n := by
    have := (le_max_left _ _).trans hn
    omega
  have hNn : N ≤ n := ((le_max_left _ _).trans (le_max_right _ _)).trans hn
  have hLevel (j : Fin J) : max (nMain j) (NSup j) ≤ n :=
    ((Finset.le_sup (f := fun j => max (nMain j) (NSup j)) (Finset.mem_univ j)).trans
      ((le_max_right _ _).trans (le_max_right _ _))).trans hn
  obtain ⟨hs_n, hη_n⟩ := hN n hNn
  have hGp : IsProbabilityMeasure (G n) := hG.prob n hnk
  have hGpos : G n (Set.Iic 0) = 0 := hG.pos n hnk
  obtain ⟨hmeas, hprod⟩ := hProd k n J hnk τ σ₀ hτ.mem hσ₀ (G n) hGp hGpos
  -- Theorem 1 at each level.
  have hRC (j : Fin J) : RandConclusion k n (τ j) (σ₀ j) (G n) μ (θs j) (Ml j) (Cl j) :=
    hMainN j G hG n ((le_max_left _ _).trans (hLevel j)) (τ j) (hτ.mem j).1 (hτ.mem j).2 μ
      (θs j) (hdata j)
  -- The sup-norm events.
  choose Ω hΩm hΩP hΩpost using fun j =>
    hSupN j G hG n ((le_max_right _ _).trans (hLevel j)) (τ j) (hτ.mem j).1 (hτ.mem j).2 μ
      (θs j) (hdata j)
  refine ⟨hmeas _ (rj_measurableSet_jointFarSet k θs M), ?_⟩
  let P : Measure (Fin n → ℝ) := Measure.pi μ
  let bad : Set (Fin n → ℝ) := ⋃ l, (Ω l)ᶜ
  have hbad : MeasurableSet bad := MeasurableSet.iUnion fun l => (hΩm l).compl
  have hmr : 0 ≤ massRate k n := Real.rpow_nonneg (Nat.cast_nonneg n) _
  let F : (Fin n → ℝ) → ℝ≥0∞ := fun y => randJointPosterior τ σ₀ (G n) k n y (jointFarSet k θs M)
  -- Outside `Ω_sup`: `Π_𝒞 ≤ 1`.
  have hF1 : ∀ y, F y ≤ 1 := by
    intro y
    obtain ⟨_, _, hcond, _⟩ := hprod y
    show randJointPosterior τ σ₀ (G n) k n y (jointFarSet k θs M) ≤ 1
    rw [hcond _ (rj_measurableSet_jointFarSet k θs M)]
    refine ENNReal.div_le_of_le_mul ?_
    rw [one_mul]
    exact measure_mono Set.inter_subset_right
  have hbad_int : ∫⁻ y in bad, F y ∂P ≤ ∑ l, ENNReal.ofReal (c l * massRate k n) := by
    calc ∫⁻ y in bad, F y ∂P
        ≤ ∫⁻ _ in bad, (1 : ℝ≥0∞) ∂P := lintegral_mono hF1
      _ = P bad := by rw [setLIntegral_const, one_mul]
      _ ≤ ∑ l, P (Ω l)ᶜ := measure_iUnion_fintype_le _ _
      _ ≤ ∑ l, ENNReal.ofReal (c l * massRate k n) := Finset.sum_le_sum fun l _ => hΩP l
  -- On `Ω_sup`: the constraint and the transfer.
  have hgood_pt : ∀ y ∈ badᶜ,
      F y ≤ 2 * ∑ j, randPosterior (τ j) (σ₀ j) (G n) k n y (farSet k (θs j) (Ml j)) := by
    intro y hy
    have hyΩ : ∀ l, y ∈ Ω l := by
      intro l
      by_contra hnot
      exact hy (Set.mem_iUnion.mpr ⟨l, hnot⟩)
    obtain ⟨hprob, _, _, hlev⟩ := hprod y
    have hCc : prodPosterior τ σ₀ (G n) k n y (orderSet J n)ᶜ ≤ 1 / 2 :=
      (hCons k n J hnk τ gmin hτ σ₀ hσ₀ (G n) hGp hGpos μ θs L fl fu Vb hL hfl hdata y
        (fun l => s l n) (fun l => η l n) hs_n (fun l => hΩpost l y (hyΩ l))).trans hη_n
    calc F y ≤ 2 * ∑ j, randPosterior (τ j) (σ₀ j) (G n) k n y (farSet k (θs j) M) :=
          rj_transfer τ σ₀ (G n) y θs M hprob (fun j A hA => (hlev j A hA).2) hCc
      _ ≤ 2 * ∑ j, randPosterior (τ j) (σ₀ j) (G n) k n y (farSet k (θs j) (Ml j)) :=
          by
            gcongr with j
            exact rj_farSet_anti k (θs j) (hMle j)
  have hgood_int : ∫⁻ y in badᶜ, F y ∂P ≤ 2 * ∑ j, ENNReal.ofReal (Cl j * massRate k n) := by
    calc ∫⁻ y in badᶜ, F y ∂P
        ≤ ∫⁻ y in badᶜ, 2 * ∑ j, randPosterior (τ j) (σ₀ j) (G n) k n y
            (farSet k (θs j) (Ml j)) ∂P :=
          setLIntegral_mono' hbad.compl hgood_pt
      _ ≤ ∫⁻ y, 2 * ∑ j, randPosterior (τ j) (σ₀ j) (G n) k n y (farSet k (θs j) (Ml j)) ∂P :=
          setLIntegral_le_lintegral _ _
      _ = 2 * ∫⁻ y, ∑ j, randPosterior (τ j) (σ₀ j) (G n) k n y (farSet k (θs j) (Ml j)) ∂P :=
          lintegral_const_mul 2 (Finset.measurable_sum _ fun j _ => (hRC j).1)
      _ = 2 * ∑ j, ∫⁻ y, randPosterior (τ j) (σ₀ j) (G n) k n y (farSet k (θs j) (Ml j)) ∂P := by
          rw [lintegral_finsetSum _ fun j _ => (hRC j).1]
      _ ≤ 2 * ∑ j, ENNReal.ofReal (Cl j * massRate k n) := by
          gcongr with j
          exact (hRC j).2
  have hrhs : ENNReal.ofReal (C * massRate k n) =
      ∑ l, ENNReal.ofReal (c l * massRate k n) +
        2 * ∑ j, ENNReal.ofReal (Cl j * massRate k n) := by
    have hterm (j : Fin J) : ENNReal.ofReal ((2 * Cl j + c j) * massRate k n) =
        ENNReal.ofReal (c j * massRate k n) + 2 * ENNReal.ofReal (Cl j * massRate k n) := by
      rw [show (2 * Cl j + c j) * massRate k n =
          c j * massRate k n + 2 * (Cl j * massRate k n) by ring,
        ENNReal.ofReal_add (mul_nonneg (hc j).le hmr)
          (mul_nonneg (by norm_num) (mul_nonneg (hCl j).le hmr)),
        ENNReal.ofReal_mul (by norm_num : (0 : ℝ) ≤ 2), ENNReal.ofReal_ofNat]
    rw [show C * massRate k n = ∑ j, (2 * Cl j + c j) * massRate k n from Finset.sum_mul _ _ _,
      ENNReal.ofReal_sum_of_nonneg fun j _ =>
        mul_nonneg (by linarith [hCl j, hc j]) hmr,
      Finset.sum_congr rfl fun j _ => hterm j, Finset.sum_add_distrib, Finset.mul_sum]
  calc ∫⁻ y, F y ∂P
      = (∫⁻ y in bad, F y ∂P) + ∫⁻ y in badᶜ, F y ∂P := (lintegral_add_compl F hbad).symm
    _ ≤ ∑ l, ENNReal.ofReal (c l * massRate k n) +
          2 * ∑ j, ENNReal.ofReal (Cl j * massRate k n) := add_le_add hbad_int hgood_int
    _ = ENNReal.ofReal (C * massRate k n) := hrhs.symm

end BQTF.RandLamJoint
