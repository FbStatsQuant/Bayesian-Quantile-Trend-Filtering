# E-T21 soft floor, ramp-Pareto: pilot spec addendum (lead SF-RP)

Engineering, lead SF-RP, 2026-12-03. **Pre-registered: written and committed before any RP pilot fit is launched.** Nothing in §2–§5 is tuned after results are seen.

- **Base spec.** This addendum **adopts lead SF-G's common spec `SF/SF_SPEC.md` (19ca7b4) in full**: the fixed σ = σ_or(n) (§3, an ORACLE pilot setting, not a product default), the cells, data seeds, paired chain seeds and dispersed λ starts (§4), the readouts (§5), the pass rule with comparator health (§6) and the gaps (§9). The prototype PROTO of §6 is **RP**.
- **Comparators.** G (gating), P2 and G5 (reported) are SF-G's shared fixed-σ arms, run once by SF-G in `~/BQTF/runs/E-T21-SF-20261203/`. SF-RP reads their result files **read-only** and does not rerun them.
- **What this addendum adds.** Only what is RP-specific: the prior and its sampler (§1), the roughness move (§2), the RP readouts (§3), the cost quote (§4), the execution and holds (§5), and RP's gaps and flags (§6).

## 1. The prior and the sampler

**Prior** (Theory R2 `merged.tex` prop:v6, fix X4; rulings menu row 6; Theorem II(ii)), on raw λ, `prior_scale = "none"`, σ fixed:

g(λ) = a_n·α/(a_n + α) · λ^{−1} · min{(λ/ϱ)^{a_n}, (λ/ϱ)^{−α}}, λ > 0,

- knee ϱ = 2ℓ_n, ℓ_n = κ·n^{r−1/2}, κ = 1e-4 (R1 rulings Q5), r = k + 1 = 3;
- ramp a_n = n·log(e·n); tail index α = 1 (R2 default, X4);
- no hard floor; leakage p_n = G_n((0, ℓ_n)) = α·2^{−a_n}/(a_n + α) ≤ 2^{−n log(en)}, so Λ3S^∞ holds.

| n | ℓ_n | knee ϱ = 2ℓ_n | a_n | p_n |
|---|---|---|---|---|
| 1000 | 3162.3 | 6324.6 | 7907.8 | ≈ 2^{−7908}/7909 ≈ e^{−5490} |
| 4000 | 101,193 | 202,386 | 37,176 | ≈ e^{−25,780} |

**Sampler.** The RP-patched copy `SF_RP/sampler/Individual_Sampler_PMALA_Augmented_rp.R` (9f2476f + `hyper = "rp"`), staged in the run snapshot under the shared file name. Every existing hyper path is bit-identical to 9f2476f (repro check, §5).
- **Block 3** is the exact two-kernel mixture of X4, U = ‖Dθ‖₁, m = n − r:
  - k₋ = ϱ^{−a_n} λ^{m+a_n−1} e^{−Uλ} on (0, ϱ): Gamma(m + a_n, U) truncated above at ϱ (`rtgamma_upper`, new: tangent-envelope rejection when ϱ is at least ~1 sd below the mode, else inverse CDF on the log lower tail with a rounding guard);
  - k₊ = ϱ^{α} λ^{m−α−1} e^{−Uλ} on [ϱ, ∞): Gamma(m − α, U) truncated below at ϱ (`rtgamma_lower_rp`, new: the mirror of `rtgamma_upper`, so that a knee just past the mode cannot stall the envelope; the shared `rtgamma_lower` is unchanged for its existing callers); a scalar inverse-CDF draw when m ≤ α (never at these n);
  - branch weights I_±/(I₋ + I₊) from lgamma and pgamma(log.p), in logs (`rp_log_I`); at U = 0 the conditional is proper only for m < α, otherwise the sampler stops.
