# REORG_MOVE_MAP: proposed moves (for HQ approval)

Written by the HQ repo organiser, 2026-12-02. **Status: PROPOSED. Nothing in this file has been executed.** The map of the repository is `REPO_MAP.md`; the rules are in `OWNER_RULES.md` (O13). Paths are repo-relative.

## Why so few moves

After HQ's freezes (`REPO_MAP.md` §7) almost every large folder is untouchable: all of `theory/` until T-11 closes, `hq/`, `literature/`, `lean/`, `method/`, `paper/sections/` and the paper's files, `writing/W09_Thm1_Guide/`, E-21, the sealed run packages, and every path the public build pins. What is left is four moves, each of which takes a folder of records out of a place where it hides the live material:

| # | What leaves | From | Why it matters for finding things |
|---|---|---|---|
| M1 | 5 unused Nile figures | `paper/figures/` | `paper/figures/` then holds only what the paper includes |
| M2 | 63 pilot files | `experiments/` | `experiments/` then means "what produced numbers in the paper" (no paper number comes from the pilots) |
| M3 | 261 edit-session files | `paper/` | `paper/` then shows the manuscript, not 261 files of old builds |
| M4 | 2 stray scratch files | `experiments/scalability/` | no stray `.bak` and compile log left in a results folder |

M2 and M3 were already proposed in `writing/W08_Repo/PROPOSAL.md` §5.1 (rows O1 and O2) as optional and "not approved yet"; the destination names below are theirs. I re-ran the three searches of that proposal (the full path, the last component, the relative forms) on 2026-12-02 and the lists below come from those runs.

**Method for each move.** `git mv` of the folder, in one commit with the reference edits. The commit message lists the moves. I use explicit paths only. Before each commit I rerun the searches and `git status` to see that nobody else staged a file in the same folder. Records are not edited: the E-03 migration scripts and their staged copies, the `writing/W08_Repo/` files, `hq/STATUS_2026-12-02.md`, and the dated folders of `paper/history/` all name old paths as part of the record, and they stay as they are.

## Order of commits

| Commit | Move | Needs from HQ |
|---|---|---|
| C1 | M1 | OK for M1 |
| C2 | M4 | OK for M4 |
| C3 | M2 | OK for M2, **and a decision on the 7 path strings in 4 pilot scripts** (see M2) |
| C4 | M3 | OK for M3, **and approval to edit `engineering/H_RW/remove-paths.txt`** (see M3). Best done last, with no Writing edit session open |

---

## M1. The unused Nile figures leave `paper/figures/`

| | |
|---|---|
| **Old paths** | `paper/figures/nile_diagnostic_summary.png`, `paper/figures/nile_individual_sampler.pdf`, `paper/figures/nile_running_mean_stability.png`, `paper/figures/nile_scale_trace_acf_diagnostics.png`, `paper/figures/nile_trace_acf_diagnostics.png` |
| **New path** | `archive/nile_figures/` (same file names) |
| **Reason** | No section includes them (`git grep nile -- paper/sections paper/main.tex` finds nothing), the Nile data is not in the repo, and no generator exists. `paper/README.md` has said since W-08 that they are "left in place pending an Engineering decision". HQ allowed these five to move. |
| **References to update in the same commit** | `paper/README.md:29` (it says five `nile_*` files are left in place; change it to say they are in `archive/nile_figures/`). `applications/README.md:14` and `:15` (name the figures as `nile_*`; add the location). `experiments/README.md:22` (names `nile_*`; add the location). `archive/README.md` (add a row for `nile_figures/`). The wording at `applications/README.md:14` says "5 png + `nile_individual_sampler.pdf`" but the tracked files are four PNG and the one PDF; I will correct the count to match the files, and say so in the commit message. |
| **References left as they are** | `engineering/H_RW/BLOB_INVENTORY.tsv:80,254` (a private historical inventory of blobs, not part of the public history); `engineering/E03_Repo_Organization/INVENTORY.md` and the staged copy `migration/03_new_files/applications/README.md` (E-03 records); `paper/history/munich_k2_update_20261013/before/appendix_data_application_plots.tex` and `paper/history/remove_munich_20261028/appendix_data_application_plots.tex` (old section text that included them: dated records); `hq/STATUS_2026-12-02.md` (frozen). |
| **Build checks** | `paper/main.tex` and `paper/sections/*.tex` do not name them. Nothing in `engineering/H_RW/` selects them by path (they are keep-if-needed blobs, not removal rules). |
| **Risk** | Low. The paper build and the public build do not read them. |

