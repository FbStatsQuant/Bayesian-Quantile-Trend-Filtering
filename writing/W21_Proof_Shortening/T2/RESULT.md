# W21 / T2: Final Result (Theorem 2 — Paper and Lean)

Team 2 shortened the proof of **Theorem 2** (`thm:joint`, joint non-crossing quantiles, independent random penalties $\lambda_j$, per-level scales $\sigma_{0j}$, $J \ge 2$) in both `lean/BQTF/RandLamJoint/` and the paper's Appendix A.12 (`pf:sec:joint`, drop-in replacement at `writing/W21_Proof_Shortening/T2/paper_proof.tex`), keeping every assumption, statement, constant, and mathematical step unchanged (BRIEF item 6).

---

## 1. Before and After Numbers

### 1.1 Lean (`lean/BQTF/RandLamJoint/`)

Counted with `python writing/W21_Proof_Shortening/T1/tools/leancount.py` (code lines = non-blank lines after stripping `--` and `/- -/` comments; code chars = non-space characters on those lines). Baseline commit: `c3cee839`. Final Lean commits: `0314ac94` (code), `9774a79f` (Astra F3 docstrings/comments), `82834139` (`SHA256SUMS.txt`).

| File | Baseline code lines | Final code lines | Change | Baseline code chars | Final code chars | Change |
|---|---:|---:|---:|---:|---:|---:|
| `Constraint.lean` | 43 | 10 | −76.7% | 1,461 | 403 | −72.4% |
| `Final.lean` | 19 | 10 | −47.4% | 710 | 341 | −52.0% |
| `Interfaces.lean` | 59 | 9 | −84.7% | 2,213 | 306 | −86.2% |
| `Main.lean` | 194 | 71 | −63.4% | 7,686 | 3,449 | −55.1% |
| `NonVacuity.lean` | 26 | 20 | −23.1% | 1,097 | 867 | −21.0% |
| `Posterior.lean` | 107 | 50 | −53.3% | 4,353 | 2,236 | −48.6% |
| `Product.lean` | 242 | 33 | −86.4% | 10,238 | 1,501 | −85.3% |
| `Spec.lean` *(frozen)* | 44 | 44 | 0.0% | 1,732 | 1,732 | 0.0% |
| `SupNorm.lean` | 291 | 57 | −80.4% | 10,063 | 2,121 | −78.9% |
| `SupNormScale.lean` | 45 | *(merged into `SupNorm.lean`)* | −100.0% | 1,466 | 0 | −100.0% |
| **Total (incl. `Spec.lean`)** | **1,070** | **304** | **−71.6%** | **41,019** | **12,956** | **−68.4%** |
| **Total (excl. frozen `Spec.lean`)** | **1,026** | **260** | **−74.7%** | **39,287** | **11,224** | **−71.4%** |

Progression across rounds (total code lines incl. `Spec.lean`): **1,070** (baseline) → **587** (round 1) → **444** (after C1 `outKn_posterior_bound` export from T1) → **366** (round 2, commit `8ce3c645`) → **304** (round 3: merged `SupNormScale.lean`, `@[fun_prop] measurable_randWeight_comp` in `Posterior.lean`, `Main`/`Constraint`/`NonVacuity`, commit `0314ac94`, preserved through F3 docstring commit `9774a79f`).

### 1.2 Paper (`paper/sections/appendix_theory.tex`, Appendix A.12, `pf:sec:joint`)

Drop-in replacement for lines 643–866 at baseline `c3cee839`: `writing/W21_Proof_Shortening/T2/paper_proof.tex` (with companion edits at `pf:sec:notation` lines 35 and 101 documented in `PAPER_DIFF.md` §3).

