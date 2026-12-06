# T-11 handoff state: Theory manager (now on Felipe's PC; see §8)

> **Calendar note (Theory head, after HQ check).** Entry dates follow the commit calendar (CT). All the T-11 work logged here from the PC restart to the v1 freeze falls on **Wed 2026-12-02 (CT)**, by the git timestamps. Earlier labels "2026-12-03" and "2026-12-04" were wrong and have been corrected to 2026-12-02. The clock times written "~HH:MMZ" are the head's own estimates and do NOT match the commit clock. **The commit hashes and their git timestamps are authoritative.** "Thu 12-03 evening" and "Fri 12-04" are real deadline dates and are unchanged. Records under `rounds/` keep their original wording.

Written 2026-12-01 (evening, US Central) by the outgoing Theory manager, at Felipe's request via HQ. A session with no chat context can resume T-11 from this file alone. Read it top to bottom, then the files it names.

## 0. Who I am and who I report to

- **Role.** Head of the BQTF Theory Department (the "Theory manager").
- **Owner.** Felipe. HQ relays him. Treat his personal details as private.
- **HQ.** Thread `mcp:launch:dbc7af8673d9d8e6905ef9afb599f442a5c06d5297becfd5c4bf0e49b84fcd20` (BQTF HQ (PC), since 2026-12-02; the Owls id `2fcb5e3e-…` is dead). Reach it with `t3_thread_send(threadId=…, mode="queue")`. If a send fails with "session not active", resend with `mode: "queue"`.
- **Writing (PC).** `thread:mcp:8ab5815c-bb19-409b-a4e1-52781f0b8fae:bqtf-pc-depts-2026-12-02:2` (direct line, mode="queue"). The Owls id `mcp:launch:2410188e…` is dead.
- **Lean head (PC).** `thread:mcp:8ab5815c-bb19-409b-a4e1-52781f0b8fae:bqtf-pc-depts-2026-12-02:3`. The Owls id `mcp:launch:876c1fb0…` is dead.
- **Engineering (PC).** `thread:mcp:8ab5815c-bb19-409b-a4e1-52781f0b8fae:bqtf-pc-depts-2026-12-02:1` (direct line by Felipe's order, 12-02; agreement in `ENG_THEORY_PLAN.md`).
- HQ does **no math**. The analysis is Theory's. Fable and Astra do the proving. Opus, Sonnet and Haiku only support: typesetting, statement checks, lookups.

## 1. The task (read these files)

1. `theory/T11_Random_Lambda/BRIEF.md`: HQ's T-11 brief (commit 5efa1e9).
2. `theory/T11_Random_Lambda/ADVISER_CHAT_2026-12-01.md`: the Felipe ↔ Meng chat, verbatim. **The chat wins** over any reading of it.
3. `theory/T11_Random_Lambda/ADVISER_BRIEF.md` §0–§6: the brief I wrote for the advisers. §5 and §6 are the owner constraints added during the day.
4. `theory/T11_Random_Lambda/REVIEWER_BRIEF.md` and `JUDGE_BRIEF.md`: ready for round 1.
5. `theory/T11_Random_Lambda/ROUND_LOG.md`: the round log. Keep it current.
6. `theory/T11_Random_Lambda/STORED_LAMBDA_FACTS.md`: HQ's stored posterior-λ values (E-08, E-10).

In one line: extend Theorem 1 to a **prior on λ** (Felipe's option (b), the main target), using Madrid Padilla & Chatterjee (2022) Thm 3 as the template, and answer Meng's questions:

- **Q1.** Is there oracle information in the deterministic λ, through k (V* ≤ V̄) or through c?
- **Q2.** What happens when k is misspecified?
- **Q3.** Does random λ adapt without that oracle information? A proved negative result counts.

## 2. Felipe's standing constraints

- **(b) is the main target.** Meng's story, "deterministic λ uses oracle info via k/V*; random λ adapts without it", is "critically important". The write-up must state the contrast explicitly, including whether the story is true, partly true or false.
- **Deadline.** As soon as possible. The **hard cap is Thu 12-03 evening (CT)**: whatever stands by then goes to HQ as a status note for Felipe's Fri 12-04 update to Meng.
- **Feasibility first, then the "how".** Felipe: "for now I wanna see ASAP if what my adviser and I discussed can actually be done and, if so, how".
- **Samplability (hard).** Any proposed prior must keep the fast Gibbs sampler. θ stays on the unchanged P-MALA proximal step. Every new block is conjugate or directly samplable in the same sweep, with no extra MH tuning. The write-up states all full conditionals and the ASIS point (ADVISER_BRIEF §5).
- **The n^2.5 lead is dropped.** Felipe: "forget about the 2.5 if needed". The stored values are the record. Keep any reconciliation short.
- **The λ-conditions block and table are first-class** (ADVISER_BRIEF §6). Felipe: "I wanna know what conditions on lambda do we need and whether the beta-prime prior meets them." They are required:
  - in the merged write-up;
  - in **every round report**;
  - with Fable's independent view and whether it agrees with Astra.
- **Report progress at every milestone, unprompted and short:**
  - spawn;
  - first write-up;
  - each round's substantiated/nitpick tally, what is proved, what is under review, what is false or open, and the fixes;
  - blockers and usage-limit pauses.

  Never stay silent for more than a few hours while work is running. Never overclaim; label everything PRE-REVIEW until a round comes back clean.
- **Reasoning effort (Felipe standing order, 12-01): every Theory agent runs at high, nothing above it.** This applies to every new spawn and continuation: merge, audit, reviewers, judge, any Astra or Fable task. Astra's thread is already reconfigured to high. Fable A1 is still running at max and must not be touched while HQ asks Felipe whether to let it finish or restart it at high. Before any later send to Fable, set high with `t3_thread_configure`. The manager session stays at high. See ADVISER_BRIEF §7.
- **Interruptions.** HQ asked me **not to interrupt Fable** while it drafts. Since then I have sent no steers to Fable.
- **Usual rules:**
  - No paper edits; results go to HQ, which routes them to Writing.
  - Compute requests go to HQ with a measured pilot cost; nothing runs without Felipe's OK.
  - Commit with explicit paths (`git commit -- <paths>`) and quote a hash only after git returns it. HQ pushes; Felipe has cleared T-11 pushes, so ask HQ to push after each commit.
  - On a usage limit, pause until the reset and never switch provider or account.
  - **PC compute rule (replaces the Owls line, 2026-12-02):** every agent brief says: run no R or Python without Felipe's OK through HQ; LaTeX (MiKTeX) is fine.
  - Never cite Padilla Lemma 19 or Lemma 24 (they fail as stated; see T07 breakdown §8).
  - Verify every adviser finding yourself before relaying it.
  - ~~Every new review or re-check is a new `delegate_task`.~~ **SUPERSEDED 2026-12-02 by owner rule R0** (`hq/OWNER_RULES.md`): the same agents are kept throughout, and each later round is a new message, in mode "queue", to the standing agent's own thread. See §10.
  - Don't poll delegates; completions wake the thread.

## 3. Agents (Owls-era; every thread id in this table is DEAD since 2026-12-02; live agents are in §8)

| Role | Model and account | Thread id | Status |
|---|---|---|---|
| Adviser 1 | Fable 5.2, `claudeAgent_personal` (CP), effort max (launched before the high-only order; HQ asking Felipe; set high before any later send) | `thread:delegated-task:command%3Amcp%3A4bc0639b-cb48-448e-a5d3-aea90b4a4f26%3Adelegate-task%3A7d12a02a-9628-4d15-a6bf-8242a46450de` | Phase 1 DONE (d76c4c3). Thread reconfigured to effort **high** 12-01. **Merge DONE (82b7bb0, 75 pp).** RUNNING THEOREM_SHEET_v2 (sent ~00:55Z 12-02); then finalises WRITEUP from Astra audit. |
| Adviser 2 | Astra 6.2, `codex` `gpt-6.2-astra`, reasoningEffort xhigh, reconfigured to **high** on 12-01 | `thread:delegated-task:command%3Amcp%3A4bc0639b-cb48-448e-a5d3-aea90b4a4f26%3Adelegate-task%3Ab7915803-39ca-4897-948b-e91f73ca479d` | **IDLE.** WRITEUP audit DONE (`rounds/R0/audit_astra.md`, 18 findings, 7ba2b69). Phase 2d DONE (3e7e86c). Phase 2c DONE (5d3d41f). Phase 2b DONE (32679b2). Earlier: Phase 1 draft `drafts/A2_astra.tex/.pdf` (15 pp), `drafts/A2_feasibility.md`, `drafts/A2_lambda_conditions.md`. A `t3_thread_send` to this thread starts a fresh task with its context. |
| Reviewer 1 | Fable 5.2, CP | not yet spawned | Fresh each round via `delegate_task`, brief `REVIEWER_BRIEF.md`, output `rounds/R<n>/review_fable.md`. |
| Reviewer 2 | Gemini 4 Neon, `antigravity` `gemini-4-neon` | not yet spawned | Same; output `rounds/R<n>/review_neon.md`. |
| Reviewer 3 | Astra 6.2, `codex` `gpt-6.2-astra` | not yet spawned | Same; output `rounds/R<n>/review_astra.md`. |
| Judge | Fable 5.2, CP | not yet spawned | Fresh each round, brief `JUDGE_BRIEF.md`, output `rounds/R<n>/rulings.md`. |

Before the first new `delegate_task` in a new session, call `orchestrator_capabilities` once.

If Fable's completion does not wake the new session, check whether `drafts/A1_fable.tex` exists, and use `t3_thread_read` on Fable's thread id.

## 4. Results reported to HQ so far (all PRE-REVIEW)

1. **Fixed Gamma(a0, b0), fixed σ, A/B alone: fails.**
   - Wide noise (e.g. uniform on [−T, T]) with σ = 1 makes the posterior interpolate the data, even for a constant median.
   - Deterministic λ = c·n^{k+1/2} does not fail this way.
   - Shown by Astra and Fable independently; I checked the steps.
2. **Fixed Gamma under correctly specified ALD, σ known or learned (Astra Claim 6).** The exact squared rate is (b0/n)^{1/(r+1)}, which is n^{−1/4} at k = 2. The cause is the Gamma tail: the evidence window is λ ≈ (n/b0)^{r/(r+1)}. My own back-of-envelope agrees, and Fable cites a measured slope of 0.745 (ALIGNMENT_MEMO).
3. **Two-level Gamma prior** λ | b ~ Gamma(a, b), b ~ Gamma(α, β) (beta-prime marginal; one conjugate block b | λ ~ Gamma(α+a, β+λ)):
   - **Claim 7b, PROVED by Astra.** Under correct ALD with σ fixed or learned (IG), it adapts to the true smoothness s ≤ r at rate n^{−(2s−1)/(2s)}, and reaches Padilla's exponent n^{−2r/(2r+1)} on W^{r,2}.
   - **Claim 7, CONDITIONAL.** Under A/B, plus a uniform exponential moment, plus a large-enough fixed σ.
4. **Under A/B alone, every prior with mass on small λ fails**, beta-prime included (Claim 5). An extra condition is necessary.
5. **Padilla's exponent over the full BV class is impossible for the posterior.**
   - Fable: the spread is at least λ^{−1/(k+1)}. This agrees with the T07 audited finding.
   - Astra, Claim 8b: a single-knot lower bound at Theorem 1's rate.
   - The agreed shape of the result: Theorem 1's exponent over the class, faster only on smoother subclasses.
6. **Fable's floor prior** (λ ≥ c₀n^{(2k+1)/2}, any law above it) recovers Theorem 1 under A/B alone, but the floor encodes k and the prior is not adaptive.
7. **A1 versus A2 comparison** (sent to HQ; also in ROUND_LOG):
   - Agreements: the fixed Gamma fails, its λ cap, a heavy tail is needed, and Meng's story is partly true.
   - Floor versus no floor is a trade-off: robust under A/B but k-dependent, against k-free but needing a noise condition.
   - The σ conditions are related but not identical: Fable's σ·f̲ ≥ c_k with a floor; Astra's exponential moment plus large σ, or correct ALD with σ learned.
   - T06's learned-σ counterexample is read as a misspecified law. **The merge must confirm this.**
8. **λ-conditions table** (`drafts/A2_lambda_conditions.md`, sent to HQ):
   - L1 proper/data-free; L2 window mass G_n([c₋h^r, c₊h^r]) ≥ e^{−Bn/h} at every needed h; L3 floor (Claim 3 only).
   - Beta-prime at (1, 1, 1000) and (1, 1, 1): meets L1 and L2, all scales; does not meet L3.
   - Current Gamma and air Gamma(n, 0.01): fail L2.
   - Floor prior: meets L3, fails L2 at the adaptive scales.
   - Necessity: Claim 5 (some floor is needed under A/B alone; its minimal growth is OPEN), Claim 6, Claim 8b.
   - **My open question for the merge:** does a *fixed constant* floor (beta-prime above λ ≥ 1) satisfy Claim 5's necessary condition and keep adaptivity under A/B? It would be k-free and n-free. Pose it to the advisers in Phase 2.
9. **Answers to E-21** (Engineering is piloting; sent to HQ):
   - Defaults (a, α, β) = (1, 1, 1000), centred on the current b0 = 1e-3; use β = 100 for the joint sampler (b0 = 0.01). Alternative (1, 1, 1).
   - The air application's a0 = n is **NOT covered** by 7/7b: they assume a fixed shape and a hyperprior on b, and some bounds carry 2^a. The paper must not cite 7/7b for air.
   - Designs: correct ALD with σ learned, k = 2; truths smooth / kink in θ'' / kink in θ' / step / zero; τ ∈ {.5, .25}; n = 250…4000; about 20 reps; slopes against the predicted exponents. A k = 1 add-on for Q2. For Claim 9: the paper's designs plus stress tests (uniform ±40 at τ = .05 with σ learned and with σ = 1; Cauchy).

## 5. Open items (in order)

1. **Wait for Fable's full draft** `drafts/A1_fable.tex`. When it lands, verify its claim table, commit it (tex and pdf), and report to HQ. The report must include **Fable's independent view on the λ conditions and whether it agrees with Astra's table**: if its draft lacks this, ask for it in the Phase 2 instructions.
2. **Phase 2 merge:**
   - Send Fable (its thread) Astra's draft plus `A2_lambda_conditions.md`. Fable merges both into `theory/T11_Random_Lambda/WRITEUP.tex`.
   - The merge must contain: the claim table with labels; ADVISER_BRIEF §6 (the L-conditions block, the check table, necessity); §5 (full conditionals plus ASIS); the floor-versus-no-floor trade-off; reconciliation of the σ conditions and of T06 (misspecified) against 7b (correct ALD); the constant-floor question; the explicit answer on Meng's story; and the Thm 3 target reframed honestly (Theorem 1's exponent over the class, Padilla's exponent on smoother subclasses, mode = PQTF).
   - Then Astra (its thread) audits the merge line by line, and Fable finalises.
3. **Round 1:**
   - Three fresh reviewers (Fable CP, Neon, Astra), blind to each other, briefed with `REVIEWER_BRIEF.md`, outputs to `rounds/R1/`.
   - Then a fresh Fable CP judge, briefed with `JUDGE_BRIEF.md`, output to `rounds/R1/rulings.md`.
   - The advisers fix every substantiated claim.
   - Repeat until a round has zero substantiated claims. Report each round, including the λ-conditions table status.
4. **Thu 12-03 evening:** status note to HQ, whatever stands. **SENT ~22:00Z as STATUS_NOTE_2026-12-03.md (f0f0fd6); send updates if R4 or D3 land before HQ finalises.** Item for it (HQ wording, 2026-12-02): the VS n = 4000 cell is a diagnostic at the paper's settings, not a published result (the paper's simulations are n = 500). It shows the published sampler would understate uncertainty at large n. The only large-n result in the paper is SPod (n = 8640), which is held. The n = 500 interior results are close to clean (D2). HQ ruling (2026-12-02): also state that P2's faster adaptive rows hold only at a fixed σ₀ above about 0.32 (Gaussian) or 0.46 (mixed-normal) at the median (ruling 3 as amended per R2 Fix 8), not at the σ the algorithm settles at (≈ 0.13); only the −5/6 headline describes the algorithm as run.
   - Also for the note, plus a check when verifying the unified WRITEUP (2026-12-02 ~10:40Z, ENG_THEORY_PLAN 6007794): V-e first batch shows VS λ slope ≈ 2.3 (oracle regime, n^{2.5}/V) and S ≈ 0.9 (evidence window (n/b0)^{3/4}). prop:cap's "slope ≤ 1" is ASYMPTOTIC only and non-binding at n ≤ 2000; Theory's earlier "2.5 contradicts prop:cap" is withdrawn. The WRITEUP must not state slope ≤ 1 as a finite-n prediction. n^{2.5} stays OPEN.
5. **Final deliverable:** statements, full proofs, the judge's log of the clean round, and a plain-language summary for Felipe via HQ. **The cycle CLOSED with R7 clean (2026-12-02 ~14:40Z) on WRITEUP cf5d81e. Plain-language summary: SUMMARY_FOR_FELIPE.md.**
   - **Friday-note items added 2026-12-02 (HQ):** the F1 onset sentence (adopted as written); the R2 tally "17 substantiated (11 distinct fixes), 0 fatal; not clean; R3 pending" (per T12, never "reviewed clean"); Meng Q2 "saturation not proved"; the VS benchmark under exact ALD is −6/7; the V-e, DET, S-gap and F.3 lines as adopted by HQ (ENG_THEORY_PLAN §E).
   - **WRITEUP fixes queued for after R2 (head):** (Qb) and tab:pairing: drop "conditional on job 3038003" (it passed); l.384 "only when" → sufficient condition (Astra sheet point i); l.883 row 5 "interior" → endpoints included (Astra sheet point ii). Add these to the post-R2 fix list alongside the judge's rulings.
   - **Future track, not now (owner rule T21, a156c9e):** after Felipe signs off the first attempt (thm:A / cor:A1 with L1, L3, the floor-order window, P1/P2; HEADLINE_STATEMENT_TENTATIVE.md), search for the most natural prior on λ. The conditions may change and the sampler may be redesigned. Do not start it until HQ says so.
6. **E-21 liaison:** Engineering is piloting the beta-prime hierarchy at (1, 1, 1000) and (1, 1, 1) against Gamma(1, 1e-3). Answer HQ or Engineering questions on hyperparameters and designs. Results are evidence for Claim 9 (non-ALD designs, OPEN).

## 6. T-11 commits so far (local; HQ has pushed through 52d922d at least)

| Hash | Contents |
|---|---|
| 5efa1e9 | HQ: BRIEF, chat, screenshot |
| 3d393c9 | adviser brief and round log |
| 46d0bcf | reviewer and judge briefs |
| 0ab1ebf | STORED_LAMBDA_FACTS.md |
| ad56343 | ADVISER_BRIEF §5 (samplability, n^2.5 dropped) |
| c9eb446 | feasibility notes A1/A2 and the comparison in ROUND_LOG |
| 52d922d | A2 draft, tex and pdf |
| d644cee | ROUND_LOG: A2 done |
| 6d383d9 | ADVISER_BRIEF §6 (λ-conditions requirement) |
| 60cd984 | A2_lambda_conditions.md |
| this file | see `git log -- theory/T11_Random_Lambda/HANDOFF_STATE.md` |

Untracked or ignored: LaTeX aux files in `drafts/` (see `drafts/.gitignore`) and the pre-existing T09 aux files.

## 7. Post-handoff notes

- **2026-12-01, the account had not switched yet.** At HQ's post-handoff check, this session was still Claude Work (`claudeAgent`), and I reported that to HQ. The CP session should confirm its own account with `t3_thread_configure` (no arguments) and answer HQ's 5-line check.
- **Fable's status at that check.** At 21:51Z Fable A1 was still running, re-checking its lemmas and the ASIS step before writing `A1_fable.tex`.
- **2026-12-01 ~22:45Z, account switch done.** This session is now CP (`claudeAgent_personal`, Opus 5.5, high).
  - Fable A1 finished its draft at 22:34Z. The wake-up was lost to the CW usage limit.
  - The head checked the draft and committed it at d76c4c3.
  - Fable's thread was set to high, and the Phase 2 merge was sent to it.
  - Open items 1 and 2a are done. Next: 2b, Astra's audit of `WRITEUP.tex`.
- **2026-12-01 ~23:30Z, THEOREM_SHEET done.**
  - Felipe's top-priority request, relayed by HQ, follows the Large Prior §2.2–2.3 template.
  - Astra drafted it. The head checked it, made 4 edits, and committed it at **9470c7c**: `THEOREM_SHEET.tex` and `.pdf`.
  - The hash and PDF path went to HQ, with a request to push.
  - The sheet was steered into Fable's running merge: adopt its statements verbatim or flag each change, and show that 7b uses the prior only through L1 and the window mass.
  - Astra's original draft is in scratchpad only.
  - Next is unchanged: wait for Fable's merge, then 2b, Astra's audit.
- **2026-12-01 ~23:50Z, owner priority order.**
  - The quote is verbatim in ADVISER_BRIEF §8 (7e524ac). The theorem is the project priority.
  - The main target is the oracle-free general-noise (A/B) theorem.
  - The merge is restructured: circularity, then A/B theorem, then necessity, then open list, then ALD special case, then frequentist section.
  - The quote went to Fable (steered) and to Astra (new task 2b: σ learned under A/B with a floor, plus frequentist corollaries).
  - The head answered HQ point by point and gave ETAs: merge 03:00–05:00Z on 12-02; Astra 2b around 06:00Z; round 1 on the afternoon of 12-02 CT.
  - Next: verify each landing. Fable cross-audits A2b. Astra audits the merge (send its brief after 2b). Then round 1.
- **2026-12-01 23:45Z, A2b landed.**
  - 6 pp. The head checked B1–B5 line by line and committed it at 32679b2.
  - Results: B1, learned IG σ under A/B fails even with a floor (heavy-tail counterexample at every τ), FALSE. B2, scale identification, CONDITIONAL; L4b is never met by the self-consistent scale. B3, the half-mass ball center inherits all rates oracle-free, PROVED. B4 and B5, marginal MAP counterexamples. B6, full-BV Padilla rate: FALSE for window-thick posteriors, OPEN for the center.
  - Fable was steered to fold A2b into the merge and cross-audit it.
  - Astra is on 2c: does a finite first moment restore learned σ?
  - HQ has the report.
- **2026-12-01 23:51Z, A2c landed.**
  - 6 pp. The head checked C1–C4 and committed it at 5d3d41f.
  - Result: learned IG σ plus A/B plus a floor and window plus a uniform (1+1/(2r)) moment gives the Cor A1 rate at every τ (PROVED). The moment exponent is sharp among uniform power moments (C4). Adaptive rates with learned σ are OPEN.
  - Fable was steered to fold A2c into the merge and cross-audit it.
  - Astra 2d started on the adaptive rates.
  - HQ has the report, including the caveat that Cor A1's rate equals the deterministic-λ rate, so the gain from a random λ is adaptation.
- **2026-12-01 ~23:58Z, A2d landed.**
  - 5 pp. The head checked it and committed it at 3e7e86c.
  - Result: the learned-σ oracle inequality (D3), and a truncated Gamma on K(λ) with β_n → ∞ giving the Sobolev, V*-adaptive and polynomial rates, oracle-free (D4). Floored beta-prime adaptation is OPEN (D5).
  - Fable was steered to make A2d D3–D4 the headline. The head told it there will be no more scope additions, and asked for a clean statements section for THEOREM_SHEET v2.
  - Astra is idle until the merge lands; then send the WRITEUP audit brief.
  - Next for the head: THEOREM_SHEET v2 from the merged statements.
- **2026-12-02 00:52Z, Fable's merge landed.**
  - WRITEUP.tex: 75 pp, compiles clean. Committed at 82b7bb0.
  - The head checked the new Lemma lr, Prop station and Rem kappaV: no error.
  - Astra is auditing it, output `rounds/R0/audit_astra.md`, tier-1 priority on the new-in-merge items.
  - Fable is writing THEOREM_SHEET_v2 meanwhile, then finalises WRITEUP from the audit.
  - Then round 1: run `orchestrator_capabilities` before the first `delegate_task`, then reviewers per REVIEWER_BRIEF and a judge per JUDGE_BRIEF.
- **2026-12-02 01:04Z, Astra's audit landed.**
  - Verdict: revise before release. The headline theorems survive, with 18 scope and precision findings.
  - Head rulings in `rounds/R0/head_rulings.md`: all accepted; F18 is recorded as a qualification only.
  - Committed at 7ba2b69.
  - Fable's queue: finish sheet v2, then finalise WRITEUP per the audit, then align v2.
  - The head then verifies and commits both, sends v2 to HQ, and starts round 1.

## 8. Owls → PC move (2026-12-02)

- **What happened.** Owls went down and is unreachable. The Owls Theory thread and its children are gone: Fable (sheet v2 and WRITEUP finalisation, both unpushed, so lost) and Astra. Every thread id in §0 and §3, except HQ's new one, is an Owls id and is **dead**, including Writing and the Lean head. The repo at origin/main 8e8b214 is the record.
- **New home.** A Theory head was restarted on Felipe's PC (DESKTOP-955G53S) on 2026-12-02 ~17:30Z. HQ is now `mcp:launch:dbc7af8673d9d8e6905ef9afb599f442a5c06d5297becfd5c4bf0e49b84fcd20` ([BQTF HQ (PC)]).
- **Providers on the PC.** **Every Claude agent runs on Claude Work, `claudeAgent` (CW), at high (OWNER_RULES P1, 9843bc9, 2026-12-02; it replaces the 12-02 "Claude Third only" order). `claude-personal` (CP) stays BANNED.** "Fable CP" or "Fable (CT)" in rules anywhere in these files now means Fable on `claudeAgent` (CW); dated history records what actually ran. Astra is `codex` / `gpt-6.2-astra`. Neon is `antigravity` / `gemini-4-neon` (thought_level high). Every agent runs at high, nothing above it.
- **Compute.** The Owls policy is unreachable. Run no R or Python without Felipe's OK through HQ; LaTeX (MiKTeX) is fine. The briefs were updated to match.
  - **Compute budget (owner rule E23, 2026-12-02):** no NOTS core-hour cap (the earlier 18 and 21.5 core-h caps are superseded). Limits: ≤ 600 concurrent tasks and nothing IT could flag. Compute requests still go through HQ with a pilot cost. The no-R/Python rule on this PC is unchanged.
  - **No interpreters at all (HQ, 2026-12-02, after two python3 slips).** Do not invoke python, python3, Rscript or R on this PC for any reason, including version checks. LaTeX only.
  - **Delegates and git (HQ, 2026-12-02):** every delegate task must say "never run git push; commit nothing to origin; send changes to the Theory head". fe1db60 reached origin from an unknown clone with this PC's identity, probably a delegate.
  - **Queue state (2026-12-02 CT, after 2af8035).** C1/C2 PASSED, and Theory recommends the line_q burn-in rule as the E-23/SPod default (ENG_THEORY_PLAN, last entry). Waiting on: HQ on the narrowed E1; Felipe on the v1 sign-off and A2; Engineering's MC-SE inclusion table. **T-12 (natural-prior scoping memo) was dispatched and then STOPPED by HQ the same day (Felipe: "not now"; brainstorm, not a go).** Nothing was written. Felipe's framing is recorded by HQ under T21 (0684024): identify the key property the λ prior needs, in the Large Prior / Ghosal style, provable for several priors. Start it only on an explicit go.
- **All other §2 rules stand.**
- **Agents spawned on the PC (17:40Z) via `delegate_task`:**

| Role | Model | Task id (childThreadId) | Job | Status |
|---|---|---|---|---|
| Adviser 1 | Fable 5.2, `claude-personal`, effort high | `node:delegated-task:command%3Amcp%3A534683e6-5903-4670-9cf2-df8ff263c36f%3Adelegate-task%3Ad9da4fee-fafc-44e3-af93-04552ed588cf` | finalise `WRITEUP.tex` with F1–F18 per `rounds/R0/head_rulings.md`, plus an implementation-record appendix | CANCELLED (Felipe order: CP banned). Made no source edits. |
| Adviser 2 | Astra 6.2, `codex`, reasoningEffort high | `node:delegated-task:command%3Amcp%3A534683e6-5903-4670-9cf2-df8ff263c36f%3Adelegate-task%3Af914464e-fdd2-4f68-bea7-533ea9ebeeae` | `THEOREM_SHEET_v2.tex` (ADVISER_BRIEF §8 order, R0 fixes applied, WRITEUP labels) | DONE (6 pp; committed by HQ in 1bb08d5; cross-check pending) |

  The thread id is the task id with the `node:` prefix replaced by `thread:`.
- **Next for the head.**
  1. When both land, cross-check the sheet against the finalised WRITEUP: labels, statements, and the F1–F18 record. Spot-check F1, F3, F7 and F8 myself.
  2. Commit with explicit paths and ask HQ to push.
  3. Then round 1: three fresh blind reviewers (Fable CP, Neon, Astra) per REVIEWER_BRIEF, writing to `rounds/R1/review_{fable,neon,astra}.md`; then a fresh Fable CP judge per JUDGE_BRIEF, writing to `rounds/R1/rulings.md`. Advisers fix; iterate until a round is clean.
- **Deadline.** Thu 12-03 evening CT: status note to HQ, whatever stands.
- **ETAs given to HQ (17:30Z).** Advisers ~21:00Z; commit ~22:00Z; R1 rulings ~02:00Z 12-03.

## 9. Freeze, then resume (2026-12-02)

- **~18:00Z, freeze.** Felipe ordered a freeze, and the CP Fable task was cancelled. HQ's analysis request was answered; the analysis is in `hq/STATUS_2026-12-02.md`.
- **~18:40Z, freeze lifted.** HQ committed the pending files in 1bb08d5; origin/main is 882ec27. HQ is now CEO and decides everything except direction.
- **Agents (resume), all at high:**

| Role | Model | Task id | Output | Status |
|---|---|---|---|---|
| Adviser 1 | Fable 5.2, `claudeAgent_claude_third` | `node:delegated-task:command%3Amcp%3Abcae625d-df22-4164-adf7-6a2a317ff165%3Adelegate-task%3A33359856-43b1-4f65-9c7c-1b3b0dbaeaf8` | finalised `WRITEUP.tex` (F1–F18 plus implementation record) | RUNNING |
| R1 reviewer 1 | Fable 5.2, `claudeAgent_claude_third` | `node:…delegate-task%3Af74b6f29-c376-48b7-978a-1c6964ae51a6` | `rounds/R1/review_fable.md` (AL/A2L scrutiny) | RUNNING |
| R1 reviewer 2 | Neon, `antigravity` `gemini-4-neon`, thought_level high | `node:…delegate-task%3A4f07c96e-dfa3-4274-8943-2e92bb86cdb7` | `rounds/R1/review_neon.md` (AL/A2L scrutiny) | RUNNING |
| R1 reviewer 3 | Astra 6.2 fresh, `codex`, high | `node:…delegate-task%3A03d15558-95ad-45d8-a863-204bffea7214` | `rounds/R1/review_astra.md` | RUNNING |

  The task-id prefix of every row is `node:delegated-task:command%3Amcp%3Abcae625d-df22-4164-adf7-6a2a317ff165%3A`.
- **R1 design (HQ-approved).**
  - **Scope:** the core subset only: AL, A2L, A, A1/A1L, V1, B, B1, C, D, fg, tlg, plus the Summary rows for these.
  - **Frozen base:** `rounds/R1/base/WRITEUP_82b7bb0.tex/.pdf`, so the reviewers are not disturbed by the finalisation running in parallel.
  - **Known issues:** the R0 findings are known and are not re-reported.
  - **Task text:** `rounds/R1/R1_TASK.md`.
  - **Judge:** next, a fresh Fable judge on `claudeAgent_claude_third` per JUDGE_BRIEF. It rules against the finalised WRITEUP where an R0 fix already covers a claim.
- **Other HQ orders.**
  - Engineering direct line: plan in `ENG_THEORY_PLAN.md`.
  - Writing: the two one-sentence paper fixes were sent (§3.4 b0 wording; App. B line 81, f̄ not f̲).
  - HQ's CEO advisers (Fable on T-11's math; Astra on the paper, code and Lean) audit independently into `hq/audit_2026-12-02/`. HQ routes their findings to Theory.

