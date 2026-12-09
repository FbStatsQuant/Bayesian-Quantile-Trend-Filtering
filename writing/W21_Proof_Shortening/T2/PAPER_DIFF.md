# W21 / T2: map from the old "Proof of Theorem 2" to `paper_proof.tex`

Drafted by opusB; checked line by line by the T2 lead; checked by neonC (correct, same proof, same assumptions); revised by the lead with neonC's accepted points (rows marked "rev."); tightened in a second independent pass by neonE (adopted by the lead with one three-word Tonelli clarification in Lemma `tp`(a), rows marked "r2"); finalized after Astra review (`F1(b)` restoring `n^p η_n → 0`, `F2` explicit `\frac{\bar\Psi_j(\theta_j)}{\mathcal Z_j}`, `F5`–`F6` map and character-count fixes) and HQ's Opus CT paper check (items 5–6: adding `α_n = o(n)` alongside `α_n/log n → ∞` in Lemma `sup`, and `(at fixed y)` in the intro citation of Appendix `pf:sec:mix`).

Old text: `paper/sections/appendix_theory.tex`, lines 643 to 866, at commit `c3cee839` (the W18 text).
New text: `writing/W21_Proof_Shortening/T2/paper_proof.tex`, a drop-in replacement for exactly those lines (129 lines). Lines 630 to 642 (the W18 source comment) and 867 onward (from the blank line and the `%---` line above `\subsection{The truncated Gamma prior}`) stay as they are.

The theorem, its assumptions, and the constants displayed in Section 3.4 are unchanged: `M = max_j M_(j)`, `C = Σ_j (2C_(j) + c_(j))`, `c_(j) = (5/16)(σ_{0j}κ')^{1/r} + 64/(σ_{0j}f̲)²`, with `M_(j)`, `C_(j)` the constants of Theorem 1 at `τ_j`, scale `σ_{0j}`, with `κ̲/σ_{0j}` in place of `κ`. The chain of steps is the same: product conditioned on `𝒞` → separation of the true curves → sup-norm concentration of each single-level posterior → Theorem 1 at each level → constants and onset → the constraint holds with posterior mass ≥ 1/2 → transfer through the conditioning inequality → expectation → conclusion.

## 1. Old item → new item, and how the new text matches the old step

