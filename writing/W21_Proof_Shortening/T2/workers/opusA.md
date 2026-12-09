# W21 / T2 worker opusA: `Posterior.lean` and `Product.lean`

Build folder: `~/lean-build/w21/T2/opusA/lean` (files edited there only; nothing committed).

## 1. Numbers (`leancount.py`)

| File | Code lines before | after | Code chars before | after |
|---|---|---|---|---|
| `RandLamJoint/Posterior.lean` | 107 | 80 | 4353 | 3514 |
| `RandLamJoint/Product.lean` | 242 | 41 | 10238 | 1788 |
| **Total** | **349** | **121** | **14591** | **5302** |

Longest line: 96 (Posterior), 99 (Product).

## Exported statements

All four are exactly as given in the task. Nothing differs.
- `joint_posterior_form : JointPosteriorFormStatement`
- `joint_posterior_proper : JointPosteriorProperStatement`
- `measurable_randJointPosterior … (B : Set _)`, for every set `B`, with no `MeasurableSet B`.
- `randJointPosterior_eq_cond … (B : Set _)`, for every set `B`, with no `MeasurableSet B`.

The fallback with `MeasurableSet B` was not needed.

Two lemmas in `Posterior.lean` are new and public:
- `lintegral_fin_pi_prod`;
- `randJointPosterior_apply`, which now takes `B` explicitly and needs no measurability.

## 2. What changed, and how each new step matches the old one

**Posterior.lean**
- `lintegral_fin_pi_prod` (public) replaces `lintegral_fin_prod_measure` (Posterior) and `rj_lintegral_fin_prod_vec` (Product).
  - It allows a different measure on each coordinate.
  - The proof is the same induction through `measurePreserving_piFinSuccAbove μ 0` and `lintegral_prod_mul`.
  - The hand-proved `hprod` (rewriting the integrand after the split) is now one `simp only` with the `insertNth`/`cons` lemmas.
  - It serves three uses: the penalties (`μ = fun _ => G`), the finiteness of the normalizer (`μ = fun _ => volume`), and boxes (`μ = fun j => volume.restrict (s j)`).
- `randJointPosterior_apply` (public, every set `B`) replaces both private copies.
  - It is the same unfolding, with `withDensity_apply'` (needs only s-finiteness) and `Measure.restrict_restrict' (measurableSet_orderSet J n)` in place of the measurable-set versions.
- `setLIntegral_jointMixWeight`: same Tonelli swap.
  - The argument measurability is now `by fun_prop`.
  - The first `calc` step is a `lintegral_congr` term.
- `joint_posterior_form`: unchanged steps. It now uses the general apply lemma, so `hB` is not used.
- `joint_posterior_proper`: same four steps (measurability, support = univ, positivity on the ordered unit box, finiteness by Tonelli and the single-level bound).
  - `volume_orderSet_pos` is inlined as `hsub` (the box lies in `𝒞`) plus one `simp [volume_pi_pi, Real.volume_Ioo]` (the box has volume 1).
  - `hsupp` is a `Set.eq_univ_of_forall` term.
  - Positivity uses `setLIntegral_pos_iff`.
  - `hfin` is one term: `setLIntegral_le_lintegral`, then `lintegral_fin_pi_prod`, then `ENNReal.prod_lt_top` with `lintegral_mixWeight_lt_top`.
  - This is the only proof left that the unit boxes lie in `orderSet`.

**Product.lean**
- `measurable_randJointPosterior` (every `B`) replaces `measurable_randJointPosterior_apply` and its three `rj_measurable_…` helpers.
  - It keeps the same argument: joint measurability of `(y, Θ) ↦ jointMixWeight` from `measurable_mixWeight_pair`, then `Measurable.lintegral_prod_right` on the numerator and the denominator of `randJointPosterior_apply`.
- `randJointPosterior_eq_cond` (every `B`) proves the density of the product as a local `have hden` (it has only one use): `Π^⊗ = (∏_j Z_j⁻¹) • volume.withDensity jointMixWeight`.
  - This is still `Measure.pi_eq` on boxes.
  - On a box, `Measure.restrict_pi_pi` and `lintegral_fin_pi_prod` replace the old indicator computation.
  - `randPosterior_apply` gives the factors.
  - The constant is kept as a product of inverses, so `rj_prod_inv_eq_inv_prod` goes.
  - Then `ENNReal.mul_div_mul_left` cancels the constant, as before. The constant is in `(0, ∞)` because each `Z_j` is, by `RandLam.posterior_proper`, which also gives the probability instances that `Measure.pi_eq` needs.
- Deleted as unused:
  - `rj_normalizer_pos_lt_top`, `rj_randPosterior_isProbability` (inlined as `hP`);
  - `rj_prodPosterior_eq_withDensity` (now `hden`);
  - `rj_randJointPosterior_apply` (duplicate);
  - `prodPosterior_isProbability`, `prodPosterior_level`, `prodPosterior_orderSet_pos` (the second ordered-box proof), `randJointPosterior_level_le`, `product_interface`.
- Grep over `BQTF/` found other hits only in `RandLamJoint/Final.lean` (`product_interface`), which is being rewritten, and in same-named but different `BQTF.*` lemmas of `BQTF/Joint/`.
- Imports: `Product` now imports `Interfaces` and `Posterior`. `RandLam.Mixture` and `Joint.Product` come through `Posterior`.

RandLam lemmas used:
- `measurable_randWeight`, `measurable_mixWeight`, `measurable_mixWeight_pair`;
- `mixWeight_pos`, `lintegral_mixWeight_lt_top`;
- `posterior_proper`, `randPosterior_apply`.

All of these were already used by the two files. `lintegral_mixWeight_pos` was not needed.

## 3. Tried and did not work

- The first `measurable_randJointPosterior` passed `(measurable_mixWeight_pair …).comp (…)` straight to `Finset.measurable_prod`. Elaborating it against the expected type hit the `isDefEq` heartbeat limit. A `have h := …` without an expected type, then `h`, fixed it; the old helper used the same pattern.
- Writing the tail measurability inline in `lintegral_prod_mul` failed because the type of `j` could not be inferred. It stays as `htail`.

## 4. Not done: different route

None.

## 5. Final build and grep

```
$ lake build BQTF.RandLamJoint.Product
✔ [8984/8985] Built BQTF.RandLamJoint.Posterior (46s)
✔ [8985/8985] Built BQTF.RandLamJoint.Product (49s)
Build completed successfully (8985 jobs).
```

The build log has no warnings for either file; the only warnings are in `BQTF/Shift/PrekopaLaplace.lean`.

```
$ grep -n "sorry\|admit\|axiom\|native_decide\|set_option" BQTF/RandLamJoint/Posterior.lean BQTF/RandLamJoint/Product.lean
(no output; exit 1)
```

The `.good` and `.orig` backup copies were removed.
