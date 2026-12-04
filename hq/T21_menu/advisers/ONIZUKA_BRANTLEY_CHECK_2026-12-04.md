# Onizuka sampler shapes and Brantley eBIC: source check (2026-12-04)

**Adviser:** Fable 5.2, scoped adviser to BQTF HQ. Static read of the repo plus public sources. Nothing was run.

## Verdict

1. **Q1(i): the code matches the paper.** BQTF:139, 148 and 283 are the conditionals printed in Onizuka et al. §2.3 (arXiv v2), shape 1/2 included. The authors' GitHub file has the same lines.
2. **Q1(ii): the paper's conditionals are wrong for its stated priors.** The half-Cauchy priors of §2.2 give shape 1. ED's audit claim is confirmed: it matters for the horseshoe local scales and is negligible for the Laplace γ² and the global τ².
3. **Q1(iii): KEEP the published code as the headline comparator, and disclose.** A horseshoe patched to shape 1 is worth a sensitivity run only, if the budget allows.
4. **Q2(i)–(ii): our eBIC formula is Brantley's, term for term.** The mismatches are numerical: the df tolerance, the solver and the grid. Scale `df_tol` by (500/n)².
5. **Q2(iii): use `exp(seq(0, 12, by = 0.5))`**, 25 points, the same grid at every n.

## Sources read

| Source | What was read | Not read |
|---|---|---|
| Onizuka, Hashimoto & Sugasawa, arXiv:2211.04666 **v2** (20 Oct 2023) | §2.2 priors, §2.3 Gibbs sampler, §2.4 and Algorithms 1–2 (VB) | **The Statistics and Computing version.** The arXiv page lists no journal DOI. |
| `github.com/Takahiro-Onizuka/BQTF-VB`, `BQTF-function.R` (main) | The six update lines quoted below | Commit history |
| Brantley, Guinness & Chi, arXiv:1904.10582 v1 | §3 (λ selection), §4 (simulations), through ar5iv | **The AOAS version** and the supplement |
| `github.com/halleybrantley/detrendr` | `get_criteria.R`, `get_trend_BIC.R`, `get_windows_BIC.R`, `getDk.cpp` | — |
| `github.com/halleybrantley/detrendify` | `Code/Sim_detrendr.R`, `Code/Sim_Xing.R` | — |

Paper sections were read through a fetch agent, which reported the formulas and short quotes. **Check the journal PDFs before printing a sentence that says "as printed in".**

## Q1. Onizuka sampler

In the code, `ww` is w², `gam` is γ² and `tau2` is τ².

### Paper against code

| Update | Paper, arXiv v2 §2.3 | Code | Match |
|---|---|---|---|
| HS w_i², i ≥ k+2 | IG(1, 1/ν_i + η_i²/(2σ²τ²)) | BQTF:132, 134 | yes |
| HS ν_i | **IG(1/2, 1/w_i² + 1)** | BQTF:139 `rinvgamma(., 1/2, 1+1/ww)` | yes |
| HS τ² | IG((n−k)/2, Σ η_i²/(2σ²w_i²) + 1/ξ) | BQTF:142–143 | yes, see note |
| HS ξ | **IG(1/2, 1/τ² + 1)** | BQTF:148 | yes |
| Laplace w_i², i ≥ k+2 | GIG(1/2, η_i²/σ², γ²) | BQTF:273, 275 | yes |
| Laplace γ² | GIG(n−k−3/2, 2/ν, Σ w_i²) | BQTF:280 | yes |
| Laplace ν | **IG(1/2, 1/γ² + 1)** | BQTF:283 | yes |
| w_i², i ≤ k+1 | IG(1/2 + a_w, η_i²/(2σ²) + b_w) | BQTF:133, 274 | yes |
| VB E[1/ν_i], E[1/ξ], E[1/ν] | 1/(2(E[·] + 1)), i.e. shape 1/2 | BQTF:475, 486, 688 | yes |

- **Note on τ².** The paper prints the sum from i = k+1. The code and the paper's own Algorithm 2 use k+2, which is correct. This is a typo in the paper, not in the code.
- **Not in the paper:** the clamps (BQTF:127, 135–136, 143) and a_w = b_w = 1 (BQTF:87–88).
- **Different default:** the paper's default is a_σ = b_σ = 0.1 (§2.2). The MCMC functions default to (1, 1) (BQTF:17, 161). Our paper states IG(1, 1), so this is already disclosed.

### Is the paper's sampler correct for its prior? No.

