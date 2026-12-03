# T21 brief: summary-vs-statement check

**File checked:** `ASSUMPTIONS_AND_THEOREMS.tex` (5 pages), in this folder.
**Checked against:**
- `theory/T21_Natural_Prior/rounds/R1/merged.tex` (cited as "m l.N");
- `theory/T21_Natural_Prior/rounds/R1/rulings.md` (fixes X1–X18, the H2 rulings Q1/Q3/Q5, the tracker rows of §5);
- `hq/T21_menu/PLAN_FINAL.md`, item D4 as revised on 12-03.

`rounds/R2/` was read only to see how a fix is being worded. No statement in the brief rests on it.

"Brief l.N" is a line of `ASSUMPTIONS_AND_THEOREMS.tex`. Verdicts: **MATCH** means the same content as merged.tex (notation may be simplified). **CHANGED-PER-RULING** means the brief follows a round-1 ruling and not the old text.

## 1. One row per displayed item

### Setting (brief §1)

| # | Brief item (line) | Source | Ruling | Verdict and note |
|---|---|---|---|---|
| 1 | τ, k ≥ 1, r = k+1, n > r; independent y_i with F_i and τ-quantile θ*_i; E, P under the true law (l.60) | m l.104 (Data and noise) | none | MATCH |
| 2 | Working ALD density τ(1−τ)σ₀⁻¹exp{−ρ_τ(y_i−θ_i)/σ₀}, check loss ρ_τ, fixed σ₀; a working likelihood only (l.62–66) | m l.106; m l.55, l.104 ("the data are never assumed to follow the working likelihood") | none | MATCH. The name "asymmetric Laplace" is from the paper; merged.tex shows the density only. |
| 3 | Laplace prior on the coordinates of Dθ given λ_raw, density (λ_raw/2)e^{−λ_raw\|u\|}; flat measure on the polynomial part (l.68) | m l.106 | none | MATCH |
| 4 | Unit-scale coordinates: divide y, θ, θ* by σ₀; λ = σ₀λ_raw; G_n is the law of λ (l.70) | m l.108 | none | MATCH |
| 5 | V* = n^{r−1}‖Dθ*‖₁; Δ_n²(v) = n⁻¹Σmin{\|v_i\|, v_i²} (l.72) | m l.104 | none | MATCH |
| 6 | ℓ_n = κn^{r−1/2}; d_n = n^{1/(2r)}; headline rate d_n/n = n^{−1+1/(2r)} (l.72, l.77) | m l.110–114 | none | MATCH |
| 7 | p_n = G_n((0, ℓ_n)); a_τ = min(τ, 1−τ) (l.75) | m l.163; m l.110 | none | MATCH |
| 8 | Q_* = σ₀⁻¹Σρ_τ(y_i−θ*_i), written in the original coordinates (l.75, l.77) | m l.112–114 | none | MATCH |
| 9 | κ > 0 fixed, theorems hold for every fixed κ; product default κ = 10⁻⁴ on the raw penalty; unit-scale constant σ₀·10⁻⁴ at fixed σ₀ (l.77) | m l.152, l.585–587 | Q5 (rulings §4.4) | CHANGED-PER-RULING. The judge fixed the default on raw λ, with κ_u = σ₀κ. The brief does not say "κ = 10⁻⁴ in the unit-scale floor". |

### Assumptions (brief §2)

