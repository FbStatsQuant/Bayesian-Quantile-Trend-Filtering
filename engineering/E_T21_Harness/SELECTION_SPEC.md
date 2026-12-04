# E31 prior-selection experiment: design (v1.3 FROZEN, 12-04: v1.2 + HQ's pre-run amendment of the §5 band-validation tolerance, after 4 Sol checks; §6 unchanged since 0e716ec)

**Author and date:** ED head, 2026-12-04.

**Status:** v0 (5cc5093) was reviewed by Sol (GPT-6.1 Sol, high), who returned "ready after fixes", with 3 blocking and 4 should-fix findings. v1 addresses all seven; the trace is in §10.

**Nothing has been built or run.** HQ decides the open items in §8 (P8).

**Inputs:**
- the smoke readout (`results/smoke_3080030/SMOKE_READ.md`, job 3080030);
- HQ's notes of 12-04: P1 runs only where it can differ from G; coverage and MCIW are co-primary with MSE; G's rate follows the paper;
- HQ / Felipe, 12-04: learned σ first, for every arm;
- E32: P5 and P6 may learn σ, after their σ-learned exactness tests pass.

## 1. Goal

Pick the "running horse" among the λ priors P1–P6, using G as the comparator. Each prior is compared with G on:
- error (MSE);
- calibration (pointwise coverage and the mean credible-interval width, MCIW);
- convergence and cost.

**Scope:**
- **Ranking:** the paper's Gaussian interior designs (VS and S, with Normal noise s(u)).
- **Veto (§6.7):** Beta and mixed-normal noise at τ = 0.5, n = 2000, on VS and S (HQ, 12-04). These designs are not ranked. They can only veto an arm that the Gaussian designs would recommend.
- RESULT.md states this scope. "No acceptable winner" is an allowed outcome.

## 2. Arms (σ learned, IG(0.1, 0.1), for every arm)

| Arm | Prior on λ | Role |
|---|---|---|
| **G** | Gamma(1, b) with b = 5e-4 on S and 1e-3 on VS (the paper's rates) | **The comparator for every ratio, P1 included.** |
| G3 | Gamma(1, 1e-3) on S | Secondary: the frozen smoke comparator on S. On S it is also the base that defines P1 (§4). On VS it is identical to G, so it is not run there. |
| P1 | Gamma(1, 1e-3) truncated at ℓ_n | Conditional; see §4. |
| P2 | Gamma(1, n⁻³) truncated at ℓ_n | Candidate. |
| P3 | two-level Gamma (1, 1, 1000), joint-law floor | Candidate. |
| P4 | capped Gamma on K, v = 1, β = 1, κ = 1e-4 | Candidate. |
| P5 | Gamma(a_n, a_n / (2ℓ_n)), a_n = n log(en) | Candidate. Learned σ only if FS-03s (E32) passes; otherwise fixed σ at σ_or, labelled "fixed-σ fallback". |
| P6 | ramp-Pareto, knee 2ℓ_n, α = 1 | Candidate. Learned σ only if Lead B's round-2 test 15C (E32) passes; otherwise the same fallback as P5. |

**No fixed-σ arms:** there are no matched fixed-σ arms (HQ, 12-04). Fixed σ returns only as a fallback for an arm that misbehaves (it does not converge, or shows a σ–λ pathology), and then only after HQ approves.

**Common settings:** the same as the smoke, i.e. `harness_run.R`.
- prior_scale "none", k = 2, square-root metric, collapsed line draws with the E24 rule, ASIS, δ frozen;
- rough "none" for G, P1–P4, and "m1" for P5 and P6;
- 30,000 sweeps with 10,000 burn-in, and 200 warm sweeps;
- 4 chains with dispersed λ starts (LAMBDA_MULT 1.01, 10, 100 and 1000 times ℓ_n), and chain seeds paired across arms.

## 3. Designs: one stage, all arms, tails included (Sol: no elimination at the median)

| Block | Designs | Count |
|---|---|---|
| Median | τ = 0.5 × n ∈ {500, 2000, 4000} × {VS, S} | 6 |
| Tails | τ ∈ {0.05, 0.25} × n ∈ {500, 2000} × {VS, S} | 8 |
| Veto (not ranked; §6.7) | noise ∈ {Beta, Mixed} × τ = 0.5 × n = 2000 × {VS, S} | 4 |

The 14 Normal-noise designs are the ranking designs. The 4 veto designs use the paper's generator `simulate_data` with noise ids "Beta" (Beta(1, 11 − 10u)) and "Mixed", and the same seeds, chains and sweeps. σ is learned in every arm.

- **Data seeds:** 8 per design (101–108), fresh and paired across arms.
- **Why n = 1000 is out:** it is dropped in favour of the tail block, on Sol's advice. Dropping it saves about 75 core-h.
- **Why n = 4000 is kept:** it is where G's posterior sits entirely below ℓ_n (Lead A's G-floor read).
- **Finalist top-up:** this is the only later stage, and it is pre-registered in §6.5.

