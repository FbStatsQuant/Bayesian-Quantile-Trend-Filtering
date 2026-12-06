# T33 review R-T2: Theorem 2 (`thm:joint`, joint quantile levels without crossing)

- **Paper version reviewed:** commit `cd4a9e9`, read only through `git show cd4a9e9:paper/sections/<file>`. Every line number below is a line number at `cd4a9e9`.
- **Files:** `theory.tex` §3.4 (l.103–146), `appendix_theory.tex` A.12 (l.643–866), and the parts of A.1–A.11 that A.12 invokes. `methodology.tex` l.17–29 and l.185–202 were read for `eq:prior_theta`, `eq:hyperpriors`, `eq:joint_order` and `eq:joint_target`.
- **Reference only:** `theory/T32_Joint_Random_Lambda_Proof/FINAL.tex` (Theorem J and Corollary R). No earlier review, council, judge or check file was opened.
- **No interpreter was run.** All checks are by hand.

## Verdict

**Theorem 2 is correct as stated and proved.** I re-derived every step of A.12 and of the statement, the constants paragraph, the J = 1 sentence and the Scope remark, and found no ERROR and no GAP. The findings are four PRECISION items and six NITs. None of them changes the statement, the constants or the proof; all are wording or notation.

| Class | Count |
|---|---|
| ERROR | 0 |
| GAP | 0 |
| PRECISION | 4 |
| NIT | 6 |

## 1. What was re-derived, and the result

### 1.1 Statement and setting (`theory.tex` l.103–129)

| Item | Result |
|---|---|
| `eq:joint-post` is the Θ-marginal of `eq:joint_target` at fixed scales with λ_j ∼ G_n | Holds. Integrating out z_j returns the asymmetric Laplace factor, whose constant and the inverse-gamma factor cancel at fixed σ_j; the factor λ_j^m is that of `eq:prior_theta`. |
| Properness for every n > k+1 and every probability law G_n (l.116) | Holds: Proposition `pf:prop:proper`(a). |
| "Product of the J single-level posteriors, conditioned on C" (l.116) | Holds: Lemma `pf:lem:tp`(c), `pf:eq:tp`. |
| Hypotheses of the theorem are exactly those the proof uses | Holds. A and B at every level and V*_j ≤ V̄ feed Theorem 1 and Lemma `pf:lem:sup` level by level; B alone feeds the separation; the product form of G_n^⊗ feeds `pf:eq:tonelli`; fixed J and fixed levels feed g_0 > 0 and the union bounds. No hypothesis is unused and none is missing. |
| Conclusion proved is the conclusion stated | Holds: U of l.848 is the event {max_j Δ_n²(θ_j − θ*_j) > M ε_n²}, and ε_n² = n^{−(2k+1)/(2k+2)}, 1/(2r) = 1/(2k+2). |
| Dependence clause (l.128) | Holds. M and C are free of the levels; n_0 depends on the levels only through g_0, hence only through min_j(τ_{j+1} − τ_j). See 1.4. |

### 1.2 Constants paragraph, J = 1 sentence, Scope remark (l.131–146)

| Item | Result |
|---|---|
| M = max_j M_j, C = Σ_j(2C_j + c_j), c_j = (5/16)(σ_{0j}κ')^{1/(k+1)} + 64/(σ_{0j}f)² | Matches `pf:eq:MC` and Lemma `pf:lem:sup` at the rescaled constants (σ_{0j}κ', σ_{0j}f). Re-derived: P(Ω_E^c) ≤ 5/(4x) with x ≥ 4κ'^{−1/r}n^{1/(2r)}, and P(Ω_G^c) ≤ 64/(f²nρ_n²) with nρ_n² = n^{2/(2r+1)} log n ≥ n^{1/(2r)} for n ≥ 2r+2. |
| "with κ̲/σ_{0j} in place of κ" | Consistent with the proof: Theorem 1 at scale σ_{0j} with (κ̲/σ_{0j}, κ') reduces (A.3) to the unit-scale problem with (κ̲, σ_{0j}κ'), which is the one A.12 uses; M_j = max{σ_{0j}, σ_{0j}²}M^{(j)}, C_j = C^{(j)}. |
| "The conditions on G_n remain true when κ is decreased" (l.139) | Holds: the support condition weakens, κ' ≥ κ is kept, and the window of (Λ1) grows. |
| Equal scales give κ̲/σ_0 = κ | Holds. |
| J = 1 sentence (l.140) | Holds: C is the whole space, `eq:joint-post` is `eq:post-random`, and Theorem 1 applies. |
| Scope: shared penalty not covered | Correct reason: ∫∏_j w_j(θ_j, λ) G_n(dλ) is not a product in Θ. |
| Scope: "for the default k = 2 it is of order n^{−13/70}, up to a logarithmic factor" | Holds. At r = 3 the two terms of `pf:eq:sn` are n^{−5/14}(log n)^{1/2} and (4/κ̲)^{1/5} n^{−13/70}(log n)^{2/5}; the second dominates. |
| l.137: curves at least min{L, (τ_{j+1} − τ_j)/f̄} apart | Holds: Lemma `pf:lem:gap`. |

