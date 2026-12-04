# E31 prior-selection experiment: design (DRAFT v0, for HQ and a Sol review)

**Author and date:** ED head, 2026-12-04.

**Status:** draft. Nothing has been built or run. HQ decides the open items in §8 (P8).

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

The test case is the paper's Gaussian interior designs, at the sample sizes where the priors differ. This is a selection experiment, not the paper's production run.

## 2. Arms (σ learned, IG(0.1, 0.1), for every arm)

| Arm | Prior on λ | Role |
|---|---|---|
| **G** | Gamma(1, b) with b = 5e-4 on S and 1e-3 on VS (the paper's rates) | **Comparator for every ratio.** |
| G3 | Gamma(1, 1e-3) on S | Secondary: the frozen smoke comparator on S. On S it is also the base that defines P1. On VS it is identical to G, so it is not run there. |
| P1 | Gamma(1, 1e-3) truncated at ℓ_n | Conditional; see §4. |
| P2 | Gamma(1, n⁻³) truncated at ℓ_n | Candidate. |
| P3 | two-level Gamma (1, 1, 1000), joint-law floor | Candidate. |
| P4 | capped Gamma on K, v = 1, β = 1, κ = 1e-4 | Candidate. |
| P5 | Gamma(a_n, a_n / (2ℓ_n)), a_n = n log(en) | Candidate. Learned σ only if FS-03s (E32) passes; otherwise fixed σ at σ_or, labelled "fixed-σ fallback". |
| P6 | ramp-Pareto, knee 2ℓ_n, α = 1 | Candidate. The same σ rule as P5, gated on Lead B's test. |

**No fixed-σ arms:** there are no matched fixed-σ arms (HQ, 12-04). Fixed σ returns only as a fallback for an arm that misbehaves (it does not converge, or shows a σ–λ pathology), and then only after HQ approves.

**Common settings:** the same as the smoke, i.e. `harness_run.R` as committed.
- prior_scale "none", k = 2, square-root metric, collapsed line draws with the E24 rule, ASIS, δ frozen;
- rough "none" for G, P1–P4, and "m1" for P5 and P6 (the table defaults);
- 30,000 sweeps with 10,000 burn-in, and 200 warm sweeps;
- 4 chains with dispersed λ starts (LAMBDA_MULT 1.01, 10, 100 and 1000 times ℓ_n), and chain seeds paired across arms.

## 3. Designs

### Stage 1: all arms at the median

- **Designs:** baseline VS and S × n ∈ {500, 1000, 2000, 4000} × τ = 0.5, with Normal noise s(u).
- **Data seeds:** 8 per design (101–108), fresh, not the smoke's seed 1.
- **Why n = 4000 is in:** it is where G's posterior sits entirely below ℓ_n (Lead A's G-floor read), so it is where the priors should separate most.

### Stage 2: the tails, for the shortlist only

- **When:** only after the Stage 1 readout and HQ's go.
- **Designs:** τ ∈ {0.05, 0.25} × n ∈ {500, 2000} × VS and S, with the same 8 seeds.
- **Arms:** G, plus G3 on S, plus at most 3 shortlisted arms.
- **Why:** this is the deliverable's "per τ" axis. The τ scan is limited to the sizes that bracket the cost.

## 4. P1 (HQ, 12-04)

- **Why it can skip compute:** P1's posterior is G3's posterior restricted to λ ≥ ℓ_n. Where the share of G3's retained λ draws below ℓ_n is 0 in all 4 chains of a seed, P1 cannot be told apart from G3 at this Monte Carlo size.
- **Where it is not run:** there it is not run. It is entered in the table as "P1 = G3 (share below ℓ_n = 0, 4/4 chains)", with that share as the check.
- **Where it is run:** only in the (design, seed) units where the share is above 0, as a second batch after G3's batch.
- **Comparator on S:** on S, G3 is run anyway, so G3 is the comparator for P1.
- **Expected outcome:** going by the smoke (P1 = G at n ≤ 2000) and the G-floor read, P1 runs mainly at n = 4000.

## 5. Metrics (per arm × design, paired by seed, chains pooled)

**Co-primary (HQ, 12-04):**
1. **MSE ratio to G:** the geometric mean over seeds of MSE(arm)/MSE(G), with a 95% paired t interval on the log ratio. The same ratio to the best arm is also reported.
2. **Coverage:** the mean over coordinates of the 95% pointwise band's coverage of the truth, averaged over seeds.
3. **MCIW ratio to G:** the geometric mean over seeds of the mean band width relative to G's.

