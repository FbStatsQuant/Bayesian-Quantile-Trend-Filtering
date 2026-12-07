# REPO_MAP: where everything is

Written by the HQ repo organiser, 2026-12-02 (Phase A: map and index, no files moved). It indexes every top-level folder and every task folder. Rules are in `OWNER_RULES.md` (O13); the other files of `hq/` are listed in `README.md`. Paths are repo-relative. Commit hashes are the first and last commit that touched the folder (`git log -- <folder>`); the E-03 migration commits (`1d40e99`, `2ed6bae`, `6aaf5ac`, `380bf08`, `7beb5d2`) only renamed folders, so for a moved folder the "made by" entry names the first content commit where there is one.

**Scribe refresh, 2026-12-07** (HQ request). Rows were added for the folders made since 12-02 that HQ named (E30–E33, T32–T34, W17–W21, Lean `RandLam/` and `RandLamJoint/`), and the status of changed rows was updated; each change says "(12-07)" and cites a commit or file. Other folders made since 12-02 (`engineering/E23_Rerun`, `E27_NOTS_Cleanup`, `E_T21_*`; `theory/T21_Natural_Prior`, `T31_Joint_Random_Lambda`; `writing/T21_Brief`, `W11`, `W13`–`W16`; `lean/BQTF/T21`) have no row yet. The frozen-area list of §7 and the clutter list of §8 are as of 12-02 and were not re-checked.

**Status words.** ACTIVE: work is still going on. DONE: finished and still true. SUPERSEDED: finished, but a later task or file replaces it. ARCHIVED: kept for the record only. NOT ADOPTED: finished, and the owner or HQ decided not to use the result.

**Find anything in a minute.**

| I want | Go to |
|---|---|
| The paper, its sections, its figures | `paper/` (`main.tex`, `sections/`, `figures/`); the PDF is `paper/main.pdf` |
| The samplers (the code the paper runs) | `method/individual/`, `method/joint/`, `method/admm_qtf/` |
| The Lean proofs of Theorems 1 and 2 | `lean/` (statements: `lean/BQTF/Spec.lean`, plain-language: `lean/docs/statements.md`). The paper's current random-penalty theorems (12-07): `lean/BQTF/RandLam/` (Theorem 1) and `lean/BQTF/RandLamJoint/` (Theorem 2), with `lean/docs/RandLam_statements.md` and `lean/docs/RandLamJoint_statements.md` |
| HQ's owner-level calls while Felipe is away (12-07) | `hq/P9_DECISIONS.md` (D1–D18) |
| Sampler verdicts (12-07) | `engineering/E32_Sampler_Check/REVIEW_*.md` |
| Which theorem is proved, audited, or pre-review | `theory/THEOREM_INDEX.md` |
| The current T-11 (random λ) work and round state | `theory/T11_Random_Lambda/` (`ROUND_LOG.md`, `HANDOFF_STATE.md`), summary in `hq/STATUS.md` |
| Where a paper table or figure came from | `experiments/README.md` (table and figure index) |
| What an E-xx run did and whether the paper uses it | `engineering/E<nn>_*/README.md`; adopted or not: `hq/OWNER_RULES.md` §6 (E10–E17) |
| An owner rule or decision | `hq/OWNER_RULES.md` |
| Live threads, open decisions, latest commits | `hq/STATUS.md` |
| Working rules (commits, paths, 5 MB hook) | `engineering/README.md` |
| The public-repo build and its privacy rules | `engineering/H_RW/PLAN.md`, `writing/W08_Repo/PROPOSAL.md` |
| Code style and paper style | `writing/W04_Paper/STYLE_GUIDE.md` |

## 1. Top-level folders

