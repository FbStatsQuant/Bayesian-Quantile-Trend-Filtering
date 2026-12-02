# T-11 Progress Ledger

These rules are binding (Felipe via HQ, 2026-12-02): "don't let them work in circles, make sure they are actually making progress."

**Statuses:**
- **PROVED-CLEARED** — a council round cleared it with zero substantiated claims against it.
- **PROVED-IN-REVIEW** — proved, and currently before a council round.
- **DRAFTED** — proved in a draft or in WRITEUP, but not yet before the council.
- **OPEN** — no proof and no counterexample.
- **FALSE** — the claim is refuted; the counterexample is cited.

Negative results ("X fails", with a proof) are positive items. Their status is the status of that proof.

**Columns:**
- **Chain:** whether the item is on the full chain DONE_CRITERIA requires for the shipped theorem.
  - **Y** = on the chain.
  - **S** = supporting or side result: the answers to Meng and the necessity results. These are still reviewed.
  - The chain mapping is the head's v1. Fable confirms it in the A2e fold-in, and any change is logged here.
- **Last change:** the round in which the status last changed. "pre" = before any review round.
- **Tries:** failed proof attempts on that item (stall rule (c)). After 2 failed attempts the item is recorded as OPEN or FALSE. A 3rd attempt needs HQ's go.

## Items

### Assumptions and conditions

| Item | Content | Chain | Status | Last change | Tries |
|---|---|---|---|---|---|
| A/B | local CDF margins (L, f̲, f̄) | Y | assumption (stated) | pre | – |
| (M) | P(Q*/n > H) ≤ C/d_r (noise) | Y | assumption (stated) | pre | – |
| L1 | prior proper and data-free | Y | assumption (stated) | pre | – |
| L2 | window mass near the target | Y | assumption (stated) | pre | – |
| L3 | floor ℓ_n = κn^{r−1/2} | Y | assumption (stated) | pre | – |
| L4a′ | exponential tail on K beyond Ax | Y | assumption (stated) | pre | – |
| Dilation comparison (A2e) | J⁻¹G_u ≤ G_t ≤ JG_l; G_t ≥ J⁻¹G_1 | Y | assumption (stated) | pre | – |
| L4b / Lemma lr | σ₀f̲ > τ(1−τ) calibration route | S | DRAFTED | pre | – |

### Shipped default (A2e, ψ = λσ)

| Item | Content | Chain | Status | Last change | Tries |
|---|---|---|---|---|---|
| E1 Verification Prop (prop:E1) | Effective P4 at the shipped constants satisfies L1–L3, L4a′, dilation, IG | Y | DRAFTED (in WRITEUP §3.1; Fable cross-audit CONFIRMED) | pre | 0 |
| E2 | ψ-form learned-σ oracle inequality | Y | DRAFTED (referee-level proof in A2f; proxy-x_D GAP repaired) | pre | 0 |
| E3 (cor:E3) | rows with a β_n multiplier for the default | Y | DRAFTED (in WRITEUP; Fable cross-audit CONFIRMED) | pre | 0 |
| E4 | pure Cor A1L rate for Effective P4 | Y | FALSE (proved, single knot, exact ALD; referee-level proof in A2f, no error) | pre | – |
| E5 (k too low, smoother truth) | rate at the working order | Y | DRAFTED | pre | 0 |
| E5 (k too high, ALD or global LR) | slower rate e² = n^{−(2s−1)/(2r)} | Y | DRAFTED | pre | 0 |
| E5 (k too high, A/B alone) | consistency with learned σ | Y | FALSE (A2f F3; the B1 mechanism, not specific to rough truths) | pre (A2f) | – |
| E5 (k too high, A/B + (M), tail C/(nR_n)) | the full expected-tail form | Y | FALSE (A2f F4; (M) allows a tail of order 1/d_r at any truth) | pre (A2f) | – |
| E5 (k too high, A/B + (M), radius MR_n, vanishing tail) | remaining question | Y | OPEN, closed at the cap: 2 tries (A2e, A2f), no third without HQ. Obstruction: lem:local needs V* at the working order | pre (A2f) | 2 |
| E6 (prop:E6, sec:samplerE) | exact sampler conditionals | Y | DRAFTED (in WRITEUP; CONFIRMED) | pre | 0 |
| Section labels | sec:effective, def:effP4, tab:effP4, thm:E2, prop:E4, prop:E8, sec:misk, prop:E5, prop:E5neg, sec:pf-effective, sec:auditA2e, rem:F18 | – | present in WRITEUP 2cdb8f3 | pre | – |
| PAPER_STATEMENT.tex | compact main-text block (assumptions → prior → verification → theorem + corollary + remark), about 2 pp | Y | PARTIAL draft on disk, uncommitted (Fable interrupted at the pause) | pre | 0 |
| E7 | arbitrary ψ priors without dilation | S | OPEN | pre | 1 |
| E8 | one prior with both certificates over all margins | S | FALSE (proved) | pre | – |

