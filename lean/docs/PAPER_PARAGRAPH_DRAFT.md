# Draft: a paper paragraph on the Lean formalization

Status: **draft for Felipe to decide.** Nothing in `paper/` has been changed. Written by an LD helper on 2026-12-07 from the files listed in the note at the end.

The LaTeX below uses the paper's labels (`thm:contraction`, `thm:joint`, `pf:prop:exprior`, `pf:prop:proper`, `eq:post-random`, `eq:joint-post`). It has no `%` character, so no part of a line can be swallowed by a comment.

## 1. Paragraph (6 sentences)

```latex
Theorems~\ref{thm:contraction} and~\ref{thm:joint} are formalized and machine-checked in the proof assistant Lean~4 with the Mathlib library.
The formal statements are \texttt{RandMainStatement} (Theorem~\ref{thm:contraction}), together with Proposition~\ref{pf:prop:exprior} on the truncated Gamma prior and Theorem~\ref{thm:contraction} for that prior, in the file \texttt{lean/BQTF/RandLam/Spec.lean}, and \texttt{RandJointStatement} (Theorem~\ref{thm:joint}) in \texttt{lean/BQTF/RandLamJoint/Spec.lean}; the same two files also state that the posteriors \eqref{eq:post-random} and \eqref{eq:joint-post} are proper.
All of these statements are proved with no \texttt{sorry}, and the file \texttt{lean/AxiomCheck.lean} checks that each proof uses only Lean's three standard axioms, \texttt{propext}, \texttt{Classical.choice} and \texttt{Quot.sound}.
The Lean statements differ from the paper's only in the points listed in \texttt{lean/docs/RandLam\_statements.md} and \texttt{lean/docs/RandLamJoint\_statements.md}, and each of these differences is either an equivalent reformulation or makes the Lean statement imply the paper's, for instance by assuming less or by adding to the conclusion that the posterior probability is measurable in~$\by$.
The formal Theorem~\ref{thm:joint} asserts that constants $M$ and $C$ exist with the dependence stated in the theorem, but the particular values displayed after it are not machine-checked, and neither is the explicit bound on the normalizing constant in Proposition~\ref{pf:prop:proper}(a).
The code is in the \texttt{lean/} folder of the repository; it builds with the toolchain \texttt{leanprover/lean4:v4.35.0-rc2} and the Mathlib commit \texttt{065356127b1d} pinned in \texttt{lean/lake-manifest.json}.
```

## 2. Footnote version (2 sentences)

```latex
Theorems~\ref{thm:contraction} and~\ref{thm:joint}, Proposition~\ref{pf:prop:exprior} and the propriety of the posteriors \eqref{eq:post-random} and \eqref{eq:joint-post} are machine-checked in Lean~4 with Mathlib, with no \texttt{sorry} and only Lean's three standard axioms; the Lean statements match the paper's up to documented differences, each of which is equivalent or makes the Lean statement imply the paper's, and the explicit constants displayed after Theorem~\ref{thm:joint} are not part of the check.
The code, with the toolchain \texttt{leanprover/lean4:v4.35.0-rc2} and the pinned Mathlib commit, is in the \texttt{lean/} folder of the repository.
```

## 3. Note to Felipe: what each sentence rests on

**Sentence 1 (formalized in Lean 4 with Mathlib).** `lean/README.md` (first two paragraphs on the random-penalty theorems); `lean/lean-toolchain`; `lean/lake-manifest.json`.

**Sentence 2 (which statements).**
- `lean/BQTF/RandLam/Spec.lean`: `RandMainStatement` (Theorem 1), `TruncGammaStatement` (Proposition `pf:prop:exprior`), `RandMainGammaStatement` (Theorem 1 for the truncated Gamma prior), `PosteriorFormStatement`, `PosteriorProperStatement`. Map in `lean/docs/RandLam_statements.md` §2.
- `lean/BQTF/RandLamJoint/Spec.lean`: `RandJointStatement` (Theorem 2), `JointPosteriorFormStatement`, `JointPosteriorProperStatement`. Map in `lean/docs/RandLamJoint_statements.md` §2.
- Statement audits, both **CLEAN WITH NITS**, with no finding asking for a change to a statement: `lean/notes/reviews/RandLam_StatementAudit_Fable_2026-12-06.md` and `lean/notes/reviews/RandLamJoint_StatementAudit_Fable_2026-12-07.md`.
- The propriety clause rests on R2 and J2 (proved, `posterior_proper`, `joint_posterior_proper`). It claims only 0 < normalizer < ∞, which is what §3.1 and §3.4 say ("it is proper"); see J13 for what is not checked. If you prefer the paragraph to name only the two theorems and the Gamma proposition, delete the clause after the semicolon in sentence 2.

