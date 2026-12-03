# E-T21 P4 lead: run log (P4, capped Gamma on K(λ), headline only)

NOTS run folder: `~/BQTF/runs/E-T21-P4-20261203/`. Job-name prefix `bqtf-t21-p4`. Slot cap 200.

Defaults (Theory R1 rulings, 7a905f8): raw λ independent of σ, σ learned (type-1 gap), r = 3, v = 1, fixed β = 1, κ = 1e-4.
Only the headline rate is claimed, so β = 1 is not a type-2 gap. In unit-scale terms β_u = σ₀^{1/r}·β (AUDIT §2); at σ ≈ 0.14 that is
β_u ≈ 0.52. Engineering notes this only; it is not a gap under the headline-only claim.

**Units (register R2).** y is used in its native units, with no rescaling: neither the sampler nor `proto_p4_run.R` rescales y, and the
designs' generator fixes the scale (σ̃ ≈ 0.14). κ = 1e-4 is on raw λ, so the default is **not unit-equivariant**: under y → cy the
equivalent raw penalty is λ/c, but the floor κn^{r−1/2} and the rate β on K(λ) stay put.

## 2026-12-03: staging

- `code/` copied from `~/BQTF/runs/E21-E1-20261202/code/`; `sha256sum -c SHA256SUMS` passes (7 files).
- The snapshot sampler's sha256 `2d179ae9…fa63` equals the repo's
  `engineering/E21_Hier_Lambda/sampler/Individual_Sampler_PMALA_Augmented.R` (last changed 9f2476f). No sampler change.
- Copied from this folder at e030e37 (HEAD blobs, LF):
  - `proto_p4_run.R` as `proto_p4_run_v1.R` (sha256 `fda61639…c82f`);
  - `p4_test9_powered.R` (`c402c47c…d38e`), `proto_p4_read.R` (`32b0fd09…6ece`), `p4_task.sh` (`3c1cc6b0…6726`);
  - `p4_n1000.slurm` (4G, 1:30:00), `p4_n4000.slurm` (6G, 2:00:00), `p4_test9.slurm` (2G, 0:30:00); commons, 1 CPU.
- Task grid `proto_p4_tasks()`: the proto1 cells, data seeds and chain seeds, P4 arm only. 24 tasks.
  - n1000: 0-3 (VS s1), 8-11 (S s1), 16-23 (Block B: VS s2, VS s3, S s2, S s3; 2 chains each).
  - n4000: 4-7 (VS s1), 12-15 (S s1).

## Slot use

| Job | Script | Indices | Tasks | Purpose |
|---|---|---|---|---|
| 3051491 | p4_test9.slurm | – | 1 | powered test 9 |
| 3051492 | p4_n1000.slurm | 0 | 1 | smoke: P4, VS n1000, chain 0 |
| 3051575 | p4_diag9.slurm | – | 1 | diagnostic for the two non-passing test-9 checks |
| 3051635 | p4_n1000.slurm | 1-3, 8-11, 16-23 | 15 | pilot, n1000 (Block A + B), ED head GO 12-03 |
| 3051636 | p4_n4000.slurm | 4-7, 12-15 | 8 | pilot, n4000 (Block A) |
| 3051687 | p4_g1_tests.slurm | – | 1 | gate G1: test 9 v2 + sampler-level P4 test (HQ-approved) |

## 2026-12-03: powered test 9 (job 3051491, 31 s, ≈ 0.009 core-h)

Script `p4_test9_powered.R`; n = 1000, r = 3, m = 997, v = 1. Three seeds per row. Every correct chain stays on [ℓ, ∞).

| Row | β, κ | S | M | Correct: acc, KS p (3 seeds) | WRONG: KS p vs target |
|---|---|---|---|---|---|
| T9-free (control) | log n, 1e-4 | m/1e5 | 2e5 | 0.28; **5e-7**, 0.012, 0.32 | 0, 0, 0 |
| **T9-bind (powered)** | log n, 1e-2 | (sh−1)/ℓ | 2e5 | 0.61; 0.75, 0.68, 0.24 | **0, 0, 0** |
| T9-tang (tangent branch) | log n, 1e-2 | 1.05(sh−1)/ℓ | 5e4 | 0.76; 0.84, 0.98, 0.52 | ≤ 1e-65 |
| PIL-bind | 1, 1e-4 | (sh−1)/ℓ | 5e4 | 0.75; 0.39, 0.41, 0.76 | ≤ 1e-67 |
| PIL-VS (λ ≈ 1e4) | 1, 1e-4 | (sh−1)/1e4 | 5e4 | 0.73; 0.66, 0.46, 0.017 | ≤ 1e-66 |
| PIL-S (λ ≈ 1.5e4) | 1, 1e-4 | (sh−1)/1.5e4 | 5e4 | 0.76; 0.022, 0.86, 0.56 | ≤ 1e-56 |
| PIL-smooth (λ ≈ 5e5) | 1, 1e-4 | (sh−1)/5e5 | 5e4 | 0.92; 0.89, 0.54, 0.23 | ≤ 2e-6 (report only) |