### 1.3 Appendix A.12, step by step

| Step (line) | Result |
|---|---|
| Lemma `pf:lem:ev` (l.668) | Holds. λ^m e^{−λ‖u‖₁}du = 2^m dQ_λ(u); Σ_iρ_{τ_j}(y_i − θ_i) ≥ a_j‖c − Nᵀ(y − Su)‖₂; ∫e^{−γ‖c‖₂}dc = r!V_rγ^{−r} at γ = a_j/σ_{0j}. |
| Lemma `pf:lem:tp` (l.685) | Holds. w̄_j takes values in (0, ∞] and is finite a.e.; the product identity is in [0, ∞] with no 0·∞ case because every factor is positive; the open box ∏_j{j < θ_{ij} < j+1} lies in C and has positive Π^⊗-mass. |
| Proposition `pf:prop:proper` (l.717) | Holds. C is closed, hence Borel; all three maps are ratios of Borel functions with a positive finite denominator. |
| Lemma `pf:lem:cond` (l.739) | Holds. |
| Lemma `pf:lem:gap` (l.753) | Holds. Uses only B at the lower level τ_j and F(θ*_{i,j+1}) ≥ τ_{j+1}. |
| Lemma `pf:lem:sup` (l.770) | Holds. Inclusion from Lemma `pf:lem:local`(a); posterior bound from `pf:eq:mix`, `pf:eq:den`, `pf:eq:out` and x ≤ 4C_1'n^{1/(2r)}; exponent of ρ_n^{2r−2}T_n re-derived as −(4r² − 8r + 1)/(2(2r+1)); n^pη_n → 0 because n^{1/(2r)} = o(α_n), α_n = o(n) and α_n/log n → ∞. |
| Rescaled problems and κ̲ (l.807–815) | Holds. G'_{n,l} satisfies (Λ0), the support condition at κ̲ and (Λ1) with (σ_{0l}κ', B_1, n_1); σ_{0l}κ' ≥ κ̲. |
| Sup norm at each level (l.817–824) | Holds. s_n is the same at every level because it depends only on (κ̲, r). |
| Theorem 1 at each level (l.826) | Holds. The four ways in which τ enters the proof of Theorem 1 are complete; I found no fifth. |
| Constants and n_0 (l.828–837) | Holds. n_0 is defined before the law of y is fixed and depends on no law. |
| Constraint (l.839–846) | Holds. θ_{i,j+1} − θ_{ij} ≥ g_0 − σ_{0,j+1}s_n − σ_{0j}s_n ≥ 0, so C^c ⊂ ∪_l{‖θ_l − θ*_l‖_∞ > σ_{0l}s_n} and Π^⊗(C | y) ≥ 1/2 on Ω. |
| Transfer and expectation (l.848–861) | Holds. Δ_n²(σv) ≤ max{σ, σ²}Δ_n²(v) re-derived termwise; E Π_C(U | y) ≤ P(Ω^c) + 2Σ_j E Π_j(A_j | y). |
| Conclusion (l.863) and comparison (l.866) | Holds. |

### 1.4 Theorem 1 ingredients invoked by A.12