| Measure | Baseline (`c3cee839`) | Round 1 | Round 2 (pre-Astra) | Final (post-Astra) | Change vs. baseline |
|---|---:|---:|---:|---:|---:|
| Source lines | 224 | 131 | 129 | **129** | −42.4% |
| Non-comment lines | 204 | 121 | 119 | **119** | −41.7% |
| Words (comments stripped) | 2,466 | 1,649 | 1,252 | **1,263** | **−48.8%** |
| Characters (comments stripped, incl. 1 LF/line) | 24,979 | — | 14,202 | **14,311** | **−42.7%** |
| Characters (comments stripped, excl. LFs) | 24,775 | — | 14,083 | **14,192** | **−42.7%** |
| Lemmas / propositions | 6 | 3 | 3 | **3** | −50.0% |
| Subsection length on its own pages (`--clearpage`) | ~6.3 pp. (6 full + 14 lines) | ~4.0 pp. | ~3.5 pp. (3 full + 29 lines) | **~3.6 pp.** (3 full + 39 lines) | **−2.7 pp. (−43%)** |
| Whole paper pages (T2 alone on `c3cee839`) | 78 | 76 | 75 | **75** | −3 pp. |
| Whole paper pages (joint T1 round-2 + T2 final) | 78 | — | 72 | **72** | **−6 pp.** |

All builds outside `paper/` (`paper_new`, `paper_new_cp`, `paper_joint_final`) exit `0` with `0` undefined or multiply defined references and `0` warning/overfull lines.

---

## 2. What Was Tried and Did Not Work / Not Done (Different Route)

