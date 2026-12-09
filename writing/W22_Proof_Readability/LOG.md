# W22 log: human-readable rewrite of the proofs appendix (Felipe, 12-09; P13)

**Baseline:** `855ccecc`, `paper/sections/appendix_theory.tex` (645 lines, Lean-verified). **Result:** the rewritten appendix (A.1–A.13), verified by Neon: **PASS**.

## Team
- **T1 writer** (A.1–A.11, Theorem 1): Fable 5.2, CP, high. Log: `LOG_T1.md`.
- **T2 writer** (A.12–A.13, Theorem 2 and Prop. `pf:prop:exprior`): Fable 5.2, CP, high. Log: `LOG_T2.md`.
- **Support:** Sonnet 5.5 on CT wrote the Padilla style notes (`STYLE_NOTES.md`).
- **Single final verifier:** Gemini 4 Neon (antigravity, high). Report: `NEON_VERIFICATION.md`.
- **Process:** the writers worked on split part files (`parts/T1.tex`, lines 1–480; `parts/T2.tex`, lines 481–645), coordinated A.1 through `parts/A1_REQUESTS.md`, and built in scratch copies. The WD head assembled the parts with `parts/assemble.sh`. The common instructions are in `WRITER_COMMON.md`.

## What changed (all six directives)
1. **Roadmaps.** A.2 is kept as the roadmap: each step names its subsection and lemmas, and A.11 points back to the steps. A.12 has a new outline of the proof of Theorem 2 in four numbered steps (conditioning, separation, sup-norm concentration, transfer), with the main difference from Theorem 1 stated.
2. **Signposting.** Every lemma and the proposition has an intuition lead-in, and every proof is cut into named steps.
3. **Over-justification removed.** "is Pythagoras", the pr⊗ν̄ integrability check and "whose proof does not use Assumptions A and B" in `pf:lem:jc`, and the Tonelli/Fubini/Borel boilerplate are gone; A.1 has one standing sentence instead.
4. **Constants.** `0.48` in `pf:lem:sb` → $c_\gamma=\sqrt{2/\pi}\,e^{-1/2}$, the exact value the baseline had rounded. No other constant changed, and no statement constant changed.
5. **Notation.** "$W\ni i_0$" → "a window of $w$ consecutive indices that contains $i_0$", and similar shorthand scrubbed.
6. **Unpacking.** Dense inline proofs became displayed, aligned chains, with roughly Padilla's cadence.

## Invariants
- All theorem, lemma and proposition statements are mathematically unchanged, and the proof strategy is the Lean-verified one (O1 and O2 not applied).
- $n^p\eta_n\to0$ for every $p>0$ is kept in `pf:lem:sup`.
- All 51 baseline labels are kept and 7 added (`pf:sec:spline`, `pf:sec:mass`, `pf:sec:den`, `pf:sec:local`, `pf:eq:interp-w`, `pf:eq:cover`, `pf:eq:thm1-l`). No `%` comment hides text.

## Verification
- **Neon, first pass: FAIL**, with 1 error (an integration-order phrase in the `pf:lem:qshift` proof), 5 imprecise and 2 minor items, all in new T1 prose. Every statement, strategy, constant and label passed.
- **The T1 writer fixed all 8.** It also re-inlined two displays, as in the baseline, to hold 81 pp.
- **Neon re-check: PASS** (0/0/0). All items are resolved, there are no regressions, and the re-inlined displays are identical to the baseline.

## Pages and build
- **Whole paper:** 72 → **81 pp** (Felipe's cap is 77–82).
- **Theorem 1 proof (A.1–A.11):** pp. 32–54, was 32–48.
- **Theorem 2 proof and the prior (A.12–A.13):** pp. 54–61, was 48–52. A.13 starts on p. 61 and App. B on p. 62.
- **Build:** 0 errors, 0 warnings, 0 undefined, 0 multiply defined, 0 overfull.
