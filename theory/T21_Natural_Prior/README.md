# T21 Natural Prior

**Purpose.** The T21 natural-prior track (OWNER_RULES T21, T23–T26). It aims at:
- a Ghosal-style contraction theorem that uses only stated properties of the prior on λ, at fixed σ₀ under general A/B noise;
- several natural priors, each with a proof that it satisfies those properties;
- a prototype, built with Engineering.

The plan is `hq/T21_menu/PLAN_FINAL.md` (7a953b8). The status board is `hq/T21_menu/ASSUMPTION_TRACKER.md`, kept by HQ from judge rulings only.

**Status.** ACTIVE. Felipe gave the go on Thu 2026-12-03. Round 1, the assumption round, is running under T23. Every result is PRE-REVIEW.

**Key files.**
- `ROUND_LOG.md`: protocol steps and rulings, dated by the commit calendar (CT).
- `rounds/R1/PROPOSAL_TASK.md`: the round-1 task for the two standing proposers.
- `rounds/R1/proposal_{fable,astra}.{tex,pdf}`: the blind proposals, when they land.

**Base.** T-11 v1, frozen at cf5d81e (`theory/T11_Random_Lambda/WRITEUP.tex`). Every restated result carries its T-11 label and is checked against that text.

**Agents (owner rule P7, Felipe, 12-03).** Every agent lives inside the Theory thread, and HQ spawns no working agents.
- **Round 1.** The HQ-spawned Fable proposer (…ae7bc8f5…) finishes its R1 proposal. If Sol rates the proposals non-divergent, it also does the merge, as the original Fable adviser (T23). The HQ-spawned Astra proposer (…9011d433…) gets no further tasks.
- **Theory spawns everything else** with delegate_task from the Theory thread: Sol, any arbiter, the council (Fable on CP, Astra, Neon) and the judge (Fable on CP).
- **From R2 on,** Theory spawns its own standing proposers (Fable on CP and Astra on codex, both at high), briefed with the full R1 record. The two HQ-spawned proposers retire after R1.

**Owner clarifications (Felipe, 12-03; OWNER_RULES e58a84f and 2f71fc4).**
- **T23.** Fable and Astra each write an independent, blind proposal in **every** round, fix rounds included. No round may be a single-adviser pass. After a judge's rulings, both proposers fix blind, and then the round runs as usual: Sol, then merge or arbiter, then council, then judge.
- **P7.** HQ spawns only its own private advisers. Every working agent lives in its department. The R1 set-up above stays as it is.

**Review scope (owner rule T23, Felipe, 12-03).** This stops the T-11 pattern of one new finding per round.
- **Round 1.** The council review is **exhaustive**. It is the only round in which new issues on this material can be raised.
- **Round 2 onward.** The council and the judge rule **only on the fixes**: do the advisers' fixes resolve the issues already flagged and ruled? No new issues may be raised on material already reviewed.
- **The one exception:** an error introduced by the fix text itself. It is confined to the changed lines and labelled "fix-introduced".
- **The judge** rules only on issues the council flagged, and adds none of its own.
- **Briefs.** `COUNCIL_BRIEF.md` and `JUDGE_BRIEF.md`.

**Close-out items (done in the write-up pass at phase close, not in a review round).**
1. **Check-status labels** (HQ, 12-03). Update every one of them to match the judge rulings. Example: C4, C5 and the `tab:sp` rows are still labelled "unchecked" in R2, although R1 rulings §3 records them as council-checked. This is bookkeeping only.

**Phase B tracks (HQ, 12-03).**
- **B1 (`rounds/B1/`):** KP and the faster rows at fixed σ. Run by the first standing pair; τ ≠ ½ is slotted between its rounds.
- **B2 (`rounds/B2/`):** ψ = σλ with σ learned. Run by a second standing pair (Fable on CP, Astra on codex). Thread ids are in ROUND_LOG.
- **G-L** is queued next. **O5** is parked.