| # | Brief item (line) | Source | Ruling | Verdict and note |
|---|---|---|---|---|
| 10 | A/B: f̲\|z\| ≤ \|F_i(θ*_i+z) − F_i(θ*_i)\| ≤ f̄\|z\| for all n, i, \|z\| ≤ L; nothing else on the noise (l.83–87) | m l.104 | none | MATCH. "A is the lower bound, B the upper bound" is from `paper/sections/theory.tex` (ass:A, ass:B); merged.tex states the two together. |
| 11 | Class of truths: V* ≤ V̄ (l.90) | m l.55, l.220 | none | MATCH |
| 12 | Λ0: for every n > r, G_n a probability law on (0, ∞), data-free (l.95) | m l.156 | none | MATCH |
| 13 | Λ1: fixed κ′ ≥ κ, B₁ ≥ 0, n₁; G_n([ℓ_n, κ′n^{r−1/2}]) ≥ exp(−B₁d_n) for n ≥ n₁ (l.98–100) | m l.157–160 | none | MATCH |
| 14 | Λ3H: G_n((0, ℓ_n)) = 0 for every n > r (l.104) | m l.162 | none | MATCH |
| 15 | Λ3S(H): C_R < ∞, n_S; p_n·exp{Hn + D₀d_n} ≤ C_R/d_n for n ≥ n_S; D₀ = B₁ + 4C_DC₁′, with C_D, C₁, C₁′ as displayed; C_sb, C_bv depend only on r (l.106–114) | m l.163–171 | X10(c) | MATCH for the display. CHANGED-PER-RULING for the added sentence: D₀ uses the unit-scale margins and V̄, so it also depends on σ₀. |
| 16 | Λ3S^∞: −log p_n/n → ∞, with −log 0 = ∞ (l.116) | m l.172 | none | MATCH |
| 17 | Λ3H ⇒ Λ3S(H) for every H, C_R = 0 (l.120) | m l.177, Lemma 2(a) | none | MATCH |
| 18 | p_n ≤ e^{−(H+η)n} ⇒ Λ3S(H), C_R = 1/e (l.121) | m l.179, Lemma 2(c) | none | MATCH (the "in particular" case of (c)) |
| 19 | (−log p_n − Hn)/d_n → ∞ ⇒ Λ3S(H) with C_R = 1/e; checkable from the prior alone (l.121) | not in m | X10(a); F2 ruling; tracker row Λ3S | CHANGED-PER-RULING. The judge verified this form and ordered it added. The brief says so in the text. |
| 20 | Λ3S(H) ⇒ liminf(−log p_n)/n ≥ H (l.122) | m l.180, Lemma 2(d) | none | MATCH |
| 21 | Λ3S^∞ ⇔ Λ3S(H) for every H < ∞, C_R = 1, n_S = n_S(H) (l.123) | m l.181, Lemma 2(e) | none | MATCH |
| 22 | Evidence bound: for every y and every λ > 0, 0 < N_λ(ℝⁿ) ≤ C_ev·e^{Q_*}, C_ev = r!·V_r·a_τ^{−r} (l.126–128) | m l.234–239, Lemma 5; posterior of λ ∝ G_n(dλ)N_λ(ℝⁿ): m l.120 | none | MATCH |
| 23 | prop:C(b): for every constant c > 0, one bounded law in A/B; every prior with Λ0 and G_n([c,2c]) ≥ e^{−o(n)}: P(Π(Δ_n² ≤ ¼ \| y) ≤ e^{−n/2}) → 1; at τ = ½, unit scale, zero truth (l.132–134) | m l.382 (N2) | X6 (τ = ½ stated) | MATCH. Scope τ = ½ is stated in the heading of the list. |
| 24 | prop:C(c): uniform consistency over the A/B class with margins (1, ¼, ¼) forces G_n((0, a_r log n]) = 0 for large n, a_r = 2^{−(r+5)}/log 4; at τ = ½ (l.135) | m l.384 (N3) | N3/X6 | MATCH. The merged hypothesis is sup E Π(Δ_n² > ¼ \| y) → 0, which uniform consistency implies. |
| 25 | "Sufficient, not necessary": Λ3S(H) sufficient, not claimed minimal; slack of order d_n^{−r/2} (l.140) | m l.187 says "need" and "names exactly that" | X10(b); A3 | CHANGED-PER-RULING |
| 26 | No decay of p_n at a prescribed floor is necessary; example G_n = ½δ_{ℓ_n/2} + ½δ_{ℓ_n}, p_n = ½, headline rate by Theorem I at floor constant κ/2 (l.140) | m l.73, l.437 label this OPEN | X11; A1 | CHANGED-PER-RULING. The brief never calls a matching necessary exponent for p_n "open". |
| 27 | Level n^{r−1/2} only sufficient; nothing proved between log n and n^{r−1/2} (O5) (l.140) | m l.386, l.444 | X11 (what stays OPEN) | MATCH |
| 28 | (T)(H, t): H ∈ [0, ∞), t_n ∈ [0, 1], t_n → 0; P(Σρ_τ(y_i−θ*_i) > Hσ₀n) ≤ t_n for every n > r; i.e. P(Q_* > Hn) ≤ t_n; one H and one t for the whole class (l.144–148) | m l.190–194 | X1 | MATCH. Of the two options in X1, the brief keeps t_n ∈ [0, 1] and clips the examples (rows 30, 31). |
| 29 | Meaning of H: exceedance level of the realised average check loss Q_*/n, not a bound on the mean; a too-small σ₀ raises H, a larger σ₀ lowers it (l.149) | m l.194 ("bounds the average check loss") | X13; A5 | CHANGED-PER-RULING |
| 30 | (M) ⇒ (T): H = H_M/σ₀, t_n = min{1, C_H/d_n} (l.155) | m l.200, Lemma 4(a), has t_n = C_H/d_n | X1; tracker row "(M) ⇒ (T)" | CHANGED-PER-RULING |
| 31 | Bounded errors \|y_i−θ*_i\| ≤ U: H = (1−a_τ)U/σ₀, t_n = 0 (l.156) | m l.204, Lemma 4(c) | none | MATCH |
| 32 | Tuning-free; learned-σ clause; natural (l.161–164) | PLAN_FINAL D4 (revised 12-03); m l.349 | Q5 flag, taken up by HQ in D4 | MATCH with D4 (paraphrase, all clauses kept). The cor:A1L sentence is m l.574–578 and ruling Q1. |

