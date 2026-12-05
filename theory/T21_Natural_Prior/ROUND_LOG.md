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

| R1 Sol (divergence) | gpt-6.2-sol, high | codex (spawned by Theory, P7) | `thread:delegated-task:command%3Amcp%3A20252643-a369-413c-a274-f86ca3b1aa80%3Adelegate-task%3A48cbc1e0-ffef-471a-8b37-95987ba3c1ab` |

## Round 1: the assumption round

**Thu 2026-12-03.** Felipe gave the go, via HQ's kickoff.
- **Folder.** Created this folder and `rounds/R1/PROPOSAL_TASK.md`, which follows PLAN_FINAL §1–2.
- **Head's flag added under 4a.** If the Λ3S rate depends on the noise constant H, a prior that meets it is not tuning-free (D4). Each proposer must answer this explicitly.
- **Providers.** Both proposers were checked at effort high: Fable on CP, Astra on codex.
- **Task sent.** The task went to both proposers.
- **H2 received** from HQ: Engineering's audit (2d7bd2c) and HQ's rulings (PLAN_FINAL §4b, be1bb29).
  - **Questions recorded.** Q1 (raw λ vs ψ = σλ), Q5 (κ on raw λ or on σ₀λ) and Q3 (P3's β and its coordinates), plus the G-L flag, are in `rounds/R1/H2_QUESTIONS.md`.
  - **Routing (HQ).** The proposers are not interrupted. The questions go to the merge step, or to the arbiter if Sol rates the proposals divergent. The council and the judge then rule on them in round 1.
- **Astra proposal in.** `rounds/R1/proposal_astra.{tex,pdf}`, 6 pp. Self-labels, all pre-review and unreviewed:
  - Theorem I: EXISTING, PROVED.
  - Theorem II: NEW, PROVED.
  - Λ3S: −log p_n/n → ∞. A fixed-H variant e^{−(H+η)n} is offered for a single class.
  - (T): sup_P P(Q*^raw > Hσ₀n) ≤ C_T/d. The moment form of (M) ⇒ (T) is proved by truncation and Chebyshev. Bounded errors satisfy (T) with H = b and C_T = 0.
  - Answer to the head's flag: the super-exponential form needs no H. A new witness is the Laplace prior at 2ℓ_n, scale 1, truncated to s > 0. The proposal notes the literal-D4 exceptions (P2, log-uniform, growing-shape).
  - Ramp-Pareto: OPEN.
  - It says nothing on learned σ with a soft floor (G-L).
- **Head's read (R6, not a review).** I followed the proofs step by step and found no error:
  - the evidence envelope C_{r,τ} = V_r r! a^{−r};
  - the Z_G lower bound on Ω_E;
  - the split Π_G ≤ Π_{G+} + w;
  - (M) ⇒ (T).
  I confirmed that every label it cites exists at cf5d81e. The D4 wording issue was added to `H2_QUESTIONS.md` for the merge step. The Fable proposer is kept blind until it lands.
- **HQ ruled on D4.** PLAN_FINAL D4 is revised: n- and k-dependence is allowed through explicit, fixed, known functions. P2, the log-uniform and the growing-shape Gamma qualify. `H2_QUESTIONS.md` now tells the merge step to use this wording, not to propose one.
- **Joint-posterior properness for n ≥ 1: CONFIRMED with condition.** The condition is that D^{(r)} has zero rows when n ≤ r. Reviewer 3 (Astra) checked it independently, and it matches the head's reading. HQ relays it to Writing.
- **P7 (Felipe, via HQ).** Every agent lives inside the Theory thread.
  - **Proposers.** The HQ Fable proposer finishes R1, and does the merge if Sol rates the proposals non-divergent. The HQ Astra proposer gets no further tasks.
  - **Theory spawns** Sol, any arbiter, the council and the judge.
  - **From R2,** Theory spawns its own standing proposers, Fable on CP and Astra on codex, both at high. The HQ proposers retire after R1.
- **Owner clarifications recorded in the README.**
  - T23 (e58a84f): both proposers write blind in every round, fix rounds included.
  - P7 (2f71fc4): HQ spawns only its private advisers. The R1 set-up stays.
- **Fable proposal in.** `rounds/R1/proposal_fable.{tex,pdf}`, 18 pp, with the decision sheet on p. 1. It did not open `H2_QUESTIONS.md`, so the H2 questions reach round 1 through the merge or arbiter step. Self-labels, all pre-review and unreviewed:
  - **Theorems.** Theorem I is EXISTING, PROVED. Theorem II is NEW, PROVED.
  - **Λ3S(H).** −log p_n ≥ Hn + C_S n^{1/(2r)}. Λ3S^∞ is −log p_n/n → ∞.
  - **(T)(H,t).** (M) ⇒ (T), and bounded errors give t_n = 0.
  - **Answer to the head's flag.** Exponential sub-floor mass is not tuning-free. Λ3S^∞ is tuning-free for every H, at the cost of the onset.
  - **New necessity result, prop:N** (median). The first-order rate e^{−Hn} is sharp for mass at small constants.
  - **Ramp-Pareto (item 6).** PROVED as row 5.
  - **D4.** Its D4 question is already settled by HQ's revised D4.
  - **Checks.** Remark 7 lists seven steps (C1–C7) of Theorem II for an independent check. Fable must not check its own steps.
- **Head's read (R6, not a review).** I checked the C1–C7 chain:
  - Theorem II has the same structure as Astra's: evidence envelope C_ev = r! V_r a_τ^{−r}, the split Π ≤ Π⁺ + π⁻, and Theorem I applied to G_n⁺.
  - The Step 5 exponent arithmetic is consistent with C_S = B_1 + 4C_D C_1′ + 1.
  - The proof of prop:N(a) from eq:evcomp, with θ̃ = y, is consistent.
- **Sol spawned** by Theory (P7): a fresh gpt-6.2-sol at high. Output: `rounds/R1/divergence_sol.md`. Sol also maps Fable's C1–C7 against Astra's proof, so the council knows which steps remain unchecked.
- **Sol: COMPATIBLE** (`rounds/R1/divergence_sol.md`). The original Fable adviser merges.
  - **Conflicts (6):**
    - Theorem II's hypothesis form and class;
    - D4 and the finite exponent;
    - the labels of prop:N and cor:N;
    - ramp-Pareto: PROVED vs OPEN;
    - provenance labels;
    - the negative-control wording.
  - **C1–C7 coverage by Astra's proof:**
    - C1–C3 and C6: independently established.
    - C4 (lem:den with sub-floor mass): only asserted.
    - C5 (split algebra): only stated.
    - C7: the shared arithmetic is established; Fable's exact C_S calibration is left implicit.
  - **Head's note on C4 (R6, statement level).** At cf5d81e, lem:den assumes only (L1). The floor enters only through λ ∈ W′, and "Under (L3), G_n(W′) = G_n(W)" is a separate remark. The proof's prior-mass step uses λ ≥ ℓ_n only for λ ∈ W′. The council must still check lem:jc.
- **Merge sent** to the original Fable adviser (the HQ-spawned proposer thread, T23 and P7), with `rounds/R1/MERGE_TASK.md`. It carries the six conflicts, the H2 questions with HQ's revised D4 wording as given, the G-L flag, and the independent-check list. Outputs: `merged.{tex,pdf}` and `unification.md`.
- **Owner rule T23, review scope (Felipe, via HQ).** The round-1 council is exhaustive. From R2, the council and the judge rule on fixes only, plus "fix-introduced" errors on changed lines. The judge rules only on council claims. This is written into the README, `COUNCIL_BRIEF.md` and `JUDGE_BRIEF.md`.
- **Merge in** (original Fable adviser). Files: `rounds/R1/merged.{tex,pdf}` (25 pp, decision sheet on p. 1) and `unification.md`.
  - **Theorem II.** Λ3S(H) takes the residual form p_n·exp{Hn + D₀d_n} ≤ C_R/d_n. Λ3S^∞ is Λ3S(H) at every H.
  - **D4.** "Not tuning-free" is withdrawn for exponential sub-floor mass. With a preassigned exponent the prior passes D4, and it is COND on H < b.
  - **G-L.** Learned σ with a soft floor stays OPEN, and its sentence is removed.
  - **H2 answers.**
    - Q1: raw λ ⊥ σ (cor:A1L). ψ = σλ is OPEN.
    - Q5: κ = 10⁻⁴ on raw λ. Its D4 status is left to the judge.
    - Q3: keep (1, 1, 1000) on raw λ.
  - **Independent-check list.** C1–C7 plus S1–S14.
- **Pre-council sweep in.** `rounds/R1/sweep.md`, by a fresh Opus on CW at high (support role, P4).
  - **Table A** (summary vs statement): 15 findings. 3 must-fix (A-1 to A-4), 3 should-fix, 9 minor.
  - **Table B** (cf5d81e check): every label exists at cf5d81e. One summary is partly faithful (cor:A1L drops "M, C, n₀ all depending on H"); the other 5 findings are nits.
  - **Head's verification (R6).** I confirmed three items directly in the text:
    - A-1, at l.276: "form (ii) cannot be uniform over H (N3)", although N3 is median-only;
    - A-3, at l.73: the −C_N(c)n term is dropped;
    - A-4, at l.574: cor:A1L(a) is stated with M, C, n₀ depending on H.
  - **Decision.** A short correction pass by the merger, confined to the sweep's findings, before the council.
- **Pre-council correction pass done** (merger). All 15 sweep findings and the 5 Table-B nits are fixed and logged in `unification.md` §5. HQ approved the pass as part of finishing the merge; it is not a fix round.
  - **Head accepted two changes.** The proof line at l.303 is a citation-only change: the lower bound n·e_o² ≥ κ′^{−1/r}n^{1/(2r)} comes from the definition of e_o², and display (5) is unchanged. The page-1 layout was adjusted so that the sheet fits on one page.
  - **Known items.** None: every sweep finding is fixed. The council is told that the A-5/S13 split now labels P3/P4 under cor:A1L "conclusion EXISTING, window NEW".
- **Council launched** by Theory (P7). All three run at high, blind to each other, and use `COUNCIL_BRIEF.md`; the R1 review is exhaustive. Each must rule row by row on C1–C7 and S1–S14, with explicit primary assignments for C4 (lem:den and lem:jc), C5, C7 and the single-proposer S items. Outputs: `rounds/R1/council_{fable,astra,neon}.md`.
  - Fable on claude-personal: `thread:delegated-task:command%3Amcp%3A878f80d1-7ba7-4f7a-8fa6-1665d37ecc7b%3Adelegate-task%3A11385e1f-f565-4923-b043-85eef2183964`
  - Astra (gpt-6.2-astra) on codex: `thread:delegated-task:command%3Amcp%3A878f80d1-7ba7-4f7a-8fa6-1665d37ecc7b%3Adelegate-task%3A6352acc1-26bf-4d56-a588-36aaf35f9f05`
  - Neon (gemini-4-neon, thought_level high) on antigravity: `thread:delegated-task:command%3Amcp%3A878f80d1-7ba7-4f7a-8fa6-1665d37ecc7b%3Adelegate-task%3A0a4111a0-f034-4a5d-8e63-2d0f4492259d`
- **Council in** (all three blind).
  - **Neon:** 6 minor claims, nothing major or fatal. C1–C7 and S1–S14 check. Accept with minor fixes.
  - **Fable:** 9 minor claims, nothing major or fatal. C1–C7 and S1–S14 check, including C4 through lem:den and lem:jc. F8 lists 5 statements missing from the check list, which Fable checked and found correct.
  - **Astra:** 18 claims, 7 rated major (A1, A2, A3, A5, A6, A7, A10). All seven steps of Theorem II check, and the residual Λ3S(H) suffices. Revise before acceptance.
    - **A1.** A necessary decay rate for total mass below a prescribed floor is FALSE. Counterexample: ½δ_{ℓ/2} + ½δ_ℓ meets Theorem I at floor κ/2. The head checked this (R6), and it holds.
  - **Relabel.** All three confirm the A-5/S13 relabel: P4 and log-uniform are "window NEW", and P3's general window is EXISTING.
  - **Overlap.** N1, F5 and A4 are the same finding: t_n can exceed 1.
- **Judge** spawned next (fresh Fable on CP, `JUDGE_BRIEF.md`).
- **Judge ruled** (`rounds/R1/rulings.md`; fresh Fable on CP).
  - **Tally.** 29 SUBSTANTIATED, 7 NITPICK, 0 out of scope. No claim is fatal, and no fix changes a displayed inequality of Theorem I, Theorem II or a menu mass. Of Astra's seven majors, A1 and A2 are upheld as material; the other five are substantiated at minor severity.
  - **Theorem II stands.** NEW, PROVED, council-checked, with σ fixed only. The judge re-checked C1–C7.
  - **Necessity.** A necessary decay of total mass below a prescribed floor is FALSE (A1 → X11).
  - **Fixes for R2.** X1–X18 are the complete list of what R2 may change (T23). Five of them add new lines (X5, X10, X11, X12, X18); the R2 council checks those as fix-introduced.
  - **H2 rulings.**
    - Q1: raw λ ⊥ σ, the only option a theorem covers (cor:A1L, items 1–4). ψ = σλ is OPEN.
    - Q5: κ = 10⁻⁴ on raw λ, as one convention for the whole product. With σ learned it is a type-1 gap, not D4-compliant. Conditions: the units of y come from a data-free convention, and the write-up states that the default is not unit-equivariant.
    - Q3: P3 stays at (1, 1, 1000) on raw λ.
  - **Flag to HQ.** D4's first sentence has no literal reading when σ is learned.
  - **Tracker.** The tracker rows are in rulings §5.

## Round 2: fix round (X1–X18)

- **Task.** `rounds/R2/FIX_TASK.md`. Both of Theory's new standing proposers (P7) fix blind, limited to X1–X18. Outputs: `fix_{fable,astra}.{tex,pdf,md}`.
- **Theory's standing proposers spawned** (P7). They stay for every later round. Both have the R2 fix task.
  - Fable on claude-personal, high: `thread:delegated-task:command%3Amcp%3Aa270fa30-55ef-49e9-b2d6-999927baf511%3Adelegate-task%3Af3b5bde8-9ac0-499e-acbd-4528491a5110`
  - Astra (gpt-6.2-astra) on codex, high: `thread:delegated-task:command%3Amcp%3Aa270fa30-55ef-49e9-b2d6-999927baf511%3Adelegate-task%3A34492a65-95a3-44a1-9b19-86ed46d558ec`
  - The HQ-spawned R1 proposers are retired.
- **HQ rulings forwarded to the R2 merge step** (`rounds/R2/MERGE_NOTES.md`): the D4 learned-σ clause, quoted verbatim, and κ as a fixed default rather than a user setting. ERRATA_v1.1 item 9 (786f023) covers the T-11 W:226 wording. HQ gave R2 the go.
- **Astra R2 fix in.** `rounds/R2/fix_astra.{tex,pdf,md}`, 27 pp, with an 18-row ledger. The theorem inequalities are unchanged. Fix-introduced items, self-labelled and unreviewed:
  - **X5(a):** a two-sided Gamma leakage estimate and a lower bound on the minimal onset. NEW, PROVED.
  - **X10(f):** a prior-only fixed-level implication. NEW, PROVED.
  - **X11:** FALSE, with a hard-floor counterexample and a floor-free one.
  - **X12:** the fixed-floor trichotomy, and coverage of the moving-floor Gamma by II(i) with H-dependent constants. NEW, PROVED.
  - **X18:** the convexity calculation, as an unchecked sketch.
  - **Other choices.** X1: the envelope is broadened to a nonnegative null sequence. X2: an early point mass. X4: ramp-Pareto default α = 1.
  - **Blindness.** The Fable fix is still running, and Fable stays blind to these files.
- **HQ's minimal-fix principle added to `rounds/R2/MERGE_NOTES.md`.** The merge keeps a NEW result only if an X-item needs it, and defers the rest to an appendix list, unreviewed and not claimed. X18 stays a sketch. α = 1 and the log-uniform point mass are kept.
- **Fable R2 fix in.** `rounds/R2/fix_fable.{tex,pdf,md}`, 32 pp. The sheet still fits on p. 1, after tightening the layout. No R1 numbers move; the new items are numbered R2.1–R2.3. Fix-introduced items, self-labelled and unreviewed:
  - Lemma 2(f) (X10): NEW, PROVED.
  - Lemma R2.1 and Prop. 16(b)(f) (X5(a)), a two-sided Gamma bound and the onset lower bound: NEW, PROVED.
  - Prop. R2.2 (X12), the trichotomy and every-H coverage under II(i): NEW, PROVED.
  - Prop. R2.3 (X11): FALSE claim, with examples NEW, PROVED.
  - X18: an unchecked sketch.
  - X4: no default α proposed.
  - Additions beyond the judge's literal wording are flagged in `fix_fable.md` (X13, X14, X16).
- **R2 Sol spawned** (fresh gpt-6.2-sol, high): `thread:delegated-task:command%3Amcp%3A2968756e-862e-4fe3-a6a2-fb24927a5e1d%3Adelegate-task%3A3e0e246c-80ce-45f8-a848-b5cbc90eca2b`. It rates the divergence, maps the NEW statements against the minimal-fix principle, and flags edits outside X1–X18.
- **R2 Sol: COMPATIBLE** (9 LOW, 9 COMPATIBLE, 0 EXTREME). Minimal-fix table:
  - **Keep:** the X5 half-mean estimate and one onset bound; Lemma 2(f); both X11 counterexamples; the X12 trichotomy and its witnesses; the X2/X4 fallback with α = 1; the X18 sketch.
  - **Defer:** the X5 arbitrary-fraction generalisation and the X12 every-H coverage.
  - **Extras beyond the fixes, both sides:** listed by Sol.
- **R2 merge sent** to the standing Fable proposer with `rounds/R2/MERGE_TASK.md` and `MERGE_NOTES.md` items 1–3.
- **R2 merge in** (standing Fable proposer). `rounds/R2/merged.{tex,pdf}` (31 pp, sheet on p. 1) and `unification.md`.
  - **Kept** (fix-introduced): Lemma 2(f), Lemma R2.1, Prop. 16(b)(f), Prop. R2.2, Prop. R2.3, the X2 early branch, α = 1, and the X18 sketch (unchecked, not claimed).
  - **Deferred.** Seven items in §13, unreviewed and not claimed.
  - **X1.** The convention is t_n ∈ [0, ∞).
  - **D4.** HQ's learned-σ clause is quoted verbatim.
  - **Scope.** The changed line ranges are in unification §4, and they define the R2 council's scope.
- **R2 pre-council sweep in** (`rounds/R2/sweep.md`; fresh Opus on CW). No mathematical error on any changed line, and no change outside the listed ranges. Each kept NEW result is needed by its X-item.
  - **Findings:** 3 must-fix (A1 Λ1 hypothesis at l.368; B1 the D4 κ clause cut at l.358; B2 Q5 condition 2 cut at l.674), 1 should-fix (A5 provenance of Prop. 16(f)), 5 nits, 1 observation.
  - **Decision.** A narrow correction pass by the merger, as in R1 (part of finishing the merge, not a fix round). It is confined to the sweep findings; the observation is not acted on (no X-item).
- **Close-out item recorded** (HQ). At phase close, the write-up pass updates the check-status labels (C4, C5, `tab:sp`) to match the judge rulings. Not in R2.
- **R2 correction pass done.** All 9 sweep findings are fixed inside the already-listed ranges, so no range moves; the record is unification §5.
- **R2 council task written** (`rounds/R2/COUNCIL_TASK.md`). Fixes only: X1–X18 RESOLVED or NOT; fix-introduced claims on changed ranges only; new issues on reviewed material OUT OF SCOPE; §13 and X18 are not claimed. The close-out item was recorded (b45562d).
- **R2 council launched** (fixes only; fresh, blind, at high). Fable CP `…92198137…`, Astra codex `…b4fd51d8…`, Neon antigravity `…988f6716…` (delegate-task ids under command 784a8ef2). Outputs: `rounds/R2/council_{fable,astra,neon}.md`.
- **R2 council in.** Fable: X1–X18 all RESOLVED, 0 claims (one wording note on the lem:grow(b) citation at l.386). Neon: all RESOLVED, 0 claims. Astra: 17 RESOLVED; X11 NOT RESOLVED for one minor fix-introduced claim, A1 at l.511 (the label calls N3 constant-window, but N3 allows windows growing up to log order). Judge spawned next.
- **R2 judge ruled** (`rounds/R2/rulings.md`; fresh Fable on CP).
  - **Tally.** 1 SUBSTANTIATED (Astra A1, minor, fix-introduced, l.511), 0 NITPICK, 0 OUT OF SCOPE.
  - **Fixes.** 17 resolved. X11 is resolved in substance; one sentence at l.511 remains.
  - **R3-1.** The only fix required: one sentence, with the judge's exact wording given (N3 is not a constant-window result).
  - **Phase status: SETTLED.** The judge declares the R1 assumption set (Λ0, Λ1, Λ3H, Λ3S in three forms, (T), (M) ⇒ (T)) and the menu verifications settled for the headline rate at fixed σ. R3-1 touches no assumption, theorem, proof or menu verification.
  - **Still open, not blocking:** G-L, ψ = σλ, O5, τ ≠ ½, the faster rows.
  - **For HQ:** how to apply R3-1 (a full T23 round or the close-out pass).

## Phase A close-out and Phase B scoping

- **HQ (CEO).** R3-1 takes option (a): apply it verbatim in the close-out pass, with no round. Phase A close-out: `PHASE_A_FINAL.tex` from R2 merged, with R3-1 and close-out item 1 (check-status labels), then a support sweep on the changed lines. This is not a review round.
- **Close-out sent** to the standing Fable proposer. Outputs: `PHASE_A_FINAL.{tex,pdf}` and `PHASE_A_CLOSEOUT.md`.
- **Phase B memo written:** `PHASE_B_OPTIONS.md` (head memo, no proposers). Recommended order: (i) KP and the faster rows at fixed σ; (iii) ψ = σλ, in parallel if capacity allows; (v) τ ≠ ½; (ii) G-L only if a soft-floor prior is wanted in the product; (iv) O5 parked as open research.

## Phase B (HQ CEO decisions, 12-03)

- **B1 = (i), KP and the faster rows at fixed σ.** Run by the current standing proposers. The τ ≠ ½ necessity item (v) is slotted between B1 rounds. Files: `rounds/B1/`.
- **B2 = (iii), ψ = σλ with σ learned.** Run by a SECOND proposer pair spawned by Theory (P7), with its own Sol, merge, council and judge. Files: `rounds/B2/`. If ψ is proved, the product decision goes to HQ; the prototype is not changed by Theory.
- **(ii) G-L** is queued next: it starts when B2 closes, or earlier if B1 stalls. HQ has an ED soft-floor prototype lead running.
- **(iv) O5** is parked.
- **Tasks written:** `rounds/B1/R1/PROPOSAL_TASK.md` and `rounds/B2/R1/PROPOSAL_TASK.md`. Both are exhaustive R1 rounds under T23.
- **B1 R1 launched.** The task went to the standing proposers. Astra started at once. Fable's run is queued behind the Phase A close-out.
- **B2 standing proposers spawned** (P7):
  - Fable on CP, high: `thread:delegated-task:command%3Amcp%3Abee7945d-1db3-4bda-8e44-efda89d5d8a4%3Adelegate-task%3A1d36ed52-f504-4e5a-95d1-79509fc37bc9`
  - Astra on codex, high: `thread:delegated-task:command%3Amcp%3Abee7945d-1db3-4bda-8e44-efda89d5d8a4%3Adelegate-task%3A47c46b28-635e-4571-9cb2-efe3fd9f3795`
  - They started B2 R1.
- **Phase A close-out produced** (standing Fable proposer): `PHASE_A_FINAL.{tex,pdf}` (32 pp) and `PHASE_A_CLOSEOUT.md`.
  - R3-1 is inserted verbatim.
  - The check-status labels follow the R1 and R2 rulings. No PROVED/COND/OPEN/FALSE label changed.
  - §13 and X18 are unchanged.
  - Every edit sits inside an existing line, so line numbers match R2 merged.
  - **Next:** the support sweep on the changed lines.
- **B2 R1 Astra proposal in.** `rounds/B2/R1/proposal_astra.{tex,pdf}`, 8 pp. Self-labels, unreviewed:
  - **Theorem IV:** NEW, PROVED. Headline radius, tail C n^{−1/(2r)}, under A/B + (M), for ψ ⊥ σ with Λ0/Λ1/Λ3H on ψ. The proof uses log-grid cells, Hoeffding for the denominator, and convexity reducing the numerator to the endpoints.
  - **Menu:** all four priors qualify.
  - **Equivariance** is exact only if the IG scale b_σ is carried to c·b_σ. A fixed numerical b_σ is FALSE even at y = 0.
  - **Augmented σ draw:** shape + m, scale + ψ‖Dθ‖₁.
  - The B2 Fable proposal is pending and stays blind.
- **Phase A close-out sweep: clean** (`PHASE_A_CLOSEOUT_SWEEP.md`; support role, not a review round).
  - **Result.** No must-fix. Only the 53 listed lines changed. R3-1 matches character for character. Every label is supported by the rulings, none is upgraded, and no PROVED/COND/OPEN/FALSE label changed. §13 and X18 are byte-identical.
  - **Optional wording points (N1–N3) and notes (O1–O3)** are not acted on; the document stays as committed at 15aa20a.
  - **Phase A is CLOSED.** The final document is `PHASE_A_FINAL.tex` at 15aa20a.
- **B1 R1 Astra proposal in.** `rounds/B1/R1/proposal_astra.{tex,pdf}`, 9 pp. Self-labels, unreviewed:
  - **KP:** an exponential-in-K moment of the prior on {K > Ax} above the floor, with c_K = b*(k, f̲)/2, plus a soft-floor term.
  - **Theorem III:** KP ⇒ the oracle tail C/(ne_o²). NEW, PROVED.
  - **P4:** at a fixed rate, KP holds for b_K > c_K and is FALSE at or below it. At a growing rate b_n (1 ≤ b_n ≤ log n), it is PROVED with a factor b_n.
  - **P2, P3, log-uniform, items 5 and 6:** KP is FALSE. Their faster rows are COND on L4b.
  - **D4:** KP at a fixed rate is noise-dependent; the growing rate is tuning-free.
  - The B1 Fable proposal is pending and blind.
- **B1 R1 Fable proposal in.** `rounds/B1/R1/proposal_fable.{tex,pdf}`, 16 pp. Self-labels, unreviewed:
  - **KP(λ*):** a three-mass inequality with c_u = b*/2, with C_D and H, at one n and one target. It is NOT a pure prior condition.
  - **Theorem III:** NEW, PROVED, uniform over the class. Part (b): under L4b only the floor half of KP is needed.
  - **P4:** at a fixed b_K > c_u, PROVED; with a fixed default, COND; at a growing rate, PROVED with a factor b_n.
  - **P2, P3, log-uniform, item 6:** KP is FALSE, and they are COND on L4b. Item 5: FALSE.
  - **Prop. 8:** the trade-off is built into KP.
  - **Necessity of noise dependence over all of A/B:** OPEN.
  - **Checks.** The new claims are B1–B11. The council must check the use of the envelope display inside the proof of lem:under(ii).
- **B1 Sol spawned next.**
- **B1 Sol spawned** (fresh gpt-6.2-sol, high): `thread:delegated-task:command%3Amcp%3Ad327b194-7b6f-4486-858e-9f7697efd7d0%3Adelegate-task%3A055335cf-49cd-4470-8105-2f9e1d15cb67`.
- **STOP order (Felipe, via HQ).** Finish B1 R1 and B2 R1 through their judge rulings, then stop. No B1 R2, B2 R2, τ ≠ ½ round or G-L. After both judges rule: commit everything, write `PAUSE_STATE_2026-12-03.md`, send the hashes to HQ, and go idle until Felipe's go. Answering questions from ED or HQ is allowed.
- **B1 Sol: COMPATIBLE.** The five conflicts: the KP budget (actual window mass vs an exponential budget); the meaning of "genuinely faster"; the reason item 5 fails; the endpoint of item 6's window (2ℓ_n vs 4ℓ_n); P4 below the threshold. The council checklist is Fable's B1–B11 plus Astra's single-proposer items.
- **B1 merge sent** to the standing Fable proposer: `rounds/B1/R1/MERGE_TASK.md`.
- **B2 R1 Fable proposal in.** `rounds/B2/R1/proposal_fable.{tex,pdf}`, 21 pp. Self-labels, unreviewed:
  - **Theorem IV:** NEW, PROVED, by bracketing the scale into ≤ Cn cells of ratio 1 + 1/m, with Hoeffding for the denominator. No step of the ledger fails.
  - **(M) is needed.** prop:B1's law is also a counterexample for ψ ⊥ σ.
  - **X18.** The convexity route of the X18 sketch gives no bound, because of a factor e^{cn}; the proof does not use it.
  - **Equivariance** holds jointly with b_σ → c·b_σ.
  - **Default κ on ψ** (for HQ and Felipe): 10⁻⁴ vs 1.5 × 10⁻⁵. Fable recommends the second, for continuity.
  - **Gibbs conditionals:** given exactly for P2, P3, P4 and log-uniform.
  - **Checks:** 13 new steps for the council.
- **B2 Sol spawned next.**
- **STOP NOW (Felipe, via HQ; replaces the finish-the-round order).** The B1 merge was cancelled before it produced anything. B1 Sol, both B1 proposals and both B2 proposals had already finished. The B2 Fable proposal is complete, not partial. Nothing in Phase B is reviewed. State and restart steps: `PAUSE_STATE_2026-12-03.md`. Theory is idle.

## T21-APPX-1: design assumption checks (Felipe's explicit go via HQ; the only exception to the pause)

- **Folder:** `appendix_design_checks/`, with its README and `rounds/R1/PROPOSAL_TASK.md`.
- **Process:** T23, with an exhaustive R1.
- **Proposers:** the first standing pair (Fable on CP, Astra on codex). B1 and B2 stay paused.
- **APPX-1 R1 Astra proposal in.** `appendix_design_checks/rounds/R1/proposal_astra.{tex,pdf}`, 7 pp. Self-labels, PRE-REVIEW:
  - All 66 design cells get analytic A/B, variation, (T) and raw (M) constants.
  - k = 2 is the working order of the paper and the pilot; k = 0 and 1 are covered as implementation-test orders.
  - CD's three conclusions hold, with qualifications.
  - It flags a paper wording point at appendix_assumptions.tex:57 ("b < 1 alone does not violate B") for WD via HQ.
  - The Fable proposal is pending and blind.
- **APPX-1 R1 Fable proposal in.** `proposal_fable.{tex,pdf}`, 17 pp. Self-labels, PRE-REVIEW: all four assumptions hold in all 66 cells, with explicit constants.
  - **Sharp (T) level:** H = (m̄_τ + ε)/σ₀, a new proposition.
  - **CD's Beta bound** is valid but up to 19× loose; the support is [−q_τ, 1 − q_τ].
  - **tab:ass:margins:** some printed entries are rounded to the non-admissible side; Fable proposes outward-rounded replacements.
  - **Mixed-normal V* addend:** the certified bound is crude, and a sharp value is OPEN.
  - **Paper wording points for WD:** l.57 and l.79.
  - **Checks:** C1–C12 for the council.
  - **Blindness note (head's error).** My commit subject f05f486 named Astra's "paper wording point at appendix_assumptions.tex:57", and Fable saw it in git log. Fable reports deriving its own l.57 point independently. The council should treat the l.57 finding as not fully blind. All other content was blind.
- **APPX-1 Sol: COMPATIBLE.** There is no incompatible verdict in any of the 66 cells. Conflicts: the engineering σ₀ (0.15 against the SF oracle values 0.133); the labels and replacements in the margin table; the primary constants; the supplemental k (0 against 3). The recompute list is C1–C12 plus the distinct derivations. The l.57 blindness caveat is recorded.
- **APPX-1 merge sent** to the standing Fable proposer: `appendix_design_checks/rounds/R1/MERGE_TASK.md`.
- **HQ note, steered into the merge:** k = 0 entries are outside the theorems' scope (k ≥ 1) and are informational only. Felipe confirmed k = 2 as the default working order.
- **HQ correction:** Felipe confirmed nothing about k. k = 2 is the working order of the designs and the prototypes, as the sources show. The merge was steered: no attribution to Felipe. The k = 0 note stands.
- **T27 (Felipe, via HQ).** B1 is deprioritised and B2 is on hold, so neither is a next step. The focus is Phase A: convincing Felipe, then Lean, then APPX-1, then prior compliance. O15 is in force. Paper-facing names are "support condition" and "lower-tail condition". PAUSE_STATE is updated. The APPX-1 merge was steered to use the new names.
- **APPX-1 merge in.** `appendix_design_checks/rounds/R1/merged.{tex,pdf}` (19 pp) and `unification.md`.
  - No verdict changed. Every number is provenance-tagged [FA]/[F]/[A]/[mg].
  - Constants are given as functions of σ₀.
  - Naming follows T27; k = 2 is cited to O16; k = 0 is informational only.
  - The recompute list is C1–C19. W1–W9 are notes for WD.
- **APPX-1 pre-council sweep in** (`sweep.md`): 5 must-fix, 10 should-fix, 9 nits.
  - **Must-fix:**
    - M1: k = 0 labels missing (4 places in merged.tex, 2 in unification.md);
    - M2: the summary paragraph does not state that the paper's own configuration is not covered;
    - M3: the naming is cited to T27, but the source is FELIPE_IDEAS:73–75 (the head's steer had pointed to T27);
    - M4: the Lemma D3 label overstates ("all 22");
    - M5: a grid value is read as a bound.
  - **Decision.** A narrow correction pass by the merger, as in Phase A.
- **HQ naming rulings, steered into the correction pass.**
  - "Lower-tail condition" covers the whole Λ3S family: Λ3S(H) is "the lower-tail condition at level H" and Λ3S^∞ is "the lower-tail condition in its strong form". Source: FELIPE_IDEAS:74 (39c9d53); the decision is at FELIPE_IDEAS:70–75.
  - "Theorem 1 / Theorem 2" stay as the T21-internal names. W8 keeps its warning about thm:joint.
- **APPX-1 correction pass done** (unification §4). It fixes all must-fix, should-fix and nit items, plus HQ's naming rulings. No verdict or certified number changed.
- **Council task written** (`appendix_design_checks/rounds/R1/COUNCIL_TASK.md`). The council is exhaustive, every reviewer covers every C1–C19 row, and primaries are assigned across proposers.
- **APPX-1 council launched** (all fresh, blind, at high). Under command 7b341fb4: Fable on CP (`…ad1eda52…`), Astra on codex (`…d4172561…`), Neon on antigravity (`…0d37f61f…`).
- **APPX-1 council in.** All 66-cell verdicts hold in all three reviews.
  - **Fable:** F1–F12, all minor. C14–C18 recomputed correct. The four 0.0001-gap daggers are real and must be kept.
  - **Astra:** A1–A12. Four printed mixed-normal upper margins are too small. At the boundary level the exceedance probability tends to 1/2. The prior-window and normal-family qualifications need restoring. The missing derivative constants are supplied. Verdict: return for correction.
  - **Neon:** N1–N7 (2 major: undefined constants in the recursion, and the gap in Prop D12/D14; 5 minor: rounding direction and the summary causality).
  - **Overlaps:** N2, F5 and A2 (the gap in the (T) level); N7 and F7 (summary causality); N3–N6 and F4 (rounding); N1 and A7 (the recursion constants).
  - **Next:** the judge.
- **APPX-1 R1 judge ruled** (`rounds/R1/rulings.md`).
  - **Tally:** 30 of 31 claim IDs SUBSTANTIATED, 1 NITPICK, 0 fatal. All 66-cell verdicts stand.
  - **Upheld as major:**
    - A1: four printed mixed-normal upper margins are too small; the exact supremum is known;
    - N2/F5/A2: the gap in the (T) level is closed, and the boundary level fails.
  - **Fixes:** X1–X20.
  - **C1–C19:** each recomputed by at least 2 non-authors.
  - **WD notes:** W3 and W6 must change.
  - **READY for WD after a fixes-only R2.**
  - **Still OPEN:** the sharp mixed-normal V* addend; the admissible side of six printed mixed-normal lower margins; the sharp addend at k = 3; and the paper's own configuration, which is EXISTING and unchanged.
- **APPX-1 R2 started.** `rounds/R2/FIX_TASK.md`: both proposers fix blind, X1–X20 only.
- **APPX-1 R2 Astra fix in** (22 pp). Ledger: X1–X20. Table 3 now has 23 daggered cells. It flags a citation discrepancy in X17: the ruling says "Definition 2", but D₀ is in Phase A Definition 1 (def:Lambda). The Fable fix is pending and blind.
- **X17 citation checked by the head.** D₀ is in Phase A def:Lambda, which compiles as Definition 1, not 2. Recorded in `appendix_design_checks/rounds/R2/MERGE_NOTES.md` for the merge.
- **APPX-1 R2 proposer F fix in** (23 pp). X1–X20 are applied; no verdict changed. Head's decisions for the merge are in MERGE_NOTES 2–4: the header is editorial; revert the §8 "no longer needs to wait"; update stale restatements for consistency only; apply the unification edits. Sol is next.
- **APPX-1 R2 Sol: COMPATIBLE** (13 LOW, 7 COMPATIBLE). The 23 daggers are in the same positions in both fixes; D12, the k = 3 bound and the γ₀ certificate agree. Merge sent: `rounds/R2/MERGE_TASK.md`.
- **APPX-1 R2 merge in.** `rounds/R2/merged.{tex,pdf}` (23 pp) and `unification.md`.
  - MERGE_NOTES 1–4 applied: X17 cites Definition 1; §8 reverted; seven stale restatements updated and listed; R1 unification edits applied.
  - Sol's six conflicts resolved.
  - Changed-line ranges listed. Six items deliberately left unchanged, with reasons.
  - Sweep next.
- **APPX-1 R2 sweep in.** 1 must-fix (M1, r:140: an unruled phrase crediting the R1 council), 2 head decisions, 6 advisories. Scope is clean: all 53 hunks are listed, and the ruled wording matches character by character. Head's decisions are in MERGE_NOTES item 5. A narrow correction pass follows.
- **APPX-1 R2 correction pass done** (unification §7). MERGE_NOTES item 5 applied. C20 and C21 added. The sheet still fits on one page.
- **R2 council task written** (fixes only; X1, X2, X4, X12 and the stale updates recomputed by hand).
- **APPX-1 R2 council launched** (fixes only; fresh, blind, high). Command 4b917f6e: Fable on CP `…4c9dff06…`, Astra on codex `…feec0ce0…`, Neon on antigravity `…7194b1a5…`.
- **APPX-1 R2 council in.** All 66 verdicts stand in all three reviews, and so do the 23 daggers; X1, X2/C20, X4/C21 and X12 recompute correct.
  - **Fable:** 20 RESOLVED. F1: four last-digit slips in the r:247 lower-bound list. F2: symbol reuse.
  - **Neon:** 20 RESOLVED. N1: the same r:247 slips.
  - **Astra:** 16 RESOLVED, with four minor fix-introduced claims: X2 (r:247, same as F1 and N1), X11 (dagger gap above 0.00014072), X17 ("can depend" on scale), X19 (exact threshold 0.960205999… at τ = .96).
  - **Verdicts:** all three say ready for WD, with small cleanups only.
  - **Next:** the judge.
- **STOP (Felipe, via HQ).** The APPX-1 R2 judge was cancelled before writing anything. The council reviews are committed at e6c23e8. The restart step is in PAUSE_STATE. Theory is idle.

**Fri 2026-12-04.** HQ resumed T21-APPX-1 only (O17; Felipe's "continue later"). Everything else in TD stays paused.
- **R2 judge re-spawned:** a fresh Fable on CP at high, with the same brief plus the final status labels. Thread `…8d02a77b…` (command ff0bdf5b).
- **Next:** apply the rulings to `appendix_design_checks/APPX1_FINAL.{tex,pdf}` with the final labels. No new round unless a fix is non-trivial; if one is, report to HQ first.
- **Felipe (via HQ):** once APPX1_FINAL is committed and reported, TD stops all theory work and goes idle. No follow-ups, no new rounds, no queued items until HQ says otherwise.
- **APPX-1 R2 judge ruled** (`rounds/R2/rulings.md`).
  - **Claims:** 7 claim IDs SUBSTANTIATED, all trivial. X1–X20: 20 of 20 resolved.
  - **Fixes:** K1–K6, none non-trivial.
  - **Final labels** are given by entry family. C1–C21 are complete.
  - **Sign-off: READY.** Apply K1–K6 verbatim in a close-out pass. No R3 is needed.
  - **OPEN:** the sharp mixed-normal V* addend at k = 2; the admissible side of 6 printed mixed-normal lower margins; the sharp addend at k = 3; T-11 O2 (EXISTING).
- **APPX-1 CLOSED.** `appendix_design_checks/APPX1_FINAL.{tex,pdf}`, 24 pp.
  - **Contents:** K1–K6 verbatim, the final-label table (Table 8) and a new header.
  - **Head's diff check:** 21 hunks, every one listed in `APPX1_CLOSEOUT.md`. K1–K3 verified in the text. No "pre-review" and no "hard/soft floor" remain.
  - **Next:** per Felipe, TD now stops all theory work and goes idle.

## T21-LT-CHECK (Felipe's explicit go, Sat 2026-12-05; lifts the stop for this task only)

- **Task:** `lower_tail_doc_checks/AUDIT_TASK.md`. T23a team: one fresh Fable on CP and one Astra on codex, auditing blind. Fable then rules on the disagreements (`REVIEW_LOG.md`) and writes `CHECK_DOSSIER.md`.
- **Auditors spawned** (command d4d4f182), both fresh and blind:
  - Fable on CP: `…e332fe01…`. It writes `report_fable.md`, then `REVIEW_LOG.md` and the dossier.
  - Astra on codex: `…46f7ed84…`. It writes `report_astra.md`.
- **Astra report in** (`report_astra.md`). Fable rules on it after finishing its own report.
- **LT-CHECK DONE.** Fable wrote `report_fable.md`, `REVIEW_LOG.md` (9 disagreements ruled, no verdict changed) and `CHECK_DOSSIER.md`.
  - **Verdict:** every assumption of Theorem 2 (lower-tail condition) is PROVED for the designs and for P5/P6 at fixed σ₀. V̄ = 8378 covers all 66 cells. The admissible (T) levels are H > h_τ/σ₀.
  - **Window triples:** P5 (4κ, log 2, 4); P6 (4κ, log 4, 4).
  - **Linear-shape Gamma:** holds iff H < c_a ψ(½).
  - **One GAP:** learned σ with P5/P6, the theory item and E32 type-1 gap. No ED job is required.
  - **Head's spot check (R6):** DC1 S at n = 256,000 prints 157.92 against 16π² = 157.914, confirming the flag. The dossier contains no "hard/soft floor" wording. TD idle again.