| Ingredient | Invoked at | Hypotheses at the point of use | Used in a stated form? |
|---|---|---|---|
| Reduction A.3 (l.131) | l.807, l.832, l.858 | Any σ_0 > 0 and any level; rescaled A, B constants (L/σ, σf, σf̄) and V̄/σ re-derived. | Yes. |
| Lemma `pf:lem:coord`(b), `pf:eq:uniform-proper` | Lemma `pf:lem:ev` | n > r only. | Yes. |
| `pf:eq:mix` | Lemma `pf:lem:sup` | σ_0 = 1, (Λ0). | Yes. |
| `pf:eq:eo` (Lemma `pf:lem:bias`(b)) | Lemma `pf:lem:sup` | n ≥ 2r+2 and r^r ≤ κ'n^{r−1/2} ≤ (n/2)^r, both in n_sup; V* ≤ V̄. | Yes. |
| Lemma `pf:lem:den`, `pf:eq:window`, `pf:eq:den` | Lemma `pf:lem:sup` | A, B, (Λ0); n e_o² ≥ 1 from n ≥ κ'²; q = κ'/κ ≥ 1; n ≥ n_D; n ≥ n_1 for the window. At level l: q = σ_{0l}κ'/κ̲ ≥ 1 and W = [κ̲, σ_{0l}κ']n^{r−1/2}. | Yes (a display inside the proof of Theorem 1, with its conditions; all are in n_sup). |
| Lemma `pf:lem:interp` via Lemma `pf:lem:local`(a) | Lemma `pf:lem:sup`, first inequality | None beyond n > r. Proof re-derived in full. | Yes. |
| Lemma `pf:lem:local`(b), `pf:eq:out` | Lemma `pf:lem:sup` | A, B, V* ≤ V̄, n ≥ n_L, and λ ≥ ℓ_n for G_n-a.e. λ (support condition at κ̲). Proof of the lemma re-derived in full (rays, masses of A_1 and A_2, the Gamma moment generating function), with Lemmas `pf:lem:width` and `pf:lem:conc`. | Yes. |
| Theorem 1 at σ_0 = 1 | l.826, l.858 | Independent data; A, B at (L/σ, σf, σf̄); V*/σ ≤ V̄/σ; G'_{n,l} with (κ̲, σκ', B_1, n_1). | Yes for M and C. For n_0 free of τ, see T2-01. |

Not re-derived, because they are in R-T1's part and enter A.12 only through the statement of Theorem 1 and of Lemma `pf:lem:den`: the small-ball and quadratic-shift lemmas, the smoothed truth, the score events, the shells and the assembly of A.11.

**Freedom from the truth and from τ.** s_n depends on (κ̲, r). η_{n,l} and n_{sup,l} depend on (r, L, f, f̄, V̄, σ_{0l}, κ̲, κ', B_1), and n_{sup,l} also on n_1. c_l depends on (r, σ_{0l}, κ', f). None involves a level or the law of y beyond the constants of the class. g_0 involves the levels through their smallest spacing only. C_{ev,j} involves τ_j, and the paper claims no more for it than properness.

## 2. Findings

### T2-01 — PRECISION — Theorem 1's statement does not say that n_0 is free of τ
- **Location:** `theory.tex` l.77 (statement of Theorem 1); used at `theory.tex` l.128 and `appendix_theory.tex` l.826.
- **Why it matters:** Theorem 2 claims that n_0 depends on the levels only through their smallest spacing. This needs each single-level n_0^{(l)} to be free of τ_l. Theorem 1 as stated excludes τ for M and C only: "and not on τ; n_0 may also depend on n_1". The fact is true, and it is stated inside the proof (A.11, l.628: "No constant depends on τ") and argued again at l.826. But A.12 has to say "this is read from the proof", so the ingredient is not used in the form the theorem states.
- **Proposed fix:** in `theory.tex` l.77 replace "The constants $M$ and $C$ depend only on …, and not on $\tau$; $n_0$ may also depend on $n_1$." by "The constants $M$ and $C$ depend only on …; $n_0$ depends only on these constants and on $n_1$. None of $M$, $C$, and $n_0$ depends on $\tau$." Then l.826 can cite the statement, and its four-way paragraph becomes a remark.

