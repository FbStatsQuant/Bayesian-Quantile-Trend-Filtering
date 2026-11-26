# Neon-B Progress Log

Last updated: 2026-11-26

## Owned modules

| Module | Sorries left | Builds | Notes |
|---|---|---|---|
| `BQTF/CheckLoss.lean` | 0 | Yes (0 warnings) | Merged on `main` (`5f8ba95`); untouched. |
| `BQTF/Score.lean` | 0 | Yes (0 warnings) | Merged on `main` (`5f8ba95`); untouched. |
| `BQTF/Prob/Symmetrization.lean` | 0 | Yes (0 warnings) | Proved Rademacher probability/a.e. lemmas, coordinatewise swap invariance on `(Measure.pi μ).prod (Measure.pi μ)`, and absolute-value finite symmetrization `BQTF.Prob.symmetrization_finset` (vdV–W Lemma 2.3.6). Audited against `BQTF/Prob/Contraction/Cube.lean` (no clashes or duplicates). |
| `BQTF/Concentration.lean` | 1 (staging only) | Yes (0 other warnings) | Wired to `main`'s `BQTF.Prob.contraction_abs` (CP-Opus2) and `BQTF.Prob.symmetrization_finset` (Neon-B). Parts 1 (`Integrable`) and 2 (`E G_K ≤ 4 E sup_K ⟨ξ, δ⟩`) are 100% sorry-free; Part 3 (`variance (GK ...) ≤ sSup (l2sq '' K)`) is proved sorry-free in `concentration_variance_of_efronStein`, with only the single staging `sorry` (`efronStein_oneSided_staging`) awaiting CP-Opus1's `BQTF/Prob/EfronStein.lean`. |

## Reassigned / external modules (untouched, matching `main`)
- Moved to Sol-W1: `BQTF/Shells.lean`, `BQTF/Localization.lean`, `BQTF/Denominator.lean`.
- Moved to Sol-W2: `BQTF/QuadShift.lean`, `BQTF/Width.lean`.
- Owned by CP-Opus1: `BQTF/Prob/EfronStein.lean` (not created or edited).
- Owned by CP-Opus2: `BQTF/Prob/Contraction.lean`, `BQTF/Prob/Contraction/Cube.lean`, `BQTF/Prob/Contraction/Compare.lean` (merged on `main` at `b9dd763`; untouched).
