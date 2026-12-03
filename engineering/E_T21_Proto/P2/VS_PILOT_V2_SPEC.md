# E-T21 VS pilot v2: common spec (G, P2, P3, P4)

Lead P2, 2026-12-03, under HQ ruling P8 (relayed by the ED head). **This is a new pre-registered experiment, not a rescue of v1.** Both v1 and v2 are reported. Nothing is launched until the ED head forwards this spec to P3 and P4 and confirms. Per the ED head, the launch is also held until diagnostic I4 (ASIS grid) reads out; I4's result goes into §1, and into §2 if it changes the grid. Lead P2 runs G and P2. Leads P3 and P4 run their own arms under this spec.

## 1. Why v2 (v1 evidence, P2 lead read of 12-03, reader `proto1_read_p2.R` at 9d15e3e)

- **v1 verdict, frozen rule, as found:** P2 passes 1 of 4 Block A cells.
  - S n1000: PASS (MSE ratio 0.511).
  - S n4000: FAIL on R̂ (U 1.0118, λ 1.0122). MSE ratio 0.251.
  - VS n1000: FAIL on MSE (ratio 1.125; seeds 2 and 3: 1.022 and 1.043).
  - VS n4000: FAIL on R̂ (U 1.216, λ 1.247) and ESS (λ 299). MSE ratio 0.655.
- **The VS n4000 failure is a burn-in failure.** P2's λ never reached equilibrium in v1:
  - λ̃ at the end of burn-in (median over sweeps 5,101–10,000) was 7.2–7.9e5. The retained median was 4.2–4.8e5, a ratio of 1.65–1.78.
  - λ kept falling through the whole retained window. Medians of the four 5,000-sweep quarters fell by 20–31% from the first to the last quarter (for example 5.6e5 → 3.8e5 in chain 1).
  - q therefore froze at 48–50. The line rule at the retained λ gives about 58–61.
- **G was at equilibrium in every v1 cell.** Burn-in-to-retained ratio 0.95–1.07, and quarter drift ≤ 5% at VS. But G's θ split-R̂ at VS n4000 was 1.021 (index 3600). It is reported here, not judged.
- **No line_core outlier (H01 scan):** the largest |θ| in any traced draw is ≤ 4.15 against max |truth| 4.00 on VS, and ≤ 1.29 against 1.00 on S.

## 2. Cells, arms and seeds

| Block | Design | n | Data seed | Chains per arm | Start indices | Cells |
|---|---|---|---|---|---|---|
| A (judged) | VS | 1000 | 1 | 4 (0–3) | 0, 1, 2, 3 | 1 |
| A (judged) | VS | 4000 | 1 | 4 (0–3) | 0, 1, 2, 3 | 2 |
| B (reported) | VS | 1000 | 2 | 2 (0–1) | 0, 3 | 3 |
| B (reported) | VS | 1000 | 3 | 2 (0–1) | 0, 3 | 4 |

That is 12 tasks per arm. Block B is kept because the v1 VS n1000 MSE verdict sat between seeds (ratios 1.022–1.125). The seed spread is what tells a real loss from noise there.

**Arms.**

| Arm | Prior | Run by |
|---|---|---|
| G (frozen comparator) | Gamma(1, 1e-3) on raw λ, `hyper = "fixed"` | lead P2 |
| P2 | Gamma(1, n^{−3}) truncated to λ ≥ ℓ_n = 1e-4·n^{2.5} | lead P2 |
| P3 | as in its proto run: (a, α, β) = (1, 1, 1000), raw λ | lead P3 |
| P4 | as in its proto run: v = 1, β = 1, κ = 1e-4, headline only | lead P4 |

- **Common settings:** σ learned with IG(0.1, 0.1); prior_scale "none"; everything else as in proto1 (PROTOTYPE1_SPEC §2):
  - order 2, τ = 0.5;
  - metric "curv", `metric_sqrt`;
  - K = 1, δ frozen after burn-in;
  - ASIS on with asis_q "fixed"; rough "none";
  - line rule `line_q = 40` in burn-in, `line_c = 1.1`;
  - 200 warm sweeps with λ held.
- **Data:** the paper's generator, Gaussian noise, the same call as proto1.
- **Chain seed** = 40001 + 10·cell + 100000·chain: new seeds, paired across arms.

## 3. Dispersed starts (R12), the same nominal start for every arm

Start index s sets λ, θ and σ together. They are passed as `init = list(theta, sigma, lambda)`, and z is drawn from its conditional.

| s | λ start, n = 1000 | λ start, n = 4000 | θ start: running median, window × pilot window | σ start × σ0 |
|---|---|---|---|---|
| 0 | 2e3 | 2e4 | 0.25 (rough) | 0.6 |
| 1 | 8e3 | 1e5 | 2 (smooth) | 1.5 |
| 2 | 3e4 | 5e5 | 0.5 | 1.25 |
| 3 | 1.2e5 | 2.5e6 | 1 (the pilot fit) | 0.8 |

