# Build record: project PC, 2026-12-06 — Theorem 1 with a random penalty

The first full build with the `BQTF/RandLam/` development (HQ GO of 2026-12-06). The setup is that of `2026-12-02_PC.md`: Lean `v4.35.0-rc2`, Mathlib `065356127b1d`, on the project PC (8 cores, 32 GB), in the build folder outside the repository.

## Sources

The repository's `lean/` at the commit that records this file, with these RandLam commits:

| Commit | Owner | Module(s) | Main declarations |
|---|---|---|---|
| b2a5d4b, 4330589 | LD | `RandLam/Spec.lean` (statements; audited CLEAN WITH NITS) | `RandMainStatement`, `RandMainGammaStatement`, `TruncGammaStatement`, `PosteriorFormStatement`, `PosteriorProperStatement` |
| 2aa880b | LD | `RandLam/Interfaces.lean` (statements) | the four interfaces, `RandMainUnitStatement` |
| 76db43b | Opus CW | `RandLam/Basic.lean` | `nu_eq_smul_withDensity`, `Nmass_eq_randWeight`, `measurable_Nmass_pair` |
| e940b73 | Opus CW | `RandLam/Mixture.lean` | `mixture_interface`, `posterior_form`, `posterior_proper` |
| bcddee5 | Opus CT | `RandLam/PriorWindow.lean`, `RandLam/Denominator.lean` | `prior_mass_window`, `denominator_interface` |
| 9941dea | Opus CP | `RandLam/Localization.lean` | `localization_interface` |
| 76dbbb7 | Sol-1 | `RandLam/Shells.lean` | `shell_interface` |
| 7544902 | Neon | `RandLam/Main.lean` | `rand_main_unit_of_interfaces` |
| 3c1fad6 | Opus CW | `RandLam/Reduction.lean` | `rand_main_of_unit` |
| 2d2a153, c23b0eb | Sol-2 | `RandLam/GammaPrior.lean`, `RandLam/NonVacuity.lean` | `trunc_gamma`, `rand_main_gamma_of`, `priorConditions_dirac`, `dirac_uniform_hyps`, `gamma_uniform_hyps` |
| 7586af5 | Opus CW | `RandLam/Final.lean` | `rand_main_theorem : RandMainStatement`, `rand_main_gamma_theorem : RandMainGammaStatement` |

This commit adds twelve RandLam imports to `BQTF.lean` (`RandLam.Spec` was imported since b2a5d4b, so all thirteen RandLam modules are imported), the RandLam section of `AxiomCheck.lean` (five `example`s pinning the exact Spec types, seven `#print axioms`), and the regenerated `SHA256SUMS.txt` (73 files).

## Clean build

- `.lake/build` was removed first, so every BQTF module was recompiled; Mathlib came from the cache. The build folder's `BQTF/` tree was replaced by a fresh copy of the repository's, and every checksum in `SHA256SUMS.txt` matches it.
- `lake build` printed "Build completed successfully (9003 jobs)" in 761 s (12 min 41 s), exit code 0. Log: `2026-12-06_PC_build_randlam.log`.
- Warnings: the same three unused-variable warnings as on 2026-12-02 (`Shift/PrekopaLaplace.lean:28`, two names; `Joint/SupNorm.lean:64`). No RandLam module gives a warning.
- `lake env lean AxiomCheck.lean` printed thirteen lines, all `[propext, Classical.choice, Quot.sound]`. Log: `2026-12-06_PC_axioms_randlam.log`.
- Source scan, `grep -rnE "sorry|admit|native_decide|axiom |unsafe|implemented_by|set_option"` over `BQTF`, `AxiomCheck.lean`, `BQTF.lean`: two matches, `BQTF/Main.lean:233` and `BQTF/RandLam/Main.lean:404`, both `set_option maxHeartbeats 600000 in`. This raises an elaboration resource limit and does not weaken the kernel check.

## Log hashes (SHA-256)

```
bc28ee3890559e47f0dc214a39edb2f0a60e1f95803d19fd3b3ae52b41ccf103  2026-12-06_PC_build_randlam.log
3579fcc54c7fc9e2bf22bbce51c1039d07b4ccaad16ddfa74011a41759baba7d  2026-12-06_PC_axioms_randlam.log
```

Terminal colour codes and carriage returns were stripped; no other edits.

## Astra review and rebuild

Astra (gpt-6.2-astra, high) reviewed the whole RandLam development against the paper: **APPROVE** (`notes/reviews/RandLam_FinalReview_Astra_2026-12-06.md`). Its six findings (F1–F3 minor, F4–F6 nit) are all documentation or comments, and all were fixed: `docs/RandLam_statements.md` (new row R18, R14, status pointers, appendix numbers), comment-only appendix pointers in `RandLam/Spec.lean`, `RandLam/Interfaces.lean` and, by Opus CW in 4dc45b7, `RandLam/Basic.lean`, `Mixture.lean`, `Main.lean`; the two fixed-penalty headings in `AxiomCheck.lean`; and this record. No statement or proof changed.

After these fixes the build folder was resynced and rebuilt (incremental; every RandLam module recompiled): "Build completed successfully (9003 jobs)", 177 s, exit 0, the same three warnings; AxiomCheck again printed thirteen lines, all `[propext, Classical.choice, Quot.sound]`. `SHA256SUMS.txt` was regenerated (73 files) and matches the build folder.
