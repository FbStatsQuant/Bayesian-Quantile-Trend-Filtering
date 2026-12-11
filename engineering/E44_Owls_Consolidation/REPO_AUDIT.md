# E44 — Repo audit of ~/BQTF-owls (report only)

- **Date:** 2026-12-11
- **Author:** E44 (Sonnet worker), checked by E44 lead
- **Repo state audited:** branch `main`, HEAD `b97d27f`, 3318 tracked files (about 437 MB of blobs).
- **Mode:** report only. Nothing was moved, deleted, edited or committed. This is the only file written.
- **Excluded from the audit:** `paper/` (rule W1; only noted), `engineering/E39_Production/`, `engineering/E31_Engines/` (active), `_local/` (gitignored, handled by E44), `.git/`, `lean/.lake/`.
- **Rules used:** O13 (organise; every browsable folder gets a README; moves only after HQ approval), E5 (no file over 5 MB), P18 (one folder per project on Owls), the "No absolute paths" rule in `engineering/README.md`.

## 1. Stray untracked files

`git status --porcelain --untracked-files=all` shows 4 untracked files. 2 are outside the exclusions and not E44's own, 1 is E39 (active), 1 is E44's own.

| Path | Size | Owner | Finding | Proposal |
|---|---|---|---|---|
| `engineering/E32_Sampler_Check/tests/results_TH1/TH1_B_ref.rds` | 31,049,681 bytes (30 MB) | E32 (closed test T-H1) | Reference draws. Kept out of git by rule E5. Named in `results_TH1/STATE.md` ("on the PC only"), `engineering/STATE_OWLS_HANDOFF.md` and `hq/HANDOFF_OWLS_2026-12.md`. Dated 2026-12-07. | Move to `_local/runs/E32_Sampler_Check/tests/results_TH1/` (see section 6, row 1). |
| `engineering/E39_Production/e39_merge_tables.R` | 4 KB | E39 (active) | New script, not yet committed. | Do not touch. E39 commits it. |
| `engineering/E44_Owls_Consolidation/BRANCHES.md` | small | E44 lead | Untracked at the time of the audit. | E44 lead commits with explicit paths. |
| `engineering/E44_Owls_Consolidation/patches/bqtf-wt-e21.patch` | 1.7 KB | E44 lead | Patch from the old worktree `bqtf-wt-e21`. | E44 lead decides (commit, or move to `_local/`). |

Note: `engineering/E44_Owls_Consolidation/` itself has no `README.md` yet (see section 2).

**Ignored files present outside the exclusions** (`git ls-files --others --ignored --exclude-standard --directory`): none. The only ignored path is `_local/` (excluded). No `__pycache__`, `.nfs*`, `ops/`, `runs/` or `tmp/` exists in the tree now. (An empty `.Rhistory` is tracked in `archive/munich_rent/code/Others/`; map §8.2 lists it.)

For information, `_local/` holds `old_clone_20261211/` (5.2 GB) and `tmp/` (69 MB). Not audited.

**Tracked files that match an ignore rule** (force-added): 9 files outside the exclusions (`git ls-files -ci --exclude-standard`): 7 under `archive/paper/history/`, 1 under `archive/munich_rent/code/`, 1 under `experiments/joint_upper_levels/runs/`. They are in sealed or archived folders. Keep.

## 2. Folders without a README

Scope: every directory at depth 1 or 2, outside the exclusions, that holds tracked files (118 folders). **49 have no `README*`.** Depth 1 is complete (all top-level folders have one). Of 137 folders at depth 3, 119 have none; this is the sealed-package and run-folder layer and is not listed.

"Index doc" = a PLAN, STATE, STATUS, DESIGN, BRIEF, LOG, RESULT, REPORT, NOTE, AUDIT or similar `.md` file directly in the folder. Folders that carry one still lack the O13 README, but a reader has an entry point.

