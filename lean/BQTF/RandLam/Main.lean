import BQTF.RandLam.Interfaces
import BQTF.Asym.Rates

/-!
# Assembly of Theorem 1 with a random penalty at unit scale (`σ₀ = 1`)

Owner: Neon. Assembles `RandMainUnitStatement` from the four internal interfaces
`MixtureInterface`, `DenominatorInterface`, `LocalizationInterface`, and `ShellInterface`
(Appendix A.11, `pf:sec:main`, "Proof of Theorem 1").

The step "mass outside `K_n`" (eqs. `pf:eq:den` and `pf:eq:out`) is the public lemma
`outKn_posterior_bound`, which the proof of Theorem 2 (`RandLamJoint/SupNorm.lean`) also uses.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

noncomputable section

namespace BQTF.RandLam

open BQTF

private theorem measurableSet_farSet {n : ℕ} (k : ℕ) (θs : Fin n → ℝ) (M : ℝ) :
    MeasurableSet (farSet k θs M) := by
  unfold farSet lossΔ
  exact measurableSet_lt measurable_const (by fun_prop)

private theorem measurableSet_Eshell (k n : ℕ) (L fl fu a : ℝ) (θs : Fin n → ℝ) :
    MeasurableSet (Eshell k n L fl fu a θs) := by
  have hs : Measurable (fun θ : Fin n → ℝ => l2sq (θ - θs)) :=
    (continuous_l2sq n).measurable.comp (measurable_id.sub_const _)
  simp only [Eshell, Set.ofPred_and, Set.ofPred_forall]
  exact (MeasurableSet.iInter fun i => measurableSet_le (by fun_prop) measurable_const).inter
    ((measurableSet_lt measurable_const hs).inter (measurableSet_le hs measurable_const))

theorem measurableSet_Aout (k n : ℕ) (κ : ℝ) (θs : Fin n → ℝ) :
    MeasurableSet {θ : Fin n → ℝ | θ - θs ∉ Kn k n κ} :=
  ((isClosed_Kset (k + 1) n _ _).measurableSet.preimage (measurable_id.sub_const θs)).compl

private theorem measurableSet_OmegaZeta (r n J : ℕ) (τ : ℝ) (θs : Fin n → ℝ) :
    MeasurableSet (OmegaZeta r n J τ θs) := by
  have hsc : Measurable (fun y : Fin n → ℝ => score τ (y - θs)) :=
    Measurable.of_eval fun i => (measurable_scoreZ τ).comp ((measurable_pi_apply i).sub_const _)
  have ht : Measurable (fun y : Fin n → ℝ => tScore r n J (score τ (y - θs))) :=
    Measurable.of_eval fun j => (continuous_dot n).measurable.comp (measurable_const.prodMk hsc)
  simp only [OmegaZeta, Set.ofPred_and, Set.ofPred_forall]
  refine (measurableSet_le ((continuous_l2sq n).measurable.comp
    ((PJ r n J).continuous_of_finiteDimensional.measurable.comp hsc)) measurable_const).inter ?_
  exact (MeasurableSet.iInter fun j => measurableSet_le ((measurable_pi_apply j).comp ht).abs
    measurable_const).inter (measurableSet_le ((continuous_l2sq _).measurable.comp ht)
    measurable_const)

theorem ae_ge_ell {G : Measure ℝ} {ℓ : ℝ}
    (hpos : G (Set.Iic 0) = 0) (hsupp : G (Set.Ioo 0 ℓ) = 0) :
    ∀ᵐ lam ∂G, ℓ ≤ lam :=
  ae_iff.mpr <| measure_mono_null (fun lam h =>
    (le_or_gt lam 0).imp id fun hgt => ⟨hgt, not_le.mp h⟩) (measure_union_null hpos hsupp)

