# W21 T1 · solC

The four Lean sources in `~/lean-build/w21/T1/solC/lean` are 88 code lines and 3,517 code characters shorter. All assumptions, declaration statements and mathematical proof steps were preserved, including the export `lintegral_mixWeight_pos`.

| File | Raw lines | Code lines | Code characters | `lake env lean` wall time (s) |
|---|---:|---:|---:|---:|
| `Basic.lean` | 202 → 170 | 161 → 129 | 6670 → 4964 | 627.8 → 110.2 |
| `Mixture.lean` | 328 → 297 | 269 → 238 | 11234 → 9931 | 101.0 → 138.4 |
| `Reduction.lean` | 254 → 233 | 205 → 184 | 7230 → 6762 | 132.7 → 139.3 |
| `NonVacuity.lean` | 82 → 78 | 62 → 58 | 2297 → 2257 | 121.8 → 72.3 |
| **Total** | **866 → 778** | **697 → 609** | **27,431 → 23,914** | |

Counts are from `leancount.py`. Basic's first baseline ran amid several concurrent Lean checks on the shared PC. I grouped candidate edits by file because import times were longer than the worker brief estimated. Mixture's adjacent unprofiled rerun took 112.9 s original and 151.7 s edited. A reversed-order profiled run took 241.1 s original and 272.9 s edited. Lean reported 155 s → 132 s spent importing and 5.97 s → 6.74 s in elaboration. The profiled elaboration increase was 0.77 s (13%), so I kept the shorter Mixture proof.

## Changes

- **Basic.** Reused `checkLoss_eq_max` and `fun_prop` in the three measurability arguments. In `Nmass_eq_randWeight`, used subtraction cancellation and a shorter algebraic rewrite for the same factorization. In `measurable_Nmass_pair`, simplified both indicator branches and composed the same measurable integrals directly.
- **Mixture.** Used `map_sub` for `NT_sub` and shortened the coordinate, measurability and uniform-bound calculations. The ENNReal calculation still pulls the constant through the integral, cancels the Jacobian and applies the bound. Compressed the almost-everywhere positivity steps and reused the positivity and finiteness from `posterior_proper` in `mixture_interface`.
- **Reduction.** Used Mathlib's measurable scaling equivalence and positive-multiplication interval preimages. Combined the prior-condition rewrites and the inverse-scaling simplification in `rand_main_of_unit`.
- **NonVacuity.** Shortened the dirac window-membership argument and used `Exists.imp` for the Gamma example's threshold.

## Attempts that needed revision

- In Mixture, `linarith` needed `neg_div`. Rewriting the integral required first cancelling the Jacobian and then applying `lintegral_const_mul` as a term. The box-volume rewrite had to precede `simp`.
- In Reduction, removing the pointwise `change` left beta-redexes that blocked the posterior rewrite. Kept that step.
- In NonVacuity, the interval membership pair needed an expected type before the dirac rewrite.

## Cross-file ideas

- Share one measurable-far-set helper across the random-penalty main proofs and the fixed-penalty counterparts. `rl_measurableSet_farSet` duplicates the private versions in `RandLam/Main.lean`, `RandLamJoint/Main.lean` and the fixed-penalty development.
- The check-loss and posterior scaling helpers have private fixed-penalty counterparts, as does the bound for `lossΔ` under scalar multiplication.
- In Appendix A.5, the positivity and finiteness of the denominator follow in one step from the cited uniform bound and the probability law on positive penalties. The cautionary example after the mixture formula could be condensed while retaining that argument.

## Verification

The tail of `lake build BQTF.RandLam.Final` was

```text
✔ [8988/8989] Built BQTF.RandLam.Reduction (59s)
✔ [8989/8989] Built BQTF.RandLam.Final (60s)
Build completed successfully (8989 jobs).
```

The build of NonVacuity, Mixture, Denominator and Localization also passed. Both builds replayed existing unused-variable warnings from dependencies. The added-line grep found no `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by` or `set_option`.

### Direct Theorem 2 imports

Each file passed `lake env lean` after rebuilding the required RandLam modules.

- `BQTF/RandLamJoint/Constraint.lean` exited 0 in 118.6 s.
- `BQTF/RandLamJoint/NonVacuity.lean` exited 0 in 89.3 s.
- `BQTF/RandLamJoint/Posterior.lean` exited 0 in 107.9 s.
- `BQTF/RandLamJoint/Product.lean` exited 0 in 129.2 s.
- `BQTF/RandLamJoint/SupNorm.lean` exited 0 in 118.9 s.
- `BQTF/RandLamJoint/SupNormScale.lean` exited 0 in 106.5 s.

