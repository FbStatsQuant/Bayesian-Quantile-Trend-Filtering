# T21 brief v1.1: summary-vs-statement check

**File checked:** `ASSUMPTIONS_AND_THEOREMS.tex` (v1.1, 6 pages), in this folder.

**Sources, theory (authoritative):**
- `theory/T21_Natural_Prior/PHASE_A_FINAL.tex`, commit 15aa20a (cited as "F l.N");
- `theory/T21_Natural_Prior/rounds/R2/rulings.md`, commit 53b8f6c (cited as "R2 rulings");
- `hq/T21_menu/PLAN_FINAL.md`, item D4 as revised on 12-03, with its learned-σ clause.

`PHASE_A_FINAL.tex` was committed while this version was being written, so the pointers below were switched to it from `rounds/R2/merged.tex`. The two files have the same 781 lines and the same line numbers (`theory/T21_Natural_Prior/PHASE_A_CLOSEOUT.md`). They differ in two ways only, and neither changes a statement: (1) l.511 carries the judge's correction R3-1; (2) the check-status labels follow the rulings ("council-checked" in place of "pre-review" and "single-proposer"). Both differences agree with what the brief already said from the rulings.

**Sources, implementation and next steps:**
- `engineering/E_T21_Proto/README.md` (9dba0be; "README");
- `engineering/E_T21_Proto/ALIGNMENT_REGISTER.md`, v3 (87092ea; "REG");
- `theory/T21_Natural_Prior/SIGNOFFS.md` (0743d44; "SIGNOFFS");
- `theory/T11_Random_Lambda/ENG_THEORY_PLAN.md` ("ETP") and `STATUS_NOTE_2026-12-03.md` ("SN"), for P2;
- the leads' logs `engineering/E_T21_Proto/{P2,P3,P4}/LOG.md`;
- `theory/T21_Natural_Prior/README.md` (9e92211; "T21 README") and `PHASE_B_OPTIONS.md` (c17d23f; "PB").

R1 `merged.tex`, R1 `rulings.md` and R2 `merged.tex` are background only.

"Brief l.N" is a line of `ASSUMPTIONS_AND_THEOREMS.tex`. Verdicts: **MATCH** means the same content as the source (notation may be simplified). **CHANGED-PER-R2** means the brief follows an R2 ruling. After the switch to `PHASE_A_FINAL.tex`, no row needs that second verdict any more; the rows that carried it in the first v1.1 draft are marked "MATCH (was CHANGED-PER-R2)".

## 1. Theory: one row per displayed item

### Setting (brief §1)

| # | Brief item (line) | Source | Ruling | Verdict and note |
|---|---|---|---|---|
| 1 | τ, k ≥ 1, r = k+1, n > r; independent y_i with F_i and τ-quantile θ*_i; E, P under the true law (l.60) | F l.112 | none | MATCH |
| 2 | Working ALD density, check loss ρ_τ, fixed σ₀; a working likelihood only (l.62–66) | F l.114; F l.60 | none | MATCH. The name "asymmetric Laplace" is from the paper. |
| 3 | Laplace prior on the coordinates of Dθ given λ_raw; flat measure on the polynomial part (l.68) | F l.114 | none | MATCH |
| 4 | Unit-scale coordinates; G_n is the law of λ = σ₀λ_raw (l.70) | F l.116 | none | MATCH |
| 5 | V* = n^{r−1}‖Dθ*‖₁; Δ_n²(v) = n⁻¹Σmin{\|v_i\|, v_i²} (l.72) | F l.112 | none | MATCH |
| 6 | ℓ_n = κn^{r−1/2}; d_n = n^{1/(2r)}; headline rate d_n/n = n^{−1+1/(2r)} (l.72, l.77) | F l.118–122 | none | MATCH |
| 7 | p_n = G_n((0, ℓ_n)); a_τ = min(τ, 1−τ) (l.75) | F l.171; F l.118 | none | MATCH |
| 8 | Q_* = σ₀⁻¹Σρ_τ(y_i−θ*_i), written in the original coordinates (l.75, l.77) | F l.120–122 | none | MATCH |
| 9 | κ > 0 fixed, theorems hold for every fixed κ; product default κ = 10⁻⁴ on the raw penalty; unit-scale constant σ₀·10⁻⁴ at fixed σ₀ (l.77) | F l.160, l.673–675 | Q5 (stated at F l.674) | MATCH |

### Assumptions (brief §2.1–2.3)

