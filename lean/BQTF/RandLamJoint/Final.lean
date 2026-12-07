import BQTF.RandLamJoint.Constraint
import BQTF.RandLamJoint.Main
import BQTF.RandLamJoint.NonVacuity
import BQTF.RandLamJoint.Product
import BQTF.RandLamJoint.SupNorm
import BQTF.RandLamJoint.SupNormScale

/-! Theorem 2 with independent random penalties, assembled from the proved interfaces. -/

open MeasureTheory

namespace BQTF.RandLamJoint

open BQTF.NonVacuity (tauGrid unif01)

/-- Supremum-norm concentration at every fixed positive scale. -/
theorem sup_norm_interface : SupNormInterface :=
  sup_norm_of_unit sup_norm_unit_interface

/-- **Theorem 2** (`thm:joint`), joint posterior contraction with independent random penalties. -/
theorem rand_joint_theorem : RandJointStatement :=
  rand_joint_of_interfaces product_interface sup_norm_interface constraint_interface

/-- Theorem 2 for uniform data at levels `1/4` and `3/4` with a point-mass penalty prior. -/
theorem rand_joint_theorem_uniform :
    ∃ (M C : ℝ) (n₀ : ℕ), 0 < M ∧ 0 < C ∧ ∀ n, n₀ ≤ n →
      RandJointConclusion 1 n tauGrid (fun _ => 1) (Measure.dirac (BQTF.RandLam.ell 1 1 n))
        (fun _ => unif01) (fun j _ => tauGrid j) M C :=
  rand_joint_uniform_of rand_joint_theorem

end BQTF.RandLamJoint
