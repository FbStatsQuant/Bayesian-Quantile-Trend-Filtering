# T-11 round log

Kept by the Theory head. Each round lists: the reviews (files under `rounds/R<n>/`), the judge's rulings (substantiated or nitpick, with a one-line reason each), and the advisers' fixes. No result is labelled solved until a round has zero substantiated claims.

## Team (spawned 2026-12-01)

| Role | Agent | Provider |
|---|---|---|
| Adviser 1 | Fable 5.2, effort max | Claude Personal (CP) |
| Adviser 2 | Astra 6.2 (gpt-6.2-astra), xhigh | Codex |
| Reviewer 1 | Fable 5.2, fresh instance per round | CP |
| Reviewer 2 | Gemini 4 Neon, fresh instance per round | Antigravity |
| Reviewer 3 | Astra 6.2, fresh instance per round | Codex |
| Judge | Fable 5.2, fresh instance per round | CP |

Adviser brief: `ADVISER_BRIEF.md`.

## Phase 1: independent drafts (started 2026-12-01)

- A1 (Fable): `drafts/A1_fable.tex`: DONE 2026-12-01 22:34Z (19 pp, committed d76c4c3; launched at max effort before the high-only order). Claims: Thm A (oracle inequality above the floor n^{(2k+1)/2}) PROVED under (L4a) and CONDITIONAL under (L4b); Cor A1 PROVED, with deterministic λ as a special case; Cor A2 and A3 as Thm A; Prop B (no adaptation at the floor order) PROVED; Props C and D (no floor, σ fixed or learned) FALSE, the counterexamples proved; C1–C5 OPEN. All labels pre-review. The head checked the core proofs line by line and found no error.
- A2 (Astra): `drafts/A2_astra.tex`: DONE 2026-12-01 (15 pp, committed 52d922d). Claims: 1, 2, 3, 7b and 8 PROVED; 7 CONDITIONAL; 4, 5, 6 and 8b FALSE; 9 OPEN. All labels pre-review.

## Phase 2: joint write-up

- 2026-12-01 ~23:00Z: merge sent to Fable on its own thread, at effort high. Output `WRITEUP.tex`. Required contents are listed in the head's message: the claim table, the §6 λ-conditions block with A1/A2/agree columns, the §5 conditionals, the floor trade-off, the paper's actual configuration, the σ reconciliation, the constant-floor question, Thm 3 reframed with 8b versus C3, and Meng Q1–Q3.
- 2026-12-01 ~23:30Z: THEOREM_SHEET (Felipe top priority via HQ, Large Prior template) drafted by Astra at high. The head checked its statements against A1/A2 and made 4 edits (P4 dependence on f, non-ALD scope OPEN, Meng + Prop B, 7b general-prior caveat). Committed 9470c7c; hash and PDF path sent to HQ. The sheet was steered to Fable: the merge adopts its statements verbatim or flags each change; the det(DD^T) sign nit was sent too.
- Next: Astra audits the merge (its thread, at high), then Fable finalises, then round 1.

### Pre-review feasibility (2026-12-01)

Files: `drafts/A1_feasibility.md` (Fable, 15:21) and `drafts/A2_feasibility.md` (Astra, 15:11), plus Astra's messages relayed to HQ in updates 2–5. Both advisers say **PARTIAL**.

The head's comparison, as sent to HQ:

- **Agreed by both.**
  - The fixed Gamma(a0, b0) prior on λ fails over Theorem 1's class: it interpolates the data when the working σ is too small.
  - That prior caps λ near n^{r/(r+1)}.
  - A heavy tail or a floor on λ fixes the large-λ side.
  - Meng's story is partly true.