- **ASIS** (Block 3b): the log prior of η = log λ including the Jacobian, a_n(η − log ϱ) below log ϱ and −α(η − log ϱ) above; unrestricted support.
- **Start:** λ = ϱ unless `lambda_init` is given. Here it is given: SF_SPEC §4's dispersed starts g_c·ℓ_n, g = (½, 2, 8, 32), which straddle the knee (chain 1 starts at it). Positive roughness at the start and at the end of the warm-up (the existing `p4_init_guard`).
- **Refused under "rp":** M2 (`rough = "m2"`), learned σ (`sigma_fixed` is required), `prior_scale = "sigma"`.
- **Exactness:** test 15 (`test_rp`), with WRONG controls; test 11 on the copy (see LOG.md for the job and the results).

**Settings:** SF_SPEC §2's common settings unchanged (30,000 sweeps, 10,000 burn-in, warm 200 with λ held, `init = "data"`, `curv` metric with `metric_sqrt`, K = 1, δ frozen after burn-in, ASIS `fixed`, line rule q = 40 in burn-in and `line_c = 1.1`, M2 off).

## 2. The roughness move: `rough = "m1"`, decided before launch

- **Where RP's λ will sit.** RP is Pareto above the knee (weak, like G) and a steep ramp below it. Where the data want λ above ϱ, RP behaves like G with a learned λ; where they want λ below ϱ, the ramp pins λ at the knee and RP behaves like Gg (SF_SPEC §2).
  - n1000: the comparators' learned-σ λ̃ (G 1.0e4–1.8e4, P3 1.39e4) are above ϱ = 6.3e3, so RP should learn λ above the knee.
  - n4000: G's λ̃ ≈ 4.6e4–4.9e4 (VS and S, q 120–123) is below ϱ = 2.0e5. If RP's data pull is similar, λ is pinned at the knee: with U ≈ m/λ̃, the posterior of λ lies within about 1e-4 (relative) of ϱ, on both sides, with roughly a third of its mass below the knee.
- **Consequence.** At n4000 RP is a near-deterministic-λ arm, the regime in which the plain kernel's U ESS is 35–39 per chain (E1, DETo VS n4000, λ 1.39e5) against 9,500–10,567 with M1; four plain chains would fall short of rule 3 on a known kernel property. This is SF_SPEC §2's evidence for Gg.
- **Decision.** RP uses `rough = "m1"` in every cell, as Gg does. M1 is exact in any arm (a group move on θ at fixed λ; test 13), so where λ is learned it changes Monte Carlo error only. Cost: no measurable change (E1: 0.864/0.864 plain vs 0.964/0.796 core-h with M1). M2 stays off (refused by the sampler under "rp").
- The comparators keep `rough = "none"` (SF_SPEC §2); rule 1 compares posterior means of different targets, so the kernel difference changes only Monte Carlo error.

## 3. RP readouts (in addition to SF_SPEC §5; reported, not judged)

- The knee ϱ, a_n and α, checked by the reader (ϱ = 2ℓ_n, a_n = n log(en), α = 1).
- **Share of retained λ draws below the knee ϱ**, per chain, next to SF_SPEC's share below ℓ_n.
- q, λ̃, σ_or, core-h per job.

**Reader.** `SF_RP/proto_rp_read.R`, derived from SF-G's `SF/sf_read.R` (19ca7b4) with PROTO = RP and only these changes: RP files carry the runner tag `proto_rp_run v1`; core-h is required for RP files only; arms other than RP, G, P2, G5 are ignored; the RP extras above; the Astra-SF fixes SF-10 (the finite check covers per-chain MSE) and SF-12 (the verdict needs PASS in the four **named** Block A cells, and each file's case label must match its task fields). **The pass rule is SF_SPEC §6, unchanged.** Before reading, the reader is re-synced with SF-G's committed reader fixes if they differ, and the diff is logged.

**Runner.** `SF_RP/proto_rp_run.R`: SF-G's common helpers copied verbatim from `sf_run.R` v2 (19ca7b4); RP tasks are `sf_tasks()`'s Gg rows relabelled RP (same cells, data seeds, chains, chain seeds and starts), re-indexed 0–23:

