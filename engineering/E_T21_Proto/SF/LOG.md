# E-T21 lead SF-G: run log (growing-shape Gamma Gg + shared fixed-σ comparators G, P2, G5)

NOTS run folder: `~/BQTF/runs/E-T21-SF-20261203/`. Job-name prefix `bqtf-t21-sf`. Slot cap 120 (ED, 12-03). Spec: `SF_SPEC.md`.

## 2026-12-03: scope and spec

- HQ P8 added lead SF (Gg, then ramp-Pareto). ED split the scope the same day: this lead is **SF-G** (Gg only) and owns the shared
  fixed-σ comparator arms; lead SF-RP builds ramp-Pareto and reads SF-G's comparator files read-only.
- Pre-registered before launch: SF_SPEC.md (fixed σ = σ_or(n), oracle; dispersed λ starts (½, 2, 8, 32)·ℓ_n; Gg with rough = "m1";
  comparator G gating, P2 and G5 reported; comparator-health INCONCLUSIVE at G max split-R̂ > 1.05; spread lines; cost ≈ 32 core-h).
- Code parse-checked on the PC only (`parse()` of sf_run.R and sf_read.R). No sampler change.

## Slot use

| Job | Script | Indices | Tasks | Purpose |
|---|---|---|---|---|
| 3051821 | sf_n1000.slurm | 0-2 | 3 | smoke: Gg, G, P2 at VS n1000 ch0 (fixed σ_or) |

## 2026-12-03: staging and smoke

- Spec committed 62705c7 (hash sent to the ED head before any fit). The Astra alignment review (ALIGNMENT_REVIEW_ASTRA_SF.md, not mine,
  untracked) passed the runner and found 3 reader misalignments (SF-07/08/10); the reader was hardened before launch, 0f7d491. Rule unchanged.
- `code/` copied from `~/BQTF/runs/E21-E1-20261202/code/`; `sha256sum -c SHA256SUMS` passes (7 files). Sampler sha256 `2d179ae9…fa63`
  = repo 9f2476f. Staged from HEAD blobs: `sf_run_v1.R` `b9f77c51…ac20`, `sf_task.sh` `7d8759f6…bb17`, `sf_n1000.slurm` `f53c23ef…ac20`,
  `sf_n4000.slurm` `cb2f59bc…639a`, `sf_read.R` (0f7d491) `b3f6f8d4…8912`.

## 2026-12-03: decisions on the Astra alignment review (ALIGNMENT_REVIEW_ASTRA_SF.md; advisers advise, the lead decides)

| Finding | Label | Decision | Reason |
|---|---|---|---|
| SF-07 reader pairing (chain IDs, seeds, starts) | MISALIGNMENT | **Fixed** (0f7d491) before launch | Rule 4 now needs exactly chains 0–3, the expected seeds, the requested starts and the starts after support handling, all paired with G. |
| SF-08 secondary ratios unvalidated | MISALIGNMENT | **Fixed** (0f7d491) | P2, G5, Block B and n4000 spread ratios print only for valid paired arms; otherwise NA. |
| SF-10 finite check too narrow | MISALIGNMENT | **Fixed** (0f7d491) | Coverage, width, share below ℓ_n and P2's floor share are checked; σ's R̂/ESS are the only structural NAs. |
| SF-09 σ_or differs between n | type 1 | **Adopted** as a spec note (SF_SPEC §3) | Each n is its own fixed-σ₀ comparison; no single-σ₀-sequence claim. The 0.03% difference is kept so σ₀ is the exact oracle at each n. |
| SF-01–SF-06 (z clipping, rounding guard, slice cutoff, line flat-segment limit, finite MCMC, MSE vs theorem estimand) | type 1 | **Accepted, no change** | Shared-kernel numerical devices already recorded (register R3, R7, R9; WRITEUP D:num); none changes the target. |
| SF-11 (RP scalar branch) | type 1 | Not mine | Lead SF-RP. |
| Leakage wording (zero share = diagnostic, not a check of II(ii)(a)) | suggestion | **Adopted** (SF_SPEC §5) | Correct and cheap. |