- Batch-means z for E[η] of the correct kernel: all |z| ≤ 2.4.
- The script's verdict was **FAILED**, on two of 42 checks:
  - the T9-free correct kernel, seed 1: KS p = 5e-7;
  - the T9-bind WRONG chain, seed 2, against the proposal law: KS p = 3.8e-4.
- The WRONG kernel fails in all 18 powered (row, seed) pairs.
- **Recorded verdict (ED head, 12-03): FAILED (2/42, both test-design artefacts, diagnosed in 3051575).** A v2 of the test
  (thinning at about 2× the autocorrelation time, or judging on the quantile z) is deferred until P4 goes further.

## 2026-12-03: diagnostic (job 3051575, 23 s), `p4_test9_diag.R`

- **`rtgamma_lower` is exact.** 12 × 1e5 iid draws (T9-bind, T9-tang, PIL-bind) match the exact pgamma CDF: KS p 0.10–0.997. The grid CDF
  differs from the exact one by ≤ 4e-9. The reproduced T9-bind seed-2 WRONG chain gives p = 3.8e-4 on its 9,900 thinned draws, but
  p = 0.33 on all 198,000 of its iid draws. That is chance on the subset (one of 21 such tests).
- **The T9-free KS failure is caused by dependence, not by bias.** At β = log n, floor-free, acceptance is 0.27 and τ_int(η) = 32–81.
  The longest rejection run is 2,584 sweeps (seed 1). Thinning by 20 therefore does not give near-iid draws, and KS is anti-conservative.
  In seed 1, KS p rises to 0.05 at thinning 100. In seeds 4–8 (thin 400), KS p is 0.58–0.98. Quantile batch-means z are within ±3.
- So the test design (KS on thin-20 draws) is too weak for rows with low acceptance. The kernel is not at fault.
  - Fix for a v2 of the test, not run: thin each chain by 2τ̂, or judge on the batch-means quantile z.
  - This is the β = log n setting only. At the pilot's β = 1 the acceptance is 0.73–0.92.

## 2026-12-03: smoke, P4 VS n1000 chain 0 (job 3051492_0)

- TotalCPU 466 s = **0.130 core-h**, 0.72× the 0.18 quote. Peak RSS 1.0 GB. Node bb2u16c1.
- λ-MH acceptance **0.790**; θ acceptance 0.488; δ 0.062.
- q = 40, λ̃_burn 2.08e4, σ̃_burn 0.139, K̃ = nλ^{−1/3} 36.3. Floor ℓ = 3162; floor share 0.
- ESS (20k): θ median 2458, p05 1514; U 667; loglik 2014; λ 759.
- MSE 0.00411, coverage 0.890 (exploratory).
- **Over-smoothing.** The P2 lead's G chain 0 on the same data and seed (job 3051483_0, from its log) has:
  - q = 51, λ̃ 9.77e3, MSE 0.00299, coverage 0.956;
  - ESS U 776, loglik 3674, λ 828.
  
  The single-chain MSE ratio is **1.37**. The likely cause is the prior cost βK. Going from λ = 1e4 to 2e4 saves about 10 nats under P4 (β = 1).
  Under G, Gamma(1, 1e-3) charges about 10 nats for the same move. The net tilt is about 20 nats toward larger λ.

## 2026-12-03: gate G1 tests (job 3051687, 3 min 34 s CPU ≈ 0.06 core-h, peak RSS 1.5 GB): both PASSED

