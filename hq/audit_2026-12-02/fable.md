# BQTF deep audit, 2026-12-02 (Adviser F, Fable)

Independent audit for HQ, written blind to Astra's audit (`hq/audit_2026-12-02/astra.md` was not read). Repo at `882ec27`. Read-only except this file. No R or Python was run. All arithmetic below is by hand.

"WU" means `theory/T11_Random_Lambda/WRITEUP.tex` at 82b7bb0. "Sheet" means `THEOREM_SHEET_v2.tex`.

How to read the labels:
- **Re-derived**: I worked through the proof line by line and checked the constants that matter.
- **Skeleton checked**: I followed the argument and tested the key inequalities, not every constant.
- **UNVERIFIED**: I did not check it; the reason is given.

---

## 1. One-screen verdict

**Where the project stands.** The paper's two theorems are sound as stated and honestly scoped. The T-11 mathematics is in better shape than its paperwork: every one of the eleven results I was asked to check holds, three of them with small proof fixes that R0 already found. What is not sound is the story being built on top of them. The headline theorem is a correct theorem about a method the project has never run, and "oracle-free" describes its prior, not its guarantee.

**Solid.**
- Theorem 1 and Theorem 2 at fixed λ and σ. The paper says plainly, in the abstract, introduction, §3.4 and discussion, that random λ and σ are not covered. The Lean statement doc matches the paper's Theorem 1.
- The T-11 negative results: prop:B, prop:B1, prop:C, prop:D, prop:fg. Each rests on a short explicit construction, and I re-derived the key numbers of each.
- thm:AL and cor:A2L, the headline. I re-derived the full proof chain independently of its author and found no error beyond R0's F12. This removes the "author was the only auditor" exposure for the proof itself.
- thm:A, cor:A1, cor:A1L, thm:V1, prop:tlg: hold.
- All 18 R0 findings that I could test are real, and the rulings are right.

**Broken.**
- No theorem is broken. The WRITEUP source still carries the 18 known defects, so the document is not releasable as it sits.
- Felipe's statement to Meng that posterior λ draws are "close to n^2.5" is contradicted by the project's own stored runs (2e3 against 5.6e6 at n = 500). This must be corrected on Friday.

**Overclaimed.**
1. **"Oracle-free" (thm:AL, cor:A2L).** The theorem still assumes V* ≤ V̄ at the working order k, which is exactly the assumption Meng called oracle information. Under general noise, random λ does not remove the dependence on k. It removes the dependence of the *prior* on V*, the margins and the noise scale.
2. **"κ may be chosen freely."** The floor constant κ is the same object as the c of Theorem 1. Adaptation to V* holds only for V* ≤ 1/(4κ), and the project's own stored fits imply κ ≲ 3/V* on the VS signal.
3. **"Oracle-free with a growing rate β_n."** The onset is where β_n passes a noise-dependent threshold. With the WRITEUP's own explicit constants that threshold is about 7e10 at k = 2, and β_n ≤ log n. The statement is true and has no content at any real sample size.
4. **"Random λ adapts."** The only prior that carries the headline is P4: floored, not conjugate, never implemented. For the conjugate beta-prime, adaptation is proved only under exact ALD.
5. **Scope.** Every T-11 result is for one quantile level. thm:V1 assumes the data are exactly ALD at the fitted τ, which can hold at no more than one level of a joint fit.

**Meng's story.** "Partly true" is an honest label, but the current wording is too generous. The story as Meng phrased it ("via k") is true only under exact ALD. Under general noise it is false as to k and true only as to the roughness radius and smoother subclasses within order k. Section 5 gives the wording I would use.

---

## 2. T-11, result by result

### 2.1 thm:AL (headline). Verdict: HOLDS WITH FIX. Re-derived.

Statement WU:286–306, proof WU:1840–1889, lemmas WU:1763–1838.

