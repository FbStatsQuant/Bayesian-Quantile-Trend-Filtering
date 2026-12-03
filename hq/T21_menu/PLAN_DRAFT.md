# T21 natural-prior track: overall plan (HQ draft for adviser feedback, 2026-12-02)

Status: DRAFT. Felipe asked the Fable and Astra advisers to give feedback on this plan. HQ then takes the final decision ("as CEO"). Nothing below has been dispatched to Theory.

## Goal

Find the **key property** the prior on λ needs for posterior contraction in Bayesian quantile trend filtering. Codify it as a fixed set of assumptions on the prior, prove a general contraction theorem from those assumptions alone, and verify the assumptions for several priors natural to λ. The structure follows Felipe's Large Prior paper and Wei & Ghosal (2020); their priors are not targets, only their structure is.

## Felipe's decisions (OWNER_RULES T21)

- **σ fixed first.** Learned σ is a later extension.
- **A hard floor is acceptable** only if the algorithm implements it invisibly or tuning-free, with a default from n and k and no user knob. Also explore priors with different behaviour and **no hard floor**.
- **Sampler design comes after a good prior set exists.** It is Engineering's task. Samplability does not exclude a prior.
- **Noise scope (Felipe):** T-11 v1's general noise assumptions A/B. **Never assume the data are ALD-generated**, not even as a remark; none of our cases or simulations are. The ALD is only the working likelihood. A no-floor result may add an explicit, mild tail condition on the noise (for example, one that bounded non-ALD errors satisfy). Flag any such extra condition.

## Protocol for every round (Felipe, 12-02; OWNER_RULES T23)

1. **Two individual advisers**, Fable and Astra, each write a blind proposal.
2. **Sol** assesses how far the two proposals diverge.
3. **If they diverge:** a new, fresh Fable rules between them. It may disregard one proposal entirely. It may reject both if both are bad, in which case the round starts again (expected to be very unlikely).
   **If they do not diverge:** the original Fable adviser merges the two proposals.
4. **Council:** Fable, Astra and Neon review the result, as fresh reviewers blind to each other.
5. **An independent judge** decides which council findings are worth pursuing.
6. **The next round** starts from the judge's rulings. A round with nothing worth pursuing closes the phase.

Lesson carried from T-11: before each council round, the advisers check every summary sentence against its displayed statement, in both directions. In T-11, rounds 3–6 each failed on summaries that had drifted from their statements.

Standing rules apply:
- labels PROVED / COND / OPEN / FALSE;
- no python or R on the PC;
- delegates never commit or push;
- HQ commits and pushes;
- dates come from commits;
- third-party PDFs stay local.

## Phases

### Phase 0: kickoff and reading
- Everyone reads Large Prior, Wei–Ghosal, the frozen T-11 write-up (cf5d81e) and its summary, and the necessity results (props C/D), immediately before starting.
- **Comprehension gate.** Each adviser writes a one-page parallel memo mapping Large Prior and Wei–Ghosal onto λ, including where the analogy breaks: λ is one global parameter. The memo is checked before any proof work.
- The current menu memos (`menu_fable.md`, `menu_astra.md`) may partly serve as this gate.

### Phase 1: diagnosis (what made T-11 work)
- Build a **property ledger**. For each step of Theorem A's proof, record which property of the prior is used and how strongly. The steps are: evidence bound, localisation, numerator/shell bounds, and small-λ treatment.
- Set the ledger against the necessity side: props C/D, and the claim that full-support priors can fail uniformly over A/B.
- Output: candidate key properties, each labelled sufficient, necessary, or gap.

### Phase 2: codify (general theorem)
- Choose the assumption set. Candidates: a soft floor in effective-dimension form, mass at the right penalty order, and an upper-tail condition for adaptivity.
- Prove the general theorem from the assumptions alone.
- Show the assumptions are close to necessary. At minimum, show that none can simply be dropped.
- Review rounds run until a round is clean.

### Phase 3: the menu
- Verify the assumptions for 4–6 natural priors, each under its own restrictions, as in Wei–Ghosal §3.
- Add counterexamples: priors that fail a condition, with the reason.
- Include at least one no-hard-floor candidate, or a proof that none exists under A/B with σ fixed.

### Phase 4: Engineering (once the menu is provisional)
- Sampler design for the menu priors, possibly an augmented Gibbs sampler (Felipe: later, Engineering's task).
- Exactness tests with deliberately wrong controls.
- A pilot comparing accuracy, coverage and mixing.
- Any hard floor must be implemented tuning-free.

### Phase 5: write-up
- A clean round, then a plain-language summary for Felipe.
- Writing and Felipe decide whether this becomes a paper section or a separate paper.

## Open questions for the advisers' feedback

1. Is the phase order right? Should Phase 1 (diagnosis) come before or alongside Phase 3 (menu)?
2. Is the comprehension gate worth a separate step, or do the menu memos already cover it?
3. What scope is realistic before a first deliverable to Felipe?
4. Are the right risks named? For example: no-floor impossible under A/B; adaptivity requiring exact ALD; the general theorem being too weak to cover P4.
5. Should the advisers who wrote the menu memos stay on as the track's standing advisers, or should the track start with fresh ones?
6. Anything missing, or anything to cut.