**Sentence 3 (no `sorry`, three axioms).**
- `lean/AxiomCheck.lean`: `example` lines pin each theorem to its exact Spec type; `#print axioms` lines.
- Build records: `lean/notes/builds/2026-12-06_PC_randlam.md` (clean build, 9003 jobs, exit 0; thirteen axiom lines, all `[propext, Classical.choice, Quot.sound]`) and `lean/notes/builds/2026-12-07_PC_randlamjoint.md` (clean build, 9013 jobs, exit 0; seventeen axiom lines, all the same three). Both have archived logs with SHA-256 hashes in the same folder.
- Source scans in both build records: no `sorry`, `admit`, `axiom`, `native_decide`, `unsafe` or `implemented_by`; only two `set_option maxHeartbeats` lines, which raise an elaboration limit and do not weaken the kernel check.
- The final reviews reran the axiom check independently: `lean/notes/reviews/RandLam_FinalReview_Astra_2026-12-06.md` (**APPROVE**; findings F1–F6 were documentation only and are fixed, see the build record) and `lean/notes/reviews/RandLamJoint_FinalReview_Astra_2026-12-07.md` (**APPROVE WITH CHANGES**; F1, the checksum manifest, and F2–F5, documentation, are all fixed, see the build record; no statement or proof changed).

**Sentence 4 (differences go the safe way).**
- `lean/docs/RandLam_statements.md` §3, R1–R18: every row is Equivalent, except R13 (Stronger conclusion: measurability) and R18 (Weaker hypothesis: the posterior statements also cover k = 0).
- `lean/docs/RandLamJoint_statements.md` §3, J1–J14: Equivalent, except J5 and J10 (Stronger conclusion), J9 and J12 (Weaker hypothesis), and J11, J13, J14 (Scope: not formalized, see sentence 5).
- Both lists also carry over items of `lean/docs/statements.md` (D1–D4, D9, D13, D15–D19), all Equivalent or Safe. The sentence's "only in the points listed in" those two files is accurate because each of them names the D-items it inherits. If you want to be fully literal, say "in the points listed in … and the items of \texttt{lean/docs/statements.md} that they reference".
- The measurability example is R13 and J10.

**Sentence 5 (what is not checked).**
- J11: the constants display after Theorem 2 (M = max_j M_(j), C = Σ_j(2C_(j) + c_(j)), with c_(j) explicit) and the explanation at theory.tex l.139 are not machine-checked; HQ ruled this Scope on 2026-12-07. The Astra review confirms that Lean's witnesses do not establish the paper's particular coefficients ("Final constants and transfer" row).
- J13: the explicit bound 𝒵_𝒞 ≤ ∏_j 𝒵_j ≤ ∏_j C_{ev,j} of Proposition `pf:prop:proper`(a), and its part (b) for Π_j and Π^⊗, are not stated.
- J14 (Scope) is left out of the paragraph on purpose: the sentence of §3.4 that Π_𝒞 is the product of the single-level posteriors conditioned on 𝒞 is proved inside the development (`ProductInterface`, `RandLamJoint/Interfaces.lean`), but it is not an audited Spec statement. Calling it "not machine-checked" would be wrong, and calling it "checked" would overstate it. If you want it in, a safe wording is: "the representation of \eqref{eq:joint-post} as a conditioned product of single-level posteriors is used in the formal proof but is not among the formal statements."
- Not claimed anywhere: that the paper as a whole, the simulations, the samplers (Gibbs, P-MALA) or any numerical constant are verified.

**Sentence 6 (where the code lives).** `lean/lean-toolchain` (`leanprover/lean4:v4.35.0-rc2`); `lean/lake-manifest.json`, Mathlib `rev` `065356127b1dc0016f66b7283ce0ce2c4055aa55` (the build records use the 12-character prefix `065356127b1d`). The full hash in `\texttt{}` does not break across lines, so the prefix is used in the text. The repository URL is not in the draft: add it where the paper cites its code.

**Not to be cited as the paper's theorems.** The table "Where the statements are" in `lean/README.md` lists `MainStatement`, `MainStatementScale`, `JointStatement` and `JointStatementScale`. Those are the fixed-penalty theorems of the earlier paper version (the README and `AxiomCheck.lean` say so). The paper's current Theorems 1 and 2 are `RandMainStatement` and `RandJointStatement`; the draft names only these.

**Reproducibility caveat (for your information, not for the paper).** The checksum manifest `lean/SHA256SUMS.txt` (83 files) is hashed over LF bytes and verifies against the committed blobs. `lean/.gitattributes` keeps LF on checkout, so `sha256sum -c SHA256SUMS.txt` passes on a fresh clone; a clone made before that file existed may need a fresh checkout of `lean/` first (`lean/README.md`, "Build and check").