What I checked, step by step:
- **Posterior ratio (WU:1754–1761).** With Q_y(θ) = Q_* + L̂(θ − θ*), the weight w(dσ) = π(dσ)σ^{-n}e^{-Q_*/σ} factors out. Correct.
- **Step 1, two fixed scales (WU:1851–1855).** t ↦ e^{-tL̂} is convex, so t ↦ Z_t(E) is convex and its supremum over [1/s_+, 1/s_-] is at most the sum of the two endpoint values. This removes the data-dependent scale before any expectation is taken. Correct, and it is the step that makes the proof work.
- **Step 2, one denominator (lem:cden, WU:1830–1838).** Jensen gives Z_t(ℝⁿ) ≥ G_n(W′)v₀e^{-tL̄} for every t on the single event {L̄ ≤ (5C₁/4 + 1)x}. Correct.
- **Step 3, scale localization (lem:stencil, lem:scaleloc, WU:1794–1828).** I re-did the stencil count, the Hoeffding bound, and the three exponents. The small-scale exponent is log(4v) − v − 5 with v = H + 8 + |log c_S| ≥ 8, which is below −2 as claimed. c_S in the theorem (WU:301) equals the lemma's a_τc₀2^{-(r+1)}. Correct.
- **Step 4, rescaling (WU:1864–1883).** The Jacobian gives s^r ν_{sλ}. The rescaled problem has margins (L/s, s f̲, s f̄), floor sκ, and K(λ′) = s^{-1/r}K(λ). The witness u°/s satisfies both inequalities of (Hx) with x_s = max(1, s^{-2})x. The event inclusion uses max(s², 1/s)/max(s, s²) = max(1, s^{-2}). The under-smoothing step needs b s^{1/r} ≥ b_*(k, s f̲) at both endpoints; at s_+ this follows because b_* is nonincreasing in the margin. All correct.
- **Base machinery (lem:den, lem:local, lem:shell, lem:under, WU:1051–1183).** Re-derived, including K ≤ 1 in lem:den, the β_J bounds, and both probability sums in lem:under(i).

**Fix (MINOR, = R0 F12).** J_o ≤ m needs m₀x = o(n), not m₀x ≤ n (WU:1789). The factor 4 is missing where C_H n^{-1/(2r)} is converted to 1/x (WU:1889); the theorem statement's C′ = C + C_H C_x is right. lem:under(ii)'s onset must include the localization threshold.

**Findings on what the theorem means.** These are mine and are not in R0.

| # | Severity | Finding | Where |
|---|---|---|---|
| N1 | **MAJOR** | The hypothesis "V* ≤ V̄" is still in the theorem. V̄ enters the localization step (κV̄/(4√n) ≤ 1/2). So the guarantee uses the same information about k that Theorem 1 uses. "Oracle-free" is true of the prior only. | WU:287, WU:1089–1091 |
| N2 | **MAJOR** | κ is not free in any practical sense. Row (b) needs κV* ≤ 1/4 (WU:350, 384). Beyond that the radius grows like (κV*)^{2−1/r} (WU:412). The WRITEUP itself computes that a floor would bind on VS unless κ ≲ 3/V* (WU:992). So κ plays the role of c in Theorem 1, and the claim "constants (κ, v) that may be chosen freely" (WU:86) is asymptotic only. | WU:86, 350, 412, 992 |
| N3 | **MAJOR** | The radius multiplier M and the scale endpoint s_- are fixed by H, τ, L, f̄. With the stated constants at k = 2, τ = 1/2, f̄ = 1, H = 2: c_S ≈ 3.1e-5 and s_- ≈ 3.7e-7. These are proof artefacts, but they drive N4. | WU:301–304 |

### 2.2 cor:A2L (P4, adaptive rows). Verdict: HOLDS. Re-derived.

Statement WU:373–391, proof WU:1903–1913.

- Tail: P(Y > z) ≤ 2^v e^{-β z/2}, so b = β_n/2 and C_G = 2^{v+1}. Correct.
- Window: mass ≥ c(β_n u)^v e^{-2^{1/r}β_n u}, so B = C_{v,r}β_n. The window lies inside the truncation because λ*/2 ≥ ℓ_n in each row. Correct.
- (L4a′): with A = C_{v,r} + 4(D₀ + 2), bA/2 ≥ D₀ + B/4 + 2 for every β_n ≥ 1. Correct.
- Rows: I re-did the exponent arithmetic for (a) and (b). 2r²/(2r+1) − (r − 1/2) = 1/(2(2r+1)) > 0, so the Sobolev target sits above the floor. Correct.

