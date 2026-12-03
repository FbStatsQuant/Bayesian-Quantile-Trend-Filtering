# T21 assumption tracker (OWNER_RULES T26)

This is the critical status board Felipe asked for. HQ keeps it current, and every HQ report on T21 leads with it.

- Status comes only from the round protocol (judge rulings) or from T-11 v1 (frozen cf5d81e, R7 clean).
- An adviser's own claim is labelled **unreviewed**.
- HQ has not re-derived any of this; it records verdicts.

Last updated: 2026-12-02 22:30 CT (seeded from the two blind menu memos, before round 1).

## Bottom line (read this first)

1. **Hard-floor version: encoded and sufficient (PROVED in T-11).** The assumptions behind the headline rate n^{-1+1/(2r)} are already encoded and proved sufficient in T-11 (thm:A / cor:A1(a), reviewed clean). They are:
   - proper and data-free;
   - window mass near the floor-order penalty;
   - no mass below the floor ℓ_n = κ n^{r−1/2}.
   Three priors are shown to satisfy them:
   - P2, the floored rescaled Gamma;
   - P3, the floored two-level Gamma (beta-prime marginal);
   - P4, the capped Gamma on effective dimension.
2. **What is new, and NOT yet established.** The genuinely new part of T21 is:
   - **(a)** a **soft-floor** version, with tiny but positive mass below the floor, under an explicit noise-tail condition (T);
   - **(b)** the **key-property** statement (KP), which would unify the floor and the faster-rate condition.
   Both advisers independently sketched the same core lemma for (a): the evidence at any λ is at most C·e^{Q*}. They agree on the shape of the requirement, but not on its exact form (rows Λ3S and T below). **All of this is unreviewed sketch.**
3. **Already settled necessity.** Under general A/B noise alone, no prior with full support works uniformly (prop:C(c)). So a soft floor *must* come with an extra noise condition such as (T). Bounded non-ALD errors satisfy (T).
4. **Novelty risk (Fable).** Item 1 alone would only relabel T-11. The new result has to come from item 2 and from the necessity side.

## Assumptions

| id | Statement (current best form) | Encoded? | Sufficient for theorem? | Source |
|---|---|---|---|---|
| Λ0 | G_n is a data-free probability law on (0,∞). | encoded (T-11 L1) | yes | thm:A |
| Λ1 | Window: G_n([λ*/q, λ*] ∩ [ℓ_n,∞)) ≥ e^{−B n e_o²}. At the headline this is G_n([ℓ_n, κ′ℓ_n]) ≥ e^{−B n^{1/(2r)}}. | encoded (T-11 L2 / floor-order window) | yes, with Λ3H | thm:A, cor:A1(a) |
| Λ2 | Dimension pricing above the floor: G_n(λ ≥ ℓ_n, K(λ) > t) ≤ C e^{−bt} for t ≥ Ax, with b ≥ b_*(k, f̲). Needed only for faster-than-headline rows (otherwise L4b). | encoded (T-11 L4a) | yes, for faster rows | thm:A, cor:A2 |
| Λ3H | Hard floor: G_n((0, ℓ_n)) = 0. | encoded (T-11 L3) | yes | thm:A |
| Λ3S | Soft floor: p_n = G_n((0, ℓ_n)) is tiny. Fable: p_n ≤ e^{−(H+η)n}. Astra: −log p_n / n → ∞. | **draft, two forms** | **sketch, unreviewed** | menu_fable §2.3; menu_astra |
| T | Noise tail, used only with Λ3S: P(Q* > Hσ₀n) → 0. Astra's form: P(Q*/n > H) = O(n^{−1/(2r)}), which is (M) at fixed scale. Bounded errors suffice. | **draft** | (part of Λ3S) | same |
| KP | Key property (Fable): beyond the target dimension, the prior makes the evidence-inflation envelope integrable, ∫_{K(λ)>Ax} e^{I_n(λ)} G_n(dλ) ≤ e^{−(C_D+B+1)x}. Λ2 and Λ3 are its two halves. | **draft** | sketch, unreviewed | menu_fable §2.1 |

## Priors × assumptions (headline rate, σ fixed, A/B)

| Prior | Floor | Status for headline | Notes |
|---|---|---|---|
| P2: λ/n^r ~ Gamma(1,1), floored | hard | **PROVED** (prop:P12, cor:A1(a)) | Already implemented (E-21 sampler). Likely first prototype (T25). |
| P3: two-level Gamma (beta-prime), joint law floored | hard | **PROVED** per Astra, citing prop:tlg and cor:A1(a); HQ has not cross-checked | conjugate draws |
| P4: K ~ Gamma(1,1) capped at K_0, λ = (n/K)^r | hard | **PROVED** headline (cor:A1(a)); faster rows cor:A2P4 under a rate condition | slice or ARS draw on log λ |
| Log-uniform on [ℓ_n, n^r] | hard | sketch (direct use of cor:A1(a)), unreviewed | truncated Gamma(m, U) draw |
| Growing-shape Gamma(a_n, a_n/(2ℓ_n)), a_n = n log(en) | **soft** | sketch under (T), unreviewed | conjugate; no faster rows |
| Ramp-Pareto (Fable) | **soft** | sketch under (T), unreviewed | menu_fable §3.4 |
| Unfloored fixed Gamma / half-Cauchy / beta-prime | none | **FALSE** under A/B (prop:C(a)(b)) | negative controls |
| Any full-support prior, uniformly over A/B | none | **FALSE** (prop:C(c)) | why Λ3S needs (T) |

## Open (to be settled by rounds)

- Λ3S: the exact required form (Fable's e^{−(H+η)n} versus Astra's super-exponential), and the constants and events.
- The minimal hard floor between a_r log n and n^{r−1/2} (O5).
- Whether KP is close to necessary.
- Necessity results are proved only at τ = 1/2.
