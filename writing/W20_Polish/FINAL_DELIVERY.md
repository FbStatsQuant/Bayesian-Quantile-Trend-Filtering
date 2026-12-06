# Final paper (text-final, numerics pending): delivery note, 2026-12-06

**PDF:** `paper/main.pdf`, 77 pp. Clean build: 0 errors, 0 warnings, 0 undefined references or citations, 0 overfull boxes.
**Head:** `85acf79` (the W20 cold read) on top of T33 `6c37b59`.

**Status:** the text is final, but the numerics are pending. The numerical sections report earlier versions of the sampler and say so. The prior stays provisional until the selection RESULT.md. Nothing is to be submitted before the reruns.

## Commits (Writing)
| Commit | What |
|---|---|
| 1fef7e3, 64e4368 | W17: Theorem 1 with a random λ; truncated Gamma prior; appendix proof; correctness pass |
| 807dcb0, d968d9e, f39bf9a, 2af5bc8 | W18: Theorem 2 (joint, non-crossing) from T32; correctness pass; Felipe/TD rulings; whole-paper consistency pass |
| 9fb362b | W19: notation audit; new A.1 "Notation and conventions" |
| 2161856 | W19b: methodology and App. C match the current λ treatment; the floored joint sampler as target |
| 3938db3, b37f17b | W20: polish and end-to-end consistency, renames, cost claim, notes on the earlier versions (safeguard: one fix); θ^prop rename; C.8 wording |
| 85acf79 | W20 cold read (asymptotic caveat removed; separation referent restored after T33; math safeguard pass) |

Commits by other departments that the paper contains: T33 `6c37b59` (TD proof fixes, verifier 16/0) and ED `acb3a6f` (redrawn Fig. 3).

## What changed since the 54-page version (summary)
- **Theory.** The fixed-λ theorems are replaced by:
  - Theorem 1: a single level, random λ satisfying (Λ0), (Λ1) and the support condition, rate $n^{-(2k+1)/(2k+2)}$;
  - Theorem 2: joint and non-crossing, independent $\lambda_j$, per-level fixed $\sigma_{0j}$, max loss, $J\ge2$.

  The truncated Gamma is the model's prior and the example (Prop. 2). The σ note says neither theorem covers a random σ.
- **Proofs.** Appendix A now holds both proofs, each checked by independent correctness passes and by TD's T33 review and fixes. It opens with a Notation and conventions subsection.
- **Methodology.** It describes the current samplers:
  - the exact truncated λ draw;
  - spline-subspace interweaving with λ′ ≥ ℓ_n;
  - line draws and the uncapped square-root metric;
  - the pilot start and a warm-up with λ held;
  - the joint sampler with the support condition at every level.

  The cost is stated honestly: P-MALA is linear, and the line draws add $n_{\rm dir}\,n\log n$ plus a one-off eigendecomposition.
- **Numerical part.** It opens with a note that the results come from earlier versions of the sampler. The scalability section, the settings table and C.7/C.8 say what was actually run. No number changed anywhere.
- **Presentation.** End-to-end consistency, renames that remove clashes, numbering only where referenced, bibliography fixes, no asymptotic caveats, and a cold read at the end.

## Decisions HQ made (P9)
- 77 pp accepted, and Fig. 3 kept as ED redrew it.
- Measured sweep times are out of the paper.
- The proximal-point warm-up rationale is out (no design record); the λ-hold reason is in.
- C.7 is restructured as "Earlier versions …".
- The renames R1–R8 and θ^prop.
- The J=1 sentence uses TD's wording, and Theorem 2 is stated for $J\ge2$.
- No asymptotic caveats (Felipe's preference).
- The joint methodology describes the floored target, with its proposal details "to confirm against E30".

## Still open
**For HQ**
- `appendix_assumptions.tex` l.83, 85 ("constants larger for VS", "degrade where $\underline f$ is small"). These are about the size of the constants, not asymptotics, so they were kept. Cut them if Felipe's rule covers them.
- E30 validation, then:
  - confirm the joint proposal details (uncapped metric, line draws in the box, δ_j freeze, per-level n_dir);
  - add the joint exactness tests to C.8;
  - remove MISMATCH F row 1.
- After the selection RESULT.md and the reruns:
  - update the numerical sections and the tables;
  - remove the "earlier version" notes;
  - redraw Figs 5 and 6 (they cannot be redrawn without refitting);
  - fill Table 9's Timings Version cell;
  - close MISMATCH_LIST sections A–I.
- Engineering items: the run length and chains of the current sampler are stated; the joint tests are pending.

**For Felipe**
- Publication items, all untouched: title (still "…with Sequential Gibbs Sampling"), keywords, `\date{\today}`, author e-mails, licence, repository.
- Strip the provenance LaTeX comments (T32/W18 labels, paths, hashes) before any arXiv source upload.
