# E33 NOTS pilot: proposal and pre-registration

**Author:** E33 helper for the ED head, 2026-12-07.
- **Budget.** HQ first pre-approved ≤ 15 tasks / ≤ 8 core-h (GO 12-07). After the smoke, HQ approved in principle up to about 30 core-h, subject to this plan (ED relay 12-07), with these instructions:
  - the simulation arm on several seeds;
  - SPod at τ = 0.05 only, 2 chains per arm;
  - generous wall time for the eigendecomposition;
  - line_c unchanged (Theory T34).
- **Nothing here is submitted; the ED submits.** No R on the NOTS login node: staging is git and copies only, and the reader runs as a batch job.

## 0. Summary

| Block | Tasks | Projected core-h, central | Conservative | Per-task --mem / --time |
|---|---|---|---|---|
| Simulation: 5 seeds × τ {0.01, 0.05, 0.10} × {P2, GN} × 2 chains, 30k/10k, c = 1.1 | 60 | 6.2 | 8.1 | 2G / 01:00:00 |
| T34 arm (simulation only): P2 at **c = 2.2**, τ = 0.01, the same 5 seeds × 2 chains (§3(t)) | 10 | 1.5 | 1.9 | 2G / 01:00:00 |
| SPod τ = 0.05 × {P2, GN} × 2 chains, 30k/10k | 4 | 15.6 | 25.0 | 12G / 10:00:00 |
| Reader (2 jobs) | 2 | ≤ 0.5 | ≤ 1 | 8G / 01:00:00 |
| **Total** | **76** | **≈ 23.8** | **≈ 36.0** | |

- The central projection fits HQ's ~30 core-h. The conservative one does not, because two things are unmeasured on NOTS: its speed relative to this PC, and GN's line-draw count at its equilibrium λ.
- **How the 30 core-h cap is kept with measured costs: two waves.**
  - **Wave 1:** all 70 simulation tasks (including the T34 arm) plus SPod chain 0 of each arm (P2 ch0, GN ch0). Projected 15.5 core-h central, 22.5 conservative.
  - **Wave 2:** SPod chain 1 of each arm. Projected 7.8 central, 12.5 conservative.
  - The ED submits wave 2 only if wave 1's measured SPod core-h, doubled, plus the simulation total stays ≤ 30. Slurm TotalCPU gives the measured figure; the projection error is mostly GN's n_dir and the NOTS speed, and wave 1 measures both.
  - Otherwise the ED asks HQ, with the measured numbers. The wave-1 chain-0 results already answer B1–B6 against the published curve; only R̂ (A1, A3) needs wave 2.
  - Dropping simulation seed 5 saves 1.5 central / 2.0 conservative core-h (14 tasks, both c values), and seeds 4 and 5 together save 3.1 / 4.0. These are secondary levers: the SPod GN chains dominate the uncertainty.
- Never shorten the chains: every task is 30,000 sweeps with 10,000 burn-in.
- Priority (ii), SPod at τ = 0.01 and 0.10, is **not** in this pilot, by HQ's cut. It would add about 12.8 core-h central (21.6 conservative) for 4 P2 chains, or twice that with GN.
- **Not included, per T34:** an SPod run at c = 2.2. It needs a separate HQ OK and costs about +1.6 core-h per chain.
- **The T34 c = 2.2 arm, measured** (PC smoke, seed 1, 3k/1k): n_dir 98 against 49, but only 1.2× the per-sweep cost (0.039 against 0.033 s on the PC). The burn-in is identical to the c = 1.1 chain (same seed; c acts only at the burn-in end). Projected 0.15 core-h per chain central, 0.19 conservative.

## 1. What was built and checked on the PC (12-07)

Every timing in this section ran on the PC (8 cores) at **100% CPU load**: about 16–24 R processes from other agents, never more than 2 of mine. Treat the absolute numbers as loaded-PC numbers.

