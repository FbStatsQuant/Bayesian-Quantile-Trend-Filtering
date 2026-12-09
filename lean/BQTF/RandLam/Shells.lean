import BQTF.RandLam.Interfaces

/-!
# Uniform shell bound for the random penalty

The proof adapts the private lemmas in BQTF.Shells to Lemma pf:lem:shell(b).
The bounds on the squared score ratios use the lower endpoint ℓₙ for
all penalties λ ≥ ℓₙ. The threshold and constants are uniform in λ.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

noncomputable section

namespace BQTF.RandLam

private theorem shell_score_decomp (r n J : ℕ) (hr : 1 ≤ r) (hn : r < n)
    (ζ δ : Fin n → ℝ) :
    dot δ ζ = dot δ (PJ r n J ζ) + dot (tScore r n J ζ) (diffOp r n δ) := by
  let u := diffOp r n δ
  have hp := PJ_fixes_poly r n J _ ((diffOp_eq_zero_iff r n hr hn (δ - Smul r n u)).mp
    (by rw [diffOp_sub, diffOp_Smul r n hr hn, sub_self]))
  rw [map_sub] at hp
  have hδ : δ = PJ r n J δ + (Smul r n u - PJ r n J (Smul r n u)) := by
    linear_combination -hp
  calc dot δ ζ
    _ = dot (PJ r n J δ) ζ + dot (Smul r n u - PJ r n J (Smul r n u)) ζ := by
        conv_lhs => rw [hδ]
        simp [dot, add_mul, Finset.sum_add_distrib]
    _ = _ := by
        congr 1
        · exact dot_orthProj _ _ _
        · rw [Smul_eq_sum, map_sum, ← Finset.sum_sub_distrib]
          simp only [u, map_smul, ← smul_sub, dot, tScore, Finset.sum_apply, Finset.sum_mul,
            Pi.smul_apply, smul_eq_mul, mul_assoc]
          rw [Finset.sum_comm]
          exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

