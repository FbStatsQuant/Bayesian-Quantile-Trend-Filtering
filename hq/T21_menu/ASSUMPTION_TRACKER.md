# T21 assumption tracker (OWNER_RULES T26)

This is the critical status board Felipe asked for. HQ keeps it current, and every HQ report on T21 leads with it.

- Status comes only from judge rulings, or from T-11 v1 (frozen cf5d81e, R7 clean).
- HQ has not re-derived anything here; it records verdicts.

Last updated: 2026-12-03, from the **T21 R2 judge rulings** (`theory/T21_Natural_Prior/rounds/R2/rulings.md`, 53b8f6c), on top of R1 (7a905f8).

## Bottom line (read this first)

**PHASE A SETTLED** (R2 judge: "nothing substantive remains"). The assumption set and the menu are settled for the headline rate at fixed σ.

1. **(a) Encoded.**
   - Λ0, Λ1 and Λ3H: EXISTING (T-11).
   - Λ3S in three forms: the residual form Λ3S(H); the class-free form (−log p_n − Hn)/d_n → ∞, which can be checked from the prior alone; and the default form Λ3S^∞. NEW, PROVED, council-checked.
   - (T)(H, t), an exceedance level.
   - (M) ⇒ (T): PROVED.
2. **(b) Sufficient.**
   - Theorem I (hard floor, A/B): T-11 cor:A1(a).
   - Theorem II (soft floor, A/B ∩ (T)): NEW, PROVED, council-checked in R1, and unchanged in R2.
   - Λ3S is sufficient, not necessary. A necessary decay below a prescribed floor is FALSE (Prop. R2.3).
3. **(c) Holds for these priors.**
   - Theorem I: P2, P3, P4 (capped) and log-uniform.
   - Theorem II(ii): the growing-shape Gamma, ramp-Pareto at its default α = 1, and the Laplace witness.
   - Negative controls (prop:C, τ = ½): FALSE.
4. **The one outstanding item, R3-1**, is one sentence at l.511 on the necessity side, with the wording already ruled. HQ ruling: apply it verbatim in the close-out pass. No review round is needed.
5. **Open, not blocking:**
   - learned σ with a soft floor;
   - ψ = σλ;
   - O5 (mass at orders between log n and n^{r−1/2});
   - necessity at τ ≠ ½;
   - faster rows and KP.

**H3 defaults are unchanged:**
- raw λ, independent of σ;
- κ = 10⁻⁴ on raw λ (a type-1 gap with σ learned);
- P3 at (1, 1, 1000);
- soft-floor priors at fixed σ only.

## R2 rows (verbatim from R2 rulings §5; rows not listed stand as in R1)

Only the rows that the R2 fixes change. Rows not listed stand as in R1 rulings §5.

### Assumptions

| id | Statement as ruled | Encoded? | Sufficient? | Label |
|---|---|---|---|---|
| Λ3S | **Residual form** Λ3S(H): p_n·exp{Hn + D_0d_n} ≤ C_R/d_n from n_S on, D_0 = B_1 + 4C_DC_1′. D_0 uses the unit-scale margins and radius, so it also depends on σ_0; the term is of lower order. **Class-free form** (Lemma 2(f), on the sheet): (−log p_n − Hn)/d_n → ∞ implies Λ3S(H) with C_R = 1/e, and is implied by liminf(−log p_n)/n > H. It can be checked from the prior alone. **Λ3S^∞:** −log p_n/n → ∞; it is Λ3S(H) for every H. | reviewed; X10 and X12 resolved | council-checked. Sufficient for Theorem II. Not claimed minimal: the proof leaves slack of order d_n^{−r/2}. Not necessary: decay of p_n below a prescribed floor is FALSE (Prop. R2.3). | NEW, PROVED, council-checked |
| Λ3S at a named floor (X12) | With b(κ) = liminf(−log p_n)/n at the analysis floor κ: Λ3S(H) holds for H < b(κ), fails for H > b(κ), and either can happen at H = b(κ) (Prop. R2.2, with two-point witnesses for every b ≥ 0). b(κ) belongs to the prior and the analysis floor together, not to the prior alone. | reviewed | council-checked. Theorem II(i) applies when Λ1 also holds at that floor. | NEW, PROVED, council-checked; COND on H < b(κ) at a named floor |
| (T) | (T)(H, t): P(Σρ_τ(y_i − θ*_i) > Hσ_0n) ≤ t_n, with t_n in [0, ∞) and t_n → 0. A value t_n ≥ 1 imposes nothing at that index. H is the level that the realised average check loss in units of σ_0 exceeds with probability at most t_n. (T) does not bound the mean; a level is compared with a mean only when the average concentrates. For the same losses, a smaller σ_0 raises H. | reviewed; X1 and X13 resolved | council-checked (used only with Λ3S) | NEW |
| (M) ⇒ (T) | (M) with (H_M, C_H) gives (T) at every fixed σ_0 with H = H_M/σ_0 and t_n = C_H/d_n, admissible as it stands. Moment form: H = 1 + J^{1/p}, t_n = 2J/d_n. Bounded non-ALD errors: t_n = 0. | reviewed; X1 resolved | council-checked | PROVED |

