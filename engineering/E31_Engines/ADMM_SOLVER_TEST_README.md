# ADMM solver-variant test (E33 follow-up, HQ O17/E34 GO): pre-registered acceptance rule

**Status: written and committed before the job runs. The rule below is fixed; `admm_solver_test_read.R` applies it mechanically and prints `ADOPT <variant>` or `NO VARIANT PASSES`.**

## Why
In the E33 pilot (270 ADMM fits), 108 fits were discarded under the paper's rule (discard if any grid point fails): 15/90 at n = 500, 42/90 at n = 1000, 51/90 at n = 2000. All 156 failed grid points are PIQP `max iterations reached` at the 50,000-iteration retry (eps 1e-9); none is infeasible or numerical. The retry already rescued 265 of 421 first-try failures, after a median of 15,000–18,000 iterations. The test asks whether a solver setting clears the failures while keeping the paper's rule, without changing the fits that already converge.

## Job
`admm_solver_test.slurm` → `admm_solver_test.R` (414 array tasks), reader `admm_solver_test_read.R`. Inputs are the pilot results (`admm_pilot/`, `admm_pilot_summary/per_task.csv`), read only.

| Set | Tasks | Variants |
|---|---|---|
| failed | the 108 discarded pilot fits | **(i) `i_cap300k`**: eps 1e-9, a single solve capped at 300,000 iterations, only at the pilot's failed points. **(ii) `ii_tol1e8`**: eps 1e-8 (abs, rel, duality-gap abs and rel), caps 5,000 then 50,000, full 25-point path. **(iii) `iii_scalecost`**: eps 1e-9, caps 5,000 then 50,000, PIQP `preconditioner_scale_cost = TRUE`, full path |
| agree | 30 kept pilot fits: 10 per n, every top-of-grid pick with df > 0 first, then evenly spaced by index | `ref` (the production settings: 1e-9, 5,000 then 50,000), (ii) and (iii), full path |

**HQ additions:**
- **(a)** The 10 kept fits flagged top-of-grid with df > 0 at n ≥ 1000 (4 at n = 1000, 6 at n = 2000; all in the agree set) also solve λ = e^12.5 and e^13 under each of their variants. The reader reports the eBIC pick on HQ's n ≥ 1000 grid (log λ = 1, 1.5, …, 13) and whether it lies inside, below e^13.
- **(b)** For each of the 108 discarded fits, the reader reports the provisional eBIC argmin over the pilot's solved points, and counts any pick at log λ ∈ {0, 0.5} at n ≥ 1000.

## Definitions
- **Formerly failed points:** the 156 (fit, λ) points whose status in the pilot was not `solved`.
- **Rescued:** under the variant, the formerly failed point ends `solved`, with a finite θ.
- **New failure:** a point `solved` in the pilot that is not `solved` under the variant. This is counted over every point the variant re-solved, in both sets.
- **Agreement pairs:** for (ii) and (iii), each of the 30 agree fits is paired with its `ref` solve in this same job. The comparison uses the 25 pilot-grid points solved by both.
- **θ difference:** `max_i |θ_variant,i − θ_ref,i| / sd(y)`, using the fit's own y.
- **df at tol:** `#{|D³θ| > df_tol}` with the production `df_tol = 1e-6 (500/n)²`.
- **Selected λ:** the eBIC argmin over the 25 pilot-grid points, under the production rule.

## Acceptance rule (a variant must pass every line)
1. **Rescue:** at least **149 of the 156** formerly failed points rescued (≥ 95%).
2. **No new failures beyond the same budget:** at most **7** new failures.
3. **Selected λ identical:** in **all 30** agree fits, `ref` and the variant select the same grid point, and neither discards.
4. **df at tol agrees:**
   - identical at the selected point in all 30 agree fits; and
   - identical at **≥ 99%** of the points solved by both, over all 30 × 25 points.
5. **θ agrees:**
   - **≤ 1e-6** at the selected point in all 30 agree fits; and
   - **≤ 1e-5** at the 99th percentile over all points solved by both.

**Variant (i)** changes only the iteration cap, not the tolerance or the preconditioning. Lines 3–5 hold for it by construction, provided `ref` reproduces the pilot. That check requires that, at every agree-set pilot-grid point, `ref` gives the same status and the same df as the stored pilot path, with eBIC within 1e-6 relative. If `ref` does not reproduce the pilot, the reader prints `REF NOT REPRODUCIBLE`, and (i) is not adopted on this run.

## Winner
Among the variants that pass, the one with the **fewest production-equivalent iterations on the 156 formerly failed points** wins. This counts the iterations the production configuration would spend there:
- for (i): 5,000 plus the iterations of the 300,000-capped solve (a failed point counts as 305,000);
- for (ii) and (iii): the recorded first-try plus retry iterations (a failed point counts as 55,000).

Ties within 5% are broken by the median seconds per solve at n = 2000.

## After the test
- If a variant is adopted, it becomes a one-line change in `cfg$admm`: the retry cap, the tolerance, or a new `scale_cost` field passed to `qtf_lp_solve`. The cycle keeps the paper's discard rule.
- If none passes, the ED takes options (B), exclude the failed λ, and (D), keep the discards, to HQ with the diagnosis numbers.
- The reader also reports, for information only (not part of the rule):
  - iterations and seconds per solve at each n;
  - θ and df agreement between (i) and (ii)/(iii) on the points both rescued;
  - the picks of the rescued discarded fits.

## Cost
414 tasks, 1 CPU, 2 GB, 2 h limit each, E29 guard.

The estimate assumes about 1 ms per PIQP iteration at n = 2000, inferred from the pilot (mean fit 83 s, max 203 s).
- **Expected total: 6–10 core-h.**
- **Worst case: about 16 core-h,** if every point in (i) runs to 300,000 iterations and (ii) and (iii) help nowhere.
- **Wall:** under 1 h once the array starts. The longest task is a fit with 5 failed points at n = 2000 under (i), about 25 min.