| Old (line) | New | How the new text matches the old step |
|---|---|---|
| `\subsection{Proof of Theorem~\ref{thm:joint}}\label{pf:sec:joint}` (643) | same | Verbatim. A first comment line `% W21 (T2): ...` is added above it. |
| Intro, first paragraph (645): `J ≥ 2` levels; recalls `r, m, ε_n², ℓ_n`, `θ*_j, V*_j, σ_{0j}, Θ, λ, G_n^⊗, 𝒞` | Intro, first sentence | `J ≥ 2` kept. The recalled symbols are all defined in the notation section ("Orders and rate", line 30; "Several quantile levels", lines 88 to 93), so the new text points there instead of repeating them. |
| Display of `Ψ_j` (646 to 648) | "the integrand `Ψ_j` of Section 3.4 depends on `y`" | The display is the one of Section 3.4 (`theory.tex` l.110 to 112), which notation line 90 already cites. The remark that it depends on `y` is kept (needed for Lemma `tp`(d)). |
| "Recall that" display of `Ψ̄_j`, `𝒵_j`, `Π_j` (649 to 652) | removed | Word for word the display of the notation section (line 91 to 92). |
| "By Tonelli's theorem, `Π_j` is the posterior (post-random) at `τ_j`, `σ_{0j}` … single-level posterior" (653) | Intro, second sentence | Same claim and same reason; the new text names what Tonelli does: `∫_A Ψ̄_j dθ` and `𝒵_j` are the two integrals of (post-random) with the order of integration exchanged. |
| "`Π^⊗` is the product … a probability measure" (653) | removed / Lemma `tp`(a) | `Π^⊗` is defined in notation line 93. That it is a probability measure with the product density is now the first claim of Lemma `tp`(a), proved there. |
| `pf:eq:joint` with `𝒵_𝒞` (654 to 659) | same | Verbatim. |
| "For Borel `B` we write `Π_𝒞(B∣y)` … this is (joint-post)" (660) | Intro, final sentence (r2) | Same claim with tightened wording ("Its `Θ`-marginal, written `Π_𝒞(B∣y)` for Borel `B ⊂ (ℝⁿ)^J`, is (joint-post)"). |
| "Lemma `tp` and Proposition `proper` show that `𝒵_j` and `𝒵_𝒞` are positive and finite" (660) | Intro, third sentence (`𝒵_j`); Lemma `tp`(b) (`𝒵_𝒞`) | `0 < 𝒵_j < ∞`: old proof got it from Lemma `ev` and Tonelli; new text cites Appendix `pf:sec:mix`, which states, from the same bound (`pf:eq:uniform-proper`) and the reduction, that the denominator of (post-random) is in `(0,∞)` at every fixed scale for every probability distribution on `(0,∞)` that does not depend on the data. Rev. + HQ check item 6: the new text states that `pf:eq:uniform-proper` holds for each `y` uniformly in `λ > 0` and adds `(at fixed y)` so the citation matches `pf:sec:mix` exactly (at fixed `y`, `G_n` does not depend on the data). `𝒵_𝒞`: same proof as before, now in Lemma `tp`(b). |
| Comment "W18, HQ ruling (Felipe): the four-step overview was cut here" (662) | removed | A comment about earlier text; no content. |
| Sentence introducing Lemma `ev` (664) | removed | Goes with the lemma. |
| **Lemma `ev`** (`pf:lem:ev`, 666 to 682): `0 < ∫Ψ_j(θ,λ)dθ ≤ C_{ev,j} = 2^m j_n r! V_r (σ_{0j}/a_j)^r` | removed; replaced by the citation of Appendix `pf:sec:mix` in the intro | The lemma restates (`pf:eq:uniform-proper`) at scale `σ_{0j}`. Its only uses were `𝒵_j ≤ C_{ev,j}` in old Lemma `tp`(a) and the explicit product in Proposition `proper`(a); only `0 < 𝒵_j < ∞` is used afterwards, and Appendix `pf:sec:mix` states exactly that (grep over `paper/`: `C_{{\rm ev},j}` and `pf:lem:ev` occur only in lines 666 to 732 and in notation line 101). **The lemma can be put back word for word** if the explicit bound is wanted (then restore old line 707's "`∈ (0, C_{ev,j}]`" and old Proposition `proper`(a)'s product). |
| **Lemma `tp`**, statement preamble (685 to 686) | Lemma `tp`, preamble | Same hypotheses (`n > r`, `G_n` a probability distribution on `(0,∞)`, product prior), plus the positive scales and "atoms are allowed, no moment of `G_n`", moved from Proposition `proper`. "Fix `y`" now reads "In (a) to (c), `y` is fixed", because (d) varies `y`. |
| Lemma `tp`(a) (689): `Ψ̄_j` Borel, positive; `0 < 𝒵_j ≤ C_{ev,j}`; `Π_j` has density `Ψ̄_j/𝒵_j` | proof of Lemma `tp`(a), first sentence | Same argument (continuity and positivity of `Ψ_j`, Tonelli, `G_n` a probability measure); the bound `≤ C_{ev,j}` is replaced by `𝒵_j < ∞` from the intro. "Finite almost everywhere" kept. |
| Lemma `tp`(b), `pf:eq:tonelli` (690 to 697) and its proof (708 to 712) | Lemma `tp`(a), `pf:eq:tonelli` and its proof | Display verbatim. Proof: same two steps (Tonelli to integrate over `λ` first; product measure × product integrand gives `∏ Ψ̄_j(θ_j)` in `[0,∞]`; product of densities is the density of `Π^⊗`). The second equality is now justified before the first, in one sentence each. Rev.: the proof of the first equality now says that `𝒞` is closed (so the integrand is Borel), and (b) says `0 < Π^⊗(𝒞∣y) ≤ 1`; both were implicit in the old text. |
| Lemma `tp`(c), `pf:eq:tp` (698 to 701) and its proof (713) | Lemma `tp`(b), `pf:eq:tp` | Same: the open box `∏_j (j, j+1)^n` inside `𝒞` gives `Π^⊗(𝒞∣y) > 0` (r2: compact notation for `∏_j {j < θ_ij < j+1}`); `B = (ℝⁿ)^J` in (tonelli) gives `𝒵_𝒞 = {∏𝒵_j}Π^⊗(𝒞∣y) ∈ (0,∞)`; division gives (tp). |
| Sentence after Lemma `tp` (703): product conditioned on `𝒞`; independence used in the first equality; neither (Λ1) nor the support condition | same, without its first half (rev.) | The remark on what is used is kept. "Thus the posterior of `Θ` … is the product of the `J` single-level posteriors, conditioned on `𝒞`" is removed: it restates `pf:eq:tp` in words, and the lemma's title and Section 3.4 (l.116) say it. |
| **Proposition `proper`** (`pf:prop:proper`, 716 to 734), (a): `0 < 𝒵_𝒞 ≤ ∏𝒵_j ≤ ∏C_{ev,j} = …< ∞`, joint posterior proper | Lemma `tp`(b) | Properness is the statement `𝒵_𝒞 ∈ (0,∞)` of Lemma `tp`(b) with "so (joint) is a probability measure: the joint posterior is proper". The explicit product bound is dropped (used nowhere; see Lemma `ev`). |
| Proposition `proper`(b): `y ↦ Π_j(A∣y)`, `Π^⊗(B∣y)`, `Π_𝒞(B∣y)` Borel, and its proof (733) | Lemma `tp`(d) and its proof | Same Tonelli argument: `(y,θ,λ) ↦ Ψ_j` continuous and `G_n` free of `y` ⇒ `(y,θ) ↦ Ψ̄_j` Borel ⇒ `y ↦ ∫_B ∏Ψ̄_j` Borel, and `∏𝒵_j ∈ (0,∞)`; divide; `𝒞` closed and (tp) give `Π_𝒞`. The measurability of `Π_j(A∣y)` is now read off as `Π^⊗({θ_j ∈ A}∣y)` instead of a separate ratio `∫_A Ψ̄_j / 𝒵_j`; it is the same Tonelli fact applied to the cylinder set. |
| Proposition `proper`, last sentence: neither (Λ1) nor the support condition | Lemma `tp`, closing sentence | Kept once for the whole lemma. |
| **Lemma `cond`** (`pf:lem:cond`, 736 to 748) | Lemma `tp`(c) | Same inequality and the same one-line proof from (tp) and `Π^⊗({θ_j∈A}∩𝒞) ≤ Π^⊗(θ_j∈A) = Π_j(A)`. "with `Π^⊗(𝒞∣y) > 0`" is in (b). |
| **Lemma `gap`** (`pf:lem:gap`, 750 to 763) | same label | Statement verbatim. Proof: verbatim except that "Also `F(θ*_{i,j+1}) ≥ τ_{j+1} > τ_j`. Since `F` is nondecreasing, `d > 0`" is one sentence. Comment shortened to one line. |
| Paragraph before Lemma `sup` (765): the setting of Appendix `pf:sec:main` and where `ρ_n, T_n, K_n, α_n, C_I, C_1', B_2, C_D, x, d_n, Ω_E, Ω_G, n_D, n_L` come from | first sentence of Lemma `sup` (r2) | Same setting, stated inside the lemma as "Under the hypotheses of Theorem `thm:contraction` at `σ_0 = 1`, with the notation of Appendices `pf:sec:notation` and `pf:sec:main`"; every hypothesis is in Theorem 1 and every symbol (`C_I, Ω_E, Ω_G, n_D, n_L, C_1', B_2, C_D, d_n, 𝒜_n, x`, etc.) is listed in `pf:sec:notation` (ll. 96–100) and `pf:sec:main`. |
| **Lemma `sup`** (`pf:lem:sup`, 770 to 785): `s_n`, `η_n`, `c_sup`, `n_sup`, the probability bound, `pf:eq:sup` | same | Verbatim. |
| Lemma `sup`: "`s_n → 0`, and `n^p η_n → 0` for every `p > 0`" | "`s_n → 0` and `n^p η_n → 0` for every `p > 0`" (post-Astra + HQ check item 5) | Preserved in full strength (restored after Astra F1(b) and HQ check item 5; needs neither `pf:eq:sn` nor `C_{ev,j}`). |
| `pf:eq:sn`, the explicit formula of `s_n` (781 to 783) | removed | Its only uses: "`s_n` depends only on `(κ, r)`" and "the sequence `s_n` of (sn) with `κ̲`" in the step on the sup norm. The dependence now follows from the definition, as the proof says (`C_I`, `ρ_n` depend only on `r`; `T_n = (4/κ)√n`). |
| Lemma `sup`: dependence of `s_n` and `η_n` | same, plus `n_sup` (rev.) | Kept. Now each has a one-line reason in the proof (old: `s_n` via (sn); `η_n` stated without a reason). Rev.: the statement also says what `n_sup` depends on and that none of the three depends on `τ`; the old conclusion step used this without stating it. The reason is one clause: the definition of `n_sup`, with `n_D = n_D(κ, r)` and `n_L = n_L(κ, r, L, f̲, f̄, V̄)` from the statements of Lemmas `den` and `local`. |
| Proof of Lemma `sup`, first inequality (788) | Lemma `sup` proof, first two sentences (r2) | Same argument with tightened wording (`mathcal A_n` is already defined in `pf:sec:main`). |
| "The posterior bound" (790 to 793) | same | Same argument (the conditions defining `n_sup` are those of (eo), (den), (out); support condition only in (out); (mix) and `x ≤ 4C_1'n^{1/(2r)}`). The middle term of the displayed chain, which is the right side of (out), is not written again. Rev.: the chain is set in the line, not displayed, and the remark that (den) does not need the support condition is dropped (the lemma assumes the condition, so no step uses the remark). |
| "Probability" (795) | second paragraph of Lemma `sup` proof (r2) | Same calculation, with strict inequality `2/(2r+1) > 1/(2r)` and explicit summation giving `pr{(Ω_E ∩ Ω_G)^c} ≤ c_sup n^{-1/(2r)}`. |
| "Limits" (797) | third paragraph of Lemma `sup` proof (r2 + post-Astra + HQ item 5) | `s_n → 0`: old cited the proof of Lemma `local`(a) and derived (sn); new cites Lemma `local`(a), whose statement says the bound tends to 0. `n^p η_n → 0`: the same facts (`1/(2r) < 2/(2r+1) < 1`, exponent `o(α_n)` and `o(n)`, `α_n/log n → ∞`, `α_n = o(n)`, `√nρ_n/α_n = 4/(f̲√nρ_n) → 0`, `√nρ_n ≤ n`; `α_n/log n → ∞` restored after Astra F1(b) and `α_n = o(n)` added per HQ check item 5). |
| Comment block before the proof (800 to 805) | 4 comment lines | Same provenance (T32 Theorem J, Corollary R constants, T33 FIX-1), with the T32→paper names updated to the new constants. |
| **Step "rescaled problems and a common constant"** (807 to 815) | same step | Same two facts, in the order "decrease `κ`, then rescale" instead of "rescale, then decrease `σ_{0l}κ` to `κ̲`": (i) `κ̲/σ_{0l} ≤ κ ≤ κ'`, so the support condition with `κ̲/σ_{0l}` is weaker and the window of (Λ1) is larger (old: the same two inequalities checked for `G'_{n,l}` after rescaling, including the displayed mass bound); (ii) the reduction of `pf:sec:reduction`, as stated there, then gives the rescaled problem with prior constants `(κ̲, σ_{0l}κ', B_1, n_1)` and data constants `(L/σ_{0l}, σ_{0l}f̲, σ_{0l}f̄, V̄/σ_{0l})`; (Λ0) for the rescaled prior is part of that statement. The name `G'_{n,l}` is dropped. Dropped asides: independence of the rescaled penalties (not used: Lemma `sup` and Theorem 1 are single-level, and the product structure is used only in Lemma `tp`); the equal-scale and unequal-scale remarks (Section 3.4 already makes the equal-scale remark; no step uses either). |
| **Step "the supremum norm at each level"** (817 to 824), `c_(l)`, `pf:eq:sup-l` | same step (r2) | Same argument with tightened wording: `s_n` with `κ̲` for `κ` (without citing removed `pf:eq:sn`), constants taken directly from Step 1, and the scaling equivalence `‖θ − θ*_l‖_∞ = σ_{0l}‖θ/σ_{0l} − θ*_l/σ_{0l}‖_∞` folded into the sentence leading into `pf:eq:sup-l`. |
| **Step "Theorem 1 at each level"** (826) | same step (r2) | Old: Theorem 1 at `σ_0 = 1` for the rescaled problem gives `M^{(l)}, C^{(l)}, n_0^{(l)}`; old line 832 then identifies `M_(l) = max{σ_{0l},σ_{0l}²}M^{(l)}`, `C_(l) = C^{(l)}` "by the reduction"; the expectation step repeats the reduction (`Δ_n²(σv) ≤ max{σ,σ²}Δ_n²(v)`). New: Theorem 1 as stated, at `τ_l` and scale `σ_{0l}` with `κ̲/σ_{0l}` in place of `κ` (allowed by step 1); it gives `M_(l)`, `C_(l)` (by definition those of Section 3.4) and `n_0^{(l)}` (r2 drops the 15-word aside referring to the internal proof of Theorem 1 and consolidates the constant-dependence statement into Conclusion). Rev.: the bound of Theorem 1 is not displayed here; it is used, with its reference, in the expectation step. |
| **Step "Constants"** (828 to 837), `pf:eq:MC` | same (r2) | `pf:eq:MC`: `M = max_l max{σ_{0l},σ_{0l}²}M^{(l)}` → `M = max_l M_(l)`, equal by old line 832; `C` verbatim. R2 moves `Ω_sup = ⋂_l Ω_{sup,l}` out of `pf:eq:MC` to immediately after `n ≥ n_0` and the law of `y` are fixed (since `Ω_{sup,l}` is only defined for `n ≥ n_{sup,l}`). |
| Old line 832: identification of `M_(l)`, `C_(l)` and the note that `M_(l)`, `C_(l)`, `c_(l)` are not `M_1`, `C_1`, `c_1` | removed | The identification is now the definition (previous row). The note is notational; Section 3.4 defines `M_(j)`, `C_(j)`, `c_(j)`, and no step needs it. |
| `pf:eq:n0` and existence of `n_0`; union bound for `Ω_sup^c` (833 to 837) | same (r2) | Same display, existence proof, and union bound with tightened wording; the clause that the union bound needs no independence between events is dropped, and `Ω_sup = ⋂_l Ω_{sup,l}` is placed right after fixing `n ≥ n_0` and the law of `y`. |
| **Step "The constraint"**, `pf:eq:Cc` (839 to 846) | same (r2) | Same argument and display with tightened wording; explicitly cites both `pf:eq:sup-l` and `pf:eq:n0` for `pf:eq:Cc`. |
| **Step "Transfer"** (848 to 852) | same (r2) | Same argument and display with tightened wording, citing Lemma `tp`(c) in place of Lemma `cond`. |
| **Step "Expectation"** (854 to 861) | same (r2) | Same argument with tightened wording. Measurability cites Lemma `tp`(d) in place of Proposition `proper`(b). The hand-made rescaling chain (854 to 858) is replaced by applying Theorem 1 at level `j` (as set up in Step 3), using `M ≥ M_(j)` (so `A_j ⊂ {Δ_n²(θ−θ*_j) > M_(j)ε_n²}` implicitly) and `n ≥ n_0^{(j)}`. Final display matches with `C_(j)` for `C^{(j)}`. |
| **Step "Conclusion"** (863) | same, shorter (rev.) | The same five claims, each once: `U` is the event that the maximum exceeds `Mε_n²`; the exponents; what `M` and `C` depend on, and not on the levels (from (MC), Theorem 1 and Lemma `sup`); the levels enter `n_0` only through `g_0`, because `s_n`, `η_{n,l}`, `n_{sup,l}`, `n_0^{(l)}` depend only on the constants and `n_1`; uniformity over the class, because none of `M`, `C`, `n_0` depends on the law of `y` beyond `(L, f̲, f̄, V̄)`. |
| **Closing paragraph** (866) comparing the constants, with its trailing `%` comment (W18, `J = 1`) | removed (**optional cut**, see §2) | It repeats Section 3.4, lines 131 to 139 (`M` the largest `M_(j)`, `C` twice the sum plus the sum of `c_(j)`, equal scales, the factor 2, the spacing through `g_0`). |

