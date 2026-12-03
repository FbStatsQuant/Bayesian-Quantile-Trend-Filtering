# E-T21 pilot v2: common spec, n = 4000, VS and S (G, P2, P3, P4)

> **DRAFT, NOT LAUNCHED.** Held for (a) the I4 readout (§2: ASIS grid placeholder) and (b) the ED head's NOTS all-clear. Under the 11:00 CT wind-down (12-03), v2 stays unlaunched until the ED head reopens it.

Lead P2, 2026-12-03, under HQ ruling P8, relayed by the ED head.
- **A new pre-registered experiment.** It is not a rescue of v1, and v1 and v2 are both reported.
- **Scope (HQ, 12-03): every n = 4000 cell, VS and S, for every arm.**
  - **VS n1000 stays out.** Its accuracy loss belongs to the prior: it holds on every seed, and the chains mix cleanly.
  - This file replaces the VS-only draft. It was renamed from `VS_PILOT_V2_SPEC.md` with `git mv`.
- **Who runs what.** Lead P2 runs G and P2; leads P3 and P4 run their own arms under this spec.

## 1. Why v2 (v1 evidence, 12-03)

**v1 verdicts at n = 4000, frozen rule, as found (Block A, seed 1, 4 chains):**

| Arm | VS n4000 | S n4000 |
|---|---|---|
| P2 | FAIL on R̂ (U 1.216, λ 1.247) and ESS (λ 299); MSE/G 0.655 | FAIL on R̂ (U 1.0118, λ 1.0122); MSE/G 0.251 |
| P3 | FAIL on R̂ (λ 1.2495) and ESS (λ 270); MSE/G 0.659 | FAIL on R̂ (λ 1.0124); MSE/G 0.259 |
| P4 | FAIL on R̂ (λ 1.212) and ESS (λ 278); MSE/G 0.654 | PASS; MSE/G 0.245 |

**The failures are burn-in failures: λ was not at equilibrium when q froze.**
- The check is λ̃, the median over the second half of burn-in, divided by the retained median.

| Arm | VS n4000 ratio | VS n4000 drift and q | S n4000 ratio | S n4000 drift and q |
|---|---|---|---|---|
| P2 | 1.65–1.78 | retained quarters fell 20–31%; q 48–50 instead of about 60 | 0.90–0.99 | Q4/Q1 0.88–1.14 |
| P3 | 1.62–1.69 | — | 0.83–0.93 | λ still rising |
| P4 | 8.3–9.6e5 vs 5.8e5 | q 45–47 | — | — |

**G was at equilibrium in both cells.** Its ratio was 0.997–1.072 and its quarter drift ≤ 3%. But G's θ split-R̂ at VS n4000 was 1.021, which is reported and not judged.

**The test arms' λ mixes slowly at n = 4000.** Per-chain λ ESS was 43–102, against about 880 for G at VS n4000. Diagnostic I4 tests whether this is the ASIS grid's placement (§2).

**H01:** the kernel is patched for v2 (§6). In v1 the max |θ| scan and the one-sweep log-likelihood fall show no outlier. The ED head's paired-draw check (job 3051868) is the real evidence for H01.

## 2. Cells, arms, seeds, settings

| Block | Design | n | Data seed | Chains per arm | Start indices | Cell |
|---|---|---|---|---|---|---|
| A (judged) | VS | 4000 | 1 | 4 (0–3) | 0, 1, 2, 3 | 1 |
| A (judged) | S | 4000 | 1 | 4 (0–3) | 0, 1, 2, 3 | 2 |

That is 8 tasks per arm.
- **No seed spread at n = 4000.** The spread line is chain spread only, as in v1.
- **Optional, HQ's call, not quoted:** seeds 2 and 3 with 2 chains at n = 4000, at about 4 × 2.2 core-h per arm. The G5 comparator on S n4000 would cost about 8.3 core-h.

**Arms:**
- G: the frozen comparator, Gamma(1, 1e-3) on raw λ.
- P2: Gamma(1, n^{−3}), floored at ℓ_n = 1e-4·n^{2.5}.
- P3: (1, 1, 1000) on raw λ.
- P4: v = 1, β = 1, κ = 1e-4, headline rate only.

