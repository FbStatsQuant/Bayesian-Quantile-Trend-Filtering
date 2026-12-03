# W-10: PC review round and audit fixes (2026-12-02)

On 2026-12-02 the Writing department moved to the project PC, after Owls went down. Each change below was ordered or approved by HQ. Every paper commit rebuilt `paper/main.pdf` with no errors, no undefined references and no overfull boxes: 53 pp until 0f03379, 54 pp after it.

## Build on the PC

MiKTeX builds the paper once the `bbold` font is fixed at 10.95 and 14.4 pt. The fix is a one-time, per-machine step outside the repo, described in `paper/README.md`.

## Done

| Commit | What |
|---|---|
| 8e69a59 | Repo review, before the W-10 ID existed. Fixes to the README prose: the `spod_*_pmala` generator, and `paper/README.md` (15 section files, 10 included figures, the MiKTeX note). `CITATION.cff` now has a `preferred-citation`. New `writing/README.md` index. A status check of all 56 items in `W04_Paper/INCONSISTENCIES.md` |
| 33244f4 | Source clean-up (HQ items iv and v). Removed the development-log comments and PARKED blocks. Thousands separators are now `{,}` everywhere. No rendered value changed |
| d3ac619 | §4.3 (HQ item iii): at τ = 0.05 one ADMM fit hit the 20-minute per-fit limit and was omitted, so ADMM there averages 99 replications (90 for CAA). Source: Engineering, E-18 job 2920391 (`engineering/E18_Air_Refit/ops/RUN_LEDGER.md`, `results_a0_n/discarded_reps.csv`) |
| 15c297f | Theory's wording (HQ items i and ii). §3.4: b₀ is fixed per experiment, not selected. Appendix B: f̄ is large for Beta noise at τ = 0.05 |
| 2099a74 | HQ rulings F1, F3 and F4 (findings from the re-read of §4 and Appendices C–E). F1: the 1.22 claim is scoped to the five levels 0.05, 0.25, 0.50, 0.75 and 0.95, because Table 3 gives 1.25–1.26 at τ = 0.90/0.93. F3: Algorithm 1 adapts δ only for t > H, as the code does (`method/individual/Individual_Sampler_PMALA_Augmented.R` line 498). F4: the §4.3 pointer now goes to C.7, and the Appendix D captions are fixed. The W-04 log typo is fixed |
| f8407f7 | F2: §4.1 states the replication counts. Interior: 100 per configuration, all used for Bayesian-PMALA. Extreme: 100 for every method |
| 98c6baa | Astra audit (`hq/audit_2026-12-02/astra.md`), approved factual fixes. The joint sampler beats the individual one in 35 of 36 extreme configurations; VS/Beta/0.99 is a display tie only. At τ = 0.96–0.99 the column labeled ADMM is solved as a linear program with PIQP |
| 6b1a10e | Appendix C.5: containment (Roberts–Rosenthal) is assumed and not verified (Theory C1). Engineering confirmed that every published run used adapt_all = TRUE. PIQP citation `schwan2023piqp`, verified |
| 0f03379 | Theory's Table 7 / Appendix B package (Astra finding 7): four f̄ cells now hold the analytic suprema, rounded up; the table is relabeled as grid estimates; analytic admissibility; wording on Assumption B, exclusions, the good-data event and V*. §3.4: the law-of-large-numbers condition for σ. The paper is now 54 pp |

**Checks that found no discrepancy.**
- Every prose number in §4 and Appendices C–E against its table, and the settings against Table C.6. Checked by hand from the `.tex` files.
- The Lean corrections C-01 to C-11 are in `appendix_theory.tex`.
- The statements of Theorems 1 and 2 match `theory/THEOREM_INDEX.md`.
- `writing/W09_Thm1_Guide`: its statements are still in step, since Theorems 1–2 and Appendix A are unchanged. Its paraphrase of §3.4 was updated after 0f03379, and the PDF was rebuilt.

## Open