| Folder | Tracked files | Other index doc? |
|---|---|---|
| `.githooks/` | 2 | no |
| `archive/nile_figures/` | 5 | no |
| `archive/paper/` | 262 | no |
| `communications/requests/` | 3 | no |
| `engineering/E23_Rerun/` | 1 | yes: `PLAN.md` |
| `engineering/E27_NOTS_Cleanup/` | 7 | no |
| `engineering/E30_Joint/` | 140 | yes: `DESIGN_SPEC.md`, `LOG.md` |
| `engineering/E33_Air_Sampler/` | 55 | yes: `STATE.md`, `STATUS.md` |
| `engineering/E35_Air_Quick/` | 12 | no |
| `engineering/E35b_Air_Kappa/` | 7 | no |
| `engineering/E37_VS_S_k1e2/` | 9 | no |
| `engineering/E37b_VSS_K1e3/` | 7 | no |
| `engineering/E38_Scaling_k1e3/` | 10 | no |
| `engineering/E40_n4000_k1e4/` | 7 | no |
| `engineering/E41_Joint_k1e3_seed1/` | 21 | no |
| `engineering/E42_n4000_confirm/` | 25 | no |
| `engineering/E43_NOTS_Housekeeping/` | 31 | yes: `INVENTORY_home.md`, `INVENTORY_projects.md`, `INVENTORY_scratch.md` |
| `engineering/E_T21_Audit/` | 6 | yes: `AUDIT.md` |
| `engineering/E_T21_DesignChecks/` | 11 | yes: `RESULT.md` |
| `engineering/E_T21_Harness/` | 37 | no |
| `hq/E44_oversight/` | 1 | yes: `GATE0_NEON.md` |
| `hq/T21_menu/` | 14 | yes: `ASSUMPTION_TRACKER.md`, `MENU_BRIEF.md`, `PHASE_B_PAUSED.md`, `PLAN_DRAFT.md`, ... |
| `hq/advisers/` | 2 | no |
| `hq/audit_2026-12-02/` | 2 | no |
| `lean/BQTF/` | 80 | no |
| `lean/docs/` | 5 | yes: `statements.md` |
| `method/admm_qtf/` | 1 | no |
| `method/individual/` | 3 | no |
| `method/joint/` | 2 | no |
| `theory/T31_Joint_Random_Lambda/` | 1 | yes: `FEASIBILITY.md` |
| `theory/T33_Paper_Proof_Review/` | 8 | yes: `BRIEF.md` |
| `theory/T34_Air_Line_Constant/` | 1 | yes: `NOTE.md` |
| `theory/T35_Kappa_Rule/` | 1 | yes: `NOTE.md` |
| `writing/T21_Brief/` | 3 | no |
| `writing/W11_Compliance_Matrix/` | 5 | no |
| `writing/W13_Theorem2_Doc/` | 4 | no |
| `writing/W14_Theorems_Doc_Neon/` | 2 | no |
| `writing/W15_Theorem1_Statement/` | 2 | no |
| `writing/W16_Theorem1_Proof/` | 4 | no |
| `writing/W17_Paper_Update/` | 4 | yes: `LOG.md` |
| `writing/W18_Joint_Theorem/` | 5 | yes: `PLAN.md` |
| `writing/W19_Notation_Audit/` | 1 | no |
| `writing/W19b_Lambda_Methodology/` | 2 | yes: `BRIEF.md`, `LOG.md` |
| `writing/W20_Polish/` | 9 | yes: `BRIEF.md` |
| `writing/W21_Joint_Code_Match/` | 1 | yes: `LOG.md` |
| `writing/W21_Proof_Shortening/` | 60 | yes: `BRIEF.md` |
| `writing/W22_Proof_Readability/` | 13 | yes: `BRIEF.md`, `LOG.md`, `LOG_T1.md`, `LOG_T2.md` |
| `writing/W23_Sections1_3_Style/` | 22 | yes: `BRIEF.md` |
| `writing/W24_Remove_Old_Prior_Notes/` | 2 | yes: `BRIEF.md`, `LOG.md` |
| `engineering/E44_Owls_Consolidation/` (untracked) | 0 | no |

Observations:

- 22 of the 49 have some index doc; 27 have nothing. Folders with nothing and more than 10 files: `archive/paper/` (262, but `archive/paper/history/README.md` exists one level down), `engineering/E_T21_Harness/` (37), `engineering/E43_NOTS_Housekeeping/` (31), `engineering/E42_n4000_confirm/` (25), `engineering/E41_Joint_k1e3_seed1/` (21), `engineering/E38_Scaling_k1e3/` (10), `lean/BQTF/` (80; the Lean source tree, a README belongs in `lean/` which has one), `writing/W21_Proof_Shortening/` (60), `writing/W23_Sections1_3_Style/` (22), `writing/W22_Proof_Readability/` (13), `writing/W20_Polish/` (9).
- The pattern is clear. Most folders created after the 12-02 organiser pass lack a README (E23, E27, E30, E33, E35 to E43, E_T21_Audit, E_T21_DesignChecks, E_T21_Harness, T31, T33 to T35, W11 to W24, `communications/requests/`, `hq/` subfolders). Folders E01 to E21, T01 to T11 and W01 to W10 all have one.
- `method/admm_qtf/`, `method/individual/`, `method/joint/` have no README of their own, but `method/README.md` covers all three. Low priority.
- `.githooks/` is documented inside `pre-commit` itself. Low priority.
- `lean/docs/` and `lean/BQTF/` are covered by `lean/README.md` and `lean/notes/README.md`.
- `paper/` is excluded; it has a README at depth 1 and was not examined below that.

## 3. Staleness of `hq/REPO_MAP.md`

The map was written 2026-12-02 and refreshed by the scribe on 2026-12-07 (rows for E30 to E33, T32 to T34, W17 to W21 and the Lean RandLam folders). It has 263 lines. Method: every folder in a row's first column was tested for existence; every path in backticks in a row was tested against the tree and against the row's folder.

### 3.1 Paths named but missing (outside `paper/`)