### T2-02 — PRECISION — "the constants of Theorem 1" is not a defined object
- **Location:** `theory.tex` l.135 and l.139; `appendix_theory.tex` l.826 and l.832.
- **Why it matters:** Theorem 1 is an existence statement ("there exist constants M, C > 0 and n_0"), and in A.11 the constant C comes from an unspecified C_∗ (l.624). So "M_j and C_j are the constants of Theorem 1 at the level τ_j and the scale σ_{0j}" does not single out numbers. The proof works for any triple (M^{(l)}, C^{(l)}, n_0^{(l)}) for which the bound of Theorem 1 holds for the rescaled problem; the dependence clause needs the triple built in A.11. The same ambiguity is in "n_0 is at least the largest of the single-level ones" (l.139), which means the single-level thresholds at κ̲/σ_{0j}, not at κ.
- **Proposed fix:** `theory.tex` l.135: "where $M_j$ and $C_j$ are constants for which the bound of Theorem~\ref{thm:contraction} holds at the level $\tau_j$ and the scale $\sigma_{0j}$ when $\kappa$ is replaced by $\underline\kappa/\sigma_{0j}$, chosen as in its proof (Appendix~\ref{pf:sec:main})". `theory.tex` l.139: "is at least the largest of the single-level thresholds that go with $M_j$ and $C_j$". `appendix_theory.tex` l.826: "Let $M^{(l)}$, $C^{(l)}$ and $n_0^{(l)}$ be the constants that the proof of that theorem (Appendix~\ref{pf:sec:main}) gives for this problem."

### T2-03 — PRECISION — "half the separation min{…} of the true curves"
- **Location:** `theory.tex` l.145 (Scope remark); the same phrase without the formula at l.139 and l.142.
- **Why it matters:** g_0 = min{L, min_j(τ_{j+1} − τ_j)/f̄} is a lower bound on the separation of the true curves (Lemma `pf:lem:gap`), not the separation: the curves can be far more than L apart. The sentence at l.145 calls g_0 "the separation … of the true curves", which is false as written, and l.137 of the same section says "at least". Also, the requirement of the proof is (max_l σ_{0l}) s_n ≤ g_0/2, a condition on the deterministic radius σ_{0l}s_n, not on the posterior.
- **Proposed fix:** l.145: "Its proof requires the supremum-norm radius within which each single-level posterior concentrates to be at most half of $g_0=\min\{L,\min_{j<J}(\tau_{j+1}-\tau_j)/\fu\}$, the lower bound on the separation of the true curves, and this radius decreases slowly: …". l.139 and l.142: "half the separation" → "half the lower bound on the separation".

### T2-04 — PRECISION — the symbol c_1 has two meanings in the main text
- **Location:** `theory.tex` l.66 ($c_1 n^{-a_0/2}$, prior mass of the window) and l.133 ($c_j$, j = 1, …, J); in the appendix, M_l, C_l, c_l at l = 1 against M_1 of `pf:eq:M1`, C_1 of Lemma `pf:lem:jc` and c_1 of Proposition `pf:prop:exprior`.
- **Why it matters:** at j = 1 the constant c_j of Theorem 2 is written c_1, which three paragraphs earlier is the constant of the truncated Gamma prior. The appendix disowns the clash in a sentence (l.832); the main text does not. A constant that needs a disclaimer is one a referee will flag.
- **Proposed fix:** rename c_j to $c_{\sup,j}$ in `theory.tex` l.133 and l.139 and in A.12 (it is the c_sup of Lemma `pf:lem:sup` at level j), and write the single-level constants as $M_{(j)}$, $C_{(j)}$ or $\bar M_j$, $\bar C_j$. The disclaimer at l.832 can then go.

### T2-05 — NIT — a sentence of the proof is not used
- **Location:** `appendix_theory.tex` l.815: "The rescaled penalties σ_{0l}λ_l are independent across levels, because each is a function of λ_l alone."
- **Why it matters:** the paper's proof applies the product structure (Lemma `pf:lem:tp`) in the raw coordinates, with G_n^⊗, and rescales each Π_l separately. Independence of the rescaled penalties is needed in T32's route (Theorem J applied to rescaled priors), not in this one. The sentence is true and harmless, but a reader will look for where it is used.
- **Proposed fix:** delete it.