| # | Severity | Finding | Where |
|---|---|---|---|
| N4 | **MAJOR** | Case (ii), the "oracle-free" case, holds once β_n/2 ≥ s_-^{-1/r} b_*(k, s_- f̲). With the footnote constants (WU:266) and N3's s_-, at f̲ ≤ 1: U ≥ 1024/(s_- f̲)² ≈ 7e15, b_* ≥ 2√(2U) ≈ 2.4e8, s_-^{-1/3} ≈ 139, so the threshold is about 7e10. The corollary requires β_n ≤ log n. So n₀ exceeds e^(7e10). The claim is formally correct and says nothing at any real n. Order-of-magnitude arithmetic, mine. | WU:266, 376–377, 1913 |
| N5 | **MAJOR** | Case (i), fixed β, needs a threshold that depends on f̲ and on the H of (M). R0 F7 covers this; the statement already says so. Together with N4, there is no version of the adaptive result that is both oracle-free and non-vacuous at practical n. | WU:376, 403 |
| N6 | **MAJOR** | P4 is not conjugate (WU:869) and needs a floor. It has never been implemented or run. The conjugate floored beta-prime (P3) fails (L4a′), and its learned-σ adaptive rows are OPEN (WU:523). | WU:523, 869 |
| N7 | MINOR | Row (c) radius is β_n z_n/n with z_n ≥ (log n)², and the tail C/z_n does not vanish unless z_n → ∞. "Nearly 1/n" (WU:86) should carry both factors. | WU:385 |

### 2.3 thm:A (fixed σ, floor). Verdict: HOLDS (L4a or vacuous trigger); HOLDS WITH FIX as CONDITIONAL (L4b). Re-derived.

Statement WU:320–328, proof WU:1185–1231.

- Case 2: I re-derived each of the four terms of M and the three events. Correct.
- Case 1 (L4b), lem:lr (WU:1115–1138): the decomposition e^{-ℓ} = e^{zζ} − e^{zζ}(1 − e^{-R}) and the sign of zζ on {R > 0} are right, and the final bracket is right.
- **Fix (MINOR, = R0 F9).** The sentence "no atom in [−L, L]" is false under A/B; only P(Z = 0) = 0 is needed and used.

**Observation (not in R0).** L4b reads σ₀f̲ > τ(1−τ). A user who fixes σ₀ conservatively large meets it. For Gaussian noise of standard deviation s at the median this is σ₀ > 0.63 s. So a fixed, conservative σ₀ with a floored beta-prime is a conjugate configuration with a proved (conditional) adaptive theorem. It is the cheapest route to "theory for a samplable prior under general noise". It is not the paper's method, which learns σ.

### 2.4 cor:A1 and cor:A1L. Verdict: HOLDS. Re-derived.

WU:334–340, 363–371; proofs WU:1235, 1901. The trigger is vacuous in both: K(ℓ_n) ≤ Ax holds with A = q^{1/r}/4 for A1L and with A ≥ q for A1. Both give the Theorem 1 rate and nothing more, which the WRITEUP says (WU:418).

### 2.5 thm:V1 (exact ALD, no floor). Verdict: HOLDS WITH FIX. Re-derived in the main steps.

Statement WU:533–544, proof WU:1465–1558, lem:trans WU:1298–1344.

- lem:trans: the AM–GM step, |u+w| + |u−w| = 2max(|u|,|w|), the Jensen step and the concavity bound 4v_tφ/e ≤ C n^{-(2r-1)/4} are all correct.
- lem:mass, BV row: h^{2r}‖w‖² ≤ CV²d checks out.
- Steps 4–6: the prior-predictive identity, the contrast test for λ < δ₀h^r, and the scale identification through disjoint stencils are correct. The prior enters only through L1 and the one window mass, so the general L1–L2 form is right.
- **Fix (MINOR, = R0 F10).** In lem:trans Step 2 the first nonzero entry of column s_j is at i = j + r, not j + 1 (for r = 2 the column starts 0, 0, 1, 2, …). The residual vector still has norm one, so nothing downstream changes.

