# Lean formalization

*Theorem 1 · Theorem 2*

This folder contains machine-checked proofs, in Lean 4 with Mathlib, of the paper's two posterior-contraction theorems:

- **Theorem 1** (`thm:main`): posterior contraction of Bayesian quantile trend filtering at a single quantile level, at the unit scale and at any fixed scale σ₀.
- **Theorem 2** (`thm:joint`): joint contraction of the non-crossing posterior over a grid of quantile levels, again at unit and at general scales.

**Theorem 1 with a random penalty (2026-12-06).** The paper's current Theorem 1 (`thm:contraction`) puts a prior G_n on the penalty, under conditions (Λ0), (Λ1) and the support condition. It is proved as `RandLam.rand_main_theorem : RandMainStatement` in `BQTF/RandLam/`, at any fixed scale σ₀ > 0. The same folder proves the truncated Gamma prior proposition (`trunc_gamma`), Theorem 1 for that prior (`rand_main_gamma_theorem`), the identity of the Lean posterior with the paper's eq. `post-random` (`posterior_form`), and propriety (`posterior_proper`). Statements, the plain-language map and the differences R1–R18 are in [`docs/RandLam_statements.md`](docs/RandLam_statements.md). The statement audit is `notes/reviews/RandLam_StatementAudit_Fable_2026-12-06.md`, the final review (APPROVE) is `notes/reviews/RandLam_FinalReview_Astra_2026-12-06.md`, and the build record is [`notes/builds/2026-12-06_PC_randlam.md`](notes/builds/2026-12-06_PC_randlam.md). **Theorem 2 with random penalties (2026-12-07).** The paper's current Theorem 2 (`thm:joint`): joint contraction of the non-crossing posterior at J ≥ 2 levels, with independent penalties each with the prior of Theorem 1. It is proved as `RandLamJoint.rand_joint_theorem : RandJointStatement` in `BQTF/RandLamJoint/`, with the joint-posterior identity (`joint_posterior_form`) and propriety (`joint_posterior_proper`). Statements and differences J1–J14: [`docs/RandLamJoint_statements.md`](docs/RandLamJoint_statements.md); statement audit `notes/reviews/RandLamJoint_StatementAudit_Fable_2026-12-07.md`; final review (APPROVE WITH CHANGES, all findings fixed) `notes/reviews/RandLamJoint_FinalReview_Astra_2026-12-07.md`; build record [`notes/builds/2026-12-07_PC_randlamjoint.md`](notes/builds/2026-12-07_PC_randlamjoint.md).

The fixed-penalty theorems below are those of the earlier paper version; the random-penalty proof reuses their lemmas.

Everything is proved: there is no `sorry`, and the only axioms are Lean's standard three (`propext`, `Classical.choice`, `Quot.sound`). No classical result enters as a hypothesis. Five are proved here:
- the one-sided Efron–Stein inequality;
- the Rademacher contraction principle;
- symmetrization for finite empirical processes;
- the Eckart–Young tail bound;
- the Prékopa–Leindler inequality, in functional form on ℝ and tensorized to the product Laplace law.

## Build and check