- **θ start:** `runmed(y, k_s)` plus the median of its residuals, which is the same construction as `pilot_fit`. The window k_s is the pilot window (2·⌊n/40⌋ + 1) times the multiplier, made odd and kept within [5, n]. σ0 is the pilot fit's mean check loss, which is also the sampler's σ-guard reference.
- **Why these λ values.** The ladder brackets every v1 equilibrium from both sides:
  - n = 1000: G 1.0e4, P2 1.45e4, P4 about 2.1e4;
  - n = 4000: G 4.6e4, P2 about 4e5 (still falling).

  The steps are about ×4–5, so the range is about 60× at n = 1000 and 125× at n = 4000. The top start is about 6–8× above the largest v1 equilibrium. Higher starts would test near-polynomial states that no default start reaches.
- **Support.** Each arm's sampler moves λ into its own support (P2: max(λ, 1.01ℓ_n); P3 likewise; P4: max(λ, ℓ_P4)).
  - P2 at n = 4000: starts 0 and 1 both become 1.02e5. Those chains still differ in θ, σ and seed.
  - P2 at n = 1000: start 0 becomes 3194.

  The runner records the nominal start and the start actually used (`lambda_start`, `lambda_start_eff`).
- **The warm-up washes out most of the θ and σ spread.** The 200 warm sweeps are conditional MAP steps at the held λ, with σ drawn. Only the λ dispersion persists into the free chain, and λ is the variable that failed in v1.

## 4. Burn-in and the equilibrium check (form (i))

- **Fixed burn-in, warm-up included, then 20,000 retained sweeps:**

  | n | Burn-in sweeps | Total sweeps |
  |---|---|---|
  | 1000 | 20,000 | 40,000 |
  | 4000 | 60,000 | 80,000 |

  - At n = 4000, v1 P2 was still drifting at sweep 30,000. Its quarter medians were still falling by 2–8% between the third and fourth quarters. v2's top start, 2.5e6, lies about 3× further above the v1 equilibrium in log λ than v1's late-burn-in level of 7.5e5. 20,000 sweeps would be too short. 60,000 gives the line rule a window (sweeps 30,101–60,000) that starts beyond the end of v1's chains.
  - At n = 1000, v1 showed no drift for any arm (ratios 0.95–1.06), and 20,000 doubles v1's burn-in for the dispersed starts.
- **Equilibrium check, pre-stated and reported per chain.**
  - eq ratio = λ̃ / (median of the retained λ). λ̃ is the line rule's own window: the median over the second half of the post-warm burn-in.
  - "At equilibrium" means |eq ratio − 1| ≤ 0.10.
  - The reader also prints the retained median in each of the four quarters, and Q4/Q1.
  - **The check is reported, not judged.** q changes only the kernel's efficiency, not its target. Non-stationarity in the retained draws is caught by the R̂ gate. A cell with any chain outside 10% is printed as "q not at equilibrium" next to its verdict.
- **Full λ, σ and U traces, burn-in included,** are saved in every result file (80,000 × 3 doubles at n = 4000, about 2 MB). Thinning is not needed.

## 5. Pass rule (v2, fixed before launch; v1's rule is unchanged)

An arm passes a Block A cell (VS, n, seed 1, 4 chains) if all of the following hold:

1. **Accuracy:** MSE(arm) ≤ 1.05 × MSE(G), using the posterior mean pooled over the 4 chains.
2. **Mixing:** R̂ ≤ 1.01 for U = ‖Dθ‖₁, log-likelihood, **log λ**, σ, and the max over the 41 traced θ indices.
   - Each R̂ here is the larger of the classic split-R̂ (BDA3; 4 chains, 8 halves) and the rank-normalised split-R̂ (Vehtari et al. 2021, the bulk version).
   - **This differs from v1**, which used the classic split-R̂ on raw λ. It is allowed because v2 is a new pre-registered experiment. Both R̂ values are printed.
3. **ESS:** pooled ESS ≥ 400 (coda `effectiveSize`, summed over chains) for U, log-likelihood, **log λ**, and the θ 5th percentile.
4. **Sanity:**
   - an exact roster: chains 0–3 once each, with the specified seeds, for the arm and for G;
   - `y` identical across all chains and arms in a case (A4: v2 stores `y`);
   - every judged summary finite;
   - for floored arms, a finite positive floor and floor shares in [0, 1] (H08);
   - G complete with a finite positive MSE (H09). G's own mixing diagnostics are printed as flags; they do not veto.
- **Verdict:** an arm "works well on VS" if it passes both VS Block A cells. The S verdicts are v1's and stand as reported.
- **Reported alongside** (Block B and descriptive):
  - the HQ spread line per cell. At n = 1000: the MSE ratio for seeds 1, 2 and 3, with their mean and range. At n = 4000: the per-chain range, marked "chain spread only; no seed spread".
  - G's R̂ and ESS;
  - ESS per core-hour for U, log-likelihood, log λ, σ, θ median and θ p05 (H11);
  - q, λ̃, σ̃, eq ratio and quarter drift per chain;
  - floor share, σ-guard count, acceptance, δ, peak RSS;
  - the H01 scan: max |θ|, max |posterior mean| and max/median U;
  - coverage and width, labelled "chain-average (exploratory)" (H10).