| Line | Path named | Real state |
|---|---|---|
| 32, 148, 263 | `paper/history/` (in the §1 `paper/` row and the §6 row, "261 files") | Moved to `archive/paper/history/` by M3 (`3a52b98`, 262 files). The note is in §8.0, but the §1 and §6 rows were not updated. (`paper/` is excluded here; this is only a statement about the map.) |
| 134 | `experiments/pilots/` | Moved to `archive/pilots/` by M2 (`60477b1`). The row says "moved", so it is correct as far as it goes. |
| 85 | `ops/`, `runs/`, `tmp/` (E12 row) and line 46 "Folders that are not in git: `ops/`, `runs/`, `tmp/`" | Still ignored by `.gitignore`, but none exists in `~/BQTF-owls`. The ignore file also has `/_local/` now. |
| 97 | `engineering/E32_Sampler_Check/RESULT.md` | Not written (`engineering/STATE_OWLS_HANDOFF.md` line 172 says so). The map lists it as a key file. |
| 95 | `MIXING_PROBE.md` under E30 | Exists as `engineering/E30_Joint/probe/MIXING_PROBE.md`, not at the folder top. |
| 145 | `Papers/` (literature row) | Correct: the row says it was renamed to `literature/`. |
| 60, 62 | `RandLam/` and `RandLamJoint/` named as key files of T07 and T09 | They are Lean folders (`lean/BQTF/RandLam/`, `lean/BQTF/RandLamJoint/`). The table cell does not say `lean/`. Ambiguous, not wrong. |
| 150, 151 | `docs/RandLam_statements.md`, `notes/reviews/...`, `notes/builds/...` under the Lean RandLam rows | All exist, relative to `lean/`, not to `lean/BQTF/RandLam/`. Ambiguous. |

No other path in the row tables is missing. (A first automatic pass flagged about 130 tokens; all others were history notes in §8, commit text or paths of `paper/history/` that moved, and were checked by hand.)

### 3.2 Real folders not mentioned