## 2026-12-03: decisions on ED advisories I1, I2, I3, I10, A4 (CW Fable register §6, 87092ea) and the ED priority note

- **SF-07, SF-08, SF-10 (mandatory):** already fixed in 0f7d491, before the ED note arrived; see the table above.
- **SF-09:** option (a), comparisons per size only, no claim across sizes. This was already written into SF_SPEC §3 in 0f7d491.
- **Kernel hold (H01):** acknowledged. **No pilot fit launches until the ED head confirms the patched kernel and its hash.** The smoke (job 3051821) ran on the unpatched 9f2476f snapshot and is reported for timing only. The pilot will run on a fresh snapshot with the patched kernel.

| Advisory | Decision | Reason |
|---|---|---|
| I1 burn-in λ trace and ratio | **Adopted.** | The runner already saves the full burn-in λ and U paths. The reader prints, per chain, the median λ over sweeps 5101–10000 divided by the retained median, and flags values outside [0.9, 1.1]. |
| I2 dispersed starts, e.g. (1.01, 10, 100, 1000)·ℓ_n | **Declined; keep (½, 2, 8, 32)·ℓ_n.** | Already pre-registered (62705c7) and shared with SF-RP. Chain 1 sits at Gg's prior mean, and the range brackets the comparators' λ̃ at n1000 and G's at n4000. A start at 1000·ℓ_n (1e8 at n4000) is the DET regime, where E25(c) says the kernel itself fails, so it would test a known kernel pathology rather than convergence. For Gg the λ draw is exact, so the starts test θ's burn-in travel, as SF_SPEC §4 says. |
| I3 longer burn-in or a pre-stated λ-median check | **Adopted the check; burn-in unchanged at 10,000.** | The I1 ratio is pre-stated as a reported flag. A frozen q only changes mixing, and rules 2 and 3 already judge mixing. A 20,000 burn-in at n4000 would raise the quote by about 30% with no stated failure to fix. |
| I10 λ on log scale; rank-normalised split-R̂ | **Adopted, gating.** | Rule 2 now also requires the rank-normalised split-R̂ (max of bulk and folded) ≤ 1.01 on U, the log-likelihood, λ and θ. Rule 3 adds pooled ESS of log λ ≥ 400. Comparator health uses the max of both R̂ forms. Both tighten the rule and were fixed before any pilot result was seen. |
| A4 store y; readers assert identical y | **Adopted.** | Runner v2 adds `y`, and nothing else. Rule 4 requires runner v2 and identical y across chains and arms. The v1 smoke outputs (in `out/`, no y) are timing evidence only. The pilot writes to `out_v2/` and reruns all 84 tasks, including indices 0–2 (about 0.45 core-h). |

## 2026-12-03: Astra-SF update (4462caf), HQ scope ruling, H01 kernel

- **HQ ruling on SF-09:** per-size comparisons only, no claim of a scale that varies with n, labelled an oracle pilot setting; any
  theorem-level use goes through TD. This is SF_SPEC §3 as written.
- **SF-10 (MISALIGNMENT, still open at 19ca7b4) — fixed.** `finite_ok` now includes the per-chain MSE, and every MSE must be > 0.
  Ratios and the cell verdict run only on arms that pass it.
- **SF-12 (MISALIGNMENT) — fixed.** The verdict loops over exactly the four preregistered Block A cases (VS/S × n1000/n4000, seed 1).
  A missing case is FAIL. Unexpected seed-1 cases are reported and ignored. "Works well" requires those four names, once each, all PASS.
- **H01 kernel.** New snapshot `code_v2/`, a fresh copy of the E1 snapshot (base `SHA256SUMS` passes) with `method/individual/prox_admm_metric.cpp`
  replaced by the repo file at 73256b9 (sha256 `ce4cf22c…59ad1`). `SHA256SUMS_v2` passes (7 files). The R sampler is unchanged at 9f2476f
  (`2d179ae9…fa63`). `sf_task.sh` (staged as `sf_task_v2.sh`) runs from `code_v2/`. `code/` (unpatched) is used only by the v1 smoke.
