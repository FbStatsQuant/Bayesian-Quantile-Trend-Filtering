# T-11 handoff state: Theory manager, Opus 5.5 CW → Opus 5.5 CP

Written 2026-12-01 (evening, US Central) by the outgoing Theory manager, at Felipe's request via HQ. A session with no chat context can resume T-11 from this file alone. Read it top to bottom, then the files it names.

## 0. Who I am and who I report to

- **Role.** Head of the BQTF Theory Department (the "Theory manager").
- **Owner.** Felipe. HQ relays him. Treat his personal details as private.
- **HQ.** Thread `2fcb5e3e-77fd-4f06-9e3a-f005e475b187`. Reach it with `t3_thread_send(threadId=…, mode="queue")`. If a send fails with "session not active", resend with `mode: "queue"`.
- **Writing.** `mcp:launch:2410188ed264723b6475d2b668ffbedbe60ed7e6a5c7ed2fde357ba08d2a0724`.
- **Lean head.** `mcp:launch:876c1fb04f56fd89699407bd581ffaf03e5b913c4294ff270ea27006a6df4f8c`.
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
  - Every agent brief carries the Owls line: read `~/.config/bvs-hq/owls/POLICY.md`, run compute only via `owls_run -j 1`, never bare python or R. LaTeX is fine.
  - Never cite Padilla Lemma 19 or Lemma 24 (they fail as stated; see T07 breakdown §8).
  - Verify every adviser finding yourself before relaying it.
  - Every new review or re-check is a **new** `delegate_task`, never a send to an old child. Adviser continuation work may go to the adviser's own thread.
  - Don't poll delegates; completions wake the thread.

## 3. Agents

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
4. **Thu 12-03 evening:** status note to HQ, whatever stands.
5. **Final deliverable:** statements, full proofs, the judge's log of the clean round, and a plain-language summary for Felipe via HQ.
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
- **2026-12-02 ~01:30Z, DONE_CRITERIA (f11880e, 7a0b0e0, Felipe, binding).**
  - Two requirements: a council-cleared FULL CHAIN, and a tuning-free default prior named with explicit constants (sampler conjugate or exact, no hand-tuned MH).
  - The head found that raw-λ priors are not unit-free. Fix proposed: put the prior on ψ = λσ.
  - Astra Phase 2e started: prove AL for the ψ form and name and verify a default; output `drafts/A2e_astra.tex`.
  - HQ was sent the provisional default: P4 on K(ψ), v = 1, β_n = max(1, log log n), κ = 1e-6, IG(0.1, 0.1), k = 2.
  - REVIEWER_BRIEF now has items 5 (full chain) and 6 (tuning-free).
  - Fable's queue is unchanged: sheet v2 done, then finalise, then align v2. Next, fold 2e into WRITEUP.
- **2026-12-02 ~01:40Z, A2e landed (Astra Phase 2e).**
  - Named default "Effective P4", PRE-REVIEW: k=2, r=k+1, ψ=λσ.
    - Prior: K=nψ^{-1/r} ~ Exp(rate β_n), β_n=max{1, log log max{3,n}}, truncated to 0<K≤10^{6/r}n^{1/(2r)}, which is the floor ψ ≥ 1e-6·n^{r-1/2}.
    - Scale: σ ~ IG(0.1, 0.1), independent.
  - Claim status:

    | Claim | Status | Content |
    |---|---|---|
    | E1 | PROVED | Verification Proposition. The onset depends on the margins and is doubly exponential. |
    | E2 | PROVED | ψ-form learned-σ oracle inequality via the dilation comparisons. |
    | E3 | PROVED | Rows with a β_n multiplier. |
    | E4 | FALSE | Pure Cor A1L rate for this default, even under exact ALD at a single knot. |
    | E5 | PROVED / OPEN | k too high under A/B is OPEN. |
    | E6 | PROVED | Exact sampler blocks; the log ψ conditional is log-concave (ARS); start with ‖Dθ‖₁>0. |
    | E7 | OPEN | General ψ priors. |
    | E8 | FALSE | One prior certifying both the base and the adaptive rates over all margins. |

  - The head checked it and committed it. HQ has the default table.
  - Next:
    - Fable folds A2e into WRITEUP and sheet v2 after the R0 finalise, and cross-audits A2e.
    - Astra audits Fable's changes.
    - Then round 1.