**Test 9 v2** (`p4_test9_v2.R`, fresh seeds base 9500, M = 2e5 per chain, thresholds fixed in the header before the run): **PASSED**.
- Correct kernel 21/21: KS p (thinned at ceil(2τ̂), at least 20) 0.016–0.91; every batch-means |z| (mean and 5 quantiles) ≤ 2.45.
  - τ̂: 40–44 at T9-free (acceptance 0.28, so thinning 81–88); 9 at T9-bind; 6 at T9-tang; 1–4 at the pilot rows.
- rtgamma_lower vs the proposal law, on all 198,000 iid WRONG draws: 21/21, KS p 0.036–0.98.
- WRONG fails in 18/18 powered (row, seed) pairs (KS p = 0); also in the report-only PIL-smooth row.
- λ-MH acceptance at the pilot's settings: 0.73–0.93 (floor binding 0.74, VS-like 0.73, S-like 0.77, over-smoothed 0.93).

**Sampler-level P4 test** (`p4_sampler_test.R`: `gibbs_pmala_aug(hyper = "p4", prior_scale = "none")`, σ learned, n = 4, k = 0,
v = 2.9 so sh = 0.1, β = 1; IS reference with 4e6 draws): **PASSED**, 3/3.

| Regime | Variant | IS ESS | λ-MH acc | min λ/ℓ | max z (θ mean / θ sd / E λ / E σ) |
|---|---|---|---|---|---|
| binding (ℓ = 2.226 = unfloored median, P = 0.501) | correct | 59,753 | 0.80 | 1.0000 | 1.50 / 0.74 / 0.18 / 0.37 |
| binding | WRONG ASIS unfloored | 59,753 | 0.80 | **0.158** | **52.4 / 72.1 / 21.1 / 59.8** |
| free (ℓ = 2.2e-3) | correct | 139,383 | 0.056 | 118 | 2.34 / 2.19 / 0.13 / 0.88 |

- The WRONG control leaves the support and misses every moment, so the floored P4 ASIS term inside the real sweep is exercised and correct.
- The free regime's λ-MH acceptance (0.056) is a property of this test's shape-0.1 conditional at n = 4, not of the pilot.
  The pilot runs at 0.79 (smoke), and the pilot-setting rows of test 9 v2 run at 0.73–0.93.

G1 (a) and (b) are now met. (c), Theory's sign-off, is pending through the ED head.

## 2026-12-03: G1 closed; adviser-finding decisions