### Theorems and necessity

| Item | Status | Label |
|---|---|---|
| Theorem II | Unchanged in statement and proof. The onset sentence now reads: n_0 depends on the prior only through (κ, κ′, B_1, n_1, n_S), and on H only through n_S (X3). Fixed σ only. | NEW, PROVED, council-checked |
| Cor. 10, Prop. 11 (constant-window necessity, τ = ½) | X1 and X8 resolved. Cor. 10 names its class: τ = ½, σ_0 = 1, zero truth, margins (1, ¼, ¼). | NEW, PROVED, council-checked |
| N3 = `prop:C`(c) (τ = ½, margins (1, ¼, ¼)) | Not a constant-window result: it covers windows [c_n, 2c_n] with c_n up to a_r log n and forces G_n((0, a_r log n]) = 0 for large n under consistency uniform over that A/B class. Not affected by Prop. R2.3. The sentence at l.511 that files it under constant windows is to be corrected (R3-1). | EXISTING, PROVED (T-11) |
| Necessary decay of the total mass p_n below a prescribed floor | **FALSE** (Prop. R2.3). (a) G_n = ½δ_{ℓ_n/2} + ½δ_{ℓ_n}: p_n = ½ for every n, headline rate uniformly over A/B at every τ, by Theorem I at floor κ/2. (b) The same with weight e^{−n²} on Exp(1): no floor, p_n → ½, headline rate on A/B ∩ (T)(H, t) for every H, by Theorem II(ii). Both examples checked by three reviewers and the judge. | **FALSE**; examples NEW, PROVED, council-checked |
| Mass at orders above log n and o(n^{r−1/2}); a converse quantified over the analysis floor | Nothing proved (O5). | OPEN |
| N4 = `prop:B`, upper tail | Every τ. A lower bound on the posterior spread, not a necessity statement (X7). | EXISTING, PROVED (T-11) |
| τ ≠ ½ | Nothing is proved for the sub-floor results N1–N3, Cor. 10 and Prop. 11. N4 holds at every τ. | OPEN (sub-floor side) |

### Priors (headline rate, σ fixed)

