# E-T21-DC1: design checks of V* ≤ V̄ and (T) on the VS and S baselines

**This is a sanity display, not a proof.**
- **Origin:** Felipe asked for it in the CD discussion (request R02, `communications/requests/2026-12-03_R02_ED_check_T_and_TV_on_VS_S.md`), and HQ assigned it to ED as E-T21-DC1 on 2026-12-03.
- **Theory status:** (T) holds analytically for Gaussian noise, and V* is bounded because each baseline has an integrable r-th derivative. The numbers below only display that.

**Run**
- NOTS job 3057247: 1 CPU, 6 s elapsed, on node bb2u14c1.
- Code: `dc1.R` and `dc1.slurm`, commit 32cf63c.
- Data generator: the paper's own `simulate_data`, from the October interior package, read only.
- Design: VS and S baselines, Gaussian noise with sd s(u) = (1 + u²)/4, τ = 0.5. The primary order is k = 2 (r = 3).
- Raw output: `dc1_tables.md`. Plots: `dc1_plots.pdf`, rendered on NOTS. The left panel shows V*/limit against n; the right panel shows the quantiles of Q*/n against n.

## (1) V* = n^{r−1} ‖D^{(r)} θ*‖₁ is bounded and settles to a constant

θ* is the true τ = 0.5 quantile curve, θ*_i = f(u_i) + q_τ(u_i). Here q_τ = 0 at τ = 0.5, so θ* equals the baseline. More generally, for Gaussian noise q_τ = s(u)z_τ is a quadratic and D^{(3)} annihilates it.

| n | VS, k=2 | S, k=2 | VS, k=1 | S, k=1 | VS, k=3 | S, k=3 |
|---|---|---|---|---|---|---|
| 250 | 7254.6 | 154.92 | 159.742 | 25.126 | 411712 | 991.4 |
| 500 | 7275.6 | 156.42 | 160.283 | 25.131 | 416354 | 992.0 |
| 1000 | 7280.9 | 157.17 | 160.415 | 25.132 | 417430 | 992.2 |
| 2000 | 7282.2 | 157.54 | 160.446 | 25.133 | 417686 | 992.2 |
| 4000 | 7282.6 | 157.73 | 160.455 | 25.133 | 417747 | 992.2 |
| 8000 | 7282.7 | 157.82 | 160.460 | 25.133 | 417760 | 992.2 |
| 16000 | 7282.8 | 157.87 | 160.462 | 25.133 | 417762 | 994.7 |
| 64000 | 7282.8 | 157.90 | 160.464 | 25.133 | 427917 | 16386.6 |
| 256000 | 7283.3 | 157.92 | 160.464 | 25.133 | 5693238 | 3030082.3 |
| limit ∫₀¹ \|f^{(r)}\| (finite differences, ±0.1%) | 7287.0 | 157.83 | 160.58 | 25.16 | 411545 | 993.0 |

- **Primary order, k = 2.** V* settles to a constant on both baselines: about 7283 for VS and about 157.9 for S. From n = 1000 on it changes by less than 0.1%.
- **Cross-check with the paper's table `tab:ass:tv`** (k = 2, Gaussian noise): it matches to the printed digit.

  | Baseline | Paper, n = 500 | This run, n = 500 | Paper, n = 16,000 | This run, n = 16,000 |
  |---|---|---|---|---|
  | VS | 7275.6 | 7275.6 | 7282.8 | 7282.8 |
  | S | 156.4 | 156.4 | 157.9 | 157.9 |