- **W-04 #47, competitor provenance.** The interior competitor rows (ADMM and the two Onizuka samplers in Tables 1–2 and 10–11) are copied from the manuscript of 2026-10-02. The repo does not record their replication counts. According to Engineering, the September ADMM mask (55 to 100 kept per cell) does not reproduce the current values (`engineering/E14_Inner_Rerun/DATA_MATCH.md`). The paper gives no count for these rows.
- **Growth fits: generator and settings unrecorded.** The individual fits behind `growth_pmala_*` (and `growth_lms_*`) come from a script that is not in the repo, so their sampler settings, including the adaptation flags, are unrecorded. The repo's joint growth fit is not the source of these figures. HQ: no paper edit; the rerun plan will regenerate these figures.
- **Held by HQ:**
  - W-04 #26: one sentence linking the two σ conditionals;
  - W-04 #28: the data model is displayed twice;
  - W-04 #29: the title, keywords and table of contents.
- **Astra's audit** (HQ adviser): HQ is holding the rest of action 4 (qualifying the 1.22 headline, SPod diagnostic magnitudes, air tuning disclosure) until the cap diagnostic and the rerun decision. Expect possible rewrites of §4.3, §4.4 and the interior S discussion.
- **Step-size wording after the rerun (Theory, HQ ruling; do NOT apply before HQ says the rerun has landed).** The rerun sampler freezes δ after burn-in (adapt_all = FALSE). The step-size text in Appendix C.5 and methodology.tex (lines ≈102 and ≈165) should then say that δ is adapted by Robbins–Monro during burn-in only and then held fixed, so the retained chain is an exact fixed MH kernel. The containment caveat from 6b1a10e is then dropped for the retained draws.
- **PIQP scope: resolved.** Engineering confirmed that the τ = 0.90/0.93 rows use the same PIQP LP worker, `qtf_lp_ebic.R` (SHA-256 6665127226ad…, identical in the Oct-7 and Oct-21 runs and in the repo; checked against `engineering/E09_NOTS_Cleanup/quant_reg_archive/MANIFEST.sha256`). The §4.1.2 sentence now covers all six levels. The ADMM of the air simulation (E-18, detrendr) is a different worker and is not affected.
- **Lean audit F6 (HQ, low priority).** (i) Applied: thm:main says its constants do not depend on τ, and thm:joint says they depend on τ_1,…,τ_J only through the smallest spacing. Theory confirmed from the proofs of the coordinate, conditioning, gap and sup-norm lemmas and of thm:joint. (ii) Applied on HQ's go (12-03), after Theory confirmed it and Reviewer 3 (Astra) checked it independently: Π_𝒞 is proper for every n ≥ 1 and λ_j ≥ 0. New display `pf:eq:proper` in Appendix A: the kernel is at most the likelihood kernel, whose integral is {τ(1−τ)}^{−n} ({σ/[τ(1−τ)]}^n with a scale σ). For n ≤ r, D has no rows and the penalty vanishes. Edits: m = max(n−k−1, 0) in methodology.tex and in the introduction's notation; theory.tex:92; Lemma cond's hypothesis and proof (cites `pf:eq:proper`; C contains the box j < θ_ij < j+1); the measurability step also cites `pf:eq:proper`. Lemma coord keeps n > r. No other line in the paper ties properness to n > k+1; `theory/T09_Joint_Theorem/STATEMENT.tex:11` (Theory's file) still does.
- **T-11 (random λ)** stays out of the paper until a clean review round. Theory notes that the pre-review `prop:fg` sits uneasily with §3.4's remark on b₀; Theory will route it through HQ if R1 confirms it.
- **ADMM rerun (closed).** HQ approved rerunning the timed-out ADMM fit (τ = 0.05, seed 62; NOTS job 3037628). It also timed out, after 3 h, with no output (Engineering, e425918). The cell stays at n = 99. The §4.3 text (air_simulation.tex:13, the table footnote at :19) and the Appendix caption (appendix_simulations.tex:157) stay as they are. They say only that the fit missed the 20-minute per-fit limit, which is still true. No edit.
- **Engineering items:**
  - five `nile_*` figures in `paper/figures/` are not included anywhere;
  - `applications/README.md` and `experiments/README.md` still say `spod_*` has no generator;
  - the README links to the SPod CSV, which only the public build (H-RW) creates.