You need [elan](https://github.com/leanprover/elan). It installs the toolchain pinned in `lean-toolchain` (`leanprover/lean4:v4.35.0-rc2`). Mathlib is pinned in `lake-manifest.json`, at revision `065356127b1dc0016f66b7283ce0ce2c4055aa55` (input revision `v4.35.0-rc2`), the same as the Large Prior formalization.

**Where it was last built.** On 2026-12-02, on the project PC (Windows, 8 cores): a clean full build, the axiom check and the source scan, on the sources in `SHA256SUMS.txt`. See [`notes/builds/2026-12-02_PC.md`](notes/builds/2026-12-02_PC.md) for the logs and timings. The earlier builds ran on the Owls server, which has been down since 2026-12-02.

```sh
cd lean
lake exe cache get              # prebuilt Mathlib; without it Mathlib compiles for hours
lake build                      # ends with "Build completed successfully"
lake env lean AxiomCheck.lean   # prints the axioms each main theorem uses
```

[`AxiomCheck.lean`](AxiomCheck.lean) does two things:

- Lines like `example : MainStatement := main_theorem` compile only if the theorem has exactly the stated type.
- The `#print axioms` lines should all read `[propext, Classical.choice, Quot.sound]`.

`SHA256SUMS.txt` lists the hashes of the Lean sources, so you can confirm they are the ones we checked (`sha256sum -c SHA256SUMS.txt`). The hashes are of the files with LF line endings. `lean/.gitattributes` keeps LF on checkout, including on Windows with `core.autocrlf=true`. A clone made before that file was added may need a fresh checkout of `lean/` before the check passes.

## Where the statements are

| Paper | Lean statement | Proved by |
|---|---|---|
| Theorem 1, unit scale (σ = 1) | `MainStatement` | `main_theorem` (`BQTF/Main.lean`) |
| Theorem 1, general scale σ₀ | `MainStatementScale` | `main_theorem_scale` (`BQTF/Reduction.lean`) |
| Theorem 2, unit scales | `JointStatement` | `joint_theorem` (`BQTF/Joint/Main.lean`) |
| Theorem 2, general scales σ₀ₗ | `JointStatementScale` | `joint_theorem_scale` (`BQTF/Joint/Main.lean`) |

The statements are collected in [`BQTF/Spec.lean`](BQTF/Spec.lean). [`docs/statements.md`](docs/statements.md) explains each one in plain mathematics, so you can compare it with the paper without reading Lean.

## Differences from the paper

Both theorems have the paper's hypotheses and conclusions. [`docs/statements.md`](docs/statements.md) §4 lists every difference, D1–D12, with its direction. In short:

- **Equivalent reformulations.** Assumptions A and B are stated coordinatewise (D1). θ* is any τ-quantile, which is unique under A and B (D2). The posterior is written with its normalizer, and its properness is proved (D4). The joint posterior cancels the per-level normalizers (D5). "max_j" in the loss event is written "∃ j" (D9).
- **Safe additions to the conclusions.** Measurability of y ↦ Π(B | y) and of y ↦ Π_𝒞(B | y) is proved as part of the conclusion (D3, D8). Without it the expectations in the theorems would only be lower integrals.
- **Safe generalizations.** In Theorem 2, the dependence on the smallest level spacing is encoded as a lower bound gmin > 0 on the spacings (D6). The number of levels J ranges over all of ℕ (D7).
- **Intermediate lemmas.**
  - Two constants that the paper gives explicitly are existential in Lean: C_E in Lemma evid, and C_pr in Proposition prior. A third, the quad-shift coefficient, is a different explicit constant, H = (1 + K_max/2)/(1 − e^{−2}), in place of the paper's eventual c_K ≤ 2 (D10).
  - Lemma gap is `level_gap_of_assB`, which needs Assumption B only, with the pairwise core `quantile_gap` (D11).
  - Lemma sup is proved on the paper's named event Ω_G ∩ Ω_E, as `supNorm_concentration_events`. The joint proof uses its existential-event wrapper, `supNorm_concentration` (D12).

  These do not affect the two theorems, whose constants are existential in the paper too.

  D10 makes the Lean coefficients of the appendix denominator and prior-mass bound weaker than the paper's standalone lemmas, which give them explicitly. They are still sufficient for Theorems 1 and 2, as the independent final audit confirms ([`notes/reviews/FINAL_AUDIT_astra.md`](notes/reviews/FINAL_AUDIT_astra.md)). The audit found the same for D12. Since then, the named-event version `supNorm_concentration_events` has been added, so Lemma sup now matches the paper.

Formalizing found eleven places where the paper's proofs needed a fix: missing cases, unstated side conditions, or a wrong intermediate claim. None changes a theorem statement or a rate. They are listed in [`notes/PAPER_CORRECTIONS.md`](notes/PAPER_CORRECTIONS.md), with the Lean declaration that settles each one.

## Files

```
lean/
├── BQTF/                  the development (Spec.lean holds the statements; Joint/ is Theorem 2;
│                          NonVacuity.lean checks that the hypotheses can all hold)
├── BQTF.lean              imports every module
├── AxiomCheck.lean        type and axiom checks for the main results
├── docs/statements.md     the statements in plain mathematics, and the differences from the paper
├── notes/                 statement audits, per-module code reviews, paper corrections, work logs
├── PLAN.md                the module plan the formalization followed
├── lakefile.toml, lake-manifest.json, lean-toolchain
└── SHA256SUMS.txt
```
