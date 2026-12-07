# E33 NOTS pilot: result (SKELETON: no real numbers)

**Status:** a shell, drafted 2026-12-07 from PILOT_PLAN.md §3 and checked against `air_read.R`'s report columns on synthetic outputs (`read_dryrun/DRYRUN.md`).
- Every `‹…›` is a placeholder for the read.
- Thresholds are quoted from PILOT_PLAN.md §3. Changing one after the pilot is a protocol deviation (§7).
- **HQ ruling for this write-up.** P2 and GN are shown side by side everywhere. No recommendation may hide the trade-off.
  - A P2 failure on "landed" (§3(s)) or on B1–B6 (§3(b)) is a **prior question for Felipe**.
  - It is shown beside GN's numbers, not resolved by Engineering.

## 0. What ran

| Item | Value |
|---|---|
| Plan commit (REV) / run dir | ‹rev› / ‹$RUN› |
| `code/SHA256SUMS`: H, H01, box kernel, archive, SPod CSV, air_run.R, air_read.R | ‹match / mismatch per file› |
| Wave 1 | 70 sim + SPod P2 ch0, GN ch0; measured core-h ‹sim›, ‹SPod›; ‹n_ok›/72 finished, errors ‹list› |
| Wave-2 rule (§0) | measured SPod wave-1 core-h × 2 + sim total = ‹x› vs ≤ 30 → **‹submitted / declined, HQ asked›** |
| Wave 2 | SPod P2 ch1, GN ch1: ‹ran / not run›; core-h ‹›; ‹errors› |
| Total core-h (Slurm TotalCPU) vs projection | ‹› vs 23.8 central / 36.0 conservative |
| Reader jobs | `report_sim/`, `report_spod/` collected at ‹commit›; reader exit status ‹0/≠0› (see DRYRUN F1/F2 if ≠ 0) |
| Deviations | ‹none / list (§7)› |

## 1. Convergence gates, §3(a) (per cell; 2 chains)

| Gate | PASS if (PILOT_PLAN §3(a)) |
|---|---|
| A1 θ split-R̂ | BDA3 split-R̂ over all coordinates: median ≤ **1.01** and p90 ≤ **1.05** |
| A2 θ bulk ESS | every-30th basis, summed over chains: median ≥ **400** and p05 ≥ **100** |
| A3 log λ | R̂ ≤ 1.01 and ESS ≥ 400: **PASS**. R̂ ≤ 1.05 and ESS ≥ 400: **PASS-pilot** (reported). Else **FAIL** |
| A4 sanity | every chain: post-burn-in acceptance in **[0.40, 0.60]**; 0 σ-guard events after burn-in; finite; no stall; no error |
| Converged | A1–A4 all pass. A failed cell is reported, **not** re-run, re-tuned or dropped without an HQ ruling |

**Cells, summary** (from `cells.csv`; full table in the appendix):

| Block | Cells | A1 pass | A2 pass | A3 PASS / PASS-pilot / FAIL | A4 pass | Converged |
|---|---|---|---|---|---|---|
| Sim P2, c 1.1 (τ 0.01 / 0.05 / 0.10) | 15 | ‹› | ‹› | ‹› | ‹› | ‹›/15 |
| Sim GN (τ 0.01 / 0.05 / 0.10) | 15 | ‹› | ‹› | ‹› | ‹› | ‹›/15 |
| Sim P2, c 2.2 (τ 0.01) | 5 | ‹› | ‹› | ‹› | ‹› | ‹›/5 |
| SPod P2, τ 0.05 | 1 | ‹› | ‹› | ‹› | ‹› | ‹› |
| SPod GN, τ 0.05 | 1 | ‹› | ‹› | ‹› | ‹› | ‹› |

- **If wave 2 was declined:** SPod A1–A3 are pending, and DRYRUN F4 applies (A4 reads FALSE from the missing chain). Report "3(a) pending wave 2"; do not report "unconverged".
- **Reported, not gated** (per cell, appendix):
  - U, log-likelihood and σ R̂ and ESS;
  - θ tail ESS at the 41 traced coordinates;
  - max θ R̂ and the share above 1.1;
  - λ/ℓ_n, floor share, n_dir, λ̃, σ̃;
  - acceptance, s/sweep, peak RSS.
- **The published old fits, for reference:**
  - SPod θ R̂ median 3.0–4.1, p90 6.7–10.9; ESS 4.5 per chain; log-λ R̂ 1.19 at τ = 0.01;
  - sim ESS median 5.7 / 6.6 / 6.9 per fit.

## 2. SPod τ = 0.05: "baseline acceptable and plumes still detected", §3(b)

**Gates** (P2 against the **published** PMALA curve, t95_pub = 74.4; and against **GN** when GN passes 3(a)):

