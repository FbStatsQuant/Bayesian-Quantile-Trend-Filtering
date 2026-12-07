# E33 pilot: `air_read.R` read dry-run on SYNTHETIC outputs

**Author:** Opus test helper for the ED head, 2026-12-07. PC only (R 4.6.1, ≤ 2 R processes). No NOTS access and no real outputs read. `air_read.R`, `PILOT_PLAN.md` and the manifests are unedited.

## Verdict

- **The reader works end to end on full two-chain output sets.** On the 70 + 4 rows, every registered file is written and every gate decision catches the planted outcome (scenarios `main` and `alt`).
- **It crashes on two paths the plan expects to occur:**
  - **the wave-2-declined SPod read** (chain 0 only, F2);
  - **any T34 cell missing a chain** (F1).
- **One gate-logic bug:** `B_all` gates P2 against an unconverged GN (F3). This contradicts §3(b).
- Fix F1–F3 before the real read (F4 is a plan gap). All of them are small; the patches are proposed below and nothing has been applied.

## How thoroughly was the reader tested before?

PILOT_PLAN §1 says it ran on the 2 SPod substitute-basis chains, and on the 6 smoke outputs "duplicated as second chains".

That covers the happy path only. Never exercised:
- an unconverged GN reference;
- a missing or errored chain;
- a post-processing fallback chain;
- a T34 arm with an incomplete cell;
- wave 1 alone;
- the A3 PASS-pilot band;
- an S3 outcome;
- the T34 "no gain" branch.

## Synthetic design

`make_synthetic.R CODE E33_DIR OUT_ROOT SCENARIO` writes one `.rds` per manifest row (task names from the committed manifests). It does not run H.

**The saved format.** The objects copy the list layout that `air_run.R` saves:
- Main's `res`, with `task`, `prior`, `line_c`, `timing`, `ell`, `n`, `truth` / `block_mean` / `center` / `scale`, `error`, `total_seconds` and `peak_rss_mb`;
- plus every field of `air_summarise()`, `metrics` (sim) or `spod` (SPod).

**Sizes are the real ones.** Sim: 20,000 retained sweeps, `theta_thin` every 10th (2,000 × 500). SPod: every 30th (666 × 8,640). `lambda_post` has length 20,000.

**SPod data.** The block means are the published `spod_curves.csv$y`, so the reader's `pub$y == block_mean` check passes. The curves are the published `q05` curve ± a planted shift.

**The planted outcomes:**
- mean, chain-offset θ draws (they drive θ R̂, MSE and coverage);
- AR(1) log λ (it drives λ R̂, ESS and drift);
- stored ESS vectors (A2, T34);
- `acc_post` (A4);
- `total_seconds` (core-h).

| Scenario | Planted | Expected |
|---|---|---|
| all | sim P2 bias 0.15 / 0.055 / 0.05 at τ 0.01 / 0.05 / 0.10; GN bias 0.05 | ratio ≈ 9 (S2), ≈ 1.2 (S1); at 0.10, ≈ 0.8 but S3 |
| all | `sim|0.10|GN|3`: chain-1 θ offset +0.1 | A1 FAIL |
| all | `sim|0.01|P2|4`: θ ESS 25–35 per chain | A2 FAIL |
| all | `sim|0.05|P2|5`: log λ chain offset ±0.0215 | A3 PASS-pilot (R̂ ≈ 1.03) |
| all | `sim|0.05|P2|2` ch1: acceptance 0.30 | A4 FAIL |
| all | `sim|0.10|P2|4` ch0: λ ×e^0.25 in the 2nd half | drift 0.25 > 0.10, A3 FAIL, so τ 0.10 = **S3** |
| main | T34: c = 2.2 θ ESS 2.4× at 1.2× core-h, all seeds | ratio 2.0, 5/5: **CLEARLY GAINS** |
| alt | T34: per-seed ratios 4, 4, 3, 0.8, 0.8 | geo 1.98 ≥ 1.5 but > 1 in only 3/5: **no gain** (tests the 4-of-5 rule) |
| main | SPod P2 curve = published + 30 counts; GN = published; both converged | **P2 B FAIL** (B1, B2, B4) |
| alt | SPod P2 = published; GN = published + 20 counts, GN chains offset (A1 FAIL) | per §3(b): P2 B_all **TRUE** (GN ungated) |
| wave1 | SPod chain 0 only (rows 1, 3), P2 = GN = published | B1–B6 vs published answered; R̂ pending |
| wave1 | `e33p_sim_P2c22_t01_s2_ch1` saved as a fit error; `e33p_sim_GN_t05_s1_ch0` as a post-processing fallback | error chains handled, not dropped |