## 4. P1 (HQ, 12-04; Sol's labelling)

- **The rule:**
  - P1's posterior is G3's posterior restricted to λ ≥ ℓ_n.
  - Where G3's retained λ draws have no share below ℓ_n in any of the 4 chains of a seed, P1 is not run.
  - Its row is filled from G3 and labelled **"G3 proxy; no observed activity"**.
  - P1 is run, in a second batch after G3's, only in the (design, seed) units where some share is above 0.
- **What zero activity is reported with**, per unit, since zero observed activity is not proof of zero excluded mass:
  - the minimum of λ/ℓ_n over all retained draws;
  - the shares below 1.01ℓ_n and below 1.5ℓ_n;
  - a 95% upper bound on the excluded mass of 3 / ESS(1{λ < 1.5ℓ_n}), where that ESS is computed by batch means on the indicator; it falls back to 3 / ESS_λ if the indicator is constant.
- **Where P1 is run**, it is also compared with G3's draws conditioned on λ ≥ ℓ_n. This is a cheap consistency check.
- **Scoring:** P1 is scored against G, like every arm; G3 is secondary.

## 5. Metrics (per arm × design, paired by seed)

**Co-primary (HQ, 12-04):**
1. **MSE ratio to G:** the geometric mean over seeds, with a 95% paired t interval on the log ratio.
2. **Coverage of the pooled 95% pointwise band:** the mean over coordinates, averaged over seeds, with a seed-level 95% t interval.
3. **MCIW ratio to G:** the geometric mean over seeds, with a 95% paired t interval on the log ratio.

**Pooled bands (Sol):** a band computed from the pooled draws of the 4 chains.
- **What each chain saves:** its marginal quantiles of θ_i at a fixed tail grid, probs 0.0025, 0.005, …, 0.05 and 0.95, …, 0.9975 (20 + 20 values, plus the median). That is about 1.3 MB per task at n = 4000. Saving all draws would take about 640 MB per task.
- **How the reader pools them:** the pooled endpoints are the 0.025 and 0.975 quantiles of the equal-weight mixture of the 4 chains' CDFs. Each chain's CDF is interpolated linearly in its grid; the mixture is inverted by root-finding.
- **Validation, frozen before selection:**
  - On seed 101 of every design, each chain also saves its θ draws thinned by 20 (1,000 per chain).
  - The grid-pooled band is checked against the band from the pooled thinned draws.
  - Tolerance (v1.3, HQ 12-04, amended before any selection data existed): |Δcoverage| ≤ max(0.005, 3·SE_ref) and |ΔMCIW| / MCIW ≤ 1%, in every validation cell.
  - **How SE_ref is computed (chain-stratified block bootstrap; Sol, two checks):**
    - The reference is the 4 chains × 1,000 thinned draws (thinned by 20 from 20,000 retained).
    - In each replicate, each chain's draws are resampled as blocks of consecutive draws, with replacement and within that chain.
    - The pooled 4,000-draw type-7 band is rebuilt, and its coverage recomputed at **every** coordinate.
    - There are 200 replicates per block length. The block lengths are 25, 50 and 100 thinned draws, i.e. 500, 1,000 and 2,000 sweeps.
    - SE_ref is the **largest** of the three SDs. All three are reported, as the block-length sensitivity check.
    - The computation is exact and done by counting. Coordinate by coordinate, the type-7 quantile is placed by counting the draws at or below the truth; the two order statistics are computed only where the count sits on the interpolation index.
    - The reader checks that the counting identity reproduces the directly computed reference coverage.
    - The lower endpoint uses the count at or below the truth, and the upper endpoint the count strictly below it, so ties with the truth are exact.
  - **Thinning stability:**
    - On every validation cell with n = 500, each chain also saves its θ draws thinned by 5, i.e. 4,000 per chain. This **long reference is required**: a missing one fails the check.
    - The 4,000-draw reference must satisfy |coverage_ref − coverage_long| ≤ max(0.005, 3·SE_ref).
    - A failure flags the validation, and the selection waits for HQ.
    - The two references come from the same chains over the same duration. So this checks thinning stability, **not** mixing bias. Mixing adequacy is the job of the §6.1 gate (split-R̂, bulk ESS and tail ESS).
  - The bootstrap seeds are a stable keyed hash of the unit's key.
  - SE_ref, the applied tolerance and the long-reference coverage are reported for every validation cell.
  - **Every** validation-seed cell must produce a validation row. A missing one, from incomplete chains or absent draws, means the validation is not done, and the selection waits for HQ.
  - If the tolerance fails, coverage comes from the thinned draws on the validation seed only, and the selection waits for HQ.
