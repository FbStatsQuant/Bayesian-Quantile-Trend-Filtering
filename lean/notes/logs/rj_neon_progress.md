# Progress log: Neon (`BQTF/RandLamJoint/SupNormScale.lean`)

## 2026-12-07

- **Target:** `BQTF.RandLamJoint.sup_norm_of_unit : SupNormUnitInterface → SupNormInterface`.
- **Status:** Complete (no `sorry`, `admit`, `axiom`, or `native_decide`; zero errors and zero warnings).
- **Proof summary:** Reduced `SupNormInterface` at scale `σ > 0` to `SupNormUnitInterface` at rescaled prior parameters `(σ * κ, σ * κ', B₁, n₁)` (`PriorConditions.scale`), rescaled data parameters `(L / σ, σ * fl, σ * fu, Vb / σ)` (`DataHyp.scale`, `pi_scaleData`), and posterior rescaling (`randPosterior_map_inv_smul`). Used `s_σ n = σ * s_unit n → 0`, keeping `η` and `c`, and pulled back the measurable event `Ω'` via the measurable equivalence `y ↦ σ⁻¹ • y`.
- **Build & axiom check:**
  - `lake build BQTF.RandLamJoint.SupNormScale` succeeded cleanly (0 warnings, 0 errors).
  - `#print axioms BQTF.RandLamJoint.sup_norm_of_unit`:
    `'BQTF.RandLamJoint.sup_norm_of_unit' depends on axioms: [propext, Classical.choice, Quot.sound]`
- **Open:** None.
