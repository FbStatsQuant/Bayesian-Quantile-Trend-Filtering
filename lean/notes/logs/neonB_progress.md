# Neon-B Progress Log

Last updated: 2026-11-26

## Theorem 1 modules (all merged on `main`)

| Module | Sorries left | Builds | Notes |
|---|---|---|---|
| `BQTF/CheckLoss.lean` | 0 | Yes (0 warnings) | Merged on `main` (`5f8ba95`). |
| `BQTF/Score.lean` | 0 | Yes (0 warnings) | Merged on `main` (`5f8ba95`). |
| `BQTF/Prob/Symmetrization.lean` | 0 | Yes (0 warnings) | Merged on `main` (`058c2ab`). Standard axioms only. |
| `BQTF/Concentration.lean` | 0 | Yes (0 warnings) | Merged on `main` (`058c2ab`). Standard axioms only. |

## Theorem 2 modules

| Module | Sorries left | Builds | Notes |
|---|---|---|---|
| `BQTF/Joint/Gap.lean` (J3) | 0 | Yes (0 warnings) | Proved `fl_le_fu_of_dataHyp`, `quantile_gap` (via private `distFn_eq_of_assB1` handling arbitrary `fu : ℝ`), and `level_gap`. Full `lake build` (8978 jobs) passed; `#print axioms` on `gapConst_pos`, `fl_le_fu_of_dataHyp`, `quantile_gap`, `level_gap` shows only `[propext, Classical.choice, Quot.sound]`. |
| `BQTF/Joint/SupNorm.lean` (J4) | — | Waiting for go-ahead | Do not edit until Lean head gives go-ahead (CP-Opus5 editing docstring). |