**Stated priors (§2.2–2.3):** w_i² | ν_i ~ IG(1/2, 1/ν_i) with ν_i ~ IG(1/2, 1); γ² | ν ~ IG(1/2, 1/ν) with ν ~ IG(1/2, 1); τ ~ C⁺(0, C_τ) with C_τ = 1.

**Correct conditional.** p(ν | w²) ∝ ν^(−1/2) e^(−1/(νw²)) · ν^(−3/2) e^(−1/ν) = ν^(−2) e^(−(1 + 1/w²)/ν), which is **IG(1, 1 + 1/w²)**. The same algebra gives ν | γ² ~ IG(1, 1 + 1/γ²) and ξ | τ² ~ IG(1, 1/τ² + 1/C_τ²). This is the Makalic & Schmidt (2016) result.

**What shape 1/2 samples from instead** (my hand derivation, not simulated):
- The pair of conditionals in the code is compatible with a prior ν ∝ ν^(−1) e^(−1/ν), which is improper.
- Integrating ν out gives **p(w²) ∝ (w²)^(−1) (1 + w²)^(−1/2)**. The half-Cauchy gives (w²)^(−1/2) (1 + w²)^(−1).
- The two have the same tail, (w²)^(−3/2). They differ at zero: the implied prior has a pole that is not integrable.
- For the horseshoe, the implied prior on a difference η_i behaves like 1/|η_i| near zero. That is not integrable either, so the posterior as written is improper. **In the code, the floor w² ≥ 1e-6 (BQTF:135) is what bounds it.**
- In practice this is a prior that shrinks small differences harder than the horseshoe does, with the same tails.

**Where it matters.** ED's claim holds.
- **Horseshoe local scales:** n − k − 1 scales, each informed by one difference. The prior change acts on every one of them.
- **Global τ² and Laplace γ²:** one scalar each, informed by n − k − 1 terms. The change from (·)^(−1/2)(1 + ·)^(−1) to (·)^(−1)(1 + ·)^(−1/2) is negligible, and both posteriors stay proper.

### Recommendation: KEEP

"Patch to match the paper text" is not a separate option, because the code already matches the text. The choice is KEEP or patch to the correct conditional.

**Why KEEP:**
- The comparator is the method as its authors published and released it. Paper, released code and our pinned file agree.
- The interior tables at n = 500 already in our paper were produced with it. A patch would break that continuity and the hash pin.
- A patched sampler is our variant of their method, which is harder to defend as "the horseshoe sampler of Onizuka et al."

**Sensitivity run, if the budget allows.** Three one-token edits in a derived copy (BQTF:139, 148, 283: `1/2` → `1`), horseshoe only, on a subset. It answers a referee who asks whether the comparison depends on the error.

**Disclosure wording, one sentence per option:**
- **KEEP:** "We run the authors' released code unchanged; its updates of the half-Cauchy auxiliary variables use inverse-gamma shape 1/2, as in Section 2.3 of \citet{onizuka2024fast}, whereas the half-Cauchy priors stated there imply shape 1."
- **PATCH to the paper text:** "The competing samplers follow Section 2.3 of \citet{onizuka2024fast} exactly." This is the same code as KEEP.
- **PATCH to the correct conditional:** "We use the authors' code with one correction: the inverse-gamma shape of the three auxiliary-variable updates is set to 1, the value implied by their half-Cauchy priors, in place of the 1/2 in their Section 2.3 and released code, so our results for these samplers are not those of their implementation."

## Q2. Brantley eBIC

### Brantley's definition

- **Formula (arXiv §3.2, eqs. 11–12):** eBIC_γ(ν) = (2/σ) ρ_τ(y − θ̂) + ν log n + 2γ log C(P, ν).
- **Scale term:** σ = (1 − |1 − 2τ|)/2, which equals min(τ, 1 − τ). It is fixed, not estimated; the authors say they chose it empirically.
- **γ and P:** γ = 1 and P = n − k − 1.
- **df:** ν is the number of non-zero elements of D^(k+1) θ̂. There is no + (k + 1). **The paper gives no tolerance.**
- **Code (`get_criteria.R`):** `df <- colSums(abs(D %*% f_trend) > df_tol)` with **`df_tol = 1e-9`**, `scale_param <- 0.5 - abs(0.5 - tau)`, `gamma = 1`, and `nrow(D)` for P. D is unscaled, and `get_Dk(n, 3)` has n − 3 rows (detrendr's k = 3 is the paper's k = 2).

### Brantley's grid