### T2-06 — NIT — the notation paragraph and the constants of Lemma `pf:lem:sup`
- **Location:** `appendix_theory.tex` l.60 (A.1).
- **Why it matters:** l.60 says that in Lemma `pf:lem:sup` the constants κ and κ' are those "of the rescaled problem of Appendix A.3", that is (σ_0κ, σ_0κ'). A.12 applies the lemma with (κ̲, σ_{0l}κ'), and κ̲ ≠ σ_{0l}κ when the scales differ. The proof says so at l.817, so nothing is wrong, but the two places disagree.
- **Proposed fix:** l.60: "…are the prior and the constants of a problem at the scale $1$: the rescaled problem of Appendix~\ref{pf:sec:reduction} in Appendices … , and the rescaled problem of level $l$ of Appendix~\ref{pf:sec:joint} where Lemma~\ref{pf:lem:sup} is applied."

### T2-07 — NIT — Ω_l is not named
- **Location:** `appendix_theory.tex` l.821.
- **Why it matters:** "an event Ω_l of the data" is the event Ω_E ∩ Ω_G of Lemma `pf:lem:sup` for the rescaled problem of level l. Saying so makes its measurability and its dependence on y/σ_{0l} immediate.
- **Proposed fix:** "…and, for $n\ge n_{\sup,l}$, the event $\Omega_l=\Omega_E\cap\Omega_G$ of that problem, an event of the data with $\pr(\Omega_l^c)\le c_l\,n^{-1/(2r)}$."

### T2-08 — NIT — "Assumption B at two fixed neighboring levels"
- **Location:** `theory.tex` l.137.
- **Why it matters:** Lemma `pf:lem:gap` uses Assumption B at the lower level τ_j only, with the definition of the τ_{j+1}-quantile.
- **Proposed fix:** "Assumption~\ref{ass:B} at the lower of two fixed neighboring levels already keeps …", or leave as is.

### T2-09 — NIT — E_{θ*} with several levels
- **Location:** `theory.tex` l.118 and l.126.
- **Why it matters:** in §3.4 there is no vector θ*, only θ*_1, …, θ*_J. The text does say that the symbol means expectation under the true law of **y**, so the meaning is clear.
- **Proposed fix:** none needed; or write $\E$ in Theorem 2 with "expectation under the true distribution of $\by$".

### T2-10 — NIT — "independent under the prior"
- **Location:** `theory.tex` l.107, l.124 and l.145.
- **Why it matters:** the theorem is about the measure `eq:joint-post` as written, in which the indicator of C multiplies the product of the single-level integrands and G_n^⊗. Under a hierarchical reading in which the prior of Θ given λ is truncated to C and then normalised, the normaliser would depend on λ (through the ratios λ_j/λ_h) and the penalties would no longer enter as a product. The paper defines the target explicitly, so nothing is wrong; one clause would close the question.
- **Proposed fix:** l.107, after "as in the joint target \eqref{eq:joint_target}": "that is, the indicator of $\mathcal C$ multiplies the product of the $J$ single-level integrands and no further factor that depends on $\blambda$ is introduced".

## 3. Summary

- **Counts:** ERROR 0, GAP 0, PRECISION 4, NIT 6.
- **Verdict:** Theorem 2 is correct as stated and proved at `cd4a9e9`. The statement matches the proof; the constants M, C and c_j are valid and free of the levels; n_0 is free of the truth and depends on the levels only through their smallest spacing; every Theorem 1 ingredient that A.12 invokes has its hypotheses at the point of use; the joint posterior is proper and measurable for every n > k+1. The paper's statement agrees with T32 Corollary R (same hypotheses, same constants, same dependence clauses; the factor 2^{−m} per level cancels).
- **Smallest change needed for correctness:** none. The one edit I would make before submission is T2-01 (state in Theorem 1 that n_0 is free of τ), because Theorem 2's dependence clause rests on it; T2-03 corrects a sentence that is false as written but is outside the theorem and its proof.
- **Limit of this review:** the internal proofs of the Theorem 1 lemmas that A.12 does not invoke directly (small ball, quadratic shift, smoothed truth, score events, shells, assembly of A.11) were not re-derived here. Theorem 2 inherits their correctness through the statement of Theorem 1 and of Lemma `pf:lem:den`.
