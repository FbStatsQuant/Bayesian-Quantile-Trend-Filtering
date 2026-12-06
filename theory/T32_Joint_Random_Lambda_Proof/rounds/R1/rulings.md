# T32 Round 1 — judge rulings (exhaustive round)

**Judge:** independent (OWNER_RULES T23; `theory/T21_Natural_Prior/JUDGE_BRIEF.md`). I wrote none of the documents or reviews below, and I am not the arbiter.
**Ruled on:** `rounds/R1/merged.tex` (587 lines, 16 pp) with `rounds/R1/unification.md`, at commit e8fb02a. `git diff e21797a HEAD` is empty for both files, so this is the object the council reviewed.
**Council files:** `council_fable.md` (F1–F4), `council_astra.md` (A1–A10), `council_neon.md` (N1–N6). 20 claim IDs, all rated minor by their authors.
**Checked against:** T-11 at `cf5d81e` (cited as T11:line); W16 `THEOREM1_PROOF.tex` (cited as W16:line; the working copy is identical to `f2be79b`); the paper at `4257cdc` (`theory.tex`, `appendix_theory.tex`, `methodology.tex`, read with `git show`, not from the working tree); T21 `PHASE_A_FINAL.tex` l.235.
**Scope.** Council claims only. I add no claim of my own.
**Method.** Each claim was re-read against the cited lines and re-derived by hand. No interpreter was run. Nothing was committed. "l.N" is a line of `rounds/R1/merged.tex`.

**Result in one paragraph.** No claim touches the bound of Theorem J, its constants M and C, or any step of its proof. Eleven distinct points are SUBSTANTIATED and four are NITPICK. Ten of the eleven fixes are wording, cross-reference or attribution corrections. One fix (X1) changes a statement: the onset n₀ of Theorem J depends on the levels only through their smallest spacing, which all three reviewers found independently and which I confirmed from W16 l.704.

---

## 1. Rulings on council claims

Overlapping claims are ruled once. F3 and A8 each contain several points, so they appear in more than one row.

