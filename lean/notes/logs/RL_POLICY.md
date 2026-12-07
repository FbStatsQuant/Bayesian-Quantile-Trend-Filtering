# Theorem 1 with a random penalty: prover working rules (2026-12-06)

LD (the Lean head) coordinates; HQ's GO of 2026-12-06. The team is Felipe's roster: Opus CP, Opus CT, Opus CW, Neon, Sol-1, Sol-2. LD writes no proofs.

## Targets

- Statements (frozen, audited CLEAN WITH NITS on 2026-12-06): `BQTF/RandLam/Spec.lean`; plain language and differences R1–R17 in `docs/RandLam_statements.md`.
- Internal interfaces (statements only, owned by LD): `BQTF/RandLam/Interfaces.lean`. Each prover proves one or more of them. If an interface is false or unprovable as stated, write it in your questions file and message LD; LD changes the interface. Nobody changes a Spec statement.
- The paper is authoritative: `paper/sections/theory.tex` §3 and `paper/sections/appendix_theory.tex` (Appendix A). The Lean proofs use `x = n ε_n² = n^{1/(2k+2)}` where the paper uses `x = 4 n e_o²`, as the fixed-penalty Lean proof did.

| Owner | Files (under `lean/BQTF/RandLam/`) | Proves |
|---|---|---|
| Opus CW | `Basic.lean`, `Mixture.lean`, `Reduction.lean`, later `Final.lean` | `MixtureInterface`, `PosteriorFormStatement`, `PosteriorProperStatement`, `RandMainUnitStatement → RandMainStatement`, then the final `RandMainStatement` |
| Opus CT | `PriorWindow.lean`, `Denominator.lean` | `DenominatorInterface` |
| Opus CP | `Localization.lean` | `LocalizationInterface` |
| Sol-1 | `Shells.lean` | `ShellInterface` |
| Sol-2 | `GammaPrior.lean`, `NonVacuity.lean` | `TruncGammaStatement`; `RandMainStatement → TruncGammaStatement → RandMainGammaStatement`; non-vacuity |
| Neon | `Main.lean` | `MixtureInterface → DenominatorInterface → LocalizationInterface → ShellInterface → RandMainUnitStatement` |

## Rules

1. **L1.** Do not edit any existing file: `BQTF/Spec.lean`, the fixed-penalty modules, `RandLam/Spec.lean`, `RandLam/Interfaces.lean`, `BQTF.lean`, `AxiomCheck.lean`. Write only your own files. If you need a `private` lemma of an existing module, copy it into your file and adapt it. Use `namespace BQTF.RandLam`; prefix copied private lemmas with `rl_` or keep them `private`.
2. **Done** means: no `sorry`, `admit`, `axiom`, `native_decide`; `#print axioms` on your main theorem shows only `propext`, `Classical.choice`, `Quot.sound`; your file compiles with no errors.
3. **Build folder.** Each prover has its own build folder outside the repository, `lean-build/rl/<name>/lean` under the user's home folder, a copy of `lean/` with its own `.lake/build`. Its `.lake/packages` is a junction to the shared Mathlib packages. Never run `lake update`, `lake clean`, `lake exe cache …`, or anything that writes to `.lake/packages`. Set `PATH="$HOME/.elan/bin:$PATH"`.
4. **Checking.** Check one file with `lake env lean BQTF/RandLam/<File>.lean` (about 40 s of imports plus your file), or build your own module target with `lake build BQTF.RandLam.<Module>`. Never run a full `lake build`: LD runs the only full build. The PC (8 cores, 32 GB) is shared by seven agents, so run one Lean process at a time.
5. **Imports between provers.** Import another prover's module only after it is committed; copy its committed file into your build folder. Until then, work against the interface `Prop` (take it as a hypothesis).
6. **Logs.** Keep `lean/notes/logs/rl_<name>_progress.md` (dated entries: what compiles, what is open) and `lean/notes/logs/rl_<name>_questions.md` (questions to LD). A discrepancy in the paper (a wrong constant, a gap, a missing hypothesis) goes in the questions file and to LD at once by message.
7. **Commits.** Copy your files from the build folder into the repository checkout at the same path, then commit to `main` with explicit paths only: `git add <paths>` and `git commit -m "Lean: …" -- <paths>`. Commit only your own files and logs. Never push (HQ pushes). If `index.lock` exists, wait a few seconds and retry. No absolute paths in repository files. Work in progress may be committed only if your files are not imported by `BQTF.lean` (they are not until LD adds them).
8. **Providers.** On a usage limit, pause until the reset; never switch provider.
9. **Reporting.** Message LD (your parent thread) when your main theorem is proved (commit hash and the `#print axioms` output) and when you are blocked.
