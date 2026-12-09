import BQTF.RandLamJoint.Main
import BQTF.RandLamJoint.NonVacuity

/-! Theorem 2 with independent random penalties, non-vacuity and full module reachability. -/

namespace BQTF.RandLamJoint

open MeasureTheory NonVacuity

/-- Theorem 2 for uniform data at levels `1/4` and `3/4` with a point-mass penalty prior. -/
theorem rand_joint_theorem_uniform :
    ∃ (M C : ℝ) (n₀ : ℕ), 0 < M ∧ 0 < C ∧ ∀ n, n₀ ≤ n →
      RandJointConclusion 1 n tauGrid (fun _ => 1) (Measure.dirac (RandLam.ell 1 1 n))
        (fun _ => unif01) (fun j _ => tauGrid j) M C :=
  rand_joint_uniform_of rand_joint_theorem

end BQTF.RandLamJoint