- **2026-12-02 ~01:55Z, Felipe via HQ: "it will take as long as it has to."**
  - No deadline. Don't compress rounds, skip reviewers or soften findings. Council rounds repeat until one is clean.
  - The Thursday 12-03 evening note is a status snapshot for Felipe's Friday update to Meng, not a finish line.
  - Keep agents busy; rigor wins every trade-off.
  - Astra Phase 2f started (output `drafts/A2f_astra.tex`). It expands the E2 and E4 proofs to referee level, with each WRITEUP lemma hypothesis verified, then attacks E5's open case (k too high under A/B). Astra must not touch WRITEUP or sheet v2.
  - Fable is queued for the A2e fold-in and audit after the R0 finalise.
- **2026-12-02 ~02:05Z, Felipe via HQ: "don't let them work in circles."** Binding rules:
  - Keep PROGRESS_LEDGER.md: per-item status plus a round line (substantiated / NEW / REPEATS / closed / net open).
  - Every round must close something.
  - Stall rules; escalate to HQ at once if:
    - (a) the same finding is substantiated in two rounds;
    - (b) net open does not fall;
    - (c) two failed attempts on one item, after which the item is recorded OPEN or FALSE. No third attempt without HQ's go.
  - No scope beyond DONE_CRITERIA without HQ's go.
  - Every milestone report quotes the round line.
  - Ledger v1 is written.
  - Astra was steered: E5 under A/B is try 2 of 2.
  - Fable's queued task now confirms the chain mapping.

## PAUSED (2026-12-02 ~15:40Z): Felipe via HQ, "please stop all work, we will resume later"

**Stopped.** Both of these were cancelled with task_cancel. Nothing is running, and the council has not been spawned.
- Fable: its steer turn, plus the queued PAPER_STATEMENT task.
- Astra: verify2 plus the fold-in audit.

**State on disk.**
- Committed: WRITEUP.tex/.pdf (105 pp) and THEOREM_SHEET_v2 (6 pp) at 2cdb8f3, which is the fold-in of A2e + A2f plus the 7 R0 fixes as claimed by Fable. Ledger at d1062c7.
- PARTIAL, uncommitted: `PAPER_STATEMENT.tex`. Fable started it and was interrupted; its state is unknown. On resume, Fable either restarts it or finishes it.
- Not created: `rounds/R0/verify2_astra.md` and `rounds/R0/audit_foldin_astra.md`.

**Stall watch.** R0-F6, R0-F7 and R0-F16 are at tries = 2. If any of them fails Astra's verify2, it goes to HQ and then to Felipe; no third rewrite.

**Resume point, in order.**
1. **Astra: verify2.** Re-verify F6, F7, F8, F13, F16, F18 and F19 against `git diff 1bb3069 2cdb8f3`. Output: rounds/R0/verify2_astra.md.
2. **Astra: fold-in audit** of WRITEUP §3.1/§3.2/§6.1/§9.9/§10 and sheet §3 against A2e and A2f, scrutinising E5(b)'s prop:high-by-proof and E1's general-constants sentence. Output: rounds/R0/audit_foldin_astra.md. The full brief is the last message to the Astra thread.
3. **Fable: PAPER_STATEMENT.tex.** About 2 pp, in the Large Prior structure. The brief is the last queued message to the Fable thread (it was cancelled), so resend it. Fable must not touch WRITEUP or the sheet during Astra's audit.
4. **The head runs a batched fix pass** (Fable, under the fix-scope rule) with:
   - Astra's findings;
   - the approved editorial items: rename ψ_τ→ξ_τ; qualify prop:high's note ("OPEN at a fixed scale; FALSE with learned σ under A/B alone (Prop E5′)"); update the sheet's Meng paragraph to Effective P4 and E3.
5. **Council round 1:**
   - orchestrator_capabilities;
   - 3 fresh reviewers (Fable CP, Neon, Astra) under REVIEWER_BRIEF items 1–7, on WRITEUP + PAPER_STATEMENT;
   - a Fable CP judge under JUDGE_BRIEF (FIX/RESTART);
   - output to rounds/R1/;
   - round line in the ledger.

**Standing rules on resume** (all in PROGRESS_LEDGER): the stall rules, the divergence rule, the merge gate with Sol limits, the fix-scope rule, and no scope beyond DONE_CRITERIA. Also check each agent's queue after any interrupt; a queued brief was lost once.