| Prior | Floor | Status | Label |
|---|---|---|---|
| 1. P2 | hard | Unchanged, except that the exact default mass 1 − exp(−3κn^{−1/2}) is now tagged NEW (X17, row E1). | PROVED, EXISTING (`prop:P12`); exact default mass NEW, council-checked |
| 3. P4, Gamma on K, capped | hard | X15 resolved: T-11 displays no mass bound for P4 on [ℓ_n, κ′n^{r−1/2}]; `rem:kappaV` treats P4 at the target 4ℓ_n only. Nothing pending. | PROVED; conclusion EXISTING, window NEW, council-checked |
| 4. Log-uniform on [ℓ_n, n^r] | hard | X2 resolved: G_n = δ_{ℓ_n} for r < n ≤ κ², the log-uniform law for n > max{r, κ²}. Λ0 and Λ3H hold at every n > r. No early index exists at the default κ = 10⁻⁴. Nothing pending. | PROVED; conclusion EXISTING, window NEW, council-checked |
| 5. Gamma, shape n log(en), mean 2ℓ_n | soft, Λ3S^∞ | X5 resolved. p_n is now two-sided: −log p_n = ψ(½)·n log(en) + O(log n), ψ(½) = log 2 − ½ (Lemma R2.1). For fixed C_R the minimal onset of Λ3S(H) at the floor ℓ_n is at least exp{(H − c_1)/ψ(½) − 1}; this bounds the onset of the hypothesis, not of contraction. Tuning-free yes; natural: weak on test (vi). | PROVED, NEW, council-checked |
| 6. Ramp-Pareto, knee 2ℓ_n (optional) | soft, Λ3S^∞ | X4 resolved. Default α = 1, so D4 test (iv) is yes. The draw is stated: two kernels with their weights; Gamma branches for m > α and U > 0, a scalar draw otherwise. Natural: a non-standard family with a one-dimensional draw. Nothing pending. | PROVED, NEW, council-checked |
| Laplace at 2ℓ_n, spread 1 | soft, Λ3S^∞ | Unchanged. As a witness it is not assessed as natural (X9). | PROVED, NEW, council-checked |
| Gamma, shape c_an, mean 2ℓ_n, c_a a fixed default (not on the menu) | soft, Λ3S(H) | At the floor ℓ_n (half the mean): Λ3S(H) for H < c_aψ(½), and b(κ) = c_aψ(½) exactly. At the floor x times the mean: Λ3S(H) for H < c_aψ(x). Coverage of every H at an H-dependent floor is deferred and not claimed (§13, item 2). | COND at a named floor, on H below that floor's threshold |
| Negative control (a): no floor, G_n([c, 2c]) ≥ e^{−o(n)} | none | X6 resolved: "FALSE under A/B at τ = ½"; Λ3S(H) fails for every H > 0 once 2c < ℓ_n. | **FALSE**, EXISTING (`prop:C`(a),(b)) |

**D4 verdicts as now stated (X9).** Tuning-free: yes for rows 1–7, row 6 at α = 1. Natural: yes for rows 1–4; row 5 weak on test (vi); row 6 a non-standard family with a one-dimensional draw; row 7 a witness, not assessed.

**Bottom line of the tracker.** Replace "ramp-Pareto still needs its default α" by "ramp-Pareto at its default α = 1". The R2 additions to Λ3S are in: the class-free form and the trichotomy at a named floor. The defaults fixed by the R1 judge (H3) are unchanged, and the document now quotes D4's learned-σ clause verbatim (l.358).

---


## Rows (copied verbatim from R1 rulings §5)

### Assumptions

| id | Statement as ruled | Encoded? | Sufficient? | Label |
|---|---|---|---|---|
| Λ0 | For every n > r, G_n is a probability law on (0, ∞) that does not depend on the data. | reviewed (T-11 L1) | yes | EXISTING |
| Λ1 | G_n([ℓ_n, κ′n^{r−1/2}]) ≥ exp(−B_1d_n) for fixed κ′ ≥ κ, B_1 ≥ 0, from n_1 on. | reviewed (hypothesis of `cor:A1`(a)) | yes; no necessity claimed | EXISTING |
| Λ3H | G_n((0, ℓ_n)) = 0 for every n > r. | reviewed (T-11 L3) | yes: Theorem I on A/B | EXISTING, PROVED |
| Λ3S | Λ3S(H): p_n·exp{Hn + D_0d_n} ≤ C_R/d_n from n_S on, D_0 = B_1 + 4C_DC_1′. Λ3S^∞: −log p_n/n → ∞. To add in R2: the class-free form (−log p_n − Hn)/d_n → ∞. | reviewed; wording fixes X10, X12 pending | **council-checked**: sufficient for Theorem II (C1–C7). Sufficient only, with polynomial slack. Not necessary: no decay of p_n at a prescribed floor is necessary (X11). | NEW, PROVED |
| (T) | (T)(H, t): P(Σρ_τ(y_i − θ*_i) > Hσ_0n) ≤ t_n, t_n → 0. A level for an exceedance probability, not a bound on the mean. | reviewed; X1 and X13 pending | council-checked (used only with Λ3S) | NEW |
| (M) ⇒ (T) | (M) with (H_M, C_H) gives (T) at every fixed σ_0 with H = H_M/σ_0, t_n = min{1, C_H/d_n}. Bounded non-ALD errors: t_n = 0. | reviewed | council-checked | PROVED |

