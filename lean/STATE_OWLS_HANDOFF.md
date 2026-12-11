# Lean department: handoff to Owls (2026-12-11)

Desktop 955 is off for about a month. The Lean toolchain **is present on Owls** (checked by LD Owls 2026-12-11): `~/.elan` (9.6 GB) has elan 4.2.4 and our pinned `leanprover/lean4:v4.35.0-rc2`, and `~/.cache/mathlib` holds cache files, probably from other Lean work on this account. There is **no BQTF build folder**, so no Lean file has been built or checked on Owls. **P18 (Felipe 12-11):** every BQTF file on Owls lives under `~/BQTF-owls`. If a build is approved, its folders go in the gitignored `~/BQTF-owls/_local/lean-build/`. They never go in `~/lean-build/` or in the tracked `lean/` tree. `~/.elan` stays shared and untouched. A check build needs HQ's OK; on 12-11 HQ said none for now, and HQ (Owls) decides later.

## Role and rules

- **Lean head (LD).** Coordinates the work, writes Specs (statements only), runs the one full build, keeps the records and reports milestones to HQ ("Lean:" prefix). LD writes no proofs: all proof code comes from the roster Felipe names. Fable is used only for statement audits. An Astra review follows every finished proof. HQ is in charge (P10); only a change to a theorem statement goes to Felipe, via HQ.
- **L1.** New modules only. Never edit `BQTF/Spec.lean`, `BQTF/RandLam/Spec.lean`, `BQTF/RandLamJoint/Spec.lean` or any proved statement.
- **Gates (L2).** A statement-only Spec, then the Fable audit, then proving, then the full build plus `AxiomCheck.lean` (standard axioms only, no `sorry`), then the Astra review and its fixes. New theorems wait for Felipe's GO (L3).
- **SHA256SUMS.** Compute `SHA256SUMS.txt` from the committed LF blobs (`git show HEAD:lean/<f> | sha256sum`), not from the working tree, which can hold CRLF. The file's paths carry a `*` prefix. `lean/.gitattributes` forces LF.
- **Other rules.** Commit with explicit paths (`git commit -- <paths>`); only HQ pushes. No absolute paths in repo files. Never edit `paper/`: discrepancies go to `notes/PAPER_CORRECTIONS.md` and to HQ. Claude children run on CP. On a usage limit, pause; never switch provider.

## State: both theorems proved, W21-shortened

| | Theorem 1 (`thm:main`, random λ) | Theorem 2 (`thm:joint`, random λ) |
|---|---|---|
| Spec | `RandLam/Spec.lean` (`RandMainStatement`, `RandMainGammaStatement`) | `RandLamJoint/Spec.lean` (`RandJointStatement`) |
| Proved | 2026-12-06, `rand_main_theorem`, `rand_main_gamma_theorem` | 2026-12-07, `rand_joint_theorem` |
| Reviews | Fable audit; Astra APPROVE | Fable audit CLEAN WITH NITS; Astra APPROVE WITH CHANGES, all fixed |
| W21 shortening (12-08/09) | 3,418 → 1,334 code lines (`036939af`); Spec byte-identical | 1,070 → 304 code lines (`0314ac94`, `9774a79f`); `SupNormScale` merged into `SupNorm` |

The last full build (W21, PC, 2026-12-09) printed "Build completed successfully (9012 jobs)". `AxiomCheck.lean` printed 17/17 lines `[propext, Classical.choice, Quot.sound]`. There is no `sorry` and no `set_option` in `RandLam/` or `RandLamJoint/`. `SHA256SUMS.txt` (82 entries) matched every HEAD blob on 2026-12-11. The paper's shortened proofs are in `71c85d24` and `4fc3965f`. Build records: `notes/builds/2026-12-0{6,7}_PC_*.md`, `writing/W21_Proof_Shortening/T{1,2}/RESULT.md`. Plain-language statements: `docs/RandLam_statements.md`, `docs/RandLamJoint_statements.md`.

## Open Lean work

- No proof or build is in progress, and no child agent is running.
- `docs/PAPER_PARAGRAPH_DRAFT.md` (the paper paragraph and footnote on the Lean check) waits for Felipe's decision. It is a draft only.
- `notes/PAPER_CORRECTIONS.md`: no new discrepancy from Theorems 1 or 2.

## What an Owls build setup would need (HQ OK required)

- **Toolchain.** Already present: elan with `leanprover/lean4:v4.35.0-rc2` (`lean-toolchain`). Do not reinstall it or change `~/.elan`.
- **Mathlib.** Rev `065356127b1dc0016f66b7283ce0ce2c4055aa55` (`lake-manifest.json`). Fetch it with `lake exe cache get`. `.lake/packages` is about 6.9 GB: mathlib 6.3, batteries 0.46, aesop 0.12, the rest under 0.1. Budget about 11 GB of disk, plus about 0.3 GB of BQTF build output per build folder.
- **Build.** A clean `lake build` of the BQTF modules took 22 min on the PC (8 cores, 32 GB, shared); an incremental one about 3 min. `lake` has no `-j`. A single-file check is `lake env lean <file>`, about 40 s warm.
- **PC layout, to mirror under `~/BQTF-owls/_local/lean-build/` on Owls (P18).** It is gitignored and outside the tracked `lean/` tree; never put `.lake` in `lean/`.
  - `bqtf-882ec27/lean/`: the main build folder. A copy of the repo's `lean/` tree, with the shared `.lake/packages`.
  - `rl/<prover>/lean/` (Theorem 1) and `rj/<prover>/lean/` (Theorem 2): one folder per prover, each with its own `.lake/build` and `.lake/packages` linked to the shared packages (a junction on Windows, a symlink on Linux).
  - `w21/T{1,2}/...`: the W21 working folders.
  - `logs/`: the logs.
- **Before trusting a new build, check:**
  - sync `BQTF/`, `BQTF.lean` and `AxiomCheck.lean` from the repo;
  - verify `SHA256SUMS.txt`;
  - `lake build`, then `lake env lean AxiomCheck.lean`: 17 lines, standard axioms only.