- **The old chain-average band** is kept as a secondary column, so that the smoke can be compared.

**Secondary:**
- split-R̂ (BDA3) for log λ, U, log-likelihood, σ and the worst of 41 θ coordinates;
- pooled ESS for U and λ, bulk ESS and tail ESS (on 1{θ_i ≤ q₀.₀₂₅} and 1{θ_i ≥ q₀.₉₇₅}) at the 41 traced coordinates, and ESS per second;
- runtime per chain;
- λ/ℓ_n, λ/λ_G, the shares below ℓ_n and below 1.01ℓ_n, and the burn-in drift ratio;
- failures, non-finite values and σ-guard hits.

## 6. Selection rule (FROZEN in v1.2, 12-04, per HQ P7b, before any result exists)

### 6.1 Completeness and convergence gate, per arm × design

- **Complete:** all 4 chains of all 8 seeds are present, with no errors and no non-finite values. The reader does not average over missing chains.
- **Converged:**
  - max split-R̂ ≤ 1.01 in at least 7 of 8 seeds, and ≤ 1.05 in all 8;
  - pooled bulk ESS ≥ 400 for U, λ and log-likelihood;
  - pooled tail ESS ≥ 400 at all 41 traced coordinates, in every seed.
- **Bounded extension**, decided on gate status only and before any performance metric is read:
  - seeds that fail are rerun once, at 2× the sweeps (60,000 with 20,000 burn-in) and with the same seeds;
  - if a seed still fails, the arm **fails the design**.
- **Consequence:** an arm that fails any design cannot be recommended. It is reported with its failures.

### 6.2 Harm limits, per design, relative to G (Sol)

An arm is **admissible** only if in every one of the 14 designs:
- (a) the upper end of the 95% paired interval for the MSE ratio is ≤ 1.10;
- (b) the geometric-mean MCIW ratio is ≤ 1.25;
- (c) the mean coverage is ≥ 0.90. This is a screening floor.

Coverage above 0.95 is not penalised by itself. The MCIW limit (b) and the MCIW criterion below are what make over-wide bands cost something.

### 6.3 The co-primary triple, per admissible arm

The triple is aggregated with equal weight over the 14 designs:
- the geometric mean of the MSE ratio;
- the geometric mean of the MCIW ratio;
- the worst-design coverage shortfall, max(0, 0.95 − coverage).

Per-design values are always shown next to the aggregates, so that a geometric mean cannot hide a bad design.

### 6.4 Recommendation (deterministic)