### Main statements (WRITEUP labels)

| Item | Content | Chain | Status | Last change | Tries |
|---|---|---|---|---|---|
| thm:AL | headline, learned σ, raw λ | Y (ψ-form via E2) | DRAFTED | pre | 0 |
| thm:A | fixed-σ base case | Y | DRAFTED (L4a route); L4b route conditional | pre | 0 |
| cor:A1 | Thm-1 rate, fixed σ | Y | DRAFTED | pre | 0 |
| cor:A2 | adaptation, fixed σ | Y | DRAFTED | pre | 0 |
| cor:A1L | Thm-1 rate, learned σ | Y | DRAFTED | pre | 0 |
| cor:A2L | P4 adaptive rows, learned σ | Y | DRAFTED | pre | 0 |
| prop:moment | (M) from a 1+1/(2r) moment | Y | DRAFTED | pre | 0 |
| prop:B1 | learned σ under A/B alone fails | S | DRAFTED (negative) | pre | – |
| prop:sharp | moment order sharp | S | DRAFTED (negative) | pre | – |
| prop:scaleid | scale tracks mean check loss | S | DRAFTED | pre | 0 |
| prop:B | no adaptation at the floor order | S | DRAFTED (negative) | pre | – |
| prop:C, prop:D | necessity counterexamples | S | DRAFTED (negative) | pre | – |
| thm:V1 | exact ALD, no floor | S | DRAFTED | pre | 0 |
| thm:V2p | fixed σ, no floor, under (em) | S | DRAFTED (conditional) | pre | 0 |
| prop:tlg, cor:rates | two-level Gamma | S | DRAFTED | pre | 0 |
| prop:centre (B3) | ball-centre estimator | S | DRAFTED | pre | 0 |
| prop:map, prop:station | MAP results | S | DRAFTED | pre | 0 |
| prop:em, prop:high, prop:fg, prop:minimax, prop:knot, prop:cap, prop:bv, prop:q1 | further results | S | DRAFTED | pre | 0 |
| prop:gibbs | full conditionals (raw λ) | S (superseded by E6 for shipping) | DRAFTED | pre | 0 |
| rem:kappaV, rem:relaxed | removes κV* ≤ 1/4; relaxed size | Y | DRAFTED | pre | 0 |

### Proof lemmas (WRITEUP §Proofs)

| Item | Chain | Status | Last change | Tries |
|---|---|---|---|---|
| lem:bias, lem:jc, lem:den, lem:local, lem:shell, lem:under (plus eq:ucirc, eq:Hx, eq:betaK, eq:mix, eq:ratioL) | Y (confirmed: Fable and Astra maps agree) | DRAFTED | pre | 0 |
| lem:mass (last assertion only, optional: Sobolev reading of row 1); prop:moment(a) (optional, for (M)) | Y-optional | DRAFTED | pre | 0 |
| lem:lc, lem:lr, lem:trans | S (side routes; not on the shipped chain) | DRAFTED | pre | 0 |
| lem:num, lem:stencil, lem:scaleloc (re-run for the moving law), lem:cden (shared version re-derived in E2); thm:A Case-2 numerator via lem:num | Y | DRAFTED | pre | 0 |
| Paper facts F:coord, F:check, F:F, F:sb, F:qs (m≥2 added, F19), F:smooth, F:local, F:score; E:D, E:flat, E:l1 | Y | imported, checked by Astra (imported_facts_astra.md) | pre | – |
| lem:evid, lem:contrast, lem:rsb, lem:crit | S (no-floor and negatives; lem:contrast also used by E4) | DRAFTED | pre | 0 |