theorem denomBound_le_window {k n : ℕ} {κ κ' B₁ CD : ℝ} {G : Measure ℝ}
    (hn : 0 < n)
    (hwin : ENNReal.ofReal (Real.exp (-(B₁ * (n : ℝ) ^ (1 / (2 * k + 2 : ℝ))))) ≤
      G (window κ κ' k n)) :
    denomBound k n (CD + B₁) ≤ G (window κ κ' k n) * denomBound k n CD := by
  have hx : (n : ℝ) ^ (1 / (2 * k + 2 : ℝ)) = n * epsSq (k + 1) n := by
    rw [Asym.mul_epsSq_eq (k + 1) n (by omega) hn]
    congr 2
    push_cast
    ring
  rw [hx] at hwin
  refine le_trans (le_of_eq ?_) (mul_le_mul' hwin le_rfl)
  unfold denomBound
  rw [show -((CD + B₁) * n * epsSq (k + 1) n) =
      -(B₁ * (n * epsSq (k + 1) n)) + -(CD * n * epsSq (k + 1) n) by ring,
    Real.exp_add, ENNReal.ofReal_mul (Real.exp_nonneg _)]
  ac_rfl

private theorem farSet_subset_shells {k n : ℕ} {L fl fu M : ℝ} {c : ℝ} (θs : Fin n → ℝ)
    (hn : 0 < n) (hM : 0 < M)
    (hlocal : ∀ δ ∈ Kn k n c, ∀ i, |δ i| ≤ s0 L fl fu) :
    farSet k θs M ⊆ {θ | θ - θs ∉ Kn k n c} ∪
      ⋃ j : ℕ, Eshell k n L fl fu ((2 : ℝ) ^ j * M) θs := by
  intro θ hθ
  refine or_iff_not_imp_left.mpr fun hK => ?_
  rw [Set.mem_ofPred_eq, not_not] at hK
  have hn' : 0 < (n : ℝ) := by exact_mod_cast hn
  let t := M * (n : ℝ) * epsSq (k + 1) n
  have ht : 0 < t := mul_pos (mul_pos hM hn') (Real.rpow_pos_of_pos hn' _)
  have htlt : t < l2sq (θ - θs) := by
    have hsum : lossΔ (θ - θs) ≤ l2sq (θ - θs) / n :=
      div_le_div_of_nonneg_right (Finset.sum_le_sum fun _ _ => min_le_right _ _) hn'.le
    rw [farSet, Set.mem_ofPred_eq, Asym.rate_eq_epsSq] at hθ
    simpa only [t, mul_right_comm M] using (lt_div_iff₀ hn').mp (hθ.trans_le hsum)
  obtain ⟨j, hj⟩ := pow_unbounded_of_one_lt (l2sq (θ - θs) / t) one_lt_two
  have hex : ∃ j : ℕ, l2sq (θ - θs) ≤ (2 : ℝ) ^ j * t := ⟨j, ((div_lt_iff₀ ht).mp hj).le⟩
  have hfind := Nat.find_spec hex
  obtain ⟨j, hj⟩ := Nat.exists_eq_succ_of_ne_zero (n := Nat.find hex)
    fun hz => not_le_of_gt htlt (by simpa [hz] using hfind)
  have hlo : (2 : ℝ) ^ j * t < l2sq (θ - θs) :=
    lt_of_not_ge (Nat.find_min hex (hj.symm ▸ Nat.lt_succ_self j))
  rw [hj, pow_succ'] at hfind
  exact Set.mem_iUnion.mpr ⟨j, hlocal _ hK,
    by simpa only [t, mul_assoc] using hlo, by simpa only [t, mul_assoc] using hfind⟩

/-- Absorb the radial factors from `LocalizationInterface` into `denomBound k n CE`. -/
theorem local_ratio_bound {k n : ℕ} {fl CE : ℝ}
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
  unfold denomBound
  rw [mul_assoc (Vr _), mul_assoc (Vr _), ← ENNReal.ofReal_mul (by positivity),
    ← ENNReal.ofReal_mul (by positivity)]
  refine mul_le_mul' le_rfl (ENNReal.ofReal_le_ofReal ?_)
  have hρSq : 0 < rhoSq (k + 1) n := Real.sqrt_pos.mp hρ
  rw [show (Real.sqrt n * Real.sqrt (epsSq (k + 1) n) / 2) ^ (k + 1) *
        Real.exp (-(CE * n * epsSq (k + 1) n)) * (((k + 1).factorial : ℝ) *
          (Real.exp (-(fl * n * rhoSq (k + 1) n / 16)) + Real.exp (-(n / 8 : ℝ)))) =
      ((k + 1).factorial : ℝ) *
        ((Real.sqrt n * Real.sqrt (epsSq (k + 1) n) / 2) ^ (k + 1) *
            Real.exp (-(CE * n * epsSq (k + 1) n) + -(fl * n * rhoSq (k + 1) n / 16)) +
          (Real.sqrt n * Real.sqrt (epsSq (k + 1) n) / 2) ^ (k + 1) *
            Real.exp (-(CE * n * epsSq (k + 1) n) + -(n / 8 : ℝ))) by
    simp only [Real.exp_add]
    ring]
  refine mul_le_mul_of_nonneg_left (add_le_add ?_ ?_) (by positivity)
  · gcongr
    linarith
  · have h := mul_le_mul_of_nonneg_right hR₂
      (Real.exp_nonneg (-(n / 4 : ℝ) - CE * ((n : ℝ) * epsSq (k + 1) n)))
    simp only [mul_assoc, ← Real.exp_add] at h
    convert h using 3
    · ring
    · ring

/-- **The mass outside `K_n`** (eqs. `pf:eq:den` and `pf:eq:out`), from the mixture,
denominator and localization interfaces. With `C_E = C_D + B₁`, for every large `n`: `n > k+1`,
`sup_{K_n} ‖δ‖_∞ ≤ s_0`, and there is an event `Ω = Ω_E ∩ Ω_G` with
`P(Ωᶜ) ≤ c/(n ε_n²)` on which the evidence is at least `denomBound k n C_E` and
`Π(θ − θ* ∉ K_n ∣ y) ≤ r! (e^{−f̲ n ρ_n²/16} + e^{−n/8})`. -/
theorem outKn_posterior_bound (hMix : MixtureInterface) (hDen : DenominatorInterface)
    (hLoc : LocalizationInterface) (k : ℕ) (hk : 1 ≤ k) (κ κ' B₁ L fl fu Vb : ℝ)
    (hκ : 0 < κ) (hκ' : κ ≤ κ') (hB₁ : 0 ≤ B₁) (hL : 0 < L) (hfl : 0 < fl) :
    ∃ CE c : ℝ, 0 < CE ∧ 0 < c ∧ ∀ n₁ : ℕ, ∃ N : ℕ,
      ∀ (G : ℕ → Measure ℝ), PriorConditions k G κ κ' B₁ n₁ →
        ∀ n, N ≤ n → ∀ (τ : ℝ), 0 < τ → τ < 1 →
          ∀ (μ : Fin n → Measure ℝ) (θs : Fin n → ℝ), DataHyp k n τ μ θs L fl fu Vb →
            k + 1 < n ∧ (∀ δ ∈ Kn k n κ, ∀ i, |δ i| ≤ s0 L fl fu) ∧
            ∃ Ω : Set (Fin n → ℝ), MeasurableSet Ω ∧
              Measure.pi μ Ωᶜ ≤ ENNReal.ofReal (c * ((n : ℝ) * epsSq (k + 1) n)⁻¹) ∧
              ∀ y ∈ Ω, denomBound k n CE ≤ ∫⁻ lam, Nmass (k + 1) τ lam y θs Set.univ ∂(G n) ∧
                randPosterior τ 1 (G n) k n y {θ | θ - θs ∉ Kn k n κ} ≤
                  ENNReal.ofReal (((k + 1).factorial : ℝ) *
                    (Real.exp (-(fl * n * rhoSq (k + 1) n / 16)) + Real.exp (-(n / 8 : ℝ)))) := by
  obtain ⟨CD, CΩ, nD, hCD, hCΩ, hnD, hdenom⟩ := hDen k hk κ κ' L fl fu Vb hκ hκ' hL hfl
  obtain ⟨nL, _, hloc⟩ := hLoc k hk κ L fl fu Vb hκ hL hfl
  obtain ⟨nRad, hrad⟩ := Filter.eventually_atTop.mp
    (Asym.eventually_radial_bounds k hk κ fl Vb (CD + B₁) hκ hfl)
  obtain ⟨nLog, hlog⟩ := Asym.eventually_log_ge_one
  refine ⟨CD + B₁, CΩ + 64 / fl ^ 2, by linarith, by positivity, fun n₁ =>
    ⟨max (max n₁ nD) (max nL (max nRad nLog)), ?_⟩⟩
  intro G hGprior n hn₀ τ hτ₀ hτ₁ μ θs hdata
  simp only [max_le_iff] at hn₀
  obtain ⟨⟨hn₁', hnD'⟩, hnL', hnRad', hnLog'⟩ := hn₀
  have hkn : k + 1 < n := hnD.trans_le hnD'
  have hn : 0 < n := by omega
  have hn' : 0 < (n : ℝ) := by exact_mod_cast hn
  have hxr : (n : ℝ) * epsSq (k + 1) n ≤ (n : ℝ) * rhoSq (k + 1) n :=
    Asym.mul_epsSq_le_mul_rhoSq (k + 1) n (by omega) (by omega) (hlog n hnLog')
  have hGprob : IsProbabilityMeasure (G n) := hGprior.prob n hkn
  have hGpos : G n (Set.Iic 0) = 0 := hGprior.pos n hkn
  obtain ⟨ΩE, hΩE_meas, hΩE_prob, hΩE_bound⟩ := hdenom n hnD' τ hτ₀ hτ₁ μ θs hdata (G n) hGprob
  obtain ⟨hlocal, ΩG, hΩG_meas, hΩG_prob, hΩG_bound⟩ := hloc n hnL' τ hτ₀ hτ₁ μ θs hdata
  obtain ⟨hρ, _, _, _, hR₁, hCE_rad, hR₂⟩ := hrad n hnRad'
  refine ⟨hkn, hlocal, ΩE ∩ ΩG, hΩE_meas.inter hΩG_meas, ?_, fun y hy => ?_⟩
  · -- `P(Ωᶜ) ≤ C_Ω/x + 64/(f̲² n ρ_n²) ≤ (C_Ω + 64/f̲²) x⁻¹`
    have hx : 0 < (n : ℝ) * epsSq (k + 1) n := mul_pos hn' (Real.rpow_pos_of_pos hn' _)
    rw [Set.compl_inter, add_mul, ENNReal.ofReal_add (by positivity) (by positivity)]
    refine (measure_union_le _ _).trans
      (add_le_add ?_ (hΩG_prob.trans (ENNReal.ofReal_le_ofReal ?_)))
    · simpa [div_eq_mul_inv] using hΩE_prob
    · rw [← div_eq_mul_inv, div_div, mul_assoc]
      gcongr
  · -- the evidence bound and `Π(θ − θ* ∉ K_n ∣ y) ≤ r! (⋯)` on `Ω_E ∩ Ω_G`
    have hD_le := (denomBound_le_window hn (hGprior.window n hn₁' hkn)).trans (hΩE_bound y hy.1)
    refine ⟨hD_le, ?_⟩
    rw [((hMix k n hkn τ hτ₀ hτ₁ (G n) hGprob hGpos θs _ (measurableSet_Aout k n κ θs)).2.2 y).2.2]
    refine ENNReal.div_le_of_le_mul' (le_trans ?_ (mul_le_mul' hD_le le_rfl))
    exact ((lintegral_mono_ae ((ae_ge_ell hGpos (hGprior.support n hkn)).mono
      fun lam hlam => hΩG_bound y hy.2 lam hlam)).trans_eq (by simp)).trans
      (local_ratio_bound hn hfl hρ hR₁ hCE_rad hR₂)

/-- Divide the expected shell numerator by the lower bound for the mixture evidence,
using Tonelli over `(y, λ)` and the `G`-a.e. support bound `λ ≥ ℓ_n`. -/
private theorem shell_ratio_bound {k n : ℕ} {τ CE a A ℓ : ℝ}
    {G : Measure ℝ} [IsProbabilityMeasure G] {P : Measure (Fin n → ℝ)} [SFinite P]
    {θs : Fin n → ℝ} {good Z E : Set (Fin n → ℝ)}
    (hn : 0 < n) (hgood : MeasurableSet good) (hZmeas : MeasurableSet Z) (ha : 0 < a)
    (hGae : ∀ᵐ lam ∂G, ℓ ≤ lam)
    (hNmeas : Measurable fun p : (Fin n → ℝ) × ℝ => Nmass (k + 1) τ p.2 p.1 θs E)
    (hpost_eq : ∀ y, randPosterior τ 1 G k n y E =
      (∫⁻ lam, Nmass (k + 1) τ lam y θs E ∂G) /
        (∫⁻ lam, Nmass (k + 1) τ lam y θs Set.univ ∂G))
    (hD_le : ∀ y ∈ good, denomBound k n CE ≤
      ∫⁻ lam, Nmass (k + 1) τ lam y θs Set.univ ∂G)
    (hZ : good ⊆ Z)
    (hnum : ∀ lam, ℓ ≤ lam →
      ∫⁻ y, Z.indicator (fun y => Nmass (k + 1) τ lam y θs E) y ∂P
        ≤ Vr (k + 1) * ENNReal.ofReal ((2 * a * n * epsSq (k + 1) n) ^ ((k + 1 : ℝ) / 2)) *
          ENNReal.ofReal (Real.exp A)) :
    ∫⁻ y in good, randPosterior τ 1 G k n y E ∂P
      ≤ ENNReal.ofReal ((8 * a) ^ (((k + 1 : ℕ) : ℝ) / 2) *
        Real.exp (A + CE * n * epsSq (k + 1) n)) := by
  let r := k + 1
  let D := denomBound k n CE
  let F := fun y lam => Z.indicator (fun y => Nmass r τ lam y θs E) y
  have hn' : 0 < (n : ℝ) := by exact_mod_cast hn
  have heps : 0 < epsSq r n := Real.rpow_pos_of_pos hn' _
  have hFmeas : Measurable (Function.uncurry F) :=
    hNmeas.indicator (hZmeas.preimage measurable_fst)
  calc
    _ = ∫⁻ y, good.indicator (fun y => randPosterior τ 1 G k n y E) y ∂P :=
        (lintegral_indicator hgood _).symm
    _ ≤ ∫⁻ y, (∫⁻ lam, F y lam ∂G) / D ∂P := lintegral_mono fun y => by
      by_cases hy : y ∈ good
      · rw [Set.indicator_of_mem hy, hpost_eq y]
        simp only [F, Set.indicator_of_mem (hZ hy)]
        have := hD_le y hy
        gcongr
      · rw [Set.indicator_of_notMem hy]
        exact bot_le
    _ = (∫⁻ y, ∫⁻ lam, F y lam ∂G ∂P) / D := by
      simp_rw [div_eq_mul_inv]
      exact lintegral_mul_const _ hFmeas.lintegral_prod_right'
    _ = (∫⁻ lam, ∫⁻ y, F y lam ∂P ∂G) / D := by
      rw [lintegral_lintegral_swap hFmeas.aemeasurable]
    _ ≤ (Vr r * ENNReal.ofReal ((2 * a * n * epsSq r n) ^ ((r : ℝ) / 2)) *
          ENNReal.ofReal (Real.exp A)) / D := by
      gcongr
      rw [← mul_one (_ * ENNReal.ofReal (Real.exp A)), ← measure_univ (μ := G), ← lintegral_const]
      exact lintegral_mono_ae (hGae.mono fun lam hlam => by
        simpa only [F, r, Nat.cast_add, Nat.cast_one] using hnum lam hlam)
    _ ≤ _ := by
      refine ENNReal.div_le_of_le_mul' (le_of_eq ?_)
      have hbase : 2 * a * n * epsSq r n =
          8 * a * (Real.sqrt n * Real.sqrt (epsSq r n) / 2) ^ 2 := by
        rw [div_pow, mul_pow, Real.sq_sqrt hn'.le, Real.sq_sqrt heps.le]
        ring
      have hpow : (2 * a * n * epsSq r n) ^ ((r : ℝ) / 2) =
          (8 * a) ^ ((r : ℝ) / 2) * (Real.sqrt n * Real.sqrt (epsSq r n) / 2) ^ r := by
        rw [hbase, Real.mul_rpow (by positivity) (by positivity),
          ← Real.rpow_natCast_mul (by positivity) 2, Nat.cast_ofNat,
          mul_div_cancel₀ _ two_ne_zero, Real.rpow_natCast]
      unfold D denomBound
      rw [hpow]
      conv_lhs => rw [show A = -(CE * n * epsSq r n) + (A + CE * n * epsSq r n) by ring]
      rw [Real.exp_add]
      simp only [r, ENNReal.ofReal_mul (Real.exp_nonneg _),
        ENNReal.ofReal_mul (show 0 ≤ (8 * a) ^ (((k + 1 : ℕ) : ℝ) / 2) by positivity)]
      ac_rfl

/-- The residual shell factors are bounded by a geometric sequence with ratio one half. -/
private theorem dyadic_decay {r : ℕ} (hr : 2 ≤ r) {M X : ℝ} (hM : 0 < M)
    (hX : (r : ℝ) ≤ X) (j : ℕ) :
    (8 * ((2 : ℝ) ^ j * M)) ^ ((r : ℝ) / 2) * Real.exp (-((2 : ℝ) ^ j * X))
      ≤ ((8 * M) ^ ((r : ℝ) / 2) * Real.exp (-X)) * (1 / 2 : ℝ) ^ j := by
  have hr' : (2 : ℝ) ≤ r := by exact_mod_cast hr
  have hj : (j : ℝ) + 1 ≤ (2 : ℝ) ^ j := by exact_mod_cast Nat.lt_two_pow_self (n := j)
  have htwo : (2 : ℝ) ≤ Real.exp 1 := by linarith [Real.add_one_le_exp 1]
  rw [show 8 * ((2 : ℝ) ^ j * M) = (8 * M) * (2 : ℝ) ^ j by ring,
    Real.mul_rpow (by positivity) (by positivity), mul_assoc, mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  calc
    ((2 : ℝ) ^ j) ^ ((r : ℝ) / 2) * Real.exp (-((2 : ℝ) ^ j * X))
      ≤ Real.exp ((j : ℝ) * (r / 2)) * Real.exp (-((2 : ℝ) ^ j * X)) := by
          rw [← Real.rpow_natCast_mul (by norm_num), ← Real.exp_one_rpow ((j : ℝ) * (r / 2))]
          gcongr
    _ ≤ Real.exp (-X + -(j : ℝ)) := by
          rw [← Real.exp_add]
          apply Real.exp_le_exp.mpr
          nlinarith [mul_nonneg (show 0 ≤ (2 : ℝ) ^ j - ((j : ℝ) + 1) by linarith)
              (show 0 ≤ X by linarith),
            mul_nonneg (show 0 ≤ (j : ℝ) by positivity) (show 0 ≤ X - r / 2 - 1 by linarith)]
    _ = Real.exp (-X) * Real.exp (-1) ^ j := by
          rw [Real.exp_add, ← Real.exp_nat_mul]
          ring_nf
    _ ≤ Real.exp (-X) * (1 / 2 : ℝ) ^ j := by
          rw [Real.exp_neg 1, one_div]
          gcongr

/-- **Theorem 1 at unit scale (`σ₀ = 1`)**, assembled from the four internal interfaces. -/
theorem rand_main_unit_of_interfaces (hMix : MixtureInterface) (hDen : DenominatorInterface)
    (hLoc : LocalizationInterface) (hSh : ShellInterface) : RandMainUnitStatement := by
  intro k hk κ κ' B₁ L fl fu Vb hκ hκ' hB₁ hL hfl
  obtain ⟨CE, Cout, hCE, hCout, hout⟩ :=
    outKn_posterior_bound hMix hDen hLoc k hk κ κ' B₁ L fl fu Vb hκ hκ' hB₁ hL hfl
  let r := k + 1
  let A := max 0 (Cfine r fl / κ ^ 2)
  let M := 1 + 32 / fl * (CE + 1 + A)
  have hA : 0 ≤ A := le_max_left _ _
  have hM1 : 1 ≤ M := le_add_of_nonneg_right (by positivity)
  have hM : 0 < M := zero_lt_one.trans_le hM1
  let b := fl / 16 * M
  let s := fl ^ 2 / 256 * M
  let V := (8 * M) ^ ((r : ℝ) / 2)
  have hb : 0 < b := mul_pos (by positivity) hM
  have hs : 0 < s := mul_pos (by positivity) hM
  have hV : 0 ≤ V := Real.rpow_nonneg (by positivity) _
  have hbudget : CE + 1 + Cfine r fl / (κ ^ 2 * M ^ (2 * r - 1)) ≤ b := by
    have hq : Cfine r fl / (κ ^ 2 * M ^ (2 * r - 1)) ≤ A := by
      rw [← div_div]
      exact (div_le_div_of_nonneg_right (le_max_right 0 _) (by positivity)).trans
        (div_le_self hA (one_le_pow₀ hM1))
    have heq : fl / 32 * M = fl / 32 + (CE + 1 + A) := by
      dsimp [M]
      field_simp
    dsimp [b]
    linarith
  obtain ⟨n₃, _, hshell⟩ := hSh k hk κ L fl fu Vb hκ hL hfl M hM
  obtain ⟨n₄, hxlarge⟩ := Asym.eventually_mul_epsSq_ge r (Nat.succ_pos k) ((r : ℝ) / b)
  obtain ⟨n₅, hlog⟩ := Asym.eventually_log_ge_one
  let Cscore := (4 / 9 + 8 * (r : ℝ) / 3) / s + 1 / 2
  let Clocal := (Nat.factorial r : ℝ) * ((fl / 16)⁻¹ + (1 / 8 : ℝ)⁻¹)
  let Cshell := V * b⁻¹ * 2
  have hCscore : 0 ≤ Cscore := add_nonneg (div_nonneg (by positivity) hs.le) (by norm_num)
  have hClocal : 0 ≤ Clocal := mul_nonneg (Nat.cast_nonneg _) (by positivity)
  have hCshell : 0 ≤ Cshell := mul_nonneg (mul_nonneg hV (inv_nonneg.mpr hb.le)) zero_le_two
  refine ⟨M, Cout + Cscore + (Clocal + Cshell), hM, by positivity, fun n₁ => ?_⟩
  obtain ⟨nO, hout⟩ := hout n₁
  refine ⟨max nO (max n₃ (max n₄ n₅)), ?_⟩
  intro G hGprior n hn₀ τ hτ₀ hτ₁ μ θs hdata
  simp only [max_le_iff] at hn₀
  obtain ⟨hnO, hn₃', hn₄', hn₅'⟩ := hn₀
  obtain ⟨hkn, hlocal, ΩO, hΩO_meas, hΩO_prob, hΩO⟩ := hout G hGprior n hnO τ hτ₀ hτ₁ μ θs hdata
  obtain ⟨hn, hxlarge⟩ := hxlarge n hn₄'
  have hn' : 0 < (n : ℝ) := by exact_mod_cast hn
  let x := (n : ℝ) * epsSq r n
  have hx : 0 < x := mul_pos hn' (Real.rpow_pos_of_pos hn' _)
  have hxn : x ≤ n := Asym.mul_epsSq_le r n (by omega)
  have hxr : x ≤ (n : ℝ) * rhoSq r n :=
    Asym.mul_epsSq_le_mul_rhoSq r n (Nat.le_add_left 1 k) (by omega) (hlog n hn₅')
  have hX : (r : ℝ) ≤ b * x := (div_le_iff₀' hb).mp hxlarge
  have (i : Fin n) : IsProbabilityMeasure (μ i) := hdata.prob i
  let Gn := G n
  have hGprob : IsProbabilityMeasure Gn := hGprior.prob n hkn
  have hGpos : Gn (Set.Iic 0) = 0 := hGprior.pos n hkn
  let J := Jshell k n fl M
  let P := Measure.pi μ
  let Z := OmegaZeta r n J τ θs
  let post := randPosterior τ 1 Gn k n
  obtain ⟨hJpos, hJm, hJlower, hnum⟩ := hshell n hn₃'
  have hJlower' : s * x ≤ (J : ℝ) := by simpa [s, x, r, J, mul_assoc] using hJlower
  have hZmeas : MeasurableSet Z := measurableSet_OmegaZeta r n J τ θs
  let good := ΩO ∩ Z
  have hgood : MeasurableSet good := hΩO_meas.inter hZmeas
  have hprobBad : P goodᶜ ≤ ENNReal.ofReal ((Cout + Cscore) * x⁻¹) := by
    rw [Set.compl_inter, add_mul, ENNReal.ofReal_add (by positivity) (by positivity)]
    refine (measure_union_le _ _).trans (add_le_add hΩO_prob ?_)
    refine (score_events k hk n hkn J hJpos hJm τ L fl fu Vb ⟨hτ₀, hτ₁⟩ hL hfl μ θs hdata).trans
      (ENNReal.ofReal_le_ofReal ?_)
    calc
      _ ≤ 4 / (9 * (s * x)) + 1 / (2 * x) + 8 * (k + 1 : ℝ) / (3 * (s * x)) := by
        gcongr
        linarith only [hJlower', show (0 : ℝ) ≤ k + 1 by positivity]
      _ = Cscore * x⁻¹ := by
        dsimp [Cscore, r]
        push_cast
        field_simp
        ring
  let a := fun j : ℕ => (2 : ℝ) ^ j * M
  let B := fun j => Eshell k n L fl fu (a j) θs
  have hlocal' (y : Fin n → ℝ) (hy : y ∈ good) :
      post y {θ | θ - θs ∉ Kn k n κ} ≤ ENNReal.ofReal (Clocal * x⁻¹) := by
    refine (hΩO y hy.1).2.trans (ENNReal.ofReal_le_ofReal ?_)
    dsimp [Clocal]
    rw [mul_assoc (Nat.factorial r : ℝ), add_mul]
    refine mul_le_mul_of_nonneg_left (add_le_add ?_ ?_) (by positivity)
    · exact (Real.exp_le_exp.mpr (by linarith only [mul_le_mul_of_nonneg_left hxr hfl.le])).trans
        (Asym.exp_neg_mul_le_inv (by positivity) hx)
    · exact (Real.exp_le_exp.mpr (by linarith only [hxn])).trans
        (Asym.exp_neg_mul_le_inv (by norm_num) hx)
  have hmixB (j : ℕ) :=
    hMix k n hkn τ hτ₀ hτ₁ Gn hGprob hGpos θs (B j) (measurableSet_Eshell ..)
  have hpeel (j : ℕ) : ∫⁻ y in good, post y (B j) ∂P
      ≤ ENNReal.ofReal (V * b⁻¹ * x⁻¹) * (2⁻¹ : ℝ≥0∞) ^ j := by
    have ha : M ≤ a j := le_mul_of_one_le_left hM.le (one_le_pow₀ (by norm_num))
    apply (shell_ratio_bound hn hgood hZmeas (hM.trans_le ha)
      (ae_ge_ell hGpos (hGprior.support n hkn)) (hmixB j).1 (fun y => ((hmixB j).2.2 y).2.2)
      (fun y hy => (hΩO y hy.1).1) (fun _ hy => hy.2) (hnum (a j) ha τ hτ₀ hτ₁ μ θs hdata)).trans
    rw [show (2⁻¹ : ℝ≥0∞) ^ j = ENNReal.ofReal ((1 / 2 : ℝ) ^ j) by
        rw [ENNReal.ofReal_pow (by norm_num), one_div, ENNReal.ofReal_inv_of_pos two_pos,
          ENNReal.ofReal_ofNat],
      ← ENNReal.ofReal_mul (by positivity)]
    apply ENNReal.ofReal_le_ofReal
    calc
      _ ≤ (8 * a j) ^ ((r : ℝ) / 2) * Real.exp (-((2 : ℝ) ^ j * (b * x))) := by
        refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) (by positivity)
        have h := mul_le_mul_of_nonneg_right
          (hbudget.trans (mul_le_mul_of_nonneg_left ha (by positivity))) hx.le
        dsimp [a, b, x] at h ⊢
        nlinarith only [h]
      _ ≤ (V * Real.exp (-(b * x))) * (1 / 2 : ℝ) ^ j := dyadic_decay (Nat.succ_le_succ hk) hM hX j
      _ ≤ _ := by
        rw [mul_assoc V b⁻¹ x⁻¹]
        gcongr
        exact Asym.exp_neg_mul_le_inv hb hx
  obtain ⟨_, hFmeas, hmix_far⟩ :=
    hMix k n hkn τ hτ₀ hτ₁ Gn hGprob hGpos θs (farSet k θs M) (measurableSet_farSet k θs M)
  refine ⟨hFmeas, ?_⟩
  let F := fun y => post y (farSet k θs M)
  have hgoodInt : ∫⁻ y in good, F y ∂P ≤ ENNReal.ofReal ((Clocal + Cshell) * x⁻¹) := by
    calc
      _ ≤ ∫⁻ y in good, ENNReal.ofReal (Clocal * x⁻¹) + ∑' j, post y (B j) ∂P :=
        setLIntegral_mono' hgood fun y hy =>
          (measure_mono (farSet_subset_shells θs hn hM hlocal)).trans
            ((measure_union_le _ _).trans (add_le_add (hlocal' y hy) (measure_iUnion_le _)))
      _ = ENNReal.ofReal (Clocal * x⁻¹) * P good + ∑' j, ∫⁻ y in good, post y (B j) ∂P := by
        rw [lintegral_add_left measurable_const, lintegral_const,
          Measure.restrict_apply_univ, lintegral_tsum fun j => (hmixB j).2.1.aemeasurable]
      _ ≤ ENNReal.ofReal (Clocal * x⁻¹) +
          ∑' j : ℕ, ENNReal.ofReal (V * b⁻¹ * x⁻¹) * (2⁻¹ : ℝ≥0∞) ^ j :=
        add_le_add (mul_le_of_le_one_right zero_le prob_le_one) (ENNReal.tsum_le_tsum hpeel)
      _ = _ := by
        rw [ENNReal.tsum_mul_left, ENNReal.tsum_geometric_two, ← ENNReal.ofReal_ofNat (n := 2),
          ← ENNReal.ofReal_mul (by positivity),
          ← ENNReal.ofReal_add (by positivity) (by positivity)]
        congr 1
        dsimp [Cshell]
        ring
  have hbadInt : ∫⁻ y in goodᶜ, F y ∂P ≤ P goodᶜ := by
    refine (lintegral_mono (μ := P.restrict goodᶜ) (g := fun _ => 1) fun y => ?_).trans_eq (by simp)
    dsimp only [F, post]
    rw [(hmix_far y).2.2]
    apply ENNReal.div_le_of_le_mul'
    rw [mul_one]
    exact lintegral_mono fun lam => lintegral_mono_set (Set.subset_univ _)
  rw [Asym.massRate_eq_inv k n hn, ← lintegral_add_compl F hgood, add_comm]
  refine (add_le_add (hbadInt.trans hprobBad) hgoodInt).trans_eq ?_
  rw [← ENNReal.ofReal_add (by positivity) (by positivity), ← add_mul]

end BQTF.RandLam
