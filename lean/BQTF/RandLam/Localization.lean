import BQTF.RandLam.Interfaces

/-!
# Random penalty: uniform localization (Lemma `pf:lem:local`)

Owner: Opus CP. Proves `LocalizationInterface`.

Part (a) and the bound `P(Ω_Gᶜ) ≤ 64/(f̲² n ρ_n²)` are the fixed-penalty `localization` with
`c = κ` (its `K_n` has `T_n = 4n^r/ℓ_n`). The new part: on `Ω_G`, for **every** `λ ≥ ℓ_n`,
the unnormalized mass `N_λ(θ − θ* ∉ K_n)` is bounded. The private helpers `local_ray_bound`,
`local_gamma_tail`, `norm_NT_le_empNorm` of `BQTF/Localization.lean` are copied below with
the prefix `rl_` (rule L1). The only change from the fixed-penalty argument is in `A₂`:
`TV(θ)/T_n = ℓ_n ‖Dθ‖₁/(4n) ≤ λ ‖Dθ‖₁/(4n)` for `λ ≥ ℓ_n`.
The event is `Ω = (toMeasurable P Ω_Gᶜ)ᶜ ⊆ Ω_G`: measurable, with `P(Ωᶜ) = P(Ω_Gᶜ)`.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal Topology

noncomputable section

namespace BQTF.RandLam

open BQTF

