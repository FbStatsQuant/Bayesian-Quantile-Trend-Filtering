# E-T21 soft floor: pilot spec (lead SF-G; common spec for leads SF-G and SF-RP)

Engineering, lead SF-G, 2026-12-03. **Pre-registered: written and committed before any SF fit is launched.** Nothing in §3–§6 is tuned after results are seen.

- **Scope.** HQ added a soft-floor lead (P8, 12-03, under OWNER_RULES E26). ED split it the same day: lead **SF-G** runs the growing-shape Gamma **Gg** and the **shared fixed-σ comparator arms** (G, P2, G5); lead **SF-RP** runs ramp-Pareto.
- **What SF-RP reuses from this spec.** The fixed σ (§3), the cells, data seeds, chain seeds and dispersed starts (§4), the readouts and pass rule (§5–§6), and SF-G's comparator result files (read-only).
- **Code.** This folder:
  - `sf_run.R`, the runner, derived from `engineering/E_T21_Audit/proto1/proto1_run.R`;
  - `sf_read.R`, the reader, derived from `proto1_read.R`;
  - `sf_task.sh`, `sf_n1000.slurm`, `sf_n4000.slurm`.
- **Sampler.** The shared sampler at 9f2476f, unmodified. Gg needs settings only (AUDIT §3.5).

## 1. Question

Does the growing-shape Gamma, the soft-floor prior proved under Theorem II(ii) at fixed σ (merged.tex `prop:v5`; rulings.md, menu row 5), "work well" end to end on the paper's VS and S designs (PLAN_FINAL §3)?
- Its accuracy should be at least that of the current Gamma arm G, at the same fixed σ.
- Its chains should be well mixed: split-R̂ ≤ 1.01 and adequate ESS, **from dispersed starts** (HQ R12).
- Coverage is exploratory.

## 2. Arms

Every arm runs at the **same fixed σ** (§3), in the same cells, with the same seeds and starts (§4). Only the prior on raw λ and the roughness move differ.

| Arm | Role | `hyper` | Prior on raw λ (`prior_scale = "none"`) | `rough` |
|---|---|---|---|---|
| **Gg** | prototype (SF-G) | `"fixed"` | Gamma(a_n, a_n/(2ℓ_n)), no truncation: a0 = a_n = n·log(e·n), b0 = a_n/(2ℓ_n), so the mean is 2ℓ_n | `"m1"` |
| **G** | **comparator, gating** | `"fixed"` | Gamma(1, 1e-3): the frozen comparator (PROTOTYPE1_SPEC §2; HQ R13) | `"none"` |
| **P2** | secondary, reported | `"p2"` | Gamma(1, n^{−3}) truncated to λ ≥ ℓ_n | `"none"` |
| **G5** | secondary, reported, S only | `"fixed"` | Gamma(1, 5e-4): the paper's S rate (HQ R13) | `"none"` |
| RP | prototype (lead SF-RP) | SF-RP's patched copy | ramp-Pareto, α = 1, knee 2ℓ_n | SF-RP's own spec addendum |

**Constants.** ℓ_n = κ·n^{r−1/2}, with κ = 1e-4 on raw λ (R1 rulings Q5), r = k + 1 = 3, k = 2.

| n | ℓ_n | 2ℓ_n (Gg mean) | a_n | Gg b0 | Gg prior relative sd a_n^{−1/2} |
|---|---|---|---|---|---|
| 1000 | 3162.3 | 6324.6 | 7907.8 | 1.2503 | 1.12% |
| 4000 | 101,193 | 202,386 | 37,176 | 0.18369 | 0.52% |

