# E-T21 P2 lead: run log (prototype 1, P2 arm + shared G arm)

NOTS run folder: `~/BQTF/runs/E-T21-P2-20261203/`. Job-name prefix `bqtf-t21-p2`. Slot cap 200.

## 2026-12-03: staging

- `code/` copied from `~/BQTF/runs/E21-E1-20261202/code/`; `sha256sum -c SHA256SUMS` passes (7 files).
- `code/method/individual/Individual_Sampler_PMALA_Augmented.R` sha256 `2d179ae9…fa63` equals the repo's
  `engineering/E21_Hier_Lambda/sampler/Individual_Sampler_PMALA_Augmented.R` at HEAD (last changed 9f2476f). No sampler change.
- Copied from `engineering/E_T21_Audit/proto1/` (HEAD blobs, LF), unchanged:
  - `proto1_run.R` as `proto1_run_v1.R` (sha256 `1b37071c…6f56`);
  - `proto1_task.sh` (`57e78158…0e02`);
  - `proto1_read.R` (`ec61044d…3307`).
- Slurm scripts `p2_n1000.slurm` (4G, 1:30:00) and `p2_n4000.slurm` (6G, 2:00:00), this folder; commons, 1 CPU,
  `PROTO1_RUN=E-T21-P2-20261203`, logs to the run folder's `logs/`. Submitted from the run folder with `--array` on the command line.

## Slot use

| Job | Script | Indices | Tasks | Purpose |
|---|---|---|---|---|
| 3051483 | p2_n1000.slurm | 0,1 | 2 | smoke: G and P2, VS n1000, chain 0 |
| 3051509 | p2_n1000.slurm | 2-7,16-23,32-47 | 30 | Blocks A + B, n1000 (P8 standing approval) |
| 3051510 | p2_n4000.slurm | 8-15,24-31 | 16 | Block A, n4000 (P8 standing approval) |
| 3051674 | p2g5_n1000.slurm | G5 0-3,8-11 | 8 | G5 comparator, S n1000 seeds 1-3 (HQ P8; reported, not gating) |
| 3051675 | p2g5_n4000.slurm | G5 4-7 | 4 | G5 comparator, S n4000 seed 1 (HQ P8; reported, not gating) |
| 3051834 | p2_read_v1.slurm | - | 1 | v1 read (post-processing) |
| 3051908 | i4.slurm | I4 0-1 | 2 | diagnostic I4: P2 VS n4000 ch0-1, asis_q 25/50/100 (HQ P8) |
| 3052215 | i4_read.slurm | - | 1 | I4 read (post-processing, results only) |

## 2026-12-03: smoke result (job 3051483, node bb2u16c1)

| Task | Elapsed | TotalCPU core-h | Quote | Ratio | MaxRSS | q | λ̃ (burn) | σ̃ (burn) | floor share | MSE (1 chain) | acc | δ |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 0: G VS n1000 ch0 | 8:26 | 0.139 | 0.19 | 0.73 | 1.06 GiB | 51 | 1.0e4 | 0.138 | n/a | 0.00299 | 0.506 | 0.0598 |
| 1: P2 VS n1000 ch0 | 8:08 | 0.134 | 0.18 | 0.75 | 1.02 GiB | 46 | 1.4e4 | 0.139 | 0 | 0.00332 | 0.490 | 0.0619 |

- Both under 1.5×; q equals the spec's predicted 51 / 46. ℓ_n = 1e-4·1000^2.5 ≈ 3162, so P2's λ̃ ≈ 1.45e4 sits well above the floor.
- ESS (chain 0): G θ med/p05 2564/1464, ‖Dθ‖₁ 776, loglik 3674, λ 828; P2 2411/1445, 731, 2892, 789.
- Single-chain MSE ratio P2/G = 1.11 (not the rule; the rule uses the 4-chain pooled mean). Watch item, not a stop.
- Under HQ's P8 standing approval (replacing the smoke stop), the remaining 46 tasks were launched at once.

## Units and comparator (alignment register R2, R13; ED head 12-03)

