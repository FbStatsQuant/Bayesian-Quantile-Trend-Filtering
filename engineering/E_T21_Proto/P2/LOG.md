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
