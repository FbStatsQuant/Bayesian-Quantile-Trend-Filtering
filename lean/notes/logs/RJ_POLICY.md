# Theorem 2 (joint levels, random penalties): prover working rules (2026-12-07)

LD (the Lean head) coordinates; HQ's GO of 2026-12-07 (OWNER_RULES P10b). The team is Felipe's roster, **every Claude agent on claude-personal**: Opus CP-1, Opus CP-2, Opus CP-3, Neon, Sol-1, Sol-2. LD writes no proofs.

## Targets

- Statements (frozen, audited CLEAN WITH NITS on 2026-12-07): `BQTF/RandLamJoint/Spec.lean`; plain language and differences J1–J14 in `docs/RandLamJoint_statements.md`.
- Internal interfaces (statements only, owned by LD): `BQTF/RandLamJoint/Interfaces.lean`. Each prover proves one or more of them. If an interface is false or unprovable as stated, write it in your questions file and message LD; LD changes the interface. Nobody changes a Spec statement.
- The paper is authoritative: `paper/sections/theory.tex` §3.4 and `paper/sections/appendix_theory.tex` A.12 (`pf:sec:joint`). Theorem 1 with a random penalty is proved and may be used: `BQTF.RandLam.rand_main_theorem : RandMainStatement` (`BQTF/RandLam/Final.lean`), with its modules (`Mixture`, `Denominator`, `Localization`, `Reduction`, …). The fixed-penalty joint modules in `BQTF/Joint/` are the templates.

| Owner | Files (under `lean/BQTF/RandLamJoint/`) | Proves |
|---|---|---|
| Opus CP-1 | `Product.lean` | `ProductInterface` |
| Opus CP-2 | `SupNorm.lean` | `SupNormUnitInterface` |
| Neon | `SupNormScale.lean` | `SupNormUnitInterface → SupNormInterface` |
| Sol-1 | `Constraint.lean` | `ConstraintInterface` |
| Opus CP-3 | `Main.lean` | `ProductInterface → SupNormInterface → ConstraintInterface → RandJointStatement` (with `rand_main_theorem`) |
| Sol-2 | `Posterior.lean`, `NonVacuity.lean`, later `Final.lean` | `JointPosteriorFormStatement`, `JointPosteriorProperStatement`, non-vacuity, then the final `RandJointStatement` |

## Rules

1. **L1.** Do not edit any existing file: `BQTF/Spec.lean`, the fixed-penalty modules, all `RandLam/` files, `RandLamJoint/Spec.lean`, `RandLamJoint/Interfaces.lean`, `BQTF.lean`, `AxiomCheck.lean`. Write only your own files. If you need a `private` lemma of an existing module, copy it into your file and adapt it. Use `namespace BQTF.RandLamJoint`; prefix copied private lemmas with `rj_` or keep them `private`.
2. **Done** means: no `sorry`, `admit`, `axiom`, `native_decide`; `#print axioms` on your main theorem shows only `propext`, `Classical.choice`, `Quot.sound`; your file compiles with no errors.
3. **Build folder.** Each prover has its own build folder outside the repository, `lean-build/rj/<name>/lean` under the user's home folder, a copy of `lean/` with its own `.lake/build`. Its `.lake/packages` is a junction to the shared Mathlib packages. Never run `lake update`, `lake clean`, `lake exe cache …`, or anything that writes to `.lake/packages`. Set `PATH="$HOME/.elan/bin:$PATH"`.
4. **Checking.** Check one file with `lake env lean BQTF/RandLamJoint/<File>.lean` (about 40 s of imports plus your file), or build your own module target with `lake build BQTF.RandLamJoint.<Module>`. Never run a full `lake build`: LD runs the only full build. The PC (8 cores, 32 GB) is shared by seven agents, so run one Lean process at a time.
5. **Imports between provers.** Import another prover's module only after it is committed; copy its committed file into your build folder. Until then, work against the interface `Prop` (take it as a hypothesis).
6. **Logs.** Keep `lean/notes/logs/rj_<name>_progress.md` (dated entries: what compiles, what is open) and `lean/notes/logs/rj_<name>_questions.md` (questions to LD). A discrepancy in the paper (a wrong constant, a gap, a missing hypothesis) goes in the questions file and to LD at once by message.
7. **Commits.** Copy your files from the build folder into the repository checkout at the same path, then commit to `main` with explicit paths only: `git add <paths>` and `git commit -m "Lean: …" -- <paths>`. Commit only your own files and logs. Never push (HQ pushes). If `index.lock` exists, wait a few seconds and retry. No absolute paths in repository files. Work in progress may be committed only if your files are not imported by `BQTF.lean` (they are not until LD adds them).
8. **Providers.** On a usage limit, pause until the reset; never switch provider.
9. **Reporting.** Message LD (your parent thread) when your main theorem is proved (commit hash and the `#print axioms` output) and when you are blocked.
10. **Scheduled stop (Felipe, 2026-12-07): 15:00–16:00 CT.** By **14:50 CT** commit your current state (work in progress is fine, since nothing of yours is imported by `BQTF.lean`; mark open `sorry`s in the progress log with exact locations) and your progress log. When LD sends the stop, stop at once and do nothing until LD relays the resume.