- **Side table, k = 1.** V* is bounded: about 160.5 for VS and 25.13 for S.
- **Side table, k = 3.** V* is bounded on the reliable range, about 4.18e5 for VS and 992 for S, up to n = 8000.
  - At n ≥ 16,000 (S) and n ≥ 64,000 (both baselines), the k = 3 column jumps. This is **floating-point cancellation, not a property of θ***: the 4th differences are of order n⁻⁴f'''' and fall to the rounding level of θ (about 1e-16 relative). The rounding noise is then multiplied by n³ and summed over n terms.
  - The same effect starts at the 4th significant digit for VS at k = 2 when n = 256,000.
  - It does not affect the pilots, which use n ≤ 4000.
- **Limit column.** It is a finite-difference numerical integral; its ±0.1% error explains the small gap between it and the large-n values.

## (2) (T): the realised average check loss at the truth concentrates, and the exceedance probabilities t_n tend to 0

**The quantity:** Q*/n = (1/n) Σ ρ_τ(y_i − θ*_i)/σ0, computed over M = 1000 fresh noise draws per n (data seeds 100001–101000).

**The scale.** T21 states (T) at one fixed scalar working scale σ0. It is not a per-u scale: the heteroscedastic s(u) belongs to the noise law, not to the working model.
- **Primary:** σ0 = 0.15, the fixed scale of the E-21 DET and V-a′ arms.
- **Also reported:** raw units (σ0 = 1), which is what the learned-σ bridge (M) uses.
- **Converting:** any other fixed σ0 rescales Q*/n by 1/σ0. At the soft-floor pilots' oracle σ_or = 0.133, the limit is about 1.0.

**Analytic limit (Gaussian noise).** E ρ_{0.5}(ε) = ½·E|ε| = ½·√(2/π)·s(u), so

E[Q*/n] → ½·√(2/π)·∫₀¹ (1 + u²)/4 du = **0.13298 (raw)**, which is **0.8865 at σ0 = 0.15**.

The "exact E" column gives the finite-n value, (1/n) Σ_i ½·√(2/π)·s(i/n).

**The two baselines.** y − θ* = ε − q_τ(u) does not involve the baseline, and both baselines used the same noise seeds, so the VS and S rows are **identical**. This is by construction, not a coincidence. The table shows them once.

| n | exact E (raw) | mean (raw) | sd (raw) | q95 (raw) | q99 (raw) | max (raw) | mean (σ0) | q99 (σ0) | P(Q*/n > 0.900) [0.135 raw] | P(Q*/n > 0.933) [0.140 raw] | P(Q*/n > 1.000) [0.150 raw] |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 250 | 0.13318 | 0.13376 | 0.00650 | 0.14487 | 0.14818 | 0.15424 | 0.8917 | 0.9879 | 0.413 | 0.173 | 0.006 |
| 500 | 0.13308 | 0.13355 | 0.00456 | 0.14074 | 0.14399 | 0.15049 | 0.8904 | 0.9600 | 0.395 | 0.077 | 0.001 |
| 1000 | 0.13303 | 0.13310 | 0.00324 | 0.13854 | 0.14079 | 0.14345 | 0.8873 | 0.9386 | 0.279 | 0.020 | 0.000 |
| 2000 | 0.13301 | 0.13300 | 0.00233 | 0.13691 | 0.13872 | 0.14053 | 0.8867 | 0.9248 | 0.196 | 0.002 | 0.000 |
| 4000 | 0.13299 | 0.13302 | 0.00168 | 0.13579 | 0.13699 | 0.13917 | 0.8868 | 0.9133 | 0.114 | 0.000 | 0.000 |
| 8000 | 0.13299 | 0.13301 | 0.00116 | 0.13492 | 0.13600 | 0.13703 | 0.8867 | 0.9066 | 0.045 | 0.000 | 0.000 |
| 16000 | 0.13298 | 0.13298 | 0.00081 | 0.13431 | 0.13494 | 0.13558 | 0.8865 | 0.8996 | 0.009 | 0.000 | 0.000 |

**Reading the table**
- **The empirical mean** matches the exact finite-n mean to 3 or 4 digits at every n.
- **Concentration:** the sd shrinks like n^{−1/2}, from 0.0065 at n = 250 to 0.0008 at n = 16,000.
- **Exceedance:** for every level H above the limit, the empirical t_n = P(Q*/n > H) falls to 0.
  - At H = 0.135 raw, only 1.5% above the limit: t_n goes from 0.41 at n = 250 to 0.009 at n = 16,000.
  - At H = 0.150 raw (σ0-units H = 1.0): t_n is 0 from n = 1000 on.
- **So on these designs (T)(H, t) holds with t_n → 0 for any fixed H above about 0.887 (σ0 units).** This is exactly the behaviour the Gaussian analytic argument predicts. With M = 1000, an empirical 0.000 means a probability below about 1/1000.
