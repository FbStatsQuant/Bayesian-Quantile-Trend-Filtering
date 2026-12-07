# Sol-2 progress

## 2026-12-07

- Proved `joint_posterior_form`. Finite-product Tonelli factors the penalty integral, and Tonelli exchanges the trend and penalty integrals.
- Proved `joint_posterior_proper` for all `J`. The ordered box has unit volume, the mixed density is positive, and the single-level normalizers bound the joint normalizer.
- Checked `Posterior.lean` in the Sol-2 build folder. Both theorems report `[propext, Classical.choice, Quot.sound]`.
- Proved `dirac_uniform_joint_hyps` using the point-mass penalty prior and the two-level uniform-data example, with levels `1/4` and `3/4`.
- Proved `rand_joint_uniform_of`, applying `RandJointStatement` as a hypothesis at order one and unit scales.
- Checked `NonVacuity.lean` in the Sol-2 build folder. Both theorems report `[propext, Classical.choice, Quot.sound]`.
- Assembled `sup_norm_interface` and `rand_joint_theorem` in `Final.lean` and applied the theorem to the two-level example in `rand_joint_theorem_uniform`.
- Checked `Final.lean` with `lake env lean` in the Sol-2 build folder. All three theorems report `[propext, Classical.choice, Quot.sound]`.