### Theorems (brief §3)

| # | Brief item (line) | Source | Ruling | Verdict and note |
|---|---|---|---|---|
| 33 | Theorem I: hypotheses Λ0, Λ3H, Λ1 with (κ′, B₁); for n ≥ n_I, every law in A/B, every V* ≤ V̄: E Π(Δ_n²(θ−θ*) > Mn^{−1+1/(2r)} \| y) ≤ C_I·n^{−1/(2r)}; M, C_I depend only on (k, L, f̲, f̄, V̄, κ, κ′, B₁); n_I may also depend on n₁ (l.169–175) | m l.219–225 | none (ruled faithful, §4.1) | MATCH |
| 34 | Theorem I label: PROVED in T-11 v1, EXISTING; onset far above practical n at κ = 10⁻⁴ (l.177) | m l.226; rulings §5 | none | MATCH |
| 35 | Theorem II hypotheses and C₋ = (5/16)κ′^{1/r} + (r!/a_τ^r)C_R (l.180–182) | m l.261–264 | none | MATCH |
| 36 | Theorem II(a): E Π(λ < ℓ_n \| y) ≤ C₋n^{−1/(2r)} + P(Q_* > Hn) (l.186–187) | m l.267–268 | none | MATCH |
| 37 | Theorem II(b): E Π(Δ_n² > Mn^{−1+1/(2r)} \| y) ≤ (C_I + C₋)n^{−1/(2r)} + P(Q_* > Hn) (l.188–189) | m l.269–270 | none | MATCH |
| 38 | Form (i), fixed level: uniform over A/B ∩ (T)(H, t) and V* ≤ V̄; t_n ≤ C_Tn^{−1/(2r)} gives (C_I + C₋ + C_T)n^{−1/(2r)} (l.191) | m l.272 | none | MATCH |
| 39 | Form (ii), default: under Λ3S^∞, every H and every t, C_R = 1, same M, C_I, C₋, onset n₀(H) (l.193) | m l.274 | none | MATCH |
| 40 | Dependence of constants: M, C_I free of H, t, p_n; C₋ through κ′, C_R; n₀ through (κ, κ′, B₁, n₁, n_S), and on H only through n_S (l.195) | m l.276 says "through (n₁, n_S)" | X3 | CHANGED-PER-RULING |
| 41 | Under Λ3H the statement is Theorem I; form (ii) not uniform over H; at τ = ½ it cannot be, margins (1, ¼, ¼) (l.195) | m l.276 | none | MATCH. One derived sentence of m l.276 is left out (see §3 below). |
| 42 | Theorem II label: NEW, PROVED, council-checked, fixed σ₀ only (l.198) | rulings §3 (C1–C7), §5 | judge | CHANGED-PER-RULING: merged.tex says "pre-review; two of its seven steps have no second derivation yet". |