- **The paper recommends no grid.** §3 says only "a grid of values for λ": no count, no range, no dependence on n.
- **The code has two grids, both log-spaced with 15 points:** the package default `exp(seq(0, 14, 1))`, and `n^seq(0, 1.4, length.out = 15)` in the authors' simulation scripts for n = 500 to 4000.

### (i) Does our formula match? Yes.

`qtf_lp_ebic_cycle.R:51, 63–67` has σ = (1 − |1 − 2τ|)/2, 2·loss/σ, df·log n and 2γ·lchoose(m, df) with m = n − 3; γ = 1 is at `config_cycle.R:23`. The audit's "σ fixed, not estimated" and "no + (k + 1)" are Brantley's own definition, not deviations.

**Mismatches, all numerical or procedural:**

| # | Item | Brantley | Ours |
|---|---|---|---|
| 1 | df tolerance | 1e-9, at every n | 1e-6 in the engine (`config_cycle.R:24`); **1e-4 in AQI** (`ADMM_QTF_Individual.R:84`) |
| 2 | LP solver | gurobi, Rglpk or lpSolve (vertex solutions) | PIQP, interior point (`qtf_lp_ebic_cycle.R:37–41`) |
| 3 | λ grid | 15 points, e⁰..e¹⁴ or 1..n^1.4 | 65 points, e⁻⁶..e¹⁰ (engine); 25 points, e⁻⁴..e⁸ (AQI:81) |
| 4 | Failed λ | not specified | dropped (engine); replication discarded (our paper) |
| 5 | Quantile levels | joint fit with a non-crossing constraint | one level at a time, as in their `Sim_Xing.R` |

**Item 1 is the one to settle:** our own two codes use different tolerances, and the existing n = 500 tables may rest on 1e-4. HQ should confirm which.

### (ii) Is an absolute 1e-6 consistent at n = 1000 and 2000? Not as it stands; scale it.

- **Brantley's tolerance is absolute**, 1e-9 at every n up to 4000. That works because a vertex solver returns exact zeros, so the tolerance only removes rounding.
- **Ours is a PIQP surrogate, calibrated at n = 500 only** (`Extreme_admm/README.md:16–17`). An interior-point solution has no exact zeros, so the threshold must sit between solver noise and the smallest real knot.
- **Real knots shrink like n⁻².** For the S signal the knot jumps sum to about 16π²/n². With 10 knots each is about 6e-5 at n = 500, 1.6e-5 at n = 1000 and 4e-6 at n = 2000. The margin over 1e-6 falls from about 60× to about 4×, and vanishes for fits with 40 or more knots.
- **Direction of the error:** rough fits get too small a df, so eBIC leans to smaller λ.
- **Recommendation:** `df_tol = 1e-6 · (500/n)²`, i.e. 2.5e-7 at n = 1000 and 6.25e-8 at n = 2000. This is the rule already coded at `qtf_lp_ebic_cycle.R:22`.
- **Unverified:** at n = 2000 the scaled value is about 60× the PIQP tolerance of 1e-9. The pilot should record df at tol/4, tol and 4·tol for the selected λ; the three counts should agree.

### (iii) Minimal grid

**`lambda_grid = exp(seq(0, 12, by = 0.5))`: 25 log-spaced points, λ from 1 to 162,755, the same at every n.**

- **Follows our paper:** 25 points on a log grid (simulations.tex:19).
- **Follows Brantley:** the lower end is their λ = 1. The upper end covers their n^1.4 at every n: e^8.70, e^9.67 and e^10.64 at n = 500, 1000 and 2000.
- **Headroom:** e¹² is the package's e¹⁰ at n = 500 times 4^1.4, so n = 2000 has the margin the package had at n = 500.
- **Continuity:** the step, 0.5, is that of the earlier interior grid e⁻⁴..e⁸. The two share every point in [e⁰, e⁸], so an n = 500 fit changes only if the old pick was below λ = 1 or at e⁸.
- **Pair it with** the paper's rule (discard a replication when any λ fails) and keep the boundary flag. A wider grid raises the discard count under that rule, which is why I do not recommend e¹⁴.

**Not established:** where eBIC's pick falls at n = 2000. If the pilot shows picks at the top with df > 0, shift to `exp(seq(1, 13, by = 0.5))` rather than add points.

**For ED:** `admm_ncal = TRUE` sets the scaled `df_tol` and the 77-point grid together (`qtf_lp_ebic_cycle.R:21–24`), and `validate_config` requires a top of at least e¹³ or 65 points (`config_cycle.R:45, 51`). Both need an edit to run this spec.