### Open list (OPEN items not on the chain; no work without HQ's go)

| Item | Status | Tries |
|---|---|---|
| D5 floored beta-prime adaptation, learned σ | OPEN | 1 (A2d) |
| B6 Padilla full-BV rate for the centre | OPEN | 1 (A2b) |
| O2 paper designs, learned σ, no floor | OPEN | 0 |
| O6 necessity of L2 | OPEN | 0 |
| Rigorous cover of the internal y-rescaling | OPEN; optional, needs HQ's go plus a cost estimate | 0 |

## Round lines

Format: substantiated | NEW | REPEATS | closed | net open.

- **R0 (internal pre-council audit, Astra, 7ba2b69):** 18 substantiated | 18 NEW | 0 REPEATS | 18 claimed closed by the Fable finalise.
- **R0-verify (Astra re-check of 1bb3069, same round):** 12 closed | 3 PARTIAL (F6, F7, F16: repeats of R0 findings) | 3 REGRESSION (F8, F13, F18: new errors introduced by the fixes) | net open 6 (down from 18). Fixes queued to Fable; Astra re-verifies only these 6.
- **R0 addendum (Astra imported-facts check):** 1 NEW (F19: F:qs missing m≥2) | net open 7.
- **R0 fix pass (Fable, 2cdb8f3):** F6, F7, F8, F13, F16, F18 and F19 are claimed fixed; Astra re-verification pending. Net open: 7 pending verification.
- **PAUSED 2026-12-02 ~15:40Z (Felipe).** Resume at Astra verify2 + fold-in audit → Fable PAPER_STATEMENT (a partial draft is on disk, uncommitted) → batched fix pass → council R1. See HANDOFF_STATE.md §PAUSED.
EOF

## Divergences and owner decisions (HQ divergence rule, 2026-12-02)

The rule:
1. **Contradiction.** Each adviser checks the other's argument. A counterexample or a pinpointed failing step beats a sketch. If one exchange doesn't resolve it, the item goes to the council as a disputed item and the judge rules. Until then the item is OPEN.
2. **Different routes.** The head picks the shipped route by DONE_CRITERIA. The other route becomes a side result (S), or is dropped.
3. **A choice that changes what ships or what is claimed.** Escalate to HQ with both options; Felipe decides.
4. **No hybrid statement** that neither adviser has proved.

| # | Type | Item | Fable | Astra | Resolution | Status |
|---|---|---|---|---|---|---|
| V1 | 2 (routes) | prior on λ under A/B | floor λ ≥ c₀n^{(2k+1)/2} (A1) | beta-prime, k-free, needs a noise condition (A2) | Merge (82b7bb0): the floor route is the chain (Y); beta-prime is a side result (thm:V2p, prop:tlg). Retroactive entry. | closed (pre) |
| V2 | 3 (owner choice) | E8: adaptivity versus pure base rate | – | E4 and E8 proved | Escalated to HQ ~01:45Z 12-02. Option 1: Effective P4, adaptive at a β_n ≈ log log n factor (head recommends). Option 2: a floor-concentrated prior, base rate d_r/n at a constant factor, not adaptive. | DECIDED (Felipe via HQ, 2026-12-02): OPTION 1, Effective P4 (adaptive, log log n factor). Option 2 not started. E4 and E8 stay in WRITEUP as proved negatives: the log log n cost is the price of adaptivity. |

## Merge gate (Felipe via HQ, 2026-12-02; binding from round 2)

