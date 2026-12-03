# E-T21 lead SF-G: run log (growing-shape Gamma Gg + shared fixed-σ comparators G, P2, G5)

NOTS run folder: `~/BQTF/runs/E-T21-SF-20261203/`. Job-name prefix `bqtf-t21-sf`. Slot cap 120 (ED, 12-03). Spec: `SF_SPEC.md`.

## 2026-12-03: scope and spec

- HQ P8 added lead SF (Gg, then ramp-Pareto). ED split the scope the same day: this lead is **SF-G** (Gg only) and owns the shared
  fixed-σ comparator arms; lead SF-RP builds ramp-Pareto and reads SF-G's comparator files read-only.
- Pre-registered before launch: SF_SPEC.md (fixed σ = σ_or(n), oracle; dispersed λ starts (½, 2, 8, 32)·ℓ_n; Gg with rough = "m1";
  comparator G gating, P2 and G5 reported; comparator-health INCONCLUSIVE at G max split-R̂ > 1.05; spread lines; cost ≈ 32 core-h).
- Code parse-checked on the PC only (`parse()` of sf_run.R and sf_read.R). No sampler change.

## Slot use

| Job | Script | Indices | Tasks | Purpose |
|---|---|---|---|---|
| 3051821 | sf_n1000.slurm | 0-2 | 3 | smoke: Gg, G, P2 at VS n1000 ch0 (fixed σ_or) |

## 2026-12-03: staging and smoke

- Spec committed 62705c7 (hash sent to the ED head before any fit). The Astra alignment review (ALIGNMENT_REVIEW_ASTRA_SF.md, not mine,
  untracked) passed the runner and found 3 reader misalignments (SF-07/08/10); the reader was hardened before launch, 0f7d491. Rule unchanged.
- `code/` copied from `~/BQTF/runs/E21-E1-20261202/code/`; `sha256sum -c SHA256SUMS` passes (7 files). Sampler sha256 `2d179ae9…fa63`
  = repo 9f2476f. Staged from HEAD blobs: `sf_run_v1.R` `b9f77c51…ac20`, `sf_task.sh` `7d8759f6…bb17`, `sf_n1000.slurm` `f53c23ef…ac20`,
  `sf_n4000.slurm` `cb2f59bc…639a`, `sf_read.R` (0f7d491) `b3f6f8d4…8912`.
