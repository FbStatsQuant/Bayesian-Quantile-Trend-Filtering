# Build record: project PC, 2026-12-07 — Theorem 2 with random penalties

The first full build with the `BQTF/RandLamJoint/` development (HQ GO of 2026-12-07, OWNER_RULES P10b). The setup is that of `2026-12-02_PC.md`: Lean `v4.35.0-rc2`, Mathlib `065356127b1d`, on the project PC (8 cores, 32 GB), in the build folder outside the repository.

## Sources

The repository's `lean/` at the commit that records this file, with these RandLamJoint commits (all Claude agents on claude-personal):

| Commit | Owner | Module(s) | Main declarations |
|---|---|---|---|
| 5291d2d, e93abf6 | LD | `RandLamJoint/Spec.lean` (statements; audited CLEAN WITH NITS), `RandLamJoint/Interfaces.lean` (statements) | `RandJointStatement`, `JointPosteriorFormStatement`, `JointPosteriorProperStatement`; the interfaces |
| 42f2c82 | Opus CP-1 | `RandLamJoint/Product.lean` | `product_interface` |
| 90059e3 | Opus CP-2 | `RandLamJoint/SupNorm.lean` | `sup_norm_unit_interface` |
| 7f94788 | Neon | `RandLamJoint/SupNormScale.lean` | `sup_norm_of_unit` |
| f47c9b4 | Sol-1 | `RandLamJoint/Constraint.lean` | `constraint_interface` |
| 1987ac3 | Opus CP-3 | `RandLamJoint/Main.lean` | `rand_joint_of_interfaces` |
| 5423e6c, 526745e | Sol-2 | `RandLamJoint/Posterior.lean`, `RandLamJoint/NonVacuity.lean` | `joint_posterior_form`, `joint_posterior_proper`, `dirac_uniform_joint_hyps`, `rand_joint_uniform_of` |
| 4cfae47 | Sol-2 | `RandLamJoint/Final.lean` | `rand_joint_theorem : RandJointStatement`, `sup_norm_interface`, `rand_joint_theorem_uniform` |

This commit adds nine RandLamJoint imports to `BQTF.lean` (`RandLamJoint.Spec` was imported since 5291d2d, so all ten RandLamJoint modules are imported), the Theorem 2 section of `AxiomCheck.lean` (three `example`s pinning the exact Spec types, four `#print axioms`), and the regenerated `SHA256SUMS.txt` (83 files).

## Clean build

- `.lake/build` was removed first, so every BQTF module was recompiled; Mathlib came from the cache. The build folder's `BQTF/` tree was replaced by a fresh copy of the repository's, and every checksum in `SHA256SUMS.txt` matches it.
- `lake build` printed "Build completed successfully (9013 jobs)" in 1342 s (22 min 22 s; the PC was shared with other agents), exit code 0. Log: `2026-12-07_PC_build_randlamjoint.log`.
- Warnings: the same three unused-variable warnings as on 2026-12-02 (`Shift/PrekopaLaplace.lean:28`, two names; `Joint/SupNorm.lean:64`). No RandLam or RandLamJoint module gives a warning.
- `lake env lean AxiomCheck.lean` printed seventeen lines, all `[propext, Classical.choice, Quot.sound]`. Log: `2026-12-07_PC_axioms_randlamjoint.log`.
- Source scan, `grep -rnE "sorry|admit|native_decide|axiom |unsafe|implemented_by|set_option"` over `BQTF`, `AxiomCheck.lean`, `BQTF.lean`: the same two `set_option maxHeartbeats 600000 in` lines as on 2026-12-06 (`BQTF/Main.lean:233`, `BQTF/RandLam/Main.lean:404`); none in RandLamJoint.

## Log hashes (SHA-256)

```
65119676347dcbdf42fde20d83974075d6fe5e2cf8220ce1123c3643b900f3cf  2026-12-07_PC_build_randlamjoint.log
7a01c55d04e1c0bcd5be0d4caecb5a7c3d9c9dfe1e3202b61a18c892e924d139  2026-12-07_PC_axioms_randlamjoint.log
```

Terminal colour codes and carriage returns were stripped; no other edits.

## Astra review, checksum fix and rebuild

Astra (gpt-6.2-astra, high) reviewed the whole RandLamJoint development against the paper: **APPROVE WITH CHANGES** (`notes/reviews/RandLamJoint_FinalReview_Astra_2026-12-07.md`); the proof differences reveal no paper error. Its findings and fixes:

- **F1 (important): four checksums failed on a fresh checkout.** `RandLam/Denominator.lean`, `RandLamJoint/Final.lean`, `RandLamJoint/NonVacuity.lean` and `RandLamJoint/Posterior.lean` had CRLF or mixed line endings in the working tree from which `SHA256SUMS.txt` was generated, while git stores them with LF (`lean/.gitattributes`); `RandLam/Denominator.lean` had the same fault in the 2026-12-06 file. The four files were checked out again from the index (now LF; content unchanged), `SHA256SUMS.txt` was regenerated (83 files), and every entry was compared against the committed blob (`git show HEAD:lean/<file> | sha256sum`), with no mismatch.
- **F2–F4 (minor), F5 (nit): documentation and comments.** `docs/RandLamJoint_statements.md` (the posterior is the trend marginal of `pf:eq:joint`, with the same normalizer; "unnormalized density" in J1; J1, J2 and §4 cite the proofs and the checked J = 2 grid (1/4, 3/4); J11 cites the paragraph at theory.tex l.139; J13); comments in `RandLamJoint/Spec.lean` (comment only); and the docstring of `prodPosterior_orderSet_pos` in `RandLamJoint/Product.lean` (Opus CP-1, fde7a61). No statement or proof changed.

After these fixes the build folder was resynced and rebuilt (incremental): "Build completed successfully (9013 jobs)", 193 s, exit 0, the same three warnings; AxiomCheck again printed seventeen lines, all `[propext, Classical.choice, Quot.sound]`.
