# T21 plan: Fable adviser feedback (2026-12-02)

Read: `PLAN_DRAFT.md`. Not read: any Astra file. References to "my memo" are to `menu_fable.md`. Labels as in T-11; *sketch* means mine and unreviewed.

## Answers to the six questions

**1. Phase order.** Keep diagnosis first, but make it short and fold it into Phase 2.
- The ledger is mostly a reading of T-11's own proof, and it is small:

  | Step | What it uses from the prior |
  |---|---|
  | lem:den (evidence) | the window mass; the floor only to fix a constant |
  | lem:local (localisation) | the floor, essentially; this is the only step that cannot run below ℓ_n |
  | shell bound | nothing, for penalties above the target |
  | lem:under | the dimension tail L4a |
  | lem:lr | nothing; it is the calibration branch L4b |
- So Phase 1 is one adviser round with no council, delivered as the first section of the Phase 2 proposal.
- Split Phase 3. Restating the priors T-11 already covers (P2, P3, capped P4) can run alongside Phase 2. New priors wait for the assumption set.
- The counterexamples of Phase 3 belong with the necessity part of Phase 2; they are the same results (prop:C, prop:B).

**2. Comprehension gate.** The menu memos cover it; do not add a step. One correction to the gate's wording: the analogy does not break mainly because "λ is one global parameter". It breaks because the working likelihood is not the law of the data, so Large Prior's identity E₀D_n = 1 fails and the evidence of a set can exceed its prior mass. That one fact produces both the floor and the threshold in L4a. HQ should also check the premise that Large Prior verifies four priors: the copy in `literature/` verifies the horseshoe only; the four are in Wei–Ghosal §3.

**3. Realistic first deliverable.** At fixed σ:
- the template theorem in assumption form, which with a hard floor is thm:A relabelled (PROVED);
- the soft-floor extension under an explicit tail condition (T) (my lemma, *sketch*; short, but it needs a blind round);
- four verified priors: P2, log-uniform with P3, capped P4, and the unfloored growing-shape Gamma;
- the necessity statement for sub-floor mass (prop:C), and prop:B for the upper tail.

This is one or two rounds, because most of it is already proved. Leave out of the first deliverable: learned σ, the uncapped P4 and the minimal floor (O5), faster rows without calibration (O1), and truths rougher than the working order (O4).

**4. Risks.** Two of the three named risks are mis-stated, and one is not a risk.
- *"No-floor impossible under A/B"* is already decided, not a risk. Uniformly over A/B at fixed σ, any prior with mass below a_r log n fails (prop:C(c), PROVED). The live question is whether a soft floor works under (T). Phase 3's "or a proof that none exists" should be reworded accordingly.
- *"Adaptivity requiring exact ALD"* should not be stated in those terms at all. Under A/B the faster rows are PROVED for P4 and conditional on L4b for density priors. The real risk is that adaptivity needs a noise-dependent constant: the threshold b_*(k, f̲) for P4, or σ₀f̲ > τ(1−τ) for the others. The alternative, a growing rate, has an onset beyond any practical n.
- *"General theorem too weak to cover P4"* is the wrong way round. thm:A covers P4. The risk is that the general theorem is T-11 with new labels and adds nothing unless the soft floor or a sharper necessity result goes in.

Risks that are missing:
- **Onset.** With the proof's constants the headline starts near n ≈ 2.5×10⁹ at κ = 10⁻⁴. A menu of "natural" priors inherits that, and a reader will ask.
- **The scale constant cannot be removed.** κ, or the location of a soft-floor prior, is Theorem 1's c. "Tuning-free" needs a definition before Phase 2, or every prior fails it.
- **The necessity side is median-only.** prop:C is at τ = ½ and fixed σ; T-11 says nothing is proved there for other τ.
- **A provable soft floor may look like a hard one.** Under my lemma the mass must fall to e^{−Θ(n)} within a constant factor below the floor order, so the ramp is steep. A genuinely gentle soft floor is O5.
- **The theorem fixes σ while the algorithm samples it.** This gap is known; say it in the plan.
- **My soft-floor lemma is unreviewed.** If it fails, both no-floor candidates go back to OPEN.

**5. Standing advisers.** I wrote one of the memos, so my view here is not disinterested. Keep the two menu advisers as standing proposers: the context is expensive to rebuild. Do not let either one check their own new claim. In particular the first check of my soft-floor lemma should be by someone else. The council is fresh by protocol, which covers the rest.

**6. Missing, and what to cut.**

Missing:
- **The statement class, decided first.** Uniform over A/B forces a hard floor. Uniform over A/B with (T) allows a soft one. Pointwise in the law is a third option. The assumption set depends on this choice.
- **The target of the theorem.** Floor-order headline only, or the faster rows too? The upper-tail condition matters only for the second.
- **Acceptance criteria for "natural" and "tuning-free".** Suggested: the prior is stated on the bandwidth or on K(λ), is free of n in those units apart from the floor, and has no constant that depends on the noise or on V*.
- **Units.** State the prior on σ₀λ so the floor constant has no units.
- **Alignment with learned σ.** Choose (T) so that it is implied by (M); the later extension then needs no new noise condition.

Cut or soften:
- The separate comprehension step, and a separate review cycle for the ledger.
- "Show that none of the assumptions can be dropped." This is realistic for the sub-floor condition and for the upper tail. For the window under A/B I know no necessity result; do not promise one.
- "Coverage" in the Phase 4 pilot. No theorem here concerns coverage; keep it only if labelled exploratory.
- Any mention of ALD-generated data in the risk list, per Felipe's rule.

## One suggestion on the protocol

The lesson from T-11 is about summaries drifting from statements. For this track the first deliverable is largely a restatement of T-11, so the same risk is higher. Require each restated result to carry its T-11 label and to be checked against the frozen text at cf5d81e before the council sees it.
