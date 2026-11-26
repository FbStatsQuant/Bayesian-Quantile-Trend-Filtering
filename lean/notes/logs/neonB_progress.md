# Neon-B Progress Log

Last updated: 2026-11-26

## Owned modules

| Module | Sorries left | Builds | Notes |
|---|---|---|---|
| `BQTF/CheckLoss.lean` | 0 | Yes (0 warnings) | Passed review; untouched (merging to main). |
| `BQTF/Score.lean` | 0 | Yes (0 warnings) | Passed review; untouched (merging to main). |
| `BQTF/Prob/Symmetrization.lean` | 0 | Yes (0 warnings) | Proved Rademacher measure basics, coordinatewise swap invariance on `(Measure.pi μ).prod (Measure.pi μ)`, and absolute-value finite symmetrization `BQTF.Prob.symmetrization_finset` (vdV–W Lemma 2.3.6). |
| `BQTF/Concentration.lean` | 2 (staging only) | Yes (0 other warnings) | All Neon-B glue and assembly proved sorry-free: compact-to-finite dense symmetric exhaustion, `Integrable (GK ...)`, `concentration_expectation_of_contraction` (using `BQTF.Prob.symmetrization_finset` + DCT), and `concentration_variance_of_efronStein` (`evariance` → `variance` via `MemLp` + maximizer oscillation bound). Only two local staging `sorry` lemmas remain with exact frozen signatures for CP-OPUS2's `BQTF.Prob.contraction_abs` and CP-OPUS1's `BQTF.Prob.efronStein_oneSided`. |

## Reassigned / external modules (untouched at branch tip)
- Moved to Sol-W1: `BQTF/Shells.lean`, `BQTF/Localization.lean`, `BQTF/Denominator.lean` (never edited).
- Moved to Sol-W2: `BQTF/QuadShift.lean`, `BQTF/Width.lean` (never edited).
- Owned by CP-OPUS1: `BQTF/Prob/EfronStein.lean` (never created or edited).
- Owned by CP-OPUS2: `BQTF/Prob/Contraction.lean` (removed from branch tip after ownership assignment to avoid merge conflict; earlier completed proof remains in commit `537bbdd`).