**Common settings.** These are PROTOTYPE1_SPEC §2 unchanged, except σ (§3) and the λ start (§4).
- `gibbs_pmala_aug` at 9f2476f, τ = 0.5, k = 2.
- 30,000 sweeps, 10,000 of them burn-in. 200 warm sweeps with λ held. `init = "data"` (the pilot fit's θ₀).
- Metric `"curv"`, `metric_sqrt = TRUE`, K = 1, `adapt_all = FALSE` (δ frozen after burn-in).
- ASIS on, `asis_q = "fixed"`.
- Line rule on (E24): `line_q = 40` in burn-in, `line_c = 1.1`, q frozen at the end of burn-in.
- **M2 off** in every arm (E25(a)).

**The M1 decision for Gg: `rough = "m1"`, decided before launch.**
- **The regime.** Under Gg, λ is pinned near 2ℓ_n.
  - λ | θ ~ Gamma(a_n + m, a_n/(2ℓ_n) + U), with relative sd (a_n + m)^{−1/2}: about 1.06% at n = 1000 and 0.49% at n = 4000.
  - This is a near-deterministic-λ arm (the `prop:v5` label: "the deterministic rule λ = 2ℓ_n with a little noise"), at λ ≈ 6.3e3 (n1000) and 2.0e5 (n4000).
- **The evidence.** The E1 record (jobs 3044171–4) covers this λ range on the plain kernel. Roughness U = ‖Dθ‖₁ ESS per chain:
  - DETo VS n1000, λ 4.34e3: 86 and 110 plain, against 10,670 and 10,830 with M1;
  - DETo S n1000, λ 2.0e5: 58 and 78 plain, against 10,923 and 13,756 with M1;
  - DETo VS n4000, λ 1.39e5: 35 and 39 plain, against 9,500 and 10,567 with M1.
- **The consequence.** Four plain chains would pool to about 140–440 U ESS, at or below the 400 bar. Rule 3 would then fail on a kernel property already known before launch.
- **Cost.** M1 adds no measurable cost: DETo VS n4000 was 0.864/0.864 core-h plain and 0.964/0.796 with M1.
- **Exactness.** M1 is exact in any arm. It is a group move on θ that leaves θ | z, λ, σ invariant (E-21 B1; test 13). E25(b) makes it available for fixed-λ arms, not the default. Gg is such an arm in all but name.
- **The comparators keep `rough = "none"`.** That is the frozen kernel, like for like with the learned-σ pilots.
  - Rule 1 compares posterior means of two different targets, so a different θ kernel changes only Monte Carlo error, not the comparison.
  - Rule 3 judges Gg's own kernel.

## 3. The fixed σ

**Value.** In every arm, cell, seed and chain, σ is held at σ_or(n) = E[(1/n)·Σᵢ ρ_{1/2}(εᵢ)].
- This is the design's expected mean check loss at τ = ½.
- The generator's noise is εᵢ ~ N(0, sᵢ²), with sᵢ = (1 + (i/n)²)/4.
- Since ρ_{1/2}(e) = |e|/2, σ_or(n) = ½·√(2/π)·(1/n)·Σᵢ sᵢ.
- **σ_or(1000) = 0.133030** and **σ_or(4000) = 0.132993.**
  - The value differs slightly between the two sizes (alignment review SF-09, type 1).
  - Each size is therefore its own fixed-σ₀ comparison. All arms within a size share one σ₀.
  - No claim is made about a single σ₀ sequence across n.
- The runner computes it from this formula (`sigma_or()` in `sf_run.R`). It asserts that the generator's Normal branch is still `s <- (1 + xs^2)/4`, `rnorm(n, 0, s)`, and that every saved σ draw equals σ_or(n).

**Label: ORACLE pilot setting. NOT a product default.**
- σ_or uses the design's noise law. It does not use the truth θ*, and it does not use the realised noise.
- No user could compute it on real data.
- It is the ALD scale at which the population check loss is matched. That is the natural σ₀ for the theorem's object, and the reason it was chosen.

**Why the oracle, and not the alternatives.**
- **σ = 0.15**, the E-21 VAp precedent, is also an oracle setting: it was picked near the design's 0.133. It sits 13% off the design's own value, with no reason for the offset.
- **A data-based plug-in**, for example the pilot fit's mean check loss or σ̃ from a learned-σ fit, would be an **empirical-Bayes step that no theorem covers** (HQ §4b, Q2). It is not used.
- For context, the learned-σ pilots put σ̃ at 0.133–0.139 (P2 logs), within 5% of σ_or.

**What the theorem needs from σ.**
- Theorem II is stated at a fixed σ₀ > 0, and any fixed σ₀ is covered. σ_or is not required to be "correct".
- A smaller σ₀ raises the level H in (T) (rulings X13). At σ₀ = σ_or the realised average check loss in units of σ₀ concentrates at 1.

**Units and κ (R1 rulings Q5; alignment register R2).**
- At a fixed σ₀, Gg on raw λ with κ = 1e-4 is the same prior as Gg on the unit-scale penalty σ₀λ with κ_u = σ₀κ ≈ 1.33e-5. Theorem II holds for every fixed κ > 0.
- y is used in the generator's native units. Neither the runner nor the sampler rescales y. This is a data-free convention.
- The default is not unit-equivariant: data c·y act as floor constant c·κ.

## 4. Cells, seeds, chains and dispersed starts

**Grid.** The PROTOTYPE1_SPEC §3 grid, with the same cells, data seeds and paired chain seeds, so the results also pair with the learned-σ pilots.
- Generator: `simulate_data`, VS and S, Gaussian noise, τ = 0.5.
- **Block A (gating):** data seed 1, n = 1000 and 4000, 4 chains, cells 1–4 (VS1000, VS4000, S1000, S4000).
- **Block B (spread only):** data seeds 2 and 3 at n = 1000, chains 0 and 1, cells 5–8.
- **Chain seed** = 30001 + 10·cell + 100000·chain, the same in every arm.
- G5 runs on S only.
- Task list (`sf_tasks()`), 84 tasks:

| Indices | Block | Signal | n | Arms (fastest) × chains |
|---|---|---|---|---|
| 0–11 | A | VS | 1000 | Gg, G, P2 × ch 0–3 |
| 12–23 | A | VS | 4000 | Gg, G, P2 × ch 0–3 |
| 24–39 | A | S | 1000 | Gg, G, P2, G5 × ch 0–3 |
| 40–55 | A | S | 4000 | Gg, G, P2, G5 × ch 0–3 |
| 56–67 | B | VS | 1000 | Gg, G, P2 × ch 0–1 × seeds 2, 3 |
| 68–83 | B | S | 1000 | Gg, G, P2, G5 × ch 0–1 × seeds 2, 3 |

- n1000 indices: 0–11, 24–39, 56–83 (56 tasks; `sf_n1000.slurm`, 4G, 1:30).
- n4000 indices: 12–23, 40–55 (28 tasks; `sf_n4000.slurm`, 6G, 2:00).
- The runner stops if an index is sent to the wrong size class.

**Dispersed starts (HQ R12), the same in every arm.**
- **λ.** Chain c starts at λ₀ = g_c·ℓ_n, with g = (½, 2, 8, 32) for c = 0, 1, 2, 3.
  - λ₀ is passed as `lambda_init`. The sampler holds λ there through the 200 warm sweeps.
  - n1000: 1581, 6325, 25,298 and 101,193.
  - n4000: 50,597, 202,386, 809,545 and 3,238,178.
  - Block B uses chains 0 and 1 (½ℓ_n and 2ℓ_n).
- **θ.** Dispersion reaches θ through λ. Every chain begins at the data-based pilot fit θ₀ (no RNG, no truth). The 200 warm sweeps then take θ to the conditional MAP at that chain's held λ₀. So θ starts from oversmoothed fits (chains 2 and 3) or undersmoothed ones (chain 0). z₀ is drawn from its conditional at (θ₀, σ_or).
- **Inside the support.**
  - Gg, G and G5 have support (0, ∞).
  - P2's support is [ℓ_n, ∞). The sampler raises a start below 1.01ℓ_n to 1.01ℓ_n (chain 0 only), so P2's starts are (1.01, 2, 8, 32)·ℓ_n. The runner records the start it requested and the start the sampler used.
- **Why this spread.**
  - Chain 1 starts at Gg's prior mean, 2ℓ_n, as the brief asks.
  - The 64-fold range brackets the comparators' learned-σ λ̃ at n1000: G 1.0e4–1.8e4 and P2 VS 1.45e4. It also brackets G at n4000 (4.6e4 ≈ 0.46ℓ_n, just below chain 0) and P2 VS n4000 (4.4e5 ≈ 4.3ℓ_n).
  - It does **not** bracket P2 on S (λ̃ ≈ 170ℓ_n at n1000 and 230ℓ_n at n4000). There all P2 chains approach from below.
  - For Gg the λ draw is exact and one step returns λ near 2ℓ_n. Dispersion tests the θ chain's travel from a wrong-smoothness start.

## 5. Readouts (per arm × cell; four chains pooled unless stated)

These are PROTOTYPE1_SPEC §4, without σ (it is fixed):
- **MSE** of the posterior mean pooled over the chains, and per chain.
- **Split-R̂** (BDA3) on U = ‖Dθ‖₁, the working log-likelihood, λ, and the max over the 41 traced θ indices.
- **Pooled ESS** (coda, summed over chains) on U, the log-likelihood, λ, and the θ median and 5th percentile, also per core-hour.
- **Sampler logs:** q, λ̃ at burn-in end, acceptance, final δ, peak RSS.
- **New:**
  - the λ start requested and the start used;
  - the burn-in paths of λ and U, saved in full for diagnosis (ED advisory I1);
  - **a burn-in transient check, pre-stated (I1, I3).** Per chain, the reader prints the ratio of median λ over the second half of the post-hold burn-in (sweeps 5101–10000, the window the line rule uses to freeze q) to the retained median λ. It FLAGS any chain outside [0.9, 1.1].
    - The check is reported, not gating. A q frozen on a transient changes only mixing, which rules 2 and 3 judge.
    - The burn-in length stays at 10,000.
  - λ̃/(2ℓ_n) and λ's posterior relative sd;
  - **the share of retained λ draws below ℓ_n**, the soft floor's observable, reported in every arm. For Gg the prior puts mass p_n ≤ exp{−ψ(½)·a_n} ≈ e^{−1500} there at n1000 (Lemma R2.1 gives the matching lower bound), so it should be 0. A zero observed share is a diagnostic outcome. It does not check Theorem II(ii)(a), which separately bounds the expected posterior leakage for large n. P2's floor share (λ < 1.01ℓ_n) is kept as before.
- **Exploratory only:** pointwise 95% band coverage of θ* and the mean band width.

## 6. Pre-registered pass rule ("works well")

The prototype PROTO (Gg here; RP for lead SF-RP) **passes** a Block A cell iff:

1. **Accuracy.** MSE(PROTO) ≤ 1.05 × MSE(**G**). The comparator is **G = Gamma(1, 1e-3) on raw λ at the same fixed σ_or, same cell, same chain seeds and same starts**, run by SF-G.
2. **Mixing.** Split-R̂ ≤ 1.01 for U, the log-likelihood, λ, and the max over the 41 θ indices. Both the classic BDA3 split-R̂ and the **rank-normalised split-R̂** must pass. The rank-normalised value is the max of bulk and folded (Vehtari et al. 2021), and it is invariant to the log λ transform (ED advisory I10). σ is fixed, so it is not checked.
3. **ESS.** Pooled ESS ≥ 400 for U, the log-likelihood, λ, **log λ** (I10), and the θ 5th percentile.
4. **Sanity.** All of:
   - 4 chains in PROTO and in G;
   - every summary finite;
   - every saved σ equal to σ_or(n);
   - PROTO and G share the truth vector **and the data y** (runner v2 stores y; ED advisory A4), the chain seeds and the requested λ starts.

   An NA in any check counts as a failure.

   **Reader hardening (before launch, after the Astra alignment review SF-07, SF-08 and SF-10; the rule itself is unchanged).**
   - "4 chains" means exactly the chain IDs 0–3, once each.
   - Each chain has its expected seed, the expected requested start g_c·ℓ_n, and the expected start after support handling (P2: max(g_c·ℓ_n, 1.01ℓ_n)).
   - "Every summary finite" covers MSE, R̂, ESS, coverage, band width and the share below ℓ_n; for P2 it also covers the floor share. The only exception is σ's R̂ and ESS, which are structurally NA because σ is fixed.
   - A secondary ratio (P2, G5, Block B, the n4000 per-chain spread) is printed only when both arms pass the same checks with the case's expected chains. Otherwise it prints NA, meaning unavailable.

**Comparator health (new, pre-registered).**
- Dispersed starts can leave a comparator chain unconverged, which would inflate G's pooled MSE and make rule 1 too easy.
- If PROTO meets 1–4 but **G's max split-R̂ (classic or rank-normalised) over U, log-likelihood, λ and θ exceeds 1.05**, the cell is **INCONCLUSIVE**, not PASS.
- This threshold is a guard against gross non-convergence of the comparator. It is not a mixing grade for G.
- PROTO failing any of 1–4 is FAIL, whatever G does.

**Verdict.** PROTO "works well" at the fixed oracle σ iff it PASSES all four Block A cells. Any FAIL or INCONCLUSIVE cell means the rule is not met, and that is reported as found.

**Secondary comparators (reported, never gating).**
- MSE ratio PROTO/P2 in every cell, and PROTO/G5 in every S cell (HQ R13).
- R̂ and ESS of G, P2 and G5, with no verdict. They show whether a failure belongs to the kernel or to the prior.

**Spread lines (one per cell; no pass/fail).**
- **n = 1000 cells:** the MSE ratio PROTO/G for data seeds 1, 2 and 3. Seed 1 pools Block A's 4 chains; seeds 2 and 3 pool Block B's 2 chains. Report min, max and geometric mean, plus the same ratios against P2, and against G5 on S.
- **n = 4000 cells:** the per-chain MSE ratio PROTO/G over the 4 paired chains, with min and max, labelled "across chains only, one data set".

**Reported alongside.**
- Coverage, exploratory.
- The soft-floor observable: the share of λ draws below ℓ_n per chain.
- q, λ̃, σ_or, and core-h per job.

**Expected outcome, written down before launch so that it cannot be read as a surprise.**
- Gg pins λ at 2ℓ_n.
- On S at n1000 that is 6.3e3, against G's learned-σ λ̃ of 1.75e4 and P2's 5.6e5. AUDIT §3.5(c) predicts Gg under-smooths S and may fail rule 1 there.
- At n4000, 2ℓ_n = 2.0e5 sits between G's 4.6e4 and P2's 4.4e5 on VS, where P2 beat G (MSE 0.00141 against 0.00215 with σ learned).

## 7. Cost quote (Slurm TotalCPU core-h per chain, 1 core per task)

**Measured points on this kernel** (line rule on, cap fix, δ frozen):

| Source (job) | Cell | q | Core-h per chain |
|---|---|---|---|
| P2 smoke and pilot (3051483, 3051509) | G VS n1000 | 51–52 | 0.139–0.140 |
| same | P2 VS n1000 | 45–46 | 0.134–0.135 |
| same | G S n1000 | 43 | 0.132–0.155 |
| same | P2 S n1000 | 14 | 0.105–0.124 |
| same | Block B, G and P2, n1000 | 13–52 | 0.105–0.179 |
| P2 pilot (3051510) | G VS n4000 / G S n4000 | 120–123 | 0.999–1.013 |
| same | P2 VS n4000 | 48–50 | 0.671–0.680 |
| same | P2 S n4000 | 16–17 | 0.527–0.531 |
| G5 (3051674) | G5 S n1000 | 36 | 0.145 (s1); 0.127–0.129 (s2, s3) |
| C1 (3042646) | G VS n4000 | 125–126 | 0.947 / 1.148 (node draw) |
| E1 (3044171–2) | DETo VS n1000, σ fixed, plain / M1 | 68 | 0.196–0.219 / 0.200–0.213 |
| E1 (3044172) | DETo VS n4000, σ fixed, plain / M1 | 85 | 0.864, 0.864 / 0.964, 0.796 |
| pilot1 (3038875) | P2 vs G, n1000, q = 40 | 40 | 0.13–0.16 |
| P3, P4 smokes | VS n1000 | 46 | 0.135, 0.130 |

**What the fixed σ changes.**
- σ_or is within 3–4% of the learned σ̃ (0.137–0.139), so the comparators' λ̃, and hence q, should move only slightly. Their cost is quoted from their learned-σ twins.
- Fixing σ removes one cheap draw per sweep.

**Gg's q.** It follows from λ̃ ≈ 2ℓ_n:
- n1000: λ̃ ≈ 6.35e3 gives q = ⌈1.1·1000·λ̃^{−1/3}⌉ = 60.
- n4000: λ̃ ≈ 2.02e5 gives q = 75.
- Interpolating the measured points: about **0.17** core-h per chain at n1000 (between G at q 51 and DETo at q 68) and **0.85** at n4000 (between P2 VS at q 49 and G at q 122, plus a margin for M1 and ASIS).

| Arm | Block A n1000 (8) | Block A n4000 (8) | Block B (8; G5: 4) | Arm total |
|---|---|---|---|---|
| Gg | 8 × 0.17 = 1.36 | 8 × 0.85 = 6.80 | 8 × 0.17 = 1.36 | 9.52 |
| G | 4 × 0.14 + 4 × 0.14 = 1.12 | 8 × 1.00 = 8.00 | 8 × 0.16 = 1.28 | 10.40 |
| P2 | 4 × 0.135 + 4 × 0.11 = 0.98 | 4 × 0.68 + 4 × 0.53 = 4.84 | 8 × 0.14 = 1.12 | 6.94 |
| G5 (S only) | 4 × 0.145 = 0.58 | 4 × 1.00 = 4.00 (assumed as G; job 3051675 still running) | 4 × 0.13 = 0.52 | 5.10 |
| **Total (84 tasks)** | | | | **≈ 32.0 core-h; ≈ 40 with a 25% margin** |

- **Smoke** (indices 0, 1, 2: Gg, G, P2, VS n1000, chain 0): about 0.17 + 0.14 + 0.135 = **0.445 core-h**.
- **Scale-up gate** (HQ standing approval): the other 81 tasks launch at once if all of these hold:
  - the smoke's measured total is at most 1.5 × 0.445 = 0.67 core-h;
  - no smoke task exceeds 1.5× its own quote;
  - nothing looks off.

  Otherwise, stop and report.
- **Slots:** 84 tasks ≤ SF-G's cap of 120.
- **Wall-clock:** about one n4000 G task, 1–1.3 h. Peak RSS at n4000 was 3.1–3.9 GB in P2's pilot (6G requested).
- **Largest uncertainty:** chains that converge slowly from the far starts, for example G at n4000 from 32ℓ_n ≈ 3.2e6, 70× its λ̃. q is set from the second half of burn-in. If burn-in has not converged, q differs and so does the cost. A chain stuck at a large λ gets a small q and costs less.

## 8. Execution (SF-G)

1. Commit this spec and the code. Send the hash to the ED head before any fit.
2. **Stage.**
   - Copy `~/BQTF/runs/E21-E1-20261202/code/` to `~/BQTF/runs/E-T21-SF-20261203/code/` and run `sha256sum -c SHA256SUMS`.
   - Copy `sf_run.R` as `sf_run_v1.R`, together with `sf_task.sh`, the two Slurm scripts and `sf_read.R`. Record their sha256 in `LOG.md`.
3. **Smoke:** indices 0, 1 and 2. Then the gate of §7.
4. **Pilot:** the remaining 81 tasks.
5. **Read** with `sf_read.R` (post-processing; on the ED head's OK) and report:
   - the cell and overall verdicts;
   - the spread lines;
   - core-h per job;
   - q, λ̃, σ_or and the share of λ below ℓ_n.

## 9. Gaps and flags (T25; PLAN_FINAL D4)

**Type 1 (accepted kinds; the same as alignment register R3–R10).**
- Finite MCMC.
- Burn-in devices.
- The frozen line rule and the ASIS q-cycle.
- n below the proofs' onset (`prop:v5`(f) bounds only the onset of Λ3S(H)).
- MSE and coverage as summaries.
- τ = ½ only.
- Raw-λ coordinates: exact at fixed σ₀ through κ_u = σ₀κ (Q5); data-free units for y.
- M1 in Gg: an extra exact θ move, which changes mixing only.

**Type 2: none.**
- Gg claims only the headline rate of Theorem II(ii).
- `prop:v5`(e), no faster rate, is not used.

**Condition (T) of Theorem II.**
- The design noise is independent Gaussian with sd in [¼, ½]. Every moment is bounded uniformly, so (M) holds, as in AUDIT §3.5(c).
- (M) gives (T)(H, t) at every fixed σ₀, with H = H_M/σ₀ and t_n = C_H/d_n (the rulings' "(M) ⇒ (T)" row, PROVED).
- So the theorem's hypotheses hold for these designs at σ₀ = σ_or.

**FLAG, D4 and HQ §4b: the fixed σ is not a product configuration.**
- σ_or is an oracle. A product would need a σ rule, and both options lack theory:
  - learned σ with a soft floor has no theorem and is **not** an accepted type-1 gap (§4b, Q2);
  - a data-based plug-in is an empirical-Bayes step that no theorem covers.
- So this pilot tests the prior at the theorem's own object, fixed σ₀. It does not test a deployable soft-floor product.
- This is not a gap in the pilot. It is a limit on what its result can be used for, and is flagged to HQ.

**Not exercised.**
- The soft floor's defining feature is its sub-floor mass. It is invisible at these n: p_n ≈ e^{−1500}.
- The pilot therefore tests Gg as a near-deterministic-λ rule. The soft floor's observable (share below ℓ_n) is reported to confirm that it is 0, not to test it.