The gate fires whenever Fable and Astra each produce their own proposals that must be combined.

1. **Divergence check.** Run orchestrator_capabilities, then a fresh Sol 6.2 (Codex, high effort, nothing above). It judges only whether the two proposals are MERGEABLE or TOO DIVERGENT, with one paragraph covering:
   - where they agree;
   - where they differ: main theorem, prior, assumptions, proof route;
   - any contradictions.

   It does NOT review correctness. Output: `rounds/R<k>/divergence_sol.md`.
2. **If MERGEABLE:** one adviser merges, the other audits the merge, then the council.
3. **If TOO DIVERGENT:** a FRESH Fable from CW (claudeAgent work account, high effort) unifies the two into one write-up. It may discard a proposal, giving a written reason per discarded result: wrong, weaker and subsumed, or fails DONE_CRITERIA. The advisers audit the unified write-up before the council.
4. **The divergence rule still applies.** A contradiction about truth goes to the council as a disputed item and is never settled by discarding. A choice about what ships or what is claimed goes to HQ, and Felipe decides.
5. **Logging.** Each gate is logged here and in ROUND_LOG: the Sol verdict, the path taken, and anything discarded with its reason.

**Sol role limits (Felipe via HQ, 2026-12-02, binding):** "Sol 6.2 job is only to judge how divergent they are, the math is way too complicated and I only trust either Fable or Astra with it."
- Sol compares only what each proposal CLAIMS: the main theorem, the prior, the assumptions and the proof route, and where these overlap or differ. If one proposal states something true and the other states it false, Sol records that they say opposite things and does not say which is right.
- Sol never judges whether a proof, lemma, step or constant is correct, never recommends a proposal on the math, and never edits anything.
- Sol output is never cited as evidence about correctness: not here, not in ROUND_LOG, not to the council.
- All mathematical judgment stays with Fable and Astra (the advisers, the CW unifier, the reviewers and the judge). Any discard on mathematical grounds is decided by the CW Fable, never by Sol.

**Sol brief template (used verbatim in every gate):**
> You are the divergence checker for two proposals. Your ONLY job is to say how far apart they are, as MERGEABLE or TOO DIVERGENT, with one paragraph of reasons. Compare only what each proposal CLAIMS: the main theorem, the prior, the assumptions and the proof route. Say where these agree, where they differ, and where one asserts something the other denies; in that case record that they say opposite things and do NOT say which is right. Do NOT judge whether any proof, lemma, step or constant is correct. Do NOT recommend either proposal on mathematical grounds. Do NOT edit any file except your output file rounds/R<k>/divergence_sol.md. Read ~/.config/bvs-hq/owls/POLICY.md; no compute.

**Scope note (confirmed by HQ 2026-12-02).** Round 1 is exempt. The gate also fires when both advisers produce separate fixes to the same council finding. That covers the A1/A2 drafts, Fable's merge and Astra's audit, plus the R0 finalise and the A2e/A2f fold-ins, which are single-author additions folded into the existing merge and are not competing proposals.

| Gate | Round | Proposals | Sol verdict | Path | Discarded (reason) |
|---|---|---|---|---|---|
| – | – | none yet | – | – | – |

## Findings under stall watch (HQ ruling 2026-12-02)

| Finding | Tries | Status | Next failure |
|---|---|---|---|
| R0-F6 (constant-floor interval wording) | 2 | fix steered to Fable | confirmed stall → HQ → Felipe |
| R0-F7 (admissible-target wording in summaries) | 2 | fix steered to Fable | confirmed stall → HQ → Felipe |
| R0-F16 (Thm A learned-scale sentence omits L4a′) | 2 | fix steered to Fable. Raw-λ Thm A statement only; NOT on the shipped chain E1→E2→E3, since E2 assumes L4a′ when triggered and E1 verifies it for Effective P4 | confirmed stall → HQ → Felipe |

**Fix-scope rule (HQ, binding on every fix):** a fix touches only what the finding names, plus its restatements. Any new claim, example or "iff" is new scope and needs its own proof check.