- **Hold:** no pilot launch until the ED head confirms that H01 test job 3051868 passed.

## 2026-12-03: NOTS SSH stop and ED wind-down (11:00 CT)

- NOTS refused SSH (ED, URGENT). The one background loop (squeue poll on 3051821) was stopped; no SSH or scp since.
- Wind-down: no new jobs or code. **Drafted, not launched:** the 84-task fixed-σ pilot (Gg, G, P2, G5), runner v2 on the H01-patched
  `code_v2/`, staged on NOTS (`sf_run_v2.R` `9fb7d5b6…dc34c70`, `sf_task_v2.sh` `9ccf1ec0…999be`, `sf_read.R` `a454e69d…fa412`).
  It stays unlaunched until a new go.
- **Pending on NOTS:** smoke job 3051821 (indices 0–2: Gg, G, P2, VS n1000 ch0; v1 runner; unpatched kernel; timing evidence only).
  After the NOTS all-clear: fetch its 3 results and sacct core-h, compare against the 0.445 core-h quote, record them here, and report.

## 2026-12-03: smoke result, job 3051821 (read after the NOTS all-clear; one fetch, no loop)

Runner v1, **unpatched** kernel (pre-H01), so this is **timing and sanity evidence only, not pilot data**. Single chain (chain 0, start ½ℓ_n), VS n1000, seed 1, σ fixed at σ_or(1000) = 0.13303.

| Task | Node | TotalCPU core-h | Quote | Ratio | MaxRSS | q (predicted) | λ̃ | λ̃ / 2ℓ_n | λ rel sd | share λ < ℓ_n | MSE (1 chain) | acc | δ | ESS θ med / p05 | ESS U | ESS loglik | ESS λ |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 0: Gg | bb2u19c1 | 0.167 | 0.17 | 0.98 | 1.04 GB | 60 (60) | 6.34e3 | 1.002 | 1.11% | 0 | 0.00298 | 0.480 | 0.0637 | 2674 / 1750 | 9460 | 2611 | 20000 |
| 1: G | bb2u19c1 | 0.155 | 0.14 | 1.11 | 1.06 GB | 52 (51) | 9.78e3 | 1.547 | 17.5% | 0 | 0.00300 | 0.496 | 0.0613 | 2624 / 1555 | 963 | 3133 | 1050 |
| 2: P2 | bb2u20c1 | 0.170 | 0.135 | 1.26 | 1.07 GB | 46 (46) | 1.45e4 | 2.288 | 18.2% | 0 (floor share 0) | 0.00334 | 0.505 | 0.0595 | 2493 / 1430 | 621 | 1808 | 640 |

- **Cost:** total 0.492 core-h against the 0.445 quote, **1.11×**. Every task is under 1.5× its own quote, so the gate of SF_SPEC §7 would have
  passed. Nothing was scaled up: ED wind-down, and the pilot stays unlaunched.
- **Sanity:** every exit is 0, and σ is fixed at σ_or in every arm.
  - P2's start was raised from 0.5ℓ_n to 1.01ℓ_n (3.19e3) as specified.
  - Gg pins λ at 1.002 × 2ℓ_n, with a relative sd of 1.1%, as predicted.
  - Gg's share of λ below ℓ_n is 0.
- **M1:** Gg's U ESS is 9,460, against 963 for G and 621 for P2 on the plain kernel. That is consistent with the E1 evidence behind the M1 decision.
- **Look only, not the rule** (one chain, unpatched kernel): the single-chain MSE ratio Gg/G is 0.993 and P2/G is 1.11. The fixed-σ comparator
  values match the learned-σ pilot: G 0.00299–0.00303 and P2 0.00332–0.00343.
- The 3 result files stay in `out/` on NOTS as v1 evidence. The pilot (84 tasks, v2, `code_v2/` with the H01 fix, which passed at 740032f) stays **unlaunched**.
