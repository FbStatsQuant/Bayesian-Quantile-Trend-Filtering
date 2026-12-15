# Posterior contraction in Lean 4

The [paper](../paper/main.pdf) proves contraction at one quantile and simultaneously at several ordered quantiles. Both results allow random penalties and assume fixed likelihood scales. The links below lead to the statements, their proofs and comparisons with the paper.

| Result | Statement | Proof | Guide |
| --- | --- | --- | --- |
| Theorem 1 | [`RandMainStatement`](BQTF/RandLam/Spec.lean) | [`rand_main_theorem`](BQTF/RandLam/Final.lean) | [Single level](docs/RandLam_statements.md) |
| Truncated Gamma prior | [`RandMainGammaStatement`](BQTF/RandLam/Spec.lean) | [`rand_main_gamma_theorem`](BQTF/RandLam/Final.lean) | [Prior conditions](BQTF/RandLam/GammaPrior.lean) |
| Theorem 2 | [`RandJointStatement`](BQTF/RandLamJoint/Spec.lean) | [`rand_joint_theorem`](BQTF/RandLamJoint/Main.lean) | [Joint levels](docs/RandLamJoint_statements.md) |

![Selected dependencies of the single-level and joint proofs](../examples/gallery/proofs.png)

The joint proof applies Theorem 1 at each level. It combines sup-norm control with the ordering constraint to transfer the bounds from the product posterior to the joint posterior.

## Build and check

Install [elan](https://github.com/leanprover/elan). The [toolchain](lean-toolchain) pins Lean 4.35.0-rc2 and the [manifest](lake-manifest.json) pins Mathlib. From the repository root run

```sh
cd lean
lake exe cache get
lake build
lake env lean AxiomCheck.lean
sha256sum -c SHA256SUMS.txt
```

[AxiomCheck.lean](AxiomCheck.lean) checks the types of the declarations and lists the axioms they use. The [single-level](notes/builds/2026-12-06_PC_randlam.md) and [joint](notes/builds/2026-12-07_PC_randlamjoint.md) build records document the checks. The expected axioms are `propext`, `Classical.choice` and `Quot.sound`. The checksum command verifies the files listed in the manifest independently of the build.

## Earlier fixed-penalty results

The random-penalty development reuses lemmas from the earlier fixed-penalty formalization. The remaining sections describe those earlier statements. See the [single-level guide](docs/RandLam_statements.md) and [joint guide](docs/RandLamJoint_statements.md) for the differences relevant to the current paper.

| Paper | Lean statement | Proved by |
|---|---|---|
| Theorem 1, unit scale (σ = 1) | `MainStatement` | `main_theorem` (`BQTF/Main.lean`) |
| Theorem 1, general scale σ₀ | `MainStatementScale` | `main_theorem_scale` (`BQTF/Reduction.lean`) |
| Theorem 2, unit scales | `JointStatement` | `joint_theorem` (`BQTF/Joint/Main.lean`) |
| Theorem 2, general scales σ₀ₗ | `JointStatementScale` | `joint_theorem_scale` (`BQTF/Joint/Main.lean`) |

The statements are collected in [`BQTF/Spec.lean`](BQTF/Spec.lean). [`docs/statements.md`](docs/statements.md) explains each one in plain mathematics, so you can compare it with the paper without reading Lean.

### Differences for the fixed-penalty proofs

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
├── BQTF/                  RandLam/ and RandLamJoint/ hold the current proofs
│                          Joint/ contains the earlier fixed-penalty proof
├── BQTF.lean              imports every module
├── AxiomCheck.lean        type and axiom checks for the main results
├── docs/statements.md     the statements in plain mathematics, and the differences from the paper
├── notes/                 statement audits, per-module code reviews, paper corrections, work logs
├── PLAN.md                the module plan the formalization followed
├── lakefile.toml, lake-manifest.json, lean-toolchain
└── SHA256SUMS.txt
```

## Guide to the proof modules

| Part of the argument | Modules |
| --- | --- |
| Penalty prior and likelihood | [Mixture](BQTF/RandLam/Mixture.lean) · [Prior window](BQTF/RandLam/PriorWindow.lean) · [Truncated Gamma prior](BQTF/RandLam/GammaPrior.lean) |
| Single-level evidence and concentration | [Denominator](BQTF/RandLam/Denominator.lean) · [Localization](BQTF/RandLam/Localization.lean) · [Shells](BQTF/RandLam/Shells.lean) · [Scale reduction](BQTF/RandLam/Reduction.lean) |
| Conditioning on order | [Posterior](BQTF/RandLamJoint/Posterior.lean) · [Product](BQTF/RandLamJoint/Product.lean) · [Supremum bound](BQTF/RandLamJoint/SupNorm.lean) · [Constraint](BQTF/RandLamJoint/Constraint.lean) |
| Examples satisfying the hypotheses | [Single level](BQTF/RandLam/NonVacuity.lean) · [Joint levels](BQTF/RandLamJoint/NonVacuity.lean) |
| Empirical process bounds | [Efron–Stein](BQTF/Prob/EfronStein.lean) · [Rademacher contraction](BQTF/Prob/Contraction.lean) · [Symmetrization](BQTF/Prob/Symmetrization.lean) |
| Matrix approximation and prior mass | [Eckart–Young](BQTF/Lin/EckartYoung.lean) · [Gaussian small balls](BQTF/Lin/GaussianSmallBall.lean) · [Prékopa–Leindler](BQTF/Shift/PrekopaLaplace.lean) |

The [correction log](notes/PAPER_CORRECTIONS.md) records the mathematical issues found while formalizing the earlier proofs.
