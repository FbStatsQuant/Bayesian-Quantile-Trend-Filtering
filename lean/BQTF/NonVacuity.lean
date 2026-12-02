import BQTF.Spec
import BQTF.Coord
import BQTF.Main
import BQTF.Joint.Main

/-!
# Non-vacuity of the hypotheses

The hypotheses of the four main statements are not contradictory. This file exhibits laws and
targets that satisfy them for every `n`, and applies `main_theorem` and `joint_theorem` to them.

**The example.** Every `y_i` is uniform on `[0, 1]` (`unif01`). At a level `τ ∈ (0, 1)` the
`τ`-quantile of every `y_i` is `τ` itself, so the target is the constant trend `θ*_i = τ`, whose
total variation is `0` at every order. The distribution function is `F(t) = t` on `[0, 1]`, so
Assumptions A and B hold with `f̲ = f̄ = 1` for every `L ≤ min(τ, 1 − τ)`.

* `dataHyp_unif`: `DataHyp k n τ unif01 τ L 1 1 0` for every `k`, `n`, `τ ∈ (0,1)` and
  `0 ≤ L ≤ min(τ, 1 − τ)`.
* `main_hyps_satisfiable`: the hypotheses of `MainStatement` (and of `MainStatementScale`, which
  has the same `DataHyp`) at `k = 1`, `τ = 1/2`, `L = 1/4`, `f̲ = f̄ = 1`, `V̄ = 0`, every `n`.
* `levelGrid_tauGrid`, `joint_hyps_satisfiable`: the hypotheses of `JointStatement` (and of
  `JointStatementScale`) at `J = 2`, `τ = (1/4, 3/4)`, `gmin = 1/2`, with the same constants.
* `main_theorem_uniform`, `joint_theorem_uniform`: the two theorems applied to the example.

Nothing here is used by the proofs of the main theorems; the file is a check on the statements.
-/

open MeasureTheory Set

noncomputable section

namespace BQTF
namespace NonVacuity

/-- The uniform law on `[0, 1]`. -/
def unif01 : Measure ℝ := volume.restrict (Icc (0 : ℝ) 1)

instance : IsProbabilityMeasure unif01 :=
  ⟨by simp [unif01, Real.volume_Icc]⟩

/-- On `[0, 1]` the distribution function of `unif01` is the identity. -/
theorem distFn_unif01 {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1) : distFn unif01 t = t := by
  have hset : Iic t ∩ Icc (0 : ℝ) 1 = Icc 0 t := by
    ext x
    simp only [mem_inter_iff, mem_Iic, mem_Icc]
    constructor
    · rintro ⟨hx, h0x, -⟩
      exact ⟨h0x, hx⟩
    · rintro ⟨h0x, hx⟩
      exact ⟨hx, h0x, hx.trans h1⟩
  simp [distFn, unif01, Measure.restrict_apply measurableSet_Iic, hset, Real.volume_Icc, h0]

/-- On `[0, 1]`, `unif01 (−∞, q) = q`: the law has no atoms. -/
theorem unif01_Iio {q : ℝ} (h0 : 0 ≤ q) (h1 : q ≤ 1) : (unif01 (Iio q)).toReal = q := by
  have hset : Iio q ∩ Icc (0 : ℝ) 1 = Ico 0 q := by
    ext x
    simp only [mem_inter_iff, mem_Iio, mem_Ico, mem_Icc]
    constructor
    · rintro ⟨hx, h0x, -⟩
      exact ⟨h0x, hx⟩
    · rintro ⟨h0x, hx⟩
      exact ⟨hx, h0x, hx.le.trans h1⟩
  simp [unif01, Measure.restrict_apply measurableSet_Iio, hset, Real.volume_Ico, h0]

/-- A constant trend has zero differences of every order `r ≥ 1`. -/
theorem diffOp_const (r n : ℕ) (hr : 1 ≤ r) (a : ℝ) : diffOp r n (fun _ => a) = 0 := by
  by_cases hn : r < n
  · rw [diffOp_eq_zero_iff r n hr hn]
    have hmem : (fun i : Fin n => (i : ℝ) ^ ((⟨0, hr⟩ : Fin r) : ℕ)) ∈ polySpace r n :=
      Submodule.subset_span ⟨⟨0, hr⟩, rfl⟩
    have hconst : (fun _ : Fin n => a) =
        a • (fun i : Fin n => (i : ℝ) ^ ((⟨0, hr⟩ : Fin r) : ℕ)) := by
      funext i
      simp
    rw [hconst]
    exact Submodule.smul_mem _ a hmem
  · funext i
    exfalso
    have := i.isLt
    omega

/-- A constant trend has total variation `0`. -/
theorem TV_const (k n : ℕ) (a : ℝ) : TV k n (fun _ => a) = 0 := by
  simp [TV, l1norm, diffOp_const (k + 1) n (by omega) a]