- **G1 closed at TD** (theory/T21_Natural_Prior/SIGNOFFS.md, 0743d44): `hyper = "p4"` signed off at statement level; P4 results may be quoted as a kernel-tested arm, headline rate only. TD notes (no gaps): keep the prior_scale "none" assertion in every P4 runner; keep passing the ruled v = 1, β = 1, κ = 1e-4 explicitly (code defaults κ = 1e-2, β = log n are not the ruled ones; ED fixes them at merge); faster rows belong to Track B1.
- Adviser findings (ALIGNMENT_REGISTER, df42734), decisions: R2 adopted (units lines above); R15 accepted as type 1 (exact-invariance MH, acceptance 0.73–0.93 at the pilot's settings, so no ARS); R16 adopted (runner asserts prior_scale "none" from 7441a3e; the running v1 runner already passed "none"); G1 (a) and (b) done (ca271c1), (c) signed off as above. No finding declined; no MISALIGNMENT or type-2 item.
- Register §6 advisory suggestions (87092ea), decisions:
  - **A4 adopted, for v2:** the v2 runner stores `y`; the reader asserts `y` identical across arms when both files carry it (v1 files do not;
    v1 relies on the same generator, data seed and asserted `truth`, and is read as it stands per HQ). The reader change waits until the
    v1 read has run, so the v1 read uses the reader already staged.
  - **I1 adopted, for v2:** the v2 runner saves a thinned burn-in λ trace and the ratio of the burn-in median λ to the retained median λ;
    the reader prints the ratio.
  - **I5, I6, I8: agreed, deferred to the merge (ED).** I5 (3–5 λ-MH steps per sweep): small gain at acceptance 0.79–0.96. I6 (P4 parity
    row as test 13(c); fold the G1 scripts into `run_tests()`). I8 (P4 start at 1.01ℓ_n like P2/P3; today max(m, ℓ_n), in the support).

## 2026-12-03: Astra-H review (ALIGNMENT_REVIEW_ASTRA.md, a42a2a8): reader MISALIGNMENT fixes before the v1 read

- **Read 3051820 (old reader) ran before the hold arrived.** The background loop submitted it at 09:37, when P2's 24 G files appeared;
  the ED hold came later. Its output is not used and was not read; the v1 read is the one with the fixed reader below.
- Decisions (all MISALIGNMENT items are mandatory; all adopted, in `proto_p4_read.R` and `p4_read.slurm`; the frozen rule is unchanged):
  - **H06 adopted:** G5 is read from P2's `out_g5/` (new COMP2_DIR argument); a missing or incomplete G5 S cell is printed explicitly.
  - **H07 adopted:** P4 and G must each hold exactly chains 0–3 (Block A) or 0–1 (Block B) per cell, once each, with the expected
    paired seeds 30001 + 10·cell + 100000·chain, or the read stops. G5 cells failing that are reported as incomplete and not used.
    Spreads pair chains by roster.
  - **H08 adopted:** check 4 requires, for every P4 chain, a finite floor > 0 equal across chains and floor shares finite in [0, 1].
  - **H09 adopted:** check 4 needs only a finite comparator MSE (missing comparator fits stop the read under H07); a non-finite G mixing
    diagnostic prints a FLAG and does not veto P4.
  - **H10 adopted:** coverage and width labelled "chain-average (exploratory)".
  - **H11 adopted:** ESS per core-hour for U, loglik, λ, σ, θ median and θ p05 (NA, labelled, where the comparator has no timing row).
  - **H01 (shared line_core; ED owns the fix):** the reader prints max |θ| per cell and arm over the 41 full traces, the band endpoints
    and the posterior mean, against max |truth|.
  - **H03 (G1(b) IS proposal):** noted; no action until ED reconciles it with the CW Fable. If it stands: a heavier-tailed or
    defensive-mixture proposal for log λ and a rerun (< 0.1 core-h).
  - A4 and I1 (register §6) are in the same reader: `y` checked when stored; burn-in/retained λ ratio printed when present (v2).

## 2026-12-03: v1 read (job 3051864, reader af169ab with H06–H11; frozen rule): P4 passes 2 of 4 Block A cells -> does NOT meet the rule

Rosters complete and paired in every cell (H07); P4 floor valid, floor share 0 in every chain (H08); G files 24, G5 files 12 (S only).
H01 scan: max |θ| over traces, bands and means within 4.15 (VS, max|truth| 4) and 1.29 (S, max|truth| 1) in every arm: no outlier.

| Block A cell | MSE P4 / G (pooled) | P4 split-R̂ max (U, λ) | P4 pooled ESS min (U, λ) | Verdict | Failing check |
|---|---|---|---|---|---|
| VS n1000 | 0.004151 / 0.003001 = **1.383** | 1.0045 | 2350 | **FAIL** | 1 (MSE) |
| VS n4000 | 0.001404 / 0.002145 = 0.654 | **1.21** (U 1.206, λ 1.212) | **278** (λ), 332 (U) | **FAIL** | 2 (R̂), 3 (ESS) |
| S n1000 | 0.001072 / 0.002382 = 0.450 | 1.0042 | 2360 | PASS | – |
| S n4000 | 0.000525 / 0.002141 = 0.245 | 1.0060 | 1875 | PASS | – |

- G (no verdict) at VS n4000 also fails R̂ (θ max 1.021); its other cells pass R̂ and ESS.
- **VS n4000 mixing:** λ̃ at the end of burn-in was 8.3e5–9.6e5, but the retained median λ is 5.8e5. λ was still drifting when q froze (q = 45–47).
  That is the case the HQ VS v2 pilot (longer burn-in, dispersed starts) is built to address. v1 is reported as it stands.
- MSE ratio with spread (HQ format):
  - VS n1000 P4/G: seed 1 1.38, seed 2 1.13, seed 3 1.11; mean 1.21, range 1.11–1.38.
  - VS n4000 P4/G: pooled 0.654; per chain 0.645–0.670 (chain spread only; no seed spread).
  - S n1000 P4/G: 0.450, 0.098, 0.378; mean 0.309, range 0.098–0.450. P4/G5: 0.481, 0.115, 0.447; mean 0.348.
  - S n4000 P4/G: pooled 0.245; per chain 0.242–0.251. P4/G5: pooled 0.280; per chain 0.275–0.289.
- Per cell (P4): λ-MH acceptance VS 0.78–0.79 (n1000), 0.86 (n4000); S 0.93 (n1000), 0.96 (n4000). q VS 40–41 / 45–47, S 12–13 / 15.
  σ̃ 0.133–0.139. Median K VS 36–37 / 47–49, S 11 / 13. Floor share 0 everywhere.
- Core-h P4: 6.65 over 24 tasks (n1000 0.10–0.16 per chain; n4000 VS 0.64, S 0.51). G/G5 timing is not in P4's table (NA).
- Exploratory chain-average coverage P4: VS 0.89 / 0.885, S 0.915 / 0.80 (seeds 2, 3 at S: 1.00); G 0.82–0.99.

## 2026-12-03: register §7 (CW Fable reconciled with Astra-H, 8255184): decisions

- **H09: no v1 verdict depends on the loosened check 4.** In read 3051864 every G (and G5) mixing diagnostic was finite (no FLAG line);
  check 4 passed in all four Block A cells; the two failing cells fail checks 1 (VS n1000) and 2–3 (VS n4000), not check 4.
- **H03: rerun as approved, with Astra-H's direct accept–reject reference** (`p4_sampler_test_v2.R`, job 3051904, H01-patched
  snapshot `code_h01/`), not the defensive mixture. The ED brief allowed either. The accept–reject reference gives exact iid target draws
  with plain iid standard errors, so there is no proposal-tail question left at all. The Fable's point is noted: the v1 divergence needs
  ‖Dθ‖₁ < e^{−145}, so v1's computed reference was finite in practice. The rerun is the calibration.
