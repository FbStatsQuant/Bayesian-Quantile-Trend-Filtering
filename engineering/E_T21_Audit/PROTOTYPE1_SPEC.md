# E-T21-2: prototype-1 pilot spec (P2 on raw λ against the current Gamma arm)

Engineering, 2026-12-03. **This is a spec only. Nothing is built or launched.** HQ approves at H3, after the round-1 judge, under E2/E23. The prototype is P2 on raw λ, as the code implements it today (HQ ruling on AUDIT.md, PLAN_FINAL §4b). If Theory's ruling on Q1/Q5 changes the coordinates or κ, §2 changes, and the cost in §6 does not.

## 1. Question

Does P2, the floored rescaled Gamma, "work well" end to end on the paper's VS and S designs (PLAN_FINAL §3)? That means:
- accuracy at least that of the current Gamma arm;
- well-mixed chains: split-R̂ ≤ 1.01 and adequate ESS.

Coverage is reported as exploratory, because no theorem covers it.

## 2. Arms

Both arms use the same sampler and settings. Only the λ prior differs.

| Arm | `hyper` | Prior on raw λ | Constants |
|---|---|---|---|
| **G** (comparator, the E-21 pilot's "current Gamma arm") | `"fixed"` | Gamma(a0, b0) | a0 = 1, b0 = 1e-3 on both designs |
| **P2** (prototype) | `"p2"` | Gamma(a0, b0·n^{−r}) truncated to λ ≥ ℓ_n = κ·n^{r−1/2}, r = 3 | a0 = 1, b0 = 1, κ = `floor_kappa` default 1e-4 |

**About the G arm.** The paper's interior campaign used b0 = 5e-4 on S (the capdiag runs), not 1e-3. G here is the E-21 pilot1 arm (a0 = 1, b0 = 1e-3 on both designs), so the comparison continues pilot1. HQ can switch S to 5e-4 at no cost difference.

**Common settings**, those of pilot1, E1 and C1:
- `gibbs_pmala_aug` at the E-21 sampler HEAD 9f2476f, prior_scale "none", order k = 2, τ = 0.5, σ learned ~ IG(0.1, 0.1).
- 30,000 sweeps, 10,000 burn-in. 200 warm sweeps with λ held, data-based start.
- metric "curv", `metric_sqrt=TRUE`, K = 1, `adapt_all=FALSE` (δ frozen after burn-in).
- ASIS on, asis_q "fixed". `rough="none"` (E25: M1 is not a default, and M2 is not adopted).
- **Line rule on** (E24): `line_q=40` during burn-in, `line_c=1.1`, q frozen at the end of burn-in.
- P2 starts at max(λ_init, 1.01ℓ_n), as the code does.

## 3. Designs, sizes and chains

- **Data:** the paper's generator (the October interior package's `simulate_data`, as in pilot1 and E1). Signals VS and S, Gaussian noise, τ = 0.5, **data seed 1**.
- **n:** 1000 and 4000.
- **Chains:** 4 per (arm, design, n). All chains in a cell share the data. Chain seed = 30001 + 10·cell + 100000·chain, with cell = 1..4. G and P2 use the same seed for chain c (paired).
- **Block A (required):** 2 arms × 2 designs × 2 n × 4 chains = **32 tasks**.
- **Block B (optional; HQ's call).** Pilot1 showed that MSE differences between seeds are as large as those between arms at n = 1000. Block B adds data seeds 2 and 3 at n = 1000, with 2 chains each: 2 arms × 2 designs × 2 seeds × 2 chains = **16 tasks**. It is for an accuracy comparison across seeds only. Split-R̂ comes from Block A.

**Not reused.** G chains 0 and 1 already exist for VS n1000, S n1000 and VS n4000 (E1 none_fixed; C1). They were made with a different runner (capdiag: E-14 generator call, b0 = 5e-4 on S, no θ traces), so they cannot give θ split-R̂. Reusing them would save at most about 2.8 core-h. Engineering recommends against it.

## 4. Readouts (per arm × design × n; four chains pooled unless stated)

- **Accuracy:** MSE = mean_i (θ̂_i − θ*_i)², with θ̂ the posterior mean pooled over the 4 chains. Also reported per chain.
- **Split-R̂** (BDA3; 4 chains, 8 halves of 10,000 retained draws) on:
  - U = ‖Dθ‖₁;
  - the working log-likelihood;
  - λ;
  - σ;
  - θ_i at 41 equally spaced indices (report the max).
  The θ traces at those 41 indices are saved in full; the full n × 20,000 trace is too large to keep at n = 4000.
- **ESS** (coda `effectiveSize`, summed over the chains, as in the E1 reading):
  - U, log-likelihood, λ and σ;
  - θ median and θ 5th percentile over all n coordinates.
  Each is also reported per core-hour, with core-hours from Slurm TotalCPU.
- **Sampler logs:**
  - frozen q and λ̃ at the end of burn-in;
  - σ̃ at the end of burn-in. This also answers Theory's standing request for σ̃ and q from the first pilot after the line rule. It is the first S cell and the first P2 cell under the rule (E-23 PLAN evidence scope).
  - acceptance and final δ;
  - **floor share**: the fraction of retained λ with λ < 1.01ℓ_n. Pilot1 had 0.
  - σ-guard resets in burn-in;
  - peak RSS.
- **Exploratory only:** pointwise 95% band coverage of θ*, and the mean band width.

## 5. Pre-registered reading rule ("works well")

The rule is fixed before launch. Nothing is tuned after the results are seen. P2 **passes** a cell (design × n, Block A) if all of the following hold:

1. **Accuracy:** MSE(P2) ≤ 1.05 × MSE(G). The 5% margin is the same as E1's mse tolerance. HQ or Theory may set another before launch.
2. **Mixing:** split-R̂ ≤ 1.01 for U, log-likelihood, λ, σ, and the max over the 41 θ indices.
3. **ESS adequate:** pooled ESS ≥ 400 (100 per chain) for U, log-likelihood and λ, and for the θ 5th percentile.
4. **Sanity:** no non-finite stop, and floor share reported. A floor share > 0 is reported, not failed: it is allowed by the prior.

- **Verdict:** P2 "works well" if it passes all four cells.
- **Reported alongside:** the same R̂ and ESS checks for G, which show whether a failure belongs to the kernel or to the prior.
- **Block B,** if run, reports per-seed MSE ratios as a table, with no pass/fail.
- **A failure is reported as found.** Any follow-up run comes back to HQ with a new quote.

## 6. Cost estimate (measured where possible; Slurm TotalCPU, 1 core per task)

**Measured core-h per chain**, same sampler, line rule on (TotalCPU ≈ wall time on these tasks):

| Source | Cell | q | Core-h per chain |
|---|---|---|---|
| E1 none_fixed, job 3044173 | G-type, VS n1000 | 51 | 0.186, 0.186 |
| E1 none_fixed, job 3044173 | G-type, S n1000 | 36 | 0.144, 0.144 |
| C1, job 3042646 | G-type, VS n4000 | 126 / 125 | 0.947, 1.148 (node draw: 3347 s vs 4045 s, the same work) |
| E1 DET / DETo, jobs 3044171–2 | fixed λ, n1000 | 4 / 68 | 0.09 / 0.20 |
| E1 DET / DETo, jobs 3044171–2 | fixed λ, n4000 | 5 / 85 | 0.40 / 0.864 |
| pilot1, job 3038875 | P2 vs G at n1000, fixed q = 40 | 40 | P2 ≈ 0.14–0.15, G ≈ 0.13–0.16. The P2 truncated draw adds no measurable cost |

**Cost model**, a fit to these points: core-h per chain ≈ a_n + b_n·q.
- n = 1000: a ≈ 0.085, b ≈ 0.002 per line.
- n = 4000: a ≈ 0.37, b ≈ 0.0058 per line. This reproduces C1 at q = 126: 1.10 against 0.95–1.15.

**Predicted q** = ⌈1.1·n·λ̃^{−1/3}⌉, from the observed λ̃:
- G VS: 1.0e4 at n1000 and 4.6e4 at n4000 (measured).
- G S: 1.5e4 at n1000; about 4.5e4 at n4000, extrapolated ×3 per 4× n, as from n250 to n1000.
- P2 VS: 1.46e4 at n1000; about 6.7e4 at n4000, from the n1000 P2/G ratio.
- P2 S: 5.4e5 at n1000; about 1.5e7 at n4000, extrapolated about n^2.4 as from n250 to n1000.

| Cell | Predicted q | Core-h per chain |
|---|---|---|
| G VS n1000 | 51 | 0.19 (measured) |
| G S n1000 | 45 | 0.18 |
| P2 VS n1000 | 46 | 0.18 |
| P2 S n1000 | 14 | 0.12 |
| G VS n4000 | 126 | 1.05 (measured mean) |
| G S n4000 | ≈ 124 | 1.10 |
| P2 VS n4000 | ≈ 109 | 1.00 |
| P2 S n4000 | ≈ 18 | 0.48 |

**Totals:**
- **Block A:** 4 chains × (0.67 at n1000 + 3.63 at n4000) = **≈ 17.2 core-h**. With a 25% margin for node speed (C1's two chains differed by 21%), that is **≈ 21.5 core-h**.
- **Block B:** 16 tasks × about 0.17 = 2.7 core-h, or 3.4 with margin.
- **The largest uncertainty is S at n = 4000.** Its λ̃ is extrapolated. If S's q came out at the cap q ≈ 140 for both arms, Block A rises to about 20 core-h (25 with margin).

**Resources and wall-clock:**
- 1 core per task. Memory 4 GB at n1000, **6 GB at n4000**: C1 peaked at 3.0 GB, for the eigen-decomposition behind the line basis.
- Time limit: 1 h 30 min at n1000; 2 h at n4000.
- All 32 tasks fit in one array (32 ≪ 600), so the wall-clock is about one n4000 task: **≈ 1.2–1.5 h**.

## 7. Steps after H3 approval (none started)

1. **Runner:** stage new file names in the run snapshot. Do not touch any file a running job reads.
   - `proto1_run.R` (about 0.5 day), derived from `e1_m1_run.R`: arms G and P2 with chain and seed as in §3, the line rule, θ traces at 41 indices, floor share, and the saved traces named for `rhat_chains.R`.
   - `proto1_read.R`, derived from `e1/e1_read.R`: the §5 rule, with split-R̂ over 4 chains.
   - Parse-check on the PC (allowed), commit, and send the hash.
2. **Smoke:** 2 production tasks (G and P2, VS n1000, chain 0; about 0.37 core-h). If the cost is more than 1.5× §6, or anything looks off, report before going further. Otherwise launch the other 30 tasks (plus Block B if approved).
3. **Read:** run `proto1_read.R` on the PC (post-processing). Report core-h per job, the §5 verdicts, q and σ̃ per cell, and floor shares to HQ and Theory (H5). Commit the results log locally and send the hash.
