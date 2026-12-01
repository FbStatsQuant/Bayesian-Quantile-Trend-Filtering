# T-11 brief to Theory: random λ, oracle information, adaptivity

**From HQ, on Felipe's order.** Theory starts only when this message arrives. Felipe has given the go.

## 1. The central message

On 12-01 Felipe pasted his chat with his adviser, Dr Meng Li, into HQ. It is saved **verbatim** at `theory/T11_Random_Lambda/ADVISER_CHAT_2026-12-01.md`: unedited, with timestamps. Everyone reads it before anything else.

- **Scope.** The first exchange (09:30–13:37) is about Felipe's separate SMC-BVS project and is out of scope here. From 13:38 onward the subject is BQTF Theorem 1.
- **Precedence.** The chat is the source. If anything in the HQ reading below disagrees with it, the chat wins.

**HQ's reading of what Meng is asking.** This is a reading of the conversation only; HQ has done no math.

1. **Meng sees random λ as the method's key feature.** In his words, "a key feature of our method is adaptivity via random lambda". Our theory, Theorem 1 in particular, only covers a deterministic λ. That leaves a gap and a puzzle: "do we need random lambda in practice?"
2. **Meng suspects the deterministic λ hides oracle information.** At first he notes that the λ sequence has no tuning parameter, so it looks usable in practice. He then points to the assumption V* ≤ V̄: it "indirectly implies conditions on the true theta, which depends on k … the current V* condition effectively uses k as sort of oracle information."
3. **Meng's two concrete questions.**
   - What if k is misspecified, larger or smaller than needed?
   - Does random λ show advantages in those misspecified cases?
4. **The story Meng wants. Felipe: "this is critically important".** Every result is judged by whether it serves this story. "The current deterministic lambda in the draft relies on some oracle information (via k as encoded in the V* condition). Then we show that random lambda can achieve adaptivity without relying on such oracle information." He judged this JASA- or AoS-level if it holds. The final write-up must make this contrast explicit: what the deterministic λ needs to know, and what the random λ does without knowing it.
5. **Felipe's position in the chat.** Felipe offered three options:
   - (a) keep the fixed-λ theorem and say the prior is there to avoid tuning or eBIC;
   - (b) extend the theorem to a learned λ (his words: "I don't know how such a proof would work");
   - (c) fix λ = n^2.5 with constant 1 as the default, which the user can change.

   **Felipe: (b) is the main target.** Extend the theorem to a learned λ, meaning a prior on λ, and pair it with the oracle-information argument from point 4. Options (a) and (c) are fallbacks only.
6. **Felipe's empirical remarks in the chat.** They are unverified; treat them as leads, not facts.
   - Posterior λ draws are close to the n^2.5 order for k = 2.
   - The posterior mean of λ is roughly n/‖Dθ‖₁, which "could adapt and help in misspecified cases."
   - Felipe himself added: "I have to look into it more carefully."
7. **Deadline.** Felipe wants this **as soon as possible**. Friday 12-04, when he updates Meng, is the hard cap, not the target.

## 2. The question

**Target, as Felipe set it:** Theorem 3 of Madrid Padilla & Chatterjee (2022), their slow-rate result for the PQTF estimator.

A screenshot of the statement is saved at `theory/T11_Random_Lambda/padilla_thm3_statement.png`. In summary:
- Take independent y_i satisfying Assumption A, with θ*_i the τ-quantile of y_i and V* = Θ(1).
- For every ε ∈ (0,1) there is a constant c_{1,ε}, depending only on ε and V*, with this property: if λ = c·n^{1/(2r+1)}(log n)^{1/(2r+1)} for some c > c_{1,ε}, then
  Δ²_n(θ̂^{(r)} − θ*) ≤ c_{2,ε}·n^{−2r/(2r+1)}(log n)^{1/(2r+1)}
  with probability at least 1 − ε.

Felipe's instruction: **"this is the theorem they have to break down bit by bit, we want to accomplish this by putting a prior on lambda."** The advisers break Theorem 3 down step by step and aim to reach its result with a prior on λ instead of a λ chosen as above.

This is the concrete form of the gap Meng identifies between Theorem 1 (deterministic λ = c·n^{(2k+1)/2}) and the method as run (λ ~ Gamma(a0, b0), updated with θ). Along the way, answer Meng's questions:

1. Does the deterministic-λ theorem rely on oracle information, either through k via V* ≤ V̄ or through the constant c?
2. What happens under a misspecified k, both too large and too small?
3. Does random λ achieve adaptivity without that oracle information? If it does, prove it. If it does not, or only partly, prove what holds and say exactly where it breaks.

A proved negative result counts as a result.

## 3. Handoff kit (full access, read in this order)

1. `theory/T11_Random_Lambda/ADVISER_CHAT_2026-12-01.md`, the central message.
2. `paper/sections/theory.tex`: Theorems 1–2 and the remark comparing fixed and random λ.
3. `paper/sections/appendix_theory.tex`: the full proofs.
4. `paper/sections/appendix_assumptions.tex`: Assumptions A/B and V* ≤ V̄, with the values for the simulated signals.
5. `paper/sections/methodology.tex`: the priors on λ and σ and the samplers.
6. `writing/W09_Thm1_Guide/thm1_guide.pdf`: a roadmap of the Theorem 1 proof and how each lemma is used.
7. `theory/THEOREM_INDEX.md`, `theory/T05_Proofs/`, `theory/T09_Joint_Theorem/`: past Theory work.
8. `lean/BQTF/`: what is machine-checked.
9. **The advisers must re-read this in full:** `literature/Padilla_Risk Bounds for Quantile Trend Filtering.pdf`, Madrid Padilla & Chatterjee (2022), *Risk bounds for quantile trend filtering*, Biometrika 109(3), 751–768; the paper cites it as `madrid2022risk`. Theory's earlier breakdown is `theory/T07_Bayes_Thm3/PADILLA_THM3_BREAKDOWN.md`. Reread the paper itself; don't rely only on that breakdown.

## 4. Team (all spawned by the Theory manager inside the Theory thread)

All Fables come from **CP**. Six agents, all separate instances:

| Role | Agent | Job |
|---|---|---|
| Adviser 1 | Fable (CP) | works the problem |
| Adviser 2 | Astra 6.2 | works the problem |
| Reviewer 1 | Fable (CP), not an adviser | reviews the advisers' write-up |
| Reviewer 2 | Neon | reviews the advisers' write-up |
| Reviewer 3 | Astra, not an adviser | reviews the advisers' write-up |
| Judge | Fable (CP) | rules on each reviewer claim: **substantiated** or **nitpick** |

## 5. The cycle

1. The two advisers work the problem together and produce one write-up: statements, full proofs, and what is shown false or left open.
2. The three reviewers each review that write-up independently and don't see each other's reviews before submitting.
3. The judge rules on every claim with a one-line reason: substantiated (must be fixed) or nitpick (logged, no action required).
4. The advisers fix every substantiated claim, and the next round begins at step 2.
5. Stop when a round produces no substantiated claims. Nothing is labelled solved before that.

Keep a round log in `theory/T11_Random_Lambda/`: each review, the judge's rulings, and each fix.

## 6. Deliverables

- **Progress reporting (Felipe's order: "Theory manager must be reporting what progress is being done").** The Theory manager reports to HQ at every milestone without being asked:
  - when the six agents are spawned, with their names and models;
  - when the advisers' first write-up is done;
  - the outcome of each review round: how many claims were substantiated or nitpicks, and what is being fixed;
  - every blocker or usage-limit pause, as it happens.

  Keep each report short. No silence longer than a few hours while work is running.
- **As soon as possible:** Felipe wants the result ASAP. Send HQ a short progress note at the end of every review round: what is proved, what is in review, what is false or open, with no overclaiming. Don't wait for the final round.
- **Hard cap, Thursday 12-03 evening:** whatever stands by then goes to HQ as the status note Felipe uses with Meng on Friday.
- **Final:** theorem statements, full proofs, and the judge's log of the last clean round. A plain-language summary goes to Felipe through HQ.

## 7. Rules

- Opus, Sonnet and Haiku may only support: typesetting, checking statements against the paper, literature lookups. They don't prove anything.
- Any simulation or compute request comes to HQ first, with a measured pilot cost. Nothing runs without Felipe's OK.
- Do not edit the paper. Corrections or new results go to HQ, which routes them to Writing.
- Commit with explicit paths only (`git commit -- <paths>`), quote hashes only after git returns them, and HQ pushes.
- If an agent hits a usage limit, it pauses until the reset and does not switch provider.