- **A failure is reported as found.** A follow-up is a new spec with a new quote.

## 6. Code

| Item | Content |
|---|---|
| Runner (G, P2) | `proto2_run.R` (this folder). P3 and P4 copy `proto2_tasks()`, `v2_start()`, `BURN`, `KEEP`, `SEED0`, `LAM_START`, `WIN_MULT` and `SIG_MULT` unchanged into their own runners. They keep the saved field names, including `y`, `lambda_all`, `SD_all`, `sigma_all`, `eq_ratio`, `start`, `lambda_start` and `lambda_start_eff`. |
| Reader | `proto2_read.R` (this folder), parameterised by arm, reading G from lead P2's v2 output read-only. It implements §5 and the H07–H11 fixes. It passes a parse check and is not yet run on any data. A fixture test on NOTS runs before launch. |
| Snapshot | A **fresh v2 snapshot**: the E1 code snapshot (sampler 9f2476f, unchanged) with `method/individual/prox_admm_metric.cpp` replaced by the **H01-patched `line_core`** from commit 73256b9 (ED; HQ GO 12-03), sha256 `ce4cf22ca7a48e1dab5fb65aa52777687dcb57198f36449708f846f24c159ad1`, and `SHA256SUMS` regenerated. It lives at `~/BQTF/runs/E-T21-P2-V2-20261203/code/`. The v1 snapshot is not touched. Every lead checks its v2 snapshot against this hash before launch. I4 runs on the v1 snapshot, as HQ allowed. |
| NOTS | Lead P2's v2 run folder `~/BQTF/runs/E-T21-P2-V2-20261203/`. G outputs go to its `out/G_*.rds` for P3 and P4 to read. |
| Slurm | n = 1000: 4G, 1:30:00. n = 4000: 6G, 4:00:00. |

## 7. Cost quote (from v1 measured Slurm TotalCPU, scaled by the sweep count)

v1 per chain, 30,000 sweeps:

| Arm | n = 1000 | n = 4000 |
|---|---|---|
| G | 0.139–0.141 core-h (0.165 on a slower node) | 1.00–1.08 core-h (q 120–123) |
| P2 | 0.134–0.135 core-h (0.159 on the slower node) | 0.671–0.680 core-h (q 48–50) |

v2 scales by total sweeps: ×4/3 at n = 1000 and ×8/3 at n = 4000. P2 at n = 4000 also gets about +0.2 core-h for a q of about 60 at the equilibrium λ (cost model b ≈ 0.0058 core-h per line per 30,000 sweeps).

| Arm | Block A n1000 (4) | Block A n4000 (4) | Block B (4) | Total |
|---|---|---|---|---|
| G | 4 × 0.19 = 0.76 | 4 × 2.75 = 11.0 | 4 × 0.21 = 0.84 | **12.6** |
| P2 | 4 × 0.18 = 0.72 | 4 × 2.0 = 8.0 | 4 × 0.20 = 0.80 | **9.5** |

- **Lead P2:** 24 tasks, about **22.1 core-h**, or **27.6 with a 25% margin**. At 1.5× that is 33 core-h.
- **P3 and P4:** each of their arms should be about 9.5–12.6 core-h, between the P2 and G rows. Their leads quote from their own v1 timings.
- **Wall-clock:** about 2.8 h. The longest task is G at n = 4000, and all tasks fit in one submission (24 ≪ 150).
- **Memory:** v1 peaked at 3.9 GB at n = 4000. The extra traces add about 2 MB.

## 8. Adviser inputs (register §6, 87092ea): decisions

| Input | Decision |
|---|---|
| A4: store `y`, and the reader asserts it is identical across arms | Adopted (§5(4)) |
| I1: burn-in λ trace and eq ratio, printed by the reader | Adopted: the full traces (not thinned; about 2 MB) plus the eq ratio and quarter drift (§4) |
| I2: starts at 1.01, 10, 100 and 1000 × ℓ_n via `lambda_init` | Declined, for three reasons. (a) At n = 4000 every start would sit above G's equilibrium (4.6e4 < ℓ_n = 1.01e5), so G's chains would not be dispersed from both sides. (b) 1000ℓ_n = 1e8 is about 250× above any v1 equilibrium. (c) HQ asked for θ and σ dispersion too, which `lambda_init` cannot give. The §3 ladder is likewise fixed in advance and data-free in the run. |
| I3: a longer burn-in at n = 4000 (for example 20,000) | Adopted in principle, but at **60,000**. v1 P2 was still drifting at sweep 30,000 (§1, §4). |
| I10: R̂ and ESS of λ on log λ, plus the rank-normalised split-R̂ | Adopted, and **judged** in v2 (§5(2–3)). Stated as a change from v1, whose rule is unchanged. |
| I4: ASIS-grid side pilot | Not included; it is with HQ (ED head). |
