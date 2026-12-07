import BQTF.RandLam.Interfaces
import BQTF.Asym.Rates

/-!
# Assembly of Theorem 1 with a random penalty at unit scale (`σ₀ = 1`)

Owner: Neon. Assembles `RandMainUnitStatement` from the four internal interfaces
`MixtureInterface`, `DenominatorInterface`, `LocalizationInterface`, and `ShellInterface`
(Appendix A.11, `pf:sec:main`, "Proof of Theorem 1").
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

noncomputable section

namespace BQTF.RandLam

open BQTF

private theorem measurable_eval {n : ℕ} (i : Fin n) :
    Measurable (fun v : Fin n → ℝ => v i) :=
  measurable_pi_apply i

private theorem measurableSet_farSet {n : ℕ} (k : ℕ) (θs : Fin n → ℝ) (M : ℝ) :
    MeasurableSet (farSet k θs M) := by
  apply measurableSet_lt measurable_const
  have h (i : Fin n) : Measurable (fun θ : Fin n → ℝ => θ i - θs i) :=
    (measurable_eval i).sub_const _
  exact (Finset.measurable_sum _ fun i _ => (h i).abs.min ((h i).pow_const 2)).div_const _

private theorem measurableSet_Eshell (k n : ℕ) (L fl fu a : ℝ) (θs : Fin n → ℝ) :
    MeasurableSet (Eshell k n L fl fu a θs) := by
  have h (i : Fin n) : Measurable (fun θ : Fin n → ℝ => θ i - θs i) :=
    (measurable_eval i).sub_const _
  have hs : Measurable (fun θ : Fin n → ℝ => l2sq (θ - θs)) :=
    Finset.measurable_sum _ fun i _ => (h i).pow_const 2
  unfold Eshell
  rw [Set.ofPred_and, Set.ofPred_forall, Set.ofPred_and]
  exact (MeasurableSet.iInter fun i => measurableSet_le (h i).abs measurable_const).inter
    ((measurableSet_lt measurable_const hs).inter (measurableSet_le hs measurable_const))

private theorem measurableSet_Aout (k n : ℕ) (κ : ℝ) (θs : Fin n → ℝ) :
    MeasurableSet {θ : Fin n → ℝ | θ - θs ∉ Kn k n κ} := by
  unfold Kn
  exact ((isClosed_Kset (k + 1) n _ _).measurableSet.preimage
    (measurable_id.sub_const θs)).compl

private theorem measurable_score {n : ℕ} (τ : ℝ) (θs : Fin n → ℝ) :
    Measurable (fun y : Fin n → ℝ => score τ (y - θs)) := by
  refine Measurable.of_eval fun i => ?_
  unfold score
  refine measurable_const.sub ?_
  exact Measurable.ite
    (measurableSet_lt ((measurable_eval i).sub_const (θs i)) measurable_const)
    measurable_const measurable_const

private theorem measurableSet_OmegaZeta (r n J : ℕ) (τ : ℝ) (θs : Fin n → ℝ) :
    MeasurableSet (OmegaZeta r n J τ θs) := by
  have hsc : Measurable (fun y : Fin n → ℝ => score τ (y - θs)) := measurable_score τ θs
  have hPJ : Measurable (fun y : Fin n → ℝ => PJ r n J (score τ (y - θs))) :=
    (PJ r n J).continuous_of_finiteDimensional.measurable.comp hsc
  have ht_coord (j : Fin (n - r)) :
      Measurable (fun y : Fin n → ℝ => tScore r n J (score τ (y - θs)) j) := by
    unfold tScore dot
    exact Finset.measurable_sum _ fun i _ =>
      measurable_const.mul ((measurable_eval i).comp hsc)
  have ht : Measurable (fun y : Fin n → ℝ => tScore r n J (score τ (y - θs))) :=
    Measurable.of_eval ht_coord
  unfold OmegaZeta
  rw [Set.ofPred_and, Set.ofPred_and, Set.ofPred_forall]
  refine (measurableSet_le ((continuous_l2sq n).measurable.comp hPJ) measurable_const).inter ?_
  refine (MeasurableSet.iInter fun j =>
      measurableSet_le (ht_coord j).abs measurable_const).inter ?_
  exact measurableSet_le ((continuous_l2sq (n - r)).measurable.comp ht) measurable_const

private theorem ae_ge_ell {G : Measure ℝ} {ℓ : ℝ}
    (hpos : G (Set.Iic 0) = 0) (hsupp : G (Set.Ioo 0 ℓ) = 0) :
    ∀ᵐ lam ∂G, ℓ ≤ lam := by
  rw [ae_iff]
  have hsub : {lam : ℝ | ¬ ℓ ≤ lam} ⊆ Set.Iic 0 ∪ Set.Ioo 0 ℓ := by
    intro lam hlam
    simp only [Set.mem_ofPred_eq, not_le] at hlam
    rcases le_or_gt lam 0 with hle | hgt
    · exact Or.inl hle
    · exact Or.inr ⟨hgt, hlam⟩
  exact measure_mono_null hsub (measure_union_null hpos hsupp)

