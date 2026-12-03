# T21 round log

Kept by the Theory head. Entries are dated by the git commit calendar (CT). Commit hashes are authoritative.

**Protocol (OWNER_RULES T23, PLAN_FINAL D8).**
1. Blind proposals from Fable and Astra.
2. Sol rates the divergence.
3. Merge or ruling:
   - if the proposals diverge, a new fresh Fable rules, and may discard one proposal or both (both discarded restarts the round);
   - if not, the original Fable adviser merges.
4. Before the council: a summary-vs-statement sweep, and a check of every restated T-11 result against cf5d81e with its label.
5. A blind council: fresh Fable, Astra and Neon.
6. An independent fresh Fable judge.

Every step is reported to HQ, which updates `hq/T21_menu/ASSUMPTION_TRACKER.md`.

## Team

| Role | Agent | Provider | Thread |
|---|---|---|---|
| Proposer (Fable) | Fable 5.2, high | claude-personal (P1) | `thread:delegated-task:command%3Amcp%3A41d0a0e6-a4cf-4e55-ad7d-2f3fcba21d64%3Adelegate-task%3Aae7bc8f5-fb49-40fc-8143-814ea8e7b9a8` |
| Proposer (Astra) | gpt-6.2-astra, high | codex | `thread:delegated-task:command%3Amcp%3A41d0a0e6-a4cf-4e55-ad7d-2f3fcba21d64%3Adelegate-task%3A9011d433-a954-4c3b-a192-1e065f88f17f` |

Sol, the arbitration Fable, the council and the judge are fresh each round (T23, D7). They are recorded here when spawned.

## Round 1: the assumption round

**Thu 2026-12-03.** Felipe gave the go, via HQ's kickoff.
- **Folder.** Created this folder and `rounds/R1/PROPOSAL_TASK.md`, which follows PLAN_FINAL §1–2.
- **Head's flag added under 4a.** If the Λ3S rate depends on the noise constant H, a prior that meets it is not tuning-free (D4). Each proposer must answer this explicitly.
- **Providers.** Both proposers were checked at effort high: Fable on CP, Astra on codex.
- **Task sent.** The task went to both proposers.
- **H2 received** from HQ: Engineering's audit (2d7bd2c) and HQ's rulings (PLAN_FINAL §4b, be1bb29).
  - **Questions recorded.** Q1 (raw λ vs ψ = σλ), Q5 (κ on raw λ or on σ₀λ) and Q3 (P3's β and its coordinates), plus the G-L flag, are in `rounds/R1/H2_QUESTIONS.md`.
  - **Routing (HQ).** The proposers are not interrupted. The questions go to the merge step, or to the arbiter if Sol rates the proposals divergent. The council and the judge then rule on them in round 1.