**Secondary:**
- split-R̂ (BDA3) for log λ, U, log-likelihood, σ and the worst of 41 θ coordinates;
- pooled ESS for U, λ and θ (p05), and ESS per second;
- runtime per chain;
- λ/ℓ_n, λ/λ_G, the share of λ draws below ℓ_n and below 1.01ℓ_n, and the burn-in drift ratio;
- failures, non-finite values and σ-guard hits.

**Bands:** each chain's band comes from its own draws, and the reported band is the average over chains, as in the smoke. Pooled-draw bands would need all θ draws saved, which is about 64 MB per task at n = 4000. With R̂ ≤ 1.01 required (§6), the chain average is a close stand-in. This choice is stated in RESULT.md.

## 6. Selection rule (to be frozen before Stage 1 is read)

1. **Convergence gate, per arm × design:**
   - 0 failures and 0 non-finite values;
   - max split-R̂ ≤ 1.01 in at least 7 of 8 seeds, and ≤ 1.05 in all 8.

   An arm that fails the gate in a design is flagged there.

   An arm that fails it in more than one design is not eligible. HQ may approve a rerun with longer chains.
2. **Calibration floor:** coverage ≥ 0.90 in every Stage 1 design.
3. **The co-primary triple, per eligible arm:**
   - the geometric mean over designs of the MSE ratio;
   - the geometric mean over designs of the MCIW ratio;
   - the worst-design coverage shortfall, max(0, 0.95 − coverage).
4. **Recommendation:**
   - Take the Pareto front of eligible arms on the triple.
   - If the front holds one arm, it is recommended.
   - Otherwise recommend the front arm with the lowest MSE, unless another front arm has an MSE within 5% of it and an MCIW at least 10% smaller; in that case recommend that other arm.
   - Remaining ties are broken by ESS per second.
   - Every non-dominated arm is reported with its triple, so that Felipe sees the trade-off.
5. **Shortlist for Stage 2:** the front arms, up to 3, plus any arm within 5% of the best MSE.

## 7. Cost and batches (E29: at most 500 tasks per batch, one BQTF batch in flight)

**Runtime per chain** for 30,000 sweeps, measured in the smoke:
- about 280 s at n = 500;
- about 1,300 s at n = 2000, where P2, P3, P4 and P6 take about 950 s;
- n = 1000 is interpolated at about 650 s;
- n = 4000 is extrapolated at about 2,800 s.

These are rough figures, since only one seed was measured.

| Stage | Arm × design units | Tasks (8 seeds × 4 chains) | Core-h (approx.) | Batches |
|---|---|---|---|---|
| 1 | 8 × (G, P2–P6) + 4 × G3 = 52 | 1,664 | 580 | 4, ordered by n, ending with n = 4000 |
| 1 (P1) | about 2 (mostly n = 4000) | about 64 | about 50 | 1 |
| 2 | 8 × (G + up to 3) + 4 × G3 = up to 36 | up to 1,152 | up to 250 | 3 |

**Option, if HQ wants it smaller:** 5 seeds instead of 8 cuts the cost by 37%, to about 365 + 30 + 160 core-h. The paired MSE intervals would then be about 1.3 times wider. The smoke's S-design differences (0.13–0.15× G) would still resolve; the VS ties near 1.0 might not.

**Wall time:** each batch of 500 needs about 0.5–1 h if Slurm runs it fully in parallel. The n = 4000 batch needs up to about 1.5 h.

**Coordination:** SMC is off NOTS today (E28a). Stage 1 uses at most 500 of the 600 cap.

## 8. Open items for HQ

1. 8 seeds, or 5.
2. Whether n = 1000 is in Stage 1. It costs about 75 core-h; dropping it leaves 500, 2000 and 4000.
3. Whether to freeze the §6 rule as drafted, after the Sol review.
4. P5 and P6: learned σ, or the fixed-σ fallback, as E32 decides.

## 9. Plumbing needed before Stage 1 (decision-free)

All of this is parse-checked on the PC, then gets one small dry-read on NOTS.
- `harness_priors.R`: a `G5` entry, Gamma(1, 5e-4) with hyper "fixed". The manifest then maps "G" to G5 on S and to G on VS, and runs G3 on S.
- `harness_run.R`: lift the P5/P6 guard for learned σ, only after E32 passes.
- `harness_read.R`:
  - the comparator per baseline (G5 on S, G on VS) and the G3 ratio as secondary;
  - the MCIW ratio, and the paired log-ratio interval for MSE;
  - the coverage shortfall;
  - P1 = G3 rows, with their check;
  - the §6 triple and the Pareto front.
- `make_manifest.sh`: the Stage 1 manifests, split per batch at ≤ 500 rows, and the P1 manifest built from G3's share below ℓ_n.
