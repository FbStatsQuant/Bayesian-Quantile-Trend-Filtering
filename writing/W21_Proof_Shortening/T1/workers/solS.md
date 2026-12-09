# W21 T1 round two — solS

`BQTF/RandLam/Shells.lean` in `~/lean-build/w21/T1/r2shells/lean`

| Measure | Round one | Round two |
| --- | ---: | ---: |
| Raw lines | 566 | 528 |
| Code lines | 542 | 503 |
| Code characters | 18,502 | 17,852 |
| Longest line | 103 | 100 |
| `lake env lean BQTF/RandLam/Shells.lean` | 147.91 s | 118.55 s |

`leancount.py` measured 39 fewer code lines (7.2%) and 650 fewer code characters (3.5%). The check times are single runs on the shared PC.

- `shell_size` uses `Nat.floor_le_of_le` and shares the upper cutoff identity between the knot formula and its bound.
- `shell_score_decomp` uses the public `Smul_eq_sum`. The shell measurability proofs have shorter rewrites and retain their statements.
- `inv_one_sub_le_exp` applies `Real.log_le_sub_one_of_pos` directly. `Qlam_score_bound` uses `abs_lt_of_sq_lt_sq` for the Laplace MGF domain.
- `shell_score_integral` shares the shell radius bound between Cauchy–Schwarz and the coordinate Pythagoras step. Both volume proofs use `sqrt_pow_nat`.
- `shell_score_sizes` shares the grid coefficient and combines the numerator and denominator bounds with `div_le_div₀`.
- `shell_average` applies the remainder exponent bound by monotonicity. `shell_interface` applies the same exponential comparison in one term.

Confirmed **same assumptions, same proof**. The public `shell_interface` statement is unchanged. I edited the Lean file in the isolated build folder.

Inlining the coordinate measurability and remainder displacement facts exhausted the default heartbeat limit. The compact `simp` proof of the product-integral identity left the restricted-measure equality open, so the proof uses `rfl`. Unfolding the local `B` uses `dsimp` because `rw` rejected it as a rewrite rule.

The fixed-penalty counterpart could reuse `Smul_eq_sum` and the square-root power conversion. In the paper, Lemma `pf:lem:shell(a)` can state the squared-coordinate bound before the Laplace product to discharge its domain proviso in the same sentence. Theorem 1 already shares the coefficient bound across the MGF checks.

`grep -nE '\b(sorry|admit|axiom|native_decide|set_option|unsafe|implemented_by)\b' BQTF/RandLam/Shells.lean` returned no matches (exit 1).

```text
$ lake build BQTF.RandLam.Final
✔ [8988/8989] Built BQTF.RandLam.Shells (68s)
✔ [8989/8989] Built BQTF.RandLam.Final (76s)
Build completed successfully (8989 jobs).
```