/-- The uniform example satisfies every data hypothesis at level `τ`, with target `θ* ≡ τ`,
`f̲ = f̄ = 1`, `V̄ = 0` and any `0 ≤ L ≤ min(τ, 1 − τ)`. -/
theorem dataHyp_unif (k n : ℕ) {τ L : ℝ} (hτ0 : 0 < τ) (hτ1 : τ < 1) (hLτ : L ≤ τ)
    (hL1 : L ≤ 1 - τ) :
    DataHyp k n τ (fun _ => unif01) (fun _ => τ) L 1 1 0 where
  prob := fun _ => inferInstance
  quantile := fun _ => ⟨(unif01_Iio hτ0.le hτ1.le).le, (distFn_unif01 hτ0.le hτ1.le).ge⟩
  assA := by
    intro i t ht
    obtain ⟨h1, h2⟩ := abs_le.mp ht
    dsimp only
    rw [distFn_unif01 (by linarith) (by linarith), distFn_unif01 hτ0.le hτ1.le]
    simp
  assB := by
    intro i t ht
    obtain ⟨h1, h2⟩ := abs_le.mp ht
    dsimp only
    rw [distFn_unif01 (by linarith) (by linarith), distFn_unif01 hτ0.le hτ1.le]
    simp
  signal := (TV_const k n τ).le

/-! ## Theorem 1 -/

/-- The hypotheses of `MainStatement` and `MainStatementScale` hold for every `n`, at `k = 1`,
`τ = 1/2`, `L = 1/4`, `f̲ = f̄ = 1`, `V̄ = 0`. -/
theorem main_hyps_satisfiable (n : ℕ) :
    DataHyp 1 n (1 / 2) (fun _ => unif01) (fun _ => 1 / 2) (1 / 4) 1 1 0 :=
  dataHyp_unif 1 n (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- `main_theorem` applied to the uniform example, with `c = 1`. -/
theorem main_theorem_uniform :
    ∃ (M C : ℝ) (n₀ : ℕ), 0 < M ∧ 0 < C ∧ ∀ n, n₀ ≤ n →
      MainConclusion 1 n (1 / 2) 1 (lamSeq 1 1 n) (fun _ => unif01) (fun _ => 1 / 2) M C := by
  obtain ⟨M, C, n₀, hM, hC, h⟩ :=
    main_theorem 1 le_rfl 1 (1 / 4) 1 1 0 one_pos (by norm_num) one_pos
  exact ⟨M, C, n₀, hM, hC, fun n hn =>
    h n hn (1 / 2) (by norm_num) (by norm_num) _ _ (main_hyps_satisfiable n)⟩

/-! ## Theorem 2 -/

/-- The level grid `τ = (1/4, 3/4)`. -/
def tauGrid : Fin 2 → ℝ := ![1 / 4, 3 / 4]

/-- `τ = (1/4, 3/4)` is a level grid with spacing lower bound `gmin = 1/2`. -/
theorem levelGrid_tauGrid : LevelGrid 2 tauGrid (1 / 2) where
  mem := by
    intro j
    fin_cases j <;> norm_num [tauGrid]
  strictMono := by
    intro a b hab
    fin_cases a <;> fin_cases b <;> simp_all [tauGrid]
    norm_num
  spacing := by
    intro j h
    obtain rfl : j = 0 := by omega
    norm_num [tauGrid]

/-- The hypotheses of `JointStatement` and `JointStatementScale` hold at every level of
`tauGrid`, for every `k` and `n`, with targets `θ*_j ≡ τ_j`, `L = 1/4`, `f̲ = f̄ = 1`, `V̄ = 0`. -/
theorem joint_hyps_satisfiable (k n : ℕ) (j : Fin 2) :
    DataHyp k n (tauGrid j) (fun _ => unif01) (fun _ => tauGrid j) (1 / 4) 1 1 0 := by
  fin_cases j <;>
    exact dataHyp_unif k n (by norm_num [tauGrid]) (by norm_num [tauGrid])
      (by norm_num [tauGrid]) (by norm_num [tauGrid])

/-- `joint_theorem` applied to the uniform example, with `k = 1` and `c = (1, 1)`. -/
theorem joint_theorem_uniform :
    ∃ (M C : ℝ) (n₀ : ℕ), 0 < M ∧ 0 < C ∧ 0 < n₀ ∧ ∀ n, n₀ ≤ n →
      JointConclusion 1 n tauGrid (fun _ => 1) (fun _ => lamSeq 1 1 n) (fun _ => unif01)
        (fun j _ => tauGrid j) M C := by
  obtain ⟨M, C, n₀, hM, hC, hn₀, h⟩ :=
    joint_theorem 1 le_rfl 2 (fun _ => 1) (fun _ => one_pos) (1 / 4) 1 1 0 (by norm_num)
      one_pos (1 / 2) (by norm_num)
  exact ⟨M, C, n₀, hM, hC, hn₀, fun n hn =>
    h n hn tauGrid levelGrid_tauGrid _ _ (fun j => joint_hyps_satisfiable 1 n j)⟩

end NonVacuity
end BQTF