## M2. The pilot runs leave `experiments/`

| | |
|---|---|
| **Old path** | `experiments/pilots/` (63 files: `default_prior_VS_normal_t075/`, `individual_results_pmala_aug/`, `joint_results_joint/`, `lambda_mixing/`) |
| **New path** | `archive/pilots/` |
| **Reason** | These are small Engineering pilots at n = 500, seed 1. No table or figure of the paper comes from them (`experiments/README.md` row 34 says only "small local pilot runs"). They are in `experiments/`, whose README says "everything that produced numbers in the paper". The folder has no README yet (the scribe writes one first; it moves with the folder). |
| **References to update in the same commit** | `experiments/README.md:34` (the row for `pilots/`: change it to say the folder is now `archive/pilots/`, or drop it). `archive/README.md` (add a row). |
| **Path strings in code that name the old path (HQ must decide)** | `experiments/pilots/default_prior_VS_normal_t075/run.R:4` and `:13` (a usage comment and `out_dir`). `experiments/pilots/lambda_mixing/lane.sh:4` (three occurrences on one line). `experiments/pilots/lambda_mixing/run_variant.R:3` (usage comment), `:13` (`out_dir`), `:19` (`source(".../asis_general.R")`). `experiments/pilots/lambda_mixing/test_asis_general.R:6` (`source(".../asis_general.R")`). All seven are self-references: each script names its own folder. **Option (a), my recommendation:** update the seven strings to `archive/pilots/...` in the commit (mechanical, no logic change), so the scripts still run from the root. **Option (b):** leave them, as the E-14 to E-20 runners are left (they are records of runs that cannot be rerun: the pilots ran on Owls); then I add a line to the new README saying the scripts name the old path. Either needs your word, because the hard limit says path strings in code change only with HQ's approval. |
| **References left as they are** | `engineering/E14_Inner_Rerun/DATA_MATCH.md:123` (a code line quoted in a dated record: `Sys.glob("experiments/pilots/joint_results_joint/joint_summary*.rds")`); under `engineering/E03_Repo_Organization/`: `PROPOSAL.md`, `migration/01_moves.sh`, `migration/02_path_fixes.md`, the staged `migration/03_new_files/experiments/README.md`; `writing/W08_Repo/*` (proposal-era records). |
| **Checked: nothing else names it** | No hit in `theory/` (T-11 files talk about "the recovered pilots" without a path), `lean/`, `method/`, `paper/`, `hq/`, or in the root `README.md`. No runner outside `experiments/pilots/` reads a file there; the E-14 to E-20 runners do not (grep of `.R`, `.sh`, `.slurm`, `.bat`). |
| **Risk** | Low. Four scripts that cannot run today without the Owls wrapper (`owls_run`) and the lost Owls draws. Two of the pilot scripts mention that wrapper in a comment; I do not touch that (the privacy scrub is H-RW's). |

## M3. The edit-session history leaves `paper/`

| | |
|---|---|
| **Old path** | `paper/history/` (261 files: 17 dated session folders such as `simulation_revision_20260914/`, `joint_sampler_rewrite_20261001/`, `air_simulation_20260915/`, plus `noncrossing_review/`, `TODO_2026-03.txt`, `mixture_gibbs.tex`, `mixture_gibbs.pdf`) |
| **New path** | `archive/paper/history/`. This is W-08's name. It keeps `.gitignore:11` (`**/history/**/build/`) valid. |
| **Reason** | `paper/` has 15 section files, the figures, the bibliography and the PDF, plus these 261 files of old builds, logs, snapshots and backups. They are ARCHIVED already; the only decision left was when. HQ's freeze keeps `paper/sections/`, `paper/main.tex`, the figures and the build files in place, and none of them is touched. |
| **References to update in the same commit** | `paper/README.md:30` (the `history/` row: point to `archive/paper/history/`). `experiments/README.md:16`, `:17`, `:19` (they name `paper/history/` as the source of notes for the six-level joint run, the air simulation and the pmala variants table). `engineering/E14_Inner_Rerun/DATA_MATCH.md:169`, `:197`, `:258` (relative links `../../paper/history/...`; they are links in a record: I will repoint them to `../../archive/paper/history/...` so that they resolve, which is a link repair; Engineering may prefer to leave them). `writing/W04_Paper/INCONSISTENCIES.md:98` (a pointer, `paper/history/scalability_rewrite_20261001/`; a path string in a Writing document: pointer fix only). `archive/README.md` (add a row). |
| **The public build (needs Engineering and HQ approval)** | `engineering/H_RW/remove-paths.txt:3` and `:5` select by the prefix `paper/history`: line 3 removes the two third-party article texts `…/Brantley_2020.txt` and `…/Onizuka_2023.txt`; line 5 removes the dated `main.pdf` snapshots at `…/before/main.pdf` and `…/build/main.pdf`. If the folder moves, the public build must still drop them. The edit is one alternation in each regex: `(?:Project_Paper/notes|paper/history)` becomes `(?:Project_Paper/notes|paper/history|archive/paper/history)`. The older paths stay in the alternation because the build reads the whole lineage. I checked `public_build.py`, `audit.py`, `build.sh` and the hook: none of them names `paper/history`. `strip-pdfs.txt` selects by blob id, so it does not depend on the path. **I will not touch `remove-paths.txt` without HQ's approval, and I recommend that Engineering reads the one-line change before it commits.** |
| **References left as they are** | `paper/sections/scalability.tex` (the grep for "history" in `paper/sections`, `paper/main.tex`, `paper/figures` returns nothing today); the E-03 records (`engineering/E03_Repo_Organization/PROPOSAL.md`, `migration/01_moves.sh`, `02_path_fixes.md`, `05_history_rewrite.sh`, the staged `03_new_files/*`); `engineering/H_RW/BLOB_INVENTORY.tsv`, `EXEMPTIONS.tsv`, `LOGIN_REMAINING.tsv` (private historical inventories); `writing/W08_Repo/*`; `hq/STATUS_2026-12-02.md` (frozen). No file inside `paper/history/` names `paper/history` or a `../..` path (grep: 0). |
| **Checked: sealed files** | No `SHA256SUMS`-style manifest lists a path under `paper/history/` (W-08 inventory, "no checksum or manifest file contains a current repo-relative path to these folders"; `paper/history/joint_sampler_rewrite_20261001/source_snapshot_sha256.json` seals file names relative to its folder). |
| **Risk** | Medium: 261 renames, and one build-data edit. A wrong `remove-paths.txt` would put two third-party article texts back into the public history, so the regex edit needs a second reader and, before the public build runs, a check that `audit.py scan` still reports the removal. The paper build is not touched (nothing in `paper/` includes these files). |

## M4. Two stray scratch files leave `experiments/scalability/`

| | |
|---|---|
| **Old paths** | `experiments/scalability/scalability_placeholder_20260916.tex.bak`, `experiments/scalability/compile_20260917.log` |
| **New path** | `archive/scratch_2026/scalability/` (same names) |
| **Reason** | A `.bak` file and a compile log in a results folder. `archive/scratch_2026/` already holds scratch of this kind. |
| **References to update** | None found: `git grep` of both file names, and of `.tex.bak`, finds nothing outside this map and `REPO_MAP.md`. `archive/README.md` (add a row for the new subfolder). |
| **Risk** | Very low. The rest of `experiments/scalability/` is not touched (the root README names that folder, and it is frozen). |

---

## Edits that need HQ's word, outside the four moves

| Item | What | Why I do not just do it |
|---|---|---|
| Root `README.md`, "Repository structure" (lines 273–286) | The block lists `paper/`, `method/`, `lean/`, `experiments/`, `applications/`, `examples/` and then says in a paragraph that `engineering/`, `theory/` and `writing/` hold the working records, `literature/` the reading list and `archive/` superseded material. `hq/` is not named. If the block is to "match reality when I finish", it needs `hq/` and four more lines, plus a pointer to `hq/REPO_MAP.md`. | The root README is on HQ's frozen list. I propose the exact text after HQ's answer. |
| Root `README.md`, "Shipped outputs", line 264 | It says `examples/readme_figures/reference_outputs/` holds "the saved curves behind the figure above (small CSV files, no posterior draws)". The folder holds the images only; the hero curves are `engineering/E20_Showcase/curves.csv`, and the growth curves are in `applications/Growth/results_joint_k2/`. | Frozen; and the public build does not ship `engineering/E20_Showcase/` unless Writing decides so. Writing's call (W-08). I have worded `examples/README.md` to match the files. |
| `hq/README.md` | A row for `REPO_MAP.md` and `REORG_MOVE_MAP.md`; it still says `audit_2026-12-02/astra.md` is not committed. | `hq/` is frozen. The scribe or HQ edits it. |

## Not moving, and why

| Candidate | Reason it stays |
|---|---|
| `archive/munich_rent/` | The public build removes the RDS draws by the path `archive/munich_rent/code/Others/results*/` and cites `code/DATA.md` (`engineering/H_RW/H3_PLAN.md`, `remove-paths.txt:2`). Moving it again needs an H-RW change for no gain. |
| `applications/Air Quality/` (the folder name has a space) | `public_build.py` (`SPOD_DIR`) and `remove-paths.txt:1` pin it. |
| `experiments/interior_quantiles/`, `joint_upper_levels/`, `extreme_quantiles/`, `air_simulation/` | Sealed packages with `SHA256SUMS`, runner and build references, and the paper's provenance index. |
| `experiments/scalability/` | Superseded, but the root README (frozen) names it. |
| `engineering/E03_Repo_Organization/migration/03_new_files/` (duplicates of root files) | The migration scripts and `CHECKLIST.md` name them; they are the record of E-03. |
| `engineering/E21_Hier_Lambda/recovered/snapshot_73dd7d4/` | Frozen recovery record. |
| `applications/Growth/Others/` (4 CSVs nothing references) | Probably inputs of the missing `growth_*` figure generators. Engineering to say; never delete or move on a guess. |
| `writing/W01_Statements/`, `W02_Theorems/`, `W03_Theorem/` | Superseded (the table in `writing/README.md` says "historical"). W01 is cited by `hq/OWNER_RULES.md` §8 item 12, by `theory/ALIGNMENT_MEMO.md` and by `theory/T05_Proofs/checks/gap_ratio_check.py`, all frozen. W02 and W03 alone could move, but a split would be odd. Revisit when T-11 closes. |
| `writing/W09_Thm1_Guide/` | Frozen as a whole (HQ). |
| `theory/` (T01–T06 into an archive subfolder, loose memos) | Frozen until T-11 closes. After that the clean-up is: T01–T06 and T08 to `theory/archive/`, with `THEOREM_INDEX.md` and the Lean-cited folders staying. That is a Phase C, with its own map. |
| `hq/STATUS_2026-12-02.md` and `hq/audit_2026-12-02/` | Frozen (HQ). |

## After approval

I run the commits in the order above, one per move, each with `git mv` and the reference edits, committed with explicit paths: `git mv` the folder, edit the listed files, `git add` those paths, `git commit -m "HQ-organizer: M<n> ..." -- <paths>`. Each message lists the moves. After the last commit I recheck every link and path in the files I edited with `git grep`, update `REPO_MAP.md` (new paths, and the clutter list), and report the hashes. I do not push.