- **H27 adopted (advisory):** `p4_test9_v2i.R` = test 9 v2 with the reference weight −βnλ^{−1/r} and the floor κn^{r−1/2} written out by
  hand (no `p4_logw`, no `p4_floor` on the reference side). Same seeds, rows and thresholds, so v2's chains are tested against an
  independently written CDF. Job `p4_t9v2i.slurm` (< 0.05 core-h), separate from 3051904, which was already submitted.

## 2026-12-03: ED wind-down (11:00 CT); NOTS refusing SSH since ~09:50 (HQ E23: no SSH until the ED all-clear)

- All P4 loops are stopped. No SSH or scp to NOTS since the HQ hold.
- **Submitted, result not yet read:** 3051904 (H03 rerun, `p4_sampler_test_v2.R` on `code_h01/`). After the all-clear: fetch, read under the
  pre-registered assertions, commit, report.
- **Not submitted; stays pending:**
  - the H28 re-read with the hardened `p4_read.slurm` (b31d5a1), expected to match 3051864 line for line;
  - test 9 v2i (H27; `p4_test9_v2i.R`, `p4_t9v2i.slurm`; not staged on NOTS);
  - the VS v2 runner (waits for P2's spec).

## 2026-12-03: H03 rerun result (job 3051904, read after the NOTS all-clear): G1(b) v2 PASSED, 3/3

`p4_sampler_test_v2.R` on `code_h01/`: the H01-patched C++ (checksums verified at job start); 3 min 38 s CPU ≈ 0.06 core-h; peak RSS 0.87 GB.
Direct accept–reject reference, iid; acceptance 0.069 unfloored and free, 0.118 binding.

| Regime | Variant | Reference draws | λ-MH acceptance | min λ/ℓ | max z (θ mean / θ sd / E λ / E σ) |
|---|---|---|---|---|---|
| binding (ℓ = 2.223, unfloored median; P = 0.500) | correct | 1,058,383 | 0.80 | 1.0000 | 2.53 / 1.32 / 0.55 / 0.58 |
| binding | WRONG ASIS unfloored | 1,058,383 | 0.80 | **0.153** | **57.6 / 64.9 / 56.6 / 64.7** |
| free (ℓ = 2.2e-3) | correct | 1,029,485 | 0.058 | 128 | 1.35 / 1.70 / 0.75 / 1.13 |

- The correct chains match the exact reference: every z < 4, and min λ ≥ ℓ when the floor binds.
- The WRONG control leaves the support and misses every moment by 56 or more standard errors.
- The v1 IS reference (λ median 2.226, E λ 4.558) agrees with the exact reference (2.223, 4.553), as the Fable expected.
  H03 is closed for P4.
- ED reports that the H01 fix passed (740032f): 0 of 23,100 paired draws at the v1 states differed, so v1 is unaffected.