- **Floor versus no floor.** Fable's floor λ ≥ c₀n^{(2k+1)/2} gives robustness under A/B but encodes k. Astra's beta-prime prior is k-free but needs a noise condition. Under A/B alone, every prior with mass on small λ fails.
- **Padilla's exponent.** It is not reachable by the full posterior over the whole class, at any λ or prior: the spread is at least λ^{-1/(k+1)}, consistent with T07. What remains reachable is the Theorem 1 exponent over the class, plus adaptation on smoother subclasses.
- **σ conditions.** Related but not identical:
  - Fable: σf̲ ≥ c_k, with a floor.
  - Astra: a large fixed σ plus an exponential moment, with no floor; or correctly specified ALD with σ learned.
  - The merge must reconcile these, and confirm that T06's learned-σ counterexample is a misspecified law.

## Phase 2b (owner priority order, 2026-12-01 ~23:50Z)

- Felipe's order is in ADVISER_BRIEF §8 (7e524ac). The merge is restructured around the oracle-free A/B theorem.
- Astra 2b started at high: σ learned under A/B with a floor, plus frequentist corollaries (ball-center estimator, marginal MAP, Padilla rate). Output `drafts/A2b_astra.tex`.
- Cross-audit: Fable audits A2b; Astra audits WRITEUP.
- 23:45Z: A2b DONE (32679b2, 6 pp). B1 FALSE (learned σ under A/B even with a floor), B2 CONDITIONAL, B3 PROVED (ball-center estimator), B4 FALSE, B5 PROVED, B6 FALSE/OPEN. The head checked it. Fable cross-audits it inside the merge. Astra Phase 2c started: finite moment plus learned σ, output `drafts/A2c_astra.tex`.
- 23:51Z: A2c DONE (5d3d41f, 6 pp). Learned σ plus a (1+1/(2r)) moment plus a floor gives the Cor A1 rate at every τ (PROVED). C4 sharpness PROVED. Adaptive rates OPEN. The head checked it. Astra 2d started: learned-σ Thm A and Cor A2–A3 via L4a, output `drafts/A2d_astra.tex`.
- ~23:58Z: A2d DONE (3e7e86c, 5 pp). Learned-σ Thm A and Cor A2–A3 via L4a, with a truncated Gamma on K (D3, D4 PROVED); beta-prime adaptation OPEN (D5). The head checked it. Scope is frozen for the merge. Astra waits for the WRITEUP audit.
- 2026-12-02 00:52Z: Merge DONE (82b7bb0, 75 pp). Astra audit started (`rounds/R0/audit_astra.md`). Fable started THEOREM_SHEET_v2.
- 01:04Z: R0 Astra audit DONE (18 findings, all accepted, 7ba2b69). Fable finalises after sheet v2.
- ~01:30Z: DONE_CRITERIA received. Astra Phase 2e started (ψ = λσ parametrisation, named default). REVIEWER_BRIEF items 5–6 added.
- 2026-12-02 ~01:40Z: A2e DONE (Astra, 199-line tex). The head checked it and named the default "Effective P4" (PRE-REVIEW): k=2, ψ=λσ, K=nψ^{-1/r} ~ Exp(β_n) with β_n=max{1, log log max{3,n}}, truncated at 0<K≤10^{6/r}n^{1/(2r)} (κ=1e-6), σ~IG(0.1,0.1). The head's checks:
  - E1 window algebra: G([p/2,p]) = Z^{-1}e^{-βw}(1-e^{-(2^{1/r}-1)βw}).
  - E1 tail constants: bA/2 ≥ D₁+B/4+2 reduces to (β-1)D₁+2β ≥ 2.
  - Density-ratio comparisons with J = max((u/l)^{1/r}, 2^{1/r}).
  - E4 exponent bookkeeping: β^{1/(8r²)} and β^{1/(4r)}; the contrast signal is P^r√n.
  - E6 conditionals for σ and log ψ, including log-concavity.
  E2's transfer of the fixed-scale lemmas is left for the council. E4 is FALSE: there is no pure base rate for this default. E8 is FALSE as a certificate tradeoff. The onset in E1 is doubly exponential in unoptimised constants, so the theorem is asymptotic only.
