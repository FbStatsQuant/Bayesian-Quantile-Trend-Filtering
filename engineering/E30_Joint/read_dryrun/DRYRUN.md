# E30 read dry-run on SYNTHETIC outputs (12-07)

**Purpose:** prove `joint_read.R` reads a full validation A/B output set end to end and computes every gate the plan registers, before the real (unopened) batch-A outputs are read. **No real output was opened; NOTS was not touched.** All runs on the PC, scratch folders only; `joint_read.R`, the plan and the manifests were copied, not edited.

## 1. Synthetic design

**Structure source.** `joint_run.R` itself was run on a tiny configuration (scratch `tiny/`, code staged by `sampler/stage_code.sh`; VS Mixed, seed 1, chain 0, 460 sweeps / 250 burn-in, thin 5): one E30 six-level row, one OLD six-level row, one IND (τ = 0.99) row. `make_synth.R` (this folder) writes the same field list for every manifest row; `compare_struct.R` checks it against the real tiny outputs (`struct_*.txt`): **names identical and in the same order for all three arms**; typeof / class / rank identical for every field the reader uses. Differences, all in fields the reader does not read or only sums: `crossing_est` (real: a data frame; synthetic: a stub list), `n_z_guard`, `n_z_outside_harness_clamp`, `n_sigma_guard` (real: double, `n_z_guard` a scalar; synthetic: integer per level). Dimensions: keep = iter − burn = 20,000 (40,000 in the extension), `proj_post` keep × 8 × J, `theta_trace` 4,000 × 41 × J, `qgrid` 399 × n_idx × J, `proj_digest` = the registered e462cde6…; files saved uncompressed (`saveRDS(compress = FALSE)`; the runner uses the gzip default, `readRDS` reads both).

**Two sets.**
- **FULL** (every row of `val_A.csv` and `val_B.csv`, 600 files, plus a 40-row extension in `out_ext/`): every dimension exact except the data-index dimension of `y`, `truth`, `est`, `lo`, `hi`, `qgrid`, which is 20 instead of 500. Reason: the band pooling (`pool_band`, a `uniroot` per index) costs ≈ 2–5 s per band per fit-level at n = 500 on this PC, so the full read at n = 500 would take > 1 h, beyond the 30-min cap per R process here. The reader never checks that dimension against `n`.
- **EXACT** (every row of design VS Mixed from both manifests: 40 + 60 rows, n_idx = 500): the true format end to end, and the read timing at n = 500.

