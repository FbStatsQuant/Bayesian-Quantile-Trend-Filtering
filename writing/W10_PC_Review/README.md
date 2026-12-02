# W-10: PC review round and audit fixes (2026-12-02)

On 2026-12-02 the Writing department moved to the project PC, after Owls went down. Each change below was ordered or approved by HQ. Every paper commit rebuilt `paper/main.pdf`: 53 pp, no errors, no undefined references, no overfull boxes.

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

**Checks that found no discrepancy.**
- Every prose number in §4 and Appendices C–E against its table, and the settings against Table C.6. Checked by hand from the `.tex` files.
- The Lean corrections C-01 to C-11 are in `appendix_theory.tex`.
- The statements of Theorems 1 and 2 match `theory/THEOREM_INDEX.md`.
- `writing/W09_Thm1_Guide` is still in step: Section 3 and Appendices A and B are unchanged since 9ed57f5.

## Open

- **W-04 #47, competitor provenance.** The interior competitor rows (ADMM and the two Onizuka samplers in Tables 1–2 and 10–11) are copied from the manuscript of 2026-10-02. The repo does not record their replication counts. According to Engineering, the September ADMM mask (55 to 100 kept per cell) does not reproduce the current values (`engineering/E14_Inner_Rerun/DATA_MATCH.md`). The paper gives no count for these rows.
- **Held by HQ:**
  - W-04 #26: one sentence linking the two σ conditionals;
  - W-04 #28: the data model is displayed twice;
  - W-04 #29: the title, keywords and table of contents.
- **Astra's number audit** (HQ adviser): its findings are routed through HQ.
- **T-11 (random λ)** stays out of the paper until a clean review round. Theory notes that the pre-review `prop:fg` sits uneasily with §3.4's remark on b₀; Theory will route it through HQ if R1 confirms it.
- **Optional, HQ's call.** Engineering can rerun the timed-out ADMM fit (about 20 or more minutes on 1 core) to bring τ = 0.05 to n = 100.
- **Engineering items:**
  - five `nile_*` figures in `paper/figures/` are not included anywhere;
  - `applications/README.md` and `experiments/README.md` still say `spod_*` has no generator;
  - the README links to the SPod CSV, which only the public build (H-RW) creates.
