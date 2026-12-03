# Owner rules: the BQTF rulebook

This file is the single place where every rule Felipe (the owner) has set is written down, so that any thread on any machine can pick up the work from it. HQ owns the file. The scribe keeps it current.

**How it works**
- When a rule is set, it is added here the same day, with its date and source.
- A rule found elsewhere in the repo is copied here with a pointer to where it came from.
- If this file and an older document disagree, this file wins. Report the conflict to HQ.
- An owner quote in quotation marks is verbatim.

Last updated: 2026-12-02 (scribe, after HQ's §8 rulings of 12-02; O12/O13 order fixed; T15–T20, W10, E20–E22 added; §8 items 1–4 stay open for Felipe at submission time).

## 0. The project goal (Felipe, 2026-12-02, verbatim in substance)

Every theory and engineering decision is judged against this goal.

**Bottom line (Felipe):** "a worked out contraction rate theorem, with a specific sampler that satisfies the most important requirements, especially the prior on lambda".

**Clarification (Felipe, 12-02):** "what I want is an algorithm that is represented by the theorem for the most part". The method the paper runs should be, for the most part, the model the theorem covers: the same λ prior with the same constraints, σ learned, and the same likelihood. Any remaining gap between the two, such as MCMC error, adaptation, or a moment condition on the noise, must be small and stated.

**The template is Felipe's Large Prior paper (literature/Large Prior.pdf).** Its theorem assumes σ known and a Horseshoe whose global scale τ_n is deterministic and satisfies strong prior conditions (WG3–WG5). The algorithm is the ordinary Gibbs sampler: on data σ is unknown and sampled, and even τ is sampled (half-Cauchy) instead of being fixed. The paper says the numerical illustrations "use practical implementations and are interpreted separately from these guarantees." For BQTF this means:
- The theorem may hold σ FIXED. It states conditions on the λ prior and proves that one specific prior meets them, with constraints such as a floor, n-scaling or restricted hyperparameters.
- The sampler uses that same prior family with σ sampled, and may relax the constraints in practice.
- A learned-σ theorem is NOT required for the headline.
- "Pretty close, for the most part", not a perfect representation.

**What Felipe does NOT want (12-02):** "a theorem that lives in a bubble and has no empirical, working algorithm". This has three consequences:
1. No theorem result is a headline unless its prior is implemented in the sampler, runs, mixes, and has been checked on the VS/S designs.
2. Results about priors that are not implemented are secondary at most. Today that means P4 and the "oracle-free" corollary.
3. The theorem and the algorithm are developed together: Engineering implements the candidate prior while Theory proves it.

| # | Goal |
|---|---|
| G1 | **A contraction-rate theorem**, stated under assumptions on the prior of λ that lead to contraction. Plus **a specific choice of prior**, ideally close to the sampler structure we have now, with a **mathematical proof that it satisfies those assumptions**. Constraining some parameters is acceptable if needed, as Felipe did in his Large Prior paper. |
| G2 | **A sampler** that represents, or at least comes close to, the model the theorem covers. The posterior of σ still uses the data, so σ is learned, not fixed. The sampler must be computationally useful. |

## 1. Organisation and command

| # | Rule | Set | Source |
|---|---|---|---|
| O1 | HQ on Felipe's PC is the CEO. The PC department threads (Theory, Engineering, Writing, Lean) are the managers of record. The Owls threads are superseded. | 12-02 | Felipe to HQ |
| O2 | Felipe takes questions only when they set the project's direction. HQ decides everything else and reports what happened. | 12-02 | Felipe to HQ |
| O3 | HQ deploys its own advisers (Fable and Astra) as agents inside the HQ thread. | 12-02 | Felipe to HQ |
| O4 | Departments may message each other directly. Engineering and Theory keep a standing direct line. Decisions are copied to HQ. | 12-02 | Felipe to HQ |
| O5 | Push and merge everything, so that every department can see all the information. Only HQ pushes. Departments commit locally. | 12-02, earlier | Felipe to HQ; engineering/README.md |
| O6 | Every rule Felipe sets is written down in the repo (this file), because threads move constantly. | 12-02 | Felipe to HQ |
| O7 | A Haiku scribe continuously updates and organises the repo (§9). | 12-02 | Felipe to HQ |
| O8 | Ask Felipe before reviving any Owls agent. When Owls returns: fetch and reconcile its unpushed commits before any push, tell the old Owls threads to stand down, and pull the Owls checkout before it commits again. | 12-02 | launcher brief |
| O9 | HQ does no math. The analysis belongs to Theory and to the advisers. | standing | HANDOFF_STATE §0 |
| O10 | Treat Felipe's personal details as private. | standing | all briefs |
| O11 | Report progress at every milestone, unprompted and short. Never stay silent for hours while work is running. Never overclaim. Label results PRE-REVIEW until a round comes back clean. | 12-01 | T-11 BRIEF §6; HANDOFF_STATE §2 |
| O12 | The E-19 default-prior question was delegated to HQ by the owner: HQ pre-registered the design before any fit, and no E-19 fit ran before that. | 11-26 | engineering/E19_Default_Prior/README.md:3 |
| O13 | The whole repo must be fully organised: "it must be a faceless mass of files right now, I want it fully organized". The work is led by an HQ Sonnet organiser, with the Haiku scribe on mechanical work. Every browsable folder gets a README, and `hq/REPO_MAP.md` indexes everything. Moves follow an HQ-approved move map (`hq/REORG_MOVE_MAP.md`). Active areas are frozen until their work ends. | 12-02 | Felipe to HQ |

## 2. Providers, models and effort

| # | Rule | Set | Source |
|---|---|---|---|
| P1 | **From Thu 12-03, 07:00 CT: every Fable agent (`claude-fable-5-2`) runs on Claude Personal (`claude-personal`). Every other Claude agent runs on Claude Work (`claudeAgent`).** "Other" means Opus managers, Sonnet and Haiku. Claude Third (`claudeAgent_claude_third`) is not used. Standing Fable agents keep their threads (R0): at the switch they are reconfigured to `claude-personal`, not replaced. Astra and Sol (`codex`) and Neon (`antigravity`) are not Claude and keep their own providers. *History:* from 12-02 until the switch, every Claude agent, Fable included, ran on Claude Work. That rule replaced an earlier 12-02 rule that used Claude Third only. | 12-02 21:58 CT (effective 12-03 07:00 CT) | Felipe to HQ |
| P5 | **Working hours from Thu 12-03: start at 07:00 CT and do not stop unless Felipe says so.** Felipe calls pauses himself, to pace his subscription usage limits. P3 still applies if a limit is actually hit: pause until the reset, and never switch provider or account. | 12-02 21:58 CT | Felipe to HQ |
| P6 | **HQ's role while Theory and Engineering work together** (Felipe, verbatim intent). HQ acts as CEO. It does not do most of the technical thinking. It makes sure the plan is sound and that work is progressing in the right direction. HQ is very active on operations: it keeps cooperation between Theory and Engineering smooth, routes questions and hand-offs between them, compacts threads that grow too large (but not while a thread has a background wait it depends on), and saves and pushes everything relevant. | 12-02 22:10 CT | Felipe to HQ |
| P7 | **HQ spawns no working agents. Every agent lives inside the owning department's thread** (Felipe, 12-03, verbatim intent: "all other agents must be inside theory thread"). For T21 this means Theory spawns Sol, any arbiter, the council, the judge, and every later-round adviser. The one exception is the T21 Fable proposer that HQ spawned on 12-02: Felipe said "let it work". It finishes its R1 proposal, and as the original Fable adviser it also does the R1 merge if Sol rules non-divergent (T23). After R1, Theory spawns its own standing proposers, briefed with the R1 record. The Astra proposer that HQ spawned (finished) gets no further tasks. **Clarified by Felipe, 12-03:** HQ may spawn only its own private advisers, for HQ's own decisions. Every working agent lives in its department. The R1 set-up stays as it is. | 12-03 | Felipe to HQ |
| P2 | Every Theory agent runs at **high** effort and nothing above it: Claude effort high, Codex reasoningEffort high, Neon thought_level high. This also covers HQ's advisers. | 12-01 | ADVISER_BRIEF §7 |
| P3 | On a usage limit, pause until the reset. Never switch provider or account. | standing | all briefs |
| P4 | Opus, Sonnet and Haiku only support the work: typesetting, statement checks, lookups, records. They prove nothing. Fable and Astra do the proving. | 12-01 | T-11 BRIEF §7 |

## 3. Theory review protocol (T-11 and every later theory task)

| # | Rule | Set | Source |
|---|---|---|---|
| R0 | **The same agents are kept throughout the whole process** (Felipe, 12-02): the same two advisers (Fable, Astra), the same three reviewers (Fable, Neon, Astra), the same Fable judge, the same Sol divergence judge, the same Fable unifier, and HQ's same advisers. They spawn no new judges or advisers. Each agent is created once, the first time its role is needed on the PC, and is then continued on its own thread every round. Where any other rule here says "fresh", read it as "the standing agent for that role". Replace an agent only if its thread is unreachable (as with Owls); HQ decides, and records it here. | 12-02 | Felipe to HQ |
| R1 | The cycle: the advisers produce one write-up. Three blind reviewers (Fable, Neon, Astra; not advisers, and the same three every round per R0) review it independently. A judge rules on every claim, substantiated or nitpick, with a one-line reason. The advisers fix every substantiated claim. Repeat. | 12-01 | T-11 BRIEF §5 |
| R2 | Stop only when a round has zero substantiated claims. Nothing is labelled solved before that. "Perfectly worked out" means complete proofs and a clean blind round. | 12-01 | BRIEF §5; ADVISER_BRIEF §8 |
| R3 | **The judge is always Fable**, the same standing Fable judge every round (R0), on Claude Third at high. No other model judges. If Fable hits a usage limit, the round waits. | 12-02 | Felipe to HQ |
| R4 | **Adviser phase between rounds** (applies from the end of R1). (1) The Fable adviser and the Astra adviser (the standing ones, R0) each write their own proposal, blind to each other. (2) The standing **Sol 6.2** (codex `gpt-6.2-sol`, high) judges **how much they diverge, not correctness**: LOW, COMPATIBLE or EXTREME. (3a) If LOW or COMPATIBLE, the original Fable adviser unifies them. (3b) If EXTREME, a separate Fable unifier is used: it is created the first time this happens and then kept for every later round (R0). It unifies everything into one proposal and and may disregard a proposal entirely if it is much worse or incorrect. (4) The unified proposal goes to the reviewers. | 12-02 | Felipe to HQ |
| R5 | A round run on a pre-fix text cannot close the cycle. The stop rule applies only to a round on the finalised text. | 12-02 | HQ ruling (from R2) |
| R6 | Verify every adviser or auditor finding yourself before relaying it. No finding is accepted on the auditor's word. | standing | HANDOFF_STATE §2; T05 THEOREM_B_COMPLETE |
| R7 | SUPERSEDED by R0 on 12-02. The old rule was that every new review was a new agent. Now each review round continues the standing reviewer's own thread, and the reviewers stay blind to each other. | standing → 12-02 | HANDOFF_STATE §2; R0 |
| R8 | Never cite Madrid Padilla & Chatterjee (2022) Lemma 19 or Lemma 24. They fail as stated (T07 breakdown §8). | standing | HANDOFF_STATE §2 |
| R9 | Every assumption must be shown to hold on our simulation designs. | 11-23 | theory/T06_Alignment/L4a_assumption.md |
| R10 | Keep a round log (ROUND_LOG.md) with each review, each ruling and each fix. | 12-01 | BRIEF §5 |
| R11 | Padilla & Chatterjee (2022) is a template, not a law. Every item borrowed from it is re-checked, and known or suspected wrong items are never cited. | 11-24 | theory/T07_Bayes_Thm3/AUDIT.md:76 |
| R12 | **Fixes after a round** (HQ ruling on R1): Fable is the primary fixer. Astra cross-checks each fix, and every AL/A2L fix also gets a Fable cross-check, because Astra authored those sources. Under R0, "fresh Astra" reads as the standing Astra. | 12-02 | theory/T11_Random_Lambda/ROUND_LOG.md:78–95 (items 3–4) |
| R13 | **The judge's brief** (HQ ruling on R1): the judge also receives the R0 list, so that it rules "already known (R0 F#)" on repeats, not "substantiated". | 12-02 | theory/T11_Random_Lambda/ROUND_LOG.md:78–95 (item 4) |

## 4. T-11 (random λ): owner constraints

| # | Rule | Set | Source |
|---|---|---|---|
| T1 | The theorem is the priority of the whole project. Sampler and simulations wait for it. Quote: "i need the theorem worked out first, even if the sampler were dogshit …" | 12-01 | ADVISER_BRIEF §8 (verbatim) |
| T2 | The main target is Felipe's option (b), a prior on λ, and specifically the oracle-free general-noise (A/B) theorem. The template is Madrid Padilla & Chatterjee (2022) Thm 3: "this is the theorem they have to break down bit by bit". | 12-01 | BRIEF §2; ADVISER_BRIEF §8 |
| T3 | Meng's story ("deterministic λ uses oracle info via k; random λ adapts without it") is "critically important". The write-up must say explicitly whether it is true, partly true or false. | 12-01 | BRIEF §1 |
| T4 | The adviser chat (ADVISER_CHAT_2026-12-01.md) wins over any reading of it. | 12-01 | BRIEF §1 |
| T5 | Samplability is a hard rule. θ stays on the unchanged P-MALA proximal step, and every new block is "conjugate or at least samplable" in the same Gibbs sweep, with no extra MH tuning. The write-up states every full conditional and the ASIS point. HQ ruling of 12-02: an exact ARS draw from a log-concave conditional qualifies. | 12-01 / 12-02 | ADVISER_BRIEF §5 |
| T6 | The n^2.5 lead is dropped ("forget about the 2.5 if needed"). | 12-01 | ADVISER_BRIEF §5 |
| T7 | The λ-conditions block and check table are first-class. They are required in the write-up and in every round report, including whether beta-prime meets them. | 12-01 | ADVISER_BRIEF §6 |
| T8 | The frequentist side gets its own section (oracle-free estimator: ball centre, mode, selected λ), with each item labelled. | 12-01 | ADVISER_BRIEF §8 |
| T9 | Deadline: as soon as possible. Hard cap Thu 12-03 evening CT, when the status note for Felipe's Fri 12-04 update to Meng is due. | 12-01 | BRIEF §1, §6 |
| T10 | A proved negative result counts as a result. | 12-01 | BRIEF §2 |
| T11 | **Sequencing** (HQ ruling, ENG_THEORY_PLAN v3): the cap diagnostic runs first, then the sampler version is fixed, then the G/BP/DET pilot. P4 stays gated on R1's ruling on AL/A2L. | 12-02 | theory/T11_Random_Lambda/ENG_THEORY_PLAN.md:129, :145 |
| T12 | **Friday note to Meng** (HQ ruling): it carries R1's tally, labelled "pre-fix round", and must not say "reviewed clean". | 12-02 | theory/T11_Random_Lambda/ROUND_LOG.md:93 |
| T13 | **Friday headline** (HQ ruling on the Fable adviser F audit): "oracle-free" is dropped as a headline. The note states what the prior needs and what the guarantee assumes (V* ≤ V̄ at the working k), the single-level scope, and the onset caveat. The n^2.5 correction goes into the note. | 12-02 | theory/T11_Random_Lambda/ROUND_LOG.md:146–147 |
| T14 | **The prior choice** (options (a)–(d)) is a direction question for Felipe (O2), not an HQ call. P4 stays gated (T11). | 12-02 | theory/T11_Random_Lambda/ROUND_LOG.md:148 |
| T15 | **Rerun rule** (§8 item 6, resolved by HQ 12-02; folded into T1): all results are rerun top to bottom once the theorem and the sampler version are fixed. The quoted wording "Felipe's rule is that the method must match the theorem" stays **source unknown**: it is not found as an owner rule in the repo. | 12-02 | engineering/E07_Tuning_Free/hq_reviews/VP_E07.md:68 (quotes it) |
| T16 | **Theorem 1 target** (§8 item 10, resolved by HQ 12-02): the 11-24 target n^{−(2r−1)/(2r)}·(log n)^{1/(2r)} at λ_raw = c·n^{(2r−1)/2} is **superseded**. The paper's Theorem 1 (T07) governs: rate n^{−(2k+1)/(2k+2)}, no log, at λ = c·n^{(2k+1)/2}. | 12-02 (superseding 11-24) | theory/T07_Bayes_Thm3/PADILLA_THM3_BREAKDOWN.md:10; hq/STATUS_2026-12-02.md:226 |
| T17 | **Theorem B is not the fallback** (§8 item 11, resolved by HQ 12-02): Theorem B as fallback is **NOT in force**; T-11 superseded it. | 12-02 | theory/T05_Proofs/B_light_tail.md:7 |
| T18 | **σ learned governs** (§8 item 12, resolved by HQ 12-02): the W01 σ plan was dropped by the 11-24/25 scope rules. The project goal G2 (σ learned, §0) now governs. | 12-02 | writing/W01_Statements/reviews/RESPONSE_W01c.md:56; §0 G2 |
| T19 | **The T03 b0 decision is superseded** (§8 item 13, resolved by HQ 12-02) by T-11 under G1/G2. | 12-02 | theory/T03_Feasibility/MEMO.md:352 |
| T20 | **T2 stands; T13 is narrow** (§8 item 14, resolved by HQ 12-02): T2 stands for the theorem target. T13 governs only the Friday-note headline. | 12-02 | theory/T11_Random_Lambda/ROUND_LOG.md:146; §4 T2 |
| T21 | **Future to-do: the most natural prior on λ** (owner decision). The current setup is the **first attempt** and is kept if it holds: Theorem A / Cor A1 with the prior conditions L1, L3 and the floor-order window, and the priors P1/P2 (HEADLINE_STATEMENT_TENTATIVE.md, 241e98a). After Felipe signs it off, search for the most natural prior on λ. Several laws may meet the key conditions, as in his Large Prior paper, where the horseshoe is one of several that do. The search may change the conditions on the prior, that is, the theorem's prior assumptions. If a better option needs it, the sampler is to be **redesigned from scratch**. For this track only, that overrides T5's "unchanged P-MALA" constraint. Felipe: "still worth pursuing the optimal but most natural way." **Not started**: it opens only after Felipe's sign-off and is not part of the Thu 12-03 / Fri 12-04 deliverables. **First candidates for this track** (R3 judge-verified as candidates, NOT proved or reviewed; parked by HQ until R4 closes; rounds/R3/rulings.md, 0ef8dc3): A2, the *unfloored* growing-shape Gamma (conjugate, no floor), which would get the Theorem 1 rate with σ **sampled** on the paper's three designs, under (M) and a global density bound; A3, the fixed Gamma under (em); A4, P1 with σ sampled. **Felipe's framing for the track (brainstorm, 12-02, not a task yet):** identify the *key property* the λ prior needs, ideally close to necessary and sufficient, and codify it so it can be proved for several priors, as in his Large Prior paper (Ghosal-style conditions met by four priors under different restrictions). Ideas raised: a soft floor (remaining-mass condition) in place of L3; a menu of P1/P2, floored beta-prime, effective-dimension P4, half-Cauchy, log-uniform, A2. **Felipe's decisions (12-02, late evening):** (1) **σ fixed first**, because it is simpler; learned σ comes later. (2) **A hard floor is acceptable** only if the algorithm has a counterpart that is invisible or tuning-free to the user; **also explore** priors with different behaviour and no hard floor. (3) **Sampler design comes after a good prior set exists**; it is mostly Engineering's task later. (4) **Initial menu:** Felipe asked HQ to discuss it with a Fable adviser and an Astra adviser; HQ runs this discussion itself (`hq/T21_menu/`), and it is not a dispatch of the full track to Theory. (5) **Noise scope (Felipe, 12-02):** general noise A/B, as in v1. **Do not assume the data are generated by the ALD**, not even as a remark, because no case or simulation we ran is ALD. The ALD is only the working likelihood. A no-floor result may add an explicit, mild tail condition on the noise (for example, one that bounded non-ALD errors satisfy), stated as such. | 12-02 | Felipe to HQ, 2026-12-02 |
| T23 | **Round protocol for the T21 natural-prior track** (Felipe, verbatim intent). (1) Fable and Astra write blind proposals as individual advisers. (2) Sol assesses divergence. (3) If the proposals diverge, a **new** Fable rules between them; it may disregard one entirely, or both if both are bad (very unlikely), in which case the round begins again. If they do not diverge, the **original** Fable adviser merges both. (4) A council of Fable, Astra and Neon reviews. (5) An independent judge determines what is worth pursuing. (6) The next round follows. Felipe also asked the Fable and Astra advisers for feedback on the overall plan (`hq/T21_menu/PLAN_DRAFT.md`), with **HQ taking the final decision as CEO**. **Felipe, 12-03:** Fable and Astra each make an independent, blind proposal in EVERY round, fix rounds included. No round is a single-adviser pass. **Felipe, 12-03, scope of later rounds (prevents an infinite loop):** the round-1 council is responsible for finding ALL issues, so its review must be exhaustive. From round 2 on, the council and the judge rule only on whether the advisers' fixes resolve the issues already flagged and ruled. No new issues are raised on material that was already reviewed. The one admissible exception (HQ reading) is an error introduced by the fix text itself, which is confined to the changed lines and labelled as such. | 12-02 | Felipe to HQ, 2026-12-02 |
| T24 | **Final product of the T21 track** (Felipe, 12-02, verbatim intent). The track delivers four things. (1) **A contraction theorem** that relies only on stated properties of the prior on λ, in the style of Ghosal (Large Prior; Wei & Ghosal 2020). (2) **Several example priors, each with a proof** that it meets those properties. (3) **At least one working prototype that works well, end to end**, because "no method can live only in paper". (4) **A clear answer to two questions:** which priors, and how the whole model is sampled in practice, end to end. The prototype may differ subtly from the theorem's assumptions, the way the Large Prior sampler is "not 100% strict" with every requirement but is "a very accurate representation" of the theorem. Every such gap must be listed and justified. The prototype may be a sampler built already (for example, the E-21 P-MALA sampler with the floor and the line rule) if it complies with the assumptions. Sampler *design* still follows the prior set (T21 decision 3). The prototype is a required deliverable, so Engineering is part of the plan from the start, not an afterthought. | 12-02 | Felipe to HQ, 2026-12-02 |
| T25 | **Prototype order and theory–practice gaps for T21** (Felipe, 12-02, verbatim intent). **(1) First prototype:** the prior that will comply with the *final* form of the theorem and is closest to our product. P2 is the likely candidate, but the final theorem decides. "We will eventually build all samplers." At least one comes first, so that Felipe "can see with my own eyes the product actually works". **(2) Gap type 1, pragmatic and accepted:** the theory assumes σ fixed, but the prototype puts a prior on σ so that it adapts better to the quantiles. This is stated in the write-up as a pragmatic choice, with cor:A1L (learned σ under (M)) as supporting theory where it applies. **(3) Gap type 2, accepted only if unavoidable:** the analogue of the Cauchy prior on τ in Large Prior, where the theoretical requirement was numerically impossible but the algorithm was still very accurate. Avoid it if possible. Any such gap needs the approval of the Fable adviser, the Astra adviser, HQ and Felipe. **Engineering's audit labels every gap as type 1 or type 2.** | 12-02 | Felipe to HQ, 2026-12-02 |
| T26 | **The critical report for T21** (Felipe, 12-02, verbatim intent). Felipe will be around, but HQ acts on its own. The **one critical thing** HQ must report on is the encoding of the prior assumptions. It has three questions. (a) Are the assumptions on the prior on λ already encoded precisely, or is good progress being made? (b) Do they seem sufficient to prove the contraction theorem? (c) Do they hold for specific priors? Once these are established, and only parts of the theorem's proof are still being worked, Felipe can relax. HQ keeps `hq/T21_menu/ASSUMPTION_TRACKER.md` current with each assumption's precise statement, its status (draft / encoded / reviewed), whether it suffices for the theorem (sketch / proved / council-checked), and a per-prior verification matrix with labels PROVED / COND / OPEN / FALSE. Every report to Felipe leads with this tracker's state. The tracker uses only verdicts from the round protocol (judge rulings), never an adviser's self-assessment, and labels anything not yet reviewed as such. | 12-02 | Felipe to HQ, 2026-12-02 |
| T22 | **T-11 v1 frozen** (HQ ruling on R7 CLEAN, 99ac4f4). WRITEUP at **cf5d81e** (154 pp) is T-11 v1, the reviewed version, and is not edited further. The judge's six optional nitpick edits, plus the l.744 κ wording (A2: the prior depends on κ through its floor), go to an **errata list for v1.1**, which gets a short confirmation round. The "PRE-REVIEW" marks stay in the frozen text, and the status goes in a cover note. Per T12, external text may say "reviewed clean (R7)" for v1, but only next to the judge's coverage sentence: the paper-appendix constants (F3), (F4), (F6), the Lean files and the mixed-normal and Beta columns of the calibration table were not re-derived in the cycle. Felipe's sign-off of v1 opens T21. | 12-02 | HQ ruling; theory/T11_Random_Lambda/rounds/R7/rulings.md |

## 5. Paper scope and writing

| # | Rule | Set | Source |
|---|---|---|---|
| W1 | Only Writing edits the paper, and only on HQ's instruction. Theory and Engineering send corrections through HQ. | standing | BRIEF §7 |
| W2 | Paper scope (owner rules of 11-24 and 11-25): the paper states fixed-λ, fixed-σ theorems with upper bounds only. The learned-σ and learned-λ programme stays out of the paper. Pre-review T-11 results stay out until a clean round. | 11-24/25 | theory/THEOREM_INDEX.md |
| W3 | Paper style: no section named "Theory"; citations only via natbib (`\citet`/`\citep`); a paragraph after a displayed equation, table or algorithm does not open by repeating its label; abbreviations are defined once; captions stay short. | ≤11-26 | writing/W07_Appendix/BRIEF.md item 7 |
| W4 | THEOREM_INDEX is kept in step with every Lean correction packet that changes a statement. Each paper change forced by Lean is logged in lean/notes/PAPER_CORRECTIONS.md. | 11-25 | THEOREM_INDEX; PAPER_CORRECTIONS |
| W5 | The repository goes public when the paper is submitted, so the scrub covers every commit, not only the tip. | 11-26 | writing/W08_Repo/PROPOSAL.md item 7 |
| W6 | The E-17 / W-06 b0 = 1e-5 patch is NOT adopted and must not be applied. The paper keeps its current b0 values (decision of 11-26). | 11-26 | W-06; E-15/E-17 |
| W7 | **Public README hero** (owner's idea; HQ ruling, third round): Writing draws the README figures from Engineering's saved curves, and the figure script fits nothing. The band is an in-sample fraction: never call it coverage, a confidence interval or a credible interval. | 11-26 | writing/W08_Repo/BRIEF.md:61–63; writing/W08_Repo/drafts/FABLE.md:197; writing/W08_Repo/PROPOSAL.md:335 |
| W8 | **Growth row** (HQ ruling, third round): the tracked `applications/Growth/results_joint_k2` is a joint-sampler fit, not the run behind the paper's growth figure. Caption it as a joint-sampler fit, never as "the paper's Figure 5". | 11-26 | writing/W08_Repo/BRIEF.md:65 |
| W9 | **Privacy scrub** (owner's ruling, approved in principle; Engineering signs off at implementation): home-directory paths become repo-relative or `$HOME`; cluster paths, hosts and allocations become neutral placeholders; run records carry a "paths generalised" note; provenance is kept. | 11-26 | writing/W08_Repo/BRIEF.md:66; writing/W08_Repo/drafts/FABLE.md:431 |
| W10 | **Rounding of main Tables 1–2** (§8 item 5, resolved by HQ 12-02): this is Writing's house-style call. | 12-02 | writing/W07_Appendix/OUTLINE.md:84 |

## 6. Engineering and compute

| # | Rule | Set | Source |
|---|---|---|---|
| E0 | Engineering testing uses **only the VS and S simulations** (the paper's interior designs). The air model y = s + θ + ε (seasonal component plus trend) is "different and tricky" and is not used as a test bed. This applies to diagnostics, E-21 and every later pilot. Any test that needs another truth or noise law goes to Felipe through HQ. **Felipe's 12-02 ruling on Theory's list (ENG_THEORY_PLAN §F):** ALLOWED: exact ALD noise on the VS and S signals. NOT allowed, theory only: zero or polynomial truths, kink or step truths, the uniform ±40 counterexample law, the B1 heavy-tailed law, Cauchy. | 12-02 | Felipe to HQ |
| E1 | Engineering works mostly on NOTS, inside a single project folder (`~/BQTF`), as before. One BQTF folder per machine. | 12-02; E-12 | Felipe to HQ; engineering/E12_Disk_Reorg |
| E2 | No R or Python compute without approval through HQ, with a measured pilot cost. LaTeX is always fine. Since 12-02, HQ approves on Felipe's behalf (O2). | standing | HANDOFF_STATE §2 |
| E2a | HQ scope ruling on E2 (12-02). "Compute" means fits, simulations, benchmarks and any sampler run, and these need approval. Engineering may use R or Python WITHOUT separate approval for: parse-only syntax checks; read-only summaries of finished results (on NOTS or the PC); and file-editing helpers. Theory, Writing and Lean run no R or Python at all; LaTeX is fine. | 12-02 | HQ ruling |
| E3 | Commit with explicit paths in one command. Never use `git commit -a`, `git add -A` or `git add .`. | standing | engineering/README.md |
| E4 | No absolute paths in repo files. Use repo-relative paths, `$HOME` or environment variables. | standing | engineering/README.md |
| E5 | No file over 5 MB without HQ's OK. Chains, raw draws and raw data never go into git. | standing | engineering/README.md |
| E6 | Task IDs: T-xx, E-xx, W-xx. Commit messages start with the ID. | standing | engineering/README.md |
| E7 | Results and figures from arms that fail the MSE bar stay internal. A package for Felipe is built only for an arm that passes in every cell and works in the joint setting. | 11-23 | engineering/E07_Tuning_Free/sigma_sprint/README_INTERNAL.md |
| E8 | **E-03 history rewrite: approved** ("YES"). Prepared, not applied. It runs after the migration commits, on a fresh mirror clone, and HQ force-pushes the result. Whether this still stands: see §8. | 11-22 | engineering/E03_Repo_Organization/migration/05_history_rewrite.sh:4 |
| E9 | **E-07 goal (Felipe's ask):** an efficient sampler that scales in n and in the joint-quantile setting, not P-MALA as such. Every change is judged against the exact code in the paper. | 11-23 | engineering/E07_Tuning_Free/PROPOSAL.md:7–9 |
| E10 | **E-07 Route B CLOSED:** the joint gate failed Felipe's MSE bar (median 1.057; 10 of 78 levels above 1.25). | 11-23 | hq/STATUS_2026-12-02.md:294 (Engineering analysis) |
| E11 | **E-10 STOPPED** by Felipe before the n = 5000 calibration. | 11-25 | hq/STATUS_2026-12-02.md:297 |
| E12 | **E-14 ADOPTED:** the PMALA rows of the six interior tables in the paper come from E-14 (sampler at 63f2a56). | 11-25 | hq/STATUS_2026-12-02.md:301; commit 1a4149e |
| E13 | **E-15 NOT ADOPTED:** Felipe kept the current b0 on 11-26. The paper's extreme individual rows stay the October campaign. | 11-26 | hq/STATUS_2026-12-02.md:302; writing/W06_E17/README.md:3 |
| E14 | **E-16 POSTPONED** by the owner (pilot stopped, 0.08 core-h). The b0 decision at n = 2000 is not taken. | 11-25 | hq/STATUS_2026-12-02.md:303 |
| E15 | **E-18 ADOPTED, with a0 = n:** Felipe approved a0 = n and the Stage 1′ pilot. Production still needs the pilot gates and budget approval; Stage 2′ needs separate authorisation. The sampler stays pinned at 63f2a56. | 11-26 | engineering/E18_Air_Refit/README.md:245–256 |
| E16 | **E-19 FAIL,** so the air prior Gamma(n, 1e-2) stays air-only and is not the interior default. (Geometric-mean VS MSE ratio 8.86; all 15 VS cells significantly worse; coverage 0.54 VS, 0.71 S.) | 11-26 | engineering/E19_Default_Prior/README.md:242; hq/STATUS_2026-12-02.md:306 |
| E17 | **Code defaults** (HQ ruling after E-19): individual sampler Gamma(1, 1e-3), joint Gamma(1, 1e-2). Every paper runner sets its own b0. | 11-26 | commit 8d63187; writing/W08_Repo/PROPOSAL.md:1093 |
| E18 | **E-01 watchdog** (HQ ruling): a 21:00 CT Owls-local, read-only watchdog alerts HQ and Engineering when no daily log exists. The runner waits in-turn for the PC child's final log. Owls is down, so it is not running now. | 11-30 | engineering/E01_Ops_Watchdog/README.md:1; commit 72f8d05 |
| E19 | **SPod data note** (owner's ruling): DATA.md uses the approved template SPOD_DATA.md, cites Brantley et al. (2020) in bibliographic form, and carries no URL or data-licence claim. | 12-02 (date of the PLAN commit) | engineering/H_RW/PLAN.md:72 |
| E20 | **Felipe's MSE bar: text UNKNOWN** (§8 item 7, resolved by HQ 12-02). The text is lost or unrecorded, and rules 1 and 3 of the σ-sprint are unknown with it. Moot, because E-07 is closed (E10). | 12-02 | engineering/E07_Tuning_Free/sigma_sprint/README_INTERNAL.md:7 |
| E21 | **b0 = 1e-5 coverage tables and the extreme-table decision: closed** (§8 item 8, resolved by HQ 12-02) by W-06, NOT ADOPTED (11-26). | 12-02 | W6; writing/W06_E17/README.md:1 |
| E22 | **E-16 is still postponed** (§8 item 9, resolved by HQ 12-02). It is folded into the rerun plan of T15. | 12-02 | E14; hq/STATUS_2026-12-02.md:303 |
| E23 | **NOTS: no core-hour cap** (Felipe, 2026-12-02; erases the earlier 18 / 21.5 core-h caps). Two limits only: **(1) never more than 600 tasks queued or running at a time** (Slurm arrays and jobs combined); **(2) never behave in a way Rice IT could flag as a security concern** (e.g. no port scanning, credential sharing, crypto-mining-like loads, or login-node compute). Otherwise NOTS may be used 24/7. E2 still applies: fits go through HQ with a measured pilot cost, and HQ approves without a budget ceiling. | 12-02 | Felipe to HQ, 2026-12-02 ("There is no NOTS cap per week, erase that") |
| E24 | **Line-draw rule adopted as the sampler default for E-23 and SPod** (HQ ruling, 12-02, on Theory's recommendation; conditional on Theory's read of 2af8035). The number of exact line draws is q = min(n − r − 1, ⌈1.1·K(λ̃)⌉), with K(λ) = n·λ^(−1/r). It is set once at the end of burn-in from the median λ over the second half of burn-in, then frozen (sampler arg line_c = 1.1; burn-in uses 40). It does not change the posterior. Evidence: D3 (λ fixed, n = 4000, 8.7× θ ESS per core-h); C1 (n = 4000, λ learned, 2 chains, 8.4–9.8×) and C2 (n = 2000, 2.1–2.2×) passed every check; split-R̂(λ) ≤ 1.005. | 12-02 | engineering/E21_Hier_Lambda/results (41753ed, 2af8035) |
| E25 | **E1 outcome** (HQ ruling 12-02; E1 8521031, Theory read 9a0c66e). (a) M2 is NOT adopted (it failed every cell), so the current kernel stays for the learned-λ arms. (b) M1 is not the default. It is available for the fixed-λ arms (DET/DETo) and was validated in the 4 cells where it passed (30–270× roughness ESS per core-h). Whether to run the ≈4–5 core-h reference run that would settle DETo VS n1000 is decided when the E-23 DET arms are planned. (c) **Fixed-λ results at n ≥ 4000 from the current sampler must not be used** (DET VS n4000: θ ESS 2–3, R̂ 2.3). The DET pilot at n = 250 and 1000 is unaffected. (d) asis_q stays "fixed" (poly is 17–100× worse). | 12-02 | engineering/E21_Hier_Lambda/results/E1_m1_m2_jobs3044031-3044174.log; theory ENG_THEORY_PLAN |
| E26 | **Three prototype teams on NOTS, starting now** (Felipe, 12-03, explicit go; this overrides the H3 wait for these three priors). Engineering spawns **3 Opus 5.5 leads on Claude Work**, one each for **P2**, **P3** (floored two-level Gamma) and **P4** (capped Gamma on K). Each lead may spawn Sonnet, Haiku, Sol and Neon workers, reviewers or helpers. Every Claude agent in these teams runs on Claude Work. Sol runs on codex and Neon on antigravity, as usual. Compute runs **on NOTS** (E1, `~/BQTF`), never on the PC. The teams work independently and in parallel. Felipe's go is the compute approval. Each lead still reports a measured pilot cost to HQ before scaling up (E2), and HQ approves with no ceiling (E23). **Shared limits:** the three teams together never exceed **600 Slurm tasks queued or running** (E23). The Engineering head allocates the slots and enforces the limit. Nothing Rice IT could flag. Code goes under new file names; the existing sampler is not edited in place without the Engineering head's review. Delegates commit locally only and HQ pushes. Each prototype follows PLAN_FINAL D4 (tuning-free) and T25 (type-1 and type-2 gaps). The Theory R1 judge's rulings, when they land, are routed to the leads, and the prototypes adjust to them. | 12-03 | Felipe to HQ |

## 7. Lean

| # | Rule | Set | Source |
|---|---|---|---|
| L1 | Lean theorem statements (Spec.lean) do not change without a statement audit. Only comments and new modules may be added. | 12-02 | HQ ruling |
| L2 | Lean work on T-11 starts only after its statements freeze after a clean round, and then with a statement-only Spec and an audit, before any proving. | 12-02 | HQ ruling, Lean recommendation |
| L3 | **Theorem 1 first.** Theorem 2 starts only when Theorem 1 is done, or when Felipe says so. GO received 11-25. Outcome: both theorems proved 11-26. | 11-25 | lean/PLAN.md:5, :7 |

## 8. Open rules to confirm

The scribe lists here any rule it finds in the repo whose source or current validity is unclear, for HQ to confirm or drop.

Listed by the scribe on 12-02. HQ's rulings of 12-02 are recorded against each item below. Items 5–14 are resolved and now sit in their sections. Items 1–4 stay OPEN, as owner decisions on publication, for Felipe at submission time.

1. **OPEN, for Felipe, at submission time (HQ 12-02). E8: the E-03 history rewrite.** The 11-22 approval is older than the 11-26 public-repo plan, which lists the rewrite as the owner's open decision. Sources: engineering/E03_Repo_Organization/migration/05_history_rewrite.sh:4; writing/W08_Repo/PROPOSAL.md:1095.
2. **OPEN, for Felipe, at submission time (HQ 12-02). Licence file and CITATION.cff** (E-03 item D4): "Felipe's call". CITATION.cff was added on the PC (8e69a59). Sources: engineering/E03_Repo_Organization/PROPOSAL.md:174; hq/STATUS_2026-12-02.md:384.
3. **OPEN, for Felipe, at submission time (HQ 12-02). Public-repo items:** whether literature/Large Prior.pdf stays public; the SPod redistribution terms; the oversized files; whether the author e-mail addresses in paper/main.tex:54–58 stay (listed as the owner's decision). Sources: writing/W08_Repo/PROPOSAL.md:1095; writing/W08_Repo/drafts/FABLE.md:452.
4. **OPEN, for Felipe, at submission time (HQ 12-02). Paper title, keywords and table of contents** (Writing item 29): owner decision. Source: writing/W04_Paper/INCONSISTENCIES.md:102.
5. **RESOLVED by HQ 12-02:** rounding of Tables 1–2 is Writing's house-style call. Now W10 (§5).
6. **RESOLVED by HQ 12-02:** in force, folded into T1. All results are rerun top to bottom once the theorem and the sampler version are fixed. The quoted wording stays "source unknown". Now T15 (§4).
7. **UNKNOWN (HQ 12-02):** the text of "Felipe's MSE bar" and of rules 1 and 3 is lost or unrecorded. Moot, because E-07 is closed. Now E20 (§6).
8. **RESOLVED by HQ 12-02:** closed by W-06, NOT ADOPTED. Now E21 (§6).
9. **RESOLVED by HQ 12-02:** E-16 is still postponed; folded into the rerun plan. Now E22 (§6).
10. **RESOLVED by HQ 12-02:** superseded by the paper's Theorem 1 (T07). Now T16 (§4).
11. **RESOLVED by HQ 12-02:** Theorem B as fallback is NOT in force; T-11 superseded it. Now T17 (§4).
12. **RESOLVED by HQ 12-02:** the W01 σ plan was dropped by the 11-24/25 scope rules; the project goal G2 (σ learned) now governs. Now T18 (§4).
13. **RESOLVED by HQ 12-02:** the T03 b0 decision is superseded by T-11 under G1/G2. Now T19 (§4).
14. **RESOLVED by HQ 12-02:** T13 governs only the Friday-note headline; T2 stands for the theorem target. Now T20 (§4).

## 9. The scribe

- **Who.** A Haiku 5.5 agent on Claude Third, started and tasked by HQ.
- **What it does.**
  - Keeps this file current.
  - Keeps the status board `hq/STATUS.md` current.
  - Keeps indexes and pointers accurate: folder READMEs, cross-links, dead thread ids, stale status lines.
  - Organises repo documentation.
- **What it does not do.**
  - It doesn't touch math, the paper's content, code or data.
  - It doesn't move or delete files without HQ's OK.
  - It doesn't push.
