# E33: a sampler for the air data (simulation and SPod): status from the records

**Author:** ED head, 2026-12-07, for Felipe's question via HQ. Answered from the records only: no compute, H and the chain untouched.

## Short answer

**There is no P2 air fit today.**
- Both of the paper's air results come from the OLD individual sampler (commit 63f2a56) under the prior Gamma(a₀ = n, b₀ = 10⁻²). That kernel mixes poorly on these data.
- The current individual sampler **H with P2 can run both air problems as it stands.** It needs only a **new runner** (new file; H unchanged) that feeds it the air data.
- The one substantive issue is **P2's floor at the real-data size n = 8,640**: ℓ_n ≈ 6.9·10⁵, about 8× the λ the data chose under the old fit. A pilot has to show what that does to the baseline.

## 1. Inventory: what produced the paper's air rows

| | Air simulation | Real data (SPod) |
|---|---|---|
| Paper | `air_simulation.tex`, Table `tab:air_n500` (and its appendix companion) | `data_application.tex` §4.4.1: Figure 3 (`fig:spod_pmala`, PMALA); Figure 5 (`fig:spod_admm`, ADMM) |
| Design and data | Brantley §4.2 peak design: archived Table 2 observations (`experiments/air_simulation/onizuka_laplace_20261023/…/results.rds`, sha256 4e4dd9fc…), n = 500, seeds 1–100 | SPod `d`, 2018-06-15 (`applications/Air Quality/S08_2018-06-15.csv`): 10-s block means, n = 8,640, standardised (`e18_prepare_spod.R`) |
| τ | 0.01, 0.05, 0.10 | 0.01, 0.05, 0.10 |
| Sampler | **Individual PMALA at 63f2a56** (the E-18 pin, `e18_common.R:1`). Capped metric (10⁸), **no line draws**, δ adapted over the whole run (`adapt_all = TRUE`, `e18_common.R:131`), ASIS with q ∈ {10, 20, 40}, data start, λ held during the warm-up | the same, at a₀ = 8,640 |
| Prior | λ ~ **Gamma(a₀ = n = 500, b₀ = 10⁻²)**, chosen by the pre-registered Stage 1′ rule (`results_a0_n/README.md`). σ ~ IG(0.1, 0.1), learned | λ ~ **Gamma(8,640, 10⁻²)**: prior mean 864,000, sd 9,295. σ ~ IG(0.1, 0.1) |
| Chains | 1 per fit; 300 fits (E18-prime-sim) | 2 per level, pooled; 30,000 sweeps with 10,000 burn-in |
| Finished cleanly? | Yes. 300/300 fits, 0 σ guards, acceptance 0.50, median 152 s per fit (`results_a0_n/per_fit.csv`, `pmala_cells.csv`) | Yes; no stalls and 0 guards. All three levels reported (`stage2_prime/spod_decision_by_tau.csv`). |
| Mixing and quality | **Poor.** θ ESS median 5.7 / 6.6 / 6.9 (of 666 thinned draws). Coverage of the 95% bands **0.21 / 0.40 / 0.49**. MSE 0.0232 / 0.0143 / 0.0128 (`pmala_cells.csv`) | **Poor.** θ ESS median about 4.5 per chain. θ split-R̂ median 3.0–4.1, with > 99% of coordinates above 1.1. log-λ R̂ 1.19 at τ = 0.01 (STOP_rhat flagged, then REPORT under the curve-agreement checks). Posterior λ median 82k / 87k / 95k. 37–49 min per chain (`stage2_prime/spod_cell_health.csv`) |

**Conclusion:** both published air results ran to completion, but they are **not converged in θ**. The low simulation coverage is consistent with that.

## 2. Can the current samplers run air with P2?

**H + P2.** This is H (`engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R`, frozen) with the P2 harness settings: truncated Gamma(1, n⁻³), exact draw, floored ASIS, uncapped square-root metric, line draws with the E24 rule, pilot start, λ held during the warm-up, δ frozen, σ ~ IG(0.1, 0.1).
- **The sampler itself:** yes. Nothing in H depends on the data source or on τ. This combination (σ learned, hard floor) is covered by Theorem I / cor:A1L (`harness_priors.R:4`).
- **Blocker 1, a runner (small, code only).** `harness_run.R` draws its data from `simulate_data` (the VS/S designs) and can't read the air data. A new `air_run.R` would:
  - source H exactly as `harness_run.R` does;
  - load the air data the way E-18 does (`e18_common.R` for the sealed archive and its truth; `e18_prepare_spod.R` for SPod);
  - pass the P2 arguments from `harness_priors.R` with the harness settings;
  - write E-18's metrics (MSE, CL, CAA, coverage, ESS).

  This is new files only.