### Theorems and necessity (for context; same rulings)

| Item | Status | Label |
|---|---|---|
| Theorem I | Faithful restatement of `cor:A1`(a). | EXISTING, PROVED |
| Theorem II | All seven steps checked by three reviewers and the judge. Fixed σ only. | NEW, PROVED, council-checked |
| Cor. 10, Prop. 11 (constant-window necessity, τ = ½) | Checked by three reviewers. X1 and X8 pending. | NEW, PROVED, council-checked |
| Necessary decay of total mass below a prescribed floor | Relabelled by A1. | **FALSE** |
| Mass at orders above log n and o(n^{r−1/2}) | Nothing proved (O5). | OPEN |

### Priors (headline rate, σ fixed)

| Prior | Floor | Status | Label |
|---|---|---|---|
| 1. P2, floored Gamma(a_0, b_0n^{−r}) | hard | Theorem I on A/B. Exact default mass checked. Tuning-free yes, natural yes. Provisional prototype 1 on raw λ stands. | PROVED, EXISTING (`prop:P12`) |
| 2. P3, floored two-level Gamma | hard | Theorem I on A/B. Cross-check done (S12). Default (1, 1, 1000) on raw λ (Q3). Tuning-free yes, natural yes. | PROVED, EXISTING (`prop:tlg`(b), `cor:A1`(a)) |
| 3. P4, Gamma on K, capped | hard | Theorem I on A/B, headline only. Window bound checked (S5). X15 pending. Tuning-free yes for any fixed b_K, natural yes (not conjugate). | PROVED; conclusion EXISTING, window NEW, council-checked |
| 4. Log-uniform on [ℓ_n, n^r] | hard | Theorem I on A/B. Mass checked (S7). X2 pending. Tuning-free yes, natural yes. | PROVED; conclusion EXISTING, window NEW, council-checked |
| 5. Gamma, shape n log(en), mean 2ℓ_n | soft, Λ3S^∞ | Theorem II(ii) on A/B ∩ (T)(H, t) for each H, onset n_0(H). Tuning-free yes; natural weak. Not uniform over A/B at τ = ½. X5 pending. | PROVED, NEW, council-checked |
| 6. Ramp-Pareto, knee 2ℓ_n (optional) | soft, Λ3S^∞ | Theorem II(ii). Masses checked (S4). Draw statement and default α pending (X4). Tuning-free yes once α has a default; natural: non-standard family. | PROVED, NEW, council-checked |
| Laplace at 2ℓ_n, spread 1 | soft, Λ3S^∞ | Theorem II(ii). Masses checked (S6). Witness for the D4 flag only; not a menu item, not a prototype candidate. | PROVED, NEW, council-checked |
| Negative control (a): no floor, G_n([c, 2c]) ≥ e^{−o(n)} (fixed or rescaled Gamma, beta-prime, half-Cauchy) | none | "The headline rate holds under A/B", at τ = ½. Polynomial-scale half-Cauchy mass line checked (S9). X6 pending. | **FALSE**, EXISTING (`prop:C`(a),(b)) |
| Negative control (b): G_n((0, a_r log n]) > 0 infinitely often (items 5–7 included) | any | "Consistent uniformly over A/B", at τ = ½, margins (1, ¼, ¼). | **FALSE**, EXISTING (`prop:C`(c)) |

---