1. Take the Pareto front of the admissible arms on the triple. If no arm is admissible, the outcome is "no acceptable winner".
2. Let A* be the front arm with the minimum MSE.
3. The qualifiers are the front arms whose MSE is within 5% of A*'s and whose MCIW is at least 10% smaller than A*'s.
4. If there are qualifiers, recommend the one with the smallest MCIW. Otherwise recommend A*.
5. Remaining ties are broken by ESS per second, then by the lowest arm ID.
6. Every front arm is reported with its triple and its per-design values.

### 6.5 Finalists and seed top-up (pre-registered)

- **Finalists:** the recommended arm, plus at most 2 others. These are the front arms with the next-lowest MSE whose 95% interval for the MSE ratio to the recommended arm contains 1, in at least 4 of the 14 designs. That makes at most 3 finalists.
- **Top-up:** if there is more than one finalist, all finalists and G get 8 more seeds (109–116) in the designs where the finalists' intervals overlap.
- **Rule on the top-up:** §6.1–6.4 are then rerun on all 16 seeds, unchanged. The top-up result is final.

### 6.6 Large effects versus close calls (Sol)

RESULT.md reports two separate things:
- "Improvement over G": the MSE interval excludes 1;
- "Ranking among candidates": the 5% comparisons.

The second is called conclusive only where its intervals separate.

### 6.7 Non-Gaussian veto (HQ, 12-04; Sol amendment check, fixes applied)

The 4 veto designs (§3) do not enter the triple, the Pareto front or any MSE ranking. The whole procedure runs in this fixed order:

1. **Gate everything first.**
   - The §6.1 completeness and convergence gate is applied to every arm, **including G and G3**, in all 18 designs (14 ranking, 4 veto).
   - Every failing (arm, design, seed) gets its one §6.1 extension at the same time, and all extensions are decided before any performance metric (MSE, coverage, MCIW) is read.
   - **If G still fails a design after its extension, that design is "unevaluable":**
     - **For a ranking design:** no recommendation is made until HQ rules.
     - **For a veto design:** no full-scope recommendation is made, and the Gaussian-only result is reported.
2. **Freeze the Gaussian front.** F is the Pareto front of §6.3, computed on the admissible arms (§6.2) over the 14 ranking designs. F is frozen at this point.
3. **Veto every arm in F.** Each arm in F is tested, on 8 seeds, against the harm limits (a)–(c) of §6.2 relative to G in each of the 4 veto designs, having passed the step-1 gate there.
   - An arm that fails in any veto design is **vetoed**.
   - F_v is F minus the vetoed arms.
   - A vetoed arm is never reintroduced, including after the §6.5 top-up.
4. **Recommend within F_v.** §6.4 is applied with "front" read as F_v: A* is the minimum-MSE arm of F_v, and the qualifiers come from F_v.
5. **Finalists and top-up within F_v.**
   - The §6.5 finalists are drawn from F_v.
   - The top-up reruns §6.1–6.4 on the ranking designs for those finalists only.
   - The 8-seed veto decisions are kept; the veto designs get no top-up seeds.
6. **If F_v is empty,** the outcome is "no acceptable winner on the full scope". The Gaussian-only recommendation (§6.4 on F) and every veto are reported side by side.
7. **Fixed-σ fallback arms (§2):**
   - **Why they can't be veto-tested:** they cannot be fitted on the veto designs, because the oracle σ formula is Gaussian only. Their veto-design tasks are therefore not in the manifest.
   - **What happens to them:** each such arm gets the status "veto not evaluable, pending HQ ruling" and is left out of F_v automatically. The procedure then continues without it.
   - **If HQ later rules it eligible,** it re-enters as if it had passed the veto test.
8. **Reporting:** RESULT.md lists every veto (the arm, the design and the limit that triggered it), every unevaluable design, and every fallback arm's status.

## 7. Cost and batches (E29: at most 500 tasks per batch, one BQTF batch in flight)

**Runtime per chain** for 30,000 sweeps, measured in the smoke:
- about 280 s at n = 500;
- about 1,300 s at n = 2000, where P2, P3, P4 and P6 take about 950 s;
- n = 4000 is extrapolated at about 2,800 s, before compilation and post-processing.

