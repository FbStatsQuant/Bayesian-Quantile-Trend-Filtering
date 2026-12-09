# W21 / T1 worker solM3 (round three)

The edited file is `~/lean-build/w21/T1/r3main/lean/BQTF/RandLam/Main.lean`.

| `leancount.py` metric | Before | After |
|---|---:|---:|
| Raw lines | 429 | 413 |
| Code lines | 394 | 378 (−4.1%) |
| Code characters | 15,043 | 14,542 (−3.3%) |
| Longest line | 100 | 100 |
| `lake env lean` wall time | 113.7 s | 70.5 s |

- `local_ratio_bound` distributes the same two radial terms with direct rewrites and combines their exponentials.
- `shell_ratio_bound` applies monotonicity on the good set, then enlarges the integral to the whole space before Tonelli.
- `dyadic_decay` derives the same exponential bound from the two scaled inequalities.
- `rand_main_unit_of_interfaces` uses the restricted integrals of the constant terms directly.
- The first radial check failed because the Windows shell mangled the reverse-rewrite arrow. Preserving the character fixed it. Mathlib's power-bracketing lemma has the opposite strict endpoints, so the least-index shell argument stays. The last pass saved four lines (1.0%), so the file is at its limit for this round.

Round-two rule check. Specializing its private shell lemma recovers the original sets, measure, support cutoff and exponent. The proof still uses the evidence lower bound, Tonelli and the almost-everywhere numerator bound. `ENNReal.div_le_of_le_mul'` gives the same shell ratio comparison directly and bounds the posterior by one using numerator monotonicity to the full space. `outKn_posterior_bound` already used that lemma in round one, and round two inlined the same numerator bound.

**Same assumptions, same proof.** All six frozen statements were verified byte-for-byte and remain public. The forbidden-token and joined-line scan found zero matches. The fixed-penalty counterpart has private helpers for the analogous steps. The restricted-integral shortcut could apply there as well. These edits compress Lean steps already expressed in the paper.

`lake build BQTF.RandLam.Final` tail

```text
✔ [8988/8989] Built BQTF.RandLam.Main (38s)
✔ [8989/8989] Built BQTF.RandLam.Final (28s)
Build completed successfully (8989 jobs).
```

The build took 83.3 s and replayed two existing warnings from `BQTF/Shift/PrekopaLaplace.lean`. All Lean edits are in the build folder.