## 2. What was removed, and why

1. **Lemma `ev`** (`pf:lem:ev`) and the sentence introducing it: the finiteness it gives is stated in Appendix `pf:sec:mix` at every scale; the explicit constant `C_{ev,j}` is used nowhere else. Can be restored verbatim.
2. **The explicit product bound** in Proposition `proper`(a): used nowhere.
3. **Proposition `proper`** and **Lemma `cond`** as separate results: merged into Lemma `tp` as parts (b), (d) and (c), with the same statements and proofs except for the unused explicit product bound `≤ ∏ C_{ev,j}` of Proposition `proper`(a). Labels `pf:prop:proper`, `pf:lem:cond` go.
4. **Repeated notation** in the introduction: the display of `Ψ_j` (Section 3.4) and the display of `Ψ̄_j`, `𝒵_j`, `Π_j` (notation section), and the recalls of `r, m, ε_n², ℓ_n, θ*_j, V*_j, σ_{0j}, Θ, λ, G_n^⊗, 𝒞, Π^⊗`.
5. **`pf:eq:sn`** (explicit formula of `s_n`): only "depends only on `(κ, r)`" is used, which follows from the definitions.
6. *(`n^p η_n → 0` for every `p > 0`, along with `α_n/log n → ∞` and `α_n = o(n)`, was temporarily shortened to `η_n → 0` in rounds 1–2 and restored in full after Astra F1(b) and HQ check item 5.)*
7. **The term-by-term check of (Λ0), the support condition and (Λ1) for `G'_{n,l}`**, the name `G'_{n,l}`, and three asides (independence of the rescaled penalties; equal and unequal scales).
8. **`M^{(l)}`, `C^{(l)}`**, the identification sentence and the note on `M_1`, `C_1`, `c_1` (old line 832), and the rescaling chain in the expectation step: replaced by Theorem 1 at scale `σ_{0l}`, whose proof is that rescaling.
9. **Closing paragraph** (old line 866) and its `%` comment. **Optional and separable**: it can be put back word for word after `\end{proof}`, with no other change (its references `pf:eq:MC`, `pf:eq:n0`, `Ω_sup,l` all survive; it uses `M_(l)`, `C_(l)`, `c_(l)`, which the new text defines). If Writing wants it back, it costs 112 words.
10. Comments: the W18 "HQ ruling" comment (old 662) and the long provenance blocks, cut to one or two lines per lemma and four for the proof.