private theorem denomBound_le_window {k n : ℕ} {κ κ' B₁ CD : ℝ} {G : Measure ℝ}
    (hn : 0 < n)
    (hwin : ENNReal.ofReal (Real.exp (-(B₁ * (n : ℝ) ^ (1 / (2 * k + 2 : ℝ))))) ≤
      G (window κ κ' k n)) :
    denomBound k n (CD + B₁) ≤ G (window κ κ' k n) * denomBound k n CD := by
  have hx : (n : ℝ) * epsSq (k + 1) n = (n : ℝ) ^ (1 / (2 * k + 2 : ℝ)) := by
    rw [Asym.mul_epsSq_eq (k + 1) n (by omega) hn]
    congr 2
    push_cast
    ring
  have hwin' : ENNReal.ofReal (Real.exp (-(B₁ * n * epsSq (k + 1) n))) ≤
      G (window κ κ' k n) := by
    simpa only [mul_assoc B₁, hx] using hwin
  calc
    denomBound k n (CD + B₁)
      = ENNReal.ofReal (Real.exp (-(B₁ * n * epsSq (k + 1) n))) * denomBound k n CD := by
        unfold denomBound
        rw [show -((CD + B₁) * (n : ℝ) * epsSq (k + 1) n) =
              -(B₁ * (n : ℝ) * epsSq (k + 1) n) + -(CD * (n : ℝ) * epsSq (k + 1) n) by ring,
          Real.exp_add, ENNReal.ofReal_mul (Real.exp_nonneg _)]
        ac_rfl
    _ ≤ G (window κ κ' k n) * denomBound k n CD :=
        mul_le_mul' hwin' le_rfl

private theorem farSet_subset_shells {k n : ℕ} {L fl fu M : ℝ} {c : ℝ} (θs : Fin n → ℝ)
    (hn : 0 < n) (hM : 0 < M)
    (hlocal : ∀ δ ∈ Kn k n c, ∀ i, |δ i| ≤ s0 L fl fu) :
    farSet k θs M ⊆ {θ | θ - θs ∉ Kn k n c} ∪
      ⋃ j : ℕ, Eshell k n L fl fu ((2 : ℝ) ^ j * M) θs := by
  intro θ hθ
  by_cases hK : θ - θs ∈ Kn k n c
  · right
    have hn' : 0 < (n : ℝ) := by exact_mod_cast hn
    have heps : 0 < epsSq (k + 1) n := Real.rpow_pos_of_pos hn' _
    have hsum : lossΔ (θ - θs) ≤ l2sq (θ - θs) / n :=
      div_le_div_of_nonneg_right (Finset.sum_le_sum fun _ _ => min_le_right _ _) hn'.le
    have hfar : M * epsSq (k + 1) n < l2sq (θ - θs) / n := by
      rw [← Asym.rate_eq_epsSq]
      exact lt_of_lt_of_le hθ hsum
    let t := M * (n : ℝ) * epsSq (k + 1) n
    have ht : 0 < t := by dsimp [t]; positivity
    have htlt : t < l2sq (θ - θs) := by
      simpa only [t, mul_right_comm M] using (lt_div_iff₀ hn').mp hfar
    obtain ⟨j, hj⟩ := pow_unbounded_of_one_lt (l2sq (θ - θs) / t) (show (1 : ℝ) < 2 by norm_num)
    have hex : ∃ j : ℕ, l2sq (θ - θs) ≤ (2 : ℝ) ^ j * t :=
      ⟨j, (div_lt_iff₀ ht).mp hj |>.le⟩
    have hfind := Nat.find_spec hex
    have hpos : Nat.find hex ≠ 0 := by
      intro hz
      rw [hz, pow_zero, one_mul] at hfind
      exact (not_le_of_gt htlt) hfind
    obtain ⟨j, hj⟩ := Nat.exists_eq_succ_of_ne_zero hpos
    have hlo : (2 : ℝ) ^ j * t < l2sq (θ - θs) :=
      lt_of_not_ge (Nat.find_min hex (by omega : j < Nat.find hex))
    rw [hj, pow_succ] at hfind
    apply Set.mem_iUnion.mpr
    refine ⟨j, hlocal _ hK, ?_, ?_⟩
    · convert hlo using 1
      dsimp [t]
      ring
    · convert hfind using 1
      dsimp [t]
      ring
  · exact Or.inl hK

/-- Absorb the radial factors from `LocalizationInterface` into `denomBound k n CE`. -/
private theorem local_ratio_bound {k n : ℕ} {fl CE : ℝ}
    (hn : 0 < n) (hfl : 0 < fl)
    (hρ : 0 < Real.sqrt (rhoSq (k + 1) n))
    (hR₁ : 2 * Real.sqrt n * Real.sqrt (rhoSq (k + 1) n) /
        (fl / 4 * n * rhoSq (k + 1) n) ≤
      Real.sqrt n * Real.sqrt (epsSq (k + 1) n) / 2)
    (hCE : CE * ((n : ℝ) * epsSq (k + 1) n) ≤ (fl / 4 * n * rhoSq (k + 1) n) / 4)
    (hR₂ : (Real.sqrt n * Real.sqrt (rhoSq (k + 1) n)) ^ (k + 1) *
        Real.exp (CE * ((n : ℝ) * epsSq (k + 1) n)) ≤
      (Real.sqrt n * Real.sqrt (epsSq (k + 1) n) / 2) ^ (k + 1) * Real.exp (n / 8)) :
    Vr (k + 1) * ENNReal.ofReal (((k + 1).factorial : ℝ) *
      ((2 * Real.sqrt n * Real.sqrt (rhoSq (k + 1) n) /
          (fl / 4 * n * rhoSq (k + 1) n)) ^ (k + 1) *
          Real.exp (-(fl / 4 * n * rhoSq (k + 1) n) / 2) +
        (Real.sqrt n * Real.sqrt (rhoSq (k + 1) n)) ^ (k + 1) *
          Real.exp (-(n / 4 : ℝ))))
      ≤ denomBound k n CE *
          ENNReal.ofReal (((k + 1).factorial : ℝ) *
            (Real.exp (-(fl * n * rhoSq (k + 1) n / 16)) + Real.exp (-(n / 8 : ℝ)))) := by
  let r := k + 1
  let ρ := Real.sqrt (rhoSq r n)
  let ε := Real.sqrt (epsSq r n)
  let α := fl / 4 * n * rhoSq r n
  let x := (n : ℝ) * epsSq r n
  let R₀ := Real.sqrt n * ε / 2
  let F := R₀ ^ r * Real.exp (-(CE * x))
  let E₁ := Real.exp (-α / 4)
  let E₂ := Real.exp (-(n / 8 : ℝ))
  have hn' : 0 < (n : ℝ) := by exact_mod_cast hn
  have hρSq : 0 < rhoSq r n := Real.sqrt_pos.mp hρ
  have hα : 0 < α := by dsimp [α]; positivity
  have hR₀ : 0 ≤ R₀ := by dsimp [R₀]; positivity
  have hF : 0 ≤ F := by dsimp [F]; positivity
  have hRad₁ : (2 * Real.sqrt n * ρ / α) ^ r * Real.exp (-α / 2) ≤ F * E₁ := by
    dsimp [F, E₁]
    rw [mul_assoc (R₀ ^ r), ← Real.exp_add]
    have hCE' : CE * x ≤ α / 4 := hCE
    exact mul_le_mul (pow_le_pow_left₀ (by positivity) hR₁ _)
      (Real.exp_le_exp.mpr (by linarith only [hCE']))
      (Real.exp_nonneg _) (by positivity)
  have hRad₂ : (Real.sqrt n * ρ) ^ r * Real.exp (-(n / 4 : ℝ)) ≤ F * E₂ := by
    have h := mul_le_mul_of_nonneg_right hR₂ (Real.exp_nonneg (-(n / 4 : ℝ) - CE * x))
    have hleft : (Real.sqrt n * ρ) ^ r * Real.exp (-(n / 4 : ℝ)) =
        ((Real.sqrt n * ρ) ^ r * Real.exp (CE * x)) * Real.exp (-(n / 4 : ℝ) - CE * x) := by
      rw [mul_assoc, ← Real.exp_add]
      congr 2
      ring
    have hright : F * E₂ =
        (R₀ ^ r * Real.exp (n / 8)) * Real.exp (-(n / 4 : ℝ) - CE * x) := by
      dsimp [F, E₂]
      rw [mul_assoc, mul_assoc, ← Real.exp_add, ← Real.exp_add]
      congr 2
      ring
    rw [hleft, hright]
    exact h
  have hD : denomBound k n CE = Vr r * ENNReal.ofReal F := by
    unfold denomBound
    rw [mul_assoc, ← ENNReal.ofReal_mul (pow_nonneg hR₀ r)]
    congr 2
    dsimp [F, R₀, x, r, ε]
    congr 2
    ring
  have he : -α / 4 = -(fl * n * rhoSq r n / 16) := by dsimp [α]; ring
  rw [hD, mul_assoc (Vr r), ← ENNReal.ofReal_mul hF]
  apply mul_le_mul' le_rfl
  apply ENNReal.ofReal_le_ofReal
  calc
    (r.factorial : ℝ) *
        ((2 * Real.sqrt n * ρ / α) ^ r * Real.exp (-α / 2) +
          (Real.sqrt n * ρ) ^ r * Real.exp (-(n / 4 : ℝ)))
      ≤ (r.factorial : ℝ) * (F * E₁ + F * E₂) :=
        mul_le_mul_of_nonneg_left (add_le_add hRad₁ hRad₂) (by positivity)
    _ = F * ((r.factorial : ℝ) * (Real.exp (-(fl * n * rhoSq r n / 16)) + Real.exp (-(n / 8 : ℝ)))) := by
        dsimp [E₁, E₂]
        rw [he]
        ring

/-- Divide the expected shell numerator by the lower bound for the mixture evidence,
using Tonelli over `(y, λ)` and the `G`-a.e. support bound `λ ≥ ℓ_n`. -/
private theorem shell_ratio_bound {k n : ℕ} {κ τ L fl fu M CE a : ℝ}
    {G : Measure ℝ} [IsProbabilityMeasure G]
    {μ : Fin n → Measure ℝ} [∀ i, IsProbabilityMeasure (μ i)]
    {θs : Fin n → ℝ} {good : Set (Fin n → ℝ)}
    (hn : k + 1 < n) (hgood : MeasurableSet good) (ha : 0 < a)
    (hGae : ∀ᵐ lam ∂G, ell κ k n ≤ lam)
    (hNmeas : Measurable (fun p : (Fin n → ℝ) × ℝ =>
      Nmass (k + 1) τ p.2 p.1 θs (Eshell k n L fl fu a θs)))
    (hpost_eq : ∀ y, randPosterior τ 1 G k n y (Eshell k n L fl fu a θs) =
      (∫⁻ lam, Nmass (k + 1) τ lam y θs (Eshell k n L fl fu a θs) ∂G) /
        (∫⁻ lam, Nmass (k + 1) τ lam y θs Set.univ ∂G))
    (hD_le : ∀ y ∈ good, denomBound k n CE ≤
      ∫⁻ lam, Nmass (k + 1) τ lam y θs Set.univ ∂G)
    (hZ : good ⊆ OmegaZeta (k + 1) n (Jshell k n fl M) τ θs)
    (hnum : ∀ lam, ell κ k n ≤ lam →
      ∫⁻ y, Set.indicator (OmegaZeta (k + 1) n (Jshell k n fl M) τ θs)
          (fun y => Nmass (k + 1) τ lam y θs (Eshell k n L fl fu a θs)) y
          ∂(Measure.pi μ)
        ≤ Vr (k + 1) * ENNReal.ofReal ((2 * a * n * epsSq (k + 1) n) ^ ((k + 1 : ℝ) / 2)) *
          ENNReal.ofReal (Real.exp (-(fl / 8 * a * n * epsSq (k + 1) n) +
            (1 + Cfine (k + 1) fl / (κ ^ 2 * M ^ (2 * (k + 1) - 1))) *
              n * epsSq (k + 1) n))) :
    ∫⁻ y in good, randPosterior τ 1 G k n y (Eshell k n L fl fu a θs) ∂(Measure.pi μ)
      ≤ ENNReal.ofReal ((8 * a) ^ (((k + 1 : ℕ) : ℝ) / 2) *
        Real.exp (-(fl / 8 * a * n * epsSq (k + 1) n) +
          (CE + 1 + Cfine (k + 1) fl / (κ ^ 2 * M ^ (2 * (k + 1) - 1))) *
            n * epsSq (k + 1) n)) := by
  let r := k + 1
  let D := denomBound k n CE
  let A := -(fl / 8 * a * n * epsSq r n) +
    (1 + Cfine r fl / (κ ^ 2 * M ^ (2 * r - 1))) * n * epsSq r n
  let Z := OmegaZeta r n (Jshell k n fl M) τ θs
  let Ea := Eshell k n L fl fu a θs
  let F : (Fin n → ℝ) → ℝ → ℝ≥0∞ :=
    fun y lam => Z.indicator (fun y => Nmass r τ lam y θs Ea) y
  let Sbound := Vr r * ENNReal.ofReal ((2 * a * n * epsSq r n) ^ ((r : ℝ) / 2)) *
    ENNReal.ofReal (Real.exp A)
  have hn' : 0 < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
  have heps : 0 < epsSq r n := Real.rpow_pos_of_pos hn' _
  have hV0 : Vr r ≠ 0 := (Metric.measure_ball_pos _ _ one_pos).ne'
  have hVt : Vr r ≠ ∞ := measure_ball_lt_top.ne
  have hp : 0 < (Real.sqrt n * Real.sqrt (epsSq r n) / 2) ^ r := by positivity
  have hD : D ≠ 0 := by
    unfold D denomBound
    exact mul_ne_zero (mul_ne_zero hV0 (ENNReal.ofReal_pos.mpr hp).ne')
      (ENNReal.ofReal_pos.mpr (Real.exp_pos _)).ne'
  have hFmeas : Measurable (Function.uncurry F) := by
    have heq : Function.uncurry F =
        (Z ×ˢ (Set.univ : Set ℝ)).indicator
          (fun p : (Fin n → ℝ) × ℝ => Nmass r τ p.2 p.1 θs Ea) := by
      ext ⟨y, lam⟩
      by_cases hy : y ∈ Z
      · simp [F, hy]
      · simp [F, hy]
    rw [heq]
    exact hNmeas.indicator ((measurableSet_OmegaZeta r n (Jshell k n fl M) τ θs).prod
      MeasurableSet.univ)
  calc
    _ = ∫⁻ y, good.indicator (fun y => randPosterior τ 1 G k n y Ea) y ∂(Measure.pi μ) :=
        (lintegral_indicator hgood _).symm
    _ ≤ ∫⁻ y, D⁻¹ * (∫⁻ lam, F y lam ∂G) ∂(Measure.pi μ) := by
      apply lintegral_mono
      intro y
      by_cases hy : y ∈ good
      · have hz : y ∈ Z := hZ hy
        dsimp only
        rw [Set.indicator_of_mem hy]
        have hF_eq : (∫⁻ lam, F y lam ∂G) = ∫⁻ lam, Nmass r τ lam y θs Ea ∂G := by
          apply lintegral_congr
          intro lam
          exact Set.indicator_of_mem hz _
        rw [hF_eq, hpost_eq y, div_eq_mul_inv, mul_comm D⁻¹]
        exact mul_le_mul' le_rfl (ENNReal.inv_le_inv.mpr (hD_le y hy))
      · rw [Set.indicator_of_notMem hy]
        exact bot_le
    _ = D⁻¹ * ∫⁻ y, (∫⁻ lam, F y lam ∂G) ∂(Measure.pi μ) :=
        lintegral_const_mul' _ _ (ENNReal.inv_ne_top.mpr hD)
    _ = D⁻¹ * ∫⁻ lam, (∫⁻ y, F y lam ∂(Measure.pi μ)) ∂G := by
        rw [lintegral_lintegral_swap hFmeas.aemeasurable]
    _ ≤ D⁻¹ * Sbound := by
        apply mul_le_mul' le_rfl
        calc
          ∫⁻ lam, (∫⁻ y, F y lam ∂(Measure.pi μ)) ∂G
            ≤ ∫⁻ _lam, Sbound ∂G := by
              apply lintegral_mono_ae
              filter_upwards [hGae] with lam hlam
              simpa only [F, r, Nat.cast_add, Nat.cast_one, Sbound, A, Z, Ea] using hnum lam hlam
          _ = Sbound := by rw [lintegral_const, measure_univ, mul_one]
    _ = _ := by
      have hbase : (2 * a * n * epsSq r n) =
          8 * a * (Real.sqrt n * Real.sqrt (epsSq r n) / 2) ^ 2 := by
        rw [div_pow, mul_pow, Real.sq_sqrt hn'.le, Real.sq_sqrt heps.le]
        ring
      have hpow : (2 * a * n * epsSq r n) ^ ((r : ℝ) / 2) =
          (8 * a) ^ ((r : ℝ) / 2) * (Real.sqrt n * Real.sqrt (epsSq r n) / 2) ^ r := by
        have hsq (z : ℝ) (hz : 0 ≤ z) : (z ^ 2) ^ ((r : ℝ) / 2) = z ^ r := by
          rw [← Real.rpow_natCast_mul hz 2,
            show (↑(2 : ℕ) : ℝ) * ((r : ℝ) / 2) = r by push_cast; ring, Real.rpow_natCast]
        rw [hbase, Real.mul_rpow (by positivity) (by positivity), hsq _ (by positivity)]
      let B := -(fl / 8 * a * n * epsSq r n) +
        (CE + 1 + Cfine r fl / (κ ^ 2 * M ^ (2 * r - 1))) * n * epsSq r n
      have he : A = -(CE * n * epsSq r n) + B := by dsimp [A, B]; ring
      have hDt : D ≠ ∞ := by
        unfold D denomBound
        exact ENNReal.mul_ne_top (ENNReal.mul_ne_top hVt ENNReal.ofReal_ne_top) ENNReal.ofReal_ne_top
      let W := ENNReal.ofReal ((8 * a) ^ ((r : ℝ) / 2) * Real.exp B)
      change D⁻¹ * Sbound = W
      calc
        D⁻¹ * Sbound = D⁻¹ * (D * W) := by
          congr 1
          unfold Sbound D denomBound W
          rw [hpow, he, Real.exp_add]
          simp only [ENNReal.ofReal_mul (Real.exp_nonneg _),
            ENNReal.ofReal_mul (show 0 ≤ (8 * a) ^ ((r : ℝ) / 2) by positivity)]
          ac_rfl
        _ = W := ENNReal.inv_mul_cancel_left hD hDt

/-- The residual shell factors are bounded by a geometric sequence with ratio one half. -/
private theorem dyadic_decay {r : ℕ} (hr : 2 ≤ r) {M X : ℝ} (hM : 0 < M)
    (hX : (r : ℝ) ≤ X) (j : ℕ) :
    (8 * ((2 : ℝ) ^ j * M)) ^ ((r : ℝ) / 2) * Real.exp (-((2 : ℝ) ^ j * X))
      ≤ ((8 * M) ^ ((r : ℝ) / 2) * Real.exp (-X)) * (1 / 2 : ℝ) ^ j := by
  have hr' : (2 : ℝ) ≤ r := by exact_mod_cast hr
  have hj : (j : ℝ) + 1 ≤ (2 : ℝ) ^ j := by
    exact_mod_cast (Nat.lt_two_pow_self (n := j))
  have htwo : (2 : ℝ) ≤ Real.exp 1 := by linarith [Real.add_one_le_exp 1]
  have hpow : ((2 : ℝ) ^ j) ^ ((r : ℝ) / 2) ≤ Real.exp ((j : ℝ) * (r / 2)) := by
    rw [← Real.rpow_natCast_mul (by norm_num) j]
    have h := Real.rpow_le_rpow (by norm_num : (0 : ℝ) ≤ 2) htwo
      (show 0 ≤ (j : ℝ) * (r / 2) by positivity)
    simpa [Real.exp_one_rpow] using h
  have hhalf : Real.exp (-1) ≤ (1 / 2 : ℝ) := by
    rw [Real.exp_neg, one_div]
    exact inv_anti₀ (by norm_num) htwo
  have hexp : Real.exp ((j : ℝ) * (r / 2)) * Real.exp (-((2 : ℝ) ^ j * X))
      ≤ Real.exp (-X) * (1 / 2 : ℝ) ^ j := by
    rw [← Real.exp_add]
    calc
      _ ≤ Real.exp (-X + -(j : ℝ)) := by
        apply Real.exp_le_exp.mpr
        nlinarith [mul_nonneg (show 0 ≤ (2 : ℝ) ^ j - ((j : ℝ) + 1) by linarith)
            (show 0 ≤ X by linarith),
          mul_nonneg (show 0 ≤ (j : ℝ) by positivity) (show 0 ≤ X - r / 2 - 1 by linarith)]
      _ = Real.exp (-X) * Real.exp (-1) ^ j := by
        rw [Real.exp_add, ← Real.exp_nat_mul]
        ring_nf
      _ ≤ _ := by gcongr
  rw [show 8 * ((2 : ℝ) ^ j * M) = (8 * M) * (2 : ℝ) ^ j by ring,
    Real.mul_rpow (by positivity) (by positivity), mul_assoc, mul_assoc]
  exact mul_le_mul_of_nonneg_left
    ((mul_le_mul_of_nonneg_right hpow (Real.exp_nonneg _)).trans hexp) (by positivity)

private theorem score_constant_bound {r n J : ℕ} {s x : ℝ}
    (hr : 0 < r) (hs : 0 < s) (hx : 0 < x) (hxn : x ≤ n) (hJ : s * x ≤ J) :
    4 / (9 * (J + (r : ℝ))) + 1 / (2 * n) + 8 * (r : ℝ) / (3 * J)
      ≤ ((4 / 9 + 8 * (r : ℝ) / 3) / s + 1 / 2) * x⁻¹ := by
  have hJ' : 0 < (J : ℝ) := (mul_pos hs hx).trans_le hJ
  have h₁ : 4 / (9 * (J + (r : ℝ))) ≤ 4 / (9 * (s * x)) := by
    apply div_le_div_of_nonneg_left (by norm_num) (by positivity)
    have : (0 : ℝ) ≤ r := by positivity
    linarith
  have h₂ : (1 : ℝ) / (2 * n) ≤ 1 / (2 * x) :=
    div_le_div_of_nonneg_left (by norm_num) (by positivity) (by linarith)
  have h₃ : 8 * (r : ℝ) / (3 * J) ≤ 8 * (r : ℝ) / (3 * (s * x)) :=
    div_le_div_of_nonneg_left (by positivity) (by positivity) (by linarith)
  calc
    _ ≤ 4 / (9 * (s * x)) + 1 / (2 * x) + 8 * (r : ℝ) / (3 * (s * x)) :=
      add_le_add (add_le_add h₁ h₂) h₃
    _ = _ := by field_simp; ring

set_option maxHeartbeats 600000 in
/-- **Theorem 1 at unit scale (`σ₀ = 1`)**, assembled from the four internal interfaces. -/
theorem rand_main_unit_of_interfaces (hMix : MixtureInterface) (hDen : DenominatorInterface)
    (hLoc : LocalizationInterface) (hSh : ShellInterface) : RandMainUnitStatement := by
  intro k hk κ κ' B₁ L fl fu Vb hκ hκ' hB₁ hL hfl
  obtain ⟨CD, CΩ, nD, hCD, hCΩ, hnD, hdenom⟩ := hDen k hk κ κ' L fl fu Vb hκ hκ' hL hfl
  obtain ⟨nL, _, hloc⟩ := hLoc k hk κ L fl fu Vb hκ hL hfl
  let r := k + 1
  let CE := CD + B₁
  have hCE : 0 < CE := by dsimp [CE]; linarith
  let A := max 0 (Cfine r fl / κ ^ 2)
  let M := 1 + 32 / fl * (CE + 1 + A)
  have hA : 0 ≤ A := le_max_left _ _
  have hM1 : 1 ≤ M := by
    dsimp [M]
    have h : 0 ≤ CE + 1 + A := by linarith
    exact le_add_of_nonneg_right (mul_nonneg (by positivity) h)
  have hM : 0 < M := by linarith
  let b := fl / 16 * M
  let s := fl ^ 2 / 256 * M
  let V := (8 * M) ^ ((r : ℝ) / 2)
  have hb : 0 < b := by dsimp [b]; positivity
  have hs : 0 < s := by dsimp [s]; positivity
  have hV : 0 ≤ V := by dsimp [V]; positivity
  have hbudget : CE + 1 + Cfine r fl / (κ ^ 2 * M ^ (2 * r - 1)) ≤ fl / 16 * M := by
    have hp : 1 ≤ M ^ (2 * r - 1) := one_le_pow₀ hM1
    have hq : Cfine r fl / (κ ^ 2 * M ^ (2 * r - 1)) ≤ A := by
      rw [← div_div]
      apply (div_le_div_of_nonneg_right (le_max_right 0 _) (by positivity)).trans
      exact div_le_self hA hp
    have heq : fl / 32 * M = fl / 32 + (CE + 1 + A) := by
      dsimp [M]
      field_simp
    linarith
  obtain ⟨n₃, _, hshell⟩ := hSh k hk κ L fl fu Vb hκ hL hfl M hM
  obtain ⟨n₄, hxlarge⟩ := Asym.eventually_mul_epsSq_ge r (by dsimp [r]; omega) ((r : ℝ) / b)
  obtain ⟨n₅, hlog⟩ := Asym.eventually_log_ge_one
  obtain ⟨nRad, hrad⟩ := Filter.eventually_atTop.mp
    (Asym.eventually_radial_bounds k hk κ fl Vb CE hκ hfl)
  let Cscore := (4 / 9 + 8 * (r : ℝ) / 3) / s + 1 / 2
  let Clocal := (Nat.factorial r : ℝ) * ((fl / 16)⁻¹ + (1 / 8 : ℝ)⁻¹)
  let Cshell := V * b⁻¹ * 2
  let Cbad := CΩ + 64 / fl ^ 2 + Cscore
  have hCscore : 0 ≤ Cscore := by dsimp [Cscore]; positivity
  have hClocal : 0 ≤ Clocal := by dsimp [Clocal]; positivity
  have hCshell : 0 ≤ Cshell := by dsimp [Cshell]; positivity
  have hCbad : 0 < Cbad := by dsimp [Cbad]; positivity
  refine ⟨M, Cbad + (Clocal + Cshell), hM, by positivity, ?_⟩
  intro n₁
  refine ⟨max n₁ (max (max nD nL) (max n₃ (max n₄ (max n₅ nRad)))), ?_⟩
  intro G hGprior n hn₀ τ hτ₀ hτ₁ μ θs hdata
  have hn₁' : n₁ ≤ n := (le_max_left _ _).trans hn₀
  have hrest := (le_max_right _ _).trans hn₀
  have hnD' : nD ≤ n := (le_max_left _ _).trans ((le_max_left _ _).trans hrest)
  have hnL' : nL ≤ n := (le_max_right _ _).trans ((le_max_left _ _).trans hrest)
  have hrest₂ := (le_max_right _ _).trans hrest
  have hn₃' : n₃ ≤ n := (le_max_left _ _).trans hrest₂
  have hrest₃ := (le_max_right _ _).trans hrest₂
  have hn₄' : n₄ ≤ n := (le_max_left _ _).trans hrest₃
  have hrest₄ := (le_max_right _ _).trans hrest₃
  have hn₅' : n₅ ≤ n := (le_max_left _ _).trans hrest₄
  have hnRad' : nRad ≤ n := (le_max_right _ _).trans hrest₄
  obtain ⟨hn, hxlarge⟩ := hxlarge n hn₄'
  have hkn : k + 1 < n := hnD.trans_le hnD'
  have hn' : 0 < (n : ℝ) := by exact_mod_cast hn
  let x := (n : ℝ) * epsSq r n
  have hx : 0 < x := mul_pos hn' (Real.rpow_pos_of_pos hn' _)
  have hxn : x ≤ n := Asym.mul_epsSq_le r n (by omega)
  have hxr : x ≤ (n : ℝ) * rhoSq r n :=
    Asym.mul_epsSq_le_mul_rhoSq r n (by dsimp [r]; omega) (by omega) (hlog n hn₅')
  have hX : (r : ℝ) ≤ b * x := by
    rw [mul_comm]
    exact (div_le_iff₀ hb).mp hxlarge
  have (i : Fin n) : IsProbabilityMeasure (μ i) := hdata.prob i
  let Gn := G n
  have hGprob : IsProbabilityMeasure Gn := hGprior.prob n hkn
  have hGpos : Gn (Set.Iic 0) = 0 := hGprior.pos n hkn
  have hGwin : ENNReal.ofReal (Real.exp (-(B₁ * (n : ℝ) ^ (1 / (2 * k + 2 : ℝ))))) ≤
      Gn (window κ κ' k n) := hGprior.window n hn₁' hkn
  have hGsupp : Gn (Set.Ioo 0 (ell κ k n)) = 0 := hGprior.support n hkn
  have hGae : ∀ᵐ lam ∂Gn, ell κ k n ≤ lam := ae_ge_ell hGpos hGsupp
  let J := Jshell k n fl M
  let P := Measure.pi μ
  let Z := OmegaZeta r n J τ θs
  let post := randPosterior τ 1 Gn k n
  obtain ⟨ΩE, hΩE_meas, hΩE_prob, hΩE_bound⟩ := hdenom n hnD' τ hτ₀ hτ₁ μ θs hdata Gn hGprob
  obtain ⟨hlocal, ΩG, hΩG_meas, hΩG_prob, hΩG_bound⟩ := hloc n hnL' τ hτ₀ hτ₁ μ θs hdata
  obtain ⟨hJpos, hJm, hJlower, hnum⟩ := hshell n hn₃'
  obtain ⟨hρ, _, _, _, hR₁, hCE_rad, hR₂⟩ := hrad n hnRad'
  have hJlower' : s * x ≤ (J : ℝ) := by simpa [s, x, r, J, mul_assoc] using hJlower
  have hprobZ := score_events k hk n hkn J hJpos hJm τ L fl fu Vb ⟨hτ₀, hτ₁⟩ hL hfl μ θs hdata
  let good := ΩE ∩ ΩG ∩ Z
  let bad := goodᶜ
  have hZ_meas : MeasurableSet Z := measurableSet_OmegaZeta r n J τ θs
  have hgood : MeasurableSet good := (hΩE_meas.inter hΩG_meas).inter hZ_meas
  have hbad : MeasurableSet bad := hgood.compl
  have hE : good ⊆ ΩE := fun _ hy => hy.1.1
  have hGsub : good ⊆ ΩG := fun _ hy => hy.1.2
  have hZsub : good ⊆ Z := fun _ hy => hy.2
  have hD_le (y : Fin n → ℝ) (hy : y ∈ good) :
      denomBound k n CE ≤ ∫⁻ lam, Nmass r τ lam y θs Set.univ ∂Gn :=
    (denomBound_le_window hn hGwin).trans (hΩE_bound y (hE hy))
  have hposterior (y : Fin n → ℝ) (B : Set (Fin n → ℝ)) : post y B ≤ 1 := by
    obtain ⟨_, _, huniv⟩ := hMix k n hkn τ hτ₀ hτ₁ Gn hGprob hGpos θs Set.univ MeasurableSet.univ
    obtain ⟨hZ0, hZtop, hEq⟩ := huniv y
    calc
      post y B ≤ post y Set.univ := measure_mono (Set.subset_univ B)
      _ = 1 := by rw [hEq, ENNReal.div_self hZ0.ne' hZtop.ne]
  have hprobBad : P bad ≤ ENNReal.ofReal (Cbad * x⁻¹) := by
    have hEbound : P ΩEᶜ ≤ ENNReal.ofReal (CΩ * x⁻¹) := by
      simpa [P, x, r, div_eq_mul_inv] using hΩE_prob
    have hGbound : P ΩGᶜ ≤ ENNReal.ofReal (64 / fl ^ 2 * x⁻¹) := by
      apply hΩG_prob.trans
      apply ENNReal.ofReal_le_ofReal
      rw [← div_eq_mul_inv, div_div]
      apply div_le_div_of_nonneg_left (by norm_num) (by positivity)
      simpa [mul_assoc] using mul_le_mul_of_nonneg_left hxr (sq_nonneg fl)
    have hZbound : P Zᶜ ≤ ENNReal.ofReal (Cscore * x⁻¹) := by
      apply hprobZ.trans
      apply ENNReal.ofReal_le_ofReal
      simpa only [Cscore, r, Nat.cast_add, Nat.cast_one] using
        score_constant_bound (show 0 < r by dsimp [r]; omega) hs hx hxn hJlower'
    have hbad_eq : bad = (ΩEᶜ ∪ ΩGᶜ) ∪ Zᶜ := by
      simp only [bad, good, Set.compl_inter]
    calc
      P bad = P ((ΩEᶜ ∪ ΩGᶜ) ∪ Zᶜ) := by rw [hbad_eq]
      _ ≤ (P ΩEᶜ + P ΩGᶜ) + P Zᶜ :=
        (measure_union_le _ _).trans (add_le_add_left (measure_union_le _ _) _)
      _ ≤ (ENNReal.ofReal (CΩ * x⁻¹) + ENNReal.ofReal (64 / fl ^ 2 * x⁻¹)) +
          ENNReal.ofReal (Cscore * x⁻¹) := add_le_add (add_le_add hEbound hGbound) hZbound
      _ = _ := by
        rw [← ENNReal.ofReal_add (by positivity) (by positivity),
          ← ENNReal.ofReal_add (by positivity) (by positivity)]
        congr 1
        dsimp [Cbad]
        ring
  let Aout : Set (Fin n → ℝ) := {θ | θ - θs ∉ Kn k n κ}
  let a := fun j : ℕ => (2 : ℝ) ^ j * M
  let B := fun j => Eshell k n L fl fu (a j) θs
  have hD0 : denomBound k n CE ≠ 0 := by
    unfold denomBound
    have hp : 0 < (Real.sqrt n * Real.sqrt (epsSq r n) / 2) ^ r := by
      have heps : 0 < epsSq r n := Real.rpow_pos_of_pos hn' _
      positivity
    exact mul_ne_zero
      (mul_ne_zero (Metric.measure_ball_pos _ _ one_pos).ne' (ENNReal.ofReal_pos.mpr hp).ne')
      (ENNReal.ofReal_pos.mpr (Real.exp_pos _)).ne'
  have hDtop : denomBound k n CE ≠ ∞ := by
    unfold denomBound
    exact ENNReal.mul_ne_top (ENNReal.mul_ne_top measure_ball_ne_top ENNReal.ofReal_ne_top)
      ENNReal.ofReal_ne_top
  have hlocal' (y : Fin n → ℝ) (hy : y ∈ good) :
      post y Aout ≤ ENNReal.ofReal (Clocal * x⁻¹) := by
    obtain ⟨_, _, hAout_mix⟩ :=
      hMix k n hkn τ hτ₀ hτ₁ Gn hGprob hGpos θs Aout (measurableSet_Aout k n κ θs)
    let Q := ENNReal.ofReal (((k + 1).factorial : ℝ) *
      (Real.exp (-(fl * n * rhoSq r n / 16)) + Real.exp (-(n / 8 : ℝ))))
    have hnum_out : ∫⁻ lam, Nmass r τ lam y θs Aout ∂Gn ≤ denomBound k n CE * Q := by
      let Lbound := Vr r * ENNReal.ofReal ((r.factorial : ℝ) *
        ((2 * Real.sqrt n * Real.sqrt (rhoSq r n) /
            (fl / 4 * n * rhoSq r n)) ^ r *
            Real.exp (-(fl / 4 * n * rhoSq r n) / 2) +
          (Real.sqrt n * Real.sqrt (rhoSq r n)) ^ r *
            Real.exp (-(n / 4 : ℝ))))
      calc
        ∫⁻ lam, Nmass r τ lam y θs Aout ∂Gn
          ≤ ∫⁻ _lam, Lbound ∂Gn := by
            apply lintegral_mono_ae
            filter_upwards [hGae] with lam hlam
            exact hΩG_bound y (hGsub hy) lam hlam
        _ = Lbound := by rw [lintegral_const, measure_univ, mul_one]
        _ ≤ denomBound k n CE * Q := local_ratio_bound hn hfl hρ hR₁ hCE_rad hR₂
    have hpost_Q : post y Aout ≤ Q := by
      rw [(hAout_mix y).2.2, div_eq_mul_inv]
      calc
        _ ≤ (denomBound k n CE * Q) * (denomBound k n CE)⁻¹ :=
          mul_le_mul' hnum_out (ENNReal.inv_le_inv.mpr (hD_le y hy))
        _ = Q := by
          rw [mul_comm _ (denomBound k n CE)⁻¹, ENNReal.inv_mul_cancel_left hD0 hDtop]
    apply hpost_Q.trans
    apply ENNReal.ofReal_le_ofReal
    have h₁ : Real.exp (-(fl * n * rhoSq r n / 16)) ≤ (fl / 16)⁻¹ * x⁻¹ := by
      have he : -(fl * n * rhoSq r n / 16) ≤ -((fl / 16) * x) := by
        nlinarith [mul_le_mul_of_nonneg_left hxr hfl.le]
      exact (Real.exp_le_exp.mpr he).trans (Asym.exp_neg_mul_le_inv (by positivity) hx)
    have h₂ : Real.exp (-(n / 8 : ℝ)) ≤ (1 / 8 : ℝ)⁻¹ * x⁻¹ := by
      have he : -(n / 8 : ℝ) ≤ -((1 / 8) * x) := by linarith
      exact (Real.exp_le_exp.mpr he).trans (Asym.exp_neg_mul_le_inv (by norm_num) hx)
    dsimp [Clocal]
    rw [mul_assoc (Nat.factorial r : ℝ), add_mul]
    exact mul_le_mul_of_nonneg_left (add_le_add h₁ h₂) (by positivity)
  have hf (j : ℕ) : Measurable (fun y => post y (B j)) :=
    (hMix k n hkn τ hτ₀ hτ₁ Gn hGprob hGpos θs (B j) (measurableSet_Eshell ..)).2.1
  have hpeel (j : ℕ) : ∫⁻ y in good, post y (B j) ∂P
      ≤ ENNReal.ofReal (V * b⁻¹ * x⁻¹) * (2⁻¹ : ℝ≥0∞) ^ j := by
    have ha : M ≤ a j := by
      dsimp [a]
      exact le_mul_of_one_le_left hM.le (one_le_pow₀ (by norm_num))
    have ha' : 0 < a j := hM.trans_le ha
    obtain ⟨hNmeas, _, hmix_j⟩ :=
      hMix k n hkn τ hτ₀ hτ₁ Gn hGprob hGpos θs (B j) (measurableSet_Eshell ..)
    apply (shell_ratio_bound hkn hgood ha' hGae hNmeas (fun y => (hmix_j y).2.2)
      hD_le hZsub (hnum (a j) ha τ hτ₀ hτ₁ μ θs hdata)).trans
    have hbracket : CE + 1 + Cfine r fl / (κ ^ 2 * M ^ (2 * r - 1)) ≤ fl / 16 * a j :=
      hbudget.trans (mul_le_mul_of_nonneg_left ha (by positivity))
    have hexp : -(fl / 8 * a j * n * epsSq r n) +
          (CE + 1 + Cfine r fl / (κ ^ 2 * M ^ (2 * r - 1))) * n * epsSq r n
          ≤ -((2 : ℝ) ^ j * (b * x)) := by
      have h := mul_le_mul_of_nonneg_right hbracket hx.le
      dsimp [a, b, x] at h ⊢
      nlinarith only [h]
    have hgeom := dyadic_decay (show 2 ≤ r by dsimp [r]; omega) hM hX j
    have hreal : (8 * a j) ^ ((r : ℝ) / 2) *
        Real.exp (-(fl / 8 * a j * n * epsSq r n) +
          (CE + 1 + Cfine r fl / (κ ^ 2 * M ^ (2 * r - 1))) * n * epsSq r n)
        ≤ (V * b⁻¹ * x⁻¹) * (1 / 2 : ℝ) ^ j := by
      calc
        _ ≤ (8 * a j) ^ ((r : ℝ) / 2) * Real.exp (-((2 : ℝ) ^ j * (b * x))) :=
          mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr hexp) (by positivity)
        _ ≤ (V * Real.exp (-(b * x))) * (1 / 2 : ℝ) ^ j := hgeom
        _ ≤ _ := by
          rw [mul_assoc V b⁻¹ x⁻¹]
          exact mul_le_mul_of_nonneg_right
            (mul_le_mul_of_nonneg_left (Asym.exp_neg_mul_le_inv hb hx) hV) (by positivity)
    have hgeomcast : ENNReal.ofReal ((1 / 2 : ℝ) ^ j) = (2⁻¹ : ℝ≥0∞) ^ j := by
      rw [ENNReal.ofReal_pow (by norm_num), one_div, ENNReal.ofReal_inv_of_pos (by norm_num)]
      norm_num
    simpa only [ENNReal.ofReal_mul (show 0 ≤ V * b⁻¹ * x⁻¹ by positivity), hgeomcast] using
      ENNReal.ofReal_le_ofReal hreal
  let F := fun y => post y (farSet k θs M)
  refine ⟨(hMix k n hkn τ hτ₀ hτ₁ Gn hGprob hGpos θs (farSet k θs M)
    (measurableSet_farSet k θs M)).2.1, ?_⟩
  have hgoodInt : ∫⁻ y in good, F y ∂P ≤ ENNReal.ofReal ((Clocal + Cshell) * x⁻¹) := by
    calc
      _ ≤ ∫⁻ y in good, ENNReal.ofReal (Clocal * x⁻¹) + ∑' j, post y (B j) ∂P := by
        apply setLIntegral_mono' hgood
        intro y hy
        exact ((measure_mono (farSet_subset_shells θs hn hM hlocal)).trans
          ((measure_union_le _ _).trans (add_le_add (hlocal' y hy) (measure_iUnion_le _))))
      _ = ENNReal.ofReal (Clocal * x⁻¹) * P good + ∑' j, ∫⁻ y in good, post y (B j) ∂P := by
        rw [lintegral_add_left measurable_const, lintegral_const,
          Measure.restrict_apply_univ, lintegral_tsum (fun j => (hf j).aemeasurable)]
      _ ≤ ENNReal.ofReal (Clocal * x⁻¹) +
          ∑' j : ℕ, ENNReal.ofReal (V * b⁻¹ * x⁻¹) * (2⁻¹ : ℝ≥0∞) ^ j := by
        apply add_le_add _ (ENNReal.tsum_le_tsum hpeel)
        simpa using mul_le_mul' le_rfl (prob_le_one (μ := P) (s := good))
      _ = _ := by
        rw [ENNReal.tsum_mul_left, ENNReal.tsum_geometric_two, ← ENNReal.ofReal_ofNat (n := 2),
          ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_add (by positivity) (by positivity)]
        congr 1
        dsimp [Cshell]
        ring
  have hbadInt : ∫⁻ y in bad, F y ∂P ≤ P bad := by
    simpa using (lintegral_mono (μ := P.restrict bad) (fun y => hposterior y (farSet k θs M)))
  rw [Asym.massRate_eq_inv k n hn]
  calc
    _ = (∫⁻ y in bad, F y ∂P) + ∫⁻ y in good, F y ∂P := by
        rw [add_comm]
        exact (lintegral_add_compl F hgood).symm
    _ ≤ ENNReal.ofReal (Cbad * x⁻¹) + ENNReal.ofReal ((Clocal + Cshell) * x⁻¹) :=
      add_le_add (hbadInt.trans hprobBad) hgoodInt
    _ = _ := by rw [← ENNReal.ofReal_add (by positivity) (by positivity), ← add_mul]

end BQTF.RandLam
