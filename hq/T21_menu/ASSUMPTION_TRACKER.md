# T21 assumption tracker (OWNER_RULES T26)

This is the critical status board Felipe asked for. HQ keeps it current, and every HQ report on T21 leads with it.

- Status comes only from judge rulings, or from T-11 v1 (frozen cf5d81e, R7 clean).
- HQ has not re-derived anything here; it records verdicts.

Last updated: 2026-12-03, from the **T21 R1 judge rulings** (`theory/T21_Natural_Prior/rounds/R1/rulings.md` §5, commit 7a905f8).

## Bottom line (read this first)

**The critical item is ESTABLISHED for the headline rate at fixed σ.** R2 only fixes wording and labels (X1–X18). No R2 fix changes a displayed inequality in Theorem I, Theorem II or any prior mass.

1. **(a) Encoded.** All of these are reviewed:
   - Λ0 (proper, data-free);
   - Λ1 (window);
   - Λ3H (hard floor);
   - Λ3S (soft floor: the residual form Λ3S(H), and the super-exponential form Λ3S^∞);
   - (T) (noise exceedance level).
   R2 adds one class-free form of Λ3S.
2. **(b) Sufficient.** Theorem I (hard floor, general A/B noise) is PROVED in T-11. **Theorem II (soft floor, A/B ∩ (T)) is NEW, PROVED and council-checked**: all seven steps were checked by three reviewers and the judge, at fixed σ. Λ3S is sufficient, not necessary: no decay rate of the mass below a *prescribed* floor is necessary (FALSE, A1).
3. **(c) Holds for these priors:**
   - **hard floor:** P2, P3, P4 (capped) and log-uniform, all PROVED;
   - **soft floor:** the growing-shape Gamma and ramp-Pareto, PROVED (ramp-Pareto still needs its default α);
   - **witness:** a Laplace prior at 2ℓ_n, PROVED.
   - **Negative controls:** the unfloored Gamma, beta-prime and half-Cauchy are FALSE (prop:C).
4. **Still open (not blocking):**
   - learned σ with a soft floor;
   - a prior on ψ = σλ;
   - the minimal floor (O5);
   - faster rates (round 2+);
   - necessity away from τ = ½.

**Defaults fixed by the judge (H3):**
- the prior is on raw λ, independent of σ (cor:A1L);
- κ = 10⁻⁴ on raw λ: a type-1 gap with σ learned, stated as not unit-equivariant;
- P3 uses (1, 1, 1000);
- soft-floor priors run at fixed σ only.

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

