# Neon-B Progress Log

Last updated: 2026-11-26

## Owned modules

| Module | Sorries left | Builds | Notes |
|---|---|---|---|
| `BQTF/CheckLoss.lean` | 0 | Yes (0 warnings) | Proved `ell_props`, `distFn_quantile_eq`, `knight`, `mFun_props`, `remK_moments`, plus score moment helpers (`integral_scoreZ_eq_zero`, `integral_scoreZ_sq`, `integral_scoreZ_pow_four`). Untouched while Sol review runs. |
| `BQTF/Score.lean` | 0 | Yes (0 warnings) | Proved `score_events` via orthogonal projection trace/symmetry (`orthProj_isProj`, `sum_projMat_diag`), exact mean/variance of quadratic forms of independent scores (`quadForm_mean_and_var`), and Mathlib's Hoeffding/Chebyshev (`hasSubgaussianMGF_of_mem_Icc_of_integral_eq_zero`, `measure_sum_ge_le_of_iIndepFun`, `meas_ge_le_variance_div_sq`). Untouched while Sol review runs. |
| `BQTF/Prob/Symmetrization.lean` | 0 | Yes (0 warnings) | Proved Rademacher measure basics (`isProbabilityMeasure_rademacher1`, `isProbabilityMeasure_rademacher`, `integral_rademacher1`, `ae_rademacher_eq_neg_one_or_one`, `measurePreserving_rademacher_neg`), coordinatewise swap invariance on `(Measure.pi μ).prod (Measure.pi μ)`, and absolute-value finite symmetrization `BQTF.Prob.symmetrization_finset` (vdV–W Lemma 2.3.6). |
| `BQTF/Prob/Contraction.lean` | 0 | Yes (0 warnings) | Proved one-sided Rademacher contraction `BQTF.Prob.rademacher_contraction_nonabs` (factor 1) and absolute-value Ledoux–Talagrand contraction `BQTF.Prob.rademacher_contraction_abs` (factor 2, symmetric finite `T`, handles `0 ∉ T` by adjoining `0`). |
| `BQTF/Concentration.lean` | 1 (staging) | Yes (0 other warnings) | Parts 1 (`Integrable (GK ...)`) and 2 (`E G_K ≤ 4 E sup_K ⟨ξ, δ⟩`) proved sorry-free via dense symmetric finite exhaustion + `BQTF.Prob.symmetrization_finset` + `BQTF.Prob.rademacher_contraction_abs` + dominated convergence. Part 3 (`variance (GK ...) ≤ sSup (l2sq '' K)`) proved sorry-free in `concentration_variance_of_efronStein` parameterized by Opus-W1's frozen `BQTF.Prob.efronStein_oneSided` statement; the frozen `concentration` theorem has only the single staging `sorry` awaiting Opus-W1's `BQTF/Prob/EfronStein.lean`. |

## Reassigned / external modules (untouched)
- Moved to Sol-W1: `BQTF/Shells.lean`, `BQTF/Localization.lean`, `BQTF/Denominator.lean` (never edited).
- Moved to Sol-W2: `BQTF/QuadShift.lean`, `BQTF/Width.lean` (never edited).
- Owned by Opus-W1: `BQTF/Prob/EfronStein.lean` (not created or edited).
