# W21 / T2 round 3 report — neonF

Build folder: `C:\Users\felip\lean-build\w21\T2\neonF\lean`

Files edited (in `~/lean-build/w21/T2/neonF/lean/BQTF/RandLamJoint/` only):
- `Main.lean`
- `Constraint.lean`
- `NonVacuity.lean`

Not edited:
- `Final.lean` (already minimal at 10 code lines: 2 required imports for full reachability of all ten `RandLamJoint` modules, `namespace`/`end`, `open MeasureTheory NonVacuity`, 4-line frozen signature of `rand_joint_theorem_uniform`, and 1-line proof `rand_joint_uniform_of rand_joint_theorem`; dropping `open` or `namespace` increases code characters and pushes line length over 100).

All frozen statements (`rand_joint_theorem : RandJointStatement`, `dirac_uniform_joint_hyps`, `rand_joint_uniform_of`, `rand_joint_theorem_uniform`), all import lines of `Main.lean`, and all external interface usages (`prodPosterior`, `supFarSet`, `sup_norm (hσ₀ j) k hk κ κ' B₁ L fl fu Vb hκ hκκ' hB₁ hL hfl`, `joint_posterior_proper`, `measurable_randJointPosterior`, `randJointPosterior_eq_cond`) are unchanged.

## 1. Before and after (`leancount.py`)

| File | Before code lines | After code lines | Δ lines | Before code chars | After code chars | Δ chars | Longest line |
|---|---:|---:|---:|---:|---:|---:|---:|
| `Main.lean` | 90 | **71** | −19 (−21.1%) | 4049 | **3454** | −595 (−14.7%) | 99 |
| `Constraint.lean` | 25 | **10** | −15 (−60.0%) | 1133 | **403** | −730 (−64.4%) | 94 |
| `NonVacuity.lean` | 21 | **20** | −1 (−4.8%) | 907 | **867** | −40 (−4.4%) | 99 |
| `Final.lean` | 10 | **10** | 0 (0.0%) | 341 | **341** | 0 (0.0%) | 93 |
| **Total** | **146** | **111** | **−35 (−24.0%)** | **6430** | **5065** | **−1365 (−21.2%)** | |

## 2. Changes (one line per lemma/step, and how each matches the old step)

### `Constraint.lean`
- **Header**: dropped unused `noncomputable section` (the module has no `def`s) and merged `open MeasureTheory` and `open BQTF BQTF.RandLam` into `open MeasureTheory RandLam` inside `namespace BQTF.RandLamJoint` (where `BQTF` is already open) — same scope.
- **`prodPosterior_eval_le`**: dropped redundant type annotations on implicit parameters `{k n J τ σ G y}` and `(A)` (inferred from the statement) and wrote the 2-line proof in term mode with `let h := measurePreserving_eval ... j` — same `Measure.le_map_apply` proof.
- **`prodPosterior_compl_orderSet_le` inlined into `Main.lean`**: used only once; inlining it into `hinv` in `Main.lean` merges the two `Finset.sum_le_sum` steps into one and removes 11 lines of signature boilerplate while keeping `import BQTF.Joint.Transfer` in `Constraint.lean` so `Main.lean`'s imports stay unchanged and `mem_orderSet_of_near` remains in scope; updated the module docstring accordingly.

### `Main.lean`
- **Header**: dropped unused `noncomputable section`, unused `ProbabilityTheory`, and redundant `open BQTF`, merging into `open MeasureTheory Filter Topology RandLam` inside `namespace BQTF.RandLamJoint` — same scope and identical import lines.
- **`first` and `hlevels`**: replaced both with `have : NeZero J := ⟨by omega⟩`, using `0 : Fin J` and `Finset.univ_nonempty` — same `M = max_j M_j` and positivity witnesses.
- **Unused `let P := Measure.pi μ`**: deleted dead binding.
- **`n₀` block (`hg`, `obtain ⟨n₀, hn₀⟩`)**: inlined single-use `hg` into `half_pos (gapConst_pos hL hgmin (not_le.mp hfu))`, dropped the redundant explicit `∃ n₀, ∀ n ≥ n₀, ...` type annotation (inferred from `eventually_atTop.mp`), and replaced `have ht` + `ENNReal.half_pos` with `(tendsto_finsetSum Finset.univ fun l _ => ENNReal.tendsto_ofReal (hη l)).eventually (eventually_le_nhds (by simp : _ < (2⁻¹ : ℝ≥0∞)))` so `hη_n` directly gives `≤ 2⁻¹` — same eventual conditions on `n₀`.
- **Per-level hypotheses and instances**: condensed `have := hG.prob n hnk`, `have hG0 := hG.pos n hnk`, one-line `have hRC j`, and one-line `have := fun l => (posterior_proper ...).2.2` using `_`/`‹_›`/`hτ.1` — same calls to `rand_main_theorem`, `sup_norm`, and `posterior_proper`.
- **Pointwise bound (`F`, `g`, `hpt`)**: replaced `let F`, `let g`, `have hpt`, and `refine (lintegral_mono hpt).trans ?_` with direct `refine (lintegral_mono (g := fun y => ...) fun y => ?_).trans ?_`, which exposes `jointFarSet k θs M` so `simp only [jointFarSet_eq_iUnion, ...]` removes the separate `measure_mono (jointFarSet_eq_iUnion ...).le` step — same pointwise inequality `Π_𝒞(U ∣ y) ≤ 2 ∑_j Π_j(A_j ∣ y) + 1_{Ω_supᶜ}(y)`.
- **Constraint and `hinv` on `Ω_sup`**: dropped `have hyΩ`, `set Pc`, and `have : IsProbabilityMeasure Pc` by unfolding `prodPosterior` inside `rw` so `Measure.pi.instIsProbabilityMeasure` is synthesized automatically for `prob_compl_eq_one_sub`, rewriting `← ENNReal.one_sub_inv_two`, and proving `Π^⊗(𝒞ᶜ ∣ y) ≤ ∑_l Π_l(supFarSet) ≤ ∑_l η_l ≤ 2⁻¹` directly via `mem_orderSet_of_near`, `measure_iUnion_fintype_le`, `prodPosterior_eval_le`, `hΩpost`, and `hη_n` (with `not_not.mp fun h => hy (Set.mem_iUnion.mpr ⟨l, h⟩)` for `y ∈ Ω l`) — same constraint step `pf:eq:Cc` and `(Π^⊗(𝒞 ∣ y))⁻¹ ≤ 2`.
- **Transfer step**: shortened `randJointPosterior_eq_cond` arguments with `_`/`hτ.1`/`hG0` to fit on one line, and used `n.cast_nonneg` so the `M_j ≤ M` monotonicity term fits on two lines instead of three — same union bound, Lemma `pf:lem:cond`, and factor-2 bound.
- **Final `ENNReal.ofReal` equality (and `hmr`)**: dropped `have hmr` and replaced the 5-line `Finset.sum_congr` + 3 `nlinarith` chain with `simp_rw [ENNReal.ofReal_mul' (q := massRate k n) (Real.rpow_nonneg n.cast_nonneg _)]`, `rw [ENNReal.ofReal_sum_of_nonneg fun j _ => by linarith [hCl j, hc j]]`, and one `simp` using `ENNReal.ofReal_add` — same algebraic identity `2 ∑_j C_j m + ∑_l c_l m = (∑_j (2 C_j + c_j)) m`.