### Table and open list (brief §4)

| # | Brief item (line) | Source | Ruling | Verdict and note |
|---|---|---|---|---|
| 43 | Row 1, P2: Gamma(a₀, b₀n^{−r}) given λ ≥ ℓ_n; Theorem I; PROVED, EXISTING (prop:P12) (l.209) | m l.452–457 | X9 (split verdict) | MATCH. Tuning-free yes, natural yes. |
| 44 | Row 2, P3: floored two-level Gamma; PROVED, EXISTING (prop:tlg(b), cor:A1(a)); default (1, 1, 1000) on raw λ (l.210, l.224) | m l.459–469 | Q3; X9 | MATCH; the default is CHANGED-PER-RULING (the judge fixed it). |
| 45 | Row 3, P4: K(λ) ~ Gamma(s_K, b_K) given K ≤ K(ℓ_n); any fixed b_K; conclusion EXISTING, window NEW; headline rate only (l.211, l.224) | m l.471–481 | X9; tracker row 3 | MATCH |
| 46 | Row 4, log-uniform on [ℓ_n, n^r], density {λ log(√n/κ)}⁻¹, for n > κ²; convention needed for r < n ≤ κ² (l.212, l.224) | m l.483–493 | X2 | CHANGED-PER-RULING: merged.tex claims Λ0 and Λ3H without the early-index convention. |
| 47 | Row 5, Gamma with shape a_n = n log(en), mean 2ℓ_n: p_n ≤ e^{−ψ(½)a_n}, ψ(½) = log 2 − ½ > 0.193; Theorem II(ii) (l.202, l.214) | m l.495–508 | X9 (natural: weak) | MATCH. No onset claim is made (X5 avoided). |
| 48 | Row 6, ramp-Pareto, knee 2ℓ_n: p_n ≤ 2^{−a_n}; tuning-free once α has a default; non-standard family (l.215, l.225) | m l.512–522 | X4; X9; tracker row 6 | CHANGED-PER-RULING |
| 49 | Laplace witness in the notes: p_n ≤ e^{−ℓ_n}, covered by Theorem II(ii), witness only (l.225) | m l.524–534 | rulings §4.2; X9 | CHANGED-PER-RULING (not a product candidate; naturalness not assessed) |
| 50 | Negative control (a): no floor and G_n([c,2c]) ≥ e^{−o(n)}; "headline rate holds under A/B" FALSE, at τ = ½ (l.216–217, l.226) | m l.536–543 | X6 | CHANGED-PER-RULING (τ = ½ added) |
| 51 | Negative control (b): G_n((0, a_r log n]) > 0 infinitely often; "consistent uniformly over A/B" FALSE, at τ = ½, margins (1, ¼, ¼); not a failure of Λ3S (l.218, l.226) | m l.538, l.543 | none | MATCH |
| 52 | Learned σ: cor:A1L covers rows 1–4 under (M), not the soft-floor rows (l.162) | m l.574–578 | Q1 | MATCH |
| 53 | Open list (1)–(4): learned σ with a soft floor; ψ = σλ; O5; faster rates (l.229) | m l.598–603, l.579, l.667, l.670; PLAN D2 | X11 (O5 wording) | MATCH |
| 54 | Open list (5): nothing proved away from τ = ½ for the sub-floor results; prop:B holds at every τ and is a spread lower bound, not a necessity statement (l.229) | m l.441–442 (N4) against m l.73, l.668 | X7 | CHANGED-PER-RULING |

## 2. Rulings applied

