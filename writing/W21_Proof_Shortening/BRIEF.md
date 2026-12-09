# W21: Shorten the proofs of Theorems 1 and 2 (paper and Lean)

Owner order: Felipe, 12-08, recorded as OWNER_RULES P12. Managed by HQ.

## Goal

Find out how far the proofs of Theorem 1 (single quantile level, random λ) and Theorem 2 (joint non-crossing, independent λ_j) can be shortened, both in the paper and in Lean, without weakening anything. A shorter proof counts only if it is still correct and complete. If a part can't be shortened safely, keep it as it is and say so.

## Teams

| Team | Lead | Workers |
|---|---|---|
| T1: Theorem 1 | Fable 5.2, Claude Third, high | 2 Opus 5.5 (CT, high), 2 Neon (`antigravity`, `gemini-4-neon`, thought_level high), plus any others the lead chooses |
| T2: Theorem 2 | Fable 5.2, Claude Third, high | the same |

- Each lead has full autonomy over its team: how to split the work, how many extra workers to use and which ones, and what to adopt.
- Every Claude worker runs on Claude Third (`claudeAgent_claude_third`), never on claude-personal or Claude Work.
- Other providers keep their own: Neon on `antigravity`; Sol and Astra on `codex` (Astra is `gpt-6.2-astra`), reasoningEffort high.
- **Astra review.** When a team's result is ready, the lead spawns one Astra (`codex`, `gpt-6.2-astra`, reasoningEffort high) to review it: correctness first, then whether it is really shorter. The lead decides on each finding and records the reason in REVIEW_RESPONSE.md.

## What is fixed (do not change)

1. **Statements.**
   - Theorem statements in `paper/sections/theory.tex` (and any assumption they cite) stay unchanged.
   - Spec files stay unchanged: `lean/BQTF/RandLam/Spec.lean` and `lean/BQTF/RandLamJoint/Spec.lean` (rule L1).
2. **Theorem 1 exports.** `RandLam.rand_main_theorem`, and every RandLam declaration imported by `lean/BQTF/RandLamJoint/*`, keep their names and statements. T2 depends on them.
3. **Lean gates.**
   - A full `lake build` is green with no `sorry` and no `admit`.
   - AxiomCheck shows only `propext`, `Classical.choice` and `Quot.sound` for `rand_main_theorem`, `rand_main_gamma_theorem` and `rand_joint_theorem`.
   - The NonVacuity files still build.
   - `lean/SHA256SUMS.txt` is regenerated from committed LF blobs: check with `git ls-files --eol lean`, then verify each entry with `git show HEAD:<file> | sha256sum`.
4. **Who edits the paper.**
   - Nobody in W21 edits `paper/`. Only Writing edits the paper (rule W1).
   - Draft the shortened paper proofs here, as standalone `.tex` drop-in replacements for the matching parts of `paper/sections/appendix_theory.tex`.
   - Show the paper build works by compiling a copy outside `paper/`.
   - Felipe decides on adoption.
5. **Git and NOTS.**
   - Commit with explicit paths (`git commit -m ... -- <paths>`), because departments share one git index.
   - Never push; HQ pushes.
   - Never delete `.git/index.lock`.
   - No NOTS use; everything runs on this PC.

6. **Same assumptions, same proof** (Felipe, 12-08: "make sure assumptions don't change, it must be the same mathematical proof but shorter if possible").
   - No assumption may change: not (Λ0), (Λ1), the support condition, σ0 or σ0j, J≥2, the prior, or anything in appendix_assumptions.tex. They may not be added, dropped, strengthened or weakened, in the paper or in Lean.
   - The shortened proof must follow the same mathematical argument: the same strategy and the same chain of steps, written more compactly.
   - A new proof strategy is out of scope. So is a route that swaps the key steps for different ones, even if it is shorter.
   - Lean: any hypothesis a lemma uses must stay equivalent to what the Spec states.
   - Each PAPER_DIFF.md entry must say how the new text matches the old step.

## Ownership (avoid collisions)

- **T1 owns:**
  - `lean/BQTF/RandLam/*` (except Spec.lean);
  - `paper/sections/appendix_theory.tex` from §"Outline of the proof of Theorem 1" (pf:sec:outline, line ~106) to the end of "Proof of Theorem 1" (pf:sec:main, line ~642).
- **T2 owns:**
  - `lean/BQTF/RandLamJoint/*` (except Spec.lean);
  - the paper's "Proof of Theorem 2" subsection (pf:sec:joint, line ~643 to the end).
- **Shared:**
  - The notation section (pf:sec:notation) and any lemma or label that T2's proof cites belong to both teams.
  - Change one only if both leads agree. Write the agreement in `COORDINATION.md` here.
  - T2 can re-use, in its paper proof, a shorter lemma that T1 proves, once T1 has committed it.
- **Build folders:**
  - Use `~/lean-build/w21/<team>/<worker>/lean` with its own `.lake/build`.
  - Link `.lake/packages` as a junction to `~/lean-build/bqtf-882ec27/lean/.lake/packages`, as in the rl/rj builds.
  - This `lake` has no `-j`; use `lake env lean <file>` for single-file checks.
  - T2's final build must run on the integrated tree, after T1's last Lean commit, or on the current tree if T1 changes no export.

## Ideas (the lead decides; none of these is required)

- **Lean:**
  - Mathlib lemmas or tactics (`gcongr`, `positivity`, `field_simp`, `nlinarith`, `fun_prop`, `filter_upwards`) in place of hand-written chains.
  - Merge near-duplicate lemmas.
  - Remove dead helper lemmas (check with grep that nothing uses them).
  - Generalise one lemma so it covers two cases.
  - Interfaces.lean may shrink, provided the final statement doesn't change.
- **Paper:**
  - Remove repeated arguments.
  - Merge lemmas that are only used once.
  - Shorten constant bookkeeping where the theorem doesn't need explicit constants.
  - Cite standard results instead of reproving them.
  - Rigor and every constant the theorem statement relies on stay.

## Deliverables (in this folder, per team: `T1/` or `T2/`)

1. **`BASELINE.md`**:
   - Lean lines per file (non-blank, non-comment) and the total;
   - the paper proof's length in lines and in PDF pages, taken from a build.
2. **The shortened Lean files**, committed in `lean/` with the gates above passing.
   - Commit Lean changes as you go only if the full build stays green at each commit.
   - Otherwise work in the build folder and commit at the end.
3. **`paper_proof.tex`**, the shortened paper proof, plus `PAPER_DIFF.md` mapping old lemmas to new ones and noting what was removed and why.
4. **`RESULT.md`**:
   - before and after numbers;
   - what was tried and did not work;
   - the Astra verdict;
   - the gate outputs (build log tail, AxiomCheck output, SHA check).
5. **`REVIEW_RESPONSE.md`**: one line per Astra finding (adopted or rejected, and why).

## Reporting

- Report to BQTF HQ at milestones: baseline done, Lean shortened and green, paper draft done, Astra verdict, final.
- Report blockers as soon as they appear.
- A statement change, a needed change to a shared export, or a paper-adoption question goes to HQ, which escalates to Felipe.
