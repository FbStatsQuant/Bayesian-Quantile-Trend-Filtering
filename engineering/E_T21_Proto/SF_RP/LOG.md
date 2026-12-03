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

- **Sol review** (codex gpt-6.2-sol, high; read only) of a4bbab9: weights, Gamma shapes, U = 0 laws and the ASIS term correct ("nothing
  wrong in item 3"). Numerical findings fixed before any run:
  - `rtgamma_lower` can stall when the knee is just past k₊'s mode → new `rtgamma_lower_rp` (envelope only ≥ ~1 sd past the mode, else
    log-upper-tail inverse CDF); the shared `rtgamma_lower` is untouched (existing callers keep their RNG path). Tested in 15(a).
  - `rtgamma_upper` guard: nudge only a finite miss within 1e-10 of u; otherwise stop (no fabricated draw).
  - RP inputs: finite positive scalars (`sigma_fixed`, `floor_kappa`, `rp_alpha`), knee and start checked.
  - The positive-roughness guard runs only when λ is sampled and m ≥ α (only then is U = 0 improper).
  - Scalar branch root tolerance relative to the range.
  - Test 15(b) also checks the test's closed-form log mass and E[λ | U] against quadrature (they feed the IS references of (c), (d)).
  - WRONG block controls run with the block alone (in (c) and in (d) with `asis = FALSE`), so a correct ASIS move cannot attenuate them;
    the sampler-level ASIS-Jacobian control (block exact, ASIS on) is reported; the ASIS control is gated in (c), where ASIS runs alone.

## Slot use

| Job | Script | Indices | Tasks | Purpose |
|---|---|---|---|---|
