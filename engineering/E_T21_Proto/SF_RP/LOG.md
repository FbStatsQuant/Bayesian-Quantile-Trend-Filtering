# E-T21 lead SF-RP (soft floor, ramp-Pareto): log

Lead SF-RP (OWNER_RULES E26; added 12-03 by Felipe's order via HQ). Reports to the Engineering head.
NOTS run folder: `~/BQTF/runs/E-T21-SFRP-20261203/`. Job-name prefix `bqtf-t21-sfrp`. Slot cap 120.

## 2026-12-03: code

- `sampler/Individual_Sampler_PMALA_Augmented_rp.R`: a copy of the shared sampler at 9f2476f with `hyper = "rp"` (merged.tex prop:v6, X4).
  - New functions: `rp_knee`, `rp_ramp`, `rp_lprior_eta` (ASIS term incl. the Jacobian), `rtgamma_upper` (exact upper-truncated Gamma:
    tangent envelope or log-lower-tail inverse CDF with a guard), `rp_tail_Z` / `rp_plus_scalar` (k₊ when m ≤ α), `rp_log_I` (log I±),
    `rp_lambda_draw` (Block 3 mixture), `test_rp` (test 15, added to `run_tests()` after test 13).
  - `gibbs_pmala_aug`: new arguments `rp_alpha = 1`, `test_rp_wrong = "none"` (test hook only). Four original lines change: the signature,
    the allowed-hyper `stopifnot` (adds `rp`), the end-of-warm-up guard (`p4 || rp`), and the return (`out <- list(...)`, plus `out$rp` under
    "rp" only). Under "rp": `prior_scale = "none"`, `sigma_fixed` and `rough != "m2"` are required; λ starts at ϱ unless `lambda_init` is
    given; ASIS gets the RP term with no floor.
- Scripts: `proto_rp_run.R` (from SF-G's `sf_run.R` v2, 19ca7b4; common helpers verbatim), `proto_rp_read.R` (from `sf_read.R` 19ca7b4;
  PROTO = RP; Astra-SF SF-10 and SF-12 applied), `rp_tests.R`, `rp_repro.R`, `rp_task.sh`, `rp_check.slurm`, `rp_n1000.slurm`, `rp_n4000.slurm`.
- Spec: `SF_RP_SPEC.md`, an addendum to SF-G's `SF/SF_SPEC.md` (19ca7b4).
- Static review by Astra-SF (in `SF/ALIGNMENT_REVIEW_ASTRA_SF.md`) of the working draft: kernel looks right; **SF-13 adopted** before any
  run: test 15 (c), (d) moved from α = 2.5 to α = 2.75 (2α > m + 2), so the IS reference for E λ has finite variance. SF-11 (scalar branch
  finite range) accepted as type 1.

## Slot use

| Job | Script | Indices | Tasks | Purpose |
|---|---|---|---|---|