### Lean
- **Replacing `lintegral_fin_pi_prod` with a Mathlib lemma:** this Mathlib (`065356127b1d`) has `integral_fin_nat_prod_eq_prod` for Bochner `integral`, not for `lintegral`; the 10-line induction in `Posterior.lean` stays.
- **Letting `simp` cancel `∏ j, Z_j⁻¹` in `Product.lean`:** fails because `simp` cannot discharge `∏ j, Z_j⁻¹ ≠ 0` on `ℝ≥0∞`; explicit `ENNReal.mul_div_mul_left` + `ENNReal.div_eq_inv_mul` with the two 1-line finiteness/positivity goals stays.
- **Using `measurePreserving_eval _ j` in `Constraint.lean`:** hits a stuck `MeasurableSpace (?m j)` typeclass metavariable; explicit `fun l => randPosterior ...` stays.
- **Merging files purely to save imports/headers (e.g. folding `Constraint.lean` or `Final.lean`):** rejected by lead policy — lowers line count without shortening the proof and breaks audit file citations. Only `SupNormScale.lean` was removed, because its single theorem was genuinely merged with `sup_norm_unit` into one `sup_norm` theorem in `SupNorm.lean`.
- **Line-length limits (≤ 100 chars):** several 1-line compressions in `SupNorm.lean` (`by omega` inline, 2-line `refine`) exceeded 100 chars and were reverted.
- **Not done (different route):** dropping the event `Ω_sup = ⋂_l Ω_l` and its union bound in `Main.lean` (would alter the proof's conditioning-transfer route); using ball-based positivity instead of ordered unit boxes in `Posterior.lean` (`joint_posterior_proper` keeps the unit-box argument, using closed `[j, j+1]^n` which has volume 1 and lies in `orderSet`).

### Paper
- **Compressing named proof steps or turning display equations inline to hit 3.0 pages:** rejected under BRIEF item 6 and typography/clarity rules.
- **Dropping the uniformity-in-$\lambda$ note in the intro or `(atoms allowed, no moment assumed)` in Lemma `pf:lem:tp`:** rejected because both protect rigor for fixed $y$ and general $G_n$.
- **Not done (different route):** avoiding $\underline\kappa$ by applying Theorem 1 at level $l$ with $\kappa$ and level-dependent radii $s_{n,l}$ (would change the constants $M_{(j)}, C_{(j)}$ displayed in §3.4).

---

## 3. Astra Review Verdict and Summary of Responses

Independent reviewer: **Astra** (`codex`, `gpt-6.2-astra`, `reasoningEffort: high`), full report in `writing/W21_Proof_Shortening/T2/workers/astra_review.md`.

- **Verdict:** **PASS WITH MINOR FINDINGS** (0 blockers, 0 major, 6 minor, 1 note).
- **Decisions (details in `REVIEW_RESPONSE.md`):**
  - **F1 (MINOR, Paper) — Partially adopted (+ HQ check items 5–6):** restored `$n^p\eta_n\to0$ for every $p>0$` in Lemma `pf:lem:sup` along with both `$\alpha_n/\log n\to\infty$` and `$\alpha_n=o(n)$`, and added `(at fixed $y$)` to the intro citation of Appendix `pf:sec:mix` per HQ's Opus CT paper check; rejected restoring the unused explicit evidence constant $C_{{\rm ev},j} = 2^m j_n r! V_r (\sigma_{0j}/a_j)^r$ (duplicates `pf:sec:mix`; restorable verbatim per `PAPER_DIFF.md`).
  - **F2 (MINOR, Paper) — Adopted:** wrote `\frac{\bar\Psi_j(\theta_j)}{\mathcal Z_j}` explicitly inside the product at lines 19 and 38.
  - **F3 (MINOR, Lean) — Adopted:** updated module docstrings/comments in `Interfaces.lean`, `Posterior.lean`, `Product.lean`, and `Main.lean` to cite Lemma `pf:lem:tp`(a)/(b)/(c)/(d) accurately (0 code lines changed).
  - **F4 (MINOR, Docs) — Deferred / recorded below** (files lie outside T2's owned `RandLamJoint/*`).
  - **F5 (MINOR, Docs) — Adopted:** updated `PAPER_DIFF.md` descriptions and T1 line locators.
  - **F6 (MINOR, Docs) — Adopted:** standardized character counts with both LF-included and LF-excluded conventions.
  - **F7 (NOTE, Docs) — Adopted:** ran and saved the final integrated full build (`build_integrated.log`) and recorded its exact tail below.

### Crosswalk for Deferred Doc Updates (Astra F3/F4 — for Writing & Lean Docs)
- `lean/BQTF/RandLamJoint/Spec.lean:16, 68` *(frozen, byte-identical to `c3cee839`)*: historical references to `Proposition pf:prop:proper(a)` correspond to `Lemma pf:lem:tp(b)` in the shortened paper proof.
- `lean/docs/RandLamJoint_statements.md:52`: `ProductInterface` (`RandLamJoint/Interfaces.lean`) is now proved directly as `randJointPosterior_eq_cond` in `lean/BQTF/RandLamJoint/Product.lean:39`. Historical references to `Proposition pf:prop:proper` / `Lemma pf:lem:ev` / `Lemma pf:lem:tp(c)` on lines 24, 40, 48, 51, 52 map to Lemma `pf:lem:tp`(a)–(d) in the shortened paper.
- `lean/docs/PAPER_PARAGRAPH_DRAFT.md:50`: `ProductInterface` → `randJointPosterior_eq_cond` (`Product.lean:39`). **Important for Writing before pasting:** line 14 contains a literal `\ref{pf:prop:proper}` (deleted label; replace with `Lemma~\ref{pf:lem:tp}(b)`), lines 5 and 49 refer to `Proposition pf:prop:proper`, and line 57 lists 83 files in `lean/SHA256SUMS.txt` (now **82** after merging `SupNormScale.lean` into `SupNorm.lean`).

---

## 4. Gate Outputs (Integrated Tree: T1 `e6a7c16c` + T2 `9774a79f`, HEAD `82834139`)

### 4.1 Full `lake build` tail (`~/lean-build/w21/T2/lead/build_integrated.log`)

Run via `writing/W21_Proof_Shortening/T2/tools/lean_check.sh lead build` with all 82 Lean files synced to HEAD (`e6a7c16c` + `9774a79f`):

```text
✔ [8994/9012] Built BQTF.RandLam.Shells (36s)
✔ [8995/9012] Built BQTF.RandLam.Basic (37s)
✔ [8996/9012] Built BQTF.RandLam.Main (40s)
✔ [8997/9012] Built BQTF.RandLam.Localization (42s)
✔ [8998/9012] Built BQTF.RandLam.GammaPrior (42s)
✔ [8999/9012] Built BQTF.RandLam.PriorWindow (42s)
✔ [9000/9012] Built BQTF.RandLam.Mixture (22s)
✔ [9001/9012] Built BQTF.RandLam.NonVacuity (21s)
✔ [9002/9012] Built BQTF.RandLam.Denominator (28s)
✔ [9003/9012] Built BQTF.RandLamJoint.NonVacuity (23s)
✔ [9004/9012] Built BQTF.RandLamJoint.Posterior (29s)
✔ [9005/9012] Built BQTF.RandLam.Reduction (30s)
✔ [9006/9012] Built BQTF.RandLam.Final (25s)
✔ [9007/9012] Built BQTF.RandLamJoint.Product (26s)
✔ [9008/9012] Built BQTF.RandLamJoint.SupNorm (27s)
✔ [9009/9012] Built BQTF.RandLamJoint.Main (18s)
✔ [9010/9012] Built BQTF.RandLamJoint.Final (23s)
✔ [9011/9012] Built BQTF (20s)
Build completed successfully (9012 jobs).
```

Zero warnings in `RandLam/` or `RandLamJoint/` (only the three pre-existing unused-variable linter notes in frozen `Shift/PrekopaLaplace.lean` and `Joint/SupNorm.lean`).

### 4.2 `AxiomCheck.lean` (`~/lean-build/w21/T2/lead/axiom_integrated.log`)

```text
'BQTF.main_theorem' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.main_theorem_scale' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.joint_theorem' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.joint_theorem_scale' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.NonVacuity.main_theorem_uniform' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.NonVacuity.joint_theorem_uniform' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.RandLam.rand_main_theorem' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.RandLam.rand_main_gamma_theorem' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.RandLam.trunc_gamma' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.RandLam.posterior_form' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.RandLam.posterior_proper' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.RandLam.dirac_uniform_hyps' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.RandLam.gamma_uniform_hyps' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.RandLamJoint.rand_joint_theorem' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.RandLamJoint.joint_posterior_form' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.RandLamJoint.joint_posterior_proper' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.RandLamJoint.rand_joint_theorem_uniform' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### 4.3 `SHA256SUMS.txt` and Hygiene Checks

```text
entries: 82; Lean files at HEAD: 82
mismatches against HEAD blobs: 0
entries without a file: 0
working-tree Lean files that are not LF: 0
```

- `git rev-parse c3cee839:lean/BQTF/RandLamJoint/Spec.lean HEAD:lean/BQTF/RandLamJoint/Spec.lean`: both `01eab4af1e8d83ef205fe26356828c9f426222c3` (byte-identical).
- Forbidden-token scan (`sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `set_option`, `<;>`) over `lean/BQTF/RandLamJoint/*.lean`: 0 matches. Longest code line: 100 chars (99 outside `Spec.lean`/`SupNorm.lean`).
- Paper builds (`paper_new`, `paper_new_cp`, `paper_joint_final`): exit 0, 0 undefined/multiply defined references, 0 warnings/overfull boxes.

---

## 5. T2 Commit History

- `2dc11797`: paper proof round 1 (`paper_proof.tex`, `PAPER_DIFF.md`, build tools, round-1 reports)
- `a25a3bb7`: `COORDINATION.md` C7, RAM rule + `lean_check.sh`, round-2 worker reports
- `8ce3c645`: Lean rounds 1–2 (`RandLamJoint/`, 1,070 → 366 code lines)
- `2e0116c0`: `lean/SHA256SUMS.txt` after rounds 1–2
- `c8af0a7c`: `COORDINATION.md` C8
- `a5c9c719`: paper proof round 2 (`1,252` words, `PAPER_DIFF.md`, build tools, `neonE`/`opusE` reports)
- `0314ac94`: Lean round 3 (`RandLamJoint/` 366 → 304 code lines; merged `SupNormScale.lean` into `SupNorm.lean`; removed line 61 of `lean/BQTF.lean`; `@[fun_prop] measurable_randWeight_comp` in `Posterior.lean`)
- `322649bb`: `lean/SHA256SUMS.txt` after round 3 (82 entries)
- `81e953cb`: `COORDINATION.md` C9 and `neonF` report
- `9774a79f`: Lean Astra `F3` docstring/comment updates (0 code lines changed)
- `82834139`: `lean/SHA256SUMS.txt` after Astra `F3` commit (82 entries)
- `501c00ef`: post-Astra `paper_proof.tex` (F1b/F2), `PAPER_DIFF.md` (F5/F6), `REVIEW_RESPONSE.md`, `RESULT.md`, `workers/astra_review.md`, and `COORDINATION.md` C11.
- Post-HQ paper check commit: `paper_proof.tex` (HQ items 5–6: `α_n = o(n)` and `(at fixed y)`), `PAPER_DIFF.md`, and `RESULT.md`.