| Gate | PASS if (PILOT_PLAN §3(b)) |
|---|---|
| B1 calibration | \|fraction below − τ\| ≤ 0.005 + 0.15τ = **0.0125** at τ = 0.05 |
| B2 95% threshold | \|t95 / t95_ref − 1\| ≤ **0.15** |
| B3 exceedance overlap | Jaccard of the own-t95 exceedance sets ≥ **0.80** |
| B4 baseline distance | RMS(curve − ref) / IQR(y) ≤ **0.10** (IQR 74.7, so ≤ 7.5 counts); max \|Δ\|/IQR reported |
| B5 plumes detected | ≥ **90%** of published episodes (merged across gaps ≤ 6 blocks) have ≥ 1 block above P2's own t95, and **every** episode with peak ≥ **200** counts does |
| B6 peak | largest P2 residual > **400** counts |

**P2 and GN side by side** (from `spod_compare.csv`; the GN column is GN's own fit against the published curve):

| Quantity | Published PMALA | **P2** | **GN** | P2 vs published | P2 vs GN |
|---|---|---|---|---|---|
| Converged (3(a)) | no (reference) | ‹A_all› | ‹A_all› | | |
| λ median / ℓ_n; floor share | ≈ 0.13 ℓ_n | ‹› ; ‹› | ‹› ; ‹› | | |
| Fraction below (B1) | ‹› | ‹› | ‹› | ‹PASS/FAIL› | n/a |
| t95, counts (B2) | 74.4 | ‹› | ‹› | ‹rel. diff, P/F› | ‹rel. diff, P/F› |
| Jaccard, own-t95 exceedances (B3) | 1 | ‹› | ‹› | ‹P/F› | ‹P/F› |
| RMS / IQR; max / IQR (B4) | 0 | ‹› ; ‹› | ‹› ; ‹› | ‹P/F› | ‹P/F› |
| Episodes detected; big (≥ 200) detected (B5) | ‹n› ; ‹n_big› | ‹share› ; ‹k/n_big› | ‹› ; ‹› | ‹P/F› | n/a |
| Peak residual (B6) | ‹› | ‹› | ‹› | ‹P/F› | n/a |
| **B gates** | | **‹B_all›** | ‹› | | |

- **GN converged?** ‹yes/no›. If no, the "P2 vs GN" column is reported but **not gated** (§3(b)). Check that `B_all` honours this: DRYRUN F3 found it does not as committed.
- **Decision at τ = 0.05 (exactly one):**
  - ‹**P2 baseline acceptable and plumes still detected**›: P2 passes 3(a), B1–B6 vs published, and B2–B4 vs a converged GN.
  - ‹**Floor over-smooths for detection**›: a P2 B-gate fails. → HQ, then **a prior question for Felipe**, shown with the GN column above. The candidate is the STATUS §3 fallback (H with G or GN). Engineering changes no prior.
  - ‹**3(a) pending wave 2**›: wave 2 was declined; B1–B6 vs published reported only.
  - ‹**P2 unconverged**›: B gates reported, with the unconverged flag.
- **Figure** (only if HQ asks; it needs the SPod `.rds`): the P2 and GN baselines over the published curve, with the exceedances marked.

## 3. τ = 0.01 mixing report, §3(c) (reported; no gate)

From `tau01_mixing.csv`, one row per τ = 0.01 chain. The c = 2.2 rows are told apart by task name; there is no `line_c` column (DRYRUN F7).

| Arm | Chains | n_dir | λ̃ / ℓ_n | σ̃ | σ̃ / 0.14 | Flag (σ̃ < 0.065 or > 0.30) | θ ESS med (t30) | ratio vs published (sim 5.7, SPod 4.5) | log-λ ESS | acc | s/sweep |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Sim P2, c 1.1 | 10 | ‹› | ‹› | ‹› | ‹› | ‹k/10› | ‹› | ‹› | ‹› | ‹› | ‹› |
| Sim GN | 10 | ‹› | ‹› | ‹› | ‹› | ‹k/10› | ‹› | ‹› | ‹› | ‹› | ‹› |
| Sim P2, c 2.2 | 10 | ‹› | ‹› | ‹› | ‹› | ‹k/10› | ‹› | ‹› | ‹› | ‹› | ‹› |

- **If τ = 0.01 mixing is poor** (A1 or A2 fails at τ = 0.01), it goes to HQ and then Theory. c stays 1.1; nothing is retuned.

## 4. Simulation: burn-in artefact or where P2 lands? §3(s) (HQ's main question)

- **Rule.** "P2 landed" at a τ iff every P2 cell has A3 = PASS or PASS-pilot **and** every P2 chain has |log(median λ, 2nd half / 1st half)| ≤ **0.10**.
- **Outcome** (exactly one per τ):
  - **S1**: landed and the geometric-mean MSE ratio P2/GN ≤ **1.5**;
  - **S2**: landed and the ratio > 1.5;
  - **S3**: not landed.

**P2 and GN side by side, per τ** (`sim_compare.csv`, plus E-18's published GN-old-kernel numbers, which the reader does not compute):

| τ | Seeds | MSE P2 | MSE GN (H) | MSE GN old kernel (E-18) | **Ratio P2/GN (geo)** | Coverage P2 | Coverage GN (H) | Coverage GN old | λ/ℓ_n P2 | λ/ℓ_n GN | Converged P2 / GN | Landed | Max drift | Max log-λ R̂ | **Outcome** |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 0.01 | ‹5› | ‹› | ‹› | ‹› | ‹x.xx› | ‹› | ‹› | ‹› | ‹› | ‹› | ‹›/5 ; ‹›/5 | ‹› | ‹› | ‹› | ‹S1/S2/S3› |
| 0.05 | ‹5› | ‹› | ‹› | ‹› | ‹x.xx› | ‹› | ‹› | ‹› | ‹› | ‹› | ‹› | ‹› | ‹› | ‹› | ‹› |
| 0.10 | ‹5› | ‹› | ‹› | ‹› | ‹x.xx› | ‹› | ‹› | ‹› | ‹› | ‹› | ‹› | ‹› | ‹› | ‹› | ‹› |

- The ratio is reported to 2 decimals whatever the outcome.
- Per-seed MSE pairs go in the appendix.
- Cells with 1 of 2 chains are flagged by hand (DRYRUN F5).

## 5. T34: line constant at τ = 0.01, §3(t) (simulation only)

- **Rule.** "c = 2.2 clearly gains" iff all three hold:
  1. the geometric-mean θ-ESS-per-core-h ratio (2.2 / 1.1) is ≥ **1.5**;
  2. the ratio is > 1 in ≥ **4 of 5** seeds;
  3. the geometric-mean log-λ ESS ratio is ≥ **0.8**.

| Seed | θ ESS/core-h c 2.2 | c 1.1 | Ratio | log-λ ESS c 2.2 | c 1.1 | Ratio | log-λ ESS/core-h ratio | n_dir 2.2 / 1.1 | MSE 2.2 / 1.1 | Converged 2.2 / 1.1 |
|---|---|---|---|---|---|---|---|---|---|---|
| 1–5 | ‹› | ‹› | ‹› | ‹› | ‹› | ‹› | ‹› | ‹› | ‹› | ‹› |
| **Geo mean / count** | | | **‹›**, > 1 in ‹k›/5 | | | **‹›** | | | | |

- **Verdict:** ‹c = 2.2 CLEARLY GAINS / no clear gain: keep c = 1.1 / not computable (incomplete seeds; DRYRUN F1)›. It goes to HQ and Theory.
- The c = 1.1 arms remain the pilot's P2 results whatever the outcome.

## 6. Recommendation per case (placeholders; HQ decides)

Each case states P2 and GN together. A P2 failure is never presented as a GN recommendation.

| Case | Finding | P2 shows | GN shows | Goes to | Engineering's proposal |
|---|---|---|---|---|---|
| Sim τ 0.01 / 0.05 / 0.10 | ‹S1 / S2 / S3› | ‹MSE, coverage, λ/ℓ_n› | ‹same› | S1: none. S2: HQ/Theory, **prior question for Felipe**. S3: HQ (no extension without a ruling) | ‹› |
| SPod τ 0.05 | ‹acceptable / over-smooths / 3(a) pending / unconverged› | ‹B1–B6, t95, Jaccard, plumes› | ‹same› | Fail: HQ, then **prior question for Felipe** (fallback H with G or GN, STATUS §3) | ‹› |
| Convergence (any cell fails 3(a)) | ‹cells› | ‹› | ‹› | HQ; reported as unconverged | ‹› |
| τ = 0.01 mixing | ‹ok / poor; σ̃ flags› | ‹› | ‹› | Poor: HQ, then Theory | ‹› |
| T34 | ‹gain / no gain› | ‹ratios› | n/a | HQ + Theory | ‹› |
| Out of scope | SPod τ 0.01 / 0.10 (priority (ii)); SPod at c = 2.2 | | | separate HQ OK | ‹cost: +12.8 / 21.6 core-h; +1.6 per chain› |

## 7. Deviations and reader issues

- Protocol deviations, if any: ‹none / list›.
- Reader fixes applied before the read, if any, with their commit: ‹DRYRUN F1–F3›.
- Tasks failed or resubmitted: ‹list, with error messages from `chains.csv`›.

## Appendix

- A. `cells.csv`, all cells: A1–A4, the reported-only diagnostics.
- B. Per-seed simulation MSE and coverage, P2 | GN (H) | GN old.
- C. `chains.csv`: timing, peak RSS, errors.
- D. Provenance: report CSV commit, Slurm job IDs, the `SHA256SUMS` excerpt.
