# W21 T1 round two · solD

The Lean changes are in `~/lean-build/w21\T1\r2den\lean`. **Same assumptions, same proof.** Both public declarations match the round-one source exactly.

| File | Code lines | Code characters | `lake env lean` wall time |
|---|---:|---:|---:|
| `Denominator.lean` | 333 → 325 | 13,781 → 13,262 | 186.93 s → 154.91 s |
| `PriorWindow.lean` | 105 → 102 | 3,684 → 3,558 | 147.47 s → 163.96 s |
| Total | **438 → 427** | **17,465 → 16,820** | |

Counts are from `leancount.py`, with round one as the baseline.

## Changes

- `rl_evidence_set_data` returns the evidence set to its caller and uses `Real.sqrt_le_iff` for the same squared-radius bound.
- `rl_evidence_average_bounds` shares the coordinate-square bound, loss domination, and projected `MemLp` fact across the integrability and moment arguments.
- `rl_jensen` reuses the almost-everywhere radius bound already derived for the moment argument.
- `denominator_interface` shortens the restricted-integral comparison and the normalization.
- `prior_mass_window` shares the sample-size power and budget bound across the small-ball and shift calculations.

## Attempts and cross-file notes

- `field_simp` alone left `q / q = 1`, so the accepted proof supplies the nonzero fact explicitly. `simp only` left the definitional equality for the prior budget. The proof retains the closing `rw`.
- `l2sq_nonneg` was unavailable through `PriorWindow.lean`'s imports. The local sum-of-squares argument remains.
- A shared empirical-norm triangle inequality could replace the private copies in the fixed and random denominator proofs. The paper already defines the evidence set and its normalized restriction once.

## Verification

`lake build BQTF.RandLam.Final` ended with

```text
✔ [8987/8989] Built BQTF.RandLam.Denominator (70s)
✔ [8988/8989] Built BQTF.RandLam.Reduction (85s)
✔ [8989/8989] Built BQTF.RandLam.Final (49s)
Build completed successfully (8989 jobs).
```

After `lake build BQTF.RandLam.Mixture BQTF.RandLam.Denominator BQTF.RandLam.Localization` passed, `lake env lean BQTF/RandLamJoint/SupNorm.lean` exited 0 in 90.18 s with no diagnostics. Lake replayed existing unused-variable warnings from `BQTF/Shift/PrekopaLaplace.lean`.

```powershell
Select-String -Path BQTF/RandLam/Denominator.lean,BQTF/RandLam/PriorWindow.lean -Pattern '\b(sorry|admit|axiom|native_decide|unsafe|implemented_by|set_option)\b'
```

The scan found no matches.