X1 (t_n clipped at 1), X2 (log-uniform for n > κ²), X3 (onset n₀), X4 (ramp-Pareto default α), X6 (τ = ½ on the negative controls), X7 (prop:B), X9 (tuning-free and natural split), X10 (Λ3S sufficient; the class-free form; D₀ and σ₀), X11 (FALSE, not OPEN), X13 (H is an exceedance level), X14 (the constant-window evidence bound is cited to T-11's proof of prop:C, not to Prop. 11). Also the H2 rulings Q1, Q3, Q5, and the judge's labels for Theorems I and II.

X5 and X12 are respected by omission: the brief makes no claim on how the onset grows with H, and no claim of the form "covered only for H < b". X8, X15, X16, X17 and X18 concern passages the brief does not use.

## 3. Intuition paragraphs: re-read against the sources

Each "Meaning" or "Why" paragraph was read again after the last edit. Result: no claim beyond the sources. The points that needed care:

| Paragraph (line) | Supported by | Note |
|---|---|---|
| A/B meaning (l.88) | m l.104; `paper/sections/theory.tex` (remarks after ass:A, ass:B) | "No atom at the quantile" is the paper's remark. |
| Λ0 meaning (l.96) | m ledger l.132–133 (Tonelli, Jensen under a data-free measure); ruling Q5, condition 1 | |
| Λ1 meaning (l.102) | m l.143 ("the prior enters a lower bound in one place"), l.378, l.444 (no necessity claimed) | |
| Evidence inflation (l.126–130) | m l.146 (the price is a factor e^{Hn}, paid by p_n), l.255 (the prior lets θ follow the data), l.197 (A and B are local); X14 for the lower bound | The lower bound is stated with its scope: median, unit scale, zero truth. |
| Hard and soft (l.138) | m l.144–146, l.361 | |
| (T) meaning and need (l.149–151) | m l.197; X13; m l.313–316 (Step 4); m l.363 | "A and B alone are not enough" is limited to τ = ½ and to priors with mass at or below a_r log n. No necessity of (T) is claimed (m l.444). |
| Theorem readings (l.177, l.198) | m l.226; m l.292–295 (Step 1) | |

Three wordings were corrected during this check:
1. "inflated by a factor as large as e^{Q_*}" became "a factor of up to C_ev·e^{Q_*}". Lemma 5 is an upper bound; the lower bound is the separate, median-only statement that follows.
2. "(T) cannot be avoided for these priors" became the scoped sentence on prop:C(c), with "no claim is made that (T) itself is necessary".
3. The constant in the evidence lower bound is written as a generic C depending on c and r, as in m l.255, and not as the named constant C(c, r) of N2.

## 4. Left out on purpose

- The sentence of Theorem II on a bound uniform over a family of priors (m l.276). It is a consequence of the dependence list, which is kept.
- Lemma 4(b) (the moment form of (T)) and 4(d) (uniform integrability).
- The necessity results at small constants (Corollary 10, Proposition 11), the onset table, the fixed-exponent Gamma (X12), the ledger, the proof, and the H2 detail beyond the three defaults.
- The Laplace witness has no table row; it has one sentence in the notes.

## 5. Build

`latexmk -pdf -interaction=nonstopmode ASSUMPTIONS_AND_THEOREMS.tex`, MiKTeX: 5 pages, no errors, no LaTeX warnings, no undefined references, no overfull boxes. Auxiliary files removed with `latexmk -c`.

## 6. WD review (head of Writing, Opus 5.5 on Claude Work)

Every displayed statement was re-read against R1 `merged.tex` (Setting l.100–120; Definition 1, Lemma 2, Definition 3, Lemma 4 l.150–215; Theorem I l.219–226; Lemma 5 l.234–252; Theorem II l.260–278; N1–N3 l.380–386; Props. v5, v6, neg l.495–541) and against `rulings.md` §2, §4.4 and §5. D4 and its learned-σ clause were checked against `hq/T21_menu/PLAN_FINAL.md`. No mismatch found. The Theorem II onset follows X3, (M) ⇒ (T) follows X1, row 4 follows X2, and the negative controls carry τ = ½ (X6).

One wording change: Theorem II's reading said "form (ii) is the one for a product". No ruling or plan item says that. The sentence now reads "in form (ii) the prior contains no noise constant: one prior serves every H, and only the onset depends on H" (Lemma 2(e) and Theorem II(ii)). Rebuilt: 5 pages, clean log.