| # | Severity | Finding | Where |
|---|---|---|---|
| N8 | **MAJOR** | The hypothesis is i.i.d. exact ALD at the fitted τ with one common σ_*. Data cannot be ALD at two different levels, so V1 covers at most one level of a joint fit. The paper's designs are heteroscedastic and not ALD. V1 is the only place where the beta-prime prior is proved to adapt. | WU:534, 874 |

### 2.6 prop:B (no adaptation at the floor order). Verdict: HOLDS. Re-derived.

WU:478–485, proof WU:1274–1288, lem:rsb WU:1249–1273. I checked K₀ ≥ (κ′²c₀)^{-1/(2r-1)} n^{1/(2r)} by the exponent identity (r − 1 + 1/(4r))·2/(2r−1) = (2r−1)/(2r).

Scope (MINOR, = part of R0 F7): fixed unit scale; it needs the upper-tail hypothesis on G_n; it bounds posterior *spread*, not the error of an estimator built from the posterior.

### 2.7 prop:B1 (learned σ fails without a moment). Verdict: HOLDS. Re-derived.

WU:436–444, proof WU:1936–1958. The evidence bound, the small-scale bound and the intercept argument (density sup ≤ √n/(2σ), interval length 4√n) are correct. The law has tail index 1/8, so it is extreme; it shows the need for *some* tail control, not that the order 1 + 1/(2r) is needed law by law (the WRITEUP says this at WU:459).

### 2.8 prop:C (fixed σ, mass near a constant). Verdict: HOLDS.

WU:487–497, proof WU:1600–1636. (b) re-derived: the evidence comparison, ‖Dθ̃‖₁ ≤ 2^r T N_b, and (1/4)ℓTN_b ≥ 3(C+1)n. (a) limit value −1.168 at r = 1 re-computed. (c) skeleton checked. Note f̲ = 1/4 = τ(1−τ) in (b), so L4b fails exactly at its boundary, which is consistent with thm:A.

Scope (MAJOR as wording, = R0 F5): all three parts are at the median; "at every τ" (WU:914) is not proved.

### 2.9 prop:D (learned σ, no floor). Verdict: HOLDS WITH FIX to the interpretation. Re-derived.

WU:499–508, proof WU:1638–1687. lem:crit re-derived. (a): R ≤ 7/32, X̄ = 9/32, ϑ < 0.85. (b): E ρ_τ(y) ≈ 0.0482, E|(Dy)_j| ≤ 0.4238, 2tR = 0.0403 < 0.043. (c): R ≥ 2q.

**Fix (MINOR, = R0 F6).** With class constants fixed first, the refuted window constants are d f̲/τ ≤ c ≤ d·min{f̄/τ, 1/L}, d = 32w/9. I re-derived this; the Sheet has it right.

### 2.10 prop:fg (current Gamma(a₀, b₀) is slow). Verdict: HOLDS. Re-derived.

WU:784–796, proof WU:1587–1595. h^{r+1} = n/b₀ balances the prior cost b₀h^r against the small-ball cost n/h. The lower bound via lem:contrast is correct.

| # | Severity | Finding | Where |
|---|---|---|---|
| N9 | **MAJOR** | The result is asymptotic at fixed b₀ and assumes exact ALD. It should not be reported as a description of the paper's fits. At n = 500, b₀ = 1e-3 the rate (b₀/n)^{1/4} is 0.038, while V*^{1/3}n^{-5/6} is 0.11 for VS and 0.030 for S. So at the paper's sizes the fixed Gamma does not yet bind on VS and is borderline on S. The stored λ values agree: they sit 1–2 orders below the cap (WU:992). My arithmetic; a heuristic comparison of rates without constants. | WU:796, 992 |