| Indices | Block | Signal | n | Chains |
|---|---|---|---|---|
| 0–3 | A | VS | 1000 | 0–3 |
| 4–7 | A | VS | 4000 | 0–3 |
| 8–11 | A | S | 1000 | 0–3 |
| 12–15 | A | S | 4000 | 0–3 |
| 16–23 | B | VS s2, VS s3, S s2, S s3 | 1000 | 0–1 |

n1000 indices 0–3, 8–11, 16–23 (`rp_n1000.slurm`, 4G, 1:30); n4000 indices 4–7, 12–15 (`rp_n4000.slurm`, 6G, 2:00). Index 0 = RP VS n1000 chain 0 (the smoke).

**Expected outcome, written down before launch.** n1000: RP ≈ G (both weak priors in the region the data select); MSE ratio near 1. n4000: RP pinned at ϱ = 2.0e5, between G's λ̃ (≈ 4.6e4) and P2 VS's (4.4e5); like Gg, it may beat G on VS (P2 beat G there with σ learned) and under-smooth or over-smooth S depending on where S's λ̃ sits. The share below ℓ_n should be 0 (p_n ≈ e^{−5490}); the share below the knee should be ≈ 0 at n1000 and roughly 0.3–0.4 at n4000 if λ is pinned.

## 4. Cost quote (Slurm TotalCPU core-h per chain, 1 core per task)

