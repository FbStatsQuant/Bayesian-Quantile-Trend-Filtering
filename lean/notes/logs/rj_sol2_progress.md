# Sol-2 progress

## 2026-12-07

- Proved `joint_posterior_form`. Finite-product Tonelli factors the penalty integral, and Tonelli exchanges the trend and penalty integrals.
- Proved `joint_posterior_proper` for all `J`. The ordered box has unit volume, the mixed density is positive, and the single-level normalizers bound the joint normalizer.
- Checked `Posterior.lean` in the Sol-2 build folder. Both theorems report `[propext, Classical.choice, Quot.sound]`.
- Non-vacuity proofs are drafted and are being checked. `Final.lean` awaits LD's instruction.