## 3. Companion edits outside lines 643 to 866 (needed for adoption)

Both are in the shared notation section (`pf:sec:notation`). Both are applied by `T2/tools/splice_paper.py` in the build copies `~/lean-build/w21/T2/paper_new/` and `paper_new_cp/` (made by `bash T2/tools/build_paper.sh`), which have no undefined reference.

**(A) Line 101** (agreed with T1 in `COORDINATION.md`, C3). Replace the whole line

```latex
\item[Proof of Theorem~\ref{thm:joint}.] $C_{{\rm ev},j}$ (Lemma~\ref{pf:lem:ev}); $g_0$, a lower bound on the separation (Lemma~\ref{pf:lem:gap}); $s_n$, $\eta_n$, $c_{\sup}$, and $n_{\sup}$ (Lemma~\ref{pf:lem:sup}); $\underline\kappa$ (Section~\ref{sec:joint-result}); and, for the rescaled problem of level $l$, the prior $G_{n,l}'$, the constants $M^{(l)}$, $C^{(l)}$, and $c_{(l)}$, the sequence $\eta_{n,l}$, the thresholds $n_0^{(l)}$ and $n_{\sup,l}$, and the event $\Omega_{\sup,l}$ (proof of the theorem).
```

by

```latex
\item[Proof of Theorem~\ref{thm:joint}.] $g_0$, a lower bound on the separation (Lemma~\ref{pf:lem:gap}); $s_n$, $\eta_n$, $c_{\sup}$, and $n_{\sup}$ (Lemma~\ref{pf:lem:sup}); $\underline\kappa$ and the constants $M_{(l)}$ and $C_{(l)}$ of level $l$ (Section~\ref{sec:joint-result}); and, for level $l$, the constant $c_{(l)}$, the sequence $\eta_{n,l}$, the thresholds $n_0^{(l)}$ and $n_{\sup,l}$, and the event $\Omega_{\sup,l}$ (proof of the theorem).
```

