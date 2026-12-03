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

## 2026-12-03: smoke result (job 3051483, node bb2u16c1)

| Task | Elapsed | TotalCPU core-h | Quote | Ratio | MaxRSS | q | λ̃ (burn) | σ̃ (burn) | floor share | MSE (1 chain) | acc | δ |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 0: G VS n1000 ch0 | 8:26 | 0.139 | 0.19 | 0.73 | 1.06 GiB | 51 | 1.0e4 | 0.138 | n/a | 0.00299 | 0.506 | 0.0598 |
| 1: P2 VS n1000 ch0 | 8:08 | 0.134 | 0.18 | 0.75 | 1.02 GiB | 46 | 1.4e4 | 0.139 | 0 | 0.00332 | 0.490 | 0.0619 |

- Both under 1.5×; q equals the spec's predicted 51 / 46. ℓ_n = 1e-4·1000^2.5 ≈ 3162, so P2's λ̃ ≈ 1.45e4 sits well above the floor.
- ESS (chain 0): G θ med/p05 2564/1464, ‖Dθ‖₁ 776, loglik 3674, λ 828; P2 2411/1445, 731, 2892, 789.
- Single-chain MSE ratio P2/G = 1.11 (not the rule; the rule uses the 4-chain pooled mean). Watch item, not a stop.
- Under HQ's P8 standing approval (replacing the smoke stop), the remaining 46 tasks were launched at once.
