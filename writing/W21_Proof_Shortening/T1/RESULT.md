# W21 / T1: Final result (Theorem 1 — single quantile level, random λ)

Owner order: Felipe, 2026-12-08 (OWNER_RULES P12). Baseline commit: `6150d8ce`. Final Lean commit: `036939af` (checksums `56d49aa0`). Final paper draft commit: `98db468b`.

Both the Lean proof (`lean/BQTF/RandLam/`) and the paper proof (`T1/paper_proof.tex`) preserve Theorem 1's exact statement, assumptions, uniformity claims, and mathematical proof strategy (BRIEF item 6). Every frozen export for Theorem 2 (C1, C2, C6, C9) is unchanged, `RandLam/Spec.lean` is byte-identical to baseline `6150d8ce`, and `paper/` was never edited by T1.

---

## 1. Before and after numbers

### Lean (`lean/BQTF/RandLam/`, counted with `T1/tools/leancount.py`)

| File | Baseline raw | Final raw | Baseline code lines | Final code lines | Change | Baseline code chars | Final code chars | Longest line |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `Basic.lean` | 202 | 127 | 161 | 90 | −44.1 % | 6,670 | 3,579 | 99 |
| `Denominator.lean` | 551 | 208 | 509 | 169 | −66.8 % | 18,208 | 6,852 | 98 |
| `Final.lean` | 36 | 36 | 15 | 15 | 0.0 % | 542 | 542 | 97 |
| `GammaPrior.lean` | 185 | 105 | 170 | 94 | −44.7 % | 6,100 | 4,092 | 99 |
| `Interfaces.lean` | 122 | 143 | 71 | 85 | +19.7 % | 2,326 | 2,916 | 99 |
| `Localization.lean` | 482 | 101 | 450 | 78 | −82.7 % | 15,113 | 3,001 | 98 |
| `Main.lean` | 667 | 354 | 635 | 320 | −49.6 % | 22,456 | 12,459 | 99 |
| `Mixture.lean` | 328 | 192 | 269 | 152 | −43.5 % | 11,234 | 6,688 | 99 |
| `NonVacuity.lean` | 82 | 67 | 62 | 47 | −24.2 % | 2,297 | 2,096 | 94 |
| `PriorWindow.lean` | 199 | 119 | 173 | 95 | −45.1 % | 5,856 | 3,299 | 97 |
| `Reduction.lean` | 254 | 115 | 205 | 83 | −59.5 % | 7,230 | 3,762 | 97 |
| `Shells.lean` | 658 | 57 | 633 | 41 | −93.5 % | 20,932 | 1,660 | 97 |
| `Spec.lean` (fixed) | 165 | 165 | 65 | 65 | 0.0 % | 2,379 | 2,379 | 109 |
| **Total** | **3,931** | **1,789** | **3,418** | **1,334** | **−61.0 %** | **121,343** | **53,325** | |
| **Editable (excl. `Spec.lean`)** | **3,766** | **1,624** | **3,353** | **1,269** | **−62.2 %** | **118,964** | **50,946** | **≤ 99** |