## Commands (the plan's §4 read command, PC paths)

```bash
# generate (from the repo root; S = scratch folder)
Rscript --vanilla engineering/E33_Air_Sampler/read_dryrun/make_synthetic.R . engineering/E33_Air_Sampler $S {main|alt|wave1}
# read, exactly as §4 (CODE = repo root standing in for $RUN/code)
cd $S/<scenario> && cp <repo>/engineering/E33_Air_Sampler/pilot_*_manifest.csv .
for m in sim spod; do Rscript --vanilla <repo>/engineering/E33_Air_Sampler/air_read.R <repo> pilot_${m}_manifest.csv out_$m report_$m; done
```

- **Runtime** on the loaded PC: the sim read takes 87 s and the SPod read 26 s, far inside the reader job's 01:00:00.
- **Outputs:** the report CSVs and stdout are in `reports/<scenario>/` (the synthetic `.rds` stay in scratch).

## Results

| Output | main | alt | wave1 |
|---|---|---|---|
| exit status sim / spod | 0 / 0 | 0 / 0 | **1 / 1** |
| `chains.csv` | 70 + 4 rows | 70 + 4 | 70 (2 with `error`) + 2 |
| `cells.csv` | 35 + 2 cells | 35 + 2 | 35 + 2 (SPod: no A1–A3 columns) |
| `sim_compare.csv` | S2 / S1 / S3 (ratios 8.98 / 1.21 / 0.82) | S2 / S1 / S3 | S2 / S1 / S3 |
| `t34_line_c.csv` | CLEARLY GAINS (geo 1.99, 5/5, λ 1.01) | no clear gain (geo 1.98, 3/5, λ 0.96) | **not written (crash F1)** |
| `tau01_mixing.csv` | 30 rows | 30 rows | **not written (crash F1)** |
| `spod_compare.csv` | P2 B_all FALSE (B1, B2, B4 fail; vs GN B2, B4 fail) | P2 B_all **FALSE**, should be TRUE (**F3**) | P2 B_all TRUE (GN_converged FALSE) |
| per-cell stdout lines | all | all | sim: lost; spod: **crash F2** |

**Gate catches (main and alt both):**
- A1 FAIL `sim|0.1|GN|3` (R̂ median 1.53);
- A2 FAIL `sim|0.01|P2|4` (ESS median 60);
- A3 **PASS-pilot** `sim|0.05|P2|5` (R̂ 1.031), A_all TRUE as the plan allows;
- A3 FAIL with drift 0.245 `sim|0.1|P2|4`;
- A4 FAIL `sim|0.05|P2|2`;
- `P2_cells_converged` 4/5 at each τ;
- in alt, the SPod GN cell A1 FAIL (R̂ 115).

**Things that are fine:**
- An error chain and a fallback chain are kept in `chains.csv` with their messages and excluded from the cell (`n_ok` 1/2).
- Episode merging (gap ≤ 6 blocks) and B5/B6 matched the plan: 62 published episodes, 9 with peak ≥ 200.

## Findings (proposed fixes; nothing applied)

1. **F1 (crash): the T34 block has an `if (gain)` with NA.**
   - **Trigger.** Any c = 2.2 cell, or any c = 1.1 τ = 0.01 P2 cell, with fewer than 2 good chains. Its `theta_ess_full_med` / `log_lambda_ess` is NA, so `gain` is NA. `air_read.R:171,177`.
   - **Effect.** `t34_line_c.csv` and `tau01_mixing.csv` are never written, and the per-cell lines are lost.
   - **Fix:**
     - `gain <- isTRUE(...)`;
     - drop the seeds whose pair is incomplete, recording them in a `seeds_incomplete` column;
     - set the verdict "not computable" when fewer than 4 complete seeds remain;
     - or wrap §(t) in `tryCatch` so §(c) still runs.