- **Units (R2).** y is used in the designs' native units, as `simulate_data` returns it. Neither the runner nor the sampler rescales y.
  Both arms put their prior on raw λ (`prior_scale = "none"`). P2's floor is κ = 1e-4 on raw λ, which is **not unit-equivariant**:
  with σ learned, the unit-scale floor is σκ and moves with σ (σ̃ ≈ 0.138–0.139 in the smoke). This is the accepted type-1 gap (rulings Q5; D4).
- **G arm (R13).** Gamma(a0 = 1, b0 = 1e-3) on raw λ on **both** designs, `hyper = "fixed"`, on the same E-21 kernel as P2
  (sampler 9f2476f: cap fix, line rule, δ frozen). On S this differs from the paper's b0 = 5e-4. b0 = 1e-3 is the value the paper
  selected on VS. The comparator is frozen with the rule (PROTOTYPE1_SPEC §2); HQ confirmation of the S choice is pending.
- **Reader.** `proto1_read_p2.R` (this folder) is the frozen reader plus one assertion: G and P2 share the truth vector and the
  chain seeds in every case. The rule and its constants are unchanged.

## 2026-12-03: G5 secondary comparator (HQ ruling P8; reported, not gating)

- G5 = Gamma(1, 5e-4) on raw λ (the paper's S constant), otherwise identical to G. The frozen rule still uses G = Gamma(1, 1e-3).
- `proto1g5_run.R` is a copy of `proto1_run.R` with `proto1g5_tasks()` (the G rows of `proto1_tasks()` with signal S, relabelled G5)
  and B0["G5"] = 5e-4. Cells, data seeds and chain seeds are those of the paired G and P2 tasks. Output: `out_g5/G5_*.rds`.
- Scope is **12 tasks, not 16**: S n1000 s1 ch0-3 (4), S n4000 s1 ch0-3 (4), S n1000 s2/s3 ch0-1 (4).
- Staged as `proto1g5_run_v1.R` (sha256 `3c112645…e41b`) and `p2g5_task.sh` (`f29ecb4c…3a4f`). No smoke test (only the constant changes).

## Adviser findings: lead decisions (alignment register df42734, via the ED head)

| Item | Decision | Reason |
|---|---|---|
| P2 arm aligned (a0 = b0 = 1, κ = 1e-4 asserted, prior_scale none, δ frozen, sampler 9f2476f) | No change | No MISALIGNMENT found |
| R2 units lines | Adopted (section above) | A condition of the accepted type-1 gap (Q5, D4) |
| R13 G definition | Adopted (section above) | It makes the comparator explicit; HQ confirmation of S at 1e-3 is pending, and G5 was added by HQ (P8) |
| Report every cell as found (VS n1000 per-chain ratio ≈ 1.13 heads-up) | Adopted | The rule is frozen; no constant changes |
| Report n_sigma_guard per cell | Adopted | The reader already prints it |
| Optional: reader asserts identical truth and chain seeds across arms | Adopted in `proto1_read_p2.R` | A cheap guard against mispaired files; the rule is unchanged |
| Register pass 2 (9287074): `proto1_read_p2.R` printed neither the HQ spread lines nor the G5 ratios | Adopted: added to `proto1_read_p2.R` (optional 3rd argument G5_DIR; one spread line per Block A cell against G, plus G5 on S cells, in P3's format) | I did not reuse P3's reader: P2's `out/` holds both G and P2, so its ARM_DIR + G_DIR scan would load the G files twice. Verdict code (rule, constants, checks, decision) is byte-identical to the frozen reader; the diff is the G5 load, the pairing assertion (now G and G5), the spread lines and per-arm core-h |
| Astra-H H07 (exact roster) | Adopted (mandatory) | The reader stops unless every expected (case, arm) set is present, with chain ids exactly 0-3 / 0-1 once each and the specified seeds |
| Astra-H H08 (floor sanity) | Adopted (mandatory) | Check 4 requires a finite positive floor and floor shares in [0, 1] for every P2 chain |
| Astra-H H09 (comparator gating) | Adopted (mandatory) | G gates only via a complete set with a finite positive MSE; non-finite G mixing diagnostics print a flag |
| Astra-H H10 (coverage label) | Adopted (mandatory) | Labelled "chain-average (exploratory)"; a pooled interval needs data the v1 files do not keep |
| Astra-H H11 (ESS per core-h) | Adopted (mandatory) | Printed for U, loglik, λ, σ, θ median and θ p05 |
| Astra-H H01 (line_core) | Scan only, as the ED head directed | The kernel fix is with HQ/ED. The reader prints max abs θ (41 traced indices, all draws), max abs posterior mean, and max/median of U per cell and arm |
| CW Fable §6 A4 (store y; assert identical across arms) | Adopted for v2 (runner stores `y`; the v2 reader asserts it) | v1 files do not hold `y`; v1's data identity rests on the same generator call and seed, plus the identical truth check |
| CW Fable §6 I1, I3, I10 | Adopted (I3 at 60,000 burn-in sweeps at n = 4000, not 20,000) | See VS_PILOT_V2_SPEC.md §8 |
| CW Fable §6 I2 (starts at multiples of ℓ_n via lambda_init) | Declined | It does not bracket G at n = 4000; 1000ℓ_n is far outside any v1 equilibrium; it gives no θ or σ dispersion. See spec §8 |

## 2026-12-03: v1 read (job 3051834 on a compute node; reader `proto1_read_p2.R` at 9d15e3e, sha256 `519fb0bc…33c9`)

Roster ok: 20 sets, 60 files, chain ids and seeds as specified. All 60 tasks exit 0. Total 21.62 core-h (G 10.51, P2 6.91, G5 4.19).

| Cell | MSE G | MSE P2 | P2/G | R̂ P2 (U, loglik, λ, σ, θ max) | Pooled ESS P2 (U, loglik, λ, θ p05) | Verdict |
|---|---|---|---|---|---|---|
| S n1000 | 0.002382 | 0.001218 | 0.511 | 1.0034, 1.0008, 1.0036, 1.0001, 1.0028 | 2469, 10906, 2277, 7254 | **PASS** |
| S n4000 | 0.002141 | 0.000537 | 0.251 | **1.0118**, 1.0040, **1.0122**, 1.0000, 1.0082 | 1738, 5334, 1511, 5131 | **FAIL** (R̂) |
| VS n1000 | 0.003001 | 0.003377 | **1.125** | 1.0021, 1.0018, 1.0021, 1.0000, 1.0033 | 2744, 10425, 3071, 6551 | **FAIL** (MSE) |
| VS n4000 | 0.002145 | 0.001405 | 0.655 | **1.2162**, 1.0025, **1.2470**, 1.0000, **1.0136** | 410, 5943, **299**, 3956 | **FAIL** (R̂, ESS) |

**Decision: P2 passes 1 of 4 Block A cells; P2 does NOT meet the pre-registered rule.**

- **G (no verdict):** R̂ and ESS ok in three cells. At VS n4000, G's R̂ fails on θ max: 1.0210 at index 3600.
- **Spread, P2/G:**
  - VS n1000: seeds 1.125 / 1.022 / 1.043; mean 1.064; range 1.022–1.125.
  - S n1000: seeds 0.511 / 0.114 / 0.402; mean 0.343.
  - VS n4000: chains 0.640–0.664 (chain spread only).
  - S n4000: chains 0.242–0.264 (chain spread only).
- **Spread, P2/G5 (S, reported):**
  - S n1000: seeds 0.547 / 0.134 / 0.476; mean 0.386.
  - S n4000: pooled 0.287; chains 0.281–0.299.
- **G5 MSE:** 0.002227 at S n1000 and 0.001873 at S n4000. G5 is better than G on S at both n.
- **q, λ̃, σ̃ per cell (G | P2):**

  | Cell | q (G \| P2) | λ̃ (G \| P2) |
  |---|---|---|
  | VS n1000 | 51–52 \| 45–46 | 9.9e3 \| 1.46e4 |
  | VS n4000 | 120–123 \| 48–50 | 4.6e4 \| 4.4e5 (still falling) |
  | S n1000 | 43 \| 14 | 1.75e4 \| 5.6e5 |
  | S n4000 | 121–123 \| 16–17 | 4.6e4 \| 2.3e7 |

  σ̃ is 0.137–0.139 everywhere on seed 1 (0.133–0.135 on seeds 2–3).
- **Floor share, σ-guard and H01 scan:** floor share 0 in every P2 chain, and σ-guard 0 in every chain. The H01 scan found no outlier: max |θ| traced ≤ 4.15 (VS, max |truth| 4.00) and ≤ 1.29 (S, max |truth| 1.00).
- **Drift:** P2 at VS n4000 is not at equilibrium. Burn-in-to-retained λ ratio is 1.65–1.78, and retained quarter medians fall 20–31% (Q4/Q1 0.69–0.80). Every other arm × cell chain is within about 10% (P2 S n4000 Q4/Q1 0.88–1.14).
- **Coverage, chain-average (exploratory):** P2 0.928 / 0.887 / 0.912 / 0.800 on VS n1000 / VS n4000 / S n1000 / S n4000; G 0.91–0.96.
- **Core-h per chain:** G 0.13–0.165 (n1000) and 1.00–1.08 (n4000); P2 0.105–0.16 (n1000) and 0.53–0.68 (n4000); G5 0.13–0.15 (n1000) and 0.77–0.78 (n4000).
- Full output stays in the NOTS run folder under `read/`. The rds files and the CSV were copied to a PC scratch folder and are not committed.

## 2026-12-03: VS pilot v2 spec (HQ P8)

`VS_PILOT_V2_SPEC.md`, the runner `proto2_run.R` and the reader `proto2_read.R` (parse-checked; a NOTS fixture test comes before launch) are in this folder. Not launched. The launch waits for the ED head's confirmation and the approved line_core patch (hash placeholder).

## 2026-12-03: diagnostic I4 (HQ P8; separate from v1 and v2)

- The CW Fable's hypothesis: the ASIS grid {10, 20, 40} is badly placed at VS n4000, where the effective dimension is about 50.
- Run: P2, VS n4000, seed 1, chains 0-1, v1 chain seeds, v1 snapshot (current kernel), asis_q = c(25, 50, 100). Everything else at v1 settings.
- Files: `i4_asisgrid_run.R` (staged as `i4_asisgrid_run_v1.R`, sha256 `6b77adaf…3625`), `i4_task.sh`, `i4.slurm` and `i4_read.R`. Output in `out_i4/`.
- Job 3051908, 2 tasks.
- The v2 launch is held until I4 reads out. The v2 spec was already committed (d71816b) before the hold arrived. Any grid change will go in as a new commit with I4's result in its rationale.
| Astra-H H28 (read jobs could report success after a reader error) | Adopted (mandatory) in `p2_read_v1.slurm` and `i4_read.slurm` | `set -e`; stale outputs removed first; an empty sacct file or a missing CSV stops the job; any Rscript failure exits non-zero. The v1 read (job 3051834) ran before this fix, but its log shows "prep exit=0" and "read exit=0", so its output stands. It will be re-run with the fixed job, and the output compared |
| ED H01 patch (73256b9, prox_admm_metric.cpp sha256 `ce4cf22c…9ad1`) | v2 uses it, from a fresh snapshot `E-T21-P2-V2-20261203/code/`; spec §6 updated | Per the ED head. The v1 snapshot is untouched; I4 stays on it |
| ED correction: the max abs θ scan does not detect H01 | Noted | The max abs θ per cell stays in the reports as a basic sanity check only |
| CW Fable §7 (8255184) on H09 | Recorded | **No v1 verdict depends on the loosened check 4.** In the v1 read every G set was complete (4 or 2 chains, roster ok), with a finite positive MSE and every judged G summary finite; no "G FLAG" line was printed. The old check 4 (`finite_ok(g)`) gives the same four verdicts |
| CW Fable §7 advisory: largest one-sweep loglik fall per chain as the H01 sanity line | Adopted in `proto1_read_p2.R` and `proto2_read.R` | It is sharper than max abs θ, and the loglik traces are already saved. It is printed per chain with each chain's loglik median. It will be in the re-run v1 read |

## 2026-12-03: v2 scope widened to n = 4000, VS + S (HQ P8); wind-down

- The spec was renamed with `git mv` from `VS_PILOT_V2_SPEC.md` to `PILOT_V2_SPEC.md`. Its scope is now n = 4000, VS and S, for all arms; VS n1000 is out.
- It is committed as it stood when the tightened order arrived, marked **DRAFT, NOT LAUNCHED**. It holds the S ladder, the 60,000 burn-in for both designs, the requote (lead P2 35.2 core-h, all arms 60.4) and the I4 grid placeholder.
- **Not yet updated to the widened scope, per the order (no new code):** the committed runner `proto2_run.R` and reader `proto2_read.R` still implement the earlier VS draft (n = 1000 + 4000, Block B). They must be aligned to PILOT_V2_SPEC §2–3 before any launch.
- **Not done (no SSH, then the wind-down):**
  - the v2 snapshot on NOTS;
  - staging the H28-fixed read jobs;
  - the v1 re-read with the H28 job.
- **Pending on NOTS:**
  - I4, job 3051908 (2 tasks; submitted 09:4x, before the outage);
  - read job 3051834, which finished before the outage (its output was already fetched and reported).

## 2026-12-03: diagnostic I4 result (job 3051908; read job 3052215, `i4_read.slurm` with H28 at 3da6d53/b2e63ad)

- Both I4 tasks ran on node bb2u14c1, exit 0, 33:55 and 33:40 TotalCPU. The read job exited 0 ("i4 read ok").
- v1 chains 0-1 ran on bb2u22c1, so the core-h comparison mixes node speed with the grid.

| P2 VS n4000, seed 1 | v1 ch0 {10,20,40} | v1 ch1 | I4 ch0 {25,50,100} | I4 ch1 |
|---|---|---|---|---|
| core-h | 0.675 | 0.671 | 0.565 | 0.561 |
| q | 50 | 49 | 50 | 49 |
| λ̃ burn / λ̃ retained | 7.20e5 / 4.37e5 | 7.61e5 / 4.42e5 | 7.22e5 / 4.32e5 | 7.51e5 / 4.55e5 |
| eq ratio (λ̃ burn / retained median) | 1.650 | 1.722 | 1.670 | 1.651 |
| retained-quarter λ drift Q4/Q1 | 0.796 | 0.685 | 0.833 | 0.818 |
| ESS λ (per core-h) | 102 (150) | 43 (65) | 113 (201) | 107 (191) |
| ESS U (per core-h) | 137 (204) | 60 (90) | 135 (238) | 129 (229) |
| ESS loglik (per core-h) | 1538 (2279) | 1323 (1971) | 1558 (2755) | 1054 (1879) |
| ESS θ p05 (per core-h) | 859 (1272) | 846 (1260) | 885 (1565) | 839 (1495) |
| MSE | 0.001425 | 0.001406 | 0.001414 | 0.001410 |

**Split-R̂ over the 2 chains:**

| | U | loglik | λ | σ | θ max | pooled MSE |
|---|---|---|---|---|---|---|
| v1 | 1.2133 | 1.0023 | 1.2355 | 1.0000 | 1.0138 | 0.001415 |
| I4 | 1.1483 | 1.0074 | 1.1607 | 1.0001 | 1.0242 | 0.001409 |

**Lead P2 reading (diagnostic, no rule): inconclusive, not a clear confirmation.**
- **MSE is unchanged.**
- **λ ESS per core-hour went from 65–150 to 191–201.** That gain rests mostly on v1 chain 1's low ESS (43). Chain 0's raw λ ESS rose only from 102 to 113. U's ESS is unchanged in chain 0 and doubled in chain 1.
- **The per-core-hour gain also folds in about 16% lower core-h,** and part of that is a different node.
- **The transient is untouched.** The eq ratio is 1.65–1.67 under both grids, λ still drifts within the retained draws (Q4/Q1 0.82–0.83), and the 2-chain λ R̂ is 1.16 against 1.24.
- **Conclusion:** at VS n4000 the binding problem is the burn-in transient, which the grid does not fix. ESS from non-stationary chains is not a reliable efficiency measure.
- **Next:** HQ decides on the grid. The PILOT_V2_SPEC draft is left as is (§2 placeholder).
