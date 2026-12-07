# Sol-1 progress

## 2026-12-07

- Proved `BQTF.RandLamJoint.constraint_interface : ConstraintInterface`.
- Reused the fixed-penalty `mem_orderSet_of_near` proof, which applies `level_gap` to the true curves. Applied the finite union bound to the levelwise tail events and used the product evaluation marginals, with factor probabilities from `BQTF.RandLam.posterior_proper`.
- Checked `Constraint.lean` in the Sol-1 build folder with `lake env lean BQTF/RandLamJoint/Constraint.lean`. The check completed without errors or warnings.
- Axiom audit output:

  ```text
  'BQTF.RandLamJoint.constraint_interface' depends on axioms: [propext, Classical.choice, Quot.sound]
  ```

- No open proof obligations.