| # | Brief item (line) | Source | Ruling | Verdict and note |
|---|---|---|---|---|
| 10 | A/B: f̲\|z\| ≤ \|F_i(θ*_i+z) − F_i(θ*_i)\| ≤ f̄\|z\| for all n, i, \|z\| ≤ L; nothing else on the noise (l.83–87) | F l.112 | none | MATCH. "A is the lower bound, B the upper bound" is from `paper/sections/theory.tex`. |
| 11 | Class of truths: V* ≤ V̄ (l.90) | F l.60, l.229 | none | MATCH |
| 12 | Λ0 (l.95) | F l.164 | none | MATCH |
| 13 | Λ1 (l.98–100) | F l.165–168 | none | MATCH |
| 14 | Λ3H (l.104) | F l.170 | none | MATCH |
| 15 | Λ3S(H), residual form, with D₀, C_D, C₁, C₁′; D₀ depends on σ₀ (l.106–114) | F l.171–179; F l.196 | X10(c), resolved | MATCH |
| 16 | Λ3S^∞ (l.116) | F l.180 | none | MATCH |
| 17 | Λ3H ⇒ Λ3S(H) for every H, C_R = 0 (l.120) | F l.185, Lemma 2(a) | none | MATCH |
| 18 | Class-free form: (−log p_n − Hn)/d_n → ∞, with −log 0 = ∞, gives Λ3S(H) with C_R = 1/e; checkable from the prior alone; implied by liminf(−log p_n)/n > H, in particular by p_n ≤ e^{−(H+η)n}. Label NEW, PROVED, council-checked (l.121) | F l.190, Lemma 2(f); F l.187, Lemma 2(c); F l.196 | X10(a), resolved; R2 rulings §3 | MATCH |
| 19 | Λ3S(H) ⇒ liminf(−log p_n)/n ≥ H (l.122) | F l.188, Lemma 2(d) | none | MATCH |
| 20 | Λ3S^∞ ⇔ Λ3S(H) for every H < ∞, C_R = 1, n_S = n_S(H) (l.123) | F l.189, Lemma 2(e) | none | MATCH |
| 21 | Evidence bound: 0 < N_λ(ℝⁿ) ≤ C_ev·e^{Q_*}, C_ev = r!·V_r·a_τ^{−r}; posterior of λ ∝ G_n(dλ)N_λ(ℝⁿ) (l.126–128) | F l.243–248, Lemma 5; F l.128 | none | MATCH |
| 22 | Evidence lower bound on a window [c, 2c]; median, unit scale, zero truth (l.130) | F l.264 | X14, resolved | MATCH |
| 23 | prop:C(b) (l.132–134) | F l.433 (N2) | none | MATCH |
| 24 | prop:C(c): uniform consistency over the A/B class with margins (1, ¼, ¼) forces G_n((0, a_r log n]) = 0 for large n; not a constant-window result, window [c_n, 2c_n] may grow up to c_n ≤ a_r log n (l.135) | F l.435 (N3); F l.511 | R3-1 | MATCH (was CHANGED-PER-R2; F l.511 now carries the judge's sentence) |
| 25 | (T)(H, t): H ∈ [0, ∞), t_n ∈ [0, ∞), t_n → 0, a value t_n ≥ 1 imposes nothing at that index; P(Σρ_τ(y_i−θ*_i) > Hσ₀n) ≤ t_n for every n > r; one H and one t for the class (l.142–146) | F l.198–203 | X1, resolved | MATCH |
| 26 | Meaning of H: the level that Q_*/n exceeds with probability at most t_n; (T) does not bound the mean of that average; a too-small σ₀ raises H, a larger σ₀ lowers it (l.147) | F l.203; F l.761 | X13, resolved | MATCH |
| 27 | (M) ⇒ (T): H = H_M/σ₀, t_n = C_H/d_n, admissible as it stands (l.153) | F l.209, Lemma 4(a); F l.199 | X1 | MATCH |
| 28 | Bounded errors: H = (1−a_τ)U/σ₀, t_n = 0 (l.154) | F l.213, Lemma 4(c); F l.224 | none | MATCH |

### The three round-2 results (brief §2.4) and D4 (brief §2.5)

| # | Brief item (line) | Source | Ruling | Verdict and note |
|---|---|---|---|---|
| 29 | Λ3S(H) sufficient, not claimed minimal; the proof bounds a factor by one, slack of order d_n^{−r/2} (l.159) | F l.196 | X10(b), resolved | MATCH |
| 30 | Prop. R2.3, the claim: "if the headline rate holds uniformly over A/B, or over A/B ∩ (T)(H, t), then the total mass p_n below the prescribed floor κn^{r−1/2} decays at some rate" is FALSE; p_n need not tend to zero (l.159) | F l.491–504 | X11, resolved; R2 rulings §5 | MATCH |
| 31 | Example (a): G_n = ½δ_{ℓ_n/2} + ½δ_{ℓ_n}; p_n = ½ for every n > r; headline rate uniformly over A/B at every τ; Theorem I at floor constant κ/2, κ′ = κ, B₁ = 0 (l.161) | F l.494–496, l.507, l.511 | R2 rulings §3 (checked) | MATCH |
| 32 | Example (b): G_n = (1−e^{−n²})(½δ_{ℓ_n/2} + ½δ_{ℓ_n}) + e^{−n²}E; G_n((0, c)) > 0 for every c; p_n → ½; tail Cn^{−1/(2r)} + t_n on A/B ∩ (T)(H, t) for every H, onset n₀(H); Theorem II(ii) at floor constant κ/2 (l.162) | F l.498–502, l.509 | R2 rulings §3 (checked) | MATCH |
| 33 | Scope: the mass that matters is below the floor the analysis uses (κ/2); prop:C not affected; OPEN (O5): mass at orders above log n and o(n^{r−1/2}), and a converse with the floor quantified (l.164) | F l.511 | R3-1 | MATCH |
| 34 | Label of result (1): the claim FALSE; the examples NEW, PROVED, council-checked (l.157) | F l.511; R2 rulings §5 | none | MATCH |
| 35 | Prop. R2.2, set-up: Λ0; κ > 0; p_n = G_n((0, κn^{r−1/2})); b(κ) = liminf(−log p_n)/n; H ∈ [0, ∞) (l.166) | F l.399 | X12, resolved | MATCH |
| 36 | Prop. R2.2(a): H < b(κ) gives Λ3S(H) at the floor κ whatever (κ′, B₁), and Theorem II(i) if Λ1 also holds there; H > b(κ) makes Λ3S(H) fail for every (κ′, B₁) and every (C_R, n_S) (l.168) | F l.401 | R2 rulings §3 (checked) | MATCH |
| 37 | Prop. R2.2(b): H = b(κ) decides nothing; G_n = p_nδ_{ℓ_n/2} + (1−p_n)δ_{ℓ_n}; p_n = ½e^{−bn−√n} (Λ3S(b) holds) and p_n = ½e^{−bn} (fails); Λ0; Λ1 with κ′ = κ, B₁ = 1 at every n > r; b(κ) = b (l.169) | F l.402 | R2 rulings §3 (checked) | MATCH |
| 38 | Meaning of R2.2: b(κ) belongs to the prior and the analysis floor together; at a named floor the guarantee is conditional on the class (H < b(κ)); Gamma with shape c_a·n and mean 2κn^{r−1/2} has b(κ) = c_aψ(½) (l.171) | R2 rulings §5 (row "Λ3S at a named floor"); F l.370; F l.366 | X12 | MATCH |
| 39 | Lemma R2.1: ψ(x) = x − 1 − log x; Y ~ Gamma(a, 1), a ≥ 4: c_Γ·a^{−1/2}e^{−aψ(½)} ≤ P(Y ≤ a/2) ≤ e^{−aψ(½)}, c_Γ = √(2/π)·e^{−2−1/48} (l.173–176) | F l.375–378 | X5(a), resolved; R2 rulings §3 | MATCH |
| 40 | Lemma R2.1, consequence: G_n = Gamma(a_n, b_n), a_n ≥ 4, mean 2κn^{r−1/2}: ψ(½)a_n ≤ −log p_n ≤ ψ(½)a_n + ½ log a_n + log(1/c_Γ) (l.177–180) | F l.379–383 | same | MATCH |
| 41 | Upper bound EXISTING (lem:grow(b)), lower bound NEW; for the menu's Gamma, −log p_n = ψ(½)·n log(en) + O(log n) (l.181–182) | F l.396; F l.572 (Prop. 16(b)) | R2 rulings §3 | MATCH |
| 42 | Label of the three results: NEW, PROVED, council-checked (l.157) | F l.396, l.410, l.511; R2 rulings §3 | none | MATCH |
| 43 | Tuning-free; learned-σ clause; natural (l.186–189) | PLAN_FINAL D4; quoted at F l.358; F l.521; cor:A1L sentence F l.662, l.668 | R2 rulings §3 | MATCH (paraphrase, all clauses kept) |

### Theorems (brief §3)

| # | Brief item (line) | Source | Ruling | Verdict and note |
|---|---|---|---|---|
| 44 | Theorem I: hypotheses, display, dependence of M, C_I, n_I (l.194–200) | F l.228–234 | none | MATCH |
| 45 | Theorem I label: PROVED in T-11 v1, EXISTING; onset far above practical n at κ = 10⁻⁴ (l.202) | F l.235 | none | MATCH |
| 46 | Theorem II hypotheses and C₋ (l.205–207) | F l.270–273 | none | MATCH |
| 47 | Theorem II(a) (l.211–212) | F l.276–277 | none | MATCH |
| 48 | Theorem II(b) (l.213–214) | F l.278–279 | none | MATCH |
| 49 | Form (i), fixed level (l.216) | F l.281 | none | MATCH |
| 50 | Form (ii), default (l.218) | F l.283 | none | MATCH |
| 51 | Dependence of constants; n₀ through (κ, κ′, B₁, n₁, n_S), on H only through n_S; under Λ3H the statement is Theorem I; form (ii) not uniform over H (l.220) | F l.285 | X3, resolved | MATCH. One derived sentence of F l.285 is left out (§5). |
| 52 | Theorem II label: NEW, PROVED, council-checked, fixed σ₀ only (l.223) | F l.287; R2 rulings §5, §6 | none | MATCH (was CHANGED-PER-R2; F l.287 now says "council-checked (R1)") |

### Status line and table (brief header and §4)

| # | Brief item (line) | Source | Ruling | Verdict and note |
|---|---|---|---|---|
| 53 | Status: assumption set, Theorems I/II and the menu settled for the headline rate at fixed σ (l.56) | F l.55, l.101; R2 rulings §6; `hq/T21_menu/ASSUMPTION_TRACKER.md` l.12 | judge | MATCH |
| 54 | Row 1, P2 (l.234) | F l.525–530; tab:verif F l.639 | none | MATCH |
| 55 | Row 2, P3; default (1, 1, 1000) on raw λ (l.235, l.249) | F l.532–542; F l.683 | Q3 | MATCH |
| 56 | Row 3, P4; any fixed b_K; conclusion EXISTING, window NEW; headline rate only (l.236, l.249) | F l.544–554; tab:verif F l.641 | X15, resolved | MATCH |
| 57 | Row 4, log-uniform: density {λ log(√n/κ)}⁻¹ on [ℓ_n, n^r] for n > max{r, κ²}; G_n = δ_{ℓ_n} for r < n ≤ κ²; Λ0, Λ3H at every n > r; no early index when κ² < r+1, as at the default κ (l.237, l.249) | F l.556–566 | X2, resolved | MATCH |
| 58 | Row 5, Gamma with shape a_n = n log(en), mean 2ℓ_n: p_n ≤ e^{−ψ(½)a_n}; Theorem II(ii); natural only in a weak sense (l.227, l.239, l.250) | F l.568–574, l.592; tab:verif F l.643 | X9, resolved | MATCH |
| 59 | Row 6, ramp-Pareto: knee ϱ_n = 2ℓ_n, ramp exponent a_n, tail index α > 0, default α = 1; density ∝ λ⁻¹min{(λ/ϱ_n)^{a_n}, (λ/ϱ_n)^{−α}}; p_n = α2^{−a_n}/(a_n+α) ≤ 2^{−a_n}; tuning-free yes (default α = 1); non-standard family, one-dimensional draw (l.240, l.250) | F l.596–601, l.606; tab:verif F l.644 | X4, resolved | MATCH |
| 60 | Laplace witness: p_n ≤ e^{−ℓ_n}, covered by Theorem II(ii); a witness outside the menu, not assessed as natural (l.250) | F l.612–622; tab:verif F l.645 | X9, resolved | MATCH |
| 61 | Negative control (a): no floor and G_n([c,2c]) ≥ e^{−o(n)} for every fixed c; "headline rate holds under A/B" FALSE at τ = ½; a constant-window result; the list of priors (l.241–242, l.251) | F l.625, l.631; tab:verif F l.647 | X6, resolved | MATCH |
| 62 | Negative control (b): G_n((0, a_r log n]) > 0 infinitely often; "consistent uniformly over A/B" FALSE at τ = ½, margins (1, ¼, ¼); not a constant-window result; a failure of uniformity, not of Λ3S (l.243, l.251) | F l.626, l.631, l.511; tab:verif F l.648 | R3-1 | MATCH (was CHANGED-PER-R2) |

## 2. Implementation status and next steps: one row per item (brief §5–§6)

| # | Brief item (line) | Source file and line | Verdict and note |
|---|---|---|---|
| I1 | Five prototype leads (l.256) | README l.3 | MATCH |
| I2 | P2, P3, P4: prior on the raw penalty, independent of σ; κ = 10⁻⁴; σ learned (l.258) | README l.51; REG l.58–59 (R1, R2); SIGNOFFS l.17, l.43–44 | MATCH |
| I3 | Defaults: P2 a₀ = b₀ = 1; P3 (1, 1, 1000); P4 shape 1 and rate 1 on K(λ), headline rate only (l.258) | README l.52–54; REG §3 items 1–3; SIGNOFFS l.17, l.43, l.45 | MATCH |
| I4 | What a kernel test and a statement-level sign-off are (l.260) | REG §2 intro (l.106 ff.); SIGNOFFS l.3 | MATCH |
| I5 | P2: T-11 kernel sign-off of P1/P2 (truncated draw, floored ASIS), final on 2026-12-02 when the clean suite, job 3038003, passed; no separate T21 entry (l.262) | ETP l.332 (signed off, conditional), l.370–375 (suite passed; sign-offs FINAL); SN l.48; SIGNOFFS holds only G1 and G2 | MATCH. **Differs from the order:** the order said "signed off by TD at statement level" for all three. P2 has a kernel sign-off from T-11, not a T21 statement-level entry. The brief says so. |
| I6 | P3: test 14 passed; TD statement-level sign-off, 2026-12-03, gate G2, commit c711fcc (l.263) | P3/LOG l.46; SIGNOFFS l.5; `git log -- SIGNOFFS.md` (c711fcc, 2026-12-03); REG l.39 | MATCH |
| I7 | P4: gate tests passed (job 3051687); TD statement-level sign-off, 2026-12-03, gate G1, commit 0743d44; both gates closed per the register (l.264) | P4/LOG l.85; SIGNOFFS l.25, l.30; `git log -- SIGNOFFS.md` (0743d44, 2026-12-03); REG l.39, l.43 | MATCH. Register v1 (df42734, a117e33) listed G1 as open; v3 (87092ea) lists both as closed. |
| I8 | Register: 0 misalignments, 0 type-2 gaps, 17 type-1 gaps; no bug found (l.267) | REG l.36–38, l.41 | MATCH. Counts verified: rows R1–R17 are all type 1; §6 of v3 adds advisory suggestions A1–A4 and I1–I10, not register rows. |
| I9 | Gloss of type 1 and type 2 (l.267) | PLAN_FINAL l.87 | MATCH |
| I10 | Type-1 gap, learned σ: Theorem I fixes σ₀, the code samples σ independent of λ; bridge cor:A1L under (M) (l.269) | REG l.58 (R1) | MATCH |
| I11 | Type-1 gap, finite MCMC (l.270) | REG l.60 (R3) | MATCH |
| I12 | Type-1 gap, units of y: raw-penalty coordinates, default κ not unit-equivariant, accepted on D4's two conditions; both now written in the three leads' logs; the paper's write-up still owes the two sentences (l.271) | REG l.59 (R2), l.44; P2/LOG l.41–42; P3/LOG l.25–27; P4/LOG l.9–11 | MATCH. **Differs from the order:** register v1 said the two conditions were "not yet discharged in writing". Register v3 says they are now written in the leads' logs. The brief follows v3. |
| I13 | SF-G and SF-RP: soft floor, fixed σ only, ramp-Pareto at α = 1; under construction (l.274) | README l.10–11 | MATCH for the leads and "σ fixed only". "Under construction" is WD's status line; the README has no status word (see §6). |
| I14 | Pass rule: MSE ≤ 1.05 × that of the reference Gamma arm G; split-R̂ ≤ 1.01; pooled ESS ≥ 400 (l.276) | README l.34 | MATCH |
| I15 | Pilot results pending; none quoted (l.276) | WD's order (HQ); REG §4 title ("heads-up only; no reader was run") | MATCH with the order. No per-chain or pilot number is in the brief: checked by searching the text for the register's ratios and for "MSE ratio". |
| N1 | No theorem covers anything faster than the headline rate for what the prototypes run (l.282) | PB l.11 | MATCH |
| N2 | Track B1, in progress, round 1 launched: a "key property" (KP) giving the faster rates, at fixed σ (l.282) | T21 README l.39; PB l.15 ff.; commit 9e92211 ("B1 R1 launched") | MATCH |
| N3 | Track B2, in progress, round 1 launched: ψ = σλ with σ learned; would make the default κ unit-free and remove the units gap (l.283) | T21 README l.40; PB l.45; commit 9e92211 ("B2 R1 launched") | MATCH |
| N4 | Track G-L, queued next: learned σ with a soft floor, the analogue of cor:A1L for Λ3S (l.284) | T21 README l.41; PB l.35 | MATCH. **Differs from the order:** the order said to label G-L "in progress". The README says "queued next"; the brief follows the README. |
| N5 | Necessity at τ ≠ ½: nothing proved for the sub-floor results; slotted between the rounds of B1; prop:B at every τ, a spread lower bound, not a necessity statement (l.285) | F l.763; F l.514–515; T21 README l.39 | MATCH |
| N6 | O5 parked: nothing proved for mass between log n and n^{r−1/2} (l.286) | F l.762; T21 README l.41 | MATCH |

## 3. The six changes first ordered for v1.1, and the widening

| # | Order | Where in the brief | Done |
|---|---|---|---|
| 1 | X1 as R2 ruled | l.142 (t_n in [0, ∞), "a value t_n ≥ 1 imposes nothing at that index"); l.153 (t_n = C_H/d_n, no min{1, ·}); l.147 (H an exceedance level, not a mean) | yes |
| 2 | Λ3S: residual, class-free and Λ3S^∞ forms; sufficient, not minimal, not necessary; Prop. R2.3 with both counterexamples | l.106–123; l.159–164 | yes |
| 3 | Ramp-Pareto default α = 1 | l.240, l.250 | yes |
| 4 | Log-uniform early-index branch | l.237, l.249 | yes |
| 5 | Status line: Phase A settled | l.55–56 | yes |
| 6 | N3 not under "constant windows" | l.135 (explicit sentence); l.251 (first control constant-window, second not); l.285 (no window wording); l.149 and the table rows l.242–243 were read too | yes |
| 7 | Trichotomy at a named floor (Prop. R2.2) | l.166–171 | yes |
| 8 | Two-sided Gamma leakage bound (Lemma R2.1) | l.173–182 | yes |
| 9 | Section "Implementation status" | l.254–276 | yes |
| 10 | "What's next" | l.278–286 | yes |

## 4. v1 → v1.1 change list

**Layout.** 10pt type with 1in margins (v1: 11pt, 0.9in), so that the wider content fits in 6 pages. v1 was 5 pages.

**Header (l.52, l.55–56).** "v1.1". Source: `PHASE_A_FINAL.tex` (15aa20a) and the R2 rulings. Status: settled per the R2 judge (HQ: Phase A settled).

**§2.2, prior of the penalty.**
1. Class-free form (l.121): cited as Lemma 2(f) with its label; the (H+η) form is given as a case that implies it. The v1 words "verified by the judge; round 2 adds it" are gone.
2. prop:C(c) (l.135): one sentence added, not a constant-window result.
3. The v1 paragraph "Sufficient, not necessary" moved to §2.4 and was rewritten.

**§2.3, (T).**
4. t_n in [0, ∞), with the parenthesis on t_n ≥ 1 (l.142).
5. Meaning of H in R2's wording (l.147). "It can hold while the expected check loss is very large" is removed: R2 defers that example as unreviewed and not claimed (F §13, item 4).
6. (M) ⇒ (T) without clipping; "admissible as it stands" (l.153).

**§2.4, new: three round-2 results (l.157–182).**
7. Prop. R2.3, with the claim in R2's words and both examples.
8. Prop. R2.2, parts (a) and (b), and what it means.
9. Lemma R2.1, both displays, the EXISTING/NEW split, and the consequence for the menu's Gamma.

**§3, theorems.**
10. Theorem I label (l.202): "the judge found the restatement faithful" and the reading sentence on the loss removed; "onset" glossed here.
11. Theorem II label (l.223): WD's v1 reading sentence removed; its content is in l.138 and in form (ii). No display of either theorem changed.

**§4, table (l.227–251).**
12. Row 4 carries both branches. Row 6 carries "default α = 1" and "yes (default α = 1)".
13. Notes: R2's statement of the early indices; the ramp-Pareto density and exact p_n; the Laplace witness in R2's words; the negative controls marked constant-window or not.
14. The section title is now "Which priors are covered"; the open list moved to §6.

**§5, new: implementation status (l.254–276).** Prototypes, kernel tests and sign-offs, the alignment register counts and main type-1 gaps, the soft-floor prototypes, the pass rule.

**§6, new: what is open, and what is next (l.278–286).** The v1 open list, with the Phase B tracks attached to the items they address.

## 5. Left out on purpose

- The sentence of Theorem II on a bound uniform over a family of priors (F l.285). It follows from the dependence list, which is kept.
- Lemma 4(b) (the moment form of (T)) and 4(d) (uniform integrability).
- Prop. 16(f) (the minimal onset of Λ3S(H) for the menu's Gamma) and the ramp-Pareto draw.
- The necessity results at small constants (Corollary 10, Proposition 11), the onset table, the ledger, the proof, and the H2 detail beyond the three defaults.
- Everything in F §13 (deferred, not claimed).
- From the register: rows R4–R17 other than the three named gaps; the merge checklist; the v3 advisory suggestions; and all of §0 "Heads-up on results" and §4, which hold early per-chain numbers (HQ: not to be quoted).
- From `PHASE_B_OPTIONS.md`: the value, difficulty and round estimates of each item. It is an unreviewed head memo.

## 6. Ambiguities and differences from the order

1. **P2's sign-off (row I5).** P2 has no statement-level entry in `SIGNOFFS.md`. Its sign-off is the T-11 kernel sign-off of P1/P2. The brief says exactly that.
2. **Gate G1 and the units conditions (rows I7, I12).** The register changed twice while this version was written (v2 at 9287074, v3 at 87092ea). The brief follows v3: both gates closed; both units conditions written in the leads' logs; the paper's write-up still owes the two sentences.
3. **G-L (row N4).** The T21 README says "queued next", not "in progress". The brief follows the README.
4. **"Under construction" (row I13).** The README lists SF-G and SF-RP as leads added on 12-03, at fixed σ only, and gives no status word. The folders `engineering/E_T21_Proto/SF/` and `SF_RP/` were appearing in the working tree during this pass. The brief uses WD's wording.
5. **"Pending" (row I15).** Register v3 says the P3 and P4 fits are finished and that no reader was run by the adviser. The brief says "results are pending" on HQ's instruction and quotes no number.
6. **(T) and the mean.** R1's ruling had a checked example; R2 moves it to the deferred list. The brief keeps only R2's sentence.
7. **"Settled".** The judge writes "can be declared settled"; HQ's tracker and the header of `PHASE_A_FINAL.tex` declare it. The brief says "settled" and names both.

## 7. Intuition paragraphs: re-read against the sources

Each "Meaning" or "Why" paragraph was read again after the last edit. No claim goes beyond the sources.

| Paragraph (line) | Supported by |
|---|---|
| A/B meaning (l.88) | F l.112; `paper/sections/theory.tex` (remarks after ass:A, ass:B) |
| Λ0 meaning (l.96) | F ledger l.140–141; F l.674 |
| Λ1 meaning (l.102) | F l.151; F l.429, l.517 |
| Evidence inflation (l.126–130) | F l.154; F l.264; F l.206 |
| Hard and soft (l.138) | F l.152–154; F l.412 |
| (T) meaning and need (l.147–149) | F l.203, l.206, l.761; F l.322–325; F l.414; F l.517 |
| Meaning of result (1) (l.164) | F l.511 (scope note); F l.509 |
| Meaning of result (2) (l.171) | R2 rulings §5; F l.366, l.370 |
| Meaning of result (3) (l.182) | F l.383; F l.572 |
| Theorem readings (l.202, l.223) | F l.235; F l.301–304 |

## 8. Build

`latexmk -pdf -interaction=nonstopmode ASSUMPTIONS_AND_THEOREMS.tex`, MiKTeX: 6 pages, no errors, no LaTeX or font warnings, no undefined references, no overfull boxes. Auxiliary files removed with `latexmk -c`. The folder holds the `.tex`, the `.pdf` and this file.

## 9. v1 record: WD review of v1 (kept as written by the head of Writing, Opus 5.5 on Claude Work)

Every displayed statement was re-read against R1 `merged.tex` (Setting l.100–120; Definition 1, Lemma 2, Definition 3, Lemma 4 l.150–215; Theorem I l.219–226; Lemma 5 l.234–252; Theorem II l.260–278; N1–N3 l.380–386; Props. v5, v6, neg l.495–541) and against `rulings.md` §2, §4.4 and §5. D4 and its learned-σ clause were checked against `hq/T21_menu/PLAN_FINAL.md`. No mismatch found. The Theorem II onset follows X3, (M) ⇒ (T) follows X1, row 4 follows X2, and the negative controls carry τ = ½ (X6).

One wording change: Theorem II's reading said "form (ii) is the one for a product". No ruling or plan item says that. The sentence now reads "in form (ii) the prior contains no noise constant: one prior serves every H, and only the onset depends on H" (Lemma 2(e) and Theorem II(ii)). Rebuilt: 5 pages, clean log.

*Note for v1.1:* that reading sentence was removed in v1.1 (change 11 above). WD has not yet reviewed v1.1.

## WD review of v1.1 (head of Writing, Opus 5.5 on Claude Work)

Re-read the whole brief against `theory/T21_Natural_Prior/PHASE_A_FINAL.tex` (15aa20a): the setting; A/B; Λ0, Λ1, Λ3H, Λ3S(H) and Λ3S^∞; Lemma 2(f); (T) with t_n in [0, ∞); Lemma 4(a),(c); Lemma 5; Lemma R2.1, Prop. R2.2 and Prop. R2.3; Theorems I and II; items 1–6, with the log-uniform early branch and α = 1; the negative controls. Every displayed statement and label matches. N3 is not filed under constant windows (R3-1). The b(κ) = c_aψ(½) example is PHASE_A_FINAL l.366.

Implementation status checked against:
- `engineering/E_T21_Proto/ALIGNMENT_REGISTER.md` v3 (87092ea): 0 MISALIGNMENT, 0 type 2, 17 type 1; G1 and G2 closed; R2's two conditions written in the leads' logs, still owed by the write-up;
- `theory/T21_Natural_Prior/SIGNOFFS.md`: G2 c711fcc, G1 0743d44;
- the T-11 P1/P2 kernel sign-off, made final after job 3038003 (`theory/T11_Random_Lambda/ENG_THEORY_PLAN.md`, `STATUS_NOTE_2026-12-03.md` l.48);
- `engineering/E_T21_Proto/README.md`: defaults, SF-G and SF-RP σ-fixed, the frozen pass rule.
No pilot number is quoted.

"What is next" checked against `theory/T21_Natural_Prior/README.md` l.39–41 (B1 at fixed σ with τ ≠ ½ slotted between its rounds; B2 ψ = σλ with σ learned; G-L queued; O5 parked) and `PHASE_B_OPTIONS.md` (l.12, "no theorem covers anything faster"; l.45, ψ would make κ unit-free). No edits needed. Rebuilt: 6 pages, clean log.

## v1.1a (WD, on HQ's correction)

The implementation section's "0 misalignments" was out of date. It now reports the two independent Astra reviews (a42a2a8):
- H01: the shared `line_core` cancellation in an extreme far-breakpoint case (ALIGNMENT_REVIEW_ASTRA.md, rows H01, l.11 and l.64).
- Reader defects H06–H09 (l.16–19) and SF-07, SF-08, SF-10 (SF/ALIGNMENT_REVIEW_ASTRA_SF.md, l.15–17).
- The IS-reference tests H02 and H03 (l.12–13).
- No type 2 in either review (header of each file).

The dispositions are as HQ stated them on 12-03: H01's one-line fix approved, exact law unchanged, v1 pilots believed unaffected pending the |θ| scan; readers fixed before any official read, frozen rule unchanged; stronger IS reruns approved. The scan is also recorded in the lead logs (P2/LOG.md l.74, P4/LOG.md l.136; SF/LOG.md l.43, kernel hold). Nothing else changed. Rebuilt: 6 pages, clean log.

---

# v1.2 (2026-12-04, task W12): the presentation of Theorem 2

**File checked:** `ASSUMPTIONS_AND_THEOREMS.tex`, v1.2, 7 pages. "Brief l.N" below is a line of v1.2.

**Order:** CD memo R03, `communications/requests/2026-12-04_R03_WD_theorem2_presentation.md` (efa339f), with HQ's level/rate correction and WD's relay. Naming: `hq/T21_menu/FELIPE_IDEAS_2026-12-03.md` l.70–75.

**Sources.**
- `theory/T21_Natural_Prior/PHASE_A_FINAL.tex`, commit 15aa20a ("F l.N"). Nothing in it changes.
- T21-APPX-1: `theory/T21_Natural_Prior/appendix_design_checks/rounds/R2/merged.tex`, 558 lines, last changed at dd5e3a8 ("A l.N"), with the round-2 judge's rulings `rounds/R2/rulings.md` (89b840e; "A-rulings"), which landed while v1.2 was being written. `APPX1_FINAL` has **not** landed: `git log -- theory/T21_Natural_Prior/appendix_design_checks/APPX1_FINAL.tex` is empty. A file of that name is in the working tree, untracked and mid-edit: at the time of checking it differed from R2 `merged.tex` only at l.398, 400, 408, 410 (the notation fix K5), with the status pass K6 not yet applied. So the brief cites R2 `merged.tex`, quotes its label "proved, pre-review", and adds what the judge has since ruled. The two files have the same 558 lines, so the "A l.N" pointers will read the same in `APPX1_FINAL.tex`.
- DC1: `engineering/E_T21_DesignChecks/RESULT.md` (2bb90aa; "DC1 l.N") and `dc1_plots.pdf`.

**About sections 1–9 above.** They are the v1.1 check. Their "Brief l.N" numbers are lines of v1.1/v1.1a. The statements they check are unchanged in v1.2, except for the rows listed in §V2 below, and except that the names changed everywhere (§V4).

## V1. The memo's five items

| # | Memo item | Where in v1.2 | Done |
|---|---|---|---|
| 1 | Define Q_*; state (T)(H, t) explicitly as an assumption, with t_n in [0, ∞) and "an exceedance level, not a mean" | Q_*: l.76 (display) and l.78 (gloss). Assumption (T)(H, t): l.94–99, now in §2.1 beside A, B and the class of truths | yes |
| 2 | Hypotheses of Theorem 2 up front: A, B, V* ≤ V̄, (T)(H, t), Λ0, Λ1, Λ3S(H) | l.201–205: one "data" item and one "prior" item | yes |
| 3 | Form (i) as the headline; strong form right below; the A/B-only inequality moved to a remark with its role | (a), (b) with + t_n: l.210–216. Clause on C_T: l.217. Strong form: l.219. Remark 1: l.226–231 | yes |
| 4 | Remark: (T) holds for the three noise families; links to APPX-1 and DC1 | Remark 2: l.233–252 | yes |
| 5 | Scope honesty: each rate with its own level; the paper's fits are not covered | l.236–245 (table and constants); l.247 (rates and levels); l.251 (scope) | yes |

## V2. One row per new or changed display

### Theorem 2 against PHASE_A_FINAL thm:II (F l.269–286)

| # | Brief item (line) | Source | Verdict and note |
|---|---|---|---|
| T1 | Fixed objects: τ, k ≥ 1, (L, f̲, f̄), V̄, σ₀, κ > 0, H ∈ [0, ∞); unit-scale coordinates. Added here: the sequence t = (t_n) in [0, ∞) with t_n → 0 (l.201) | F l.270; the sequence is that of Definition 3, F l.199 | MATCH. Form (i) of thm:II needs the class A/B ∩ (T)(H, t), so t is fixed with H. |
| T2 | Hypotheses, data: A and B with these margins, (T)(H, t), V* ≤ V̄ (l.203) | F l.274 ("every law of the data that satisfies A and B, and every truth with V* ≤ V̄") and F l.281 ("the class A/B ∩ (T)(H, t)") | MATCH |
| T3 | Hypotheses, prior: Λ0; Λ1 with (κ′, B₁, n₁); Λ3S(H) with (C_R, n_S) at the same κ, κ′, B₁ (l.204) | F l.270 | MATCH |
| T4 | M, C_I are those of Theorem 1 for (κ, κ′, B₁); C₋ = (5/16)κ′^{1/r} + (r!/a_τ^r)·C_R (l.206–209) | F l.270–273 | MATCH |
| T5 | "There is n₀ such that for every n ≥ n₀, uniformly over the class A/B ∩ (T)(H, t) and over V* ≤ V̄" (l.210) | F l.274 (n₀) and F l.281 (uniformity) | MATCH |
| T6 | (a) E Π(λ < ℓ_n \| y) ≤ C₋·n^{−1/(2r)} + t_n (l.212–213) | F l.281: "the right sides are at most C₋n^{−1/(2r)} + t_n and …" | MATCH |
| T7 | (b) E Π(Δ_n²(θ−θ*) > M·n^{−1+1/(2r)} \| y) ≤ (C_I + C₋)·n^{−1/(2r)} + t_n (l.214–215) | F l.281: "… and (C_I + C₋)n^{−1/(2r)} + t_n" | MATCH |
| T8 | "Both right sides tend to zero" (l.217) | t_n → 0, F l.199 | MATCH (immediate; no new claim) |
| T9 | If t_n ≤ C_T·n^{−1/(2r)}, the right side of (b) is at most (C_I + C₋ + C_T)·n^{−1/(2r)}, the form of Theorem 1 (l.217) | F l.281 | MATCH |
| T10 | Strong form: under Λ0, Λ1, Λ3S^∞, (a) and (b) hold for every H ∈ [0, ∞) and every t, with C_R = 1, the same M, C_I, C₋, onset n₀ = n₀(H) (l.219) | F l.283 | MATCH. F says "(a), (b) and (i) hold"; in v1.2 (a) and (b) are form (i). |
| T11 | The strong form is not uniform over H; at τ = ½ it cannot be for priors with G_n((0, a_r log n]) > 0 infinitely often; margins (1, ¼, ¼) (l.219) | F l.285 | MATCH |
| T12 | Constants: M, C_I free of H, t, p_n; C₋ through κ′, C_R; n₀ through (κ, κ′, B₁, n₁, n_S), on H only through n_S (l.221) | F l.285 | MATCH |
| T13 | Under Λ3H the statement is Theorem 1: Π(λ < ℓ_n \| y) = 0, and neither (T) nor the term t_n is needed (l.221) | F l.285: "the term P(Q_* > Hn) can be dropped" | MATCH. Reworded for the new headline: once P(Q_* > Hn) can be dropped, so can its bound t_n and the assumption that supplies it. |
| T14 | Label: NEW, PROVED, council-checked, fixed σ₀ only; "It is Theorem II of PHASE_A_FINAL.tex with its form (i) as the headline and its form (ii) as the strong form" (l.224) | F l.287; memo R03 ("presentation restructuring only") | MATCH |
| T15 | Remark 1: without (T), for every n ≥ n₀, every law in A/B, every truth with V* ≤ V̄: E Π(λ < ℓ_n \| y) ≤ C₋n^{−1/(2r)} + P(Q_* > Hn), and E Π(Δ_n² > Mn^{−1+1/(2r)} \| y) ≤ (C_I + C₋)n^{−1/(2r)} + P(Q_* > Hn) (l.226–230) | F l.274–279 (thm:II (a), (b)) | MATCH. These are the theorem's own (a), (b) in F; v1.2 places them in a remark. |
| T16 | Role of Remark 1: what the proof gives, law by law; an upper bound, not a contraction statement (l.231) | F l.338 (Step 6); memo R03, "Why" | MATCH |
| T17 | Assumption (T)(H, t): H ∈ [0, ∞); t_n in [0, ∞), t_n → 0, t_n ≥ 1 imposes nothing; P(Q_* > Hn) ≤ t_n for every n > r; the class has one H and one t (l.94–98) | F l.198–203 | MATCH (the Q_* form is now written first) |
| T18 | Meaning of H: exceedance level of Q_*/n, not a bound on its mean; σ₀ too small raises H (l.99) | F l.203; F l.761 | MATCH |
| T19 | Theorem 1: statement unchanged; title "support condition" (l.190–196) | F l.228–234 | MATCH |

### Remark 2 against APPX-1 (A = R2 merged.tex)

| # | Brief item (line) | Source | Verdict and note |
|---|---|---|---|
| R1 | Designs: y_i = f(i/n) + ε_i; VS or S; Gaussian, mixed-normal or Beta noise depending on i/n; eleven levels; k = 2; 66 cells (l.233) | A l.55; A l.96–103 (Table 1) | MATCH |
| R2 | A, B, V* ≤ V̄ and (T) hold in all 66 cells at every fixed σ₀ > 0, and (M) holds in all 66 cells, with explicit constants (l.233) | A l.55 ("All four assumptions hold in all 66 cells"); A l.62 (unit-scale form, every σ₀); A l.350 ("at every fixed σ₀ > 0"); A l.431–434 ((M), original units) | MATCH |
| R3 | Label in R2 `merged.tex`: "proved, pre-review". Since then the round-2 judge has ruled it ready, with these verdicts and the (T) entries standing as proved and council-checked; the final file has not landed (l.233) | A l.52, l.55, l.527; A-rulings §5 ("All four assumptions in all 66 cells: PROVED (council-checked R1/R2)"; "(T)(H, t), primary pairs and the two alternatives: PROVED (council-checked R1)"), §6 ("Is the document ready? Yes"; "What stands"); `git log` of the folder | MATCH |
| R4 | z_τ = Φ⁻¹(τ); p = 1 + 1/(2r); c_τ = max(τ, 1−τ); J = (√m₂/σ₀)^p (l.233) | A l.55; A l.354 | MATCH |
| R5 | m₂ = (1 + z_τ²)/4 for Gaussian noise; it bounds E Z_i² (l.233) | A l.339 (Lemma D10(b)) | MATCH |
| R6 | m₂ = ½ + (0.4 + \|z_τ\|/√2)² for mixed-normal noise (l.233) | A l.340 (Lemma D10(c)) | MATCH |
| R7 | Beta, primary level: H = c_τ/σ₀, t_n = 0 (l.239) | A l.356 (Corollary D11(b); Lemma 4(c) with U = 1); A l.64; Table `tab:T`, A l.362 | MATCH |
| R8 | Gaussian and mixed normal, primary level: H = 1 + √m₂/σ₀, t_n = 2J·n^{−1/(2r)} (l.240) | A l.352–355 (Corollary D11(a); Lemma 4(b) with H₀ = m₂^{p/2}); A l.64; A l.362 | MATCH |
| R9 | Any family, sharper level: H = (m̄_τ + ε)/σ₀ for any ε > 0, t_n = v/(ε²n) (l.241) | A l.398 (Proposition D12(a), with μ̄ ≤ m̄_τ from A l.403); A l.362 (caption of `tab:T`); A l.66 | MATCH |
| R10 | v = (1 − a_τ)²m₂ for the two normal families; v = ¼τ²(1−τ)^{2/11} for Beta (l.245) | A l.403; A l.362 | MATCH |
| R11 | m̄_τ = φ(z_τ)/2 (Gaussian); m̄_τ ≤ 0.7072·φ(z_τ) + 0.0223 (mixed normal); m̄_τ ≤ (11/12)τ(1−τ) (Beta) (l.245) | A l.403 | MATCH |
| R12 | At the primary level: t_n = 0 for Beta, t_n = O(n^{−1/(2r)}) for the two normal families (l.247) | A l.352–356 | MATCH |
| R13 | Then (b) of Theorem 2 is at most (C_I + C₋)n^{−1/(2r)} (Beta) and (C_I + C₋ + 2J)n^{−1/(2r)} (normal families) (l.247) | F l.281 with t_n = 0 and with C_T = 2J | MATCH (a substitution into the C_T clause; no new claim) |
| R14 | The O(1/n) rate is Chebyshev's and holds only at the sharper level, not at the primary one (l.247) | A l.406 (proof of (a): Chebyshev); A l.384 ("its t_n is below 1 only for n > (2J)^{2r}"); A l.416 (ii) | MATCH. This is HQ's correction to the memo's wording. |
| R15 | The prior must meet the lower-tail condition at the same H; with the strong form the noise hypotheses of Theorem 2 hold in all 66 cells at every fixed σ₀ (l.248) | A l.86; A l.424 | MATCH |
| R16 | The primary level is never below 1 in the two normal families; its t_n is below 1 only for n > (2J)^{2r} (l.249) | A l.384 | MATCH |
| R17 | Example, Gaussian, τ = ½, k = 2, σ₀ = 0.15: H = 4.334, t_n = 8.15·n^{−1/6}, above 1 for n < 2.93 × 10⁵; sharper level with ε = 0.1: H = 1.997, t_n = 6.25/n (l.249) | A l.423; A l.121 (Table 2); A l.545 (C11) | MATCH |
| R18 | No level at or below h_τ/σ₀ is possible; h_τ is the limit of the mean average check loss; 0.8865 in the example (l.249) | A l.399, l.401 (Proposition D12(b), (d)); A l.403; A l.423 (0.88653) | MATCH |
| R19 | DC1: a display, not a proof; Gaussian, τ = ½, VS and S, σ₀ = 0.15; Q_*/n settles near 0.8865; exceedance frequencies fall to zero at 0.900, 0.933, 1.000 (l.250) | DC1 l.3, l.14, l.52, l.59–61 (limit 0.8865), l.67–75 (table), l.80–83 | MATCH. These are DC1's displayed design-check numbers, not pilot results. |
| R20 | Scope: data-side checks only; the paper's fits use a fixed, untruncated Gamma prior with σ learned; its mass below the rate-level penalty tends to one; it meets neither condition at any level; Theorems 1 and 2 are for a fixed scale; none of Theorem 1, Theorem 2 and the learned-scale corollary covers the paper's configuration; nothing is said about the onset (l.251) | A l.495 (last six sentences of the appendix-ready paragraph); A l.457; A l.510 (W8); A l.84 | MATCH |
| R21 | Footnote: the T21 Theorems 1 and 2 are Theorems I and II of PHASE_A_FINAL.tex and are not the paper's current Theorem 1 (fixed λ and σ) and Theorem 2 (several levels) (l.56) | A l.86; A l.510; `paper/sections/theory.tex` l.56 (`thm:main`), l.96 (`thm:joint`) | MATCH |

The proposition and corollary numbers of APPX-1 are not printed in the brief, which refers to "its corollary on the primary pairs" and "its proposition on the sharp level" (l.250): the numbers may still move at close-out. In A they are Lemma D10 (`lem:mom`, A l.336), Corollary D11 (`cor:T`, A l.349), Proposition D12 (`prop:sharp`, A l.395) and Table 5 (`tab:T`, A l.362). I counted A's shared counter and the judge's rulings use the same numbers ("Proposition D12", "Table 5: (T)(H, t)").

## V3. APPX-1 rates and levels, as stated in the brief

| Family | Level | H | t_n | Source |
|---|---|---|---|---|
| Beta(1, b) | primary | c_τ/σ₀, c_τ = max(τ, 1−τ) | 0 | A l.356; A l.362 |
| Gaussian | primary | 1 + √m₂/σ₀, m₂ = (1 + z_τ²)/4 | 2J·n^{−1/(2r)}, J = (√m₂/σ₀)^p, p = 1 + 1/(2r) | A l.352–355; A l.339 |
| Mixed normal | primary | 1 + √m₂/σ₀, m₂ = ½ + (0.4 + \|z_τ\|/√2)² | 2J·n^{−1/(2r)}, same J | A l.352–355; A l.340 |
| Gaussian, mixed normal | sharper | (m̄_τ + ε)/σ₀, any ε > 0 | v/(ε²n), v = (1 − a_τ)²m₂ | A l.398, l.403 |
| Beta | sharper | (m̄_τ + ε)/σ₀, any ε > 0 | v/(ε²n), v = ¼τ²(1−τ)^{2/11} | A l.398, l.403 |

So O(n^{−1/(2r)}) is the rate at the primary level for the two normal families, 0 is the Beta value at the primary level, and O(1/n) holds only at the sharper level.

## V4. v1.1a → v1.2 change list

**Names (whole brief).**
1. "Theorem I" → "Theorem 1 (support condition)"; "Theorem II" → "Theorem 2 (lower-tail condition)". Theorem numbers are now Arabic. One footnote (l.56) gives the mapping to PHASE_A_FINAL.tex and separates the names from the paper's current Theorems 1 and 2. The label of Theorem 2 (l.224) repeats the mapping once.
2. "Hard floor" and "soft floor" are gone everywhere, and so is the bare word "floor" (searched: no occurrence in the `.tex`). Λ3H is "the support condition"; Λ3S(H) is "the lower-tail condition at level H"; Λ3S^∞ is "the lower-tail condition in its strong form". The symbols are kept.
3. ℓ_n is "the rate-level penalty"; "sub-floor penalties" are "penalties below ℓ_n"; "floor constant κ/2" is "κ/2 in place of κ"; "at a named floor" is "at a named level"; "no floor" is "full support" or "no lower restriction"; "the leakage" is "the lower-tail mass".
4. Table 1: group headings "Support condition …, Theorem 1" and "Lower-tail condition, strong form …, Theorem 2"; row 2 "joint law restricted to λ ≥ ℓ_n"; row 5 "full support"; first negative control "No lower restriction".
5. Implementation and open sections: "Prototypes P2, P3, P4 (support condition)"; "Prototypes SF-G and SF-RP (lower-tail condition, strong form)"; "the SF pilots"; "Learned σ with the lower-tail condition"; "the minimal rate level (O5)". WD's v1.1a text on the Astra reviews is otherwise unchanged.

**Structure.**
6. Assumption (T)(H, t) moved from its own subsection into §2.1, beside A, B and the class of truths (l.94–105), and is headed "Assumption". Its "why it is needed" text is merged into the paragraph "The two conditions" in §2.2 (l.152).
7. §2 now has four subsections (noise and truth; prior; three round-2 results; D4) where v1.1a had five.
8. Theorem 2 restructured as the memo orders (rows T1–T16).
9. New Remark 1 (the bound without (T)) and new Remark 2 ((T) on the simulation designs), l.226–252.

**Small wording.**
10. Setting (l.78): "the rate of the paper's Theorem 1" → "the rate of the paper's current theorem for a fixed λ and σ", to avoid the name clash.
11. A/B (l.88–89): "no moment, no density, no relation to the working likelihood" moved from the statement to the meaning. "Nothing else is assumed about the noise" is dropped, because Theorem 2 also assumes (T).
12. D4 (l.183): "the floor order" → "the rate-level order"; "the floor constant cannot be removed" → "the constant κ cannot be removed".
13. Header: version stamp "v1.2, 2026-12-04"; one sentence naming T21-APPX-1 as the source of the design checks.

**Layout.** Top and bottom margins 0.9in (side margins stay 1in, 10pt type). 7 pages; v1.1a was 6.

**Not changed.** Every display of Theorem 1, of the prior conditions, of Lemma 2(f), Lemma 5, Lemma R2.1, Prop. R2.2 and Prop. R2.3; Table 1's rows and labels; the implementation counts and sign-offs; the Phase B list.

## V5. Ambiguous, and how it was handled

1. **The memo's remark wording.** It attaches "O(n^{−1/(2r)}), and O(1/n) via Chebyshev" to the normal families without naming levels, and says the result is "full O(n^{−1/(2r)}) contraction". The brief follows HQ's correction and APPX-1: each rate is tied to its level, and the contraction bound is given with its constant (C_I + C₋ + 2J at the primary level).
2. **The primary t_n is vacuous at practical n.** APPX-1 says so (A l.384, l.423). The brief states it with APPX-1's worked example, because "t_n = O(n^{−1/(2r)})" alone would read as stronger than it is.
3. **"Sub-floor penalties vanish".** The memo's title for (a) uses a retired word. The brief writes "penalties below ℓ_n vanish".
4. **Label of APPX-1.** The order says: cite `APPX1_FINAL` if it has landed, otherwise cite R2 `merged.tex` and label it "proved, pre-review". The final file has not landed (untracked, mid-edit), but the round-2 judge ruled during this pass (89b840e): ready after a close-out pass of six trivial fixes (K1–K6), no round 3, final labels "PROVED (council-checked)". The brief therefore cites R2 `merged.tex`, quotes its own label, and adds one sentence on the ruling. None of K1–K5 touches a statement the brief uses: K1, K2 and K4 are digits and cutoffs in the A/B material; K3 rewords a sentence on b(κ); K5 renames two symbols inside the proof and the second sentence of Proposition D12(a). When `APPX1_FINAL.tex` is committed, the brief needs only its citation and label changed.
5. **(M) and σ₀.** (M) is stated in the original units and has no σ₀ (A l.431). The brief therefore says "at every fixed σ₀" for A, B, V* ≤ V̄ and (T), and says separately that (M) holds.
6. **DC1 numbers.** The brief quotes the limit 0.8865 and the three tested levels. These are design-check values from DC1's own display, not pilot results; HQ's ban is on pilot numbers.
7. **Line numbers.** The memo cites the brief's Theorem II at ll.204–221 (v1.1a). In v1.2 Theorem 2 is at ll.200–222.

## V6. Build

`latexmk -pdf -interaction=nonstopmode ASSUMPTIONS_AND_THEOREMS.tex`, MiKTeX: 7 pages, no errors, no LaTeX or font warnings, no undefined references, no overfull boxes. `latexmk -c` run. The folder holds the `.tex`, the `.pdf` and this file. Nothing committed.

## WD review of v1.2 (W12, R03)

Theorem 2 was checked against PHASE_A_FINAL thm:II. Form (i) is now the headline, with the same hypotheses, constants, C_T clause and onset dependence. Form (ii) is the strong form. Remark 1 is the A/B-only display of thm:II (a), (b).

Remark 2 was checked against APPX-1 R2 merged.tex, tab:T (l.362) and prop:sharp (l.395–405):
- Beta, primary level: H = c_τ/σ₀, t_n = 0.
- Gaussian and mixed normal, primary level: H = 1 + √m₂/σ₀, t_n = 2J n^{−1/(2r)}. This equals tab:T's 2H₀σ₀^{−p}n^{−1/(2r)}, because H₀ = m₂^{p/2}.
- The O(1/n) rate holds only at the sharper level H = (m̄_τ + ε)/σ₀, with t_n = v/(ε²n).
- Worked example recomputed: H = 4.334, t_n = 8.15 n^{−1/6} (APPX-1 l.121); sharper level H = 1.997, t_n = 6.25/n at ε = 0.1; limit h_τ/σ₀ = 0.8865.

No "hard floor" or "soft floor" remains. Rebuilt: 7 pages, clean log. The appendix link points at R2 merged.tex until APPX1_FINAL is committed.