| Block | Arm × design units | Tasks (8 seeds × 4 chains) | Core-h (approx.) | Batches |
|---|---|---|---|---|
| Median | 6 × (G, P2–P6) + 3 × G3 = 39 | 1,248 | 507 | 3 |
| Tails | 8 × (G, P2–P6) + 4 × G3 = 52 | 1,664 | 365 | 4 |
| Veto | 4 × (G, P2–P6) + 2 × G3 = 26 (fewer if P5 or P6 is on its fixed-σ fallback, §6.7 item 7) | up to 832 | up to about 300 | 2 |
| P1 | about 2–4 units (mostly n = 4000) | about 64–128 | about 50–100 | 1 |
| Reserve | gate reruns at 2× sweeps, plus the §6.5 top-up | — | about 15% plus up to 250 | as needed |

**Total:** about 1,170 core-h, plus the reserve. HQ set no core-hour cap; Saturday's wall time is what binds.

- **Batch order:** the tails at n = 500, then the tails at n = 2000, then the veto block, then the median block at n = 500 and n = 2000, then the n = 4000 benchmark, then n = 4000 last. No batch exceeds 500 tasks.
- **Benchmark before n = 4000:** before the n = 4000 batch, one full n = 4000 task of each of G and P6 runs as a benchmark (2 tasks, about 2 core-h). The n = 4000 wall-time request is set from that benchmark ×1.5.
- **Wall time:** about 0.5–1 h per batch of 500 if Slurm runs it fully in parallel.

**Option, if HQ wants it smaller:** 5 seeds per design. Sol's correction: the paired log-ratio interval is then 48% wider (half-width 1.242s against 0.836s for 8 seeds), not 30%. That is enough to show the large S-design gains over G, but likely not enough to rank close candidates. Not recommended.

**Coordination:** SMC is off NOTS today (E28a). Each batch uses at most 500 of the 600 cap.

## 8. HQ rulings (12-04, P7b)

1. **Single stage: APPROVED.** n = 4000 runs last, with its benchmark first. There is no core-hour cap.
2. **Freeze §6 as written, plus the non-Gaussian veto block (§3, §6.7).** Sol checks the amendment, then §6 is frozen.
3. **Seeds:** 8.
4. **Still open:** P5 and P6 run with learned σ or the fixed-σ fallback, as E32 decides.

## 9. Plumbing needed before the run (decision-free)

All of this is parse-checked on the PC, then gets one small dry-read on NOTS.
- `harness_priors.R`: a `G5` entry, Gamma(1, 5e-4) with hyper "fixed". The manifest maps "G" to G5 on S and to the 1e-3 Gamma on VS, and runs G3 on S.
- `harness_run.R`:
  - save the per-chain θ quantile grid (§5);
  - save the thinned draws when the seed is 101;
  - save the near-floor shares and min λ/ℓ_n;
  - lift the P5/P6 guard for learned σ, only after E32 passes.
- `harness_read.R`:
  - comparator G per baseline, and the G3 ratio as secondary;
  - pooled bands by mixture inversion, and the validation;
  - the paired intervals for MSE and MCIW, and the coverage interval;
  - the completeness gate, and tail ESS at 41 coordinates;
  - the P1 proxy rows with their checks;
  - the §6 admissibility, the triple, the Pareto front and the recommendation.
- `make_manifest.sh`: the per-batch manifests (≤ 500 rows each), the benchmark manifest, and the P1 manifest built from G3's shares.
- **Keys:** the reader keys cells by noise as well (veto designs), and `cellcode` stays noise-free, so chain seeds are paired across noises too; that is harmless, since the data differ.

## 10. Sol review trace (v0 → v1)

