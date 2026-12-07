import BQTF.RandLam.NonVacuity
import BQTF.RandLamJoint.Spec

/-! The joint theorem's hypotheses hold for uniform data and a point-mass penalty prior. -/

open MeasureTheory

noncomputable section

namespace BQTF.RandLamJoint

open BQTF.NonVacuity (tauGrid levelGrid_tauGrid unif01 joint_hyps_satisfiable)
open BQTF.RandLam (PriorConditions priorConditions_dirac)

/-- The point-mass prior, two-level grid, and uniform-data hypotheses hold simultaneously.
The levels are `1/4` and `3/4`, with spacing `1/2` and targets equal to the levels. -/
theorem dirac_uniform_joint_hyps (k n₁ : ℕ) {κ κ' B₁ : ℝ}
    (hκ : 0 < κ) (hκ' : κ ≤ κ') (hB₁ : 0 ≤ B₁) :
    PriorConditions k (fun n => Measure.dirac (BQTF.RandLam.ell κ k n)) κ κ' B₁ n₁ ∧
      LevelGrid 2 tauGrid (1 / 2) ∧
      ∀ (n : ℕ) (j : Fin 2),
        DataHyp k n (tauGrid j) (fun _ => unif01) (fun _ => tauGrid j) (1 / 4) 1 1 0 :=
  ⟨priorConditions_dirac k n₁ hκ hκ' hB₁, levelGrid_tauGrid, joint_hyps_satisfiable k⟩

/-- The joint contraction conclusion for the two-level example at order one and unit scales. -/
theorem rand_joint_uniform_of (hjoint : RandJointStatement) :
    ∃ (M C : ℝ) (n₀ : ℕ), 0 < M ∧ 0 < C ∧ ∀ n, n₀ ≤ n →
      RandJointConclusion 1 n tauGrid (fun _ => 1) (Measure.dirac (BQTF.RandLam.ell 1 1 n))
        (fun _ => unif01) (fun j _ => tauGrid j) M C := by
  obtain ⟨hprior, hgrid, hdata⟩ :=
    dirac_uniform_joint_hyps 1 0 (κ := 1) (κ' := 1) (B₁ := 0) one_pos le_rfl le_rfl
  obtain ⟨M, C, hM, hC, hthreshold⟩ :=
    hjoint 1 le_rfl 2 le_rfl (fun _ => 1) (fun _ => one_pos)
      1 1 0 (1 / 4) 1 1 0 one_pos le_rfl le_rfl (by norm_num) one_pos
  obtain ⟨n₀, h⟩ := hthreshold (1 / 2) (by norm_num) 0
  exact ⟨M, C, n₀, hM, hC, fun n hn => h _ hprior n hn tauGrid hgrid _ _ (hdata n)⟩

end BQTF.RandLamJoint
