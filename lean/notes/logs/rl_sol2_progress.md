# Sol-2 progress

## 2026-12-06

- Proved `trunc_gamma` by integrating a lower bound on the Gamma density over the penalty window. The calculation gives the paper's stated `gammaWindowConst`. The window bound also gives positive mass for the conditioning event. The eventual comparison with the exponential gives the prior window condition with `B₁ = 1`.
- Proved `rand_main_gamma_of`, preserving the quantifier order for the contraction constants and the threshold.
- Checked `GammaPrior.lean` in the Sol-2 build folder. Both declarations report `[propext, Classical.choice, Quot.sound]` in `#print axioms`.
- Checked `NonVacuity.lean` in the Sol-2 build folder. `priorConditions_dirac`, `dirac_uniform_hyps`, and `gamma_uniform_hyps` each report `[propext, Classical.choice, Quot.sound]` in `#print axioms`.
- Both uniform-data applications compile with `RandMainStatement` as a hypothesis. All Sol-2 targets are complete.