private theorem shell_score_bound {k n J : ℕ} {c L fl fu M Vb d a τ lam : ℝ}
    (hn : k + 1 < n) (hJ : 1 ≤ J) (hJm : J ≤ n - (k + 1))
    (hc : 0 < c) (hfl : 0 < fl) (hM : 0 < M) (ha : M ≤ a)
    {y θs : Fin n → ℝ} (hy : y ∈ OmegaZeta (k + 1) n J τ θs) (hTV : TV k n θs ≤ Vb)
    (hJlow : fl ^ 2 / 256 * M * n * epsSq (k + 1) n ≤ J)
    (hJhigh : (J : ℝ) + (k + 1 : ℕ) ≤ fl ^ 2 / 128 * M * n * epsSq (k + 1) n)
    (hlog : Real.log (2 * n) ≤ d * (n * epsSq (k + 1) n)) (hlam_ge : ell c k n ≤ lam) :
    let r := k + 1
    let p := 2 * r - 1
    let K := Cfine r fl / (4 * M ^ p)
    0 ≤ d → (K / c ^ 2 + K * Vb ^ 2) * d ≤ 1 / 8 →
    (∫⁻ θ in Eshell k n L fl fu a θs,
        ENNReal.ofReal (Real.exp (2 * dot (θ - θs) (score τ (y - θs)))) ∂nu r n lam) ≤
      Vr r * ENNReal.ofReal (Real.sqrt (2 * a * n * epsSq r n) ^ r) *
        ENNReal.ofReal (Real.exp (2 * (-(fl / 8 * a * n * epsSq r n) +
          (1 + Cfine r fl / (c ^ 2 * M ^ p)) * n * epsSq r n) +
          fl / 2 * a * n * epsSq r n)) := by
  intro r p K hd hdb
  let x := (n : ℝ) * epsSq r n
  let ζ := score τ (y - θs)
  let t := tScore r n J ζ
  let h := BQTF.hJ (n - r) J
  let C := cF r ^ 2 * (h : ℝ) ^ p
  have hp : p = 2 * k + 1 := by omega
  have hn' : 0 < (n : ℝ) := Nat.cast_pos.mpr (by omega)
  have hx' : 1 ≤ x := by
    dsimp [x]
    rw [Asym.mul_epsSq_eq r n (by omega) (by omega)]
    exact Real.one_le_rpow (by exact_mod_cast (show 1 ≤ n by omega)) (by positivity)
  have hx : 0 < x := zero_lt_one.trans_le hx'
  have hxn : x ^ p * x = n := by
    rw [← pow_succ, show p + 1 = 2 * r by omega]
    exact Asym.mul_epsSq_pow r n (by omega) (by omega)
  have hcF : 0 ≤ cF r := by unfold cF cInf; positivity
  have hK : 0 ≤ K := by unfold K Cfine; positivity
  have hell : 0 < ell c k n := mul_pos hc (Real.rpow_pos_of_pos hn' _)
  have hlam : 0 < lam := hell.trans_le hlam_ge
  have ha0 : 0 < a := hM.trans_le ha
  have hlogs : 0 ≤ Real.log (2 * n) := Real.log_nonneg (by norm_cast; omega)
  have hProj : (h : ℝ) ≤ 2 * n / (fl ^ 2 / 256 * M * x) :=
    (hJ_le r n J hn hJ hJm).2.1.trans (div_le_div_of_nonneg_left (by positivity) (by positivity)
      (by simpa only [x, mul_assoc] using hJlow))
  have hpow : C ≤ K * (n : ℝ) ^ p / x ^ p := by
    refine (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) hProj _)
      (sq_nonneg _)).trans_eq ?_
    dsimp only [K, Cfine]
    rw [show 2 * r - 1 = p from rfl, show 2 * r + 1 = p + 2 by omega]
    simp only [pow_add, div_pow, mul_pow]
    field_simp
    ring
  have hellSq : ell c k n ^ 2 = c ^ 2 * (n : ℝ) ^ p := by
    rw [ell, lamSeq, mul_pow, ← Real.rpow_mul_natCast hn'.le, hp, ← Real.rpow_natCast (n : ℝ)]
    congr 2
    push_cast
    ring
  have hscaled : C / lam ^ 2 ≤ (K / c ^ 2) / x ^ p := by
    refine (div_le_div₀ (by positivity) hpow (pow_pos hell _)
      (pow_le_pow_left₀ hell.le hlam_ge _)).trans_eq ?_
    rw [hellSq]
    field_simp
  let H := cF r * (h : ℝ) ^ ((r : ℝ) - 1 / 2) * Real.sqrt (Real.log (2 * n))
  have hsquare : H ^ 2 = C * Real.log (2 * n) := by
    dsimp only [H, C]
    rw [mul_pow, mul_pow, Real.sq_sqrt hlogs, ← Real.rpow_mul_natCast (by positivity),
      hp, ← Real.rpow_natCast (h : ℝ)]
    congr 3
    dsimp only [r]
    push_cast
    ring
  have ht (j : Fin (n - r)) : (2 * t j / lam) ^ 2 ≤ 1 / 2 := by
    have hlog' : Real.log (2 * n) ≤ d * x ^ p :=
      hlog.trans (mul_le_mul_of_nonneg_left (le_self_pow₀ hx' (by omega)) hd)
    calc (2 * t j / lam) ^ 2
      _ = 4 * ((t j) ^ 2 / lam ^ 2) := by ring
      _ ≤ 4 * (C / lam ^ 2 * Real.log (2 * n)) := by
        rw [← sq_abs (t j), ← mul_div_right_comm, ← hsquare]
        gcongr
        exact hy.2.1 j
      _ ≤ 4 * (K / c ^ 2 / x ^ p * (d * x ^ p)) := by gcongr
      _ = 4 * (K / c ^ 2) * d := by field_simp
      _ ≤ 1 / 2 := by linarith [show 0 ≤ K * Vb ^ 2 * d by positivity]
  have hl2 : 8 * l2sq t / lam ^ 2 ≤ 2 * (Cfine r fl / (c ^ 2 * M ^ p)) * x := by
    calc 8 * l2sq t / lam ^ 2
      _ ≤ 8 * (C / lam ^ 2 * (n : ℝ)) := by
        rw [← mul_div_right_comm, mul_div_assoc]
        gcongr
        exact (hy.2.2.trans_eq (mul_right_comm _ _ _)).trans
          (mul_le_mul_of_nonneg_left (by exact_mod_cast Nat.sub_le _ _) (by positivity))
      _ ≤ 8 * ((K / c ^ 2 / x ^ p) * (n : ℝ)) := by gcongr
      _ = _ := by
        rw [← hxn]
        dsimp [K]
        field_simp
        ring
  have hshift : |dot t (ustar r n θs)| ≤ x := by
    let u := ustar r n θs
    have hdot : (n : ℝ) ^ k * |dot t u| ≤ H * Vb := by
      calc (n : ℝ) ^ k * |dot t u|
        _ ≤ (n : ℝ) ^ k * (H * l1norm u) := by
          gcongr
          refine (Finset.abs_sum_le_sum_abs ..).trans ?_
          simp only [abs_mul, l1norm, Finset.mul_sum]
          exact Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_right (hy.2.1 j) (abs_nonneg _)
        _ ≤ H * Vb := by
          rw [mul_left_comm]
          exact mul_le_mul_of_nonneg_left hTV (by dsimp [H]; positivity)
    refine le_of_mul_le_mul_left ?_ (by positivity : 0 < (n : ℝ) ^ k)
    rw [← sq_le_sq₀ (by positivity) (by positivity)]
    calc ((n : ℝ) ^ k * |dot t u|) ^ 2
      _ ≤ (H * Vb) ^ 2 := by gcongr
      _ = C * Real.log (2 * n) * Vb ^ 2 := by rw [mul_pow, hsquare]
      _ ≤ (K * (n : ℝ) ^ p / x ^ p) * (d * x) * Vb ^ 2 := by gcongr
      _ = ((n : ℝ) ^ k * x) ^ 2 * ((K * Vb ^ 2) * d) := by
        have he : (n : ℝ) ^ p = ((n : ℝ) ^ k) ^ 2 * (x ^ p * x) := by
          rw [hxn, hp, pow_succ, Nat.mul_comm 2 k, pow_mul]
        rw [he]
        field_simp
      _ ≤ ((n : ℝ) ^ k * x) ^ 2 := mul_le_of_le_one_right (sq_nonneg _)
        (by linarith [show 0 ≤ K / c ^ 2 * d by positivity])
  let R := Real.sqrt (2 * a * n * epsSq r n)
  let B := fl / 4 * a * n * epsSq r n + 2 * x
  let H' (u : Fin (n - r) → ℝ) := ENNReal.ofReal (Real.exp (dot (fun j => 2 * t j) u))
  let U := {θ : Fin n → ℝ | l2norm (NT r n (θ - θs)) ≤ R}
  let Y := Eshell k n L fl fu a θs
  have hH' : Measurable H' := by
    dsimp [H', dot]
    fun_prop
  have hproj {θ : Fin n → ℝ} (hθ : θ ∈ Y) :
      dot (θ - θs) (PJ r n J ζ) ≤ fl / 8 * a * n * epsSq r n := by
    refine ((le_abs_self _).trans (abs_dot_le _ _)).trans ?_
    rw [← sq_le_sq₀ (by unfold l2norm; positivity) (by unfold epsSq; positivity)]
    simp only [l2norm, mul_pow, Real.sq_sqrt (l2sq_nonneg _)]
    have hPJ : l2sq (PJ r n J ζ) ≤ fl ^ 2 / 128 * a * n * epsSq r n :=
      hy.1.trans (hJhigh.trans (by unfold epsSq; gcongr))
    exact (mul_le_mul hθ.2.2 hPJ (l2sq_nonneg _) (by unfold epsSq; positivity)).trans_eq (by ring)
  have hU {θ : Fin n → ℝ} (hθ : θ ∈ Y) : θ ∈ U := Real.sqrt_le_sqrt <| by
    rw [← l2sq_Nmul r n hn.le, ← Pproj_eq_Nmul_NT r n hn.le]
    exact (le_add_of_nonneg_right (l2sq_nonneg _)).trans
      ((l2sq_eq_l2sq_Pproj_add_l2sq_Pperp r n _).symm.le.trans hθ.2.2)
  have he {θ : Fin n → ℝ} (hθ : θ ∈ Y) :
      2 * dot (θ - θs) ζ ≤ B + dot (fun j => 2 * t j) (diffOp r n θ) := by
    rw [shell_score_decomp r n J (by omega) hn, diffOp_sub]
    have hdot : 2 * dot t (diffOp r n θ - diffOp r n θs) =
        dot (fun j => 2 * t j) (diffOp r n θ) - 2 * dot t (ustar r n θs) := by
      simp [dot, ustar, mul_sub, Finset.sum_sub_distrib, Finset.mul_sum, mul_assoc]
    have hneg := (neg_le_abs _).trans hshift
    dsimp only [B, t, ζ] at hdot hneg ⊢
    linarith only [hproj hθ, hdot, hneg]
  have hQ : (∫⁻ u, H' u ∂Qlam (n - r) lam) ≤
      ENNReal.ofReal (Real.exp (2 * (Cfine r fl / (c ^ 2 * M ^ p)) * x)) := by
    have hsmall (j : Fin (n - r)) : |2 * t j| < lam := by
      rw [← div_lt_one hlam, ← abs_of_pos hlam, ← abs_div]
      exact abs_lt_of_sq_lt_sq ((ht j).trans_lt (by norm_num)) zero_le_one
    rw [Qlam_lintegral_exp_dot hlam _ hsmall]
    refine (Finset.prod_le_prod fun j _ =>
      ENNReal.ofReal_le_ofReal (q := Real.exp (2 * (2 * t j / lam) ^ 2)) ?_).trans ?_
    · have hv : 0 < 1 - (2 * t j / lam) ^ 2 := by linarith [ht j]
      rw [← Real.exp_log (inv_pos.mpr hv), Real.exp_le_exp]
      refine (Real.log_le_sub_one_of_pos (inv_pos.mpr hv)).trans ?_
      rw [sub_le_iff_le_add, inv_eq_one_div, div_le_iff₀ hv]
      nlinarith [ht j, sq_nonneg (2 * t j / lam)]
    · rw [← ENNReal.ofReal_prod_of_nonneg (fun _ _ => Real.exp_nonneg _), ← Real.exp_sum]
      refine ENNReal.ofReal_le_ofReal (Real.exp_le_exp.mpr (le_trans (le_of_eq ?_) hl2))
      rw [l2sq, Finset.mul_sum, Finset.sum_div]
      exact Finset.sum_congr rfl fun j _ => by ring
  calc
    _ ≤ ∫⁻ θ, ENNReal.ofReal (Real.exp B) * U.indicator (fun θ => H' (diffOp r n θ)) θ
        ∂(nu r n lam) := (setLIntegral_mono' (measurableSet_Eshell ..) fun θ hθ => by
      rw [Set.indicator_of_mem (hU hθ), ← ENNReal.ofReal_mul (Real.exp_nonneg _), ← Real.exp_add]
      exact ENNReal.ofReal_le_ofReal (Real.exp_le_exp.mpr (he hθ))).trans
        (setLIntegral_le_lintegral Y _)
    _ = ENNReal.ofReal (Real.exp B) *
        (Vr r * (ENNReal.ofReal (R ^ r) * ∫⁻ u, H' u ∂(Qlam (n - r) lam))) := by
      rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
        vol_formula r n (by omega) hn lam hlam θs H' hH' _ measurable_const
          (fun _ => Real.sqrt_nonneg _),
        lintegral_const_mul _ hH']
    _ ≤ ENNReal.ofReal (Real.exp B) * (Vr r * (ENNReal.ofReal (R ^ r) *
          ENNReal.ofReal (Real.exp (2 * (Cfine r fl / (c ^ 2 * M ^ p)) * x)))) := by gcongr
    _ = _ := by
      rw [show 2 * (-(fl / 8 * a * n * epsSq r n) +
          (1 + Cfine r fl / (c ^ 2 * M ^ p)) * n * epsSq r n) + fl / 2 * a * n * epsSq r n =
        B + 2 * (Cfine r fl / (c ^ 2 * M ^ p)) * x by dsimp only [B, x]; ring,
        Real.exp_add B, ENNReal.ofReal_mul (Real.exp_nonneg _)]
      dsimp only [R]
      ac_rfl

/-- The shell bound of Lemma pf:lem:shell(b), uniform over λ ≥ ℓₙ. -/
theorem shell_interface : ShellInterface := by
  intro k hk κ L fl fu Vb hκ hL hfl M hM
  let r := k + 1
  let p := 2 * r - 1
  let D := fl ^ 2 / 256 * M
  let K := Cfine r fl / (4 * M ^ p)
  let d := 1 / (8 * (1 + K / κ ^ 2 + K * Vb ^ 2))
  have hD : 0 < D := by positivity
  have hK : 0 ≤ K := by unfold K Cfine cF cInf; positivity
  have hd : 0 < d := by dsimp [d]; positivity
  have hdb : (K / κ ^ 2 + K * Vb ^ 2) * d ≤ 1 / 8 := by
    dsimp [d]
    rw [mul_one_div, div_le_iff₀ (by positivity)]
    linarith
  obtain ⟨N₁, hN₁⟩ := Asym.eventually_mul_epsSq_ge r (by omega) (((r : ℝ) + 1) / D)
  obtain ⟨N₂, hN₂⟩ := Filter.eventually_atTop.mp
    (Asym.epsSq_eventually_le r (by omega) (1 / (2 * D)) (by positivity))
  obtain ⟨N₃, hN₃⟩ := Filter.eventually_atTop.mp
    (Asym.log_twice_eventually_le r (by omega) d hd)
  refine ⟨max (r + 1) (max N₁ (max N₂ N₃)), by omega, fun n hn => ?_⟩
  have hn' : k + 1 < n := by omega
  simp only [max_le_iff] at hn
  obtain ⟨_, hn₁, hn₂, hn₃⟩ := hn
  let x := (n : ℝ) * epsSq r n
  have hr0 : (0 : ℝ) ≤ r := Nat.cast_nonneg r
  have hbig : (r : ℝ) + 1 ≤ D * x := (div_le_iff₀' hD).mp (hN₁ n hn₁).2
  have hf : ⌊2 * D * x⌋₊ ≤ n := Nat.floor_le_of_le <| by
    dsimp [x]
    rw [← mul_assoc]
    exact (mul_le_mul_of_nonneg_left (hN₂ n hn₂) (by positivity)).trans_eq (by field_simp)
  have hfloor : r + 1 ≤ ⌊2 * D * x⌋₊ := Nat.le_floor (by push_cast; linarith)
  have hcap : 2 * D * x = fl ^ 2 / 128 * M * n * epsSq r n := by
    dsimp [D, x]
    ring
  have hJeq : Jshell k n fl M = ⌊2 * D * x⌋₊ - r := by rw [hcap, Jshell]
  have hJ : 1 ≤ Jshell k n fl M := by omega
  have hJm : Jshell k n fl M ≤ n - r := hJeq ▸ Nat.sub_le_sub_right hf _
  have hJlow : fl ^ 2 / 256 * M * n * epsSq r n ≤ Jshell k n fl M := by
    rw [hJeq, Nat.cast_sub (by omega)]
    have := Nat.lt_floor_add_one (2 * D * x)
    dsimp only [D, x] at hbig this ⊢
    linarith
  have hJhigh : (Jshell k n fl M : ℝ) + (r : ℕ) ≤ fl ^ 2 / 128 * M * n * epsSq r n := by
    rw [hJeq, Nat.cast_sub (by omega), sub_add_cancel]
    exact (Nat.floor_le (by linarith)).trans_eq hcap
  refine ⟨hJ, hJm, hJlow, fun a ha τ hτ₀ hτ₁ μ θs hdata lam hlam_ge => ?_⟩
  have ha0 : 0 < a := hM.trans_le ha
  have hlam : 0 < lam :=
    (mul_pos hκ (Real.rpow_pos_of_pos (Nat.cast_pos.mpr (by omega)) _) :
      0 < ell κ k n).trans_le hlam_ge
  let Z := OmegaZeta r n (Jshell k n fl M) τ θs
  let PZ := (Measure.pi μ).restrict Z
  let νE := (nu r n lam).restrict (Eshell k n L fl fu a θs)
  let B := -(fl / 8 * a * n * epsSq r n) + (1 + Cfine r fl / (κ ^ 2 * M ^ p)) * n * epsSq r n
  let E2 := -(fl / 2 * (a * (n : ℝ) * epsSq r n))
  let W := Vr r * ENNReal.ofReal (Real.sqrt (2 * a * n * epsSq r n) ^ r)
  let f (q : (Fin n → ℝ) × (Fin n → ℝ)) :=
    ENNReal.ofReal (Real.exp (dot (q.2 - θs) (score τ (q.1 - θs))))
  let g (q : (Fin n → ℝ) × (Fin n → ℝ)) :=
    ENNReal.ofReal (Real.exp (-∑ i, remK (q.2 i - θs i) (q.1 i - θs i)))
  have hμ (i : Fin n) : IsProbabilityMeasure (μ i) := hdata.prob i
  have : IsProbabilityMeasure (laplace lam) := laplace_probability hlam
  have : SFinite (nu r n lam) := by unfold nu Qlam; infer_instance
  have hZ : MeasurableSet Z := measurableSet_OmegaZeta ..
  have hf_m : Measurable f :=
    (Real.measurable_exp.comp ((continuous_dot n).measurable.comp
      ((measurable_snd.sub_const _).prodMk ((measurable_score_sub τ θs).comp
        measurable_fst)))).ennreal_ofReal
  have hg_m : Measurable g := by
    apply (Real.measurable_exp.comp _).ennreal_ofReal
    refine Measurable.neg (Finset.measurable_sum _ fun i _ => ?_)
    have hi : Measurable (fun v : Fin n → ℝ => v i - θs i) := (measurable_pi_apply i).sub_const _
    exact (measurable_remK_pair τ).comp ((hi.comp measurable_snd).prodMk (hi.comp measurable_fst))
  have hfg (q : (Fin n → ℝ) × (Fin n → ℝ)) :
      f q * g q = ENNReal.ofReal (Real.exp (-lossHat τ (q.1 - θs) (q.2 - θs))) := by
    dsimp [f, g]
    rw [← ENNReal.ofReal_mul (Real.exp_nonneg _), ← Real.exp_add]
    congr 2
    unfold lossHat dot score
    change _ = -(∑ i, BQTF.ell τ (q.2 i - θs i) (q.1 i - θs i))
    simp_rw [(knight τ _ _).1, Finset.sum_add_distrib, neg_mul, Finset.sum_neg_distrib]
    simp [scoreZ, add_comm]
  have hsq (s : ℝ) :
      ENNReal.ofReal (Real.exp s) ^ (2 : ℝ) = ENNReal.ofReal (Real.exp (2 * s)) := by
    rw [ENNReal.rpow_two, ← ENNReal.ofReal_pow (Real.exp_nonneg _), ← Real.exp_nat_mul,
      Nat.cast_ofNat]
  have hfirst : (∫⁻ q, f q ^ (2 : ℝ) ∂PZ.prod νE) ≤
      W * ENNReal.ofReal (Real.exp (2 * B + fl / 2 * a * n * epsSq r n)) := by
    rw [lintegral_prod _ (hf_m.pow_const _).aemeasurable]
    simp only [f, hsq]
    refine (setLIntegral_mono' hZ fun y hy => shell_score_bound hn' hJ hJm hκ hfl hM ha hy
      hdata.signal hJlow hJhigh (hN₃ n hn₃) hlam_ge hd.le hdb).trans ?_
    rw [lintegral_const, Measure.restrict_apply_univ]
    simpa only [mul_one] using mul_le_mul_right (prob_le_one (μ := Measure.pi μ) (s := Z)) _
  have hsecond : (∫⁻ q, g q ^ (2 : ℝ) ∂PZ.prod νE) ≤ W * ENNReal.ofReal (Real.exp E2) := by
    rw [lintegral_prod_symm _ (hg_m.pow_const _).aemeasurable]
    simp only [g, hsq, mul_neg, ← neg_mul]
    refine (setLIntegral_mono' (g := fun _ => ENNReal.ofReal (Real.exp E2))
      (measurableSet_Eshell ..) fun θ hθ => (setLIntegral_le_lintegral Z _).trans
        ((lintegral_exp_remK_le hdata ⟨hτ₀, hτ₁⟩ hL hfl
            fun i => (hθ.1 i).trans (min_le_right _ _)).trans
          (ENNReal.ofReal_le_ofReal (Real.exp_le_exp.mpr
            (neg_le_neg (mul_le_mul_of_nonneg_left hθ.2.1.le (by positivity))))))).trans ?_
    rw [lintegral_const, Measure.restrict_apply_univ, mul_comm]
    exact mul_le_mul_left ((measure_mono fun _ hθ => Real.sqrt_le_sqrt hθ.2.2).trans
      (nu_ball_le r n (by omega) hn' lam hlam θs _ (Real.sqrt_nonneg _))) _
  calc
    _ = ∫⁻ q, f q * g q ∂PZ.prod νE := by
      have hfgm : Measurable (fun q => f q * g q) := hf_m.mul hg_m
      rw [lintegral_indicator hZ, lintegral_prod _ hfgm.aemeasurable]
      simp_rw [hfg]
      rfl
    _ ≤ (∫⁻ q, f q ^ (2 : ℝ) ∂PZ.prod νE) ^ (1 / 2 : ℝ) *
        (∫⁻ q, g q ^ (2 : ℝ) ∂PZ.prod νE) ^ (1 / 2 : ℝ) := by
      simpa only [Pi.mul_apply, one_div] using ENNReal.lintegral_mul_le_Lp_mul_Lq (PZ.prod νE)
        Real.HolderConjugate.two_two hf_m.aemeasurable hg_m.aemeasurable
    _ ≤ (W * ENNReal.ofReal (Real.exp (2 * B + fl / 2 * a * n * epsSq r n))) ^ (1 / 2 : ℝ) *
        (W * ENNReal.ofReal (Real.exp E2)) ^ (1 / 2 : ℝ) := by gcongr
    _ = _ := by
      rw [← ENNReal.mul_rpow_of_nonneg _ _ (by norm_num : (0 : ℝ) ≤ 1 / 2), mul_mul_mul_comm,
        ← ENNReal.ofReal_mul (Real.exp_nonneg _), ← Real.exp_add,
        show 2 * B + fl / 2 * a * n * epsSq r n + E2 = 2 * B by dsimp [E2]; ring,
        ← hsq, ← sq, ← ENNReal.rpow_two,
        ← ENNReal.mul_rpow_of_nonneg _ _ (by norm_num : (0 : ℝ) ≤ 2),
        one_div, ENNReal.rpow_rpow_inv (by norm_num : (2 : ℝ) ≠ 0)]
      dsimp only [W]
      rw [Real.rpow_div_two_eq_sqrt _ (by unfold epsSq; positivity), ← Nat.cast_succ,
        Real.rpow_natCast]

end BQTF.RandLam