| Sol finding | Severity | v1 change |
|---|---|---|
| §6 can pick an over-wide or locally harmful arm | blocking | Per-design harm limits relative to G (§6.2); coverage 0.90 is a screening floor with a seed-level interval; "no acceptable winner" allowed |
| Incomplete decision procedure; the shortlist can exceed 3; P1 used the wrong comparator | blocking | Deterministic §6.4 (min-MCIW qualifier, then ESS, then ID); at most 3 finalists (§6.5); no separate Stage 2 rule needed; P1 scored against G |
| Convergence failures could enter the selection; the reader averaged over missing chains | blocking | Completeness gate (all 32 chains); a failed design blocks recommendation; a bounded 2× extension decided on gate status only; tail-ESS gate (§6.1) |
| 8 seeds suffice for screening only; the 5-seed width was misquoted | should-fix | Keep 8; paired intervals for MCIW too; a pre-registered top-up (§6.5); large effects reported separately from close calls (§6.6); 48% corrected |
| Chain-average bands are not pooled bands | should-fix | Pooled bands by mixture-CDF inversion from a per-chain quantile grid, validated against thinned draws on seed 101 with frozen tolerances (§5) |
| Zero observed P1 activity is not equivalence | should-fix | The "G3 proxy; no observed activity" label; near-floor shares, min λ/ℓ_n and an excluded-mass bound; a conditional-G3 comparison where P1 runs (§4) |
| Median-first selection can drop tail specialists; reserves; storage at n = 4000 is 640 MB; wall time | should-fix | Tails screened in the main stage with n = 1000 dropped (§3); reserves (§7); the quantile grid instead of full draws; an n = 4000 benchmark before setting wall times (§7) |

## 11. Amendment check trace (v1.1 → v1.2; Sol, "freeze after fixes")

| Sol finding | Severity | v1.2 change |
|---|---|---|
| The iteration stopped at the first passing arm, leaving other finalists untested; the top-up did not preserve veto exclusions | blocking | Freeze F; veto every arm in F first; recommend, pick finalists and top up only within F_v; vetoed arms are never reintroduced (§6.7 items 2–5) |
| Only R had to converge, so a failed G could supply ratios; per-candidate extensions could expose metrics | blocking | All arms, including G and G3, are gated in all 18 designs, with all extensions decided before any metric is read; a persistent G failure makes the design unevaluable (§6.7 item 1) |
| "Not evaluable" had no defined transition; §3 and the costs implied learned σ for all | should-fix | Fallback arms are left out of F_v automatically, pending HQ, and their veto tasks are not in the manifest; the cost row is conditional (§6.7 item 7, §7) |
| The limits are meaningful on Beta and Mixed noise; coverage must use the returned `truth` (Beta's median shift is positive) | note | The reader uses `simulate_data`'s `truth` for every noise, as the runner already does |

## 12. v1.3 amendment (HQ, 12-04, pre-run; no selection data existed)

**What changed:** only the §5 band-validation coverage tolerance.
- **Before:** |Δcoverage| ≤ 0.005.
- **After:** |Δcoverage| ≤ max(0.005, 3·SE_ref). SE_ref is the largest, over block lengths 25, 50 and 100, of the SD of the reference coverage under an exact all-coordinate chain-stratified block bootstrap (200 replicates each). There is also a required thinning-stability check against a 16,000-draw reference on the n = 500 validation cells.
- **Sol's first check** rejected the earlier batch-means SE (8 half-chain batches): for an indicator-based, discontinuous coverage, the √8 scaling is not established. The bootstrap rebuilds the actual 4,000-draw statistic instead, and the long reference checks thinning stability (not bias: it comes from the same chains).

**Why:** a fixed 0.005 was tight relative to the reference's own Monte Carlo noise, so a failure could have reflected the reference rather than the method. HQ chose the cheaper of its two options. The other, a larger reference, would cost about 4× the validation storage.

**Unchanged:** the MCIW tolerance (1%) and all of §6.

- **Sol's second check** asked for four more things, all done: block-length sensitivity; every coordinate bootstrapped, replacing the window approximation; the long reference required where it is expected, with the check renamed to thinning stability (not mixing bias); and a stable keyed seed.

- **Sol's third check** asked for two more fixes, both done:
  - the upper endpoint is decided from the count strictly below the truth, so ties are handled exactly;
  - every validation-seed cell must yield a validation row, otherwise the validation is not done and the selection waits for HQ.

- **Sol's fourth check:** "re-freeze", with no further blockers. **v1.3 is frozen.**