- 2026-12-02 ~02:15Z: HQ divergence rule received; it is now in PROGRESS_LEDGER §Divergences.
  - V1 (floor versus beta-prime) recorded retroactively as type 2, already closed by the merge.
  - V2 (E8, adaptivity versus base rate) recorded as type 3, awaiting Felipe. The head's recommendation is option 1, Effective P4.
- 2026-12-02: V2 DECIDED by Felipe: OPTION 1, Effective P4 (adaptive, log log n factor). Option 2 is not started. E4 and E8 stay in WRITEUP as proved negatives, the price of adaptivity. Engineering validates option 1.
- 2026-12-02: MERGE GATE received from Felipe via HQ (binding from round 2): a Sol 6.2 divergence check, then either the round-1 merge path or a fresh CW Fable unifier. Recorded in PROGRESS_LEDGER §Merge gate.
- 2026-12-02 ~02:40Z: R0 finalise landed (Fable). All 18 findings are implemented and mapped in WRITEUP §10.6 (84 pp). THEOREM_SHEET_v2 is aligned (4 pp). No disagreements. The head re-derived the F3 example (y = T·e₁, q > p: σ̂λ̂ ≥ T/(2^{2r+3}b)) and checked the F15 arithmetic. R0 net open is 0. The A2e fold-in is next (queued).
- 2026-12-02 ~02:50Z: A2f DONE (Astra, 7 pp). The head checked it.
  - **E2.** Referee-level proof. One GAP repaired: lem:den and lem:cden are now verified directly at the enlarged proxy x_D. The head checked the shared Jensen event, the endpoint convexity and the e^{-n} scale arithmetic.
  - **E4.** Referee-level proof; no error.
  - **E5, k too high.**
    - F3 FALSE under A/B alone. The head re-derived the stencil outlier, the σ > n² Markov step and the intercept Lipschitz bound. Note: this is the B1 mechanism, not specific to rougher truths.
    - F4 FALSE for the C/(nR_n) tail under (M): one outlier with probability ~1/(2d_r).
    - Radius-only under (M) with a vanishing tail: OPEN at the 2-try cap.
  - Ledger statuses moved: two E5 sub-items went OPEN → FALSE.
