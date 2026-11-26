# Sol-P2 · J7 progress

## Proof plan

- Prove monotonicity of `MainConclusion` under increasing the loss threshold. Reuse the public posterior and far-set measurability results where available.
- At general scales handle the empty grid by the empty far event. For a nonempty grid with a nonpositive upper density bound, choose positive witnesses and derive a contradiction from `DataHyp` at one level.
- In the positive branch choose levelwise constants from `main_theorem_scale` and thresholds from `supNorm_concentration_scale` with its common interpolation constant. Take the maximum loss threshold and the common sample threshold, including the bound from `eventually_levels`.
- Apply `joint_assembly` using the levelwise good events and the sum of their probability constants. Specialize to unit scales to obtain `joint_theorem`.
- Build and audit axioms on the branch based at `cd697ad`.