**(B) Line 35** (agreed with T1 in `COORDINATION.md`, C5). Line 35 cites `Proposition~\ref{pf:prop:proper}`, which goes. In line 35 replace

```latex
(Appendix~\ref{pf:sec:mix} and Proposition~\ref{pf:prop:proper})
```

by

```latex
(Appendix~\ref{pf:sec:mix} and Lemma~\ref{pf:lem:tp}(d))
```

Nothing else on the line changes. Without this edit the build has an undefined reference.

**Checked and unchanged:**
- Line 93 ("Appendix `pf:sec:joint` shows that `Π_j(·∣y)` is the posterior (post-random) at the level `τ_j` and the scale `σ_{0j}`" … "`pf:eq:joint` writes it as a measure in `(Θ, λ)`, with the normalizing constant `𝒵_𝒞`"): still true; the intro of the new text shows the first claim, and `pf:eq:joint` is kept.
- Line 60 ("In Appendix `pf:sec:joint`, Lemma `pf:lem:sup` is applied at level `l` with `(κ̲, σ_{0l}κ')` in place of `(κ, κ')`"): still true.
- Line 103 ("The proof of Theorem 2 uses the events `Ω_sup,l` and their intersection `Ω_sup`"): still true.
- `theory.tex` l.116 ("It is the product of the `J` single-level posteriors, conditioned on `𝒞` (Appendix `pf:sec:joint`)") and l.142 (the three-step sketch): still true.
- Grep over all of `paper/` for `pf:lem:ev`, `pf:prop:proper`, `pf:lem:cond`, `pf:eq:sn`, `C_{{\rm ev}`, `G_{n,l}'`, `M^{(l)}`, `C^{(l)}`: outside lines 643 to 866, only lines 35 and 101.