### `NonVacuity.lean`
- **`rand_joint_uniform_of`**: converted the 5-line tactic proof to a 4-line term-mode proof using `let ⟨...⟩ := ...` and `(ht _ (half_pos one_pos) 0).imp ...` — same instantiation of `dirac_uniform_joint_hyps` and `hjoint`.

### `Final.lean`
- No changes; already minimal (10 code lines).

## 3. What was tried that did not work, and why

- **`let h := measurePreserving_eval _ j` in `Constraint.lean`**: failed with stuck typeclass `MeasurableSpace (?m j)` because `_` left the codomain of the measure family unresolved before `h.measurable` was elaborated; passing `(fun l => randPosterior (τ l) (σ l) G k n y)` explicitly resolved it.
- **`Set.notMem_iUnion` in `Main.lean`**: does not exist in this Mathlib version's `Mathlib/Data/Set/Lattice/Indexed.lean` (checked before compiling); used `not_not.mp fun h => hy (Set.mem_iUnion.mpr ⟨l, h⟩)` instead.
- **`rw [jointFarSet_eq_iUnion, Set.indicator_of_notMem hy, ...]` after `lintegral_mono (g := fun y => ...)`**: failed because the RHS was an un-beta-reduced `(fun y ↦ ...) y`; switching to `simp only [...]` beta-reduced and rewrote in one line.
- **`simp_rw [ENNReal.ofReal_mul' (Real.rpow_nonneg n.cast_nonneg _ : 0 ≤ massRate k n)]`**: failed with `` `simp` made no progress `` because the implicit `q` unified with the unfolded `rpow` rather than `massRate k n`; supplying `(q := massRate k n)` matched all three occurrences immediately.
- **Extra `zero_le_two` in the final `simp` list**: flagged as an unused simp argument because `simp` already discharges `0 ≤ (2 : ℝ)` for `@[simp] ENNReal.ofReal_mul`; removed it for a warning-free build.

## 4. Not done: different route

- None (preserved `Ω_sup = ⋂_l Ω_l`, its union bound, `M = max_j M_j`, `C = ∑_j (2 C_j + c_j)`, and the paper's exact order of steps; did not take the per-level `Ω_j` shortcut noted in `opusC.md`).

## 5. Verification

Final build (`bash .../lean_check.sh neonF build BQTF.RandLamJoint.Final`), last lines (no warnings from any `RandLamJoint` file; only pre-existing replayed warnings from frozen `BQTF/Shift/PrekopaLaplace.lean` and `BQTF/Joint/SupNorm.lean`):

```text
✔ [9009/9010] Built BQTF.RandLamJoint.Main (36s)
✔ [9010/9010] Built BQTF.RandLamJoint.Final (32s)
Build completed successfully (9010 jobs).
```

(Earlier in the same sequence, `Constraint` built in 32s and `NonVacuity` in 54s, both with zero warnings.)

Forbidden-token check across `Main.lean`, `Constraint.lean`, `NonVacuity.lean`, `Final.lean`:
- Pattern `\b(sorry|admit|axiom|native_decide|unsafe|implemented_by|set_option)\b`: `NO_MATCHES`
- Pattern `;|<;>`: only four prose semicolons inside `/-! ... -/` module docstrings (`Main.lean` lines 16, 17, 26; `Constraint.lean` line 7), zero in code lines.
- All `.good` backup copies removed.
