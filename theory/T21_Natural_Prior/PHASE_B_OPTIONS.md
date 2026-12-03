# T21 Phase B: options memo (Theory head, Thu 2026-12-03)

**Status.** Head memo for HQ's decision. No proposers are involved and nothing here is reviewed. Labels refer to frozen T-11 (cf5d81e) and to the T21 R1/R2 rulings.

**Where Phase A leaves us** (R2 judge: SETTLED).
- Headline rate n^{−1+1/(2r)} at fixed σ₀ under A/B.
  - Hard floor: Theorem I.
  - Soft floor: Theorem II, under (T).
  - Prior conditions: Λ0, Λ1, Λ3H/Λ3S.
- Menu items 1–6 verified.
- **What the prototype runs.** It runs P2, P3 or P4 on raw λ with σ learned. That is covered at the headline rate by T-11 cor:A1L under (M), as a type-1 gap. No theorem covers anything faster than the headline for it.

## The five items

### (i) KP and the faster rows (adaptivity)
- **The result.** One prior property, the key property KP. Beyond the target dimension, the prior makes the evidence-inflation envelope integrable, so that ∫_{K(λ)>Ax} e^{I_n(λ)} G_n(dλ) ≤ e^{−(C_D+B+1)x}. Its two halves are Λ2 (the dimension tail L4a) and Λ3 (the floor).
  - KP would give the oracle inequality of thm:A at faster targets: the Sobolev row n^{−2r/(2r+1)}, small V*, and polynomials.
  - The R1 Remark 9 oracle form already shows that Theorem II's argument does not use the floor order of the target.
- **What T-11 already has.**
  - Faster rows for density priors (P2, P3) are COND on (L4b), σ₀f̲ > τ(1−τ) (cor:A2).
  - For P4 they are PROVED via (L4a), but with a noise-dependent threshold b ≥ b*(k, f̲), or with a growing rate at a factor and an impractical onset (cor:A2P4).
  - With σ learned, the faster rows for P2 and P3 are OPEN (O2(i)).
- **Value to the paper: highest.**
  - It is Felipe's "key property" story: one condition, checked for several priors, in the Ghosal style.
  - It is the novelty beyond relabelling T-11 (PLAN_FINAL D6).
  - It speaks to Meng's adaptivity question.
- **Value to the product: high.** The pilots show learned priors choosing λ near the oracle on S. No theorem explains this today.
- **Difficulty.** Hard in its fully tuning-free form. The known obstruction is that under A/B alone the under-smoothing step needs (L4a) with a noise-dependent rate, or (L4b).
  - A realistic round-1 target is "KP ⇒ faster rows" at fixed σ, with KP checked for P4 and its D4 status stated honestly.
  - Whether KP is close to necessary is a stretch goal.
  - Estimate: 2–3 rounds.
- **Depends on.** Phase A only. The learned-σ version depends on the techniques of (iii).

### (ii) Learned σ with a soft floor (G-L)
- **The result.** A Theorem II with σ learned, the analogue of cor:A1L for Λ3S.
- **Paper value: moderate.** It completes the 2 × 2 table of hard/soft floor by fixed/learned σ.
- **Product value: low today.** No prototype runs a soft-floor prior, and HQ ruled that soft-floor priors run at fixed σ only. It would matter only if item 5 or 6 enters the product.
- **Difficulty: medium to hard.**
  - The evidence envelope must be uniform over σ. The menu memo's unsketched expectation is ι_n ≤ e^{−(1+η)n log n}, which item 5 (p_n ≈ e^{−0.19 n log(en)}) may not reach.
  - So the result could also come out as a negative for item 5.
  - Estimate: 2 rounds.
- **Depends on.** Phase A, and plausibly the scale-localization tools of (iii).

### (iii) A prior on ψ = σλ (a unit-equivariant default)
- **The result.** A learned-σ theorem for a prior on ψ = σλ independent of σ. It would make the default κ unit-free and remove the type-1 gap that HQ recorded in D4.
- **Product value: high.** It changes what the shipped default means. The theory would then cover a default whose meaning does not depend on the units of y.
- **Paper value: moderate.** It is a cleaner statement, and a natural reviewer question ("why is your floor in the units of y?").
- **Difficulty: medium.** X18 (R2, an unchecked sketch) shows that the convexity step of thm:AL survives once t^m is absorbed into the scale weight. What remains is scale localization and a common denominator: a re-run of thm:AL in ψ coordinates, not a new method. Estimate: 1–2 rounds.
- **Depends on.** Phase A, and thm:AL and cor:A1L (EXISTING).
- **If proved, the prototype's coordinates change.** That is a product decision for HQ and Felipe, routed to Engineering (ED).

### (iv) O5: the minimal floor between a_r log n and n^{r−1/2}
- **The result.** The smallest tuning-free hard floor that still gives the headline rate under A/B, or a sharp necessity bound in that range.
- **Paper value: high if it is sharp,** since it would turn "sufficient" into "sharp".
- **Product value: indirect.** A lower floor binds less often, but the onset and the constants matter more at practical n.
- **Difficulty: hard; open research.**
  - It needs a sharper evidence envelope just below the floor than Lemma 5, as R1 Remark 6 notes; T-11 lem:under bounds only a restricted expectation there.
  - Estimate: 3 or more rounds, with no guarantee.
- **Depends on.** Nothing new. It is independent of (i)–(iii).

### (v) Necessity at τ ≠ ½
- **The result.** Extend prop:C (a)–(c), Cor. 10 and Prop. 11 from the median to a general τ.
- **Paper value: modest.** It removes a stated scope limitation (D3).
- **Product value: low.** It changes nothing the prototype runs.
- **Difficulty: low to medium.** The constructions are explicit bounded laws. The asymmetric check loss changes the constants, not the mechanism. Estimate: 1 round.
- **Depends on.** Nothing new.

## Recommended order
1. **(i) KP and faster rows at fixed σ.** This is the main paper result and the "key property" story Felipe asked for. Start it now.
2. **(iii) ψ = σλ, in parallel with (i) if capacity allows.** It is product-critical and medium-difficulty, and it reuses EXISTING thm:AL. It also supplies the tools for the learned-σ versions of (i) and (ii).
3. **(v) τ ≠ ½.** A short round that closes a scope caveat. Run it when the proposers are between rounds of (i).
4. **(ii) G-L, only if a soft-floor prior is wanted in the product.** Otherwise park it, labelled OPEN.
5. **(iv) O5. Park it as open research,** and say so in the paper.

**Protocol note.** Each item would run as its own T23 track (blind proposals, Sol, merge, council, judge), with an exhaustive R1 and fixes only from R2. Running (i) and (iii) in parallel would need two pairs of proposals per round, from the same standing proposers or from a second pair. That is HQ's call on capacity.