private theorem rl_local_ray_bound {k n : ℕ} {c L fl fu Vb τ : ℝ}
    (hn : 0 < n) (hL : 0 < L) (hfl : 0 < fl)
    {μ : Fin n → Measure ℝ} {θs : Fin n → ℝ}
    (hτ : 0 < τ ∧ τ < 1) (hdata : DataHyp k n τ μ θs L fl fu Vb)
    (hρ : 0 < Real.sqrt (rhoSq (k + 1) n)) (hT : 0 < Tn (k + 1) n (lamSeq c k n))
    (hlocal : ∀ δ ∈ Kn k n c, ∀ i, |δ i| ≤ s0 L fl fu)
    {y : Fin n → ℝ} (hy : y ∈ OmegaG k n c τ fl μ θs) {δ : Fin n → ℝ} (hδ : δ ∉ Kn k n c) :
    let ρ := Real.sqrt (rhoSq (k + 1) n)
    let T := Tn (k + 1) n (lamSeq c k n)
    let α := fl / 4 * n * rhoSq (k + 1) n
    let t := max (empNorm δ / ρ) (TVr (k + 1) n δ / T)
    1 < t ∧ -α * t ≤ lossHat τ (y - θs) δ ∧
      (TVr (k + 1) n δ / T ≤ empNorm δ / ρ →
        α * (empNorm δ / ρ) ≤ lossHat τ (y - θs) δ) := by
  intro ρ T α t
  let r := k + 1
  let v := t⁻¹ • δ
  have ht : 1 < t := by
    contrapose! hδ
    exact ⟨(div_le_one hρ).mp ((le_max_left _ _).trans hδ),
      (div_le_one hT).mp ((le_max_right _ _).trans hδ)⟩
  have ht₀ : 0 < t := zero_lt_one.trans ht
  have hE : empNorm v = empNorm δ / t := by
    rw [empNorm_smul, abs_of_pos (inv_pos.2 ht₀), inv_mul_eq_div]
  have hV : TVr r n v = TVr r n δ / t := by
    rw [TVr_smul, abs_of_pos (inv_pos.2 ht₀), inv_mul_eq_div]
  have hv : v ∈ Kn k n c :=
    ⟨hE.trans_le ((div_le_comm₀ ht₀ hρ).mpr (le_max_left _ _)),
     hV.trans_le ((div_le_comm₀ ht₀ hT).mpr (le_max_right _ _))⟩
  have hloss (Z w : Fin n → ℝ) : |lossHat τ Z w| ≤ l1norm w :=
    (Finset.abs_sum_le_sum_abs ..).trans <| Finset.sum_le_sum fun i _ => by
      simpa [BQTF.ell] using (ell_props τ (Z i) hτ).2.2.1 (w i) 0
  have hbd : BddAbove ((fun w => |lossHat τ (y - θs) w - lossExp τ μ θs w|) '' Kn k n c) := by
    have : ∀ i, IsProbabilityMeasure (μ i) := hdata.prob
    refine ⟨2 * (n * s0 L fl fu), ?_⟩
    rintro _ ⟨w, hw, rfl⟩
    have hb : ∀ᵐ z ∂Measure.pi μ, ‖lossHat τ (z - θs) w‖ ≤ l1norm w :=
      Filter.Eventually.of_forall fun z => by
        simpa only [Real.norm_eq_abs] using hloss (z - θs) w
    have hE' : |lossExp τ μ θs w| ≤ l1norm w := by
      simpa [lossExp, Real.norm_eq_abs, measureReal_def] using norm_integral_le_of_norm_le_const hb
    have hl1 : l1norm w ≤ n * s0 L fl fu :=
      (Finset.sum_le_sum fun i _ => hlocal w hw i).trans_eq (by simp)
    linarith [abs_sub (lossHat τ (y - θs) w) (lossExp τ μ θs w), hloss (y - θs) w]
  have hdev : |lossHat τ (y - θs) v - lossExp τ μ θs v| ≤ α :=
    (le_csSup hbd ⟨v, hv, rfl⟩).trans hy
  have hbase : lossExp τ μ θs v - α ≤ lossHat τ (y - θs) v := by linarith [(abs_le.mp hdev).1]
  have hray := lossHat_ray τ hτ (y - θs) δ ht.le
  refine ⟨ht, ?_, ?_⟩
  · nlinarith [hray, hbase, lossExp_nonneg hdata hτ hL hfl v]
  · intro hd
    have he : t = empNorm δ / ρ := max_eq_left hd
    have hEq : empNorm v = ρ := by
      rw [hE, div_eq_iff ht₀.ne', he, mul_comm ρ, div_mul_cancel₀ _ hρ.ne']
    have hSq := sq_empNorm v
    rw [hEq, Real.sq_sqrt (Real.sqrt_pos.mp hρ).le,
      eq_div_iff (Nat.cast_ne_zero.mpr hn.ne')] at hSq
    have hμv := lossExp_quadratic_lower hdata hτ hL hfl v fun i =>
      (hlocal v hv i).trans ((min_le_right _ _).trans (min_le_left _ _))
    rw [← hSq] at hμv
    have hv' : α ≤ lossHat τ (y - θs) v := by
      dsimp only [α] at hbase ⊢
      linarith
    rw [← he]
    nlinarith [hray, hv']

private theorem rl_local_gamma_tail (n r : ℕ) (hn : 0 < n) {lam α : ℝ} (hlam : 0 < lam)
    (hα : α + 1 ≤ n / 32) :
    (∫⁻ u, Set.indicator {u : Fin (n - r) → ℝ | 2 * n < lam * l1norm u}
      (fun u => ENNReal.ofReal (Real.exp ((α + 1) * (lam * l1norm u / (4 * n) + 1 / 2)))) u
      ∂Qlam (n - r) lam) ≤ ENNReal.ofReal (Real.exp (-(n / 4 : ℝ))) := by
  have hn' : 0 < (n : ℝ) := by exact_mod_cast hn
  let b := (α + 1) / (4 * n) + 1 / 2
  let A := (α + 1) / 2 - n
  have hb : b ≤ 51 / 100 := by
    have : (α + 1) / (4 * n) ≤ 1 / 128 := (div_le_iff₀ (by positivity)).mpr (by linarith)
    dsimp [b]
    linarith
  have hbase : (1 - b)⁻¹ ≤ Real.exp (23 / 32) := by
    refine (inv_anti₀ (by norm_num) (by linarith : (49 / 100 : ℝ) ≤ 1 - b)).trans ?_
    refine le_trans ?_ (Real.sum_le_exp_of_nonneg (x := (23 / 32 : ℝ)) (by norm_num) 5)
    norm_num [Finset.sum_range_succ, Nat.factorial]
  calc
    _ ≤ ∫⁻ u, ENNReal.ofReal (Real.exp A) *
        ENNReal.ofReal (Real.exp (b * (lam * l1norm u))) ∂Qlam (n - r) lam := by
      refine lintegral_mono (Set.indicator_le fun u hu => ?_)
      rw [← ENNReal.ofReal_mul (Real.exp_nonneg _), ← Real.exp_add]
      gcongr
      have hu' : 2 * (n : ℝ) < lam * l1norm u := hu
      dsimp [A, b]
      ring_nf at hu' ⊢
      linarith
    _ = ENNReal.ofReal (Real.exp A) * ENNReal.ofReal ((1 - b)⁻¹ ^ (n - r)) := by
      rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
        Qlam_lintegral_exp_l1 _ hlam (by linarith)]
    _ ≤ ENNReal.ofReal (Real.exp A) * ENNReal.ofReal (Real.exp ((n : ℝ) * (23 / 32))) := by
      gcongr
      calc (1 - b)⁻¹ ^ (n - r)
          ≤ Real.exp (23 / 32) ^ (n - r) := pow_le_pow_left₀ (inv_nonneg.2 (by linarith)) hbase _
        _ = Real.exp (((n - r : ℕ) : ℝ) * (23 / 32)) := (Real.exp_nat_mul _ _).symm
        _ ≤ _ := by
          gcongr
          exact_mod_cast Nat.sub_le n r
    _ ≤ _ := by
      rw [← ENNReal.ofReal_mul (Real.exp_nonneg _), ← Real.exp_add]
      gcongr
      dsimp [A]
      linarith

private theorem rl_norm_NT_le_empNorm {r n : ℕ} (hr : 1 ≤ r) (hn : r < n)
    (θ θs : Fin n → ℝ) : l2norm (NT r n (θ - θs)) ≤ Real.sqrt n * empNorm (θ - θs) := by
  obtain ⟨⟨v, u⟩, rfl⟩ := (coordMap_bijective r n hr hn).1.2 θ
  rw [← sub_cbar_eq r n hr hn, l2norm, empNorm, ← Real.sqrt_mul (Nat.cast_nonneg n),
    mul_div_cancel₀ _ (Nat.cast_ne_zero.mpr (by omega))]
  exact Real.sqrt_le_sqrt (by
    linarith [pythagoras r n hr hn θs v u, l2sq_nonneg (Pperp r n (Smul r n (u - ustar r n θs)))])

/-- **Uniform localization** (Lemma `pf:lem:local`), interface `LocalizationInterface`.
On `Ω ⊆ Ω_G`, for **every** `λ ≥ ℓ_n = lamSeq κ k n`,
`N_λ(θ − θ* ∉ K_n) ≤ V_r r! {(2√n ρ_n/α)^r e^{−α/2} + (√n ρ_n)^r e^{−n/4}}`. -/
theorem localization_interface : LocalizationInterface := by
  intro k hk κ L fl fu Vb hκ hL hfl
  obtain ⟨n₂, hn₂, hloc⟩ := localization k hk κ L fl fu Vb hκ hL hfl 0
  obtain ⟨N, hN⟩ :=
    Filter.eventually_atTop.mp (Asym.eventually_radial_bounds k hk κ fl Vb 0 hκ hfl)
  refine ⟨max n₂ N, hn₂.trans_le (le_max_left _ _), ?_⟩
  intro n hn τ hτ₀ hτ₁ μ θs hdata
  obtain ⟨hlocal, hprob, -⟩ := hloc n ((le_max_left _ _).trans hn) τ hτ₀ hτ₁ μ θs hdata
  obtain ⟨hρ, -, hV, hαn, -⟩ := hN n ((le_max_right _ _).trans hn)
  have hnr : k + 1 < n := hn₂.trans_le ((le_max_left _ _).trans hn)
  let P := Measure.pi μ
  let OG := OmegaG k n κ τ fl μ θs
  refine ⟨hlocal, (toMeasurable P OGᶜ)ᶜ, (measurableSet_toMeasurable _ _).compl, ?_, ?_⟩
  · rwa [compl_compl, measure_toMeasurable]
  · intro y hy lam hlamge
    have hy' : y ∈ OG := not_not.mp fun h => hy (subset_toMeasurable P OGᶜ h)
    let r := k + 1
    let ρ := Real.sqrt (rhoSq r n)
    let α := fl / 4 * n * rhoSq r n
    let lam₀ := lamSeq κ k n
    let T := Tn r n lam₀
    let A := {θ | θ - θs ∉ Kn k n κ}
    let A₁ := A ∩ {θ | TVr r n (θ - θs) / T ≤ empNorm (θ - θs) / ρ}
    let A₂ := A ∩ {θ | empNorm (θ - θs) / ρ < TVr r n (θ - θs) / T}
    let u := diffOp r n
    have hn₀ : 0 < n := by omega
    have hn' : 0 < (n : ℝ) := by exact_mod_cast hn₀
    have hlam₀ : 0 < lam₀ := mul_pos hκ (Real.rpow_pos_of_pos hn' _)
    have hlam : 0 < lam := hlam₀.trans_le hlamge
    have hT : 0 < T := by
      dsimp [T, Tn]
      positivity
    have hα : 0 < α := by
      have := Real.sqrt_pos.mp hρ
      positivity
    have hA : MeasurableSet A :=
      ((isClosed_Kset r n ρ T).measurableSet.preimage (measurable_id.sub_const _)).compl
    have hE_m : Measurable (fun θ => empNorm (θ - θs) / ρ) :=
      ((continuous_empNorm n).measurable.comp (measurable_id.sub_const _)).div_const ρ
    have hT_m : Measurable (fun θ => TVr r n (θ - θs) / T) :=
      ((continuous_TVr r n).measurable.comp (measurable_id.sub_const _)).div_const T
    have hSub : A ⊆ A₁ ∪ A₂ := fun θ hθ =>
      (le_or_gt (TVr r n (θ - θs) / T) (empNorm (θ - θs) / ρ)).imp (And.intro hθ) (And.intro hθ)
    have hRay (θ : Fin n → ℝ) (hθ : θ ∈ A) :=
      rl_local_ray_bound hn₀ hL hfl ⟨hτ₀, hτ₁⟩ hdata hρ hT hlocal hy' hθ
    have h₁ : Nmass r τ lam y θs A₁ ≤ Vr r * ENNReal.ofReal
        ((r.factorial : ℝ) * (2 * Real.sqrt n * ρ / α) ^ r * Real.exp (-α / 2)) := by
      let κ₁ := α / (2 * (Real.sqrt n * ρ))
      have hκ₁ : 0 < κ₁ := by positivity
      unfold Nmass
      rw [← lintegral_indicator (hA.inter (measurableSet_le hT_m hE_m))]
      calc
        _ ≤ ∫⁻ θ, ENNReal.ofReal (Real.exp (-α / 2)) *
            ENNReal.ofReal (Real.exp (-(κ₁ * l2norm (NT r n (θ - θs))))) ∂nu r n lam := by
          refine lintegral_mono (Set.indicator_le fun θ hθ => ?_)
          rw [← ENNReal.ofReal_mul (Real.exp_nonneg _), ← Real.exp_add]
          gcongr
          obtain ⟨htt, _, hLoss⟩ := hRay θ hθ.1
          rw [max_eq_left hθ.2] at htt
          have hnt := rl_norm_NT_le_empNorm (Nat.succ_pos k) hnr θ θs
          have hh : κ₁ * l2norm (NT r n (θ - θs)) ≤ α / 2 * (empNorm (θ - θs) / ρ) := by
            refine (mul_le_mul_of_nonneg_left hnt hκ₁.le).trans_eq ?_
            dsimp [κ₁]
            field_simp
          have hL' : α * (empNorm (θ - θs) / ρ) ≤ lossHat τ (y - θs) (θ - θs) := hLoss hθ.2
          have htt' : 1 < empNorm (θ - θs) / ρ := htt
          nlinarith
        _ = _ := by
          have hk : κ₁⁻¹ = 2 * Real.sqrt n * ρ / α := by
            dsimp [κ₁]
            rw [inv_div, mul_assoc]
          rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
            nu_lintegral_exp_NT r n (Nat.succ_pos k) hnr lam κ₁ hlam hκ₁,
            mul_left_comm, ← ENNReal.ofReal_mul (Real.exp_nonneg _), hk, mul_comm (Real.exp _)]
    have hTruth : TVr r n θs / T ≤ 1 / 2 := by
      calc TVr r n θs / T ≤ Vb / T := div_le_div_of_nonneg_right
            (by simpa [r, TVr_eq_TV] using hdata.signal) hT.le
        _ = κ * Vb / (4 * Real.sqrt n) := by
          dsimp [T, lam₀, r]
          rw [Asym.Tn_eq k n hn₀ κ hκ]
          field_simp
        _ ≤ 1 / 2 := hV
    have h₂ : Nmass r τ lam y θs A₂ ≤ Vr r * ENNReal.ofReal
        ((r.factorial : ℝ) * (Real.sqrt n * ρ) ^ r * Real.exp (-(n / 4 : ℝ))) := by
      let q (v : Fin (n - r) → ℝ) := lam * l1norm v / (4 * n) + 1 / 2
      let R := Real.sqrt n * ρ
      let S := {v : Fin (n - r) → ℝ | 2 * n < lam * l1norm v}
      let U := {θ | l2norm (NT r n (θ - θs)) ≤ R * q (u θ)}
      let H := S.indicator (fun v => ENNReal.ofReal (Real.exp (α * q v)))
      have hq (v : Fin (n - r) → ℝ) : 0 ≤ q v := by
        dsimp [q]
        unfold l1norm
        positivity
      have hl1c : Continuous (l1norm (m := n - r)) := by
        unfold l1norm
        fun_prop
      have hqc : Continuous q := by fun_prop
      have hSm : MeasurableSet S := measurableSet_lt measurable_const (by fun_prop)
      have hHm : Measurable H :=
        (Real.measurable_exp.comp (measurable_const.mul hqc.measurable)).ennreal_ofReal.indicator
          hSm
      unfold Nmass
      rw [← lintegral_indicator (hA.inter (measurableSet_lt hE_m hT_m))]
      calc
        _ ≤ ∫⁻ θ, U.indicator (fun θ => H (u θ)) θ ∂nu r n lam := by
          refine lintegral_mono (Set.indicator_le fun θ hθ => ?_)
          let δ := θ - θs
          let t := TVr r n δ / T
          obtain ⟨htt, hLoss, _⟩ := hRay θ hθ.1
          rw [max_eq_right hθ.2.le] at htt hLoss
          have hTri : TVr r n δ ≤ TVr r n θ + TVr r n θs := by
            unfold TVr l1norm
            rw [← mul_add, diffOp_sub, ← Finset.sum_add_distrib]
            gcongr with i
            exact abs_sub (u θ i) (u θs i)
          have htheta : TVr r n θ / T ≤ lam * l1norm (u θ) / (4 * n) := by
            rw [show TVr r n θ / T = lam₀ * l1norm (u θ) / (4 * n) by
              dsimp [T, Tn, TVr, r, u]
              rw [pow_succ]
              field_simp]
            unfold l1norm
            gcongr
            exact hlamge
          have htq : t ≤ q (u θ) := by
            calc t ≤ (TVr r n θ + TVr r n θs) / T := div_le_div_of_nonneg_right hTri hT.le
              _ = TVr r n θ / T + TVr r n θs / T := add_div _ _ _
              _ ≤ q (u θ) := add_le_add htheta hTruth
          have hθS : u θ ∈ S := by
            have h1 : 1 < lam * l1norm (u θ) / (4 * n) + 1 / 2 := (show 1 < t from htt).trans_le htq
            have h2 : (1 / 2 : ℝ) < lam * l1norm (u θ) / (4 * n) := by linarith
            change 2 * (n : ℝ) < lam * l1norm (u θ)
            linarith [(lt_div_iff₀ (by positivity : 0 < 4 * (n : ℝ))).mp h2]
          have hθU : θ ∈ U := (rl_norm_NT_le_empNorm (Nat.succ_pos k) hnr θ θs).trans (by
            simpa [R, mul_assoc] using
              mul_le_mul_of_nonneg_left ((div_le_iff₀' hρ).mp (hθ.2.le.trans htq))
                (Real.sqrt_nonneg n))
          simp only [H, Set.indicator_of_mem hθU, Set.indicator_of_mem hθS]
          gcongr
          have hL' : -α * q (u θ) ≤ lossHat τ (y - θs) δ :=
            (mul_le_mul_of_nonpos_left htq (neg_nonpos.2 hα.le)).trans hLoss
          linarith
        _ = Vr r * (∫⁻ v, ENNReal.ofReal ((R * q v) ^ r) * H v ∂Qlam (n - r) lam) :=
          vol_formula r n (Nat.succ_pos k) hnr lam hlam θs H hHm
            (fun v => R * q v) (measurable_const.mul hqc.measurable)
            (fun v => mul_nonneg (by positivity) (hq v))
        _ ≤ Vr r * (ENNReal.ofReal ((r.factorial : ℝ) * R ^ r) *
            ENNReal.ofReal (Real.exp (-(n / 4 : ℝ)))) := by
          gcongr
          let f := S.indicator (fun v => ENNReal.ofReal (Real.exp ((α + 1) * q v)))
          calc
            _ ≤ ∫⁻ v, ENNReal.ofReal ((r.factorial : ℝ) * R ^ r) * f v ∂Qlam (n - r) lam := by
              refine lintegral_mono fun v => ?_
              by_cases hv : v ∈ S
              · simp only [H, f, Set.indicator_of_mem hv,
                  ← ENNReal.ofReal_mul' (Real.exp_nonneg _)]
                refine ENNReal.ofReal_le_ofReal ?_
                have h := (div_le_iff₀ (by positivity : 0 < (r.factorial : ℝ))).mp
                  (Real.pow_div_factorial_le_exp (q v) (hq v) r)
                rw [mul_pow, show (α + 1) * q v = q v + α * q v by ring, Real.exp_add (q v)]
                calc R ^ r * q v ^ r * Real.exp (α * q v)
                    ≤ R ^ r * (Real.exp (q v) * r.factorial) * Real.exp (α * q v) := by gcongr
                  _ = _ := by ring
              · simp [H, f, hv]
            _ ≤ _ := by
              rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
              exact mul_le_mul_right (rl_local_gamma_tail n r hn₀ hlam hαn) _
        _ = _ := by rw [← ENNReal.ofReal_mul (by positivity)]
    calc Nmass r τ lam y θs A
        ≤ Nmass r τ lam y θs A₁ + Nmass r τ lam y θs A₂ :=
          (lintegral_mono_set hSub).trans (lintegral_union_le _ _ _)
      _ ≤ _ := by
        refine (add_le_add h₁ h₂).trans_eq ?_
        rw [← mul_add, ← ENNReal.ofReal_add (by positivity) (by positivity)]
        congr 2
        dsimp [α, ρ, r]
        ring

end BQTF.RandLam
