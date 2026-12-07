import BQTF
open BQTF

/-! Each main result has exactly its `Spec.lean` type and depends only on the standard axioms
(`propext`, `Classical.choice`, `Quot.sound`). Run with `lake env lean AxiomCheck.lean`. -/

/-! Fixed penalty, single level (`BQTF/Spec.lean`, `MainStatement`; the earlier paper's `thm:main`):
posterior contraction at the unit scale, and at a general scale σ₀. -/

example : MainStatement := main_theorem
example : MainStatementScale := main_theorem_scale

#print axioms main_theorem
#print axioms main_theorem_scale

/-! Fixed penalties, joint levels (`BQTF/Spec.lean`, `JointStatement`; the earlier paper's `thm:joint`):
joint contraction of the non-crossing posterior over a quantile grid. -/

example : JointStatement := joint_theorem
example : JointStatementScale := joint_theorem_scale

#print axioms joint_theorem
#print axioms joint_theorem_scale

/-! Non-vacuity (`BQTF/NonVacuity.lean`): the hypotheses of both theorems hold for uniform data
with a constant trend, and the two theorems apply to that example. -/

#print axioms NonVacuity.main_theorem_uniform
#print axioms NonVacuity.joint_theorem_uniform

/-! Theorem 1 with a random penalty (`BQTF/RandLam/Spec.lean`; the paper's current `thm:contraction`,
with (Λ0), (Λ1) and the support condition), the posterior identity and propriety, the truncated
Gamma prior (Proposition `pf:prop:exprior`), and Theorem 1 for that prior. -/

example : RandLam.RandMainStatement := RandLam.rand_main_theorem
example : RandLam.RandMainGammaStatement := RandLam.rand_main_gamma_theorem
example : RandLam.TruncGammaStatement := RandLam.trunc_gamma
example : RandLam.PosteriorFormStatement := RandLam.posterior_form
example : RandLam.PosteriorProperStatement := RandLam.posterior_proper

#print axioms RandLam.rand_main_theorem
#print axioms RandLam.rand_main_gamma_theorem
#print axioms RandLam.trunc_gamma
#print axioms RandLam.posterior_form
#print axioms RandLam.posterior_proper
#print axioms RandLam.dirac_uniform_hyps
#print axioms RandLam.gamma_uniform_hyps

/-! Theorem 2 with random penalties (`BQTF/RandLamJoint/Spec.lean`; the paper's current
`thm:joint`: the non-crossing joint posterior with independent penalties, each with the prior of
Theorem 1, at fixed scales σ_{0j}), with the joint-posterior identity and propriety. -/

example : RandLamJoint.RandJointStatement := RandLamJoint.rand_joint_theorem
example : RandLamJoint.JointPosteriorFormStatement := RandLamJoint.joint_posterior_form
example : RandLamJoint.JointPosteriorProperStatement := RandLamJoint.joint_posterior_proper

#print axioms RandLamJoint.rand_joint_theorem
#print axioms RandLamJoint.joint_posterior_form
#print axioms RandLamJoint.joint_posterior_proper
#print axioms RandLamJoint.rand_joint_theorem_uniform
