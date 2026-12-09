# W21 / T1 round four: worker opusS4, `BQTF/RandLam/Shells.lean`

Build folder: `~/lean-build/w21/T1/r4shells/lean` (tree at `f7cf8a4d`). I edited only `BQTF/RandLam/Shells.lean` there. I did not edit the repository's `lean/` or `paper/`, and I did not commit or push. Every heavy job went through `T1/tools/heavy.sh`.

## 1. Numbers (`leancount.py`)

| Measure | Before (round 3, `f7cf8a4d`) | After (round 4) | Change |
|---|---:|---:|---:|
| Raw lines | 357 | 57 | −300 |
| Code lines | 341 | **41** | **−300 (−88.0 %)** |
| Code characters | 12,644 | **1,660** | **−10,984 (−86.9 %)** |
| Longest line | 98 | 97 | |
| `Shells` module in `lake build BQTF.RandLam.Final` | 41 s (neonS3) | 52 s | see note |

Compared with the W21 baseline (`d8e7adc8`, 633 code lines), the file is 93.5 % shorter.

Note on time: the file now proves almost nothing itself; the base proofs are already compiled in `BQTF.Shells`. The 52 s is mostly import loading on a loaded PC (one `lake env lean` run took 1 m 13 s wall time, including the wait for the lock). It is not a real slowdown of the proof.

## 2. What changed

- **`open private shell_size shell_score_integral shell_score_sizes shell_average from BQTF.Shells`**, placed inside `namespace BQTF.RandLam`. The names resolve directly there; no `open BQTF` line is needed.
- **Deleted** the private `shell_score_decomp` (22 lines; it was a verbatim copy) and `shell_score_bound` (≈185 lines). `shell_score_bound` was the round-three merge of the copies `inv_one_sub_le_exp`, `Qlam_score_bound`, `shell_score_integral` and the adapted `shell_score_sizes`, together with the inlined `l2sq_nonneg_shell` and the measurability copies.
- **`shell_interface` rewritten as the base proof of `BQTF.shells`** (and of the baseline `RandLam` copy at `d8e7adc8`, lines 602–656), calling the base lemmas:
  - `shell_size` gives `N`, the bounds on `J` and the `log(2n)` bound. It replaces the inlined threshold, floor and `J` arithmetic from round three (about 30 lines).
  - `shell_average` gives the Hölder/Knight step. It replaces the inlined product-measure, `f`/`g` measurability, `hfg`, `hsq` and `rpow` combination (about 75 lines).
  - `shell_score_integral` gives the integral over the shell for one `y`, for any `λ > 0`.
  - `shell_score_sizes` is called at `c := κ`, so at `λ = lamSeq κ k n = ℓₙ`.
- **The random-penalty adaptation, now 4 lines.** `hle : z/λ² ≤ z/ℓₙ²` (from `ℓₙ ≤ λ`) moves the two λ-dependent bounds of `shell_score_sizes` from `ℓₙ` to any `λ ≥ ℓₙ`:
  - `(2tⱼ/λ)² ≤ 1/2`;
  - `8‖t‖²/λ² ≤ 2 C_fine/(κ²M^p) · nε²`.

  The shift bound `|⟨t,u*⟩| ≤ nε²` does not involve λ.
- **Constants.** `hd₁` and `hd₂` (10 lines in the baseline) are now one identity, `hd8 : 8(1 + K/κ² + KV̄²)d = 1`, two nonnegativity facts, and two `linarith` calls.
- **Exponent.** The algebra `(B − f̲/2·a n ε²)/2 = …` is one `rw [show … by ring]`.

**Same assumptions, same proof.**