| Folder | Purpose | Status | Owner | Key files |
|---|---|---|---|---|
| `paper/` | The manuscript, its figures, and the dated edit-session notes | ACTIVE | Writing (edits only on HQ's instruction, W1) | `main.tex`, `sections/`, `references.bib`, `main.pdf`, `figures/`, `history/`, `README.md` |
| `method/` | The canonical sampler code, one copy | ACTIVE (frozen for the sampler work) | Engineering | `individual/Individual_Sampler_PMALA_Augmented.R`, `joint/Joint_Sampler_PMALA_Augmented.R`, `admm_qtf/ADMM_QTF_Individual.R`, `README.md` |
| `lean/` | Lean 4 proofs of Theorems 1 and 2 | DONE for Theorems 1 and 2; T-11 not formalised. (12-07) DONE also for the paper's current random-penalty Theorem 1 (12-06) and Theorem 2 (12-07), both Astra-reviewed (`ca2e7bd`, `0580299`; `lean/README.md`) | Lean | `BQTF/Spec.lean`, `AxiomCheck.lean`, `SHA256SUMS.txt`, `docs/statements.md`, `notes/PAPER_CORRECTIONS.md`, `README.md`, `PLAN.md` |
| `theory/` | Theory department: proofs, audits, the T-11 random-λ programme | ACTIVE (T-11); T01–T10 DONE. (12-07) T32 signed off, T33 done, T34 pre-review (§2) | Theory | `THEOREM_INDEX.md`, `T11_Random_Lambda/`, `README.md` (new) |
| `engineering/` | Engineering department: one folder per E-xx task, the working rules, the public-build kit | ACTIVE (E-21, H-RW). (12-07) ACTIVE: E30 validation on NOTS, E32 sampler check, E33 air pilot (§3) | Engineering | `README.md` (working rules), `E01_*` to `E21_*`, `H_RW/` |
| `writing/` | Writing department: one folder per W-xx task | ACTIVE (W-10). (12-07) Paper text-final, numerics pending (W20 `FINAL_DELIVERY.md`); W17–W21 in §4 | Writing | `README.md` (task table), `W04_Paper/STYLE_GUIDE.md`, `W04_Paper/INCONSISTENCIES.md` |
| `experiments/` | Everything that produced numbers in the paper: frozen packages, summaries, tables | DONE (records, kept as run) | Engineering | `README.md` (table-to-folder index), `interior_quantiles/`, `extreme_quantiles/`, `joint_upper_levels/`, `air_simulation/` |
| `applications/` | Real-data analyses (growth centiles, air-quality sensors) | DONE | Engineering | `README.md`, `Growth/`, `Air Quality/` |
| `examples/` | The README hero figure and the curves it is drawn from | DONE | Writing (W-08), data from Engineering (E-20) | `readme_figures/` |
| `literature/` | The reading list; one tracked PDF (our own earlier paper) | DONE | Theory | `READING_LIST.md`, `Large Prior.pdf` |
| `archive/` | Superseded material kept for the record | ARCHIVED | Engineering (HQ approves moves) | `README.md`, `archived_campaigns.md`, `munich_rent/` |
| `hq/` | HQ: rulebook, status board, audits, this map | ACTIVE | HQ (scribe keeps indexes) | `OWNER_RULES.md`, `STATUS.md`, `README.md`, `REPO_MAP.md` |
| root files | `README.md` (public front page), `LICENSE`, `CITATION.cff`, `.gitignore`, `.gitattributes`, `.githooks/` (5 MB size hook and allowlist) | ACTIVE | Writing (README, CITATION), Engineering (hooks) | |

Folders that are **not in git**: `ops/`, `runs/`, `tmp/` (machine-local, see `engineering/README.md`).

## 2. Theory (`theory/`), owner: Theory

The folder also holds three loose files: `THEOREM_INDEX.md` (the theorem status reference, cited by other departments), `ALIGNMENT_MEMO.md` (the 2026-11-23 memo behind T06) and `TUESDAY_PLAN.md` (the 2026-11-24 plan).

| Folder | Purpose | Status | Key files | Made by | Superseded by |
|---|---|---|---|---|---|
| `T01_Prior_Art/` | Search: is there a contraction proof for our model? Verdict: no, the target is open | DONE | `REPORT.md`, `search_log.md` | `1d40e99` (single commit) | none |
| `T02_Syring_Martin/` | Feasibility read of Syring and Martin (2023): at fixed σ our posterior is their Gibbs posterior | DONE | `ASSESSMENT.md` | `1d40e99` | none |
| `T03_Feasibility/` | Week-1 feasibility memo and statement drafts (Stage A); `scratch/` holds numerical checks and their `.out` files | SUPERSEDED | `MEMO.md` (FINAL), `STATEMENT_DRAFT.md` (v3.1), `REVISION_L6_L10.md`, `scratch/` | `1d40e99` … `858fa5b` | T07 for the paper's theorem |
| `T04_Template_Sweep/` | Search for a proof template. Verdict: nobody has a proof we could copy | DONE | `SHORTLIST.md`, `search_log.md` | `1d40e99`, `8ee739b` | none |
| `T05_Proofs/` | Theorem B: oracle contraction under a global MGF condition, lemmas L2–L10, `checks/` | DONE (fallback theorem, not in the paper) | `THEOREM_B_COMPLETE.md`, `SKELETON.md`, `B_light_tail.md` | `1d40e99` … `6f988d6` | T07 for the paper (Theorem 1) |
| `T06_Alignment/` | The learned-σ / learned-λ programme (theorems C, C*, V0T*, LB, J, H and more) and the Fable/Astra work files; `.py` checks | DONE (mostly AUDITED, not in the paper by W2) | `THEOREM_C.md`, `THEOREM_C_STAR.md`, `FABLE_*.md`, `astra_*.md` | `706f352` … `58a0da8` | bears on T11 (floor-free question) |
| `T07_Bayes_Thm3/` | The Bayesian version of Padilla and Chatterjee's Theorem 3. It became the paper's Theorem 1 | DONE, AUDITED, Lean-verified. **FROZEN (Lean)** | `T07a_statement.tex`, `T07c_proof.tex`, `AUDIT.md`, `PADILLA_THM3_BREAKDOWN.md` | `97af150` … `fae4124` | none (it is the paper's Theorem 1) (12-07: the paper's current Theorem 1 is the random-λ version, W17; Lean `RandLam/`) |
| `T08_Joint_Feasibility/` | Can the T07 rate extend to the joint non-crossing sampler? Yes | DONE | `NOTE.md`, three agent answers | `b19ed3c` | T09 |
| `T09_Joint_Theorem/` | The joint non-crossing theorem (the paper's Theorem 2) | DONE, AUDITED over 3 rounds, Lean-verified. **FROZEN (Lean)** | `STATEMENT.tex`, `PROOF.tex`, `T09.tex`, `AUDIT.md` | `af1e7c8`, `f7b8e38` | none (12-07: the paper's current Theorem 2 is the random-λ joint version from T32, W18; Lean `RandLamJoint/`) |
| `T10_gr_positivity/` | Proof that the appendix constant g_r is positive | DONE. **FROZEN (Lean)** | `NOTE.md`, `INSERT.tex`, `appendix_theory.diff` | `0c9f176` | none |
| `T11_Random_Lambda/` | The random-λ programme: write-up, theorem sheet, review rounds, advisers' drafts, engineering plan | **ACTIVE. FROZEN** (review round R1; briefs cite exact paths) | `WRITEUP.tex`, `ROUND_LOG.md`, `HANDOFF_STATE.md`, `ENG_THEORY_PLAN.md`, `G1G2_CANDIDATES.md`, `rounds/R1/`, `drafts/` | `5efa1e9` … `ebd8862` (48 commits) | none. (12-07) Since 12-02: T-11 v1 frozen, WRITEUP at `cf5d81e`, errata go to v1.1 (T22, `hq/OWNER_RULES.md:130`) |
| `T32_Joint_Random_Lambda_Proof/` | (12-07) The joint-quantile theorem with random λ (support condition), full T23 protocol; its Corollary R became the paper's Theorem 2 (W18) | DONE, SIGNED OFF on `FINAL.tex` (Astra close-out 22 PASS, 0 FAIL; `ROUND_LOG.md`) | `README.md`, `ROUND_LOG.md`, `FINAL.tex`, `FINAL.pdf`, `rounds/` | `a180436` … `78e68b6` (34 commits; sign-off `cffe127`) | none |
| `T33_Paper_Proof_Review/` | (12-07) Review of the paper's proofs of Theorems 1 and 2, triage and fixes | DONE: both theorems stand, 0 errors, 0 gaps; fixes in the paper, verifier 16/0 (`6c37b59`; `hq/P9_DECISIONS.md` D15, D16) | `BRIEF.md`, `review_T1.md`, `review_T2.md`, `fix.md`, `verify.md` | `6a22d5c` … `6c37b59` (9 commits) | none |
| `T34_Air_Line_Constant/` | (12-07) The line-draw constant c at the air σ̃, for E33 (efficiency only) | PRE-REVIEW heuristic; no code, no runs (`NOTE.md`) | `NOTE.md` | `ea3f370` (single commit) | none |

## 3. Engineering (`engineering/`), owner: Engineering

Top level: `README.md` is the working-rules file (commits, absolute paths, size hook, ops folders, rerun note). There is no folder `E11_*`: E-11 was only ever recorded inside `E10_Lambda_Mixing/STATUS.md`. E-22 has no folder (its commits are `86e9292`, `2a11e15`, `d34a38b`: documentation refresh and path fixes).

| Folder | Purpose | Status | Key files | Made by | Superseded by |
|---|---|---|---|---|---|
| `E01_Ops_Watchdog/` | 21:00 CT watchdog and runner wait fix for the E-01 ops pipeline (Owls-only) | ARCHIVED in effect: Owls is down, not running on the PC | `README.md` | `72f8d05`, `86e9292` | none |
| `E02_Rate_Sims/` | Contraction-rate simulations with the exact banded Gibbs sampler, for Theory | DONE (evidence for Theory, not in the paper) | `REPORT.md`, `e02_lib.R`, `run_grid.R`, `tables/`, `figs/` | `1d40e99` … `62627b1` | none |
| `E03_Repo_Organization/` | The 2026-11-22 repository reorganisation: inventory, proposal, migration scripts | DONE (historical record; the migration scripts carry old paths on purpose) | `PROPOSAL.md`, `INVENTORY.md`, `migration/` | `1d40e99` … `23ca11e` | this organisation (O13) for the layout |
| `E04_Sampler_Check/` | Fitness check of the samplers E-02 uses; Astra's review | DONE | `REPORT.md`, `REVIEW_ASTRA.md`, `CHANGES.md` | `1d40e99` … `62627b1` | none |
| `E05_PMALA_Fix/` | Can the paper's P-MALA be fixed cheaply for b0 = n⁻²? No | DONE (negative) | `REPORT.md` | `1d40e99` … `62627b1` | none |
| `E06_Rate_Validation/` | Rate validation by Gibbs at fixed λ, σ; a paper-section stub | DONE; NOT in the paper | `DESIGN.md`, `e06_run.R`, `paper_section.tex`, `tables/`, `figs/` | `83c3847` … `62627b1` | none |
| `E07_Tuning_Free/` | Search for a tuning-free, better sampler. Route B closed (the joint gate failed the MSE bar) | DONE (negative); `PAPER_RISK_convergence.md` still bears on the paper | `PROPOSAL.md`, `ROUTE_B_CLOSEOUT_INTERNAL.md`, `PAPER_RISK_convergence.md`, `joint_gibbs/`, `sigma_sprint/` | `6fb245a` … `c4aedda` (59 commits) | none |
| `E08_Lambda_Prior/` | Quick look: λ ~ Gamma(1, b0), b0 = 1e-5 vs 1e-3, one seed | DONE (the fits were on Owls and are lost) | `README.md` | `1138177`, `62627b1` | E-13a, E-14 |
| `E09_NOTS_Cleanup/` | NOTS disk diagnosis and cleanup; the legacy archive manifest | DONE | `README.md`, `quant_reg_archive/INDEX.md`, `MANIFEST.sha256` | `9832b91` … `789ff2b` | none. The manifest path is named by the public build |
| `E10_Lambda_Mixing/` | Spline-held ASIS λ move; n = 2000 side-by-side | DONE. STOPPED by Felipe 11-25 before the n = 5000 calibration | `STATUS.md`, `e10_run.R`, `h2h_n2000/` | `d1f2e77` … `4fceea8` | the move was adopted in E-13a |
| `E12_Disk_Reorg/` | One BQTF folder per machine (`ops/`, `runs/`, `tmp/`) | DONE; the Owls side is unreachable | `README.md` | `62627b1` … `86e9292` | none |
| `E13_Joint_b0/` | Joint sampler: choice of b0, warm-start and z-draw fixes (the E-13a sampler, `63f2a56`) | DONE | `README.md`, `CHANGES.md`, `DIAGNOSIS.md` | `d5d7483` … `4fceea8` | none (its code is in `method/`) |
| `E14_Inner_Rerun/` | Interior-quantile rerun, 3,000 fits; source of the Bayesian-PMALA rows of the six interior tables | DONE, **ADOPTED** | `README.md`, `RUN.md`, `DATA_MATCH.md`, `e14_run.R`, `e14_tables.R`, `out/` | `d6c4177` … `8be4523` (18 commits) | none |
| `E15_Extreme_Individual/` | Extreme upper quantiles, individual sampler, 3,600 fits | DONE, **NOT ADOPTED** (b0 kept) | `RUN.md`, `PROVENANCE.md`, `recomputed_claims.md`, `e15_run.R` | `9215656` … `ef57afe` | the October campaign stays in the paper |
| `E16_n2000_b0/` | b0 decision at n = 2000, pre-registered | POSTPONED by the owner (pilot stopped) | `README.md` | `3982a70` … `984eb4f` | none |
| `E17_b0_1e5/` | Everything at b0 = 1e-5, for HQ only | DONE, **NOT ADOPTED** | `README.md`, `e17_run.R`, `out/` | `1bbecc1` … `58cd8c9` | none (W-06 holds the unapplied patch) |
| `E18_Air_Refit/` | Air-quality refit at a0 = n; source of paper Table 6 and the SPod figure | DONE, **ADOPTED** | `README.md`, `e18_run.R`, `e18_prepare_spod.R`, `results_a0_n/` | `5f69f10` … `86e9292` (34 commits) | none |
| `E19_Default_Prior/` | Air prior Gamma(n, 1e-2) as the interior default: FAIL | DONE (FAIL; air-only framing stands) | `README.md` | `49e625d` … `e71ed79` | none |
| `E20_Showcase/` | Fits behind the README hero figure | DONE | `README.md` | `9c80936`, `86e9292` | none |
| `E21_Hier_Lambda/` | Hierarchical (beta-prime) λ priors: pilot code recovered from NOTS, cap diagnostic | **ACTIVE. FROZEN** (runners on NOTS) | `README.md`, `e21_run.R`, `fit.R`, `recovered/` | `3e482a2` … `a16417d` | none |
| `E30_Joint/` | (12-07) The floored joint sampler (target of Theorem 2): spec, sampler, kernels, tests, runner, reader, validation plan and manifests (P9) | **ACTIVE.** Final sha `ab33d2c3`; b3 PASS on NOTS (job 3131013); validation A/B running on NOTS (A's E30 rows job 3131081) (`6df360e`, `LOG.md`). PC mixing probe: J6 does not mix to D1 (`a9819f3`, `MIXING_PROBE.md`). Two production-staging blockers (`VALIDATION_PLAN.md:63–64`) | `DESIGN_SPEC.md`, `JOINT_LAMBDA_SPEC.md`, `VALIDATION_PLAN.md`, `LOG.md`, `sampler/`, `tests/`, `joint_run.R`, `joint_read.R`, `manifests/` | `3b7c62a` … `ec8edf8` (45 commits) | none |
| `E31_Engines/` | (12-07) Onizuka (Laplace, HS; exact banded θ update) and ADMM engines for the selection cycle | ACTIVE (cycle engines; no production Onizuka run before HQ's go, `README.md`) | `README.md`, `BQTF-function_banded.R`, `VALIDATION_BASIS.md`, `CYCLE_DRIVER.md` | `0ad2a60` … `67f2cd7` (28 commits) | none |
| `E32_Sampler_Check/` | (12-07) Read-only review and targeted tests of every sampler, individual to joint (Felipe 12-07) | ACTIVE: reviews in (H works; J works-with-fixes; J-pub problem; I0 works; G works-with-fixes; E30 works-with-fixes; O works); tests running on the PC; `RESULT.md` not yet written | `README.md`, `REVIEW_H.md`, `REVIEW_J.md`, `REVIEW_E30.md`, `REVIEW_KERNELS.md`, `REVIEW_ONIZUKA.md`, `tests/` | `6a9bbec` … `841d03b` (30 commits) | none |
| `E33_Air_Sampler/` | (12-07) A sampler for the air data (simulation and SPod): H with P2 through a new runner; NOTS pilot | **ACTIVE**: pilot running on NOTS (HQ, 12-07); plan and pre-registration in `PILOT_PLAN.md` (`62f0344`) | `STATUS.md`, `PILOT_PLAN.md`, `air_run.R`, `air_read.R`, `parity_check.R`, `air_batch.slurm`, `results/` | `de21d2c` … `1076cde` (7 commits) | none |
| `H_RW/` | The public-repository build kit (filter-repo pipeline, privacy rules, audits, hook draft) | ACTIVE (waits for submission). **Build-bound: every path in it is pinned** | `PLAN.md`, `build.sh`, `public_build.py`, `audit.py`, `remove-paths.txt`, `replace-text.txt` | `6db3469` … `86e9292` | none |

## 4. Writing (`writing/`), owner: Writing

`writing/README.md` has the task table and the waiting list. W-05 has no folder (its work is in `paper/`).

| Folder | Purpose | Status | Key files | Made by | Superseded by |
|---|---|---|---|---|---|
| `W01_Statements/` | Statement drafts for the learned-σ programme | SUPERSEDED (paper scope limited 11-24/25) | `statements.tex`, `statements.pdf` | `c4a3531` … `49babad` | `theory/THEOREM_INDEX.md`, the paper |
| `W02_Theorems/` | "The theorems, as proved on 23 November" | SUPERSEDED | `theorems.tex` | `30cf590` … `66b32fc` | the paper |
| `W03_Theorem/` | The audited single-level theorem; source of Section 3 | SUPERSEDED | `theorem.tex` | `b8e6c52` | paper Section 3 and Appendix A |
| `W04_Paper/` | Voice pass; style guide; the open-items log | DONE. The style guide and `INCONSISTENCIES.md` are living references | `STYLE_GUIDE.md`, `INCONSISTENCIES.md`, `VOICE_REVIEW.md` | `587ba23` … `f8407f7` | none |
| `W06_E17/` | E-17 paper patch (b0 = 1e-5) | NOT ADOPTED. Do not apply | `README.md`, `E17_paper_NOT_ADOPTED.patch` | `6f38ba9` | none |
| `W07_Appendix/` | Rebuild of Appendices C, D and E | DONE | `BRIEF.md`, `OUTLINE.md`, `PROVENANCE.md`, `C_REPORT.md` | `bbea7e5` … `66fce04` | none |
| `W08_Repo/` | Public-repo arrangement: brief, proposal, drafts, reviews; produced the root `README.md` | DONE (the proposal; the build is `engineering/H_RW/`) | `PROPOSAL.md`, `BRIEF.md`, `drafts/` | `d387043` … `dea27b1` | none |
| `W09_Thm1_Guide/` | 19-page reading guide to the proof of Theorem 1. **Move only as a whole folder** | DONE | `thm1_guide.tex`, `content.tex`, `thm1_guide.pdf` | `900c4c7`, `b05be37` | none |
| `W10_PC_Review/` | PC review round and audit fixes | ACTIVE (open items in its README) | `README.md` | `9e08b87` | none |
| `W17_Paper_Update/` | (12-07) Paper Theorem 1 with a random λ; truncated Gamma prior; appendix proof; correctness pass | DONE (`W20_Polish/FINAL_DELIVERY.md`) | see `git log -- writing/W17_Paper_Update` | `1fef7e3`, `64e4368` | none |
| `W18_Joint_Theorem/` | (12-07) Paper Theorem 2 (joint, non-crossing) from T32; correctness and consistency passes | DONE for the text (`FINAL_DELIVERY.md`); later safeguard (iii) edits to 12-07 | see `git log -- writing/W18_Joint_Theorem` | `807dcb0` … `dac1c08` (13 commits) | none |
| `W19_Notation_Audit/` | (12-07) Notation audit; new A.1 "Notation and conventions" | DONE | see `git log -- writing/W19_Notation_Audit` | `9fb362b` (single commit) | none |
| `W19b_Lambda_Methodology/` | (12-07) Methodology and App. C matched to the current λ treatment; the floored joint sampler as target | DONE (follow-ups in `hq/P9_DECISIONS.md` D12) | see `git log -- writing/W19b_Lambda_Methodology` | `2161856` (single commit) | none |
| `W20_Polish/` | (12-07) Polish, end-to-end consistency, renames, cold read; the final-paper delivery note | DONE: text-final, numerics pending (D8). Later WD fixes to 12-07 (`e7a8725`) | `FINAL_DELIVERY.md` | `2161856` … `e7a8725` (6 commits) | none |
| `W21_Joint_Code_Match/` | (12-07) The paper's joint sampler text matched to the E30 code | DONE; target unchanged (D18) | see `git log -- writing/W21_Joint_Code_Match` | `4642bb0` (single commit) | none |

## 5. Experiments (`experiments/`), owner: Engineering

Everything here is a record of a finished campaign. The packages carry `SHA256SUMS`, and their internal paths are historical: do not edit them. Raw per-task outputs are on the PC (`archive/archived_campaigns.md`). All six folders were created by the E-03 move `2ed6bae`.

| Folder | Purpose | Status | Key files | Last commit | Superseded by |
|---|---|---|---|---|---|
| `interior_quantiles/` | October 2026 campaign, interior levels: `individual_nots_20261003/` (VS, S) and `joint_nots/` | DONE. The competitor rows of the paper still come from here | `individual_nots_20261003/paper_reference/`, `joint_nots/paper_reference/` | `8084f34` | the Bayesian-PMALA rows: `engineering/E14_Inner_Rerun/` |
| `extreme_quantiles/` | Extreme upper levels: four packages, three table folders | DONE (paper Tables 3–4 and crossings) | `packages/`, `tables_20261008/`, `tables_20261023/`, `DEPLOYMENT_NOTES.md` | `82ea05e` | none |
| `joint_upper_levels/` | Six-level joint run, 100 seeds, and its package | DONE (paper six-level results) | `README.md`, `runs/VS_upper6_100seeds_Rdefaults_b001_20261002/`, `paper_reference/` | `86e9292` | none |
| `air_simulation/` | Brantley-style air-quality simulation drivers and the Onizuka-Laplace add-on | DONE (Onizuka column of Table 6) | `drivers/`, `onizuka_laplace_20261023/` | `4fceea8` | PMALA and ADMM columns: `engineering/E18_Air_Refit/` |
| `scalability/` | Time-per-sweep benchmark and unused figures | SUPERSEDED (historical record; the paper's cost table is authoritative; generators broken) | `README.md`, `timings.csv`, `figures_unused/` | `f18727f` | `paper/sections/scalability.tex` |
| `pilots/` (moved to `archive/pilots/`, M2, `60477b1`) | Small pilot runs at n = 500, seed 1 (default prior, individual, joint, λ mixing) | DONE (internal) | `lambda_mixing/README.md`, `joint_results_joint/` | `86e9292` | none |

## 6. Applications, archive, examples, literature, method, paper, lean

| Folder | Purpose | Status | Owner | Key files | Made by / superseded by |
|---|---|---|---|---|---|
| `applications/Growth/` | Dutch growth centiles: data, joint fit, plots, shipped fit `results_joint_k2/`; `Others/` holds four small CSVs that nothing references | DONE | Engineering | `Growth_Joint_PMALA_k2.R`, `Growth_plots_k2.R`, `data/fdgs.csv`, `results_joint_k2/` | `6aaf5ac` … `2a11e15`. The paper's growth figures come from other fits whose script is missing |
| `applications/Air Quality/` | Raw SPod sensor CSVs (7 files) and `DATA.md`. The public build drops the raw files | DONE | Engineering | `DATA.md`, `S08_2018-06-15.csv` | `6aaf5ac` … `86e9292`. The derived series the paper uses comes from `engineering/E18_Air_Refit/` |
| `archive/munich_rent/` | The dropped Munich-rent application: code, figures, 33 RDS draws (dropped by the public build) | ARCHIVED | Engineering | `code/DATA.md`, `figures/` | `380bf08`, moved from `applications/` in W-08 M1 |
| `archive/scratch_2026/` | Two page-render previews | ARCHIVED | Engineering | `air_lap_previews/` | `380bf08` |
| `examples/readme_figures/` | The README hero figure, its script and saved curves | DONE | Writing | `README.md`, `make_readme_figures.R`, `reference_outputs/readme_combined.png` | `8be4523` … `b291029` |
| `literature/` | Reading list; the third-party PDFs are untracked | DONE | Theory | `READING_LIST.md`, `README.md`, `Large Prior.pdf` | `d3fd95f` (renamed from `Papers/`) |
| `method/individual/`, `method/joint/`, `method/admm_qtf/` | The three sampler entry points (see `method/README.md`) | ACTIVE, frozen. (12-07) E32 verdicts: individual (I0) works; joint at HEAD (J) works-with-fixes (`engineering/E32_Sampler_Check/REVIEW_J.md`) | Engineering | see `method/README.md` | `7beb5d2` … `86e9292` |
| `paper/sections/`, `paper/figures/` | Section files; the figures the paper includes | ACTIVE, frozen (Writing build) | Writing | `main.tex` inputs `sections/` | `cf8df62` … `f8407f7` |
| `paper/history/` | 261 files of dated edit-session notes (2026-09 and 2026-10): builds, backups, QA, snapshots | ARCHIVED (inside `paper/`) | Writing | subfolders named `<topic>_<date>/` | none. **Named by the public build** (`engineering/H_RW/remove-paths.txt`) |
| `lean/BQTF/`, `lean/docs/`, `lean/notes/` | The development, the plain-language statements, reviews and work logs | DONE (Theorems 1–2). Frozen. (12-07) Since 12-02 also `docs/RandLam*_statements.md`, `notes/builds/`, and the folders below | Lean | `Spec.lean`, `Main.lean`, `Joint/Main.lean`; `notes/reviews/`, `notes/audits/`, `notes/logs/` | `cd29334` … `6f66f73`; to `aafd1f8` (12-07) |
| `lean/BQTF/RandLam/` | (12-07) The paper's current Theorem 1 (random penalty): `RandLam.rand_main_theorem : RandMainStatement`, truncated Gamma proposition, posterior form and propriety | DONE 12-06. Astra final review APPROVE; AxiomCheck 13/13 standard axioms (`ca2e7bd`) | Lean | `docs/RandLam_statements.md`, `notes/reviews/RandLam_FinalReview_Astra_2026-12-06.md`, `notes/builds/2026-12-06_PC_randlam.md` | `b2a5d4b` … `ca2e7bd` (15 commits) |
| `lean/BQTF/RandLamJoint/` | (12-07) The paper's current Theorem 2 (joint, non-crossing, J ≥ 2, random penalties): `RandLamJoint.rand_joint_theorem : RandJointStatement`, joint posterior form and propriety | DONE 12-07. Astra final review APPROVE WITH CHANGES, all fixed; AxiomCheck 17/17 standard axioms (`0580299`) | Lean | `docs/RandLamJoint_statements.md`, `notes/reviews/RandLamJoint_FinalReview_Astra_2026-12-07.md`, `notes/builds/2026-12-07_PC_randlamjoint.md` | `5291d2d` … `0580299` (12 commits) |

## 7. Frozen areas (no moves or renames)

HQ's list of 2026-12-02 (as extended during the day). In these areas a README or an index may still be added; nothing may move or be renamed.

- **All of `theory/`** until T-11 closes, because running agents cite its paths. Explicitly: `T11_Random_Lambda/` (active review round), `T05_Proofs/`, `T06_Alignment/`, `T07_Bayes_Thm3/`, `T09_Joint_Theorem/`, `T10_gr_positivity/` (the last three are also cited by `lean/PLAN.md` and `lean/notes/PAPER_CORRECTIONS.md`), and `THEOREM_INDEX.md`.
- **All of `hq/`** as it exists now: `OWNER_RULES.md`, `README.md`, `STATUS.md`, `STATUS_2026-12-02.md`, `audit_2026-12-02/*`.
- **All of `literature/`.**
- `engineering/E21_Hier_Lambda/` and the E-22 tests.
- `method/` (runners source it by path).
- `lean/` (checksums, build).
- `paper/sections/`, `paper/main.tex`, `paper/references.bib`, `paper/latexmkrc`, `paper/compile.bat`, `paper/main.pdf`, and `paper/figures/` except the unused `nile_*` files.
- `paper/figures/make_spod_pmala_figure.R` with its input `engineering/E18_Air_Refit/results_a0_n/spod_curves.csv`.
- Root `README.md`, `CITATION.cff`, and `examples/readme_figures/reference_outputs/readme_combined.png`.
- `writing/W09_Thm1_Guide/`, as a whole and in its parts. Other `writing/` folders may move under an approved map if `writing/README.md` is updated.
- Sealed Engineering run records that a paper table cites (any `RUN_LEDGER`, `valid_reps.csv`, `results_*/`) unless the move map updates every citation.
- Every path that a runner, Slurm file, Makefile, `.bat` or the H-RW build names.

- **Added by HQ from Engineering, 2026-12-02 (after M1, M2, M4):**
  - `engineering/E14_Inner_Rerun/`, `E15_Extreme_Individual/`, `E17_b0_1e5/`, `E18_Air_Refit/`, `E19_Default_Prior/`, `E20_Showcase/` (at least `curves.csv`), `H_RW/`, `.githooks/`, and `engineering/README.md`.
  - **All of `experiments/`**: sealed packages, `SHA256SUMS` and the manifests that the H-RW build resolves.
  - `applications/Air Quality/S08_2018-06-15.csv` and **all of `applications/Growth/`**.
  - `ops/`, `runs/`, `tmp/` (git-ignored, machine-local): the names only.

**Still movable, with every reference updated in the same commit:** `engineering/E02` to `E13` (historical). No further moves are proposed today. Phase B ends after M3, which waits for Engineering's OK on the `remove-paths.txt` change (`REORG_MOVE_MAP.md`).

The unfrozen remainder before this addition (now narrowed by the list above): `paper/figures/nile_*` (done, M1), `paper/history/` (M3, pending, build-bound), the other `writing/` folders, `engineering/E02`–`E13`, and `archive/`.

**Paths the H-RW public build pins** (from `engineering/H_RW/remove-paths.txt`, `public_build.py`, `audit.py`, `build.sh`). Treat each as frozen until Engineering updates the build:

- `applications/Air Quality/` (the raw CSV pattern and the derived CSV `spod_s08_d_2018-06-15_10s.csv`, with `DATA.md`).
- `archive/munich_rent/code/Others/results*/` (RDS draws) and `archive/munich_rent/code/DATA.md`.
- `paper/history/*/(before|build)/main.pdf`, and `paper/history/*/(Brantley_2020|Onizuka_2023).txt`.
- `literature/*.pdf` (except `literature/Large Prior.pdf`).
- `experiments/interior_quantiles/individual_nots_20261003/` (three tar archives) and `experiments/joint_upper_levels/` (`runs/*/metadata/monitor/history.jsonl`, and the comparison-source mapping).
- `engineering/E09_NOTS_Cleanup/quant_reg_archive/MANIFEST.sha256`, `engineering/E03_Repo_Organization/migration/strip_blobs.txt` and `hash_map.tsv`, `engineering/E07_Tuning_Free/joint_gibbs/validate/inputs/`.
- `engineering/E18_Air_Refit/e18_prepare_spod.R`, `engineering/H_RW/export_spod.R`.
- `lean/SHA256SUMS.txt`, `paper/main.tex`, `paper/main.pdf`.

## 8. Clutter list (Phase A finding, as of the map; see 8.0 for what has moved since)

**8.0 Moves done in Phase B (2026-12-02; see `REORG_MOVE_MAP.md`).** M1 `25976fe`: the five `paper/figures/nile_*` files are now in `archive/nile_figures/`. M4 `326375d`: the `.tex.bak` and the compile log of `experiments/scalability/` are now in `archive/scratch_2026/scalability/`. M2 `60477b1`: `experiments/pilots/` is now `archive/pilots/`. M3 `3a52b98`: `paper/history/` (262 files) is now `archive/paper/history/`, and `remove-paths.txt` lines 3 and 5 carry the new prefix (Engineering OK). Phase B is complete. Root README: `b82821d`. Rows below that name the old paths of M1 to M4 describe the state before these moves.
Reference checks use `git grep -F` on the path or file name, run on 2026-12-02.

**8.1 Stray LaTeX build products.** The `.gitignore` excludes `paper/*.aux` and friends and `**/history/**/build/`, but six build products are tracked anyway:

- `paper/history/simulation_revision_20260914/build/main.{aux,bbl,blg,log,out,toc}` (`main.toc` is empty).
- Build logs: `paper/history/joint_extreme_results_20261002/{build.log,before/main.log}`, `paper/history/scalability_rewrite_20261001/latex_final.log`, `paper/history/joint_sampler_rewrite_20261001/qa/*.log`.
- Also in that folder: `build-*.txt` and `bibtex*.txt` outputs, three of which are byte-identical pairs (`paper/history/simulation_revision_20260914/{bibtex.txt,bibtex-final.txt}` and `paper/history/writing_sync_20260914/bibtex.txt`; `build-final.txt` and `build-recover2.txt`; `build-pass2.txt` and `build-pass3.txt`).
- Action: none by themselves (they are inside `paper/history/`, which the public build names). Recommended: leave, and mark `paper/history/` as ARCHIVED in its README.

**8.2 Other stray files.**

| Path | Finding | Nothing references it? |
|---|---|---|
| `experiments/scalability/scalability_placeholder_20260916.tex.bak` | a `.bak` file | yes (no hit) |
| `experiments/scalability/compile_20260917.log` | a compile log | yes (no hit) |
| `paper/figures/nile_diagnostic_summary.png`, `nile_individual_sampler.pdf`, `nile_running_mean_stability.png`, `nile_scale_trace_acf_diagnostics.png`, `nile_trace_acf_diagnostics.png` | five figures no section includes (the Nile data is not in the repo either). HQ allows these to move | yes: only `paper/README.md`, `experiments/README.md`, `applications/README.md` mention them by name, and old notes under `paper/history/` |
| `applications/Growth/Others/` (4 CSVs: `growth_inputs_for_sampler.csv`, `growth_slot_counts.csv`, `lms_centiles_boys7482.csv`, `lms_centiles_boys7482_auto.csv`) | orphans: no script or document names them. They look like inputs of the missing `growth_pmala_*` and `growth_lms_*` generators | yes. **Do not move.** Ask Engineering what they are |
| `paper/history/mixture_gibbs.{tex,pdf}` | a loose file at the top of `paper/history/` | only `engineering/E03_Repo_Organization/` records |
| `paper/history/TODO_2026-03.txt` | an old to-do list | named in `paper/README.md` only |
| `archive/munich_rent/code/Others/.Rhistory`; two `.err` files under `experiments/joint_upper_levels/runs/*/`; three `.txt` files in `experiments/pilots/joint_results_joint/` (`*_err_*.txt`); `paper/history/simulation_revision_20260914/build/main.toc` | 7 empty files | yes, empty. Keep (they sit in sealed or history folders) |

**8.3 Duplicates (same content, different path).** Most are frozen packages that must stay as they are (each package's `SHA256SUMS` seals its own copy). I list them so that nobody "cleans" them.

| Duplicate set | Count | Verdict |
|---|---|---|
| `prox_admm_metric.cpp`, `Individual_Sampler_PMALA_Augmented.R`, `prox_box_metric.cpp`, `Joint_Sampler_PMALA_Augmented.R` inside `experiments/*/source/`, `experiments/*/*/source/`, and `paper/history/joint_sampler_rewrite_20261001/{qa/kernel_check,source_snapshot}/` | 11, 7, 4, 4 | frozen packages; each documents what that campaign ran. Keep |
| `experiments/joint_upper_levels/` top-level code (`worker.R`, `config.R`, `slurm/`, `submit.sh`, `common.R`, …) against `experiments/joint_upper_levels/runs/VS_upper6_100seeds_Rdefaults_b001_20261002/code/` | about 20 files | the run folder keeps its own sealed copy. Keep; named by the build's manifest mapping |
| `experiments/interior_quantiles/individual_nots_20261003/` top-level scripts against `S_b00005/`, `S_b0001/`, `VS_b0001/` (`worker.R`, `environment.sh`, `run_task.sh`, `release.sh`, …) and the repeated `deployment/<timestamp>_*/command.sh` and `exit_status.txt` (18 identical `exit_status.txt`) | many | sealed package. Keep |
| `engineering/E14_Inner_Rerun/out/b1e3/` against `out/` (`vs_int_mse.tex`, `vs_int_mad.tex`, `vs_int_mciw.tex`, `run_issues.csv`) and `engineering/E17_b0_1e5/out/interior/out/run_issues.csv` | 3 + 3 + 1 | `b1e3/` is the S-at-1e-3 set; the identical files are table copies. Engineering to say whether `out/b1e3/` is cited. Keep |
| `engineering/E03_Repo_Organization/migration/03_new_files/` against the repo root (`LICENSE`, `.githooks/pre-commit`, `.githooks/size_allowlist.txt`, `literature/READING_LIST.md`, `archive/archived_campaigns.md`, `engineering/NOTS_EXERCISE_PATTERN.md`) | 6 | staging copies for the E-03 migration; `01_moves.sh` and `CHECKLIST.md` name them. Keep as a record |
| `engineering/E21_Hier_Lambda/` runner files against `recovered/snapshot_73dd7d4/` | 5 | the snapshot is the recovery record (frozen). Keep |
| `archive/munich_rent/code/results_k2/figures/*.pdf` against `archive/munich_rent/figures/*.pdf` (4 pairs); `…/Others/results*/` figures against `paper/history/munich_k2_update_20261013/before/figures/` (3 pairs); `…/Others/results/diagnostics/*.png` against `archive/munich_rent/figures/` (2 pairs) | 9 | archived; the Munich RDS draws are named by the public build. Keep; no gain from moving |
| `experiments/joint_upper_levels/runs/*/summary/comparison_paper_table2.csv` against `paper/history/joint_extreme_results_20261002/comparison_paper_table2.csv`; `…/paper_reference/table2_mse.csv` against `experiments/joint_upper_levels/paper_reference/table2_mse.csv` | 2 | keep |
| `engineering/E18_Air_Refit/results_a0_1/discarded_reps.csv` against `results_a0_n/discarded_reps.csv` | 1 | keep |

**8.4 Superseded drafts that still sit beside the live file.**

| Path | Superseded by |
|---|---|
| `writing/W01_Statements/`, `W02_Theorems/`, `W03_Theorem/` (each with a PDF built from its `.tex`) | the paper, `theory/THEOREM_INDEX.md` (all three already marked historical in `writing/README.md`) |
| `engineering/E07_Tuning_Free/PROPOSAL_v1.md`, `PLAN_v3_INTERNAL.md` | `PROPOSAL.md` (v2), then `ROUTE_B_CLOSEOUT_INTERNAL.md` |
| `theory/T03_Feasibility/` (memo, `STATEMENT_DRAFT.md` v3.1) | T07 |
| `theory/T11_Random_Lambda/drafts/` (A1, A2, A2b, A2c, A2d) | `WRITEUP.tex` (frozen area, listed for the record) |
| `experiments/scalability/` | `paper/sections/scalability.tex` |
| `experiments/README.md` provenance row for the interior PMALA rows still names the October package | Engineering's own item (listed in `hq/STATUS_2026-12-02.md` §C, "STALE DOCS") |

**8.5 Files in the wrong department.** I found little. The first two are judgement calls, not errors.

- `experiments/pilots/`: Engineering pilot runs, which live under `experiments/` ("what produced numbers in the paper"), although no paper number comes from them. E-14 `DATA_MATCH.md` and `experiments/pilots/lambda_mixing/*.R` name the paths, so it should stay. Fix: say so in its README.
- `theory/T06_Alignment/*.py` and `.out`, `theory/T03_Feasibility/scratch/`: code and numerical checks inside Theory. Fine: Theory owns its own checks.
- `engineering/E06_Rate_Validation/paper_section.tex`: a paper stub in Engineering. It is not input by any section. Writing and Theory decide whether to keep it. Leave.
- `engineering/E14_Inner_Rerun/recomputed_claims.md` and `engineering/E15_Extreme_Individual/recomputed_claims.md`: paper claims recomputed by Engineering for HQ. Fine.
- `writing/W01_Statements/{gap_ratios.R, simulation_laws.R}`: R scripts in Writing. Historical.

**8.6 Missing indexes (this is what makes it a faceless mass).** Folders with no README before this commit: `theory/` and all of `T01`–`T11`; `examples/`; `engineering/E02`–`E07`, `E10`, `E15`, `H_RW`; `writing/W01`–`W04`, `W07`–`W09`; `experiments/air_simulation`, `extreme_quantiles`, `interior_quantiles`, `pilots`; `applications/Growth`, `Air Quality`; `archive/munich_rent`, `scratch_2026`; `paper/figures`, `sections`, `history`; `lean/notes`. The `engineering/README.md` lists rules but no task index. The root README's "Repository structure" omits `hq/`, `engineering/`, `theory/` and `writing/` as folders (it describes them in one sentence).

**8.7 Documents with out-of-date content that I do not own** (reported, not fixed): `experiments/README.md` and the root README "Our work" row still name the October package for the interior PMALA rows (Engineering, STALE DOCS); `paper/README.md` still says the `nile_*` files wait for an Engineering decision; `hq/README.md` says `audit_2026-12-02/astra.md` is not committed.

## 9. README queue

Folders whose README is missing and that Phase A fills. The scribe fills the task-folder rows from the tables above with the template `purpose / status / key files (one line each) / made by / superseded by`, and does not rewrite any README that exists. The organiser writes the top-level ones.

| Who | Folders |
|---|---|
| Organiser (this commit) | `theory/README.md` (new file), `examples/README.md` (new file), an index block in `engineering/README.md`. A row for this file in `hq/README.md` is for HQ or the scribe, because `hq/` is frozen |
| Scribe, theory | `theory/T01_Prior_Art`, `T02_Syring_Martin`, `T03_Feasibility`, `T04_Template_Sweep`, `T05_Proofs`, `T06_Alignment`, `T07_Bayes_Thm3`, `T08_Joint_Feasibility`, `T09_Joint_Theorem`, `T10_gr_positivity`, `T11_Random_Lambda` (add only; the folder is frozen) |
| Scribe, engineering | `engineering/E02_Rate_Sims`, `E03_Repo_Organization`, `E04_Sampler_Check`, `E05_PMALA_Fix`, `E06_Rate_Validation`, `E07_Tuning_Free`, `E10_Lambda_Mixing`, `E15_Extreme_Individual`, `H_RW` |
| Scribe, writing | `writing/W01_Statements`, `W02_Theorems`, `W03_Theorem`, `W04_Paper`, `W07_Appendix`, `W08_Repo`, `W09_Thm1_Guide` |
| Scribe, experiments and applications | `experiments/air_simulation`, `extreme_quantiles`, `interior_quantiles`, (and `archive/pilots`); `applications/Growth`, `applications/Air Quality` |
| Scribe, archive, paper, lean | `archive/munich_rent`, `archive/scratch_2026`, `paper/figures`, `paper/sections`, `paper/history`, `lean/notes` |
