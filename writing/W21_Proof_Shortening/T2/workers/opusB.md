# W21 / T2 worker opusB: shortened paper proof of Theorem 2

Deliverables: `T2/paper_proof.tex` (drop-in for `appendix_theory.tex` lines 643–866), `T2/PAPER_DIFF.md` (map, removals, companion edits, numbers, doubts), the builds in `~/lean-build/w21/T2/paper_new/` (and `paper_base_cp/`, `paper_new_cp/` for the page measurement). Nothing under `paper/` was edited; nothing committed.

## 1. Numbers, before → after

- Source lines 224 → 137; non-comment lines 204 → 127; non-blank non-comment 176 → 109.
- Words (comments stripped, `wc -w` style; reproduces the baseline's 2466): **2466 → 1713 (−30.5%)**; 1825 if the optional closing paragraph is kept.
- Lemmas/propositions 6 → 3.
- `main.aux`: `pf:sec:joint` p.51 → 51, `pf:sec:prior` p.58 → 56; total pages **78 → 76**.
- Subsection on its own pages (`\clearpage` copies): **≈ 6.3 → ≈ 4.2 pages** (old: 6 full pages + 13/45 lines; new: 4 full pages + 7/46 lines; `pdftotext -layout`, ±0.05 page).

## 2. What changed, step by step (full table in PAPER_DIFF.md §1)

- Intro: recalls of notation lines 30 and 88–93 removed; kept `J ≥ 2`, the Tonelli identification of `Π_j` with (post-random) at `(τ_j, σ_{0j})`, `0 < 𝒵_j < ∞` (now cited from Appendix `pf:sec:mix` at scale `σ_{0j}`), `pf:eq:joint`.
- Lemma `ev`: removed; its only use (`𝒵_j < ∞`) is stated in `pf:sec:mix`. Restorable verbatim.
- Lemma `tp` + Proposition `proper` + Lemma `cond` → one Lemma `pf:lem:tp` with (a) Tonelli identity + product density, (b) properness + (tp), (c) conditioning inequality, (d) measurability. Same proofs; the explicit product bound dropped (unused).
- Lemma `gap`: kept; one sentence merged.
- Lemma `sup`: setting paragraph folded into the statement; `pf:eq:sn` dropped; `n^pη_n → 0` weakened to `η_n → 0` (only use); dependence of `s_n`, `η_n` now justified in one line each.
- Proof, step 1: decrease `κ` to `κ̲/σ_{0l}` (support weaker, window larger), then the reduction as stated gives the rescaled problem with `(κ̲, σ_{0l}κ', B_1, n_1)`. Asides removed.
- Steps "Theorem 1 at each level" and "Expectation": Theorem 1 applied as stated at scale `σ_{0l}` with `κ̲/σ_{0l}`; `M^{(l)}`, `C^{(l)}`, the identification line and the rescaling chain removed; `pf:eq:MC` now reads `M = max M_(l)`, as in Section 3.4.
- Steps "Constants", "The constraint", "Transfer", "Conclusion": verbatim apart from label updates.
- Closing paragraph (old 866): removed as a separate, optional cut.

## 3. Tried and did not work

- A first build had one overfull hbox (6.4pt) at the dependence sentence of Lemma `sup` (a long tuple in math mode); rewritten as a list. The final build has no warning of any kind, the same as the base build.

## 4. Not done: different route

- None. The rescaled problem of level `l` is kept because Lemma `sup` is stated at scale 1.

## 5. Build

`latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex` in `~/lean-build/w21/T2/paper_new/` (fresh, aux files deleted first): exit 0, 76 pages; `main.log` has no LaTeX warning, no undefined or multiply defined reference, no overfull/underfull box (base build: none either). Diff to the base copy: only `sections/appendix_theory.tex`, lines 35, 101 and the replaced range.

## Deviations from the lead's plan, and points for the lead

1. **Extra companion edit, line 35** (notation, shared): it cites `Proposition~\ref{pf:prop:proper}`. Replace `(Appendix~\ref{pf:sec:mix} and Proposition~\ref{pf:prop:proper})` by `(Appendix~\ref{pf:sec:mix} and Lemma~\ref{pf:lem:tp}(d))`. Not covered by C3; T1 should be asked to leave line 35 alone too.
2. Two more facts of T1's range are now cited (both in T1's draft): the statement of Lemma `local`(a) that the bound → 0, and the dependence sentence after `pf:eq:M1`. Worth adding to C3.
3. Lemma `tp`(d) also states measurability of `Π_j(A∣y)` (as `Π^⊗(θ_j ∈ A ∣ y)`), because the expectation step needs it and old Proposition `proper`(b) stated it.
4. Doubt (PAPER_DIFF §6.1): `pf:sec:mix` words its claim for `G_n` "that does not depend on the data"; Lemma `tp`(a)–(c) fix `y` and allow any `G_n`. The argument of `pf:sec:mix` is pointwise in `y`, so the citation covers it, but if the reviewer objects, restoring Lemma `ev` settles it.
5. No error or gap found in the old proof.
