# Opus CP-3 progress: `BQTF/RandLamJoint/Main.lean`

## 2026-12-07

- 11:27 CT. Read `RJ_POLICY.md`, `RandLamJoint/Spec.lean`, `RandLamJoint/Interfaces.lean`, docs, the paper's proof of Theorem 2 (appendix A.12), and the templates `Joint/Transfer.lean`, `Joint/Main.lean`.
- 11:41 CT. **Proved** `BQTF.RandLamJoint.rand_joint_of_interfaces (hProd : ProductInterface) (hSup : SupNormInterface) (hCons : ConstraintInterface) : RandJointStatement`, using `BQTF.RandLam.rand_main_theorem` at each level with σ₀ = σ_{0j}.
  - `lake env lean BQTF/RandLamJoint/Main.lean` in the build folder: no errors, no warnings.
  - `#print axioms BQTF.RandLamJoint.rand_joint_of_interfaces`: `[propext, Classical.choice, Quot.sound]` (the line is not kept in the module).
  - No `sorry`, `admit`, `axiom`, `native_decide`.
  - Imports: `BQTF.RandLamJoint.Interfaces`, `BQTF.RandLam.Final`. `BQTF.Joint.Product` is not imported (its `BQTF.prodPosterior` would clash by name with `BQTF.RandLamJoint.prodPosterior`); the far-set measurability lemmas are copied as private `rj_` lemmas.

### Constants and order (as in the module docstring)

- `M = max_j M_j` (`Finset.sup'`), `C = ∑_j (2 C_j + c_j)`; both chosen before `gmin`, `n₁`.
- `f̄ ≤ 0`: `n₀ = 1`; the hypotheses are contradictory (`fl_le_fu_of_dataHyp`, level 0).
- `f̄ > 0`: `g₀ = gapConst L gmin f̄ > 0`; `N` is a threshold past which `s_{j,n} ≤ g₀/2` for all `j` and `∑_j ofReal η_{j,n} ≤ 1/2` (in `ℝ≥0∞`, so no sign condition on `η` is needed); `n₀ = max(k+2, N, max_j max(n_0^{(j)}, N_{sup,j}))`. `k + 2` gives `k + 1 < n` for `ProductInterface`, `ConstraintInterface` and `PriorConditions.prob/pos`.

### Proof notes

- Measurability: `ProductInterface` at `B = U_M`.
- Bad event `⋃_l Ω_lᶜ` (measurable, since `SupNormInterface` gives measurable `Ω`): `Π_𝒞(U) ≤ 1` from the `ProductInterface` ratio `Π^⊗(U ∩ 𝒞)/Π^⊗(𝒞)` (no positivity needed).
- Good event: `ConstraintInterface` gives `Π^⊗(𝒞ᶜ) ≤ ∑ ofReal η ≤ 1/2`; then `Π^⊗(𝒞) ≥ 1/2` and `Π_𝒞(U) ≤ 2 ∑_j Π_j(A_j(M))` via the level clause of `ProductInterface`; then `A_j(M) ⊆ A_j(M_j)` pointwise, so only the measurability at `M_j` from `RandConclusion` is used.

### Open

Nothing. Interfaces used as stated; no interface changes requested.