- **`air_run.R`** (new; H frozen, never edited).
  - **Loading.** Loads H exactly as `harness_run.R` does: evaluation up to `# ---- Main`, `load_prox_cpp`, the H01 kernel assert. Then `harness_priors.R`.
  - **Data, one task per call:**
    - the E-18 simulation from the sealed archive (sha256 checked), with its truth audited against `table2_data_sha256.csv`;
    - or SPod, prepared in-process by `e18_prepare_spod.R` (raw-CSV sha256 checked). The block means are pinned by sha256 `46964e50…`.
  - **Sampler call.** Exactly harness_run.R's `base_args`, σ learned.
    - P2 comes from `harness_priors.R`. **GN = hyper "fixed", a₀ = n, b₀ = 10⁻²** (E-18's published prior).
    - λ⁽⁰⁾ = LAMBDA_MULT[chain + 1]·ℓ_n, the same for both arms.
    - Chain seeds are paired across arms: sim 50001 + 1000·seed + 7·τcode + 10⁵·chain; SPod 70001 + 7·τcode + 10⁵·chain.
  - **Saved per chain:**
    - E-18's metrics: sim MSE, CL, CAA, coverage; for SPod the median and mean curves, fraction below, 90/95/99% thresholds and exceedance index sets;
    - the 41-point θ quantile grid per coordinate, and θ draws thinned (sim every 10th, SPod every 30th);
    - λ, σ, U and log-likelihood traces;
    - ESS, acceptance, frozen n_dir and λ̃, σ̃, the floor share;
    - timing split into eigendecomposition, warm-up, burn-in and sampling, and peak RSS.
  - **Instrumentation.** Timing uses pass-through timers that never touch the RNG. H's eigen cache is filled once before the call.
  - **Safety.** If post-processing fails, the runner still saves the every-30th θ draws and the traces.
- **Parity: PASS** (`results/parity_result.txt`, commit a66de1e). On VS, n = 500, τ = 0.5, P2, chain 0, 600/300, `air_run.R`'s call fed harness_run.R's y and chain seed gives **identical()** θ, λ and σ draws (all sweeps) and the same line_q (22).
- **Simulation smoke** (seed 1, chain 0, 3,000/1,000; `results/smoke_sim_lines.txt`). All 6 finite, no stops, 0 σ guards, acceptance 0.48–0.55.

| τ | Arm | PC s/sweep (sampling) | n_dir | λ̃ / ℓ_n (ℓ_n = 559) | λ median | Floor share | σ̃ | θ ESS (every 30th, max 66) | log-λ ESS | MSE | Coverage |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 0.01 | P2 | 0.033 | 49 | 2.55 | 882 | 0.004 | 0.0052 | 45.7 | 12 | 0.086 | 0.29 |
| 0.01 | GN | 0.021 | 16 | 86.9 | 48,660 | 0 | 0.0070 | 66 | 569 | 0.0104 | 0.42 |
| 0.05 | P2 | 0.037 | 48 | 2.76 | 2,566 | 0 | 0.024 | 66 | 10 | 0.040 | 0.58 |
| 0.05 | GN | 0.019 | 16 | 87.4 | 49,010 | 0 | 0.029 | 66 | 1,413 | 0.0039 | 0.78 |
| 0.10 | P2 | 0.034 | 41 | 4.52 | 3,543 | 0 | 0.044 | 66 | 88 | 0.032 | 0.66 |
| 0.10 | GN | 0.015 | 15 | 88.6 | 49,170 | 0 | 0.051 | 66 | 1,327 | 0.0042 | 0.70 |

  - **GN on H.** Reproduces the published MSE (seed 1: 0.0103 / 0.0033 / 0.0048) with about 10–17× the published θ ESS (3.9 / 6.8 / 6.3). Its λ sits at the prior mean: Gamma(500, 10⁻²) has sd 2,236.
  - **P2.** Short chains, λ still rising (λ̃ below the retained median, log-λ ESS 10–88). MSE is 8–10× GN's. The pilot's simulation block (§3(s)) exists to tell burn-in from where P2 truly lands.
  - **σ̃ is 3–25× below c's calibration σ ≈ 0.13–0.15** (E23 PLAN:35 flag). Theory's T34 ruling (ea3f370a) keeps c = 1.1 everywhere and adds one simulation-only c = 2.2 arm at τ = 0.01 (§3(t)).
- **SPod probes** (n = 8,640, τ = 0.05, chain 0; `results/spod_probe_*.txt`).
  - **Eigendecomposition.** At n = 8,640 it can't run within the PC's 30-min-per-process rule (reference BLAS). Two measurements instead:
    1. **The eigendecomposition itself**, H's own `line_basis(4000, 2, 40)`: 314 s (crossprod 58 s), R heap 0.78 GB, peak RSS 0.88 GB. The n³ / n² extrapolation to 8,640 gives **≈ 53 min and ≈ 3.6 GB on this PC**.
    2. **s/sweep** on the real SPod series through `air_fit`, with H's eigen cache pre-filled by a **timing-only substitute basis** (orthonormal DCT vectors). The per-sweep cost depends on (n, n_dir), not on which fixed directions are used. These draws are not used for anything.

| Probe | Sweeps (burn) | Warm-up s/sweep | Burn-in s/sweep (n_dir 40) | Sampling s/sweep | Frozen n_dir | λ̃ / ℓ_n | σ̃ | P-MALA acc. (post) | δ final | Peak RSS |
|---|---|---|---|---|---|---|---|---|---|---|
| P2 | 260 (230) | 0.43 | 0.52 | 0.77 | 57 | 6.97 | 0.0188 | 0 | 0.11 | 3.4 GB |
| P2 | 700 (500) | 0.63 | 0.67 | 0.87 | 57 | 6.79 | 0.0188 | 0 | 0.0020 | 3.9 GB |
| GN | 700 (500) | 0.52 | 0.53 | 0.73 | 92 | 1.62 | 0.0194 | 0.31 | 0.0020 | 3.7 GB |

  - **Not equilibrium, by design.** After the 200 warm sweeps (λ held at 1.01ℓ_n), θ is the smooth MAP and λ jumps up: P2 to about 7ℓ_n (floor share 0), GN to about 1.6ℓ_n. GN's prior centre is 1.25ℓ_n and the published posterior is about 0.13ℓ_n.
  - **Acceptance.** δ adapts during burn-in: from 0.2 down to 0.002 after 300 adaptive sweeps. P2's P-MALA acceptance is still 0 at 500 sweeps (GN: 0.31). θ still moves through the line draws and ASIS. A4 requires [0.40, 0.60] at the end of the 10,000-sweep burn-in. If P2 fails that at SPod, it is a pilot finding, not a reason to retune.
  - **Memory.** Peak RSS was 3.9 GB with 200 sweeps kept. Expected at full length: R heap ≈ 3.6 GB during the eigendecomposition, plus θ storage of 20,000 × 8,640 = 1.4 GB, plus the burn-end basis rebuild (≈ 1.2 GB transient). That gives **≤ 6 GB**, so ask for **12G**.
- **Whole SPod path** (`test_air_spod_path.R`, substitute basis, 550/250, chains 0 and 1; `results/spod_path_test_lines.txt`).
  - Data preparation, the sampler call, every summary, E-18's SPod metrics and the save all ran without error for both chains: 477–533 s in total, peak RSS 3.7 GB.
  - `air_read.R` then ran its SPod gates on the two chains (25 s), and its simulation, T34 and gate paths on the smoke outputs duplicated as second chains (17 s).
  - These synthetic inputs exercise code paths only; their numbers mean nothing.

## 2. Cost projection to NOTS (one core of a commons node)

- **PC to NOTS factor.**
  - **Reference point.** P2 on NOTS at n = 500 ran at 8.5 ms/sweep over the whole chain (PAPER_FACTS_W20 §1, τ = 0.5, n_dir ≈ 22).
  - **PC fit.** The loaded PC's n = 500 sweeps fit 0.0105 + 0.00053·n_dir s, which gives 0.022 s at n_dir = 22.
  - **Factor.** ≈ **2.6** (central). **2.0** is used as the conservative factor.
- **SPod sweep cost on the PC** (the three probes): ≈ 0.45 + 0.004·n_dir s central, 0.60 + 0.004·n_dir as an envelope over all probe points.
- **n_dir at equilibrium** (rule ⌈1.1·n·λ^{−1/3}⌉):
  - **P2: 108** if the floor binds (λ ≈ ℓ_n = 6.94·10⁵; the expectation in STATUS §2). It would be 57 if λ stayed near 7ℓ_n.
  - **GN: 212** at the published λ ≈ 9·10⁴.
- **Eigendecomposition on NOTS: not measured.**
  - FlexiBLAS-OpenBLAS (single thread) is never slower than the PC's reference BLAS.
  - **Central:** 0.25 h. **Conservative:** the PC's 0.9 h.
  - Per HQ, the SPod wall time is generous so the one-off step can't time out.

| Task | Central s/sweep (NOTS) | 30k sweeps | + eigen, warm-up, load, post | **Central core-h** | Conservative core-h |
|---|---|---|---|---|---|
| SPod P2 (n_dir 108) | 0.34 | 2.83 h | 0.40 h | **3.2** | 5.4 |
| SPod GN (n_dir 212) | 0.50 | 4.16 h | 0.40 h | **4.6** | 7.1 |
| Sim P2 (n_dir ≈ 45) | 0.0135 | 0.11 h | 0.02 h | **0.13** | 0.17 |
| Sim GN (n_dir ≈ 16) | 0.0069 | 0.06 h | 0.02 h | **0.075** | 0.10 |
| Sim P2, T34 c = 2.2 (n_dir ≈ 98) | 0.015 | 0.125 h | 0.02 h | **0.15** | 0.19 |

- **Wall times:**
  - SPod `--time=10:00:00`: 1.4× the conservative GN figure. HQ suggested 6–8 h; 10 h is asked because GN's conservative projection is 7.1 h.
  - Sim `--time=01:00:00`: ≈ 6× conservative.
- **Memory:**
  - SPod `--mem=12G`: 2× the ≤ 6 GB estimate.
  - Sim `--mem=2G`: PC peak 0.27 GB at 3k sweeps, plus 0.08 GB of θ at 30k.
- **Simulation seeds: 5** (data seeds 1–5 of the sealed archive, the same observations E-18 used).
  - It is the smallest number that gives a paired P2/GN MSE ratio per τ with a usable spread: 5 paired ratios, against E-18's per-seed MSE sd of 0.6–0.9 × the mean (results_a0_n/per_fit.csv, Gamma(500, 10⁻²)). Pairing by seed removes most of that spread, and the smoke gap (8–10×) is far above it.
  - It is the largest that keeps the central total near 24 core-h with the T34 arm.
  - 4 seeds is the fallback (§0).

## 3. Pre-registration (fixed before any submission)

All gates are computed by `air_read.R` (committed with this plan). The constants sit at the top of that file and match this section. Changing one after the pilot is a protocol deviation and must be reported as such.

A **cell** is data × τ × prior (× data seed for the simulation; × c for the T34 arm); its chains are the 2 dispersed-start chains (λ⁽⁰⁾ = 1.01ℓ_n and 10ℓ_n, the same values for P2 and GN; chain seeds paired across priors).

### 3(a) Convergence gates (the gates the published fits failed)

Pilot-scale version of the E31 standard (SELECTION_SPEC §6.1: split-R̂ ≤ 1.01 / 1.05, ESS ≥ 400). E31 gated the worst of 41 traced θ coordinates over 4 chains; here there are 2 chains and n = 500 or 8,640 coordinates, so the θ gates use the median and the 90th percentile over **all** coordinates, and the max and the 41-coordinate worst are reported.

| Gate | Quantity | PASS if | Published old fits (for reference) |
|---|---|---|---|
| A1 θ split-R̂ | BDA3 split-R̂ (4 half-chains), every coordinate, on the saved thinned θ draws (sim every 10th, SPod every 30th retained sweep) | median ≤ **1.01** and p90 ≤ **1.05** | SPod: median 3.0–4.1, p90 6.7–10.9, > 99% of coordinates above 1.1 |
| A2 θ bulk ESS | `coda::effectiveSize` per coordinate on the every-30th-sweep draws (E-18's basis, 666 per chain), summed over chains | median ≥ **400** and p05 ≥ **100** | SPod 4.5 per chain; sim median 5.7 / 6.6 / 6.9 per fit |
| A3 log λ | BDA3 split-R̂ of log λ; ESS summed over chains | R̂ ≤ 1.01 and ESS ≥ 400: PASS; R̂ ≤ 1.05 and ESS ≥ 400: PASS-pilot (reported); else FAIL | SPod log-λ R̂ 1.19 at τ = 0.01 |
| A4 sanity | every chain: post-burn-in P-MALA acceptance in [0.40, 0.60]; 0 σ-guard events after burn-in; finite; no stall; no error | all hold | 0 guards, acceptance 0.49–0.50 |

Reported, not gated: split-R̂ and ESS of U = ‖Dθ‖₁, the log-likelihood and σ; θ tail ESS at the 41 traced coordinates; the max θ R̂ and the share above 1.1; λ/ℓ_n; the floor share (retained λ < 1.01ℓ_n); n_dir; λ̃; σ̃; acceptance; s/sweep and peak RSS.

A cell **converged** iff A1–A4 all pass. A cell that fails is reported as unconverged with its numbers; it is not re-run longer, re-tuned or dropped without an HQ ruling.

### 3(b) SPod: "baseline acceptable" and "plumes still detected" under P2

Curves as in E-18 Stage 2′: original scale, center + scale × the **median of the pooled thinned θ draws** of the cell's chains. Residual r = y − curve, y = the 10-s block means (PID counts). Each curve uses its own 95% threshold t95 = the 0.95 quantile of r (type 7), as in Figure 3. References: the **published** PMALA curve (`results_a0_n/spod_curves.csv`, the Figure 3 baseline; t95 = 74.4 at τ = 0.05, rounded to 74 in data_application.tex:41) and the **GN** cell of the same τ.

| Gate | PASS if | Why this threshold |
|---|---|---|
| B1 calibration | \|fraction below − τ\| ≤ 0.005 + 0.15τ (0.0065 / 0.0125 / 0.020 at τ = 0.01 / 0.05 / 0.10) | The published fit's gaps are 0.0006 / 0.009 / 0.016, inside these bounds with margin; the bound is ~4× the iid binomial sd √(τ(1−τ)/n) (0.0011 / 0.0023 / 0.0032), allowing for the strong serial dependence of the series |
| B2 95% threshold | \|t95 / t95_ref − 1\| ≤ 0.15, against the published curve and against GN | ADMM's baseline gives 92 against PMALA's 74 (+24%) and the paper reports both as detecting the plumes; 15% (≈ 11 counts at 74) is tighter than that method gap and small against plume peaks above 400 counts |
| B3 exceedance overlap | Jaccard of the own-t95 exceedance sets ≥ 0.80, against the published set and against GN | The published fit's two chains (same prior) agreed at 0.92–0.95 and E-18's REPORT rule asked ≥ 0.90 between chains; 0.80 allows for a genuinely different prior while keeping 4 in 5 flagged blocks shared |
| B4 baseline distance | RMS(curve − ref) / IQR(y) ≤ 0.10, against published and GN (IQR(y) = 74.7 counts, so ≤ 7.5 counts RMS); the max \|Δ\|/IQR is reported | E-18 required the between-chain RMS gap ≤ 0.05·t95 (≈ 0.05 IQR) for chains of one prior; 2× that for a different prior |
| B5 plumes detected | Plume episodes = runs of published-baseline exceedances (r_pub > t95_pub) merged across gaps ≤ 6 blocks (60 s). ≥ 90% of episodes have ≥ 1 block above the P2 curve's own t95, and **every** episode with peak residual ≥ 200 counts does | The scientific use of Figure 3 is plume detection; small isolated exceedances near the threshold may flip, large plumes must not |
| B6 peak | the largest P2 residual exceeds 400 counts | data_application.tex:41 ("the largest residual peak exceeds 400 counts under either baseline") |

**Decision at τ = 0.05 (priority (i)):** "P2 baseline acceptable and plumes still detected" iff the P2 cell passes 3(a) and B1–B6 against the published curve, and also B2–B4 against GN **when the GN cell passes 3(a)**. If GN does not converge, the GN comparisons are reported but not gated (an unconverged reference cannot fail P2). If P2 fails a B gate the result is **"floor over-smooths for detection"** and goes to HQ, with the STATUS §3 fallback (H with G or GN) as the candidate; no prior is changed by Engineering. At τ = 0.01 and 0.10 (priority (ii)) the same gates are computed and reported against the published curves of those levels.

### 3(c) τ = 0.01 mixing report (reported; no gate)

For every τ = 0.01 chain (`tau01_mixing.csv`): the frozen n_dir and λ̃ (and λ̃/ℓ_n); σ̃ at the end of burn-in against the calibration σ ≈ 0.13–0.15 of line_c = 1.1, with a flag when σ̃ is more than 2× outside that range (E23 PLAN:35); θ ESS (median, every-30th basis) and its ratio to the published old-kernel ESS (sim 5.7 per fit, SPod 4.5 per chain) as the line-draw effect; log-λ ESS; acceptance; s/sweep. c is 1.1 in every arm except the T34 arm (§3(t)); nothing is retuned after the pilot. If mixing at τ = 0.01 is poor (A1 or A2 fails), HQ sends it to Theory.

### 3(s) Simulation: is P2's gap to GN burn-in, or where P2 lands at n = 500? (HQ's main question)

- **Design.** Per τ, the 5 data seeds are paired. Per cell (seed × τ × arm): the 2 chains, the pooled posterior mean and the pooled 95% bands, from the thinned draws.
- **Reported per τ** (`sim_compare.csv`):
  - mean MSE for each arm and the geometric-mean MSE ratio P2/GN over the seeds;
  - mean coverage for each arm;
  - the median λ/ℓ_n for each arm;
  - the number of cells passing 3(a);
  - P2's largest half-chain λ drift and its largest log-λ R̂.
- **"P2 has landed"** at a τ iff every P2 cell has A3 = PASS or PASS-pilot, **and** every P2 chain has |log(median λ, 2nd half of retained / 1st half)| ≤ 0.10.
  - The two chains start on either side of where the smoke went: 1.01ℓ_n and 10ℓ_n against λ̃ ≈ 2.6–4.5ℓ_n. So a common landing point is visible in R̂.
- **Outcome per τ** (exactly one):
  - **S1, burn-in artefact:** P2 has landed and the MSE ratio is ≤ 1.5. P2 is fine on the simulation.
  - **S2, P2 lands rougher than GN:** P2 has landed and the ratio is > 1.5. A real prior effect at extreme τ, which goes to HQ / Theory.
  - **S3, unresolved:** P2 has not landed (a mixing problem at that τ). Reported with the λ traces; no extension without an HQ ruling.
- **Why 1.5.** It is a materiality threshold. The smoke gap is 8–10×, so 1.5× separates "burn-in artefact" from "real gap" with a wide margin, and pairing by seed keeps the ratio's seed noise small. The ratio is reported to 2 decimals whatever the outcome.
- **Also shown in the write-up** (not computed by the reader, not gated): E-18's published GN-old-kernel MSE and coverage on the same seeds (`results_a0_n/per_fit.csv`, b₀ = 10⁻², a₀ = 500) beside GN-on-H. That isolates the kernel effect.

### 3(t) T34: the line constant at τ = 0.01 (simulation only; TD ruling ea3f370a)

- **Arm.** P2 at τ = 0.01 with **c = 2.2**, on the same 5 seeds and the same 2 paired chain seeds as the c = 1.1 P2 arm, so the pairs differ only in c. c is passed per manifest row (`line_c`) to `gibbs_pmala_aug`; H is not edited.
  - Only P2 gets this arm: it is the paper's prior and the one whose λ mixed slowly in the smoke (log-λ ESS 12).
  - GN's τ = 0.01 chains (n_dir ≈ 16, log-λ ESS 569) don't motivate one.
- **Gauges, paired by seed:**
  - θ ESS per core-h: the median over the 500 coordinates of the per-coordinate ESS, on the full retained draws, summed over the 2 chains, divided by the 2 chains' total core-h;
  - log-λ ESS, summed over the 2 chains (also reported per core-h).
- **"c = 2.2 clearly gains"** iff all three hold:
  1. the geometric mean over seeds of the θ-ESS-per-core-h ratio (2.2 / 1.1) is **≥ 1.5**;
  2. that ratio is > 1 in **≥ 4 of 5 seeds**;
  3. the geometric-mean log-λ ESS ratio is **≥ 0.8**, so there is no material loss on λ.
- **Why these margins.**
  - The θ gain is per core-h, so it nets out the extra cost of the doubled n_dir (measured 1.2× per sweep at n = 500): c = 2.2 must gain more θ ESS than it pays for.
  - 1.5× is well beyond the run-to-run noise of coda's ESS at these sizes (roughly 10–20%). A smaller gain would not justify a second constant for one level.
  - The 4-of-5 condition stops one outlying seed from carrying the mean.
- **Reported regardless** (`t34_line_c.csv`): the per-seed ratios, n_dir, MSE and the 3(a) verdicts for both arms.
- **What happens next.** The verdict goes to HQ and Theory. Nothing in the pilot changes with it: the c = 1.1 arms are the pilot's P2 results whatever the T34 outcome.

## 4. Job specification (for the ED; do not submit from here)

- **Code: stage from git.** Pure git + copies; fine on the login node. It writes `code/` from the committed blobs and prints `code/SHA256SUMS`.

  ```bash
  REV=<the commit that holds this PILOT_PLAN.md>
  RUN=$HOME/BQTF/runs/E33-pilot-$(date +%Y%m%d)
  mkdir -p $RUN/logs && cd ~/BQTF/repo && git fetch && git cat-file -e $REV
  bash engineering/E33_Air_Sampler/stage_code.sh ~/BQTF/repo $RUN/code $REV
  for f in pilot_sim_manifest.csv pilot_spod_manifest.csv air_batch.slurm; do git show $REV:engineering/E33_Air_Sampler/$f > $RUN/$f; done
  ```

  The ED checks these in `SHA256SUMS`:
  - H `method/individual/Individual_Sampler_PMALA_Augmented_h.R` = `0f6cc26dc9fca3c14212add11f549c648b6ef587b1543921261fe9cedb58def8`;
  - the H01 kernel `prox_admm_metric.cpp` = `ce4cf22ca7a48e1dab5fb65aa52777687dcb57198f36449708f846f24c159ad1`;
  - `prox_box_metric.cpp` = `e42e541e…`;
  - the air archive `results.rds` = `4e4dd9fc…` and the SPod CSV = `6086e8bd…` (both checked by the script itself);
  - `air_run.R` and `air_read.R` as listed.
- **Manifests** (committed):
  - `pilot_sim_manifest.csv`: 70 rows, all 30000/10000:
    - rows 1–60: `e33p_sim_{P2,GN}_t{01,05,10}_s{1..5}_ch{0,1}`, line_c 1.1;
    - rows 61–70: `e33p_sim_P2c22_t01_s{1..5}_ch{0,1}`, line_c 2.2 (the T34 arm).
  - `pilot_spod_manifest.csv`: 4 rows, all at line_c 1.1. Rows 1 and 3 = chain 0 (P2, GN); rows 2 and 4 = chain 1.
  - `air_run.R` reads the optional `line_c` column and passes it to H's existing `line_c` argument; H is not edited.
- **Slurm** (`air_batch.slurm`): job name `bqtf-e33-air`, 1 CPU, single-threaded BLAS, R/4.5.2. Its defaults are the SPod values (12G, 10:00:00); the simulation overrides them on the sbatch line.

  ```bash
  cd $RUN
  # wave 1
  sbatch --array=1-70 --mem=2G --time=01:00:00 air_batch.slurm pilot_sim_manifest.csv out_sim
  sbatch --array=1,3 air_batch.slurm pilot_spod_manifest.csv out_spod
  # wave 2 (section 0 rule: measured wave-1 SPod core-h x 2 + simulation total <= 30)
  sbatch --array=2,4 air_batch.slurm pilot_spod_manifest.csv out_spod
  ```

- **Output folders:** `$RUN/out_sim/` (≈ 10 MB per chain, ≈ 0.6 GB in all) and `$RUN/out_spod/` (≈ 60 MB per chain). Logs go to `$RUN/logs/`. A task whose `.rds` exists is skipped on resubmission. A failed fit is saved with its error message, never dropped.
- **Reader:** a compute-node job, never the login node. One job per manifest.

  ```bash
  for m in sim spod; do sbatch -p commons -c 1 --mem=8G -t 01:00:00 -J bqtf-e33-read -o logs/read_$m.out --wrap \
    "module purge; module load GCC/14.3.0 R/4.5.2; export R_LIBS_USER=\$HOME/BQTF/ops/Rlib:\$HOME/R/library OPENBLAS_NUM_THREADS=1; \
     Rscript --vanilla code/engineering/E33_Air_Sampler/air_read.R code pilot_${m}_manifest.csv out_$m report_$m"; done
  ```

  It writes `report_*/{chains,cells,spod_compare,sim_compare,t34_line_c,tau01_mixing}.csv` (each as applicable).
- **Collect** to the repo: the report CSVs and the logs. Leave the `.rds` files on NOTS; pull the SPod `.rds` (≈ 240 MB) only if HQ asks for figures.

## 5. Checks before submission and open risks

- **Data pins.** The SPod block-mean sha256 is pinned in `air_run.R` (`46964e50…`, prepared on the PC under R 4.6.1).
  - The block means are sums and divisions of the raw readings, so NOTS (R 4.5.2) should reproduce them bit for bit.
  - If it doesn't, the task stops within its first minute, before the eigendecomposition, with the mismatch in its log. That is cheap; report it.
- **P-MALA acceptance at SPod under P2** was 0 for the first 500 sweeps (δ still adapting). Gate A4 will show whether 10,000 burn-in sweeps suffice.
- **σ̃ ≪ 0.13.** σ̃ is 0.005–0.05 in the simulation and ≈ 0.019 on standardised SPod. T34 handles it (§3(t)); there is no other change to c.
- **The NOTS eigendecomposition time is unmeasured.** It is covered by the 10 h wall time and the wave rule.
- **H's line basis keeps the full n × n eigenvector matrix** (0.6 GB at n = 8,640) for the life of the process. That is included in the 12G.


## Amendment 1 (HQ ruling 12-07, before any output was opened): the SPod read without wave 2 (dry-run finding F4)

1. **Wave 2 is not declined silently.** If the measured wave-1 cost breaks the ≤ 30 core-h rule, the ED takes the numbers to HQ. HQ expects to approve the extra cost so that SPod gets R̂; the SPod prior question must not rest on one chain per arm.
2. **If wave 2 is nevertheless not run:**
   - the SPod read is B1–B6 against the published curve and against GN;
   - A4 (sanity) is reported over the chains present, with n_ok / n_planned;
   - A1–A3 (between-chain R̂ and ESS) are marked **"not evaluable (wave 2 not run)"**;
   - **no convergence claim** is made for SPod.

   The SPod outcome is then labelled **PROVISIONAL**. It cannot decide the SPod prior on its own, and it goes to Felipe with that label.

**Reader fixes F1–F3** (`air_read.R`, the same commit as this amendment). None changes a gate threshold:
- **F1:** the T34 comparison uses only seeds with a complete pair. Fewer than 4 complete seeds gives "not computable", with the incomplete seeds listed.
- **F2:** the final print no longer fails when the cells have no between-chain columns (chain 0 only).
- **F3:** the `_GN` comparisons gate P2 only when GN converged, as §3(b) says. Before the fix, an unconverged GN could fail P2.

The dry run (`read_dryrun/`) was re-run on all three synthetic scenarios after the fix:
- every read exits 0;
- `main`: P2 `B_all` = FALSE (planted failure caught);
- `alt`: P2 `B_all` = TRUE with GN unconverged (F3 fixed);
- `wave1` (chain 0 only): the SPod read completes, and T34 drops the incomplete seed and decides on 4 complete seeds.