| ID | Ruling | One-line reason |
|---|---|---|
| **F2 · A1 · N5** (onset of Theorem 1 is free of τ; l.92, 389, 443–451, 520, 531, 582) | **SUBSTANTIATED** | Every threshold collected at W16:704 is free of τ, so n_I can be chosen free of τ and the levels enter n₀ through the spacing only. Item (iv) of Theorem J is true but weaker than what the proof gives. A1's second point also holds: "depends on exactly" (l.443) asserts necessity that a list of sufficient thresholds does not give. → X1 |
| **F1 · A3 · N1** (W′ = W credited to the support condition; l.363) | **SUBSTANTIATED** | W = [ℓ_n, κ′n^{r−1/2}] ⊂ [ℓ_n, ∞) (l.319), so W′ = W as sets for every law. W16:636 says so in words, and l.564 of the note itself lists the support condition under the numerator only. A wrong reason in a proof step; no bound changes. → X2 |
| **A10 · N2** (Lemma 11 drops "0 <" on f̄; l.407, 413) | **SUBSTANTIATED** | The paper's `pf:lem:gap` (app:379) has 0 < f̄ < ∞. The lemma is labelled "verbatim up to notation", and read by itself it divides by an f̄ that may be 0. The global convention (l.118) keeps Theorem J correct. → X3 |
| **F3 (q_j) · A8 (ii)** (q_j is both the density of (5) and the ratio κ_j′/κ; l.161 ff. against l.510, 512, 552) | **SUBSTANTIATED** | The clash is new in this note (W16 has only the ratio q), both uses carry the level index, and the table defines C_{D,j} through it. No step is wrong. → X4 |
| **F3 (B)** (B is a Borel set and the constant B₁(κ′)^{1/r}) | **NITPICK** | True, but inherited from the source (W16:583 uses B for the set and W16:597 defines the constant), one use is a dummy variable, and the two never meet in a display. No action. |
| **N3 · A8 (i)** (table cites (10) for ρ_n², T_n, α_n; l.508, 515) | **SUBSTANTIATED** | (10) (l.288–293) defines C₁, C_D, B, C₁′ only; the three sequences are in the unnumbered display at l.294–296. Wrong cross-reference in the table Theorem J points to. → X5 |
| **N4 · A8 (iv)** (description of C₀; l.531) | **SUBSTANTIATED** | W16:696–702: the five terms sum to at most (13/4 + C_o + C_sh)/x with x = 4ne_o², so C₀ = (13/4 + C_o + C_sh)/4. "C₀ is the sum of the five O(1/x) terms" is off by the factor 4 and equates a constant with a sum of terms. It misdescribes a constant that enters C. → X6 |
| **A8 (iii)** ("Only the window term of C and s_n become common"; l.537) | **SUBSTANTIATED** | With common (κ′, B₁, n₁), the ratio κ′/κ, B_j = B₁(κ′)^{1/r} and the conditions (12) are common too. "Only" is false as written. → X7 |
| **F4 · A7** ("The onset is large"; l.539–543) | **SUBSTANTIATED** | The display gives a rate only; the size also depends on C_int, max_j σ_{0j} and g₀, none evaluated. A7's example (uniform data on [0, H], H large) meets the half-gap condition at any given n, so "met only at sample sizes far above practical ones" is false in general. T21 l.235 speaks of n_I at κ = 10⁻⁴, not of the half-gap condition. → X8 |
| **A2** ("the lower end of the support is κn^{r−1/2}/σ_{0j}"; l.143) | **SUBSTANTIATED** | The support condition gives a lower bound, not the endpoint. G_{n,j} = δ at κ_j′n^{r−1/2} satisfies Λ0, Λ1 and the support condition, and with κ_j′/σ_{0j} constant the raw supports coincide although the σ_{0j} differ. The sentence states how the hypothesis reads on the raw penalty, so it should be exact. → X9 |
| **A4** (Remark 13(iv): renormalizing the prior on 𝒞 "carries a factor depending on Λ"; l.556) | **SUBSTANTIATED** | For the prior of this note the normalization does not exist: at fixed penalties the product prior gives 𝒞 infinite mass (my check below). The conclusion "not covered" is right; the reason given is wrong. The posterior tilt of 13(iii) is correct; its "couples the penalties" needs "in general" (it fails for point-mass priors). No effect on Theorem J, which truncates a proper posterior. → X10 |
| **A6** (Remark 13(i): the bound 2Σ_j η_{n,j} lacks its event and onset; l.556) | **SUBSTANTIATED** | The bound holds on Ω for n ≥ n₀ (Π_𝒞(E) ≤ Π^⊗(E)/Π^⊗(𝒞) ≤ 2Σ_j η_{n,j} by (18) and (19)); on Ω^c nothing better than 1 is available. Stated without the event it is false. The item stays a remark, not claimed. → X11 |
| **A5** (Remark 13(ii): row-count convention for n ≤ r; "λ_j > 0 a.s." not necessary) | **NITPICK** | The remark states its own convention ("D has no rows, m = 0", which is the paper's m = max(n − r, 0), meth:17) and does not claim necessity; Λ0 (l.138) stipulates the domain (0, ∞). Astra's example (G = ½δ₀ + ½δ_b) is correct but contradicts nothing in the note. The remark is not claimed and lies outside n > r. No action. |
| **A9** (Proposition 3(b) proves measurability for trend events only) | **NITPICK** | True, and (b) says exactly which maps it covers. Those are the only ones Theorem J uses (Step 3). Extending (b) to Borel sets of (Θ, Λ) would add a new statement that nothing needs. No action. |
| **N6** (Lemma 10 status lacks PRE-REVIEW; l.401) | **NITPICK** | The header box (l.75) makes every label PRE-REVIEW. The status lines of all EXISTING results omit the tag (Lemmas 1, 5–8, 11 and Theorem 1), so l.401 follows the note's convention. No action. |

**Not ruled (outside scope).** Fable's two housekeeping notes ("15 pp" at `unification.md` l.3; 9 against 10 check-list items) were filed as non-claims; l.300 and l.552 use the same loose phrase "lower end of the support" as l.143 (A2).

### My checks

**F2 · A1 · N5.** I read W16:571–705 and the lemma statements at W16:276–531.
- *Thresholds at W16:704.* Step 3: 2r+2, (κ′)², and r^r ≤ κ′n^{r−1/2} ≤ (n/2)^r depend on (r, κ′). Step 4: n₁ is given; n_D(κ, r) ≥ max{r+2, 4/κ} with K ≤ 1 (W16:1347; T11:1603). Step 5: n_L depends only on (κ, r, L, f̲, f̄, V̄) (W16:506, 1111, 1392; T11:1617); the right side of `eq:out-Kn` is at most 1/x once η_n ≤ 1/(4C₁′d_n), which involves (r, f̲, C_D, B, C₁′). Step 6: J_o ≤ m and 4C₁′d_n log(2n)/n ≤ ½ involve (r, f̲, M₁, C₁′). Step 7: 64/(f̲²nρ_n²) ≤ 1/x and 4C₁′d_n ≤ n involve (r, f̲, C₁′). Where a threshold involves x, the bound x ≤ 4C₁′d_n makes it uniform over the truth.
- *Constants.* C_sb, C_s, C_bv, C_int, c_F, c_op depend only on r (W16:323, 336, 356, 397, 477). C_D, B, C₁′, A, M₁ depend only on (k, L, f̲, f̄, V̄, κ, κ′, B₁) (W16 Table, l.619–629).
- *Where τ enters.* The evidence bound has min{τ, 1−τ} (W16:287), used for properness only. Var(ζ_i) = τ(1−τ) is bounded by ¼ wherever it is used (W16:309, 663, 1175). ℓ_i(t) lies in an interval of length |t| and ζ_i in one of length 1 (W16:777, 1190). None makes a threshold.
- *T-11.* `thm:A` lists τ only under (L4b) (T11:309, 325, 1740). `cor:A1`(a) is Case 2 with (L4) vacuous (T11:1773).
- *The paper.* `thm:main` says "not on τ" for its n₀; `thm:joint` says "and not otherwise on τ₁, …, τ_J" (theory:61, 101).
- *Theorem J.* s_n, η_{n,j} and n_{S,j} are free of the levels (l.349–353, 518). With n_{I,j} free of τ_j, the only level-dependent quantity in (16) is g₀.

**A4.** The box ∏_j{j < θ_{ij} < j+1} of l.222 is bounded and lies in 𝒞, so it has positive finite mass under the product of the fixed-penalty priors (density proportional to ∏_j exp{−λ_{raw,j}‖Dθ_j‖₁}). Shift every curve by the constant vector 2h(1, …, 1), h = 1, 2, …. The density is unchanged because D annihilates constants (r ≥ 2). The shifted boxes are disjoint (the shift exceeds the side 1), and each stays in 𝒞 because all levels move together. So 𝒞 has infinite prior mass at every fixed Λ. Neon's check-list row 5 notes the same fact independently.

**A2.** For G_{n,j} = δ at κ_j′n^{r−1/2}: Λ0 holds; the window [ℓ_n, κ_j′n^{r−1/2}] has mass 1 ≥ exp(−B_{1j}d_n); and G_{n,j}((0, ℓ_n)) = 0 since κ_j′ ≥ κ.

**N4.** P(Ω_E^c) ≤ 5/(4x), P(Ω_G^c) ≤ 1/x, P(Ω_o^c) ≤ C_o/x, plus 1/x and C_sh/x: the sum is (13/4 + C_o + C_sh)/x.

---

## 2. Fixes required (deduplicated)

These eleven fixes are everything Round 2 may change in `merged.tex`. **Non-trivial** means the fix changes a statement, a proof step or a constant. Replacement text is exact LaTeX in the note's macros.

### X1 — the onset depends on the levels through the spacing only (F2, A1, N5) — **NON-TRIVIAL**

It changes the dependence clause of Theorem J. The statement of Theorem 1 (l.383–387) is **not** changed and stays EXISTING; the τ-free choice is a NEW remark on its proof. Six places.

(a) l.443, replace `$n_0$ is determined by \eqref{eq:n0}, and so depends on exactly the following:` by

```latex
With $n_{I,j}$ chosen as in item~(iv), $n_0$ is determined by \eqref{eq:n0} and depends only on the following:
```

(b) l.448, replace item (iv) by

```latex
\item the single-level onsets $n_{I,j}$ of Theorem~1 (support condition), chosen as in its proof (W16 Step~7, l.704). So chosen, $n_{I,j}$ depends only on $(k,L/\sigma_{0j},\sigma_{0j}\fl,\sigma_{0j}\fu,\Vb/\sigma_{0j},\kappa,\kappa_j',B_{1j})$ and $n_{1j}$, and not on $\tau_j$.
```

and add, after `\end{enumerate}` and before `\end{thmJ}`:

```latex
Hence the levels enter $n_0$ only through their smallest spacing $\min_{j<J}(\tau_{j+1}-\tau_j)$, and not otherwise.
```

(c) l.451 (status of Theorem J), replace the last sentence ("Item (iv) of the onset dependence … check-list item 7.") by

```latex
In item~(iv), that $n_{I,j}$ can be chosen free of $\tau_j$ is \NEW: it is read from the proof of the \EXI\ Theorem~1 (support condition), whose thresholds (W16 l.704) are all free of $\tau$. It was confirmed by the three R1 council reviews (F2, A1, N5) and by the R1 judge. The statement of Theorem~1 (support condition) is unchanged.
```

(d) l.389 (status of Theorem 1), replace the last sentence ("Neither is a statement about $n_I$ itself, so Theorem~J below still records … check-list item 7.") by

```latex
Neither is a statement about $n_I$ itself. The proof settles it. Every threshold collected at W16 l.704 depends only on $(k,\Lo,\flo,\fuo,\Vbo,\kappa,\kappa',B_1,n_1)$, with $x$ replaced by its bound $4C_1'\dn$ where a threshold involves $x$. In the proof, $\tau$ enters only through the variance $\tau(1-\tau)\le\frac14$, through intervals whose length does not depend on $\tau$, and through the factor $\min\{\tau,1-\tau\}$ of the evidence bound, which is used for properness only. So $n_I$ can be chosen free of $\tau$. This is a \NEW\ remark on the proof (check-list item~\ref{chk:tau}); the statement above is not changed.
```

(e) l.92 (Summary), replace the last sentence ("The onset $n_0$ depends on the constants, … Theorem~J states this exactly.") by

```latex
The onset $n_0$ depends only on the constants, on the window onsets $n_{1j}$ and on the smallest spacing of the levels. The levels enter it through that spacing only, because the single-level onsets $n_{I,j}$ can be chosen free of $\tau_j$ (Theorem~J, item~(iv)).
```

(f) Consequential lines.
- l.520, table row n_{I,j}, replace the Value cell by `onset of Theorem~1 (support condition) for the same problem, chosen as at W16 l.704; it may also depend on $n_{1j}$, and it is free of $\tau_j$`.
- l.531, replace `none of them is stated with a dependence on $\tau$` by `none of them depends on $\tau$ (see the status line of Theorem~1 (support condition))`.
- l.582, check-list item 7, replace everything after the bold title by `The source statement does not say. Confirmed in R1 by F2, A1 and N5, each from W16 l.704, and by the judge: $n_I$ can be chosen free of $\tau$ (status line of Theorem~1 (support condition)). Item~(iv) of the onset list of Theorem~J now says so, and the levels enter $n_0$ through the spacing only.` The old second sentence ("Theorem~J records the possible dependence …") would otherwise contradict the new item (iv).

### X2 — W′ = W is a set identity (F1, A3, N1) — **trivial**

l.363, replace `By the support condition $W'=W$, and by $\Lambda1$ and` by

```latex
Since $\lambda^*/q=\ell_n$, $W=[\ell_n,\kappa'n^{r-1/2}]\subset[\ell_n,\infty)$, so $W'=W$ as sets; the support condition is not used here. By $\Lambda1$ and
```

It corrects the reason cited for one step, in the words of W16 l.636. The step, the display and the bound are unchanged.

### X3 — restore the source hypothesis in Lemma 11 (A10, N2) — **trivial**

- l.407: `$\fu<\infty$` → `$0<\fu<\infty$`.
- l.413: delete `the statement writes $\fu<\infty$ for $0<\fu<\infty$, ` so the parenthesis reads `($F_i$ is written for $F_{y_i}$, and the proof omits the clause ``because $\ts_{i,j+1}$ is a $\tau_{j+1}$-quantile'')`.

This edits the wording of a lemma, so it is the borderline case of the definition. I mark it trivial because it only restores the EXISTING text of `pf:lem:gap`, and the hypothesis is already in force through (1) (l.118). No mathematical content changes.

### X4 — one meaning for q_j (F3, A8) — **trivial**

`q_j` stays the density of (5). The level-wise ratio is written out.
- l.510: replace the row by `$q$ at level $j$ & $\kappa_j'/\kappa$ (the ratio $q$ of Section~\ref{sec:single}; $q_j(\theta;y)$ is the density \eqref{eq:q}) & Lemma~\ref{lem:den}\\`.
- l.512: `C_{\rm sb}(1+q_j)` → `C_{\rm sb}(1+\kappa_j'/\kappa)`.
- l.552: replace `(so $T_n$, $K_n$, $s_n$, $q_j$, $n_D$, $n_L$ become level-specific)` by `(so $T_n$, $K_n$, $s_n$, $n_D$, $n_L$ become level-specific and the ratio $\kappa_j'/\kappa$ becomes $\kappa_j'/\kappa_j$)`.

### X5 — table cross-references (N3, A8) — **trivial**

l.508 and l.515, Source cell: `\eqref{eq:consts}` → `display after \eqref{eq:consts}`. Do not number the display at l.294–296; that would renumber every later equation.

### X6 — description of C₀ (N4, A8) — **trivial**

l.531, replace `where $C_0$ is the sum of the five $O(1/x)$ terms of Step~7 and is not written in closed form there` by

```latex
where $C_0/(ne_o^2)$ bounds the sum of the five $O(1/x)$ terms of Step~7 (recall $x=4ne_o^2$), and $C_0$ is not written in closed form there
```

The constant is W16's and does not change; only its description does.

### X7 — the illustration's "Only" (A8) — **trivial**

l.537, replace `Only the window term of $C$ and the sequence $s_n$ become common, and $s_n$ is common already.` by

```latex
Of the terms of $M$ and $C$ as displayed, only the window term of $C$ becomes common. The ratio $\kappa'/\kappa$, the constants $B_j=B_1(\kappa')^{1/r}$ and the conditions \eqref{eq:nb} also become common; $s_n$ is common already.
```

### X8 — "The onset is large" (F4, A7) — **trivial**

- l.539: heading `The onset is large.` → `The onset can be large.`
- l.543, replace the first sentence ("The condition … the more so for a small $\kappa$.") by

```latex
The condition $(\max_j\sigma_{0j})s_n\le g_0/2$ can therefore require a very large $n$, the more so for a small $\kappa$ or a small gap $g_0$. Its size also depends on $C_{\rm int}$, $\max_j\sigma_{0j}$ and $g_0$, which this note does not evaluate. Separately, with the constants of the proof the single-level onset $n_{I,j}$ is far above practical sample sizes at $\kappa=10^{-4}$ (T21 l.235).
```

The rest of the paragraph stays.

### X9 — the bound on the raw penalty (A2) — **trivial**

l.143, replace `The common $\kappa$ is in unit-scale coordinates: on the raw penalty of level $j$ the lower end of the support is $\kappa n^{r-1/2}/\sigma_{0j}$, so the raw lower ends differ across levels when the $\sigma_{0j}$ differ.` by

```latex
The common $\kappa$ is in unit-scale coordinates: on the raw penalty of level $j$ the support condition reads $\lambda_{{\rm raw},j}\ge\kappa n^{r-1/2}/\sigma_{0j}$ almost surely, so the guaranteed lower bounds on the raw penalties differ across levels when the $\sigma_{0j}$ differ. The support of $G_{n,j}$ may start above $\ell_n$.
```

### X10 — Remark 13(iii)–(iv) (A4) — **trivial**

- 13(iii), l.556: `the last factor couples the penalties` → `the last factor in general couples the penalties`.
- 13(iv), l.556, replace `Nor is a model that renormalizes the prior of $\Theta$ given the penalties on $\cC$, which carries a factor depending on $\Lambda$.` by

```latex
Nor is a model that normalizes the prior of $\Theta$ given the penalties on $\cC$. For the prior of this note that normalization does not exist: at fixed penalties the product prior gives $\cC$ infinite mass. (The ordered box in the proof of Lemma~\ref{lem:tp}(c) has positive finite mass; its translates by the constant vectors $2h(1,\dots,1)$, $h=1,2,\dots$, applied at every level, are disjoint, lie in $\cC$ and have the same mass, because $D$ annihilates constants.) Such a model needs a different prior, for example proper priors on the polynomial coordinates, and its normalizing constant then depends on $\Lambda$. The joint posterior \eqref{eq:joint} is proper all the same (Proposition~\ref{prop:proper}).
```

The remark stays "not claimed". Nothing in Theorem J changes.

### X11 — the event and onset in Remark 13(i) (A6) — **trivial**

l.556, replace `a bound $2\sum_j\eta_{n,j}$ on the $\PiC$-mass of` by `a bound $2\sum_j\eta_{n,j}$, on $\Omega$ and for $n\ge n_0$, on the $\PiC$-mass of`.

**Record.** Round 2 records X1–X11 in its own unification note. `rounds/R1/unification.md` stays as the R1 record.

---

## 3. Check-list status

Numbering of `unification.md` §4 (`merged.tex` §8 item 9 covers rows 9 and 10). "Council" is Fable / Astra / Neon; ✓ is checked-correct. Items 1–6 are single-proposer (Fable) and the merge is Fable's, so for them the non-author checks are Astra's and Neon's. Item 9 was derived by both proposers (Fable and Astra), so Neon's check is the one independent of both. **Every item now stands as checked by at least one reviewer other than its author.**

| # | Item | Council | Status |
|---|---|---|---|
| 1 | Level-specific κ_j (Remark 12) | ✓ / ✓ / ✓ | **Checked as labelled:** OPEN, not claimed, not used. Astra and Neon report that the substitution goes through; that is not a proof, and the form stays OPEN. X4 edits one phrase. |
| 2 | `cor:tv`(b) (Remark 13(i)) | ✓ / A6 / ✓ | **Checked** (Astra, Neon): the bound holds on Ω for n ≥ n₀. Not claimed, not restored. X11 adds the qualifiers. |
| 3 | Density and properness remarks | ✓ / A5 / ✓ | **Checked** (Astra, Neon): Lemma 2(a) needs only q_j < ∞ a.e., from Z_j < ∞. A5 is a NITPICK. |
| 4 | Envelope η_n ≤ e^{−α_n/4} | ✓ / ✓ / ✓ | **Checked:** dropped; n^pη_n → 0 is proved (Astra gives the three limits). |
| 5 | Penalty posterior and model remarks | ✓ / A4 / ✓ | **Checked** (Astra, Neon): the tilt identity of 13(iii) is correct. The reason in 13(iv) is wrong and is fixed by X10. Not claimed. |
| 6 | Solved onset n_b | ✓ / ✓ / ✓ | **Checked** (Astra, Neon; I repeated it): (12) holds iff n ≥ max{2r+2, (r^r/κ′)^{2/(2r−1)}, 4^r(κ′)²}. |
| 7 | Is the onset of Theorem 1 free of τ? | F2 / A1 / N5 | **Checked and closed: yes.** Three independent confirmations and mine. → X1 |
| 8 | Label of Lemma 10 (EXISTING, adapted) | ✓ / ✓ / ✓ (N6) | **Checked:** the inequality and its proof are the paper's `pf:lem:cond` (app:367–376); the NEW input is Lemma 2. N6 is a NITPICK. |
| 9 | The core (Lemma 2, Proposition 3, NEW arithmetic of Lemma 9, Step 0, Steps 1–3) | ✓ + F1 / ✓ + A3, A9 / ✓ + N1, N2 | **Checked** by all three, Neon included. One wrong attribution (X2) and the Lemma 11 hypothesis (X3); A9 is a NITPICK. M, C and the transfer are confirmed as stated. |
| 10 | EXISTING inputs used as proved | ✓ / ✓ / ✓ | **Checked** as to faithful restatement and hypotheses met at `cf5d81e`; the `lem:den` erratum (m ≥ 2) is covered by n ≥ 2r+2. No reviewer re-derived the proofs of T-11 `lem:den`, `lem:local` or Theorem 1 in full (Fable says so; Astra checked the main steps of `lem:jc`, `lem:den` and `lem:local`). They stay EXISTING, used as proved. |

---

## 4. The onset ruling

**Yes. Theorem J should state that n₀ depends on the levels only through their smallest spacing.**

- *Evidence.* F2, A1 and N5 reach this independently and from the same place, W16 l.704. My own reading of W16:571–705 agrees (Section 1, "My checks"): each threshold depends only on (k, L°, f̲°, f̄°, V̄°, κ, κ′, B₁, n₁). The quantile level enters the single-level proof only through a variance bounded by ¼, through interval lengths, and through a properness factor. T-11 has τ only in the (L4b) branch, which `cor:A1`(a) does not use.
- *Form.* The claim is that n_{I,j} **can be chosen** free of τ_j, namely as in W16 Step 7. Theorem 1 asserts only that some n_I exists, so "n_I is free of τ" without "chosen" would be loose. For the same reason "depends on exactly" becomes "depends only on" (A1).
- *Label.* The sentence is NEW, read from the proof of an EXISTING theorem. The statement of Theorem 1 (support condition) is not strengthened. This is F2's condition and it is right.
- *Consequence.* Theorem J then matches the paper's `thm:joint`, which says "and not otherwise on τ₁, …, τ_J". The wording is X1.

---

## 5. Worth pursuing

- **Carry forward:** Theorem J as stated, with M = max_j max{σ_{0j}, σ_{0j}²}M_{I,j} and C = Σ_j{2C_{I,j} + c_{S,j}}; Lemma 2 (truncated product); Proposition 3 (properness with the factor (λ/2)^m, and measurability); the NEW arithmetic of Lemma 9. All three reviewers confirm them and no claim touches them.
- **Carry forward, strengthened:** the onset clause (X1).
- **Keep as remarks, not claimed:** level-specific κ_j (OPEN); `cor:tv`(b); the remarks of 13(ii)–(iv). No reviewer asks to promote any of them, and Round 2 may not.
- **Drop:** nothing.
- **Assumption tracker.** T32 changes no row. Λ0, Λ1 and the support condition are used as stated in T21 and W16, at each level with a common κ. Theorem 2, (T), Λ3H and the menu priors are out of scope here.

---

## 6. Readiness

**Is the document ready for sign-off after a fixes-only Round 2? Yes.**

- No claim is fatal or major. The bound, M, C and every proof step of Theorem J stand as written.
- **X2–X11 are trivial.** Each can be applied verbatim from Section 2 in a close-out pass with no further round. X3 is the borderline one (it edits a lemma's wording, restoring the source text).
- **X1 is non-trivial** by the Theory head's definition: it changes the dependence clause of Theorem J. It therefore needs the Round 2 check. The wording in Section 2 is exact, so Round 2 is a verbatim application, and the re-check can be confined to the changed lines (l.92, 389, 443, 448–451, 520, 531, 582).
- A close-out with no further round is therefore enough for X2–X11 but not for X1. Without X1, item (iv) stays true but weaker than Section 4 rules it should be.
- Round 2 adds nothing beyond X1–X11.

---

## 7. Tally

| | Distinct points | Claim IDs |
|---|---|---|
| **SUBSTANTIATED** | 11 | F1, F2, F3 (q_j part), F4; A1, A2, A3, A4, A6, A7, A8, A10; N1, N2, N3, N4, N5 |
| **NITPICK** | 4 | F3 (B part); A5; A9; N6 |
| **OUT OF SCOPE** | 0 | — |

15 distinct points from 20 claim IDs; F3 is split. 11 fixes: 1 non-trivial (X1), 10 trivial (X2–X11).
