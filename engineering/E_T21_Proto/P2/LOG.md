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
