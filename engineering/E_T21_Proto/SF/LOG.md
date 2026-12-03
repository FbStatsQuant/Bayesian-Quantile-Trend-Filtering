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