## 4. What the new text needs from T1's range (for C3)

Beyond the C3 table, which the new text still uses item by item, the new text relies on two more facts of T1's range (both in T1's round-2 draft `T1/paper_proof.tex` and the integrated `paper/sections/appendix_theory.tex` at `43b20095`):
- the statement of Lemma `pf:lem:local`(a) says that `C_I{ρ_n + (ρ_n^{2r−2}T_n)^{1/(2r−1)}} → 0` (T1 round-2 draft l.255; integrated `appendix_theory.tex` l.355); the old text cited the proof of (a) instead;
- the sentence after `pf:eq:M1` that gives the dependence of `C_1'`, `B_2` and `C_D` (T1 round-2 draft l.336; integrated `appendix_theory.tex` l.436); it justifies the dependence of `η_n`.

## 5. Numbers (final text, post-Astra + HQ check items 5–6, 2026-12-09)

| Measure | Old (643–866) | Round 1 | Round 2 (pre-Astra) | Final (`paper_proof.tex`) |
|---|---|---|---|---|
| Source lines | 224 | 131 | 129 | 129 |
| Lines that are not `%` comments | 204 | 121 | 119 | 119 |
| Words, comments stripped | 2466 | 1649 (−33.1%) | 1252 (−49.2%) | 1263 (−48.8%) |
| Characters, comments stripped (incl. 1 LF per non-comment line) | 24979 | — | 14202 (−43.1%) | 14311 (−42.7%) |
| Characters, comments stripped (excl. LFs) | 24775 | — | 14083 (−43.2%) | 14192 (−42.7%) |
| Lemmas and propositions | 6 | 3 (`tp`, `gap`, `sup`) | 3 (`tp`, `gap`, `sup`) | 3 (`tp`, `gap`, `sup`) |
| `pf:sec:joint` / `pf:sec:prior` start (page, `main.aux`) | 51 / 58 | 51 / 55 | 51 / 55 | 51 / 55 |
| Total pages (T2 alone on baseline `c3cee839`) | 78 | 76 | 75 | 75 |
| Length of the subsection, on its own pages (`--clearpage`) | 6 full pages and 14 text lines (~6.3 pages) | 4 full pages (~4.0 pages) | 3 full pages and 29 text lines (~3.5 pages) | 3 full pages and 39 text lines (~3.6 pages) |