### 2.11 prop:tlg (beta-prime meets L1–L2). Verdict: HOLDS WITH FIX. Re-derived.

WU:565–581, proof WU:1560–1573. The marginal, the exact mass βu/((β+u)(β+2u)), and the floored density bound are correct. Fix (MINOR, = R0 F13): "mass below the floor tends to one" is for fixed β only.

---

## 3. The 18 R0 findings

All 18 were accepted by the Theory head (`rounds/R0/head_rulings.md`). My check of each:

| F | Real? | How I checked | Ruling right? |
|---|---|---|---|
| F1 prop:em is not an equivalence | Yes | Re-derived the bounded example: ratio ≥ 0.1e⁵ at shift 10 with local density 4 | Yes |
| F2 "same law" and MAP contrast overstated | Yes | WU:89 claims "for every prior above the floor" on the fixed-σ side; cor:A1 needs window mass | Yes |
| F3 σ̂λ̂ is unbounded | Yes | Re-derived the y = T·e₁ example | Yes |
| F4 prop:moment tightness label | Yes | b_* threshold depends on H through s_-(H) (WU:278) | Yes |
| F5 prop:C/D quantifiers | Yes | C is at the median only; WU:914 says "every τ" | Yes |
| F6 prop:D admissible interval | Yes | Re-derived the two-sided interval | Yes |
| F7 L2 "always needed"; λ concentration | Yes | WU:98 against O6 (WU:157); WU:77 "the posterior of λ finds it" is not proved | Yes; the most important one |
| F8 ASIS with b integrated; P4 at U = 0 | Yes | Standard; P4 tail λ^{m−s_K/r−1} is not integrable at U = 0 | Yes |
| F9 atoms in lem:lr | Yes | A/B are anchored at the quantile only | Yes |
| F10 lem:trans index | Yes | r = 2 column check | Yes |
| F11 rem:kappaV tail constant | Yes | ne_o² ≥ (4κ)^{-1/r}d against nε² = W(V*)d | Yes |
| F12 thresholds and factor 4 | Yes | See 2.1 | Yes |
| F13 table cells | Yes (rows 2, 6 checked; rows 4, 4F, 5 plausible) | WU:714, 721 | Yes |
| F14 centre constant | Yes | WU:96 says "smallest ball"; the construction gives 12 | Yes |
| F15 stored-value ratios | Yes | WU:992 reads a ratio of raw penalties as over-smoothing "by 2500" | Yes |
| F16 merge-record scope | UNVERIFIED | I did not read WU §10 (2113–2150) | — |
| F17 "oindent" typo | Yes | WU:563 | Yes |
| F18 O2(i) qualification | Logic yes; subcase UNVERIFIED | cor:A1L already gives trend consistency for P3 under (M). The quantitative subcase is a sketch with no written proof | Yes: keep it out of the claims |

**What R0 missed.** R0 audited proofs and local wording. It did not test the headline framing. N1–N9 above are not in R0. None is a proof error; all bear on what may be said to Meng.

---

## 4. Does THEOREM_SHEET_v2 state only what the WRITEUP proves?

Mostly yes. Its statements of AL, A2L, A, A1, A1L, V1, V2′, B, B1, C, D, tlg and the centre match what the WRITEUP's proofs give once the R0 fixes are applied. I compared them statement by statement (Sheet:56–144, 180–227).

Exceptions:

| # | Severity | Finding | Where |
|---|---|---|---|
| S1 | **MAJOR** | The Meng paragraph says the deterministic rule's "guarantee assumes bounded V* at the chosen order", then says floored P4 "is oracle-free at a factor β_n". thm:AL carries the same V* ≤ V̄ hypothesis (Sheet:56). The asymmetry misleads. | Sheet:262 |
| S2 | MINOR | The Sheet is ahead of its source: it states the R0-corrected forms (D interval, one-directional prop:em, tail constants) that the WRITEUP text at 82b7bb0 does not yet contain. Resync after finalisation. | Sheet:136–140, 193–197 |
| S3 | MINOR | "Averaged uniform integrability gives an o(1) loss tail": the WRITEUP proves the non-averaged version only (WU:429, 1923). | Sheet:104 |
| S4 | MINOR | O2(i) records "a quantitative interval follows for the bounded calibrated i.i.d. example". No proof of this is written anywhere. Label it a conjecture or drop it. | Sheet:152 |
| S5 | MINOR | The Sheet does not say that all results are single-level, nor give the onset caveat N4. | Sheet:64–71 |