**Top level.** `communications/` (README, handoff, TODO, `requests/`) and `_local/` are not in the map. `_local/` is the new gitignored folder of P18 (`hq/OWNER_RULES.md` line 137). **The map should mention it**, with `/runs/`, `/ops/`, `/tmp/` as legacy ignored folders (the unified rule is E44's `HOUSEKEEPING.md`).

**Second level, 28 folders with no mention at all:**

- `engineering/`: `E35_Air_Quick`, `E35b_Air_Kappa`, `E37_VS_S_k1e2`, `E37b_VSS_K1e3`, `E38_Scaling_k1e3`, `E39_Production`, `E40_n4000_k1e4`, `E41_Joint_k1e3_seed1`, `E42_n4000_confirm`, `E43_NOTS_Housekeeping`, `E44_Owls_Consolidation` (untracked), `E_T21_Audit`, `E_T21_DesignChecks`, `E_T21_Harness`, `E_T21_Proto` (15 folders).
- `writing/`: `W11_Compliance_Matrix`, `W13_Theorem2_Doc`, `W14_Theorems_Doc_Neon`, `W15_Theorem1_Statement`, `W16_Theorem1_Proof`, `W21_Proof_Shortening`, `W22_Proof_Readability`, `W23_Sections1_3_Style`, `W24_Remove_Old_Prior_Notes` (9 folders).
- `theory/`: `T35_Kappa_Rule`. `communications/requests/`. `hq/E44_oversight/`, `hq/T21_menu/`.

**Mentioned only in a sentence, with no table row:** `engineering/E23_Rerun`, `E27_NOTS_Cleanup`; `theory/T21_Natural_Prior`, `T31_Joint_Random_Lambda`; `writing/T21_Brief`; `archive/nile_figures`, `archive/paper`, `archive/pilots` (§8.0 only); `lean/BQTF/T21`; `hq/advisers`, `hq/audit_2026-12-02`; `lean/docs`, `lean/notes`; `method/admm_qtf`, `method/joint`.

The map's own header says E23, E27, E_T21_*, T21, T31, T21_Brief, W11, W13 to W16 have no row yet. That is still true, and the later folders (E35 to E44, T35, W22 to W24) are missing too.

### 3.3 Descriptions that are verifiably wrong or out of date

| Where | Says | Reality |
|---|---|---|
| §1 `engineering/` row | "ACTIVE (E-21, H-RW) ... `E01_*` to `E21_*`" | Folders now run to E44; active work is E39, E31, E44. |
| §3 E01 row, `engineering/README.md` | "Owls is down" / "Owls down since 2026-12-02; this is not running on the PC" | Owls is the host again since 12-11 (`hq/HANDOFF_OWLS_2026-12.md`, P17). |
| §1 `paper/` row | key files include `history/` | Folder no longer exists under `paper/` (moved, see 3.1). |
| §6 `archive/scratch_2026/` row | "Two page-render previews", key file `air_lap_previews/` | It also holds `scalability/` (the two files moved by M4, `326375d`). |
| §6 `paper/history/` row | "261 files" | 262 files, now at `archive/paper/history/`. |
| §8.6, §9 | "Folders with no README" and a README queue | Those folders now have READMEs. The section is a historical record, but reads as open work. |
| `engineering/README.md` index table (not the map, but linked from it) | Lists E01 to E21 and H_RW only | 20 more folders exist. |

Counts checked and found correct: `applications/Air Quality/` (7 CSVs, plus `DATA.md` and README), `literature/` (one tracked PDF), root files list, `.githooks/` description, E11 and E22 having no folder.

## 4. Misplaced files

### 4.1 Large tracked files (top 15 by blob size, outside `paper/` and the exclusions)

Rule E5 and the hook refuse files over 5 MB unless listed in `.githooks/size_allowlist.txt`. The allowlist is empty. **10 tracked files exceed 5 MB (188 MB in total), and 10 more are between 4.7 and 4.9 MB.** All were committed between 2026-11-22 and 2026-11-26 (E-03 rename `6aaf5ac`, `2ed6bae`, `0aa2bac`); I did not establish why the hook did not stop them. The public build drops several of them (`engineering/H_RW/remove-paths.txt`).

| # | Size | Path |
|---|---|---|
| 1 | 24.12 MB | `archive/munich_rent/code/Others/results_onizuka_k2/all_quantile_fits.rds` |
| 2 | 20.09 MB | `applications/Air Quality/S08_2018-06-17.csv` |
| 3 | 20.09 MB | `applications/Air Quality/S08_2018-06-18.csv` |
| 4 | 20.09 MB | `applications/Air Quality/S08_2018-06-19.csv` |
| 5 | 20.06 MB | `applications/Air Quality/S08_2018-06-16.csv` |
| 6 | 20.02 MB | `applications/Air Quality/S08_2018-06-15.csv` |
| 7 | 19.92 MB | `applications/Air Quality/S08_2018-06-21.csv` |
| 8 | 19.92 MB | `applications/Air Quality/S08_2018-06-20.csv` |
| 9 | 12.48 MB | `archive/munich_rent/code/Others/results/all_quantile_fits.rds` |
| 10 | 10.83 MB | `experiments/joint_upper_levels/runs/VS_upper6_100seeds_Rdefaults_b001_20261002/metadata/monitor/history.jsonl` |
| 11 | 4.86 MB | `archive/munich_rent/code/Others/results_onizuka_k2/fit_tau_10.rds` |
| 12 | 4.85 MB | `archive/munich_rent/code/Others/results_onizuka_k2/fit_tau_30.rds` |
| 13 | 4.84 MB | `archive/munich_rent/code/Others/results_onizuka/fit_tau_30.rds` |
| 14 | 4.84 MB | `archive/munich_rent/code/Others/results_onizuka/fit_tau_10.rds` |
| 15 | 4.82 MB | `archive/munich_rent/code/Others/results_onizuka_k2/fit_tau_50.rds` |

Notes:

- Row 10 matches the ignore rule `**/monitor/history.jsonl` but was committed anyway (it sits in a run package that carries `SHA256SUMS` files, added in `0aa2bac`).
- Rows 2 to 8 are the raw SPod data of the air-quality application; `applications/Air Quality/DATA.md` documents them. Rows 1, 9 and 11 to 15 are the dropped Munich-rent application.
- None of this is new. They cost clone size (437 MB of blobs in total), not correctness. Removing them from the working tree would not shrink history. No move is proposed (see section 6, "Considered, not proposed").

### 4.2 Identical blobs at different paths

Method: `git ls-files -s` blob hashes, groups of 2 or more paths with the same blob, size 1 KB or more, outside the exclusions. **87 groups.** Redundant bytes (copies beyond the first): about 4.0 MB in frozen or archived packages and about 6.7 MB in other places.

**A. Frozen or archived packages: 60 groups, about 4.0 MB. Keep (each package seals its own copy).**

| Area | Groups | Note |
|---|---|---|
| `archive/paper/history/` internal copies | 19 | dated edit sessions repeat figures and logs |
| `archive/munich_rent/` code figures against `figures/` | 12 | 4 + 3 + 2 pairs already listed in map §8.3 |
| `archive/munich_rent/` against `archive/paper/history/` | 4 | same |
| `experiments/joint_upper_levels/` code against its sealed run copy | 10 | map §8.3 |
| `experiments/*` sampler `source/` copies (`prox_admm_metric.cpp`, `Individual_Sampler_PMALA_Augmented.R`, `prox_box_metric.cpp`, `Joint_Sampler_PMALA_Augmented.R`) | about 11 | 11, 7, 4, 4 copies of the four sampler files; map §8.3 |
| `engineering/E14_Inner_Rerun/out/b1e3/` against `out/` | 3 | map §8.3 |

**B. Other places: 27 groups. Candidates for a decision.**

| Paths | Size | Comment |
|---|---|---|
| `theory/T11_Random_Lambda/WRITEUP.pdf` = `rounds/R7/base/WRITEUP_cf5d81e.pdf`; `WRITEUP.tex` = `rounds/R7/base/WRITEUP_cf5d81e.tex` | 1.80 MB + 0.62 MB | T11 is FROZEN (briefs cite exact paths). Keep. |
| `engineering/E32_Sampler_Check/tests/TJ/logs/*` = `tests/rerun/logs/*` | 13 groups (about 20 KB) | The `rerun/` logs are byte-identical to the first-run logs. Both also hold the PC path `C:\\Users\\felip\\...` on line 6. E32 closed; low value. Ask E32 whether one set can go. |
| `engineering/E32_Sampler_Check/tests/TJ/out/tj3_head.csv` = `tj3_pub.csv` | 108 KB | Two names, one content. E32 to confirm this is intended. |
| `writing/W23_Sections1_3_Style/drafts/*.tex` = `final/*.tex` (abstract, introduction, methodology, theory) | 4 files, 59 KB | Draft and final are identical, so the `drafts/` copy is redundant. W23 owner to decide. |
| `engineering/E07_Tuning_Free/r1/..._E07R1copy.R` = `route_a/..._E07R1copy.R` | 43 KB | Same sampler copy used twice inside E07. Historical. Keep. |
| `engineering/E21_Hier_Lambda/{fit.R,fit_units.R,fit_units_one.R,e21.slurm,fit_units.slurm}` and `method/joint/prox_box_metric.cpp` against `recovered/snapshot_73dd7d4/` | about 50 KB | The recovery record (frozen). Keep. |
| `LICENSE`, `.githooks/pre-commit` against `engineering/E03_Repo_Organization/migration/03_new_files/` | 1 KB each | E-03 staging copies. Keep (map §8.3). |

### 4.3 Other convention breaks

| Item | Convention | Finding | Suggestion |
|---|---|---|---|
| `engineering/LAMBDA_SPEC_FOR_PAPER.md`, `engineering/PAPER_FACTS_W20.md` | One folder per E-xx task; the engineering root holds `README.md` and the state file | Two paper-facing specs sit loose in the engineering root. They are cited by name from `E30_Joint/*`, `E32_Sampler_Check/REVIEW_H.md` and each other. | Keep in place; list them in `engineering/README.md`. A move would break those references. |
| `STATE_OWLS_HANDOFF.md` in `engineering/`, `theory/`, `writing/`, `lean/`, `communications/`, plus `hq/HANDOFF_OWLS_2026-12.md` | none for transient handoff notes | Six handoff files, one per department, in the department roots. Useful now, stale after the owner returns (late January). | Leave until the handoff closes, then archive (section 6, row 5, deferred). |
| `engineering/E_T21_Audit`, `E_T21_DesignChecks`, `E_T21_Harness`, `E_T21_Proto` | Folders are `E<nn>_Name` | The four T-21 engineering folders have no number. `hq/T21_menu/` and `writing/T21_Brief/` follow the same pattern. | Leave; add rows to the map. |
| `writing/W21_Joint_Code_Match/` and `writing/W21_Proof_Shortening/` | Task IDs are unique | Two folders share ID W21. W19 / W19b also share a number. | Rename candidate only if W-folders are no longer being written to (section 6, row 4). |
| `hq/advisers/` and `hq/T21_menu/advisers/`; `engineering/E07_Tuning_Free/advisors/` | one name for one purpose | Three adviser folders, with two spellings. | Leave. |
| `applications/Air Quality/`, `literature/Large Prior.pdf` | no spaces in new paths | 11 tracked paths contain a space. | Leave: renaming breaks the public-build rules (`remove-paths.txt` regexes name `Air Quality`). |
| Absolute paths in documents (see section 5) | "No absolute paths" (`engineering/README.md`) | 139 files outside the exclusions mention the old clone name (209 lines). | See section 5. |
| `engineering/E32_Sampler_Check/tests/results_TH1/run_part.sh`, `run_bprime.sh` | scripts use relative paths | Both set `REPO=/c/Users/felip/Bayesian-Quantile-Trend-Filtering` (PC path), hard-coded. | E32 historical; note in section 5. |

No data or result files were found in code-only folders: `method/` holds 7 tracked files, all code or one note (`method/individual/pmala_exact_methods_note.md`). Results, logs and `.rds` files live inside the E-task and experiment folders, which is the repo's convention. Only build products that need attention: 5 tracked build files under `archive/paper/history/simulation_revision_20260914/build/` and one `.tex.bak` in `archive/scratch_2026/scalability/` (already known, map §8.1 and §8.2; keep).

## 5. Hard-coded paths to the old clone

Command (as specified): `grep -rIn` for `/home/fb31/Bayesian-Quantile-Trend-Filtering` and `~/Bayesian-Quantile-Trend-Filtering`, excluding `.git`, `_local`, `paper`, `E39_Production`, `E31_Engines`. **161 lines in 74 files.** (The bare name `Bayesian-Quantile-Trend-Filtering` appears in 139 files, 209 lines; the extra hits are the GitHub URL in `CITATION.cff`, Windows paths and prose.)

The old clone `/home/fb31/Bayesian-Quantile-Trend-Filtering` still exists today (modified 11-26). E44 will retire it. After that, every default below that is not overridden points at a missing folder, and the `runs/...` defaults would create a new `Bayesian-Quantile-Trend-Filtering/` folder outside the repo, which P18 forbids.

### 5.1 Summary by folder

Kinds: **default** = the path is the fallback of `Sys.getenv("X", "<old path>")` or `${X:-<old path>}`, so setting the variable fixes it; **hard** = no override; **doc** = prose or markdown link only.

| Folder | Era | Files (code / doc) | Lines | Kind |
|---|---|---|---|---|
| `engineering/E01_Ops_Watchdog/` | historical | 1 / 0 | 1 | hard (`OPS=`; Owls ops pipeline, no longer running) |
| `engineering/E02_Rate_Sims/` | historical | 13 / 1 | 26 | 5 files default-only, 2 mixed (`e02_lib.R`, `run_grid.R`), 6 hard (`analyze.R`, `analyze_T3lam.R`, `calibrate_c.R`, `check_iwcap_penratio.R`, `free_check/aggregate.R`, `free_check/run_free_check.R`) |
| `engineering/E03_Repo_Organization/` | historical | 4 / 2 | 11 | 3 default-only, 1 mixed; the scripts keep old paths on purpose (migration record) |
| **`engineering/E04_Sampler_Check/`** | historical | 5 / 0 | 7 | **default-only** (`E02_DIR`, `E04_OUT`) |
| **`engineering/E05_PMALA_Fix/`** | historical | 1 / 0 | 2 | **default-only** (`E05_DIR`, `E05_OUT`; `E02_DIR` has no default and must be set) |
| **`engineering/E06_Rate_Validation/`** | historical | 3 / 0 | 8 | **default-only** (`E06_DIR`, `E02_DIR`, `E06_OUT`, `E06_RES`) |
| `engineering/E07_Tuning_Free/` | historical | 21 / 1 | 25 | 17 hard (`.libPaths(".../ops/Rlib")`, `source(".../common_v3.R")`), 1 mixed, 3 default-only |
| `engineering/E08_Lambda_Prior/`, `E09_NOTS_Cleanup/`, `E12_Disk_Reorg/` | historical | 0 / 1 each | 1 each | doc |
| `archive/pilots/lambda_mixing/lane.sh` | archived | 1 / 0 | 1 | hard (`cd`) |
| `theory/T03`, `T07`, `T08`, `T09` | historical | 0 / 5 | 10 | doc (Astra audit reports with file links) |
| `lean/notes/reviews/` | historical (Lean, DONE) | 0 / 11 | 58 | doc (Markdown links to review targets in the old clone; links break when it goes) |
| `hq/E44_oversight/GATE0_NEON.md`, `hq/HANDOFF_OWLS_2026-12.md` | active | 0 / 2 | 9 | doc (these describe the old clone on purpose) |

**Active folders (E20 and later, `lean/` code, `method/`, `hq/` rules, `writing/`, `communications/`): no hit in code.** `engineering/E20` to `E43` (outside E39 and E31), `E_T21_*`, `E44`, `method/`, `experiments/` and `applications/` have zero hits for the full path. Gate-0's remark that E20 to E43 are clean is confirmed.

### 5.2 The three folders Gate-0 named

- All 9 code files in `E04_Sampler_Check/`, `E05_PMALA_Fix/`, `E06_Rate_Validation/` use the pattern `Sys.getenv("VAR", "/home/fb31/Bayesian-Quantile-Trend-Filtering/...")`. Every hit is overridable. None is a hard dependency.
- What breaks if the variables are not set: `E04_OUT`, `E05_OUT`, `E06_OUT` default to `<old clone>/runs/E0x` (outputs outside the repo, P18); `E02_DIR` defaults to `<old clone>/engineering/E02_Rate_Sims` (the library `e02_lib.R` that E04 and E06 `source()`).
- `e02_lib.R` (E02) is the keystone: line 17 adds `<old clone>/ops/Rlib` to `.libPaths()` if it exists (hard, but guarded by `dir.exists`), and lines 21 to 23 give three defaults (`E02_DIR`, `E02_KERNEL`, `E02_CACHE`).
- `engineering/README.md` says the E14 to E20 runners "are records of the runs they made and are not edited"; the same logic probably applies to E04 to E06. So the choice is HQ's: leave the defaults and require the variables (document the values in a README note), or change the defaults to a repo-relative form. The first is zero-risk for the record; the second is a 3-line change per file.

### 5.3 Other old-clone path forms (not matched by the specified grep)

| Form | Where | Meaning |
|---|---|---|
| `C:\\Users\\felip\\Bayesian-Quantile-Trend-Filtering`, `/c/Users/felip/...` | 97 files in total, mostly in `engineering/E32_Sampler_Check/tests/{TJ,rerun,results_TH1}` (logs line 6, plus `run_part.sh`, `run_bprime.sh`), `E07`, `E30_Joint/probe/*.ps1`, `E43`, `W21_Proof_Shortening/T2`, `T21_Natural_Prior/rounds`, `T32.../rounds`, `archive/*` | PC (Windows) paths. Logs are records. The two E32 shell scripts and `E30_Joint/probe/*.ps1` are hard dependencies but PC-only. |
| `~/BQTF`, `$HOME/BQTF`, `/home/fb31/projects/...`, `/scratch/$USER/BQTF/...` | about 230 files, including `E10` to `E18`, `E33`, `E35` to `E42` slurm scripts, `E_T21_*`, `experiments/interior_quantiles` (57 lines) | NOTS (cluster) paths. Valid on NOTS, not Owls. Out of P18's scope (P18 is about Owls), but E-batch scripts write scratch to `/scratch/$USER/BQTF/tmp/...` on NOTS. |

### 5.4 `~/lean-build`, `/tmp/e39code`, `/tmp/` outputs (P18)

| Pattern | Hits (outside exclusions) | Reading |
|---|---|---|
| `~/lean-build` | 50 files: 44 in `writing/W21_Proof_Shortening/` (briefs, logs, worker notes), 3 in `lean/notes/`, `lean/STATE_OWLS_HANDOFF.md`, `hq/HANDOFF_OWLS_2026-12.md`, `hq/OWNER_RULES.md` | W21 is closed history from the PC. The two docs `hq/OWNER_RULES.md` and `hq/HANDOFF_OWLS_2026-12.md` only state that `~/lean-build` does not exist or is superseded. `lean/STATE_OWLS_HANDOFF.md` already says the build folders go to `_local/lean-build/`. **4 scripts keep `$HOME/lean-build/w21/...` as a hard default:** `writing/W21_Proof_Shortening/T1/tools/build_paper.sh`, `T1/tools/heavy.sh`, `T2/tools/build_paper.sh`, `T2/tools/lean_check.sh`. If W21 is rerun, they would write outside the repo. |
| `/tmp/e39code` | 0 outside `hq/OWNER_RULES.md` (P18 text) | clean |
| `/tmp/...` output paths in scripts | `engineering/H_RW/build.sh` **requires** its output directory to be under `/tmp/` (line 16: `[[ "$out" = /tmp/* ... ]]`) and needs `$HOME/.local/bin/git-filter-repo`; `engineering/H_RW/SPOD_DATA.md` writes `/tmp/spod_blocks.rds` and `.csv`. `E17_b0_1e5/ops/stage_bundle.sh` and `E18_Air_Refit/ops/stage.sh` only grep for `/tmp/e17-results` or `/tmp/e18-results` strings. | **Conflict with P18, flagged for HQ.** H_RW is active and "every path in it is pinned" (`engineering/README.md`), so this audit does not propose an edit. Suggest HQ decides whether the public-repo build is an exception (use a path under `_local/tmp/` and change the check) or not. |
| E21 slurm scratch | `scratch="$RUN/../../tmp/e21_..."`, `$HOME/BQTF/tmp/...` | relative to a NOTS run folder; NOTS paths. |

## 6. Proposed move map for HQ

**PROPOSED — not executed.** Rule O13: moves only after HQ approves. No row touches `paper/`, `engineering/E39_Production/` or `engineering/E31_Engines/`. Tracked files use `git mv` and an explicit-path commit; untracked large files go to `_local/<kind>/`.

| # | From | To | Reason | Risk |
|---|---|---|---|---|
| 1 | `engineering/E32_Sampler_Check/tests/results_TH1/TH1_B_ref.rds` (untracked, 30 MB) | `_local/runs/E32_Sampler_Check/tests/results_TH1/TH1_B_ref.rds` (plain `mv`, then `sha256sum` before and after) | E5 (over 5 MB), P18 (large local content goes in `_local/`), stray untracked file | Low. The T-H1 analysis step (`tests/test_TH1.R` line 314) reads it from the `out` directory it is given, next to `TH1_B_pilot.rds`. Rerunning the analysis would need `out` to point at the new folder with the small `.rds` files copied beside it, or a copy back. E32 is low priority and its `RESULT.md` is not written, so no live reader is known. Add one line to `results_TH1/STATE.md` (E32 owner) saying where it went. |
| 2 | `engineering/E44_Owls_Consolidation/patches/bqtf-wt-e21.patch` (untracked) | stays; E44 commits it (a copy is also in `_local/old_clone_20261211/worktrees/bqtf-wt-e21/`) | E44's own file; lead decision 12-11. | None. Listed for completeness. |
| 3 | `engineering/E32_Sampler_Check/tests/rerun/logs/*` (13 logs byte-identical to `tests/TJ/logs/*`) | no move; HQ asks E32 whether to `git rm` one set | Duplicate blobs (section 4.2 B) | Low. Closed test; history keeps both. Not a move, so only a question. |
| 4 | `writing/W21_Joint_Code_Match/` | `writing/W25_Joint_Code_Match/` (`git mv`), or leave | Two folders share the ID W21 | Medium. Named in `hq/REPO_MAP.md` and `writing/W18_Joint_Theorem/MISMATCH_LIST.md`; commit messages use "W21". Low value. Suggest leave unless Writing wants it. |
| 5 | `STATE_OWLS_HANDOFF.md` of `engineering/`, `theory/`, `writing/`, `lean/`, `communications/`, and `hq/HANDOFF_OWLS_2026-12.md` | `archive/handoff_owls_2026-12/<dept>_STATE_OWLS_HANDOFF.md` (`git mv`), **deferred** to the end of Owls hosting (late January) | Transient notes sit in the department roots | Medium. Departments read them by name today and the memory index names them. Do not move before the handoff closes. |

**Considered, not proposed:**

- The 7 air-quality CSVs (20 MB each) and the Munich `.rds` files over 5 MB: moving them out of the working tree breaks `DATA.md`, the public-build regexes and sealed checksums, and does not shrink history. Keep.
- `engineering/LAMBDA_SPEC_FOR_PAPER.md`, `engineering/PAPER_FACTS_W20.md`: cited from several places (E30, E32, each other). Keep and list in `engineering/README.md`.
- Sealed packages under `experiments/` and `archive/paper/history/` (duplicate sampler copies): each package seals its own copy. Keep.
- Renaming `E_T21_*` to numbered folders: breaks the `hq/T21_menu` plan and many briefs. Keep.

**Documentation fixes that are not moves (for the scribe, not done here):**

- Add rows for the 28 unmentioned folders and the Owls state to `hq/REPO_MAP.md`; fix the §1 `paper/`, `engineering/` rows and the E01 "Owls is down" note; add `_local/` and `communications/`.
- Write READMEs (O13) for the 49 folders of section 2, starting with the 11 largest.
- Decide for E04 to E06 (section 5.2): keep defaults and document the variables, or change to repo-relative defaults.

## 7. Summary

- **Only one real stray file:** `TH1_B_ref.rds` (30 MB, E5). Propose `_local/runs/E32_Sampler_Check/tests/results_TH1/`. The other untracked files are E39's (active) and E44's own.
- **No untracked or ignored clutter** remains in the tree outside `_local/`: no `__pycache__`, `.nfs*`, `ops/`, `runs/` or `tmp/`. (One empty `.Rhistory` is tracked, `archive/munich_rent/code/Others/.Rhistory`; map §8.2 lists it.)
- **49 of 118 folders at depth 1 or 2 have no README** (O13). Nearly all were created after the 12-02 organiser pass; 22 of them hold a PLAN, STATE or similar file.
- **`hq/REPO_MAP.md` is stale:** 28 second-level folders have no mention, `communications/` and `_local/` are missing, and rows for `paper/` and `engineering/` still describe the layout before 12-02 and the "Owls is down" state. All named paths exist except the already-moved `paper/history/` and the unwritten E32 `RESULT.md`.
- **Old-clone paths (P18):** 161 lines in 74 files, all in historical folders (E01 to E12, `archive/pilots`, `lean/notes/reviews`, 4 theory folders) plus E44 and HQ prose. **Zero hits in code of E20 to E43, `method/`, `experiments/`, `applications/`.**
- **E04, E05, E06 (Gate-0 flag):** all 9 scripts use `Sys.getenv(VAR, <old clone default>)`, so they are overridable. Unset variables would read and write under the old clone; they need a decision (document the variables or change the defaults).
- **Outside-repo outputs forbidden by P18:** `engineering/H_RW/build.sh` demands a `/tmp/` output directory and `$HOME/.local/bin/git-filter-repo` (active, pinned; HQ must rule), and four W21 scripts default to `$HOME/lean-build/w21/...`. No `/tmp/e39code` hit.
- **Size rule E5:** 10 tracked files exceed 5 MB (188 MB: seven 20 MB air-quality CSVs, two Munich `.rds`, one 10.8 MB monitor history); 10 more are 4.7 to 4.9 MB. All pre-hook; history is not touched by moving them, so no move is proposed.
- **Duplicates:** 87 identical-blob groups, about 10.7 MB redundant. 60 are sealed packages (keep). The real candidates are the 13 `rerun/` logs of E32 and the 4 `drafts/` files of W23 that equal `final/`.
- **Move map is short (5 rows, 1 immediate).** Everything else is a README or documentation job, not a move.

## Appendix: commands used

All read-only. `$S` is the session scratch directory.

```
git status --porcelain --untracked-files=all
git ls-files --others --ignored --exclude-standard --directory
git ls-files -ci --exclude-standard
git ls-files | grep -v -e '^paper/' -e '^engineering/E39_Production/' -e '^engineering/E31_Engines/' -e '^lean/\.lake' > $S/files.txt
git ls-files -s -z                                   # path and blob hash, parsed with python3 -I
git cat-file --batch-check='%(objectname) %(objectsize)'   # blob sizes (hashes from the line above)
python3 -I $S/table.py $S/files.txt                  # folders at depth <= 2 without README*, tracked-file counts
python3 -I $S/map2.py                                # REPO_MAP: folder rows and key paths against the tree
grep -c -F <folder name> hq/REPO_MAP.md              # mentions per unlisted folder
grep -rIn --exclude-dir=.git --exclude-dir=_local --exclude-dir=paper --exclude-dir=E39_Production --exclude-dir=E31_Engines \
     -e '/home/fb31/Bayesian-Quantile-Trend-Filtering' -e '~/Bayesian-Quantile-Trend-Filtering' .
grep -rIn <same excludes> -e '~/lean-build' -e '/home/fb31/lean-build' -e '$HOME/lean-build' .
grep -rIn <same excludes> -e '/tmp/e39code' .
grep -rIn <same excludes> -E '/tmp\b' --include='*.R' --include='*.sh' --include='*.slurm' --include='*.py' .
grep -rIn <same excludes> -E '/home/fb31/(projects|R|BQTF)\b|/scratch/|~/BQTF\b|felip' .
ls -ld /home/fb31/Bayesian-Quantile-Trend-Filtering /home/fb31/lean-build /tmp/e39code
```