Note: `Interfaces.lean` grew by 14 code lines because it now hosts the four shared measurability exports (`measurableSet_farSet`, `measurableSet_Eshell`, `measurable_score_sub`, `measurableSet_OmegaZeta`) originally duplicated in `Main.lean`, `Shells.lean`, and `Reduction.lean` (with the last three reusing `BQTF.Shells`'s private lemmas via `open private` after Astra F5). Also `Main.lean` added the C1 export `outKn_posterior_bound` so T2 could delete ~200 lines of duplicated code in `RandLamJoint/SupNorm.lean`. The single baseline `set_option maxHeartbeats 600000` in `Main.lean` was removed; all modules compile well within default limits and faster than baseline.

### Paper (`T1/paper_proof.tex` vs baseline `paper/sections/appendix_theory.tex` lines 106–628)

| Measure | Baseline (`6150d8ce`) | Round 1 (`2a15c531`) | Final (`98db468b`) | Change vs baseline |
|---|---:|---:|---:|---:|
| Source lines (raw) | 523 | 461 | **379** | **−27.5 %** |
| Non-blank, non-comment lines | 438 | 380 | **306** | **−30.1 %** |
| Words (`wc -w`) | 5,373 | 5,049 | **4,444** | **−17.3 %** |
| Characters (`wc -c`) | 60,703 | 56,903 | **51,993** | **−14.3 %** |
| PDF length, Theorem 1 proof (A.2–A.11, `pagefrac.sh`) | **16.1 pages** | 14.7 pages | **12.6 pages** | **−3.5 pages (−21.7 %)** |
| Whole-paper PDF (incl. T2 in final build) | 78 pages | 76 pages (T1 only) | **72 pages** (T1+T2) | −6 pages |
| Lemmas | 15 | 15 | 15 | same |
| `\label`s in body | 36 | 35 (`pf:eq:ratio` removed) | 35 | C3–C5 intact |

Two optional further paper cuts are left to Felipe (documented in `PAPER_DIFF.md` as O1 and O2; neither is applied):
- **O1** (~0.5 pages): drop the numbered list of steps in the outline (`pf:sec:outline`), keeping the subsection label and "Where the rate comes from". Editorial choice; does not affect the proof.
- **O2** (~0.5 pages, out of scope under BRIEF item 6): drop the bias functional `𝔟_n` and `e_o` by using the smoothed truth directly.

---

## 2. What worked, and what was tried and did not work

### What drove the gains
- **Lean rounds 1–3 (3,418 → 2,182 code lines, −36.2 %):** multi-model passes (Opus 5.5, Gemini 4 Neon, Sol) replacing hand-written algebra/measurability chains with Mathlib tactics (`gcongr`, `positivity`, `field_simp`, `fun_prop`, `finiteness`, `nlinarith`), deleting unused private/internal helpers, merging duplicate branches, tagging `@[fun_prop]` on `measurable_randWeight_comp` and `measurable_priorDens`, and exporting `outKn_posterior_bound` (C1).
- **Lean round 4 (2,182 → 1,334 code lines, −38.9 % further):** replacing verbatim copies of `private` lemmas from the untouched fixed-penalty library (`BQTF/Shells.lean`, `Localization.lean`, `Denominator.lean`, `PriorMass.lean`, `Main.lean`, `Reduction.lean`, `Scale/Posterior.lean`) with Batteries' `open private … from BQTF.<Module>` (20 base private lemmas reused across 7 files, zero edits outside `RandLam/`).
- **Paper rounds 1–2 (16.1 → 12.6 pages, −21.7 %):** removing 12 repeated "Recall that …" definitions (D1), folding single-use Lemma `pf:lem:shell`(a) into (b) (D2), eliminating unused `A_0`/`λ_0` (D3) and unused fixed-penalty `Π_λ` / `pf:eq:ratio` (D4), specializing Lemma `pf:lem:den` to `W` (D6), merging multi-line displays and redundant prose across both halves (audited independently by Sol in `workers/paper_check_solP2.md` and by HQ's Opus CT check, with all 4 + 4 minor nits adopted).

### What was tried and did not work (or was deliberately kept)
- **Replacing random-penalty-specific Lean proofs with fixed-penalty base lemmas:**
  - `rl_jensen` in `Denominator.lean` applies Jensen to the λ-mixture measure `ρ = (G.restrict W).bind (nu r n)`, whereas base `evidence_jensen` fixes `ν_λ` at a single `λ`; kept local.
  - `shell_ratio_bound` in `Main.lean` uses Tonelli to swap data and penalty integrals and applies `G`-a.e. support, whereas base `shell_ratio_bound` fixes `λ = lamSeq`; kept local.
  - `prior_mass_window` body in `PriorWindow.lean` needs a single smoothed center `u₀` shared across all `λ` in the window, whereas base `prior_mass` fixes `λ`; kept local (while reusing base `smallBall_rate_bound` and `neg_log_toReal_le`).
  - `local_posterior_bound` in `BQTF.Localization` fixes `λ = lamSeq` and bounds normalized posterior, whereas `localization_interface` bounds unnormalized `Nmass` uniformly for all `λ ≥ ℓ_n`; kept `localization_interface` calling `local_ray_bound`, `local_mass_emp`, `local_mass_tv`.
- **Lean tactics that failed or regressed:**
  - Dropping `lintegral_mixWeight_pos` in round 4 was caught at integration and restored to honor the frozen C2/C7 list.
  - Bare `gcongr` on the final exponential sum in `Shells.lean` split into an unprovable subgoal; targeted `gcongr _ * ENNReal.ofReal (Real.exp ?_)` was required.
  - Rewriting through a `let`-bound `q` in `PriorWindow.lean` failed to match the unfolded power in `smallBall_rate_bound`; stating `hq` on the explicit power fixed it.
  - Omitting the explicit `f := ...` argument in `ofReal_integral_eq_lintegral_ofReal` (`GammaPrior.lean`) failed due to unreduced product; explicit `f` was kept.
  - Dropping the `t < 0` one-line check-loss computation in `pf:lem:check`(e) (paper E3) was flagged by `solPcheck` for asymmetric distributions/atoms and restored.
- **Citing published results in place of paper lemma proofs:** no lemma matches a published non-asymptotic uniform statement exactly (Laplace scale-mixture small ball, quadratic shift for product Laplace, spline/interpolation support constants), so all 15 proofs stay self-contained.

---

## 3. Astra final review

Full report: `workers/astra_review.md`. Detailed responses: `REVIEW_RESPONSE.md`.

- **Verdict:** **Approve with minor findings** (Lean, Paper, and Overall; 0 Critical, 0 Major, 4 Minor, 1 Suggestion).
- **Decisions:**
  - **F1 [Paper, Minor]** (`pf:lem:den` window hypothesis): **Rejected** — agreed with T2 in C4, already spliced and verified by HQ's Opus CT check, full bound trivially recoverable.
  - **F2 [Paper, Minor]** (`PAPER_DIFF.md` wording): **Adopted** — clarified D2 "squared radius `2ay₀`" and qualified "all lemma statements".
  - **F3 [Lean, Minor]** (`Denominator.lean:125,195` semicolon lines): **Adopted** — split onto separate lines.
  - **F4 [Lean, Minor]** (`Basic.lean:13` docstring `J` vs `2^{-m}`): **Adopted** — clarified module docstring.
  - **F5 [Lean, Suggestion]** (`Interfaces.lean:129,137,141` reuse `BQTF.Shells` private measurability lemmas): **Adopted** — kept exact C6 public signatures, saved 11 code lines / 773 code chars.

---

## 4. Gate outputs (verified at final commit `036939af` / `56d49aa0`)

### Full `lake build` (integrated with T2's `0314ac94`, `~/lean-build/w21/T1/lead/lean`, via `heavy.sh`)

```text
✔ [8997/9012] Built BQTF.RandLam.Interfaces (22s)
✔ [8998/9012] Built BQTF.RandLam.Basic (26s)
✔ [8999/9012] Built BQTF.RandLam.Localization (28s)
✔ [9000/9012] Built BQTF.RandLam.Shells (29s)
✔ [9001/9012] Built BQTF.RandLam.Mixture (27s)
✔ [9002/9012] Built BQTF.RandLam.Denominator (28s)
✔ [9003/9012] Built BQTF.RandLam.Main (33s)
✔ [9004/9012] Built BQTF.RandLamJoint.Posterior (21s)
✔ [9005/9012] Built BQTF.RandLam.Reduction (25s)
✔ [9006/9012] Built BQTF.RandLamJoint.Product (17s)
✔ [9007/9012] Built BQTF.RandLam.Final (16s)
✔ [9008/9012] Built BQTF.RandLamJoint.SupNorm (18s)
✔ [9009/9012] Built BQTF.RandLamJoint.Main (18s)
✔ [9010/9012] Built BQTF.RandLamJoint.Final (15s)
✔ [9011/9012] Built BQTF (17s)
Build completed successfully (9012 jobs).
```

Zero warnings in `BQTF/RandLam/` or `BQTF/RandLamJoint/`. Zero `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, or `set_option` in `RandLam/`. Both `RandLam.NonVacuity` and `RandLamJoint.NonVacuity` build cleanly.

### `AxiomCheck.lean` (`lake env lean AxiomCheck.lean`, 17/17 standard axioms)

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

### `lean/SHA256SUMS.txt` (`python writing/W21_Proof_Shortening/T1/tools/sha_regen.py`, at `56d49aa0`)

```text
entries: 82; Lean files at HEAD: 82
mismatches against HEAD blobs: 0
entries without a file: 0
working-tree Lean files that are not LF: 0
```

### Paper build (`T1/tools/build_paper.sh` at `98db468b`, built outside `paper/` in `~/lean-build/w21/T1/paper/r2nits`)

```text
Output written on main.pdf (72 pages, 2487964 bytes).
undefined references or citations: 0
errors: 0
pf:sec:outline: section A.2, page 35
pf:sec:joint: section A.12, page 48
start: page 35, text line 19 of 37; end: page 48, text line 6 of 39
length = 12.6 pages
Overfull count: 0
```

---

## 5. T1 commits (in chronological order, none pushed)

- `079ff7b7` (`e3f32ac9` SHA): `Main.lean` and `Shells.lean` round 1 + C1 export `outKn_posterior_bound`
- `9cb7f6ec` (`3886a8c3` SHA): `Localization.lean` and `GammaPrior.lean` round 1
- `2a15c531`: `BASELINE.md`, `WORKER_BRIEF.md`, tools, round-1 `paper_proof.tex`, `PAPER_DIFF.md`, round-1 worker reports
- `8ffdc887` (`3b26a78c` SHA): `Basic`, `Mixture`, `Reduction`, `NonVacuity`, `Denominator`, `PriorWindow` round 1 + `Shells` round 2
- `36325f13` (`9aecaf4f` SHA): `Main.lean` round 2 (565 → 417)
- `dd8d5af3` (`0d8f89f2` SHA): shared measurability lemmas in `Interfaces.lean`; `efab7fb5` (`COORDINATION.md` C6)
- `f7cf8a4d` (`1da61975` SHA): `Main`/`Shells` round 3 + all other files round 2 (2,505 → 2,182); `3c30df01` (brief/scripts); `29f043f6` (`COORDINATION.md` C7)
- `5a91a0a0`: round-2 `paper_proof.tex` (audited by `solPcheck`, 16.1 → 12.6 pages)
- `98db468b`: adopt 4 HQ Opus CT paper-check nits in `paper_proof.tex` and `PAPER_DIFF.md`
- `e6a7c16c` (`71f604ff` SHA): round-4 `RandLam` via `open private` base lemmas (2,182 → 1,341); `8d844a97` (`COORDINATION.md` C10)
- `036939af` (`56d49aa0` SHA): adopt Astra Lean findings F3–F5 (1,341 → 1,334 code lines)
- Final deliverables commit: `RESULT.md`, `REVIEW_RESPONSE.md`, updated `PAPER_DIFF.md` (Astra F2), `COORDINATION.md` C12, and worker/Astra reports.