Counting: words are whitespace-separated tokens after deleting `%`-comment lines and trailing text after an unescaped `%`; character counts are reported both including and excluding the single LF on each non-comment line (matching `BASELINE.md`'s 24,979 which includes LFs). Pages: `bash T2/tools/build_paper.sh` makes two copies of `paper/` outside the repository (using the baseline `c3cee839` `appendix_theory.tex`), puts the new text and the two companion edits in, and builds them with `latexmk -pdf -halt-on-error`: `paper_new` (the paper as it would be) and `paper_new_cp` (with a `\clearpage` before this subsection and before the next). Both builds end with exit code 0, no undefined or multiply defined reference and no warning line. Progression: baseline 2,466 words (~6.3 pp.) → opusB 1,713 words (~4.2 pp.) → round 1 after neonC 1,649 words (~4.0 pp.) → round 2 after neonE 1,252 words (~3.5 pp.) → final post-Astra + HQ check 1,263 words (~3.6 pp.).

## 6. Doubts

1. **Appendix `pf:sec:mix` and data-independence.** `pf:sec:mix` states `0 < ∫G_n N_λ(ℝⁿ) < ∞` "for every probability distribution `G_n` on `(0,∞)` that does not depend on the data", "for every `y`". Lemma `tp` (a) to (c) fix `y` and let `G_n` be any probability distribution. **Resolved (lead, after neonC and HQ check item 6):** the text states that `pf:eq:uniform-proper` holds for each `y` uniformly in `λ > 0` and adds `(at fixed y)` so the citation matches `pf:sec:mix` directly.
2. **Order of "decrease `κ`" and "rescale"** in the first step. The facts are the same monotonicity of the support condition and of the window in `κ`, applied before the rescaling instead of after it. I read this as the same step; it is the plan's choice.
3. **Theorem 1 at scale `σ_{0l}` instead of at scale 1 plus a hand-made rescaling.** The old text itself says (old line 832) that the two give the same constants, and Section 3.4 defines `M_(j)`, `C_(j)` this way; the Theorem 1 step and the expectation step now use the statement of Theorem 1 directly. I see no loss of rigor.
4. No error or gap found in the old proof.