- **Blocker 2, P2's floor at the real n (a decision, not a bug).** ℓ_n = 10⁻⁴·n^{5/2}:
  - n = 500 gives **559**;
  - n = 8,640 gives **6.94·10⁵**. The old SPod fit put λ at 8.2–9.5·10⁴, so under P2 the floor would bind essentially always: λ ≥ 7–8.5× the data-preferred value, i.e. a smoother baseline.

  That is what the theorem's prior does at large n; at n = 4,000, G's posterior already sat entirely below ℓ_n in the E31 selection. Whether the smoother baseline still detects the plumes (thresholds, Figure 3) can only be shown by a pilot.
- **Item 3, extreme τ = 0.01 (efficiency, not exactness).**
  - H's P2 path was tested and run at τ ≥ 0.05. Nothing in the code is τ-specific.
  - The line-draw constant c = 1.1 was calibrated at σ ≈ 0.13–0.15. The E-23 plan requires Theory to recheck c when σ̃ is more than 2× away (`engineering/E23_Rerun/PLAN.md:35`).
  - The air σ̃ at τ = 0.01 is far smaller: about 0.007 in the simulation (noise sd 0.25), and small on the standardised SPod scale too.
  - Expect the frozen count n_dir to differ. This affects mixing speed only; a fixed n_dir is exact for any c.
- **Item 4, cost at n = 8,640 (feasible).**
  - The dense eigendecomposition of DᵀD runs once per fit: O(n³), roughly 0.6 GB per n × n matrix, a few GB peak.
  - Measured P2 per-sweep cost scales about linearly in n (8.5 / 34 / 86 ms at n = 500 / 2,000 / 4,000; PAPER_FACTS §1). That suggests about 0.2 s per sweep at n = 8,640: about 1.7–2 h per 30k-sweep chain, plus the eigendecomposition. The old kernel took 37–49 min.
  - Storing the retained θ (20,000 × 8,640) takes 1.4 GB, so ask for about 16 GB.
  - n_dir under the floor: about 1.1·8640/(6.9·10⁵)^{1/3} ≈ 110 directions.
- **Item 5, σ.** E-18 learned σ ~ IG(0.1, 0.1); H + P2 does the same. No fixed σ₀ is needed: the theorem covering the hard floor allows learned σ.
- **Inputs:** all in the repo. The simulation archive is verified by its sha256 in `e18_common.R:14`; the SPod raw CSV and the preparation script are in the repo.

**E30, the floored joint.** The paper's air fits are **individual**: each level is fitted separately, and the SPod curves cross at 1,097 of 8,640 points. E30 is therefore not needed for parity with the paper.
- It could give non-crossing SPod baselines (J = 3, n = 8,640). That is a separate option, at about 3× the cost or more, and only after E30's validation.

**E32's H reviewer** has reported nothing on extreme τ yet. If it does, it will be added here.

## 3. Recommendation

- **(a) Air simulation: H + P2** through a new `air_run.R`.
  - Same data, seeds, levels and metrics as E-18.
  - 1 chain per fit, as E-18, plus 2 chains on a 10% subset for R̂.
  - Expected: much better θ mixing and coverage than the published 0.21–0.49. The line draws gave 34–46× θ ESS at n ≤ 1,000 in E-21.
- **(b) Real SPod data: H + P2, 4 chains per level, *conditional on the pilot*.** If the floor over-smooths the baseline and the plume thresholds degrade, the nearest workable option is **H with G**:
  - the same kernel (line draws, uncapped metric), with Gamma(1, b₀) and no floor;
  - or with E-18's Gamma(n, 10⁻²) on the H kernel, which keeps today's posterior λ ≈ 9·10⁴ but mixes far better.

  P1 has the same floor as P2, so it doesn't help here.

## 4. Shortest path to a working P2 air sampler

1. **Code (hours, PC):** `engineering/E33_Air_Sampler/air_run.R` and a manifest builder. New files only: H, the harness and the chain are untouched. Parse-check it, then add a J = 1-style parity check against `harness_run.R` on one VS seed: the same seed and settings must give an identical fit.
2. **PC smoke (P9; ≤ 4 cores, ≤ 30 min each, measured):**
   - simulation: τ = 0.01 / 0.05 / 0.10, seed 1, 3,000 sweeps (about 1 min each);
   - SPod: τ = 0.05, the eigendecomposition time and memory, plus 300 sweeps to measure seconds per sweep and the frozen n_dir.
   - This is the first check of P2 at τ = 0.01 and at n = 8,640.
3. **NOTS pilot (for HQ approval, behind the chain and within the cap):**
   - simulation: 3 τ × 2 seeds × 2 chains at full length, 12 tasks, about 0.5 core-h;
   - SPod: 3 τ × 1 chain at full length, 3 tasks, about 6–7 core-h, 16 GB, 5 h wall.
   - About 15 tasks and ≤ 8 core-h in total. The pilot reports mixing (θ / λ ESS, R̂ on the sim pairs), the floor share, and the SPod baseline and thresholds against Figure 3.
4. **Production, after the pilot and HQ's approval:**
   - simulation: 300 fits plus a 30-fit second-chain subset, about 25 core-h;
   - SPod: 3 τ × 4 chains, 12 tasks, about 25 core-h.