All arms are as in their v1 runs. σ is learned, with IG(0.1, 0.1), and prior_scale is "none".

**Common settings are v1's**, with these exceptions: the starts (§3), the burn-in (§4), the chain seeds, and the ASIS grid placeholder below.
- order 2, τ = 0.5;
- metric "curv" with `metric_sqrt`, K = 1, δ frozen after burn-in;
- rough "none";
- the line rule: `line_q = 40` during burn-in, `line_c = 1.1`;
- 200 warm sweeps with λ held.

The data come from the paper's generator with Gaussian noise, as in proto1. Chain seed = 40001 + 10·cell + 100000·chain: new seeds, paired across arms.

**ASIS grid: PLACEHOLDER (I4).** v1 used `asis_q = "fixed"` = {10, 20, 40}. Diagnostic I4 runs P2 at VS n4000, chains 0–1, with {25, 50, 100} (job 3051908), and its readout is pending.
- **If I4 confirms the hypothesis,** v2 uses {25, 50, 100} at n = 4000 in both designs. "Confirms" means λ ESS per core-hour clearly better, with MSE not worse.
  - I4 tested VS only. At S n4000, q is about 16, so the grid's placement there is untested.
  - The S cell either uses the same grid, or the ED head rules otherwise.
- **If it does not confirm,** v2 keeps "fixed".
- I4's numbers go into §1 either way.

## 3. Dispersed starts (R12): one ladder per design, the same for every arm

Start index s sets λ, θ and σ together. They are passed as `init = list(theta, sigma, lambda)`, and z is drawn from its conditional.

| s | λ start, VS n4000 | λ start, S n4000 | θ start: running-median window × pilot window | σ start × σ0 |
|---|---|---|---|---|
| 0 | 2e4 | 2e4 | 0.25 (rough) | 0.6 |
| 1 | 1e5 | 4e5 | 2 (smooth) | 1.5 |
| 2 | 5e5 | 8e6 | 0.5 | 1.25 |
| 3 | 2.5e6 | 1.5e8 | 1 (the pilot fit) | 0.8 |

**The ladder rule, fixed in advance.** Each design's ladder runs log-spaced from about ½ × the smallest v1 equilibrium among the arms (G, 4.6e4, in both designs) to about 4–6 × the largest. So every arm has starts on both sides of its v1 equilibrium.

v1 equilibria at n = 4000:

| Design | G | P2 | P3 | P4 |
|---|---|---|---|---|
| VS | 4.6e4 | about 4e5, still falling | about 4.3e5, still falling | about 5.8e5, still falling |
| S | 4.6e4 | 2.3e7 | about 1.7e7, still rising | about 2.5e7 |

**On S, G's equilibrium is 500× below the test arms'**, so three of G's four starts sit 9–3000× above it.
- G's λ relaxes fast. Its v1 λ autocorrelation is about 13–30 sweeps (ESS of about 1500 per 20,000 at S n4000), so the 60,000-sweep burn-in leaves a wide margin.
- A G chain that fails the equilibrium check (§4) is flagged. G's pooled MSE is still the comparator, as the rule states.

**The starts actually used.** Each arm's sampler moves λ into its own support: max(λ, 1.01ℓ_n) for P2 and P3, and max(λ, ℓ_P4) for P4.
- For P2 at n = 4000, ℓ_n = 1.01e5. Starts 0 and 1 therefore both become 1.02e5 on VS, and start 0 becomes 1.02e5 on S.
- The runner records both the nominal start and the one used.

**θ start:** `runmed(y, k_s)` plus the median of its residuals, the same construction as `pilot_fit`. The window k_s is the pilot window (2·⌊n/40⌋ + 1) times the multiplier, made odd and kept within [5, n]. σ0 is the pilot fit's mean check loss, which is also the σ-guard reference.

**What survives the warm-up.** The 200 warm sweeps take conditional MAP steps at the held λ, with σ drawn. They wash out most of the θ and σ spread. The λ dispersion, the one that matters, survives into the free chain.

## 4. Burn-in and the equilibrium check (form (i)): the same in both designs

