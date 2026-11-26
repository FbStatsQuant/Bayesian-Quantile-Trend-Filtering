# Neon-B Progress Log

Last updated: 2026-11-26

## Owned modules

| Module | Sorries left | Builds | Notes |
|---|---|---|---|
| `BQTF/CheckLoss.lean` | 0 | Yes (0 warnings) | Merged on `main` (`5f8ba95`); untouched. |
| `BQTF/Score.lean` | 0 | Yes (0 warnings) | Merged on `main` (`5f8ba95`); untouched. |
| `BQTF/Prob/Symmetrization.lean` | 0 | Yes (0 warnings) | Proved Rademacher probability/a.e. lemmas, coordinatewise swap invariance on `(Measure.pi μ).prod (Measure.pi μ)`, and absolute-value finite symmetrization `BQTF.Prob.symmetrization_finset` (vdV–W Lemma 2.3.6). Audited against `BQTF/Prob/Contraction/Cube.lean` (no clashes or duplicates). Standard axioms only. |
| `BQTF/Concentration.lean` | 0 | Yes (0 warnings) | Complete, sorry-free proof of Lemma `pf:lem:conc` (`BQTF.concentration`): compact-to-finite dense symmetric exhaustion, `Integrable (GK ...)`, `E G_K ≤ 4 E sup_K ⟨ξ, δ⟩` via `BQTF.Prob.symmetrization_finset` + `BQTF.Prob.contraction_abs` (CP-Opus2) + DCT, and `Var(G_K) ≤ sup_K ‖δ‖₂²` via `BQTF.Prob.efronStein_oneSided` (CP-Opus1, read-only from `532ef3c`). Standard axioms only. |

## Reassigned / external modules (untouched)
- Moved to Sol-W1: `BQTF/Shells.lean`, `BQTF/Localization.lean`, `BQTF/Denominator.lean`.
- Moved to Sol-W2: `BQTF/QuadShift.lean`, `BQTF/Width.lean`.
- Owned by CP-Opus1: `BQTF/Prob/EfronStein.lean` (checked out read-only byte-identical to `532ef3c`).
- Owned by CP-Opus2: `BQTF/Prob/Contraction.lean`, `BQTF/Prob/Contraction/Cube.lean`, `BQTF/Prob/Contraction/Compare.lean` (merged on `main` at `b9dd763`; untouched).