Measured points (from `engineering/E_T21_Proto/*/LOG.md` and SF_SPEC §7's table):
- P3 smoke, VS n1000, q 46, rough none: **0.135** (job 3051499; P3/LOG.md); P4 smoke 0.130.
- G VS n1000, q 51–52: 0.139–0.140; G S n1000, q 43: 0.132–0.155; Block B G/P2 n1000: 0.105–0.179 (P2 pilot, jobs 3051483, 3051509).
- DETo VS n1000, σ fixed, q 68, plain / M1: 0.196–0.219 / 0.200–0.213 (E1, 3044171–2).
- DETo VS n4000, σ fixed, q 85, plain / M1: 0.864, 0.864 / 0.964, 0.796 (E1, 3044172); P2 VS n4000, q 48–50: 0.671–0.680; G n4000, q 120–123: 0.999–1.013 (3051510).

RP's q follows from λ̃ (line rule q = ⌈1.1·n·λ̃^{−1/3}⌉):
- n1000, λ̃ ≈ 1.4e4 (above the knee): q ≈ 46 → **0.15** per chain (P3's 0.135 at q 46 plus a margin for M1); if λ sits at the knee, q = 60 and ≈ 0.17.
- n4000, λ̃ ≈ ϱ = 2.02e5: q = 75 → **0.85** per chain (between P2 VS at q 49 and DETo at q 85 with M1), as Gg's quote.

| Block | Tasks | Per chain | Core-h |
|---|---|---|---|
| A n1000 (VS, S) | 8 | 0.15 | 1.20 |
| A n4000 (VS, S) | 8 | 0.85 | 6.80 |
| B n1000 | 8 | 0.15 | 1.20 |
| **Pilot total (24 tasks)** | | | **≈ 9.2; ≈ 11.5 with a 25% margin** |

- **Checks:** test 15 ≈ 0.3, test 11 ≈ 0.1, repro ≈ 0.1 core-h.
- **Smoke** (index 0, RP VS n1000 ch0, start ½ℓ_n): quote **0.15 core-h**.
- **Scale-up gate** (HQ standing approval, after the ED head's "go" on the diff): the other 23 tasks launch at once if the smoke's TotalCPU is ≤ 1.5 × 0.15 = **0.225 core-h** and nothing looks off. Otherwise stop and report.
- **Slots:** 24 tasks ≤ SF-RP's cap of 120. **Wall-clock:** about one n4000 task, ≈ 1 h. **Largest uncertainty:** where λ sits at n1000 (above or at the knee changes q from ≈ 46 to 60).

## 5. Execution and holds (SF-RP)

1. Commit the code, test 15, this spec. Send the hashes to the ED head.
2. **Stage** `~/BQTF/runs/E-T21-SFRP-20261203/`: `code/` copied from `~/BQTF/runs/E21-E1-20261202/code/`, `sha256sum -c SHA256SUMS`; the 9f2476f sampler kept as `orig/Individual_Sampler_PMALA_Augmented_9f2476f.R`; the patched copy in place at `code/method/individual/Individual_Sampler_PMALA_Augmented.R`; the scripts staged from their committed blobs (`proto_rp_run.R` as `proto_rp_run_v1.R`). All sha256 recorded in LOG.md.
3. **Checks and smoke** (Slurm jobs): test 15, test 11 on the copy, the repro check (fixed, gamma_rate, p1, p2 with σ learned, and fixed, p2 with σ fixed, `identical()` to 9f2476f), and the smoke (index 0). **STOP and report** to the ED head.
4. **Gates before the pilot:** (a) the ED head's review of the diff ("go"); (b) **kernel hold H01**: no RP pilot fit until the ED head confirms the patched shared C++ kernel (`line_core`) and its hash; the pilot then runs on a fresh snapshot with that kernel, and the smoke (on the unpatched kernel) is timing evidence only and is rerun in the pilot; (c) SF-G's comparator files exist on the same kernel.
5. **Pilot:** the 24 tasks. **Read** with `proto_rp_read.R` (on the ED head's OK) and report the per-cell and overall verdicts, the spread lines, core-h per job, q, λ̃, σ_or and the shares below ℓ_n and below ϱ.

## 6. Gaps and flags (T25; PLAN_FINAL D4)

**Type 1 (accepted kinds), in addition to SF_SPEC §9's:**
- **Test 15's (c) and (d) run at α = 2.75, not 1.** At α = 1 the posterior of λ keeps the prior's λ^{−α−1} tail (the likelihood is positive at polynomial θ), so E[λ | y] = ∞ and an IS reference has infinite variance at tiny n (Astra-SF SF-13). α = 1 itself is tested exactly in (b) (the λ | U draw and the weights against quadrature, at n = 4 and at the n = 1000 constants) and is the runtime default. The code path is the same for every α.
- **The posterior of λ has an α = 1 Pareto tail at every n**, so E[λ | y] is infinite. At n ≥ 1000 its mass is negligible (it is weighted by the likelihood of the best degree-k polynomial fit). We report medians (λ̃) only; R̂ and ESS on λ and log λ are SF_SPEC's gating statistics and are expected to be unaffected.
- **The scalar branch (m ≤ α)** integrates on a finite range (SF-11); it is never used at these n (m = n − 3 ≫ α).
- **M1 in RP** (§2): an extra exact θ move; it changes mixing only.
- **Raw λ at fixed σ_or:** the knee on the unit-scale penalty σ₀λ is σ_or·2ℓ_n, i.e. κ_u = σ_or·κ ≈ 1.33e-5 (Q5); Theorem II holds for every fixed κ > 0. Exact, as in SF_SPEC §3.

**Type 2: none.** RP claims only the headline rate of Theorem II(ii); no faster rows.

**Condition (T).** The designs are independent Gaussian noise with sd in [¼, ½], so (M) holds and gives (T)(H, t) at every fixed σ₀ (rulings: (M) ⇒ (T), PROVED), as SF_SPEC §9. Theorem II(ii)'s hypotheses hold at σ₀ = σ_or.

**FLAG (D4, HQ §4b): the fixed σ is an oracle, not a product configuration** — inherited from SF_SPEC §9 unchanged. RP with σ learned has no theorem and is refused by the sampler.

**Not exercised.** As for Gg, the sub-floor mass p_n is invisible at these n. What the pilot can show is RP's behaviour around the knee: Pareto-like above it (n1000) and pinned at it (n4000, if λ̃ is below ϱ there).
