import BQTF.RandLamJoint.Spec

/-!
# Joint levels, random penalties: shared definitions for the proof of Theorem 2

Definitions used by more than one module of the proof of Theorem 2. They are internal to the proof
and are not paper statements; the paper statements are in `Spec.lean`.

| Result                                        | Proved in                      | Paper (Appendix A.12)          |
|-----------------------------------------------|--------------------------------|--------------------------------|
| `joint_posterior_form`, `joint_posterior_proper` (Spec) | `RandLamJoint/Posterior.lean` | eq. `pf:eq:tonelli`, Prop. `proper`(a) |
| `measurable_randJointPosterior`, `randJointPosterior_eq_cond` | `RandLamJoint/Product.lean` | Lemma `tp`, Prop. `proper`(b) |
| `sup_norm`                                    | `RandLamJoint/SupNorm.lean`    | Lemma `sup`, eq. `pf:eq:sup-l` |
| `prodPosterior_eval_le`                       | `RandLamJoint/Constraint.lean` | Lemma `cond` (marginal bound)  |
| `rand_joint_theorem : RandJointStatement` (Spec) | `RandLamJoint/Main.lean`    | Lemma `gap`, eq. `pf:eq:Cc`, proof of Theorem 2 |

The fixed-penalty analogues are in `BQTF/Joint/` (`Product`, `Conditioning`, `Gap`, `SupNorm`,
`SupNormScale`, `Transfer`, `Main`).
-/

noncomputable section

namespace BQTF.RandLamJoint

open MeasureTheory RandLam

/-- The product `Π^⊗(· ∣ y) = Π_1(· ∣ y) ⊗ ⋯ ⊗ Π_J(· ∣ y)` of the single-level random-penalty
posteriors (Appendix A.1, "Several quantile levels"). -/
def prodPosterior {J : ℕ} (τ σ : Fin J → ℝ) (G : Measure ℝ) (k n : ℕ) (y : Fin n → ℝ) :
    Measure (Fin J → Fin n → ℝ) :=
  Measure.pi fun j => randPosterior (τ j) (σ j) G k n y

/-- The event `{θ : ‖θ − θ*‖_∞ > s}`. -/
def supFarSet {n : ℕ} (θs : Fin n → ℝ) (s : ℝ) : Set (Fin n → ℝ) := {θ | ∃ i, s < |θ i - θs i|}

end BQTF.RandLamJoint