**Values** (iid draws, so convergence statistics pass unless planted; chain means of the projection traces set equal, so D1b z = 0 unless planted):
- est = truth + a·z (z fixed, mean z² = 1, so each fit's MSE = a² exactly); band and qgrid = est ± w·Φ⁻¹(p), w = a (coverage ≈ 0.95).
- E30 MSE = OLD MSE = 0.01 (1 + j/2) at level j, except the plants. IND MSE = 1.3 × E30, except 8 cells (VS Normal, VS Beta, S Normal, S Mixed at τ = 0.90, 0.93) where IND = 0.8 × E30.
- D3 stress cell (VS Mixed, 0.99): E30 MSE = 0.9 × archived Oct 7 seed MSE (seeds 1–5); OLD = E30 / 0.95 → expected r_OLD = 0.95, r_ARCH = 0.90.

**Planted answers:**

| Plant | Where | How | Expected |
|---|---|---|---|
| P1 D1 (R̂) | S Normal, seed 3, τ = 0.97, chain 2 | λ trace × e² (main and extension) | D1 FAIL S Normal; still FAIL after extension |
| P2 D1b | VS Beta, seed 2, τ = 0.99, chain 1 | projection 3 trace + 0.2 (z ≈ 25); absent in the extension | D1 FAIL VS Beta (R̂/ESS pass); PASS after extension |
| P3 D2 (ratio) | cell S Beta 0.93 | E30 MSE = 1.6 × OLD at all seeds | r = 1.6 > 1.25 → D2 FAIL |
| P4 D2 (coverage) | cell VS Normal 0.98 | E30 band w = 0.3 a | coverage_e30 ≈ 0.45 < 0.80 → D2 FAIL |
| P5 TYPE-2 flag | A_e30_VS_Normal_s001_c0 | n_line_round = 2 at level 1 | TYPE-2 FLAG printed, D0 still PASS |
| P6 D4 flag | 8 cells above | IND better | 28 of 36 → flag to HQ / Writing |
| — D3 | VS Mixed 0.99 | as above | no degradation (0.95, 0.90) |

Expected recommendation: D0 PASS, D1 fails (S Normal), D2 FAIL, D3 pass → "HQ decides (D0 passed; failing items listed above)".

The extension manifest `val_ext.csv` (no generator exists in the repo; built here by hand) = the E30 six-level rows of val_A for the two D1-failing designs (S Normal, VS Beta), renamed X_…, iter 60000, burn 20000, thin 5.

## 2. Commands

```
# FULL set (the plan §7 read command with scratch paths)
Rscript --vanilla make_synth.R manifests/val_A.csv,manifests/val_B.csv out 20 <ARCH>
Rscript --vanilla make_synth.R manifests/val_ext.csv out_ext 20 <ARCH> ext
Rscript --vanilla joint_read.R out manifests/val_A.csv,manifests/val_B.csv val out_ext manifests/val_ext.csv <ARCH>
# EXACT set (VS Mixed rows only, n_idx = 500)
Rscript --vanilla make_synth.R manifests/val_A_VSMixed.csv,manifests/val_B_VSMixed.csv out 500 <ARCH>
Rscript --vanilla joint_read.R out manifests/val_A_VSMixed.csv,manifests/val_B_VSMixed.csv val - - <ARCH>
```
`<ARCH>` = `<repo>/experiments/extreme_quantiles/tables_4lev_20261023/inputs/joint6_oct7_per_task_metrics.csv` (read-only).

## 3. Outputs

### 3a. EXACT set (VS Mixed, n_idx = 500): EXIT 0, 11.5 min (`exact_read.log`)
```
           design seeds   D1
VS Mixed VS Mixed     5 TRUE
D0 (R5): PASS | E30 joint chains 20, failing 0 | line-rounding events 0 | warm-up / burn-in share of time 0.01 / 0.33
D2: FAIL | cells 6 (evaluable 6), max r 1.000, geometric mean r 0.991, min coverage 0.948
D3 (stress cell VS Mixed 0.99): no degradation | paired r vs current OLD 0.950, vs archived Oct 7 seeds 1-5 0.900 | E30 5-seed mean 0.1316 (published 100-seed 0.1240, se 0.0041)
D4 (reported): joint < individual in 2 of 6 cells (0 unevaluable) -> flag to HQ / Writing
RECOMMENDATION: HQ decides (D0 passed; failing items listed above)
```
Files written: `val_chains.csv` (100 rows; copy `exact_chains.csv`), `val_fits.csv` (90 fit-levels; `exact_fits.csv`), `val_D2_cells.csv` (`exact_D2_cells.csv`).
Check against the design: D1 TRUE (one design, all statistics pass: R̂ ≈ 1.0005, bulk ESS ≈ 8·10⁴, tail ESS ≈ 1.5·10⁴, proj_zmax ≈ 1e-14); D2 FAIL is correct (6 cells, the gate needs 36: "all 36 cells evaluable"); D3 r_OLD = 0.950 and r_ARCH = 0.900 exactly as planted, so the archive pairing by seed works; D4 2 of 6 is correct for the values written (the generator gave IND the level-1 MSE scale at every τ, so IND beats E30 at τ = 0.93–0.98; a generator quirk, not a reader issue).

### 3b. FULL set (all 600 rows + 40-row extension)

**Full-size traces (keep 20,000), plan command with extension:** started 14:10:39, killed by my 25-min cap at 14:35:39 (EXIT 124, no crash) while reading the extension. Before that it printed the main D1 table — **both planted D1 failures caught, no false alarm:**
```
             design seeds    D1
S Beta       S Beta     5  TRUE
S Mixed     S Mixed     5  TRUE
S Normal   S Normal     5 FALSE      <- P1 (R-hat plant)
VS Beta     VS Beta     5 FALSE      <- P2 (D1b projection plant; R-hat / ESS pass there)
VS Mixed   VS Mixed     5  TRUE
VS Normal VS Normal     5  TRUE
```
(Main read of 600 rows ≈ 21.5 min at n_idx = 20 under load.)

**Hedge, short traces:** the same set with manifests copied at iter 3000 / burn 1000 (keep 2,000; the 60k/20k extension unchanged, since the reader requires exactly 60000/20000), same plants.

- With the extension (14:32:41–14:38): main D1 printed FALSE for all six designs (with 400 thinned θ draws per chain the "R̂ ≤ 1.01 in 4 of 5 seeds" criterion fails by noise; a synthetic artifact of the short traces). The failing set (6) then differs from the extension manifest (2 designs), so the reader would refuse it (`stop`, correct behaviour) — but only after reading all 40 extension files (see finding 9). Killed at 14:38 to save time (`short_ext_read.log`).
- Without the extension (`- -`), 14:38:24–14:42:21, EXIT 0 (`short_read.log`, `short_D2_cells.csv`):
```
TYPE-2 FLAG: line-rounding rejections in E30 chains ( 2 ): report to the ED
D0 (R5): PASS | E30 joint chains 120, failing 0 | line-rounding events 2 | warm-up / burn-in share of time 0.01 / 0.33
D2: FAIL | cells 36 (evaluable 36), max r 1.600, geometric mean r 1.012, min coverage 0.400
D3 (stress cell VS Mixed 0.99): no degradation | paired r vs current OLD 0.950, vs archived Oct 7 seeds 1-5 0.900 | E30 5-seed mean 0.1316 (published 100-seed 0.1240, se 0.0041)
D4 (reported): joint < individual in 3 of 36 cells (0 unevaluable) -> flag to HQ / Writing
RECOMMENDATION: HQ decides (D0 passed; failing items listed above)
```
  Every plant caught: P5 TYPE-2 flag (2 events, D0 still PASS); P3 `S Beta 0.93` r = 1.6; P4 `VS Normal 0.98` coverage_e30 = 0.40; all other cells r = 1 (geometric mean 1.6^(1/36) = 1.013 ✓); D3 0.950 / 0.900 as planted; D4 3 of 36 matches the values written (IND MSE scale was level-1 at every τ, generator quirk) and raises the flag; recommendation text correct for D0 pass + other failures.

**Coverage of the plan's registered outputs:** D0 ✓ (incl. TYPE-2 flag), D1 incl. D1b ✓ (FULL main read), extension: validity check exercised only on the refusal path (short traces) — the accept path (FULL with `out_ext`, D1 "after the extension:" table and D0/D2 on extension fits) was NOT completed within the PC caps; D2 ✓ (CSV + line), D3 ✓, D4 ✓, recommendation ✓.

**STATE (14:45):** left undone — the FULL read with the extension accepted (expected: VS Beta → TRUE after the extension, S Normal stays FALSE; D0 over 160 chains). It needs ≈ 35–40 min of one R process here, over the 30-min cap; run it as one job (e.g. on a NOTS compute node with these synthetic files, or on the PC with a lifted cap) with: `Rscript --vanilla joint_read.R out manifests/val_A.csv,manifests/val_B.csv val out_ext manifests/val_ext.csv <ARCH>` from the scratch `fast/` folder (`make_synth.R` regenerates it in ≈ 5 min).

## 4. Findings

No crash in any read. Proposed fixes only; `joint_read.R` was not edited.

1. **Read cost (operational, important).** At n = 500 the read costs ≈ 11.5 min per design (100 rows) on this PC under load; the full A + B read (600 rows, 6 designs) plus any extension is ≈ 70–90 min, dominated by `pool_band` (one `uniroot` per index, ≈ 2–5 s per band per fit-level) and the 41-coordinate θ diagnostics. It must run as a NOTS compute job (not on a login node), ≥ 2 h wall, ≈ 2 GB. Possible speed-up (no gate change): vectorise `pool_band` (evaluate the mixture CDF on the union grid once per index and interpolate) — must be shown to reproduce the current bands before use.
2. **Tables not saved to disk.** Only `val_chains.csv`, `val_fits.csv`, `val_D2_cells.csv` are written. The D1 per-design table (main and "after the extension"), the D0 line, D3 ratios, the D4 per-cell table and the recommendation exist only on the console, and the extension's per-chain / per-fit tables (`E$chains`, `E$fits`) are not written at all. Proposal: `write.csv` of `D1m` (+ `D1e`), `E$chains`/`E$fits` as `<pref>_ext_*.csv`, `c4` as `<pref>_D4_cells.csv`, and a one-row `<pref>_decision.csv` (D0, D1all, D2, D3, r_old, r_arch, D4 wins, recommendation). Until then, the job must keep stdout (`> val_read.log`).
3. **D1 table does not say why a design failed.** It prints `design, seeds, D1` only; D1b vs R̂ vs ESS must be derived from `val_fits.csv` (`proj_zmax`, `rhat_max`, `essb_*`, `esst_theta_min`). Proposal: add per-criterion columns. The skeleton's D1 table is laid out for the derived columns.
4. **IND coverage per cell (ED/HQ request) is not emitted.** IND coverage exists per fit in `val_fits.csv` (sampler e30, single level); the per-cell mean must be derived (as the skeleton describes). Proposal: add `coverage_ind` (context) to `val_D2_cells.csv` or to the D4 table.
5. **No extension-manifest generator.** `val_ext.csv` must be hand-built when D1 fails; the reader validates it strictly (designs = failing set, same seeds/chains/levels, 60000/20000, same arm/n/thin), which caught nothing wrong here. Proposal: add a `make_ext_manifest` step to `make_val_manifests.R` so it is not built by hand on the day.
6. **Reader writes its CSVs into the raw output folder `out/`.** Harmless, but the run folder then mixes results and summaries; keep in mind when hashing or syncing `out/`.
7. **Structure differences found (no effect on the reader):** `n_z_guard` / `n_z_outside_harness_clamp` are scalars in real E30 outputs (summed by the reader, fine); OLD has `min_gap_sweeps` = NA and `min_gap_draws` = 0 exactly in the tiny run (the reader's `≥ 0` accepts 0; D0 does not gate OLD).
8b. **Extension manifest is validated only after the whole extension is read.** `read_run(ext_out, ext_man)` (40 files × 40,000 sweeps, several minutes) runs before the `valid` check, so a wrong `val_ext.csv` costs the full extension read before the `stop`. Proposal: move `E <- read_run(...)` after the `valid` check (the check uses only `ext_man`).
8. **Observation from the tiny real run (not a reader issue, tiny config only):** `acc_post` printed 0.00 at every level for E30, IND and OLD after 210 retained sweeps (250 burn-in, warm-up 200). Probably the short config; worth a glance at the first real batch-A logs.