- The public `shell_interface : ShellInterface` is unchanged, and I edited nothing outside `RandLam/Shells.lean`.
- The argument is the baseline chain: `shell_size` → `shell_average` → `shell_score_integral` → `shell_score_sizes` → the final exponent bound.
- The baseline copy of `shell_score_sizes` took `λ ≥ ℓₙ` and used `1/λ² ≤ 1/ℓₙ²` inside its `hscaled` step. Now the base lemma is evaluated at `ℓₙ`, and the same inequality `1/λ² ≤ 1/ℓₙ²` is applied after it. This is the module docstring's "bounds taken at the lower endpoint ℓₙ".
- No route change.

## 3. Base lemmas used, copies kept

- **Used** (private, from `BQTF/Shells.lean`): `shell_size`, `shell_score_integral`, `shell_score_sizes`, `shell_average`. Through them the file also uses `shell_score_decomp`, `inv_one_sub_le_exp`, `Qlam_score_bound`, `measurableSet_shell`, `measurable_score_vector`, `measurableSet_shell_score` and `l2sq_nonneg_shell`, so no copy of these is left.
- **Copies kept: none.** The adapted `shell_score_sizes` (`λ ≥ ℓₙ`) did not need its own copy. The base lemma is more special (it fixes `λ = lamSeq c k n`), but at `c = κ` plus the 4-line monotonicity step it covers every `λ ≥ ℓₙ`.
- **Public lemmas** still used: `l2sq_nonneg` (`Asym/LocalGeometry`). The public measurability lemmas at the end of `RandLam/Interfaces.lean` are no longer needed here, because the base lemmas carry their own measurability.

## 4. What did not work

- `nlinarith` without the hints `0 ≤ K/κ²·d` and `0 ≤ KV̄²·d` could not prove `4(K/κ²)d ≤ 1/2`, so the two `have` lines stay.
- A plain `gcongr` on the final ENNReal inequality split the exponent sum term by term and left a false goal. `gcongr _ * ENNReal.ofReal (Real.exp ?_)` stops at the exponent, as needed.
- A further pass would save less than one line (under 2 % of 41), so I stopped.

The following worked and were adopted: `positivity` without `unfold K cF cInf` and without `hK`; passing `hPJ` inline; dropping `dsimp only [r, p, C]` before `linarith`; the one-line `div_pow` step for `(2tⱼ/λ)²`.

## 5. Cross-file and paper ideas

- **Other files.** The same `open private` pattern with `c := κ` plus `1/λ² ≤ 1/ℓₙ²` should work wherever `RandLam/` re-proves a base lemma only to pass from `λ = lamSeq c k n` to `λ ≥ ℓₙ`, for example `shell_ratio_bound` in `RandLam/Main.lean`, which is marked "differs" in `base_copies.md`.
- **Paper.** Lemma pf:lem:shell(b) for random λ can say: "apply the fixed-penalty bounds at λ = ℓₙ; the two λ-dependent terms (2tⱼ/λ)² and 8‖t‖²/λ² decrease in λ".

## 6. Gates

`lake build BQTF.RandLam.Final`, run through `heavy.sh`. The only warnings are pre-existing unused-variable warnings in `BQTF/Shift/PrekopaLaplace.lean`.

```text
✔ [8988/8989] Built BQTF.RandLam.Shells (52s)
✔ [8989/8989] Built BQTF.RandLam.Final (46s)
Build completed successfully (8989 jobs).
```

Forbidden tokens:

```text
$ grep -nE '\b(sorry|admit|axiom|native_decide|set_option|unsafe|implemented_by)\b' BQTF/RandLam/Shells.lean
(no output; grep exit 1)
```

Axioms, from a scratch file that was removed afterwards:

```text
#print axioms BQTF.RandLam.shell_interface
'BQTF.RandLam.shell_interface' depends on axioms: [propext, Classical.choice, Quot.sound]
```

`RandLam/Interfaces.lean` in the build folder is identical to `f7cf8a4d`. The scratch files and `.good` backups were removed. The final file is `~/lean-build/w21/T1/r4shells/lean/BQTF/RandLam/Shells.lean`.