## 10. Standing-agent roster (owner rule R0, 2026-12-02; `hq/OWNER_RULES.md` wins)

**How the roster works.**
- The same agents are kept for the whole process.
- Each later round or task is a `t3_thread_send(threadId=<thread id>, mode="queue")` to the agent's own thread. A send to a finished child thread starts a new task, with that thread's context.
- No new judges or advisers are spawned.
- An agent is replaced only if its thread is unreachable, and only with HQ's approval. The replacement is recorded here.
- **P1 amended (85d4905), effective Thu 2026-12-03 07:00 CT:** every Fable agent runs on `claude-personal` (CP) and every other Claude agent on `claudeAgent` (CW). The Theory head reconfigured the standing Fable adviser, Reviewer 1, the Judge and the Lean auditor to CP at high on Thu 2026-12-03, keeping their threads. Earlier: every Claude agent ran on CW (9843bc9). Every agent runs at high. New Claude agents (any future Fable unifier) are created on `claudeAgent` at high.

| Role | Model / provider | Thread id | Status |
|---|---|---|---|
| Fable adviser | Fable 5.2, `claude-personal` (CP from 12-03, P1 amended); earlier CW, reconfigured 2026-12-02 ~06:45Z after its R1 proposal landed (same agent under R0) | `thread:delegated-task:command%3Amcp%3Abcae625d-df22-4164-adf7-6a2a317ff165%3Adelegate-task%3A33359856-43b1-4f65-9c7c-1b3b0dbaeaf8` | Finalisation DONE (e60a47d). R1 proposal DONE (`rounds/R1/proposal_fable.tex`, 116 pp). R2–R6 proposals + unifications DONE (latest cf5d81e) |
| Astra adviser | Astra 6.2, `codex` `gpt-6.2-astra` | `thread:delegated-task:command%3Amcp%3A534683e6-5903-4670-9cf2-df8ff263c36f%3Adelegate-task%3Af914464e-fdd2-4f68-bea7-533ea9ebeeae` | **CONFIRMED by HQ (2026-12-02)** as THE Astra adviser. On the PC it wrote THEOREM_SHEET_v2. R1 proposal DONE (`rounds/R1/proposal_astra.tex`, 90 pp). R2 proposal DONE (288c86a). Sheet resync to 52474ba DONE (b7447ba). It is separate from Reviewer 3: advisers and reviewers stay apart. |
| Reviewer 1 | Fable 5.2, `claude-personal` (CP from 12-03, P1 amended) | `thread:delegated-task:command%3Amcp%3Abcae625d-df22-4164-adf7-6a2a317ff165%3Adelegate-task%3Af74b6f29-c376-48b7-978a-1c6964ae51a6` | R1–R3 reviews DONE. R1–R7 reviews DONE; R7 CLEAN |
| Reviewer 2 | Neon, `antigravity` `gemini-4-neon` | `thread:delegated-task:command%3Amcp%3Abcae625d-df22-4164-adf7-6a2a317ff165%3Adelegate-task%3A4f07c96e-dfa3-4274-8943-2e92bb86cdb7` | R1–R3 reviews DONE. R1–R7 reviews DONE; R7 CLEAN |
| Reviewer 3 | Astra 6.2, `codex` | `thread:delegated-task:command%3Amcp%3Abcae625d-df22-4164-adf7-6a2a317ff165%3Adelegate-task%3A03d15558-95ad-45d8-a863-204bffea7214` | R1–R3 reviews DONE. R1–R7 reviews DONE; R7 CLEAN |
| Judge | Fable 5.2, `claude-personal` (CP from 12-03, P1 amended) | `thread:delegated-task:command%3Amcp%3Abcae625d-df22-4164-adf7-6a2a317ff165%3Adelegate-task%3A8f25827c-3184-472b-93ea-c641a6aac680` | CREATED 2026-12-02 ~23:05Z; R1 (8 subst.), R2 (17 subst.), R3 (3 subst.), R4 (1), R5 (3), R6 (5), R7 (0 subst.) rulings DONE. **R7 CLEAN, cycle closed on cf5d81e** |
| Divergence judge | Sol 6.2, `codex` `gpt-6.2-sol` | `thread:delegated-task:command%3Amcp%3Af10e268f-a51b-43ad-86f3-5bacd333535b%3Adelegate-task%3A27a2cf69-3887-47a3-98e5-ec3c8e4a4bb8` | CREATED 2026-12-02 ~06:50Z (reasoningEffort high). R1 divergence DONE: COMPATIBLE (b9f09ca) |
| EXTREME unifier | Fable 5.2, `claude-personal` (CP, P1 amended) | not yet created | created the first time Sol rules EXTREME, then kept |

**Not standing** (for the record only): the cancelled CP Fable (`thread:delegated-task:command%3Amcp%3A534683e6-5903-4670-9cf2-df8ff263c36f%3Adelegate-task%3Ad9da4fee-fafc-44e3-af93-04552ed588cf`), which ran on `claude-personal` (banned at the time; P1 was amended on 12-03), and every Owls thread in §3.

**T32 (12-06):** SIGNED OFF. The final note is `theory/T32_Joint_Random_Lambda_Proof/FINAL.tex`, and the paper statement is `cor:raw` (l.512–555). See the T32 `ROUND_LOG.md`. Writing folds it in as paper Theorem 2 (W18) and sends its questions to Theory via HQ.