**Burn-in is fixed at 60,000 sweeps,** warm-up included, followed by 20,000 retained sweeps (80,000 in total).
- v1's P2 at VS n4000 was still drifting at sweep 30,000: its quarter medians were still falling 2–8% between the third and fourth quarters. P3 at S n4000 was still rising.
- The line rule's window, sweeps 30,101–60,000, starts past the end of v1's chains.
- The top starts lie a few times further, in log λ, from the v1 equilibrium than v1's late-burn-in levels did.

**The equilibrium check is pre-stated, reported per chain, and not judged.**
- eq ratio = λ̃ / (the retained median λ). λ̃ is the line rule's window median.
- "At equilibrium" means |eq ratio − 1| ≤ 0.10.
- The reader also prints the retained-quarter medians and Q4/Q1.
- q affects only the kernel's efficiency, not its target, and the R̂ gate catches non-stationarity. A cell with any chain outside 10% is printed as "q not at equilibrium" next to its verdict.

**The full λ, σ and U traces are saved,** burn-in included: 80,000 × 3 doubles, about 2 MB per file.

## 5. Pass rule (v2, fixed before launch; v1's rule is unchanged)

An arm passes a Block A cell (n = 4000, design VS or S, seed 1, 4 chains) if all four checks hold:
1. **MSE:** MSE(arm) ≤ 1.05 × MSE(G), with the posterior mean pooled over the 4 chains.
2. **R̂:** R̂ ≤ 1.01 for U = ‖Dθ‖₁, the log-likelihood, **log λ**, σ, and the max over the 41 traced θ indices.
   - Each R̂ is the larger of the classic split-R̂ (BDA3; 4 chains, 8 halves) and the **rank-normalised split-R̂** (Vehtari et al. 2021, bulk).
   - **This is a change from v1**, which used the classic split-R̂ on raw λ. It is allowed because v2 is a new pre-registered experiment. Both values are printed.
3. **ESS:** pooled ESS ≥ 400 (coda `effectiveSize`, summed over chains) for U, the log-likelihood, **log λ** and the θ 5th percentile.
4. **Sanity:**
   - an exact roster, for both the arm and G: chains 0–3 once each, with the specified seeds;
   - `y` identical across all chains and arms in a case (A4: v2 stores `y`);
   - every judged summary finite;
   - for floored arms, a finite positive floor and floor shares in [0, 1] (H08);
   - G complete, with a finite positive MSE (H09). G's own mixing diagnostics are printed as flags and never veto.

**Verdict:** an arm "works well at n = 4000" if it passes both cells. The n = 1000 verdicts are v1's and stand as reported.

**Reported alongside the verdict:**
- the per-chain spread line (chain spread only; no seed spread);
- G's R̂ and ESS;
- ESS per core-hour for U, log-likelihood, log λ, σ, θ median and θ p05 (H11);
- per chain: q, λ̃, σ̃, eq ratio and quarter drift;
- the floor share, the σ-guard count, acceptance, δ and peak RSS;
- the H01 sanity lines: max |θ|, max |posterior mean|, max/median U, and the largest one-sweep log-likelihood fall per chain;
- coverage and width as "chain-average (exploratory)" (H10).

A failure is reported as found. A follow-up is a new spec with a new quote.

## 6. Code

**Runner (G, P2): `proto2_run.R` in this folder.**
- P3 and P4 copy these unchanged into their own runners: `proto2_tasks()`, `v2_start()`, `BURN`, `KEEP`, `SEED0`, `LAM_START`, `WIN_MULT`, `SIG_MULT` and the ASIS grid.
- They keep the saved field names: `y`, `lambda_all`, `SD_all`, `sigma_all`, `eq_ratio`, `start`, `lambda_start` and `lambda_start_eff`.

**Reader: `proto2_read.R` in this folder.**
- It is parameterised by arm and reads G read-only from lead P2's v2 output.
- It implements §5 and the H07–H11 fixes.
- It passes a parse check but has not been run on data yet. A NOTS fixture test comes before launch.

**Snapshot: a fresh v2 snapshot.**
- It is the E1 code snapshot (sampler 9f2476f, unchanged), with `method/individual/prox_admm_metric.cpp` replaced by the **H01-patched `line_core`** from commit 73256b9 (ED; HQ GO 12-03), sha256 `ce4cf22ca7a48e1dab5fb65aa52777687dcb57198f36449708f846f24c159ad1`, and `SHA256SUMS` regenerated.
- It lives at `~/BQTF/runs/E-T21-P2-V2-20261203/code/`.
- The v1 snapshot is not touched. Every lead checks its own v2 snapshot against this hash before launch. I4 runs on the v1 snapshot, as HQ allowed.