- 2026-12-02: Sol role tightened (Felipe via HQ). Sol judges divergence of CLAIMS only, never correctness or which proposal is right. Its output is never cited as evidence. All math judgment stays with Fable and Astra. Added to the ledger §Merge gate with a verbatim Sol brief template.
- 2026-12-02: Felipe on FORM, binding for the paper-facing deliverable: a compact PAPER_STATEMENT.tex (about 2 pp), Large Prior structure. Fable writes it after the fold-in. REVIEWER_BRIEF item 7 added; ledger row added.
- 2026-12-02 ~03:20Z: R0-verify (Astra): 12 CLOSED, 3 PARTIAL (F6, F7, F16), 3 REGRESSION (F8, F13, F18). The head re-derived F8, F18 and F13 and accepted all 6 (rounds/R0/head_rulings_verify.md). Net open 18 → 6. Fable got the targeted fixes. HQ was told about a possible stall rule (a) on F6, F7 and F16.
- 2026-12-02: HQ ruling: stall (a) confirmed for F6, F7 and F16 (tries = 2); one more failure goes to Felipe. Fix-scope rule added. F16 confirmed off the shipped chain.
- 2026-12-02: JUDGE_BRIEF now has the FIX/RESTART round verdict (Felipe via HQ). HQ order: do not stall; send decisions to HQ and keep working.
- 2026-12-02: Astra chain map (rounds/R0/chain_map_astra.md): E1→E2→E3 uses 26 WRITEUP labels plus paper-imported facts (F:*); 0 UNCHECKED. Not in the map: lem:lc, lem:lr, lem:trans, lem:mass (raw or other routes). The ledger Chain column will be updated after comparing with Fable's mapping.
- 2026-12-02: Astra imported-facts check (rounds/R0/imported_facts_astra.md). 8 paper facts on the chain: 6 MATCH or PAPER STRONGER. F:qs: WRITEUP omits m=n−r≥2 (harmless in A2f, but a targeted fix to the entry, sent to Fable as R0-F19). External inputs are standard: Andrews–Mallows, Eckart–Young, Prékopa/Borell, vdV–W symmetrisation, Ledoux–Talagrand, Efron–Stein (BLM). No Padilla L19/L24 dependency.
- 2026-12-02: HQ asked whether the chain covers uneven X or ties. Answer: NOT COVERED (equally spaced grid). A falling-factorial extension under a quasi-uniform design: one adviser phase + cross-audit, re-proving lem:bias and F:F/F:sb/F:qs/F:smooth/F:local. Ties via weights at similar cost. Felipe decides; no work started.
- 2026-12-02: Fable fold-in DONE.
  - WRITEUP: 105 pp. New sections: §3.1 sec:effective (Λ_ψ → def:effP4 → E1 → E2 → E3; E4 and E8 as "price of adaptivity"), §3.2 sec:misk, §6.1 sec:samplerE, §9.9 proofs, §10.7 audit.
  - Sheet v2: 6 pp.
  - Cross-audit (rounds/R0/audit_fable_A2e.md): all E1–E8 and A2f F1–F4 CONFIRMED. The E2 proxy GAP is confirmed and repaired by A2f. No divergence between Fable and Astra.
  - The 7 fixes (F6, F7, F8, F13, F16, F18, F19) are claimed done. Head spot-checks: F18 (Δ²>η²), F19 (m≥2), def:effP4 constants, and E1's range sentence (the proof is generic in κ, a_σ, b_σ and β_n: OK).
  - Head rulings on Fable's 6 points:
    - (1) no change;
    - (2) prop:high via its proof is OK, since the window cost β d_r = o(x_h) = o(n^{1-(2s-1)/(2r)}) for s<r; left for council scrutiny;
    - (3) global rename ψ_τ→ξ_τ approved (mechanical);
    - (4) qualify prop:high's note: "OPEN at a fixed scale; FALSE with learned σ under A/B alone (Prop E5′)";
    - (5) keep the E1 range sentence;
    - (6) update the sheet's Meng paragraph to Effective P4 and E3.
  - Sheet length: 6 pp accepted. The sheet is an internal record; compactness is PAPER_STATEMENT's job.
- 2026-12-02 ~15:40Z: PAUSED by Felipe via HQ. All agent tasks were cancelled. The resume point is in HANDOFF_STATE.md §PAUSED.
- 2026-12-02 ~16:20Z (10:20 CT): RESUMED on Claude Third (Felipe via HQ) until a full pause at 13:00 CT. No new spawns after 12:30 CT.
  - Fable thread reconfigured to claudeAgent_claude_third, Fable 5.2, high.
  - Astra re-sent verify2 + fold-in audit, redone from the start.
  - Fable: finish PAPER_STATEMENT.tex from the 143-line partial.
  - Both have a 12:40 CT hard stop.
- 2026-12-02 ~10:35 CT: Astra verify2 + fold-in audit landed (87ad883); head rulings in rounds/R0/head_rulings_foldin.md.
  - verify2: 5 CLOSED, 2 PARTIAL (F6, F16), 0 REGRESSION. F7 closed.
  - Fold-in: 5 errors, 5 imprecisions, all HOLD. The shipped E2/E3 bounds are intact.
  - Escalated to HQ: (1) the F6/F16 stall at tries = 2; (2) A-FI1, the "price of adaptivity" wording overclaims E4.
  - Next: the batched Fable fix pass after PAPER_STATEMENT, pending HQ on the two items.
- 2026-12-02 ~10:35 CT:
  - PAPER_STATEMENT committed (629b568). Astra fidelity audit: 0 fatal, 3 major, 4 minor, all HOLD (03b56ec).
  - Fable's batched fix pass committed (8103737): A-FI2..10, A-PS1..7 and the editorial items. WRITEUP is 107 pp, the sheet 7 pp, PAPER_STATEMENT 4 pp. A-FI1, F6 and F16 are held for HQ.
  - Astra verify3 is running.