2. **F2 (crash on the plan's wave-2-declined path).**
   - **Trigger.** When every cell has < 2 chains (SPod wave 1 only), `cells` has no `theta_rhat_med` column and the final `with(cells[i, ], sprintf(...))` fails. `air_read.R:192`.
   - **What survives.** `spod_compare.csv`, `cells.csv` and `chains.csv` are written before the crash, so the B gates survive. But the job exits with status 1.
   - **Fix.** Pre-declare the between-chain columns as NA in `d` (a fixed column list), or index with `cells[i, k]` guarded by `k %in% names(cells)`.
3. **F3 (gate logic ≠ §3(b)): an unconverged GN still gates P2.**
   - **Cause.** `bb <- unlist(b[grep("^B[0-9]", names(b))])` includes `B2_t95_vs_GN`, `B3_jaccard_GN` and `B4_distance_GN`. The conditional term after it cannot remove them. `air_read.R:139-140`.
   - **Effect.** In alt, P2 passes B1–B6 against the published curve with GN unconverged, yet `B_all = FALSE`. The plan says that "an unconverged reference cannot fail P2".
   - **Fix.** `bb <- unlist(b[grep("^B[0-9].*_(published|calibration|plumes|peak)$", names(b))])`, i.e. exclude `_GN` from `bb` and keep the conditional term. Re-run `alt` to confirm.
4. **F4 (plan gap and misleading A4 when wave 2 is declined).**
   - **A4.** With chain 0 only, `A4_sanity = FALSE` because `length(rr) == length(ks)` counts the not-yet-run chain as a sanity failure (`air_read.R:87`). A1–A3 are NA and `A_all = FALSE`.
   - **The plan.** §0 says chain 0 "already answers B1–B6"; only R̂ needs wave 2. But §3(b)'s decision requires P2 to pass 3(a).
   - **Proposal:**
     - A4 over the chains present, plus `n_ok/n_planned`;
     - A1–A3 shown as "pending wave 2";
     - the ED or HQ states what the τ = 0.05 verdict is without wave 2 (e.g. "B1–B6 vs published: …; 3(a) pending").
5. **F5 (minor): an incomplete sim cell enters `sim_compare` silently.** A cell with 1 of 2 chains still contributes its MSE and coverage to the ratio, with no flag. Proposal: add `P2_cells_complete` / `GN_cells_complete` (or `n_ok` per seed).
6. **F6 (minor): no combined SPod decision column.** "P2 acceptable and plumes still detected" = P2 `A_all` (cells.csv) ∧ `B_all` (spod_compare.csv), and the write-up has to join them by hand. Proposal: add `P2_A_all` and `decision` to `spod_compare.csv`.
7. **F7 (minor): `tau01_mixing.csv` has no `line_c` column.** The 10 T34 (c = 2.2) chains sit among the 20 c = 1.1 P2/GN rows, told apart only by task name. Proposal: add `line_c`.
8. **F8 (minor):**
   - σ ESS is not in `cells.csv`, although §3(a) lists it as "reported, not gated" (σ R̂ is present).
   - The header comment (line 4) lists 4 outputs and omits `sim_compare.csv` and `t34_line_c.csv`.
**The patches, checked on a scratch copy** (`air_read.R` itself unedited). The three minimal patches below were applied to a copy and re-run on alt and wave1:

| Patch | Change | Result |
|---|---|---|
| F3 | `bb <- unlist(b[grepl("^B[0-9]", names(b)) & !grepl("_GN$", names(b))])` | alt P2 `B_all` becomes **TRUE** |
| F1 | `gain <- isTRUE(...)` | wave1 sim exits 0 and writes `t34_line_c.csv` and `tau01_mixing.csv` |
| F2 | pre-declare the 6 printed columns as NA before the print loop | wave1 SPod exits 0 |

The minimal F1 patch then prints "no clear gain" with geo NA, which is misleading. The real fix should give the verdict "not computable (incomplete seeds: …)", or drop incomplete pairs, as proposed above.

9. **Note (by design, not a bug).** B3 and B5 use each curve's own t95, so a constant shift of the baseline leaves the exceedance set unchanged (Jaccard 1, all plumes detected). In main, B1, B2 and B4 caught the +30-count shift. The T34 4-of-5 rule is coded as `min(4, n_seeds)`, so with the 4-seed fallback it needs 4/4. The plan should say so if that fallback is used.

## Files

- `make_synthetic.R`: the generator.
- `reports/{main,alt,wave1}/`: `report_sim/`, `report_spod/`, the reader stdout (`read_*.out`) and the exit codes.
- `../PILOT_RESULT_SKELETON.md`: the result shell (no numbers).

## Re-run after the fixes (ED, 12-07 14:35)

F1–F3 were applied to `air_read.R`, with PILOT_PLAN Amendment 1, and all three scenarios were re-run on the PC.

**All six reads exit 0, and every registered CSV is written in each scenario.**

| Scenario | SPod P2 `B_all` | GN converged | T34 verdict |
|---|---|---|---|
| main | FALSE (planted B failure caught) | TRUE | CLEARLY GAINS (5/5) |
| alt | TRUE (F3 fixed; was FALSE) | FALSE | no clear gain (3/5) |
| wave1 | TRUE | FALSE | decided on 4 complete seeds (CLEARLY GAINS 4/4) |

F4 is answered by PILOT_PLAN Amendment 1. F5–F8 (minor) are logged, not changed.