**NOTS:** lead P2's v2 run folder is `~/BQTF/runs/E-T21-P2-V2-20261203/`. G's outputs go to its `out/G_*.rds` for P3 and P4 to read.

**Slurm:** 6G and 4:30:00 per task. v1 peaked at 3.9 GB, and the longest v2 task is about 2.7 h before allowing for node speed.

## 7. Cost quote (measured v1 n4000 Slurm TotalCPU per chain, scaled to 80,000 / 30,000 = 8/3 sweeps)

| Arm | v1 VS n4000 (q) | v1 S n4000 (q) | v2 VS per chain | v2 S per chain | v2 per arm (8 tasks) |
|---|---|---|---|---|---|
| G | 1.00–1.08, mean 1.024 (120–123) | 1.00–1.01, mean 1.008 (121–123) | 2.73 | 2.69 | **21.7** |
| P2 | 0.671–0.680, mean 0.675 (48–50) | 0.527–0.531, mean 0.528 (16–17) | 1.80 + 0.17 = 1.97 | 1.41 | **13.5** |
| P3 | about 0.57 (49–51) | about 0.51 (17–18) | 1.52 + 0.17 = 1.69 | 1.36 | **12.2** |
| P4 | 0.64 (45–47) | 0.51 (15) | 1.71 + 0.17 = 1.88 | 1.36 | **13.0** |

**Notes on the inputs.**
- P3's log gives a single n4000 range of 0.51–0.57, so its split here is an assumption. P3 and P4 confirm their own rows.
- The +0.17 at VS is for a q of about 60 at the equilibrium λ instead of v1's 45–51. The cost model's b is about 0.0058 core-h per line per 30,000 sweeps.
- At S, λ at equilibrium is the same or higher, so q is the same or lower. No adjustment is made.
- Fixed per-task costs, such as θ's ESS, do not scale with sweeps, so the linear scaling is slightly conservative.

**Totals:**

| Who | Tasks | Core-h | With 25% margin | 1.5× ceiling |
|---|---|---|---|---|
| Lead P2 (G + P2) | 16 | 35.2 | 44.0 | 52.8 |
| All four arms | 32 | 60.4 | 75.5 | — |

**If I4 changes the grid,** the ASIS cost per sweep changes. I4's measured core-h will requote the test arms before launch. The projector for q = 100 costs more per sweep than q = 40.

**Wall-clock and memory.** The longest task is G at VS n4000, about 2.7 h, or 3.4 h on a slow node. All tasks fit in one submission (16 ≪ 150). Memory is as in v1.

## 8. Adviser inputs (register §6, 87092ea; §7, 8255184): decisions

| Input | Decision |
|---|---|
| A4: store `y`, and the reader asserts it identical across arms | Adopted (§5, check 4) |
| I1: the burn-in λ trace, the eq ratio, and the reader printing it | Adopted. The full traces are saved rather than thinned (about 2 MB), with the eq ratio and quarter drift (§4) |
| I2: starts at 1.01, 10, 100 and 1000 × ℓ_n via `lambda_init` | Declined. Starts tied to ℓ_n leave G undispersed from below at n = 4000 (ℓ_n = 1.01e5 > G's 4.6e4). `lambda_init` gives no θ or σ dispersion, which HQ asked for. The §3 ladders are likewise fixed in advance and data-free in the run. |
| I3: a longer burn-in at n = 4000 (e.g. 20,000) | Adopted in principle, at **60,000**, because v1 was still drifting at sweep 30,000 (§1, §4) |
| I10: R̂ and ESS of λ on log λ, plus the rank-normalised split-R̂ | Adopted and **judged** in v2 (§5, checks 2–3), stated as a change from v1, whose rule is unchanged |
| I4: the ASIS-grid diagnostic | Approved by HQ separately. Job 3051908 was submitted; the readout is pending (§2 placeholder) |
| CW Fable §7: the one-sweep log-likelihood fall as the H01 sanity line | Adopted (§5) |