---

## 5. Meng's story: is "partly true" honest?

The label is honest. The supporting sentences are not yet.

Meng's claim has two halves. My reading of each, against what is proved:

**"Deterministic λ uses oracle information via k."**
- To run the rule: false. Any c > 0 works (prop:q1, a reading of Theorem 1's quantifiers).
- To claim the rate: true. The guarantee is over {V* ≤ V̄} at the working order.
- prop:B adds that the fixed-scale posterior keeps spread n^{-1+1/(2r)} even on polynomials.

**"Random λ adapts without it."** This splits three ways.

| Setting | Does random λ remove the dependence on k? | Status |
|---|---|---|
| Exact ALD, no floor, any L1–L2 prior (beta-prime included) | **Yes** for k chosen too large: one fit gets n^{-(2s−1)/(2s)} for every s ≤ r. No gain for k too small. | thm:V1, holds |
| General A/B noise, floor, P4, (M), σ learned | **No.** Still assumes V* ≤ V̄ at order k. Gains only on smoother subclasses inside order k (Sobolev-type, small V*, polynomials). Rougher truths: OPEN (O4). | thm:AL, cor:A2L, hold |
| General A/B noise, no floor | Can be inconsistent. | prop:C, prop:D, hold |
| The paper's configuration (σ learned, Gamma(a₀,b₀), no floor, Gaussian/mixed/Beta noise) | Nothing proved. | O2, open |

So the floor and K(λ) = nλ^{-1/r} do encode k, but that is the smaller problem: they encode the *working* k, which the user chooses anyway. The larger problem is N1: under general noise the theorem's own hypothesis is the bounded-V* condition Meng objected to. The floor then caps what can be adapted to (N2), and the "oracle-free" variant has an astronomically late onset (N4).

**Wording I would send.** "Under a correctly specified likelihood, a prior on λ adapts to a working order chosen too large, with no knowledge of the true order or radius; a deterministic λ provably cannot. Under general noise this fails without further structure. With a lower bound on λ of the Theorem 1 order, a prior on λ keeps the Theorem 1 rate and improves it on smoother truths, but it still assumes bounded variation at the working order. Whether the method as run adapts under general noise is open."

That is a real result and a real open problem. It is not yet the JASA/AoS story.

---

## 6. The paper's theory (paper/sections)

| # | Severity | Finding | Where |
|---|---|---|---|
| P1 | — | The gap between the fixed-λ/σ theorems and the samplers' priors is stated honestly in four places. No change needed to the scope statement. | abstract.tex:2; introduction.tex:23; theory.tex:124; discussion.tex:8 |
| P2 | — | Lean doc matches the paper's Theorem 1: λ = c·n^{(2k+1)/2}, radius, tail C·n^{-1/(2k+2)}, constants chosen before n, τ, the laws and θ*. Lean adds measurability. The prior does not involve σ in the paper, Lean or T-11; they agree. | lean/docs/statements.md §1–2; theory.tex Theorem 1; methodology.tex:20 |
| P3 | **MAJOR** | §3.4: "b₀ … matters only … for trends that are nearly polynomials of degree k". In the theorem's own class every truth is of this kind: V* ≤ V̄ means ‖Dθ*‖₁ ≤ V̄n^{-k} → 0. At n = 1000, k = 2 and VS, ‖Dθ*‖₁ ≈ 7e-3, the same order as b₀ = 1e-3. The paper's own practice confirms b₀ matters: it is set per signal (1e-3 for VS, 5e-4 for S). | theory.tex:120; simulations.tex:19 |
| P4 | **MAJOR** | §3.4: "no penalty has to be selected by cross-validation or by an information criterion". Literally true. But on the air simulation b₀ is chosen from a grid by a rule that uses MSE against the known truth, then carried to the real data. The selection moved from λ to b₀. | theory.tex:124; air_simulation.tex:11 |
| P5 | MINOR | Appendix B names f̲ as small for Beta noise at τ = 0.05. The table gives f̲ = 0.500 and f̄ = 10.74 there; the extreme constant is f̄. Confirmed. | appendix_assumptions.tex:42, 81 |
| P6 | MINOR | §3.4 says σ concentrates near the mean check loss "when that average is finite". T-11 supports this only conditionally on trend consistency (prop:scaleid(b)) and shows it fails with heavy tails (prop:B1). The paper's sentence is compatible; it should not be strengthened. | theory.tex:122 |

UNVERIFIED in this section: Theorem 2 against the Lean doc §3 (I did not read statements.md past line 80); the appendix proofs themselves (I took the appendix lemmas F1–F8 as quoted, and checked only that Lemma sb and Lemma qshift are stated for general λ and ϱ, appendix_theory.tex:136, 150); any Lean build claim.

---

## 7. Cross-cutting: T-11 against claims the paper already makes

1. **The air prior Gamma(n, b₀).** A priori it is a near point mass at n/b₀ with relative width n^{-1/2} (WU:720). Its conditional is Gamma(2n − r, b₀ + ‖Dθ‖₁), so λ ≤ about 2n/b₀: 1.7e6 at n = 8640, against n^{2.5} = 6.9e9. It is in effect a deterministic penalty of order n chosen through b₀. No T-11 result and no paper theorem covers it. The paper must not cite either for the air results. (MAJOR if cited; currently the paper does not.)
2. **"λ draws are close to n^2.5".** False by the record: medians 1.7e3–2.2e3 at n = 500, mean 7.3e4 at n = 2000 (`STORED_LAMBDA_FACTS.md`). They are about 2.6 and 3.0 times n^{2.5}/V*. Two sample sizes on one design cannot identify an exponent. (MAJOR: a statement already made to Meng.)
3. **A floor would change the fits.** With κ = 1 the floor is about 2,500 times the stored λ on VS. So the headline theorem's prior is not a small modification of the method; results under it are unknown. (MAJOR)
4. **Extreme levels.** prop:D shows learned σ with no floor can be inconsistent at extreme τ under clustered noise. D(a) needs τ ≤ 2^{-(r+4)} = 0.0078 at k = 2, just below the paper's τ = 0.01; D(b) is at τ = 0.05. Neither law is the air design. This is a caution about the regime, not a refutation of any paper result. (MINOR)
5. **Joint method.** Nothing in T-11 concerns the non-crossing joint posterior. (MAJOR as scope, for a paper titled "Joint".)

---

## 8. Ranked action plan

Effort is agent or person time, and is my estimate.

| Rank | Owner | Action | Effort |
|---|---|---|---|
| 1 | Theory + HQ | Rewrite the Meng answer along Section 5. Remove "oracle-free" as a headline word; say what the prior needs and what the guarantee assumes. Apply N1, N2, N4, N8 to the WRITEUP summary and to Sheet §9. | 1–2 h |
| 2 | HQ → Felipe | Correct the n^2.5 statement to Meng, with the two stored numbers. | 15 min |
| 3 | Theory | Finalise the WRITEUP: the 18 R0 fixes plus N7 and the scope notes. Start from 82b7bb0. | 3–4 h |
| 4 | Theory | Blind round R1 on the core subset (AL, A2L, A, A1/A1L, V1, B, B1, C, D, fg, tlg). Reviewers must not include the A2d author on AL/A2L. Give reviewers this file only after they report. | 1 day |
| 5 | Felipe (decision) | Choose the method the paper will stand on. Options: (a) keep Gamma(a₀,b₀), state adaptation as open; (b) beta-prime, no floor: conjugate, theory only under exact ALD; (c) floor + P4: theory under A/B and (M), not conjugate, never run; (d) fixed conservative σ₀ + floored beta-prime: conjugate, conditional theory (2.3). | decision |
| 6 | Theory | Attack the open problem that matters: learned σ under A/B for a conjugate prior. First O2(i) (floored beta-prime, starting from R0 F18's route), then O2(iv) (no floor, Gaussian and mixed-normal designs). | days to weeks; outcome uncertain |
| 7 | Writing (on Theory's wording) | Fix §3.4 sentences P3 and P4, and Appendix B P5. Keep T-11 out of the paper until R1 is clean. | 30 min |
| 8 | Engineering | After decision 5: implement the chosen prior and pilot it. Before that, with Felipe's compute OK, measure posterior λ at four or more n on two signals to test λ ≈ c·n^{2.5}/V*. | 1–2 days + compute |
| 9 | Theory | Resync Sheet v2 to the finalised WRITEUP; fix S1–S5. | 1 h |
| 10 | Lean | One reproducible rebuild with archived log and axiom output before any external "machine-checked" claim. No T-11 Lean scope until R1 is clean. | under 1 h + ~7 GB |
| 11 | Engineering | One sampler version for every table, with R̂/ESS gates, once the prior is frozen (from Engineering's own analysis; outside my scope, listed because it depends on 5). | per Engineering |
| 12 | Theory | Lower priority opens: O5 (minimal floor), O4 (k too large under A/B), O6. | open-ended |

### What can honestly go to Meng on Fri 12-04

As a pre-review status, with "one internal audit plus one independent re-derivation; no blind round":
- Theorems 1 and 2 at fixed λ and σ.
- The answer to his first question: Theorem 1's λ needs no oracle constant; its guarantee assumes bounded variation at the working order; the posterior at that λ cannot do better even on polynomials (prop:B).
- The negative results: under general noise a prior on λ with mass near constants can be inconsistent (prop:C, prop:D); learning σ needs a tail condition (prop:B1); the fixed Gamma(a₀,b₀) prior does not adapt asymptotically, under exact ALD (prop:fg).
- The positive results with their true scope: adaptation over orders s ≤ r under exact ALD for any L1–L2 prior, beta-prime included (thm:V1); under general noise with a floor, the Theorem 1 rate for any floored prior and faster rates on smoother truths for P4 (thm:AL, cor:A2L).
- The corrected fact about stored λ.
- The open problem, stated as open: the method as run under general noise.

### What cannot go

- "Random λ adapts without oracle information" as a theorem about the method.
- "Oracle-free" without the qualifications N1, N2, N4.
- Any statement that T-11 is reviewed or "perfectly worked out".
- Any claim about the paper's actual configuration, the air prior, or the joint posterior.
- prop:fg as a description of the current fits (N9).
- "Machine-checked" as a currently reproducible fact (no build is possible today; records only).

---

## 9. What I did not verify

- A2d and the other drafts against the merge. I audited the WRITEUP's own proofs, which are self-contained, not their fidelity to `drafts/`.
- WU §8 step table, §10 merge record (F16), and the proofs of prop:sharp, prop:scaleid, prop:centre, prop:map, prop:station, prop:knot, prop:minimax, prop:high, prop:gibbs. Outside the list I was given, apart from the R0 items above.
- Padilla's Theorem 3 and its proof. I relied on the statement as quoted in `BRIEF.md`. No Padilla lemma is used here.
- The paper's appendix proofs and all Lean build and axiom claims.
- prop:C(c) and R0 F13 rows 4, 4F, 5 beyond a skeleton check.
- Every empirical number other than those quoted from `STORED_LAMBDA_FACTS.md` and the paper's tables.

## 10. Note on the working tree

At the end of this audit `git status` showed changes that are not mine: `lean/BQTF/Spec.lean`, `paper/main.pdf`, `paper/sections/simulations.tex`, `writing/W04_Paper/INCONSISTENCIES.md`, and a new `theory/T11_Random_Lambda/rounds/R1/review_astra.md`. I edited none of them and did not read the R1 review. My only write is this file. Line numbers cited for `simulations.tex` are from the version on disk when I read it and may have shifted.
