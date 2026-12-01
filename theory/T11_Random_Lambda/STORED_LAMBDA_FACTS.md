# Stored posterior-λ facts (HQ, 2026-12-01; from Engineering runs; facts only)

**Parametrisation** (methodology.tex:19, 64, 68, 92):
- The penalty is raw λ on ‖D^{(k+1)}θ‖₁. There is no n^k or λ_TV scaling.
- The likelihood is σ^{-1}Σρ_τ, so the effective penalty of the mode is λσ.
- The update is λ | θ ~ Gamma(a0 + m, b0 + ‖Dθ‖₁).

**Observed posterior λ at k = 2.** Both arms use σ ~ IG(0.1, 0.1) and 30k sweeps.

| Run | Design | b0 | Posterior λ | Source |
|---|---|---|---|---|
| E-08 | VS, Normal noise, n = 500, a0 = 1 | 1e-3 | median 1.7e3–2.1e3 across τ ∈ {.05, .25, .5, .75} | `engineering/E08_Lambda_Prior/results/e08_table.csv` |
| E-08 | same | 1e-5 | median 1.7e3–2.2e3, almost insensitive to b0 | same |
| E-08 | same | both | λσ median ≈ 55–290 | same |
| E-10 | VS, τ = .5, n = 2000, new sampler | 1e-3 | mean 7.3e4. The old, poorly mixed sampler gives 9.8e3. | `engineering/E10_Lambda_Mixing/h2h_n2000/h2h_n2000.csv` |

**Reference.** n^2.5 is 5.6e6 at n = 500 and 1.8e8 at n = 2000. Stored posterior λ is therefore orders of magnitude below n^2.5. Felipe's "n^2.5" remark was from memory, and the stored values are the record.
